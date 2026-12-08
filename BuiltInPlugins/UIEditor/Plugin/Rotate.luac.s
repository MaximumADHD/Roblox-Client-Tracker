PROTO_0:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["Frame"]
        3 CALL                             R0 1 1
        4 SETUPVAL                         R0 0
        5 GETUPVAL                         R0 0
        6 LOADK                            R1 K4 ["UIEditorRotationHandleParent"]
        7 SETTABLEKS                       R1 R0 K5 ["Name"]
        9 GETUPVAL                         R0 0
       10 LOADN                            R1 1
       11 SETTABLEKS                       R1 R0 K6 ["BackgroundTransparency"]
       13 GETUPVAL                         R0 0
       14 GETIMPORT                        R1 K9 [Color3.fromRGB]
       16 LOADN                            R2 0
       17 LOADN                            R3 0
       18 LOADN                            R4 255
       19 CALL                             R1 3 1
       20 SETTABLEKS                       R1 R0 K10 ["BackgroundColor3"]
       22 GETUPVAL                         R0 0
       23 LOADN                            R1 0
       24 SETTABLEKS                       R1 R0 K11 ["BorderSizePixel"]
       26 GETUPVAL                         R0 0
       27 GETUPVAL                         R1 1
       28 LOADK                            R3 K12 ["RotationHandles"]
       29 NAMECALL                         R1 R1 K13 ["findOrCreateScreenGui"]
       31 CALL                             R1 2 1
       32 SETTABLEKS                       R1 R0 K14 ["Parent"]
       34 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Destroy"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 SETTABLE                         R2 R1 R0
        3 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 0
        2 SETTABLE                         R2 R1 R0
        3 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["NOT_SET"]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K1 ["FIRST"]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K2 ["LAST"]
        9 LOADN                            R2 1
       10 FORNPREP                         R1
       11 GETUPVAL                         R5 1
       12 GETTABLE                         R4 R5 R3
       13 JUMPIFNOT                        R4 ; [+2]
       14 MOVE                             R0 R3
       15 RETURN                           R0 1
       16 FORNLOOP                         R1
       17 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FIRST"]
        3 GETUPVAL                         R0 0
        4 GETTABLEKS                       R0 R0 K1 ["LAST"]
        6 LOADN                            R1 1
        7 FORNPREP                         R0
        8 GETUPVAL                         R3 1
        9 LOADB                            R4 0
       10 SETTABLE                         R4 R3 R2
       11 FORNLOOP                         R0
       12 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 LOADB                            R4 1
        3 SETTABLE                         R4 R3 R2
        4 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 LOADB                            R4 0
        3 SETTABLE                         R4 R3 R2
        4 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+4]
        2 GETIMPORT                        R0 K1 [error]
        4 LOADK                            R1 K2 ["Could not create the rotation handles because the parent was nil."]
        5 CALL                             R0 1 0
        6 NEWTABLE                         R0 8 0
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K3 ["E"]
       11 GETIMPORT                        R2 K6 [Vector2.new]
       13 LOADN                            R3 0
       14 LOADK                            R4 K7 [0.5]
       15 CALL                             R2 2 1
       16 SETTABLE                         R2 R0 R1
       17 GETUPVAL                         R1 1
       18 GETTABLEKS                       R1 R1 K8 ["SE"]
       20 GETIMPORT                        R2 K6 [Vector2.new]
       22 LOADN                            R3 0
       23 LOADN                            R4 0
       24 CALL                             R2 2 1
       25 SETTABLE                         R2 R0 R1
       26 GETUPVAL                         R1 1
       27 GETTABLEKS                       R1 R1 K9 ["S"]
       29 GETIMPORT                        R2 K6 [Vector2.new]
       31 LOADK                            R3 K7 [0.5]
       32 LOADN                            R4 0
       33 CALL                             R2 2 1
       34 SETTABLE                         R2 R0 R1
       35 GETUPVAL                         R1 1
       36 GETTABLEKS                       R1 R1 K10 ["SW"]
       38 GETIMPORT                        R2 K6 [Vector2.new]
       40 LOADN                            R3 1
       41 LOADN                            R4 0
       42 CALL                             R2 2 1
       43 SETTABLE                         R2 R0 R1
       44 GETUPVAL                         R1 1
       45 GETTABLEKS                       R1 R1 K11 ["W"]
       47 GETIMPORT                        R2 K6 [Vector2.new]
       49 LOADN                            R3 1
       50 LOADK                            R4 K7 [0.5]
       51 CALL                             R2 2 1
       52 SETTABLE                         R2 R0 R1
       53 GETUPVAL                         R1 1
       54 GETTABLEKS                       R1 R1 K12 ["NW"]
       56 GETIMPORT                        R2 K6 [Vector2.new]
       58 LOADN                            R3 1
       59 LOADN                            R4 1
       60 CALL                             R2 2 1
       61 SETTABLE                         R2 R0 R1
       62 GETUPVAL                         R1 1
       63 GETTABLEKS                       R1 R1 K13 ["N"]
       65 GETIMPORT                        R2 K6 [Vector2.new]
       67 LOADK                            R3 K7 [0.5]
       68 LOADN                            R4 1
       69 CALL                             R2 2 1
       70 SETTABLE                         R2 R0 R1
       71 GETUPVAL                         R1 1
       72 GETTABLEKS                       R1 R1 K14 ["NE"]
       74 GETIMPORT                        R2 K6 [Vector2.new]
       76 LOADN                            R3 0
       77 LOADN                            R4 1
       78 CALL                             R2 2 1
       79 SETTABLE                         R2 R0 R1
       80 NEWTABLE                         R1 8 0
       82 GETUPVAL                         R2 1
       83 GETTABLEKS                       R2 R2 K3 ["E"]
       85 GETIMPORT                        R3 K17 [UDim2.fromScale]
       87 LOADN                            R4 1
       88 LOADK                            R5 K7 [0.5]
       89 CALL                             R3 2 1
       90 SETTABLE                         R3 R1 R2
       91 GETUPVAL                         R2 1
       92 GETTABLEKS                       R2 R2 K8 ["SE"]
       94 GETIMPORT                        R3 K17 [UDim2.fromScale]
       96 LOADN                            R4 1
       97 LOADN                            R5 1
       98 CALL                             R3 2 1
       99 SETTABLE                         R3 R1 R2
      100 GETUPVAL                         R2 1
      101 GETTABLEKS                       R2 R2 K9 ["S"]
      103 GETIMPORT                        R3 K17 [UDim2.fromScale]
      105 LOADK                            R4 K7 [0.5]
      106 LOADN                            R5 1
      107 CALL                             R3 2 1
      108 SETTABLE                         R3 R1 R2
      109 GETUPVAL                         R2 1
      110 GETTABLEKS                       R2 R2 K10 ["SW"]
      112 GETIMPORT                        R3 K17 [UDim2.fromScale]
      114 LOADN                            R4 0
      115 LOADN                            R5 1
      116 CALL                             R3 2 1
      117 SETTABLE                         R3 R1 R2
      118 GETUPVAL                         R2 1
      119 GETTABLEKS                       R2 R2 K11 ["W"]
      121 GETIMPORT                        R3 K17 [UDim2.fromScale]
      123 LOADN                            R4 0
      124 LOADK                            R5 K7 [0.5]
      125 CALL                             R3 2 1
      126 SETTABLE                         R3 R1 R2
      127 GETUPVAL                         R2 1
      128 GETTABLEKS                       R2 R2 K12 ["NW"]
      130 GETIMPORT                        R3 K18 [UDim2.new]
      132 LOADN                            R4 0
      133 LOADN                            R5 0
      134 LOADN                            R6 0
      135 LOADN                            R7 0
      136 CALL                             R3 4 1
      137 SETTABLE                         R3 R1 R2
      138 GETUPVAL                         R2 1
      139 GETTABLEKS                       R2 R2 K13 ["N"]
      141 GETIMPORT                        R3 K17 [UDim2.fromScale]
      143 LOADK                            R4 K7 [0.5]
      144 LOADN                            R5 0
      145 CALL                             R3 2 1
      146 SETTABLE                         R3 R1 R2
      147 GETUPVAL                         R2 1
      148 GETTABLEKS                       R2 R2 K14 ["NE"]
      150 GETIMPORT                        R3 K17 [UDim2.fromScale]
      152 LOADN                            R4 1
      153 LOADN                            R5 0
      154 CALL                             R3 2 1
      155 SETTABLE                         R3 R1 R2
      156 GETUPVAL                         R4 1
      157 GETTABLEKS                       R4 R4 K19 ["FIRST"]
      159 GETUPVAL                         R2 1
      160 GETTABLEKS                       R2 R2 K20 ["LAST"]
      162 LOADN                            R3 1
      163 FORNPREP                         R2
      164 GETIMPORT                        R5 K22 [Instance.new]
      166 LOADK                            R6 K23 ["Frame"]
      167 CALL                             R5 1 1
      168 LOADK                            R7 K24 ["RotationHandle_"]
      169 GETUPVAL                         R8 1
      170 MOVE                             R10 R4
      171 NAMECALL                         R8 R8 K25 ["toShortName"]
      173 CALL                             R8 2 1
      174 CONCAT                           R6 R7 R8
      175 SETTABLEKS                       R6 R5 K26 ["Name"]
      177 GETTABLE                         R6 R0 R4
      178 SETTABLEKS                       R6 R5 K27 ["AnchorPoint"]
      180 GETIMPORT                        R6 K29 [UDim2.fromOffset]
      182 LOADN                            R7 20
      183 LOADN                            R8 20
      184 CALL                             R6 2 1
      185 SETTABLEKS                       R6 R5 K30 ["Size"]
      187 GETTABLE                         R6 R1 R4
      188 SETTABLEKS                       R6 R5 K31 ["Position"]
      190 GETIMPORT                        R6 K34 [Color3.fromRGB]
      192 LOADN                            R7 0
      193 LOADN                            R8 255
      194 LOADN                            R9 0
      195 CALL                             R6 3 1
      196 SETTABLEKS                       R6 R5 K35 ["BackgroundColor3"]
      198 LOADN                            R6 1
      199 SETTABLEKS                       R6 R5 K36 ["BackgroundTransparency"]
      201 LOADN                            R6 0
      202 SETTABLEKS                       R6 R5 K37 ["BorderSizePixel"]
      204 GETTABLEKS                       R6 R5 K38 ["MouseEnter"]
      206 NEWCLOSURE                       R8 P0
      207 CAPTURE                          VAL R4
      208 CAPTURE                          UPVAL U2
      209 NAMECALL                         R6 R6 K39 ["connect"]
      211 CALL                             R6 2 0
      212 GETTABLEKS                       R6 R5 K40 ["MouseLeave"]
      214 NEWCLOSURE                       R8 P1
      215 CAPTURE                          VAL R4
      216 CAPTURE                          UPVAL U2
      217 NAMECALL                         R6 R6 K39 ["connect"]
      219 CALL                             R6 2 0
      220 GETUPVAL                         R6 0
      221 SETTABLEKS                       R6 R5 K41 ["Parent"]
      223 GETUPVAL                         R6 3
      224 SETTABLE                         R5 R6 R4
      225 FORNLOOP                         R2
      226 RETURN                           R0 0

