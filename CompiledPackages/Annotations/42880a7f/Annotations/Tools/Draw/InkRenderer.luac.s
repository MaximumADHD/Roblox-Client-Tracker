PROTO_0:
        0 GETTABLEKS                       R3 R0 K0 ["previous"]
        2 GETUPVAL                         R4 0
        3 MUL                              R1 R3 R4
        4 GETTABLEKS                       R3 R0 K1 ["point"]
        6 GETUPVAL                         R4 0
        7 MUL                              R2 R3 R4
        8 GETTABLEKS                       R5 R0 K3 ["width"]
       10 GETUPVAL                         R6 1
       11 MUL                              R4 R5 R6
       12 DIVK                             R3 R4 K2 [2]
       13 GETIMPORT                        R5 K6 [Vector2.one]
       15 ADDK                             R6 R3 K7 [0.5]
       16 MUL                              R4 R5 R6
       17 MOVE                             R9 R2
       18 NAMECALL                         R7 R1 K8 ["Min"]
       20 CALL                             R7 2 1
       21 SUB                              R5 R7 R4
       22 MOVE                             R9 R2
       23 NAMECALL                         R7 R1 K9 ["Max"]
       25 CALL                             R7 2 1
       26 ADD                              R6 R7 R4
       27 LOADN                            R10 0
       28 GETTABLEKS                       R12 R5 K10 ["X"]
       30 FASTCALL1                        MATH_FLOOR R12 ; [+2]
       31 GETIMPORT                        R11 K13 [math.floor]
       33 CALL                             R11 1 1
       34 FASTCALL2                        MATH_MAX R10 R11 ; [+3]
       36 GETIMPORT                        R9 K15 [math.max]
       38 CALL                             R9 2 1
       39 MOVE                             R7 R9
       40 LOADN                            R9 0
       41 GETTABLEKS                       R11 R5 K16 ["Y"]
       43 FASTCALL1                        MATH_FLOOR R11 ; [+2]
       44 GETIMPORT                        R10 K13 [math.floor]
       46 CALL                             R10 1 1
       47 FASTCALL2                        MATH_MAX R9 R10 ; [+3]
       49 GETIMPORT                        R8 K15 [math.max]
       51 CALL                             R8 2 1
       52 GETUPVAL                         R13 0
       53 GETTABLEKS                       R13 R13 K10 ["X"]
       55 SUBK                             R12 R13 K17 [1]
       56 GETTABLEKS                       R14 R6 K10 ["X"]
       58 FASTCALL1                        MATH_CEIL R14 ; [+2]
       59 GETIMPORT                        R13 K19 [math.ceil]
       61 CALL                             R13 1 1
       62 FASTCALL2                        MATH_MIN R12 R13 ; [+3]
       64 GETIMPORT                        R11 K21 [math.min]
       66 CALL                             R11 2 1
       67 MOVE                             R9 R11
       68 GETUPVAL                         R12 0
       69 GETTABLEKS                       R12 R12 K16 ["Y"]
       71 SUBK                             R11 R12 K17 [1]
       72 GETTABLEKS                       R13 R6 K16 ["Y"]
       74 FASTCALL1                        MATH_CEIL R13 ; [+2]
       75 GETIMPORT                        R12 K19 [math.ceil]
       77 CALL                             R12 1 1
       78 FASTCALL2                        MATH_MIN R11 R12 ; [+3]
       80 GETIMPORT                        R10 K21 [math.min]
       82 CALL                             R10 2 1
       83 GETIMPORT                        R13 K23 [Vector2.new]
       85 MOVE                             R14 R7
       86 MOVE                             R15 R8
       87 CALL                             R13 2 1
       88 MOVE                             R11 R13
       89 GETIMPORT                        R12 K23 [Vector2.new]
       91 SUB                              R14 R9 R7
       92 ADDK                             R13 R14 K17 [1]
       93 SUB                              R15 R10 R8
       94 ADDK                             R14 R15 K17 [1]
       95 CALL                             R12 2 1
       96 GETUPVAL                         R13 2
       97 MOVE                             R15 R11
       98 MOVE                             R16 R12
       99 NAMECALL                         R13 R13 K24 ["ReadPixelsBuffer"]
      101 CALL                             R13 3 1
      102 SUB                              R14 R2 R1
      103 MOVE                             R17 R14
      104 NAMECALL                         R15 R14 K25 ["Dot"]
      106 CALL                             R15 2 1
      107 GETTABLEKS                       R21 R0 K27 ["color"]
      109 GETTABLEKS                       R21 R21 K28 ["R"]
      111 MULK                             R20 R21 K26 [255]
      112 FASTCALL1                        MATH_ROUND R20 ; [+2]
      113 GETIMPORT                        R19 K30 [math.round]
      115 CALL                             R19 1 1
      116 MOVE                             R16 R19
      117 GETTABLEKS                       R21 R0 K27 ["color"]
      119 GETTABLEKS                       R21 R21 K31 ["G"]
      121 MULK                             R20 R21 K26 [255]
      122 FASTCALL1                        MATH_ROUND R20 ; [+2]
      123 GETIMPORT                        R19 K30 [math.round]
      125 CALL                             R19 1 1
      126 MOVE                             R17 R19
      127 GETTABLEKS                       R20 R0 K27 ["color"]
      129 GETTABLEKS                       R20 R20 K32 ["B"]
      131 MULK                             R19 R20 K26 [255]
      132 FASTCALL1                        MATH_ROUND R19 ; [+2]
      133 GETIMPORT                        R18 K30 [math.round]
      135 CALL                             R18 1 1
      136 MOVE                             R21 R8
      137 MOVE                             R19 R10
      138 LOADN                            R20 1
      139 FORNPREP                         R19
      140 MOVE                             R24 R7
      141 MOVE                             R22 R9
      142 LOADN                            R23 1
      143 FORNPREP                         R22
      144 GETIMPORT                        R25 K23 [Vector2.new]
      146 ADDK                             R26 R24 K7 [0.5]
      147 ADDK                             R27 R21 K7 [0.5]
      148 CALL                             R25 2 1
      149 LOADN                            R27 0
      150 JUMPIFNOTLT                      R27 R15 ; [+14]
      152 SUB                              R28 R25 R1
      153 MOVE                             R30 R14
      154 NAMECALL                         R28 R28 K25 ["Dot"]
      156 CALL                             R28 2 1
      157 DIV                              R27 R28 R15
      158 LOADN                            R28 0
      159 LOADN                            R29 1
      160 FASTCALL                         MATH_CLAMP ; [+2]
      161 GETIMPORT                        R26 K34 [math.clamp]
      163 CALL                             R26 3 1
      164 JUMP                             ; [+1]
      165 LOADN                            R26 0
      166 ADDK                             R29 R3 K7 [0.5]
      167 MUL                              R32 R14 R26
      168 ADD                              R31 R1 R32
      169 SUB                              R30 R25 R31
      170 GETTABLEKS                       R30 R30 K35 ["Magnitude"]
      172 SUB                              R28 R29 R30
      173 LOADN                            R29 0
      174 LOADN                            R30 1
      175 FASTCALL                         MATH_CLAMP ; [+2]
      176 GETIMPORT                        R27 K34 [math.clamp]
      178 CALL                             R27 3 1
      179 SUB                              R32 R21 R8
      180 GETTABLEKS                       R33 R12 K10 ["X"]
      182 MUL                              R31 R32 R33
      183 ADD                              R30 R31 R24
      184 SUB                              R29 R30 R7
      185 MULK                             R28 R29 K36 [4]
      186 MULK                             R30 R27 K26 [255]
      187 FASTCALL1                        MATH_ROUND R30 ; [+2]
      188 GETIMPORT                        R29 K30 [math.round]
      190 CALL                             R29 1 1
      191 ADDK                             R32 R28 K37 [3]
      192 FASTCALL2                        BUFFER_READU8 R13 R32 ; [+4]
      194 MOVE                             R31 R13
      195 GETIMPORT                        R30 K40 [buffer.readu8]
      197 CALL                             R30 2 1
      198 JUMPIFNOTLT                      R30 R29 ; [+33]
      200 FASTCALL3                        BUFFER_WRITEU8 R13 R28 R16
      202 MOVE                             R31 R13
      203 MOVE                             R32 R28
      204 MOVE                             R33 R16
      205 GETIMPORT                        R30 K42 [buffer.writeu8]
      207 CALL                             R30 3 0
      208 ADDK                             R32 R28 K17 [1]
      209 FASTCALL3                        BUFFER_WRITEU8 R13 R32 R17
      211 MOVE                             R31 R13
      212 MOVE                             R33 R17
      213 GETIMPORT                        R30 K42 [buffer.writeu8]
      215 CALL                             R30 3 0
      216 ADDK                             R32 R28 K2 [2]
      217 FASTCALL3                        BUFFER_WRITEU8 R13 R32 R18
      219 MOVE                             R31 R13
      220 MOVE                             R33 R18
      221 GETIMPORT                        R30 K42 [buffer.writeu8]
      223 CALL                             R30 3 0
      224 ADDK                             R32 R28 K37 [3]
      225 FASTCALL3                        BUFFER_WRITEU8 R13 R32 R29
      227 MOVE                             R31 R13
      228 MOVE                             R33 R29
      229 GETIMPORT                        R30 K42 [buffer.writeu8]
      231 CALL                             R30 3 0
      232 FORNLOOP                         R22
      233 FORNLOOP                         R19
      234 GETUPVAL                         R19 2
      235 MOVE                             R21 R11
      236 MOVE                             R22 R12
      237 MOVE                             R23 R13
      238 NAMECALL                         R19 R19 K43 ["WritePixelsBuffer"]
      240 CALL                             R19 4 0
      241 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETIMPORT                        R3 K2 [Vector2.zero]
        3 GETUPVAL                         R4 1
        4 GETIMPORT                        R5 K5 [Color3.new]
        6 CALL                             R5 0 1
        7 LOADN                            R6 1
        8 GETIMPORT                        R7 K9 [Enum.ImageCombineType.Overwrite]
       10 NAMECALL                         R1 R1 K10 ["DrawRectangle"]
       12 CALL                             R1 6 0
       13 MOVE                             R1 R0
       14 LOADNIL                          R2
       15 LOADNIL                          R3
       16 FORGPREP                         R1
       17 GETTABLEKS                       R6 R5 K11 ["points"]
       19 LOADNIL                          R7
       20 LOADNIL                          R8
       21 FORGPREP                         R6
       22 GETUPVAL                         R11 2
       23 DUPTABLE                         R12 K16 [{"previous", "point", "color", "width"}]
       24 GETTABLEKS                       R14 R5 K11 ["points"]
       26 LOADN                            R16 1
       27 SUBK                             R17 R9 K17 [1]
       28 FASTCALL2                        MATH_MAX R16 R17 ; [+3]
       30 GETIMPORT                        R15 K20 [math.max]
       32 CALL                             R15 2 1
       33 GETTABLE                         R13 R14 R15
       34 SETTABLEKS                       R13 R12 K12 ["previous"]
       36 SETTABLEKS                       R10 R12 K13 ["point"]
       38 GETTABLEKS                       R13 R5 K14 ["color"]
       40 SETTABLEKS                       R13 R12 K14 ["color"]
       42 GETTABLEKS                       R13 R5 K15 ["width"]
       44 SETTABLEKS                       R13 R12 K15 ["width"]
       46 CALL                             R11 1 0
       47 FORGLOOP                         R6 2 ; [-26]
       49 FORGLOOP                         R1 2 ; [-33]
       51 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 LOADN                            R2 1
        1 GETTABLEKS                       R5 R0 K1 ["X"]
        3 GETTABLEKS                       R6 R0 K2 ["Y"]
        5 FASTCALL2                        MATH_MAX R5 R6 ; [+3]
        7 GETIMPORT                        R4 K5 [math.max]
        9 CALL                             R4 2 1
       10 DIVRK                            R3 K0 [1024] R4
       11 FASTCALL2                        MATH_MIN R2 R3 ; [+3]
       13 GETIMPORT                        R1 K7 [math.min]
       15 CALL                             R1 2 1
       16 GETIMPORT                        R2 K10 [Vector2.new]
       18 LOADN                            R4 1
       19 GETTABLEKS                       R7 R0 K1 ["X"]
       21 MUL                              R6 R7 R1
       22 FASTCALL1                        MATH_FLOOR R6 ; [+2]
       23 GETIMPORT                        R5 K12 [math.floor]
       25 CALL                             R5 1 1
       26 FASTCALL2                        MATH_MAX R4 R5 ; [+3]
       28 GETIMPORT                        R3 K5 [math.max]
       30 CALL                             R3 2 1
       31 LOADN                            R5 1
       32 GETTABLEKS                       R8 R0 K2 ["Y"]
       34 MUL                              R7 R8 R1
       35 FASTCALL1                        MATH_FLOOR R7 ; [+2]
       36 GETIMPORT                        R6 K12 [math.floor]
       38 CALL                             R6 1 1
       39 FASTCALL2                        MATH_MAX R5 R6 ; [+3]
       41 GETIMPORT                        R4 K5 [math.max]
       43 CALL                             R4 2 1
       44 CALL                             R2 2 1
       45 GETUPVAL                         R3 0
       46 DUPTABLE                         R5 K14 [{"Size"}]
       47 SETTABLEKS                       R2 R5 K13 ["Size"]
       49 NAMECALL                         R3 R3 K15 ["CreateEditableImage"]
       51 CALL                             R3 2 1
       52 JUMPIF                           R3 ; [+2]
       53 LOADNIL                          R4
       54 RETURN                           R4 1
       55 NEWCLOSURE                       R4 P0
       56 CAPTURE                          VAL R2
       57 CAPTURE                          VAL R1
       58 CAPTURE                          VAL R3
       59 NEWCLOSURE                       R5 P1
       60 CAPTURE                          VAL R3
       61 CAPTURE                          VAL R2
       62 CAPTURE                          VAL R4
       63 DUPTABLE                         R6 K20 [{"image", "append", "redraw", "destroy"}]
       64 SETTABLEKS                       R3 R6 K16 ["image"]
       66 SETTABLEKS                       R4 R6 K17 ["append"]
       68 SETTABLEKS                       R5 R6 K18 ["redraw"]
       70 NEWCLOSURE                       R7 P2
       71 CAPTURE                          VAL R3
       72 SETTABLEKS                       R7 R6 K19 ["destroy"]
       74 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["AssetService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Annotations"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Tools"]
       17 GETTABLEKS                       R3 R3 K11 ["Draw"]
       19 GETTABLEKS                       R3 R3 K12 ["Types"]
       21 CALL                             R2 1 1
       22 DUPCLOSURE                       R3 K13 [PROTO_3]
       23 CAPTURE                          VAL R0
       24 DUPTABLE                         R4 K15 [{"create"}]
       25 SETTABLEKS                       R3 R4 K14 ["create"]
       27 RETURN                           R4 1