PROTO_9:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["Frame"]
        3 CALL                             R0 1 1
        4 SETUPVAL                         R0 0
        5 GETUPVAL                         R0 0
        6 LOADK                            R1 K4 ["UIEditorRotationHandleParent"]
        7 SETTABLEKS                       R1 R0 K5 ["Name"]
        9 GETUPVAL                         R0 0
       10 LOADN                            R1 1
       11 SETTABLEKS                       R1 R0 K6 ["BackgroundTransparency"]
       13 GETUPVAL                         R0 0
       14 GETIMPORT                        R1 K9 [Color3.fromRGB]
       16 LOADN                            R2 0
       17 LOADN                            R3 0
       18 LOADN                            R4 255
       19 CALL                             R1 3 1
       20 SETTABLEKS                       R1 R0 K10 ["BackgroundColor3"]
       22 GETUPVAL                         R0 0
       23 LOADN                            R1 0
       24 SETTABLEKS                       R1 R0 K11 ["BorderSizePixel"]
       26 GETUPVAL                         R0 0
       27 GETUPVAL                         R1 1
       28 LOADK                            R3 K12 ["RotationHandles"]
       29 NAMECALL                         R1 R1 K13 ["findOrCreateScreenGui"]
       31 CALL                             R1 2 1
       32 SETTABLEKS                       R1 R0 K14 ["Parent"]
       34 GETUPVAL                         R0 2
       35 CALL                             R0 0 0
       36 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+2]
        2 LOADN                            R1 0
        3 RETURN                           R1 1
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K0 ["AbsoluteRotation"]
        7 RETURN                           R1 1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["NOT_SET"]
        6 GETUPVAL                         R4 1
        7 GETTABLEKS                       R4 R4 K1 ["FIRST"]
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K2 ["LAST"]
       12 LOADN                            R3 1
       13 FORNPREP                         R2
       14 GETUPVAL                         R6 2
       15 GETTABLE                         R5 R6 R4
       16 JUMPIFNOT                        R5 ; [+2]
       17 MOVE                             R1 R4
       18 JUMP                             ; [+1]
       19 FORNLOOP                         R2
       20 GETUPVAL                         R2 1
       21 GETTABLEKS                       R2 R2 K0 ["NOT_SET"]
       23 JUMPIFEQ                         R1 R2 ; [+15]
       25 GETUPVAL                         R2 3
       26 GETTABLEKS                       R2 R2 K3 ["AbsoluteRotation"]
       28 GETUPVAL                         R3 4
       29 MOVE                             R5 R1
       30 MOVE                             R6 R2
       31 NAMECALL                         R3 R3 K4 ["calcMouseIconDirection"]
       33 CALL                             R3 3 1
       34 GETUPVAL                         R4 4
       35 MOVE                             R6 R3
       36 NAMECALL                         R4 R4 K5 ["setToRotateIcon"]
       38 CALL                             R4 2 0
       39 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["NOT_SET"]
        3 GETUPVAL                         R5 0
        4 GETTABLEKS                       R5 R5 K1 ["FIRST"]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K2 ["LAST"]
        9 LOADN                            R4 1
       10 FORNPREP                         R3
       11 GETUPVAL                         R7 1
       12 GETTABLE                         R6 R7 R5
       13 JUMPIFNOT                        R6 ; [+2]
       14 MOVE                             R2 R5
       15 JUMP                             ; [+1]
       16 FORNLOOP                         R3
       17 GETUPVAL                         R3 0
       18 GETTABLEKS                       R3 R3 K0 ["NOT_SET"]
       20 JUMPIFNOTEQ                      R2 R3 ; [+2]
       22 LOADB                            R1 0 +1
       23 LOADB                            R1 1
       24 RETURN                           R1 1

PROTO_13:
        0 GETTABLEKS                       R2 R0 K0 ["AbsolutePosition"]
        2 GETTABLEKS                       R2 R2 K1 ["X"]
        4 GETTABLEKS                       R5 R0 K3 ["AbsoluteSize"]
        6 GETTABLEKS                       R5 R5 K1 ["X"]
        8 DIVK                             R4 R5 K2 [2]
        9 FASTCALL1                        MATH_FLOOR R4 ; [+2]
       10 GETIMPORT                        R3 K6 [math.floor]
       12 CALL                             R3 1 1
       13 ADD                              R1 R2 R3
       14 GETTABLEKS                       R3 R0 K0 ["AbsolutePosition"]
       16 GETTABLEKS                       R3 R3 K7 ["Y"]
       18 GETTABLEKS                       R6 R0 K3 ["AbsoluteSize"]
       20 GETTABLEKS                       R6 R6 K7 ["Y"]
       22 DIVK                             R5 R6 K2 [2]
       23 FASTCALL1                        MATH_FLOOR R5 ; [+2]
       24 GETIMPORT                        R4 K6 [math.floor]
       26 CALL                             R4 1 1
       27 ADD                              R2 R3 R4
       28 GETIMPORT                        R3 K10 [Vector2.new]
       30 MOVE                             R4 R1
       31 MOVE                             R5 R2
       32 CALL                             R3 2 -1
       33 RETURN                           R3 -1

PROTO_14:
        0 GETUPVAL                         R2 0
        1 JUMPIF                           R2 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K0 ["NOT_SET"]
        6 GETUPVAL                         R5 1
        7 GETTABLEKS                       R5 R5 K1 ["FIRST"]
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K2 ["LAST"]
       12 LOADN                            R4 1
       13 FORNPREP                         R3
       14 GETUPVAL                         R7 2
       15 GETTABLE                         R6 R7 R5
       16 JUMPIFNOT                        R6 ; [+2]
       17 MOVE                             R2 R5
       18 JUMP                             ; [+1]
       19 FORNLOOP                         R3
       20 GETUPVAL                         R3 1
       21 MOVE                             R5 R2
       22 NAMECALL                         R3 R3 K3 ["isValid"]
       24 CALL                             R3 2 1
       25 JUMPIF                           R3 ; [+1]
       26 RETURN                           R0 0
       27 LOADB                            R3 1
       28 SETUPVAL                         R3 3
       29 GETUPVAL                         R3 0
       30 LOADK                            R5 K4 ["Rotation"]
       31 NAMECALL                         R3 R3 K5 ["GetStyled"]
       33 CALL                             R3 2 1
       34 SETUPVAL                         R3 4
       35 SETUPVAL                         R3 5
       36 GETUPVAL                         R5 0
       37 GETTABLEKS                       R7 R5 K6 ["AbsolutePosition"]
       39 GETTABLEKS                       R7 R7 K7 ["X"]
       41 GETTABLEKS                       R10 R5 K9 ["AbsoluteSize"]
       43 GETTABLEKS                       R10 R10 K7 ["X"]
       45 DIVK                             R9 R10 K8 [2]
       46 FASTCALL1                        MATH_FLOOR R9 ; [+2]
       47 GETIMPORT                        R8 K12 [math.floor]
       49 CALL                             R8 1 1
       50 ADD                              R6 R7 R8
       51 GETTABLEKS                       R8 R5 K6 ["AbsolutePosition"]
       53 GETTABLEKS                       R8 R8 K13 ["Y"]
       55 GETTABLEKS                       R11 R5 K9 ["AbsoluteSize"]
       57 GETTABLEKS                       R11 R11 K13 ["Y"]
       59 DIVK                             R10 R11 K8 [2]
       60 FASTCALL1                        MATH_FLOOR R10 ; [+2]
       61 GETIMPORT                        R9 K12 [math.floor]
       63 CALL                             R9 1 1
       64 ADD                              R7 R8 R9
       65 GETIMPORT                        R8 K16 [Vector2.new]
       67 MOVE                             R9 R6
       68 MOVE                             R10 R7
       69 CALL                             R8 2 1
       70 MOVE                             R4 R8
       71 SETUPVAL                         R4 6
       72 LOADN                            R4 0
       73 SETUPVAL                         R4 7
       74 GETUPVAL                         R5 6
       75 SUB                              R4 R1 R5
       76 SETUPVAL                         R4 8
       77 GETUPVAL                         R4 9
       78 MOVE                             R6 R1
       79 NAMECALL                         R4 R4 K17 ["onRotateBegan"]
       81 CALL                             R4 2 0
       82 RETURN                           R0 0

PROTO_15:
        0 ADDK                             R2 R0 K0 [0.5]
        1 FASTCALL1                        MATH_FLOOR R2 ; [+2]
        2 GETIMPORT                        R1 K3 [math.floor]
        4 CALL                             R1 1 1
        5 RETURN                           R1 1

PROTO_16:
        0 LOADN                            R1 0
        1 JUMPIFNOTLE                      R1 R0 ; [+3]
        3 MODK                             R1 R0 K0 [360]
        4 RETURN                           R1 1
        5 MINUS                            R3 R0
        6 MODK                             R2 R3 K0 [360]
        7 MINUS                            R1 R2
        8 RETURN                           R1 1

PROTO_17:
        0 GETUPVAL                         R2 0
        1 JUMPIF                           R2 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R3 1
        4 SUB                              R2 R1 R3
        5 GETUPVAL                         R3 2
        6 GETUPVAL                         R5 3
        7 MOVE                             R6 R2
        8 NAMECALL                         R3 R3 K0 ["angleVector2"]
       10 CALL                             R3 3 1
       11 FASTCALL1                        MATH_DEG R3 ; [+3]
       12 MOVE                             R5 R3
       13 GETIMPORT                        R4 K3 [math.deg]
       15 CALL                             R4 1 1
       16 GETUPVAL                         R6 4
       17 ADD                              R5 R6 R4
       18 SETUPVAL                         R5 4
       19 GETUPVAL                         R7 5
       20 GETUPVAL                         R8 4
       21 ADD                              R6 R7 R8
       22 ADDK                             R8 R6 K4 [0.5]
       23 FASTCALL1                        MATH_FLOOR R8 ; [+2]
       24 GETIMPORT                        R7 K6 [math.floor]
       26 CALL                             R7 1 1
       27 MOVE                             R5 R7
       28 GETUPVAL                         R6 6
       29 LOADN                            R8 0
       30 JUMPIFNOTLE                      R8 R5 ; [+3]
       32 MODK                             R7 R5 K7 [360]
       33 JUMP                             ; [+3]
       34 MINUS                            R9 R5
       35 MODK                             R8 R9 K7 [360]
       36 MINUS                            R7 R8
       37 SETTABLEKS                       R7 R6 K8 ["Rotation"]
       39 SETUPVAL                         R2 3
       40 GETUPVAL                         R7 4
       41 FASTCALL1                        MATH_ABS R7 ; [+2]
       42 GETIMPORT                        R6 K10 [math.abs]
       44 CALL                             R6 1 1
       45 LOADN                            R7 90
       46 JUMPIFNOTLT                      R7 R6 ; [+9]
       48 GETUPVAL                         R6 6
       49 LOADK                            R8 K8 ["Rotation"]
       50 NAMECALL                         R6 R6 K11 ["GetStyled"]
       52 CALL                             R6 2 1
       53 SETUPVAL                         R6 5
       54 LOADN                            R6 0
       55 SETUPVAL                         R6 4
       56 GETUPVAL                         R6 7
       57 NAMECALL                         R6 R6 K12 ["update"]
       59 CALL                             R6 1 0
       60 GETUPVAL                         R6 8
       61 MOVE                             R8 R1
       62 NAMECALL                         R6 R6 K13 ["onRotateChanged"]
       64 CALL                             R6 2 0
       65 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R2 0
        1 JUMPIF                           R2 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R2 1
        4 LOADK                            R4 K0 ["Rotation"]
        5 NAMECALL                         R2 R2 K1 ["GetStyled"]
        7 CALL                             R2 2 1
        8 GETUPVAL                         R3 2
        9 JUMPIFEQ                         R2 R3 ; [+6]
       11 GETUPVAL                         R2 3
       12 LOADK                            R4 K2 ["Rotate object"]
       13 NAMECALL                         R2 R2 K3 ["SetWaypoint"]
       15 CALL                             R2 2 0
       16 LOADB                            R2 0
       17 SETUPVAL                         R2 0
       18 LOADNIL                          R2
       19 SETUPVAL                         R2 4
       20 LOADNIL                          R2
       21 SETUPVAL                         R2 5
       22 GETUPVAL                         R2 6
       23 NAMECALL                         R2 R2 K4 ["update"]
       25 CALL                             R2 1 0
       26 GETUPVAL                         R2 7
       27 MOVE                             R4 R1
       28 NAMECALL                         R2 R2 K5 ["onRotateEnded"]
       30 CALL                             R2 2 0
       31 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R1 0
        1 RETURN                           R1 1

PROTO_20:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 0
        5 LOADK                            R4 K0 ["AnchorPoint"]
        6 NAMECALL                         R2 R2 K1 ["GetStyled"]
        8 CALL                             R2 2 1
        9 SETTABLEKS                       R2 R1 K0 ["AnchorPoint"]
       11 GETUPVAL                         R1 0
       12 GETTABLEKS                       R1 R1 K2 ["AbsolutePosition"]
       14 GETUPVAL                         R2 1
       15 GETIMPORT                        R3 K5 [UDim2.fromOffset]
       17 GETTABLEKS                       R4 R1 K6 ["X"]
       19 GETTABLEKS                       R5 R1 K7 ["Y"]
       21 CALL                             R3 2 1
       22 SETTABLEKS                       R3 R2 K8 ["Position"]
       24 GETUPVAL                         R2 0
       25 GETTABLEKS                       R2 R2 K9 ["AbsoluteSize"]
       27 GETUPVAL                         R3 1
       28 GETIMPORT                        R4 K5 [UDim2.fromOffset]
       30 GETTABLEKS                       R5 R2 K6 ["X"]
       32 GETTABLEKS                       R6 R2 K7 ["Y"]
       34 CALL                             R4 2 1
       35 SETTABLEKS                       R4 R3 K10 ["Size"]
       37 GETUPVAL                         R3 1
       38 GETUPVAL                         R4 0
       39 GETTABLEKS                       R4 R4 K11 ["AbsoluteRotation"]
       41 SETTABLEKS                       R4 R3 K12 ["Rotation"]
       43 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["getFilteredSelection"]
        3 CALL                             R1 1 1
        4 LENGTH                           R2 R1
        5 JUMPIFNOTEQKN                    R2 K1 [1] ; [+12]
        7 GETTABLEN                        R2 R1 1
        8 SETUPVAL                         R2 1
        9 GETUPVAL                         R2 2
       10 NAMECALL                         R2 R2 K2 ["update"]
       12 CALL                             R2 1 0
       13 GETUPVAL                         R2 3
       14 LOADB                            R3 1
       15 SETTABLEKS                       R3 R2 K3 ["Visible"]
       17 RETURN                           R0 0
       18 LOADNIL                          R2
       19 SETUPVAL                         R2 1
       20 GETUPVAL                         R2 3
       21 LOADB                            R3 0
       22 SETTABLEKS                       R3 R2 K3 ["Visible"]
       24 RETURN                           R0 0

PROTO_22:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Frame"]
        3 CALL                             R1 1 1
        4 SETUPVAL                         R1 0
        5 GETUPVAL                         R1 0
        6 LOADK                            R2 K4 ["UIEditorRotationHandleParent"]
        7 SETTABLEKS                       R2 R1 K5 ["Name"]
        9 GETUPVAL                         R1 0
       10 LOADN                            R2 1
       11 SETTABLEKS                       R2 R1 K6 ["BackgroundTransparency"]
       13 GETUPVAL                         R1 0
       14 GETIMPORT                        R2 K9 [Color3.fromRGB]
       16 LOADN                            R3 0
       17 LOADN                            R4 0
       18 LOADN                            R5 255
       19 CALL                             R2 3 1
       20 SETTABLEKS                       R2 R1 K10 ["BackgroundColor3"]
       22 GETUPVAL                         R1 0
       23 LOADN                            R2 0
       24 SETTABLEKS                       R2 R1 K11 ["BorderSizePixel"]
       26 GETUPVAL                         R1 0
       27 GETUPVAL                         R2 1
       28 LOADK                            R4 K12 ["RotationHandles"]
       29 NAMECALL                         R2 R2 K13 ["findOrCreateScreenGui"]
       31 CALL                             R2 2 1
       32 SETTABLEKS                       R2 R1 K14 ["Parent"]
       34 GETUPVAL                         R1 2
       35 CALL                             R1 0 0
       36 GETUPVAL                         R3 3
       37 GETTABLEKS                       R3 R3 K15 ["FIRST"]
       39 GETUPVAL                         R1 3
       40 GETTABLEKS                       R1 R1 K16 ["LAST"]
       42 LOADN                            R2 1
       43 FORNPREP                         R1
       44 GETUPVAL                         R4 4
       45 LOADB                            R5 0
       46 SETTABLE                         R5 R4 R3
       47 FORNLOOP                         R1
       48 LOADB                            R1 0
       49 SETUPVAL                         R1 5
       50 GETUPVAL                         R1 6
       51 NAMECALL                         R1 R1 K17 ["update"]
       53 CALL                             R1 1 0
       54 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+4]
        2 GETUPVAL                         R1 0
        3 NAMECALL                         R1 R1 K0 ["Destroy"]
        5 CALL                             R1 1 0
        6 LOADB                            R1 0
        7 SETUPVAL                         R1 1
        8 RETURN                           R0 0

PROTO_24:
        0 SETUPVAL                         R1 0
        1 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 16 0
        3 GETIMPORT                        R1 K1 [require]
        5 GETIMPORT                        R2 K3 [script]
        7 GETTABLEKS                       R2 R2 K4 ["Parent"]
        9 GETTABLEKS                       R2 R2 K5 ["CoreGuiManager"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K1 [require]
       14 GETIMPORT                        R3 K3 [script]
       16 GETTABLEKS                       R3 R3 K4 ["Parent"]
       18 GETTABLEKS                       R3 R3 K6 ["Enum"]
       20 GETTABLEKS                       R3 R3 K7 ["Direction"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K1 [require]
       25 GETIMPORT                        R4 K3 [script]
       27 GETTABLEKS                       R4 R4 K4 ["Parent"]
       29 GETTABLEKS                       R4 R4 K8 ["MouseIconManager"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K1 [require]
       34 GETIMPORT                        R5 K3 [script]
       36 GETTABLEKS                       R5 R5 K4 ["Parent"]
       38 GETTABLEKS                       R5 R5 K9 ["SelectionManager"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K1 [require]
       43 GETIMPORT                        R6 K3 [script]
       45 GETTABLEKS                       R6 R6 K4 ["Parent"]
       47 GETTABLEKS                       R6 R6 K10 ["Utility"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K12 [game]
       52 LOADK                            R8 K13 ["ChangeHistoryService"]
       53 NAMECALL                         R6 R6 K14 ["GetService"]
       55 CALL                             R6 2 1
       56 LOADNIL                          R7
       57 LOADNIL                          R8
       58 NEWTABLE                         R9 0 0
       60 NEWTABLE                         R10 0 0
       62 LOADB                            R11 0
       63 LOADN                            R12 0
       64 LOADN                            R13 0
       65 LOADN                            R14 0
       66 LOADNIL                          R15
       67 LOADNIL                          R16
       68 LOADNIL                          R17
       69 NEWTABLE                         R18 0 0
       71 NEWCLOSURE                       R19 P0
       72 CAPTURE                          REF R17
       73 CAPTURE                          VAL R1
       74 NEWCLOSURE                       R20 P1
       75 CAPTURE                          REF R17
       76 DUPCLOSURE                       R21 K15 [PROTO_2]
       77 CAPTURE                          VAL R10
       78 DUPCLOSURE                       R22 K16 [PROTO_3]
       79 CAPTURE                          VAL R10
       80 DUPCLOSURE                       R23 K17 [PROTO_4]
       81 CAPTURE                          VAL R2
       82 CAPTURE                          VAL R10
       83 DUPCLOSURE                       R24 K18 [PROTO_5]
       84 CAPTURE                          VAL R2
       85 CAPTURE                          VAL R10
       86 NEWCLOSURE                       R25 P6
       87 CAPTURE                          REF R17
       88 CAPTURE                          VAL R2
       89 CAPTURE                          VAL R10
       90 CAPTURE                          VAL R18
       91 NEWCLOSURE                       R26 P7
       92 CAPTURE                          REF R17
       93 CAPTURE                          VAL R1
       94 CAPTURE                          VAL R25
       95 NEWCLOSURE                       R27 P8
       96 CAPTURE                          REF R8
       97 SETTABLEKS                       R27 R0 K19 ["getRotation"]
       99 NEWCLOSURE                       R27 P9
      100 CAPTURE                          REF R11
      101 CAPTURE                          VAL R2
      102 CAPTURE                          VAL R10
      103 CAPTURE                          REF R8
      104 CAPTURE                          VAL R3
      105 SETTABLEKS                       R27 R0 K20 ["updateMouseIcon"]
      107 DUPCLOSURE                       R27 K21 [PROTO_12]
      108 CAPTURE                          VAL R2
      109 CAPTURE                          VAL R10
      110 SETTABLEKS                       R27 R0 K22 ["isOverAHandle"]
      112 DUPCLOSURE                       R27 K23 [PROTO_13]
      113 NEWCLOSURE                       R28 P12
      114 CAPTURE                          REF R8
      115 CAPTURE                          VAL R2
      116 CAPTURE                          VAL R10
      117 CAPTURE                          REF R11
      118 CAPTURE                          REF R12
      119 CAPTURE                          REF R13
      120 CAPTURE                          REF R15
      121 CAPTURE                          REF R14
      122 CAPTURE                          REF R16
      123 CAPTURE                          REF R7
      124 SETTABLEKS                       R28 R0 K24 ["onMouseDown"]
      126 DUPCLOSURE                       R28 K25 [PROTO_15]
      127 DUPCLOSURE                       R29 K26 [PROTO_16]
      128 NEWCLOSURE                       R30 P15
      129 CAPTURE                          REF R11
      130 CAPTURE                          REF R15
      131 CAPTURE                          VAL R5
      132 CAPTURE                          REF R16
      133 CAPTURE                          REF R14
      134 CAPTURE                          REF R13
      135 CAPTURE                          REF R8
      136 CAPTURE                          VAL R0
      137 CAPTURE                          REF R7
      138 SETTABLEKS                       R30 R0 K27 ["onMouseMove"]
      140 NEWCLOSURE                       R30 P16
      141 CAPTURE                          REF R11
      142 CAPTURE                          REF R8
      143 CAPTURE                          REF R12
      144 CAPTURE                          VAL R6
      145 CAPTURE                          REF R15
      146 CAPTURE                          REF R16
      147 CAPTURE                          VAL R0
      148 CAPTURE                          REF R7
      149 SETTABLEKS                       R30 R0 K28 ["onMouseUp"]
      151 NEWCLOSURE                       R30 P17
      152 CAPTURE                          REF R11
      153 SETTABLEKS                       R30 R0 K29 ["isRotating"]
      155 NEWCLOSURE                       R30 P18
      156 CAPTURE                          REF R8
      157 CAPTURE                          REF R17
      158 SETTABLEKS                       R30 R0 K30 ["update"]
      160 NEWCLOSURE                       R30 P19
      161 CAPTURE                          VAL R4
      162 CAPTURE                          REF R8
      163 CAPTURE                          VAL R0
      164 CAPTURE                          REF R17
      165 SETTABLEKS                       R30 R0 K31 ["onSelectionChanged"]
      167 NEWCLOSURE                       R30 P20
      168 CAPTURE                          REF R17
      169 CAPTURE                          VAL R1
      170 CAPTURE                          VAL R25
      171 CAPTURE                          VAL R2
      172 CAPTURE                          VAL R10
      173 CAPTURE                          REF R11
      174 CAPTURE                          VAL R0
      175 SETTABLEKS                       R30 R0 K32 ["On"]
      177 NEWCLOSURE                       R30 P21
      178 CAPTURE                          REF R17
      179 CAPTURE                          REF R11
      180 SETTABLEKS                       R30 R0 K33 ["Off"]
      182 NEWCLOSURE                       R30 P22
      183 CAPTURE                          REF R7
      184 SETTABLEKS                       R30 R0 K34 ["setActionMediator"]
      186 CLOSEUPVALS                      R7
      187 RETURN                           R0 1
