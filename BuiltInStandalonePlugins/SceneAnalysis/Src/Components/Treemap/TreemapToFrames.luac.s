PROTO_0:
        0 GETIMPORT                        R3 K2 [Color3.new]
        2 LOADN                            R4 0
        3 LOADN                            R5 0
        4 LOADN                            R6 0
        5 CALL                             R3 3 1
        6 LOADK                            R4 K3 [0.5]
        7 NAMECALL                         R1 R0 K4 ["Lerp"]
        9 CALL                             R1 3 -1
       10 RETURN                           R1 -1

PROTO_1:
        0 GETTABLEKS                       R3 R0 K1 ["Size"]
        2 ORK                              R2 R3 K0 [0]
        3 JUMPIFEQKS                       R1 K2 ["count"] ; [+3]
        5 JUMPIFNOTEQKS                    R1 K3 ["instanceCount"] ; [+7]
        7 FASTCALL1                        TOSTRING R2 ; [+3]
        8 MOVE                             R4 R2
        9 GETIMPORT                        R3 K5 [tostring]
       11 CALL                             R3 1 1
       12 RETURN                           R3 1
       13 GETUPVAL                         R3 0
       14 MOVE                             R4 R2
       15 CALL                             R3 1 -1
       16 RETURN                           R3 -1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+5]
        4 NEWTABLE                         R1 0 0
        6 GETUPVAL                         R2 0
        7 SETTABLE                         R1 R2 R0
        8 RETURN                           R1 1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["colorRamp"]
        2 JUMPIF                           R1 ; [+7]
        3 GETTABLEKS                       R1 R0 K1 ["original"]
        5 JUMPIFNOT                        R1 ; [+4]
        6 GETTABLEKS                       R1 R0 K1 ["original"]
        8 GETTABLEKS                       R1 R1 K0 ["colorRamp"]
       10 RETURN                           R1 1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["original"]
        2 JUMPIFNOT                        R1 ; [+10]
        3 GETTABLEKS                       R1 R0 K0 ["original"]
        5 GETTABLEKS                       R1 R1 K1 ["Color"]
        7 JUMPIFNOT                        R1 ; [+5]
        8 GETTABLEKS                       R1 R0 K0 ["original"]
       10 GETTABLEKS                       R1 R1 K1 ["Color"]
       12 RETURN                           R1 1
       13 GETTABLEKS                       R1 R0 K2 ["_ramp"]
       15 JUMPIF                           R1 ; [+12]
       16 GETTABLEKS                       R1 R0 K3 ["colorRamp"]
       18 JUMPIF                           R1 ; [+7]
       19 GETTABLEKS                       R1 R0 K0 ["original"]
       21 JUMPIFNOT                        R1 ; [+4]
       22 GETTABLEKS                       R1 R0 K0 ["original"]
       24 GETTABLEKS                       R1 R1 K3 ["colorRamp"]
       26 JUMPIF                           R1 ; [+1]
       27 GETUPVAL                         R1 0
       28 GETTABLEKS                       R4 R0 K5 ["colorRampIndex"]
       30 ORK                              R3 R4 K4 [1]
       31 GETTABLE                         R2 R1 R3
       32 RETURN                           R2 1

PROTO_5:
        0 GETTABLEKS                       R2 R0 K0 ["rectangle"]
        2 JUMPIFNOTEQKNIL                  R2 ; [+2]
        4 RETURN                           R0 0
        5 GETTABLEKS                       R2 R0 K1 ["Children"]
        7 JUMPIFNOT                        R2 ; [+18]
        8 GETTABLEKS                       R3 R0 K1 ["Children"]
       10 LENGTH                           R2 R3
       11 LOADN                            R3 0
       12 JUMPIFNOTLT                      R3 R2 ; [+13]
       14 GETTABLEKS                       R2 R0 K1 ["Children"]
       16 LOADNIL                          R3
       17 LOADNIL                          R4
       18 FORGPREP                         R2
       19 GETUPVAL                         R7 0
       20 MOVE                             R8 R6
       21 MOVE                             R9 R1
       22 CALL                             R7 2 0
       23 FORGLOOP                         R2 2 ; [-5]
       25 RETURN                           R0 0
       26 FASTCALL2                        TABLE_INSERT R1 R0 ; [+5]
       28 MOVE                             R3 R1
       29 MOVE                             R4 R0
       30 GETIMPORT                        R2 K4 [table.insert]
       32 CALL                             R2 2 0
       33 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R4 R0 K1 ["layoutSize"]
        2 ORK                              R3 R4 K0 [0]
        3 GETTABLEKS                       R5 R1 K1 ["layoutSize"]
        5 ORK                              R4 R5 K0 [0]
        6 JUMPIFLT                         R4 R3 ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 RETURN                           R2 1

PROTO_7:
        0 GETIMPORT                        R2 K2 [table.sort]
        2 MOVE                             R3 R0
        3 DUPCLOSURE                       R4 K3 [PROTO_6]
        4 CALL                             R2 2 0
        5 LENGTH                           R2 R0
        6 LENGTH                           R3 R1
        7 MOVE                             R4 R0
        8 LOADNIL                          R5
        9 LOADNIL                          R6
       10 FORGPREP                         R4
       11 DIV                              R11 R7 R2
       12 MUL                              R10 R11 R3
       13 FASTCALL1                        MATH_CEIL R10 ; [+2]
       14 GETIMPORT                        R9 K6 [math.ceil]
       16 CALL                             R9 1 1
       17 LOADN                            R12 1
       18 FASTCALL3                        MATH_CLAMP R9 R12 R3
       20 MOVE                             R11 R9
       21 MOVE                             R13 R3
       22 GETIMPORT                        R10 K8 [math.clamp]
       24 CALL                             R10 3 1
       25 SETTABLEKS                       R10 R8 K9 ["colorRampIndex"]
       27 SETTABLEKS                       R1 R8 K10 ["_ramp"]
       29 FORGLOOP                         R4 2 ; [-19]
       31 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["rectangle"]
        2 JUMPIFNOTEQKNIL                  R1 ; [+2]
        4 RETURN                           R0 0
        5 GETTABLEKS                       R1 R0 K1 ["Children"]
        7 JUMPIFNOT                        R1 ; [+43]
        8 GETTABLEKS                       R2 R0 K1 ["Children"]
       10 LENGTH                           R1 R2
       11 LOADN                            R2 0
       12 JUMPIFNOTLT                      R2 R1 ; [+38]
       14 GETUPVAL                         R2 0
       15 FASTCALL2                        TABLE_INSERT R2 R0 ; [+4]
       17 MOVE                             R3 R0
       18 GETIMPORT                        R1 K4 [table.insert]
       20 CALL                             R1 2 0
       21 GETTABLEKS                       R1 R0 K1 ["Children"]
       23 LOADNIL                          R2
       24 LOADNIL                          R3
       25 FORGPREP                         R1
       26 GETTABLEKS                       R6 R5 K5 ["colorRamp"]
       28 JUMPIF                           R6 ; [+7]
       29 GETTABLEKS                       R6 R5 K6 ["original"]
       31 JUMPIFNOT                        R6 ; [+4]
       32 GETTABLEKS                       R6 R5 K6 ["original"]
       34 GETTABLEKS                       R6 R6 K5 ["colorRamp"]
       36 JUMPIFNOT                        R6 ; [+8]
       37 GETUPVAL                         R7 1
       38 JUMPIFEQ                         R6 R7 ; [+6]
       40 GETUPVAL                         R7 2
       41 MOVE                             R8 R5
       42 GETUPVAL                         R9 1
       43 CALL                             R7 2 0
       44 JUMP                             ; [+3]
       45 GETUPVAL                         R7 3
       46 MOVE                             R8 R5
       47 CALL                             R7 1 0
       48 FORGLOOP                         R1 2 ; [-23]
       50 RETURN                           R0 0
       51 GETUPVAL                         R2 0
       52 FASTCALL2                        TABLE_INSERT R2 R0 ; [+4]
       54 MOVE                             R3 R0
       55 GETIMPORT                        R1 K4 [table.insert]
       57 CALL                             R1 2 0
       58 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R3 R0 K0 ["colorRamp"]
        2 JUMPIF                           R3 ; [+7]
        3 GETTABLEKS                       R3 R0 K1 ["original"]
        5 JUMPIFNOT                        R3 ; [+4]
        6 GETTABLEKS                       R3 R0 K1 ["original"]
        8 GETTABLEKS                       R3 R3 K0 ["colorRamp"]
       10 OR                               R2 R3 R1
       11 NEWTABLE                         R3 0 0
       13 NEWCLOSURE                       R4 P0
       14 CAPTURE                          VAL R3
       15 CAPTURE                          VAL R2
       16 CAPTURE                          UPVAL U0
       17 CAPTURE                          VAL R4
       18 GETTABLEKS                       R5 R0 K2 ["Children"]
       20 JUMPIFNOT                        R5 ; [+34]
       21 GETTABLEKS                       R6 R0 K2 ["Children"]
       23 LENGTH                           R5 R6
       24 LOADN                            R6 0
       25 JUMPIFNOTLT                      R6 R5 ; [+29]
       27 GETTABLEKS                       R5 R0 K2 ["Children"]
       29 LOADNIL                          R6
       30 LOADNIL                          R7
       31 FORGPREP                         R5
       32 GETTABLEKS                       R10 R9 K0 ["colorRamp"]
       34 JUMPIF                           R10 ; [+7]
       35 GETTABLEKS                       R10 R9 K1 ["original"]
       37 JUMPIFNOT                        R10 ; [+4]
       38 GETTABLEKS                       R10 R9 K1 ["original"]
       40 GETTABLEKS                       R10 R10 K0 ["colorRamp"]
       42 JUMPIFNOT                        R10 ; [+7]
       43 JUMPIFEQ                         R10 R2 ; [+6]
       45 GETUPVAL                         R11 0
       46 MOVE                             R12 R9
       47 MOVE                             R13 R2
       48 CALL                             R11 2 0
       49 JUMP                             ; [+3]
       50 MOVE                             R11 R4
       51 MOVE                             R12 R9
       52 CALL                             R11 1 0
       53 FORGLOOP                         R5 2 ; [-22]
       55 LENGTH                           R5 R3
       56 LOADN                            R6 0
       57 JUMPIFNOTLT                      R6 R5 ; [+5]
       59 GETUPVAL                         R5 1
       60 MOVE                             R6 R3
       61 MOVE                             R7 R2
       62 CALL                             R5 2 0
       63 RETURN                           R0 0

PROTO_10:
        0 DUPCLOSURE                       R1 K0 [PROTO_9]
        1 CAPTURE                          VAL R1
        2 CAPTURE                          UPVAL U0
        3 MOVE                             R2 R1
        4 MOVE                             R3 R0
        5 GETUPVAL                         R4 1
        6 CALL                             R2 2 0
        7 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R2
        2 JUMPIFNOTEQKNIL                  R3 ; [+5]
        4 NEWTABLE                         R3 0 0
        6 GETUPVAL                         R4 0
        7 SETTABLE                         R3 R4 R2
        8 GETTABLE                         R4 R3 R1
        9 JUMPIFNOTEQKNIL                  R4 ; [+4]
       11 NEWTABLE                         R4 0 0
       13 SETTABLE                         R4 R3 R1
       14 GETTABLE                         R5 R4 R0
       15 JUMPIFNOTEQKNIL                  R5 ; [+32]
       17 GETIMPORT                        R6 K1 [game]
       19 LOADK                            R8 K2 ["TextService"]
       20 NAMECALL                         R6 R6 K3 ["GetService"]
       22 CALL                             R6 2 1
       23 MOVE                             R8 R0
       24 MOVE                             R9 R1
       25 MOVE                             R10 R2
       26 GETIMPORT                        R11 K6 [Vector2.new]
       28 LOADN                            R12 2000
       29 LOADN                            R13 2000
       30 CALL                             R11 2 -1
       31 NAMECALL                         R6 R6 K7 ["GetTextSize"]
       33 CALL                             R6 -1 1
       34 MOVE                             R5 R6
       35 GETUPVAL                         R6 1
       36 ADDK                             R6 R6 K8 [1]
       37 SETUPVAL                         R6 1
       38 SETTABLE                         R5 R4 R0
       39 GETUPVAL                         R6 1
       40 LOADN                            R7 1000
       41 JUMPIFNOTLT                      R7 R6 ; [+6]
       43 LOADN                            R6 0
       44 SETUPVAL                         R6 1
       45 NEWTABLE                         R6 0 0
       47 SETUPVAL                         R6 0
       48 RETURN                           R5 1

PROTO_12:
        0 ORK                              R4 R3 K0 [-1]
        1 GETIMPORT                        R5 K3 [Instance.new]
        3 LOADK                            R6 K4 ["Frame"]
        4 CALL                             R5 1 1
        5 GETIMPORT                        R6 K6 [UDim2.new]
        7 GETTABLEKS                       R7 R0 K7 ["Position"]
        9 GETTABLEKS                       R7 R7 K8 ["X"]
       11 GETTABLEKS                       R7 R7 K9 ["Scale"]
       13 GETTABLEKS                       R9 R0 K7 ["Position"]
       15 GETTABLEKS                       R9 R9 K8 ["X"]
       17 GETTABLEKS                       R9 R9 K10 ["Offset"]
       19 ADD                              R8 R9 R4
       20 GETTABLEKS                       R9 R0 K7 ["Position"]
       22 GETTABLEKS                       R9 R9 K11 ["Y"]
       24 GETTABLEKS                       R9 R9 K9 ["Scale"]
       26 GETTABLEKS                       R11 R0 K7 ["Position"]
       28 GETTABLEKS                       R11 R11 K11 ["Y"]
       30 GETTABLEKS                       R11 R11 K10 ["Offset"]
       32 ADD                              R10 R11 R4
       33 CALL                             R6 4 1
       34 SETTABLEKS                       R6 R5 K7 ["Position"]
       36 GETIMPORT                        R6 K6 [UDim2.new]
       38 GETTABLEKS                       R7 R0 K12 ["Size"]
       40 GETTABLEKS                       R7 R7 K8 ["X"]
       42 GETTABLEKS                       R7 R7 K9 ["Scale"]
       44 GETTABLEKS                       R9 R0 K12 ["Size"]
       46 GETTABLEKS                       R9 R9 K8 ["X"]
       48 GETTABLEKS                       R9 R9 K10 ["Offset"]
       50 MULK                             R10 R4 K13 [2]
       51 SUB                              R8 R9 R10
       52 GETTABLEKS                       R9 R0 K12 ["Size"]
       54 GETTABLEKS                       R9 R9 K11 ["Y"]
       56 GETTABLEKS                       R9 R9 K9 ["Scale"]
       58 GETTABLEKS                       R11 R0 K12 ["Size"]
       60 GETTABLEKS                       R11 R11 K11 ["Y"]
       62 GETTABLEKS                       R11 R11 K10 ["Offset"]
       64 MULK                             R12 R4 K13 [2]
       65 SUB                              R10 R11 R12
       66 CALL                             R6 4 1
       67 SETTABLEKS                       R6 R5 K12 ["Size"]
       69 LOADN                            R6 1
       70 SETTABLEKS                       R6 R5 K14 ["BackgroundTransparency"]
       72 LOADN                            R6 0
       73 SETTABLEKS                       R6 R5 K15 ["BorderSizePixel"]
       75 GETIMPORT                        R6 K3 [Instance.new]
       77 LOADK                            R7 K16 ["UICorner"]
       78 CALL                             R6 1 1
       79 GETIMPORT                        R7 K18 [UDim.new]
       81 LOADN                            R8 0
       82 LOADN                            R9 3
       83 CALL                             R7 2 1
       84 SETTABLEKS                       R7 R6 K19 ["CornerRadius"]
       86 SETTABLEKS                       R5 R6 K20 ["Parent"]
       88 GETIMPORT                        R7 K3 [Instance.new]
       90 LOADK                            R8 K21 ["UIStroke"]
       91 CALL                             R7 1 1
       92 SETTABLEKS                       R1 R7 K22 ["Color"]
       94 SETTABLEKS                       R2 R7 K23 ["Thickness"]
       96 SETTABLEKS                       R5 R7 K20 ["Parent"]
       98 RETURN                           R5 1

PROTO_13:
        0 GETTABLEKS                       R2 R0 K0 ["original"]
        2 GETTABLEKS                       R2 R2 K1 ["Id"]
        4 JUMPIFNOTEQKNIL                  R2 ; [+3]
        6 LOADB                            R2 0
        7 RETURN                           R2 1
        8 MOVE                             R2 R1
        9 LOADNIL                          R3
       10 LOADNIL                          R4
       11 FORGPREP                         R2
       12 GETTABLEKS                       R7 R0 K0 ["original"]
       14 GETTABLEKS                       R7 R7 K1 ["Id"]
       16 JUMPIFNOTEQ                      R7 R6 ; [+3]
       18 LOADB                            R7 1
       19 RETURN                           R7 1
       20 FORGLOOP                         R2 2 ; [-9]
       22 LOADB                            R2 0
       23 RETURN                           R2 1

PROTO_14:
        0 GETTABLEKS                       R6 R1 K0 ["rectangle"]
        2 JUMPIFNOTEQKNIL                  R6 ; [+2]
        4 RETURN                           R0 0
        5 GETIMPORT                        R6 K3 [Instance.new]
        7 LOADK                            R7 K4 ["Frame"]
        8 CALL                             R6 1 1
        9 GETTABLEKS                       R7 R1 K5 ["original"]
       11 GETTABLEKS                       R7 R7 K6 ["Name"]
       13 JUMPIFNOT                        R7 ; [+6]
       14 GETTABLEKS                       R7 R1 K5 ["original"]
       16 GETTABLEKS                       R7 R7 K6 ["Name"]
       18 SETTABLEKS                       R7 R6 K6 ["Name"]
       20 GETUPVAL                         R8 0
       21 GETTABLE                         R7 R8 R4
       22 JUMPIFNOTEQKNIL                  R7 ; [+5]
       24 NEWTABLE                         R7 0 0
       26 GETUPVAL                         R8 0
       27 SETTABLE                         R7 R8 R4
       28 ADDK                             R9 R4 K7 [1]
       29 GETUPVAL                         R10 0
       30 GETTABLE                         R8 R10 R9
       31 JUMPIFNOTEQKNIL                  R8 ; [+5]
       33 NEWTABLE                         R8 0 0
       35 GETUPVAL                         R10 0
       36 SETTABLE                         R8 R10 R9
       37 GETUPVAL                         R9 1
       38 GETTABLEKS                       R9 R9 K8 ["cellGap"]
       40 GETIMPORT                        R10 K11 [UDim2.fromOffset]
       42 GETTABLEKS                       R12 R1 K0 ["rectangle"]
       44 GETTABLEKS                       R12 R12 K12 ["x"]
       46 ADD                              R11 R12 R9
       47 GETTABLEKS                       R13 R1 K0 ["rectangle"]
       49 GETTABLEKS                       R13 R13 K13 ["y"]
       51 ADD                              R12 R13 R9
       52 CALL                             R10 2 1
       53 SETTABLEKS                       R10 R6 K14 ["Position"]
       55 GETIMPORT                        R10 K11 [UDim2.fromOffset]
       57 GETTABLEKS                       R12 R1 K0 ["rectangle"]
       59 GETTABLEKS                       R12 R12 K15 ["width"]
       61 SUB                              R11 R12 R9
       62 GETTABLEKS                       R13 R1 K0 ["rectangle"]
       64 GETTABLEKS                       R13 R13 K16 ["height"]
       66 SUB                              R12 R13 R9
       67 CALL                             R10 2 1
       68 SETTABLEKS                       R10 R6 K17 ["Size"]
       70 LOADN                            R10 1
       71 SETTABLEKS                       R10 R6 K18 ["BorderSizePixel"]
       73 GETIMPORT                        R10 K20 [Color3.new]
       75 LOADN                            R11 0
       76 LOADN                            R12 0
       77 LOADN                            R13 0
       78 CALL                             R10 3 1
       79 SETTABLEKS                       R10 R6 K21 ["BorderColor3"]
       81 LOADN                            R10 0
       82 SETTABLEKS                       R10 R6 K22 ["BackgroundTransparency"]
       84 GETIMPORT                        R10 K3 [Instance.new]
       86 LOADK                            R11 K23 ["UICorner"]
       87 CALL                             R10 1 1
       88 GETIMPORT                        R11 K25 [UDim.new]
       90 LOADN                            R12 0
       91 GETUPVAL                         R13 1
       92 GETTABLEKS                       R13 R13 K26 ["cornerRadius"]
       94 CALL                             R11 2 1
       95 SETTABLEKS                       R11 R10 K27 ["CornerRadius"]
       97 SETTABLEKS                       R6 R10 K28 ["Parent"]
       99 GETTABLEKS                       R12 R1 K5 ["original"]
      101 JUMPIFNOT                        R12 ; [+10]
      102 GETTABLEKS                       R12 R1 K5 ["original"]
      104 GETTABLEKS                       R12 R12 K29 ["Color"]
      106 JUMPIFNOT                        R12 ; [+5]
      107 GETTABLEKS                       R11 R1 K5 ["original"]
      109 GETTABLEKS                       R11 R11 K29 ["Color"]
      111 JUMP                             ; [+19]
      112 GETTABLEKS                       R12 R1 K30 ["_ramp"]
      114 JUMPIF                           R12 ; [+12]
      115 GETTABLEKS                       R12 R1 K31 ["colorRamp"]
      117 JUMPIF                           R12 ; [+7]
      118 GETTABLEKS                       R12 R1 K5 ["original"]
      120 JUMPIFNOT                        R12 ; [+4]
      121 GETTABLEKS                       R12 R1 K5 ["original"]
      123 GETTABLEKS                       R12 R12 K31 ["colorRamp"]
      125 JUMPIF                           R12 ; [+1]
      126 GETUPVAL                         R12 2
      127 GETTABLEKS                       R14 R1 K32 ["colorRampIndex"]
      129 ORK                              R13 R14 K7 [1]
      130 GETTABLE                         R11 R12 R13
      131 GETIMPORT                        R12 K20 [Color3.new]
      133 LOADN                            R13 0
      134 LOADN                            R14 0
      135 LOADN                            R15 0
      136 CALL                             R12 3 1
      137 SETTABLEKS                       R12 R6 K33 ["BackgroundColor3"]
      139 GETTABLEKS                       R12 R1 K34 ["Children"]
      141 JUMPIFNOT                        R12 ; [+8]
      142 GETTABLEKS                       R14 R1 K34 ["Children"]
      144 LENGTH                           R13 R14
      145 LOADN                            R14 0
      146 JUMPIFLT                         R14 R13 ; [+2]
      148 LOADB                            R12 0 +1
      149 LOADB                            R12 1
      150 LOADB                            R13 0
      151 SETTABLEKS                       R13 R6 K35 ["ClipsDescendants"]
      153 LOADN                            R13 0
      154 SETTABLEKS                       R13 R6 K22 ["BackgroundTransparency"]
      156 GETTABLEKS                       R14 R1 K5 ["original"]
      158 GETTABLEKS                       R14 R14 K36 ["Id"]
      160 JUMPIFNOTEQKNIL                  R14 ; [+3]
      162 LOADB                            R13 0
      163 JUMP                             ; [+15]
      164 MOVE                             R14 R3
      165 LOADNIL                          R15
      166 LOADNIL                          R16
      167 FORGPREP                         R14
      168 GETTABLEKS                       R19 R1 K5 ["original"]
      170 GETTABLEKS                       R19 R19 K36 ["Id"]
      172 JUMPIFNOTEQ                      R19 R18 ; [+3]
      174 LOADB                            R13 1
      175 JUMP                             ; [+3]
      176 FORGLOOP                         R14 2 ; [-9]
      178 LOADB                            R13 0
      179 MOVE                             R14 R13
      180 JUMPIFNOT                        R14 ; [+1]
      181 NOT                              R14 R5
      182 MOVE                             R15 R3
      183 JUMPIFNOT                        R15 ; [+6]
      184 LENGTH                           R16 R3
      185 LOADN                            R17 0
      186 JUMPIFLT                         R17 R16 ; [+2]
      188 LOADB                            R15 0 +1
      189 LOADB                            R15 1
      190 MOVE                             R16 R15
      191 JUMPIFNOT                        R16 ; [+3]
      192 NOT                              R16 R13
      193 JUMPIFNOT                        R16 ; [+1]
      194 NOT                              R16 R5
      195 SETTABLEKS                       R16 R1 K37 ["_dimmed"]
      197 FASTCALL2                        TABLE_INSERT R7 R6 ; [+5]
      199 MOVE                             R18 R7
      200 MOVE                             R19 R6
      201 GETIMPORT                        R17 K40 [table.insert]
      203 CALL                             R17 2 0
      204 JUMPIFNOT                        R14 ; [+19]
      205 GETTABLEKS                       R18 R0 K41 ["_selectionLayer"]
      207 GETUPVAL                         R19 3
      208 MOVE                             R20 R6
      209 GETIMPORT                        R21 K20 [Color3.new]
      211 LOADN                            R22 1
      212 LOADN                            R23 1
      213 LOADN                            R24 1
      214 CALL                             R21 3 1
      215 GETUPVAL                         R22 1
      216 GETTABLEKS                       R22 R22 K42 ["selectionOutlineThickness"]
      218 CALL                             R19 3 1
      219 FASTCALL2                        TABLE_INSERT R18 R19 ; [+3]
      221 GETIMPORT                        R17 K40 [table.insert]
      223 CALL                             R17 2 0
      224 SETTABLEKS                       R6 R1 K43 ["frame"]
      226 GETTABLEKS                       R17 R1 K44 ["showHeader"]
      228 JUMPIFNOT                        R17 ; [+430]
      229 GETIMPORT                        R17 K3 [Instance.new]
      231 LOADK                            R18 K4 ["Frame"]
      232 CALL                             R17 1 1
      233 GETIMPORT                        R18 K11 [UDim2.fromOffset]
      235 GETTABLEKS                       R20 R1 K0 ["rectangle"]
      237 GETTABLEKS                       R20 R20 K12 ["x"]
      239 ADD                              R19 R20 R9
      240 GETTABLEKS                       R21 R1 K0 ["rectangle"]
      242 GETTABLEKS                       R21 R21 K13 ["y"]
      244 ADD                              R20 R21 R9
      245 CALL                             R18 2 1
      246 SETTABLEKS                       R18 R17 K14 ["Position"]
      248 GETIMPORT                        R18 K11 [UDim2.fromOffset]
      250 GETTABLEKS                       R20 R1 K0 ["rectangle"]
      252 GETTABLEKS                       R20 R20 K15 ["width"]
      254 SUB                              R19 R20 R9
      255 GETUPVAL                         R20 1
      256 GETTABLEKS                       R20 R20 K45 ["headerBarHeight"]
      258 CALL                             R18 2 1
      259 SETTABLEKS                       R18 R17 K17 ["Size"]
      261 LOADN                            R18 0
      262 SETTABLEKS                       R18 R17 K22 ["BackgroundTransparency"]
      264 LOADN                            R18 1
      265 SETTABLEKS                       R18 R17 K18 ["BorderSizePixel"]
      267 GETIMPORT                        R18 K20 [Color3.new]
      269 LOADN                            R19 0
      270 LOADN                            R20 0
      271 LOADN                            R21 0
      272 CALL                             R18 3 1
      273 SETTABLEKS                       R18 R17 K21 ["BorderColor3"]
      275 GETIMPORT                        R18 K3 [Instance.new]
      277 LOADK                            R19 K23 ["UICorner"]
      278 CALL                             R18 1 1
      279 GETIMPORT                        R19 K25 [UDim.new]
      281 LOADN                            R20 0
      282 GETUPVAL                         R21 1
      283 GETTABLEKS                       R21 R21 K26 ["cornerRadius"]
      285 CALL                             R19 2 1
      286 SETTABLEKS                       R19 R18 K27 ["CornerRadius"]
      288 SETTABLEKS                       R17 R18 K28 ["Parent"]
      290 GETUPVAL                         R19 4
      291 GETTABLEKS                       R19 R19 K46 ["darkenForHeader"]
      293 MOVE                             R20 R11
      294 CALL                             R19 1 1
      295 JUMPIFNOT                        R16 ; [+11]
      296 GETIMPORT                        R22 K20 [Color3.new]
      298 LOADN                            R23 0
      299 LOADN                            R24 0
      300 LOADN                            R25 0
      301 CALL                             R22 3 1
      302 LOADK                            R23 K47 [0.5]
      303 NAMECALL                         R20 R19 K48 ["Lerp"]
      305 CALL                             R20 3 1
      306 JUMP                             ; [+1]
      307 MOVE                             R20 R19
      308 SETTABLEKS                       R20 R17 K33 ["BackgroundColor3"]
      310 FASTCALL2                        TABLE_INSERT R8 R17 ; [+5]
      312 MOVE                             R21 R8
      313 MOVE                             R22 R17
      314 GETIMPORT                        R20 K40 [table.insert]
      316 CALL                             R20 2 0
      317 SETTABLEKS                       R17 R1 K49 ["headerFrame"]
      319 GETIMPORT                        R20 K3 [Instance.new]
      321 LOADK                            R21 K50 ["TextLabel"]
      322 CALL                             R20 1 1
      323 GETIMPORT                        R21 K54 [Enum.TextXAlignment.Center]
      325 SETTABLEKS                       R21 R20 K52 ["TextXAlignment"]
      327 GETIMPORT                        R21 K56 [Enum.TextYAlignment.Center]
      329 SETTABLEKS                       R21 R20 K55 ["TextYAlignment"]
      331 LOADN                            R21 1
      332 SETTABLEKS                       R21 R20 K22 ["BackgroundTransparency"]
      334 GETTABLEKS                       R21 R1 K5 ["original"]
      336 GETTABLEKS                       R21 R21 K6 ["Name"]
      338 JUMPIFNOT                        R21 ; [+8]
      339 GETUPVAL                         R21 5
      340 GETTABLEKS                       R22 R1 K5 ["original"]
      342 GETTABLEKS                       R22 R22 K6 ["Name"]
      344 CALL                             R21 1 1
      345 SETTABLEKS                       R21 R20 K57 ["Text"]
      347 GETUPVAL                         R21 1
      348 GETTABLEKS                       R21 R21 K58 ["fontBold"]
      350 SETTABLEKS                       R21 R20 K59 ["Font"]
      352 GETUPVAL                         R21 1
      353 GETTABLEKS                       R21 R21 K60 ["textLineHeight"]
      355 SETTABLEKS                       R21 R20 K61 ["TextSize"]
      357 JUMPIFNOT                        R16 ; [+15]
      358 GETUPVAL                         R22 1
      359 GETTABLEKS                       R22 R22 K62 ["headerFontColor"]
      361 GETIMPORT                        R25 K20 [Color3.new]
      363 LOADN                            R26 0
      364 LOADN                            R27 0
      365 LOADN                            R28 0
      366 CALL                             R25 3 1
      367 LOADK                            R26 K47 [0.5]
      368 NAMECALL                         R23 R22 K48 ["Lerp"]
      370 CALL                             R23 3 1
      371 MOVE                             R21 R23
      372 JUMP                             ; [+3]
      373 GETUPVAL                         R21 1
      374 GETTABLEKS                       R21 R21 K62 ["headerFontColor"]
      376 SETTABLEKS                       R21 R20 K63 ["TextColor3"]
      378 LOADB                            R21 0
      379 SETTABLEKS                       R21 R20 K35 ["ClipsDescendants"]
      381 LOADB                            R21 0
      382 SETTABLEKS                       R21 R20 K64 ["TextScaled"]
      384 GETIMPORT                        R21 K67 [Enum.TextTruncate.AtEnd]
      386 SETTABLEKS                       R21 R20 K65 ["TextTruncate"]
      388 GETIMPORT                        R21 K11 [UDim2.fromOffset]
      390 GETTABLEKS                       R24 R1 K0 ["rectangle"]
      392 GETTABLEKS                       R24 R24 K15 ["width"]
      394 SUB                              R23 R24 R9
      395 GETUPVAL                         R24 1
      396 GETTABLEKS                       R24 R24 K68 ["textPadding"]
      398 SUB                              R22 R23 R24
      399 GETUPVAL                         R23 1
      400 GETTABLEKS                       R23 R23 K45 ["headerBarHeight"]
      402 CALL                             R21 2 1
      403 SETTABLEKS                       R21 R20 K17 ["Size"]
      405 GETIMPORT                        R21 K11 [UDim2.fromOffset]
      407 GETTABLEKS                       R24 R1 K0 ["rectangle"]
      409 GETTABLEKS                       R24 R24 K12 ["x"]
      411 ADD                              R23 R24 R9
      412 ADD                              R22 R23 R9
      413 GETTABLEKS                       R24 R1 K0 ["rectangle"]
      415 GETTABLEKS                       R24 R24 K13 ["y"]
      417 ADD                              R23 R24 R9
      418 CALL                             R21 2 1
      419 SETTABLEKS                       R21 R20 K14 ["Position"]
      421 GETUPVAL                         R22 6
      422 FASTCALL2                        TABLE_INSERT R22 R20 ; [+4]
      424 MOVE                             R23 R20
      425 GETIMPORT                        R21 K40 [table.insert]
      427 CALL                             R21 2 0
      428 JUMPIF                           R12 ; [+230]
      429 GETTABLEKS                       R23 R1 K0 ["rectangle"]
      431 GETTABLEKS                       R23 R23 K13 ["y"]
      433 ADD                              R22 R23 R9
      434 GETUPVAL                         R23 1
      435 GETTABLEKS                       R23 R23 K45 ["headerBarHeight"]
      437 ADD                              R21 R22 R23
      438 GETTABLEKS                       R24 R1 K0 ["rectangle"]
      440 GETTABLEKS                       R24 R24 K16 ["height"]
      442 SUB                              R23 R24 R9
      443 GETUPVAL                         R24 1
      444 GETTABLEKS                       R24 R24 K45 ["headerBarHeight"]
      446 SUB                              R22 R23 R24
      447 GETUPVAL                         R23 1
      448 GETTABLEKS                       R23 R23 K68 ["textPadding"]
      450 JUMPIFNOTLT                      R23 R22 ; [+208]
      452 GETIMPORT                        R23 K3 [Instance.new]
      454 LOADK                            R24 K4 ["Frame"]
      455 CALL                             R23 1 1
      456 GETIMPORT                        R24 K11 [UDim2.fromOffset]
      458 GETTABLEKS                       R26 R1 K0 ["rectangle"]
      460 GETTABLEKS                       R26 R26 K12 ["x"]
      462 ADD                              R25 R26 R9
      463 ADD                              R26 R21 R9
      464 CALL                             R24 2 1
      465 SETTABLEKS                       R24 R23 K14 ["Position"]
      467 GETIMPORT                        R24 K11 [UDim2.fromOffset]
      469 GETTABLEKS                       R26 R1 K0 ["rectangle"]
      471 GETTABLEKS                       R26 R26 K15 ["width"]
      473 SUB                              R25 R26 R9
      474 SUB                              R26 R22 R9
      475 CALL                             R24 2 1
      476 SETTABLEKS                       R24 R23 K17 ["Size"]
      478 LOADN                            R24 1
      479 SETTABLEKS                       R24 R23 K18 ["BorderSizePixel"]
      481 GETIMPORT                        R24 K20 [Color3.new]
      483 LOADN                            R25 0
      484 LOADN                            R26 0
      485 LOADN                            R27 0
      486 CALL                             R24 3 1
      487 SETTABLEKS                       R24 R23 K21 ["BorderColor3"]
      489 JUMPIFNOT                        R16 ; [+11]
      490 GETIMPORT                        R26 K20 [Color3.new]
      492 LOADN                            R27 0
      493 LOADN                            R28 0
      494 LOADN                            R29 0
      495 CALL                             R26 3 1
      496 LOADK                            R27 K47 [0.5]
      497 NAMECALL                         R24 R11 K48 ["Lerp"]
      499 CALL                             R24 3 1
      500 JUMP                             ; [+1]
      501 MOVE                             R24 R11
      502 SETTABLEKS                       R24 R23 K33 ["BackgroundColor3"]
      504 LOADB                            R24 0
      505 SETTABLEKS                       R24 R23 K35 ["ClipsDescendants"]
      507 GETIMPORT                        R24 K3 [Instance.new]
      509 LOADK                            R25 K23 ["UICorner"]
      510 CALL                             R24 1 1
      511 GETIMPORT                        R25 K25 [UDim.new]
      513 LOADN                            R26 0
      514 GETUPVAL                         R27 1
      515 GETTABLEKS                       R27 R27 K26 ["cornerRadius"]
      517 CALL                             R25 2 1
      518 SETTABLEKS                       R25 R24 K27 ["CornerRadius"]
      520 SETTABLEKS                       R23 R24 K28 ["Parent"]
      522 FASTCALL2                        TABLE_INSERT R8 R23 ; [+5]
      524 MOVE                             R26 R8
      525 MOVE                             R27 R23
      526 GETIMPORT                        R25 K40 [table.insert]
      528 CALL                             R25 2 0
      529 GETUPVAL                         R26 7
      530 LOADK                            R27 K69 ["XXX..."]
      531 GETUPVAL                         R28 1
      532 GETTABLEKS                       R28 R28 K60 ["textLineHeight"]
      534 GETUPVAL                         R29 1
      535 GETTABLEKS                       R29 R29 K58 ["fontBold"]
      537 CALL                             R26 3 1
      538 GETTABLEKS                       R26 R26 K70 ["X"]
      540 GETUPVAL                         R28 1
      541 GETTABLEKS                       R28 R28 K68 ["textPadding"]
      543 MULK                             R27 R28 K71 [2]
      544 ADD                              R25 R26 R27
      545 GETUPVAL                         R27 1
      546 GETTABLEKS                       R27 R27 K60 ["textLineHeight"]
      548 ADD                              R26 R27 R9
      549 JUMPIFNOTLT                      R26 R22 ; [+109]
      551 GETTABLEKS                       R26 R1 K0 ["rectangle"]
      553 GETTABLEKS                       R26 R26 K15 ["width"]
      555 JUMPIFNOTLT                      R25 R26 ; [+103]
      557 GETUPVAL                         R29 1
      558 GETTABLEKS                       R29 R29 K60 ["textLineHeight"]
      560 SUB                              R28 R22 R29
      561 DIVK                             R27 R28 K71 [2]
      562 ADD                              R26 R21 R27
      563 GETIMPORT                        R27 K3 [Instance.new]
      565 LOADK                            R28 K50 ["TextLabel"]
      566 CALL                             R27 1 1
      567 GETIMPORT                        R28 K54 [Enum.TextXAlignment.Center]
      569 SETTABLEKS                       R28 R27 K52 ["TextXAlignment"]
      571 GETIMPORT                        R28 K56 [Enum.TextYAlignment.Center]
      573 SETTABLEKS                       R28 R27 K55 ["TextYAlignment"]
      575 LOADN                            R28 1
      576 SETTABLEKS                       R28 R27 K22 ["BackgroundTransparency"]
      578 GETTABLEKS                       R29 R1 K73 ["formattedValue"]
      580 ORK                              R28 R29 K72 [""]
      581 SETTABLEKS                       R28 R27 K57 ["Text"]
      583 GETUPVAL                         R28 1
      584 GETTABLEKS                       R28 R28 K58 ["fontBold"]
      586 SETTABLEKS                       R28 R27 K59 ["Font"]
      588 JUMPIFNOT                        R16 ; [+15]
      589 GETUPVAL                         R29 1
      590 GETTABLEKS                       R29 R29 K74 ["fontColor"]
      592 GETIMPORT                        R32 K20 [Color3.new]
      594 LOADN                            R33 0
      595 LOADN                            R34 0
      596 LOADN                            R35 0
      597 CALL                             R32 3 1
      598 LOADK                            R33 K47 [0.5]
      599 NAMECALL                         R30 R29 K48 ["Lerp"]
      601 CALL                             R30 3 1
      602 MOVE                             R28 R30
      603 JUMP                             ; [+3]
      604 GETUPVAL                         R28 1
      605 GETTABLEKS                       R28 R28 K74 ["fontColor"]
      607 SETTABLEKS                       R28 R27 K63 ["TextColor3"]
      609 GETUPVAL                         R28 1
      610 GETTABLEKS                       R28 R28 K60 ["textLineHeight"]
      612 SETTABLEKS                       R28 R27 K61 ["TextSize"]
      614 LOADB                            R28 0
      615 SETTABLEKS                       R28 R27 K35 ["ClipsDescendants"]
      617 GETIMPORT                        R28 K67 [Enum.TextTruncate.AtEnd]
      619 SETTABLEKS                       R28 R27 K65 ["TextTruncate"]
      621 GETIMPORT                        R28 K11 [UDim2.fromOffset]
      623 GETTABLEKS                       R30 R1 K0 ["rectangle"]
      625 GETTABLEKS                       R30 R30 K15 ["width"]
      627 GETUPVAL                         R32 1
      628 GETTABLEKS                       R32 R32 K68 ["textPadding"]
      630 MULK                             R31 R32 K71 [2]
      631 SUB                              R29 R30 R31
      632 GETUPVAL                         R30 1
      633 GETTABLEKS                       R30 R30 K60 ["textLineHeight"]
      635 CALL                             R28 2 1
      636 SETTABLEKS                       R28 R27 K17 ["Size"]
      638 GETIMPORT                        R28 K11 [UDim2.fromOffset]
      640 GETTABLEKS                       R30 R1 K0 ["rectangle"]
      642 GETTABLEKS                       R30 R30 K12 ["x"]
      644 GETUPVAL                         R31 1
      645 GETTABLEKS                       R31 R31 K68 ["textPadding"]
      647 ADD                              R29 R30 R31
      648 MOVE                             R30 R26
      649 CALL                             R28 2 1
      650 SETTABLEKS                       R28 R27 K14 ["Position"]
      652 GETUPVAL                         R29 6
      653 FASTCALL2                        TABLE_INSERT R29 R27 ; [+4]
      655 MOVE                             R30 R27
      656 GETIMPORT                        R28 K40 [table.insert]
      658 CALL                             R28 2 0
      659 GETTABLEKS                       R17 R1 K34 ["Children"]
      661 JUMPIFNOT                        R17 ; [+27]
      662 GETTABLEKS                       R17 R1 K34 ["Children"]
      664 LOADNIL                          R18
      665 LOADNIL                          R19
      666 FORGPREP                         R17
      667 GETTABLEKS                       R22 R21 K44 ["showHeader"]
      669 JUMPIFNOT                        R22 ; [+9]
      670 MOVE                             R24 R21
      671 MOVE                             R25 R2
      672 MOVE                             R26 R3
      673 ADDK                             R27 R4 K7 [1]
      674 OR                               R28 R13 R5
      675 NAMECALL                         R22 R0 K75 ["renderHeaderNode"]
      677 CALL                             R22 6 0
      678 JUMP                             ; [+8]
      679 MOVE                             R24 R21
      680 MOVE                             R25 R2
      681 MOVE                             R26 R3
      682 ADDK                             R27 R4 K7 [1]
      683 OR                               R28 R13 R5
      684 NAMECALL                         R22 R0 K76 ["renderStandardNode"]
      686 CALL                             R22 6 0
      687 FORGLOOP                         R17 2 ; [-21]
      689 RETURN                           R0 0

PROTO_15:
        0 GETTABLEKS                       R6 R1 K0 ["rectangle"]
        2 JUMPIFNOTEQKNIL                  R6 ; [+2]
        4 RETURN                           R0 0
        5 GETUPVAL                         R7 0
        6 GETTABLE                         R6 R7 R4
        7 JUMPIFNOTEQKNIL                  R6 ; [+5]
        9 NEWTABLE                         R6 0 0
       11 GETUPVAL                         R7 0
       12 SETTABLE                         R6 R7 R4
       13 GETTABLEKS                       R7 R1 K1 ["Children"]
       15 JUMPIFNOT                        R7 ; [+60]
       16 GETTABLEKS                       R8 R1 K1 ["Children"]
       18 LENGTH                           R7 R8
       19 LOADN                            R8 0
       20 JUMPIFNOTLT                      R8 R7 ; [+55]
       22 GETTABLEKS                       R8 R1 K2 ["original"]
       24 GETTABLEKS                       R8 R8 K3 ["Id"]
       26 JUMPIFNOTEQKNIL                  R8 ; [+3]
       28 LOADB                            R7 0
       29 JUMP                             ; [+15]
       30 MOVE                             R8 R3
       31 LOADNIL                          R9
       32 LOADNIL                          R10
       33 FORGPREP                         R8
       34 GETTABLEKS                       R13 R1 K2 ["original"]
       36 GETTABLEKS                       R13 R13 K3 ["Id"]
       38 JUMPIFNOTEQ                      R13 R12 ; [+3]
       40 LOADB                            R7 1
       41 JUMP                             ; [+3]
       42 FORGLOOP                         R8 2 ; [-9]
       44 LOADB                            R7 0
       45 GETTABLEKS                       R8 R1 K1 ["Children"]
       47 LOADNIL                          R9
       48 LOADNIL                          R10
       49 FORGPREP                         R8
       50 LOADB                            R13 1
       51 SETTABLEKS                       R13 R12 K4 ["_inHeaderlessBranch"]
       53 GETTABLEKS                       R13 R12 K5 ["showHeader"]
       55 JUMPIFNOT                        R13 ; [+9]
       56 MOVE                             R15 R12
       57 MOVE                             R16 R2
       58 MOVE                             R17 R3
       59 ADDK                             R18 R4 K6 [1]
       60 OR                               R19 R7 R5
       61 NAMECALL                         R13 R0 K7 ["renderHeaderNode"]
       63 CALL                             R13 6 0
       64 JUMP                             ; [+8]
       65 MOVE                             R15 R12
       66 MOVE                             R16 R2
       67 MOVE                             R17 R3
       68 ADDK                             R18 R4 K6 [1]
       69 OR                               R19 R7 R5
       70 NAMECALL                         R13 R0 K8 ["renderStandardNode"]
       72 CALL                             R13 6 0
       73 FORGLOOP                         R8 2 ; [-24]
       75 RETURN                           R0 0
       76 GETIMPORT                        R7 K11 [Instance.new]
       78 LOADK                            R8 K12 ["Frame"]
       79 CALL                             R7 1 1
       80 GETTABLEKS                       R8 R1 K2 ["original"]
       82 GETTABLEKS                       R8 R8 K13 ["Name"]
       84 JUMPIFNOT                        R8 ; [+6]
       85 GETTABLEKS                       R8 R1 K2 ["original"]
       87 GETTABLEKS                       R8 R8 K13 ["Name"]
       89 SETTABLEKS                       R8 R7 K13 ["Name"]
       91 GETIMPORT                        R8 K16 [UDim2.fromOffset]
       93 GETTABLEKS                       R9 R1 K0 ["rectangle"]
       95 GETTABLEKS                       R9 R9 K17 ["x"]
       97 GETTABLEKS                       R10 R1 K0 ["rectangle"]
       99 GETTABLEKS                       R10 R10 K18 ["y"]
      101 CALL                             R8 2 1
      102 SETTABLEKS                       R8 R7 K19 ["Position"]
      104 GETIMPORT                        R8 K16 [UDim2.fromOffset]
      106 GETTABLEKS                       R9 R1 K0 ["rectangle"]
      108 GETTABLEKS                       R9 R9 K20 ["width"]
      110 GETTABLEKS                       R10 R1 K0 ["rectangle"]
      112 GETTABLEKS                       R10 R10 K21 ["height"]
      114 CALL                             R8 2 1
      115 SETTABLEKS                       R8 R7 K22 ["Size"]
      117 LOADB                            R8 0
      118 SETTABLEKS                       R8 R7 K23 ["ClipsDescendants"]
      120 LOADN                            R8 1
      121 SETTABLEKS                       R8 R7 K24 ["BackgroundTransparency"]
      123 SETTABLEKS                       R7 R1 K25 ["frame"]
      125 FASTCALL2                        TABLE_INSERT R6 R7 ; [+5]
      127 MOVE                             R9 R6
      128 MOVE                             R10 R7
      129 GETIMPORT                        R8 K28 [table.insert]
      131 CALL                             R8 2 0
      132 GETTABLEKS                       R9 R1 K2 ["original"]
      134 GETTABLEKS                       R9 R9 K3 ["Id"]
      136 JUMPIFNOTEQKNIL                  R9 ; [+3]
      138 LOADB                            R8 0
      139 JUMP                             ; [+15]
      140 MOVE                             R9 R3
      141 LOADNIL                          R10
      142 LOADNIL                          R11
      143 FORGPREP                         R9
      144 GETTABLEKS                       R14 R1 K2 ["original"]
      146 GETTABLEKS                       R14 R14 K3 ["Id"]
      148 JUMPIFNOTEQ                      R14 R13 ; [+3]
      150 LOADB                            R8 1
      151 JUMP                             ; [+3]
      152 FORGLOOP                         R9 2 ; [-9]
      154 LOADB                            R8 0
      155 MOVE                             R9 R8
      156 JUMPIFNOT                        R9 ; [+1]
      157 NOT                              R9 R5
      158 MOVE                             R10 R3
      159 JUMPIFNOT                        R10 ; [+6]
      160 LENGTH                           R11 R3
      161 LOADN                            R12 0
      162 JUMPIFLT                         R12 R11 ; [+2]
      164 LOADB                            R10 0 +1
      165 LOADB                            R10 1
      166 MOVE                             R11 R10
      167 JUMPIFNOT                        R11 ; [+3]
      168 NOT                              R11 R8
      169 JUMPIFNOT                        R11 ; [+1]
      170 NOT                              R11 R5
      171 SETTABLEKS                       R11 R1 K29 ["_dimmed"]
      173 LOADB                            R12 1
      174 SETTABLEKS                       R12 R1 K30 ["_isStandardNode"]
      176 GETUPVAL                         R14 1
      177 GETTABLEKS                       R14 R14 K32 ["textLineHeight"]
      179 MULK                             R13 R14 K31 [2]
      180 GETUPVAL                         R14 1
      181 GETTABLEKS                       R14 R14 K33 ["textLineGap"]
      183 ADD                              R12 R13 R14
      184 GETUPVAL                         R14 2
      185 LOADK                            R15 K34 ["XXX..."]
      186 GETUPVAL                         R16 1
      187 GETTABLEKS                       R16 R16 K32 ["textLineHeight"]
      189 GETUPVAL                         R17 1
      190 GETTABLEKS                       R17 R17 K35 ["fontBold"]
      192 CALL                             R14 3 1
      193 GETTABLEKS                       R14 R14 K36 ["X"]
      195 GETUPVAL                         R16 1
      196 GETTABLEKS                       R16 R16 K37 ["textPadding"]
      198 MULK                             R15 R16 K31 [2]
      199 ADD                              R13 R14 R15
      200 GETTABLEKS                       R14 R1 K0 ["rectangle"]
      202 GETTABLEKS                       R14 R14 K20 ["width"]
      204 JUMPIFNOTLT                      R13 R14 ; [+206]
      206 GETTABLEKS                       R14 R1 K0 ["rectangle"]
      208 GETTABLEKS                       R14 R14 K21 ["height"]
      210 GETUPVAL                         R16 1
      211 GETTABLEKS                       R16 R16 K38 ["cellGap"]
      213 ADD                              R15 R12 R16
      214 JUMPIFNOTLT                      R15 R14 ; [+196]
      216 GETTABLEKS                       R15 R1 K0 ["rectangle"]
      218 GETTABLEKS                       R15 R15 K18 ["y"]
      220 GETTABLEKS                       R18 R1 K0 ["rectangle"]
      222 GETTABLEKS                       R18 R18 K21 ["height"]
      224 SUB                              R17 R18 R12
      225 DIVK                             R16 R17 K31 [2]
      226 ADD                              R14 R15 R16
      227 JUMPIFNOT                        R11 ; [+15]
      228 GETUPVAL                         R16 1
      229 GETTABLEKS                       R16 R16 K39 ["fontColor"]
      231 GETIMPORT                        R19 K41 [Color3.new]
      233 LOADN                            R20 0
      234 LOADN                            R21 0
      235 LOADN                            R22 0
      236 CALL                             R19 3 1
      237 LOADK                            R20 K42 [0.5]
      238 NAMECALL                         R17 R16 K43 ["Lerp"]
      240 CALL                             R17 3 1
      241 MOVE                             R15 R17
      242 JUMP                             ; [+3]
      243 GETUPVAL                         R15 1
      244 GETTABLEKS                       R15 R15 K39 ["fontColor"]
      246 GETIMPORT                        R16 K11 [Instance.new]
      248 LOADK                            R17 K44 ["TextLabel"]
      249 CALL                             R16 1 1
      250 GETIMPORT                        R17 K48 [Enum.TextXAlignment.Center]
      252 SETTABLEKS                       R17 R16 K46 ["TextXAlignment"]
      254 GETIMPORT                        R17 K51 [Enum.TextYAlignment.Bottom]
      256 SETTABLEKS                       R17 R16 K49 ["TextYAlignment"]
      258 LOADN                            R17 1
      259 SETTABLEKS                       R17 R16 K24 ["BackgroundTransparency"]
      261 GETUPVAL                         R17 3
      262 GETTABLEKS                       R19 R1 K2 ["original"]
      264 GETTABLEKS                       R19 R19 K13 ["Name"]
      266 ORK                              R18 R19 K52 [""]
      267 CALL                             R17 1 1
      268 SETTABLEKS                       R17 R16 K53 ["Text"]
      270 GETUPVAL                         R17 1
      271 GETTABLEKS                       R17 R17 K35 ["fontBold"]
      273 SETTABLEKS                       R17 R16 K54 ["Font"]
      275 SETTABLEKS                       R15 R16 K55 ["TextColor3"]
      277 GETUPVAL                         R17 1
      278 GETTABLEKS                       R17 R17 K32 ["textLineHeight"]
      280 SETTABLEKS                       R17 R16 K56 ["TextSize"]
      282 LOADB                            R17 0
      283 SETTABLEKS                       R17 R16 K23 ["ClipsDescendants"]
      285 GETIMPORT                        R17 K59 [Enum.TextTruncate.AtEnd]
      287 SETTABLEKS                       R17 R16 K57 ["TextTruncate"]
      289 GETIMPORT                        R17 K16 [UDim2.fromOffset]
      291 GETTABLEKS                       R19 R1 K0 ["rectangle"]
      293 GETTABLEKS                       R19 R19 K20 ["width"]
      295 GETUPVAL                         R21 1
      296 GETTABLEKS                       R21 R21 K37 ["textPadding"]
      298 MULK                             R20 R21 K31 [2]
      299 SUB                              R18 R19 R20
      300 GETUPVAL                         R19 1
      301 GETTABLEKS                       R19 R19 K32 ["textLineHeight"]
      303 CALL                             R17 2 1
      304 SETTABLEKS                       R17 R16 K22 ["Size"]
      306 GETIMPORT                        R17 K16 [UDim2.fromOffset]
      308 GETTABLEKS                       R19 R1 K0 ["rectangle"]
      310 GETTABLEKS                       R19 R19 K17 ["x"]
      312 GETUPVAL                         R20 1
      313 GETTABLEKS                       R20 R20 K37 ["textPadding"]
      315 ADD                              R18 R19 R20
      316 MOVE                             R19 R14
      317 CALL                             R17 2 1
      318 SETTABLEKS                       R17 R16 K19 ["Position"]
      320 GETUPVAL                         R18 4
      321 FASTCALL2                        TABLE_INSERT R18 R16 ; [+4]
      323 MOVE                             R19 R16
      324 GETIMPORT                        R17 K28 [table.insert]
      326 CALL                             R17 2 0
      327 GETIMPORT                        R17 K11 [Instance.new]
      329 LOADK                            R18 K44 ["TextLabel"]
      330 CALL                             R17 1 1
      331 GETIMPORT                        R18 K48 [Enum.TextXAlignment.Center]
      333 SETTABLEKS                       R18 R17 K46 ["TextXAlignment"]
      335 GETIMPORT                        R18 K61 [Enum.TextYAlignment.Top]
      337 SETTABLEKS                       R18 R17 K49 ["TextYAlignment"]
      339 LOADN                            R18 1
      340 SETTABLEKS                       R18 R17 K24 ["BackgroundTransparency"]
      342 GETTABLEKS                       R19 R1 K62 ["formattedValue"]
      344 ORK                              R18 R19 K52 [""]
      345 SETTABLEKS                       R18 R17 K53 ["Text"]
      347 GETUPVAL                         R18 1
      348 GETTABLEKS                       R18 R18 K35 ["fontBold"]
      350 SETTABLEKS                       R18 R17 K54 ["Font"]
      352 SETTABLEKS                       R15 R17 K55 ["TextColor3"]
      354 GETUPVAL                         R18 1
      355 GETTABLEKS                       R18 R18 K32 ["textLineHeight"]
      357 SETTABLEKS                       R18 R17 K56 ["TextSize"]
      359 LOADB                            R18 0
      360 SETTABLEKS                       R18 R17 K23 ["ClipsDescendants"]
      362 GETIMPORT                        R18 K59 [Enum.TextTruncate.AtEnd]
      364 SETTABLEKS                       R18 R17 K57 ["TextTruncate"]
      366 GETIMPORT                        R18 K16 [UDim2.fromOffset]
      368 GETTABLEKS                       R20 R1 K0 ["rectangle"]
      370 GETTABLEKS                       R20 R20 K20 ["width"]
      372 GETUPVAL                         R22 1
      373 GETTABLEKS                       R22 R22 K37 ["textPadding"]
      375 MULK                             R21 R22 K31 [2]
      376 SUB                              R19 R20 R21
      377 GETUPVAL                         R20 1
      378 GETTABLEKS                       R20 R20 K32 ["textLineHeight"]
      380 CALL                             R18 2 1
      381 SETTABLEKS                       R18 R17 K22 ["Size"]
      383 GETIMPORT                        R18 K16 [UDim2.fromOffset]
      385 GETTABLEKS                       R20 R1 K0 ["rectangle"]
      387 GETTABLEKS                       R20 R20 K17 ["x"]
      389 GETUPVAL                         R21 1
      390 GETTABLEKS                       R21 R21 K37 ["textPadding"]
      392 ADD                              R19 R20 R21
      393 GETUPVAL                         R22 1
      394 GETTABLEKS                       R22 R22 K32 ["textLineHeight"]
      396 ADD                              R21 R14 R22
      397 GETUPVAL                         R22 1
      398 GETTABLEKS                       R22 R22 K33 ["textLineGap"]
      400 ADD                              R20 R21 R22
      401 CALL                             R18 2 1
      402 SETTABLEKS                       R18 R17 K19 ["Position"]
      404 GETUPVAL                         R19 4
      405 FASTCALL2                        TABLE_INSERT R19 R17 ; [+4]
      407 MOVE                             R20 R17
      408 GETIMPORT                        R18 K28 [table.insert]
      410 CALL                             R18 2 0
      411 JUMPIFNOT                        R9 ; [+87]
      412 GETUPVAL                         R14 5
      413 MOVE                             R15 R7
      414 GETIMPORT                        R16 K41 [Color3.new]
      416 LOADN                            R17 1
      417 LOADN                            R18 1
      418 LOADN                            R19 1
      419 CALL                             R16 3 1
      420 GETUPVAL                         R17 1
      421 GETTABLEKS                       R17 R17 K63 ["selectionOutlineThickness"]
      423 LOADN                            R18 0
      424 CALL                             R14 4 1
      425 GETUPVAL                         R16 1
      426 GETTABLEKS                       R16 R16 K64 ["selectionOutlineNudge"]
      428 ADDK                             R15 R16 K6 [1]
      429 GETIMPORT                        R16 K65 [UDim2.new]
      431 GETTABLEKS                       R17 R14 K19 ["Position"]
      433 GETTABLEKS                       R17 R17 K36 ["X"]
      435 GETTABLEKS                       R17 R17 K66 ["Scale"]
      437 GETTABLEKS                       R19 R14 K19 ["Position"]
      439 GETTABLEKS                       R19 R19 K36 ["X"]
      441 GETTABLEKS                       R19 R19 K67 ["Offset"]
      443 ADD                              R18 R19 R15
      444 GETTABLEKS                       R19 R14 K19 ["Position"]
      446 GETTABLEKS                       R19 R19 K68 ["Y"]
      448 GETTABLEKS                       R19 R19 K66 ["Scale"]
      450 GETTABLEKS                       R21 R14 K19 ["Position"]
      452 GETTABLEKS                       R21 R21 K68 ["Y"]
      454 GETTABLEKS                       R21 R21 K67 ["Offset"]
      456 ADD                              R20 R21 R15
      457 CALL                             R16 4 1
      458 SETTABLEKS                       R16 R14 K19 ["Position"]
      460 GETIMPORT                        R16 K65 [UDim2.new]
      462 GETTABLEKS                       R17 R14 K22 ["Size"]
      464 GETTABLEKS                       R17 R17 K36 ["X"]
      466 GETTABLEKS                       R17 R17 K66 ["Scale"]
      468 GETTABLEKS                       R19 R14 K22 ["Size"]
      470 GETTABLEKS                       R19 R19 K36 ["X"]
      472 GETTABLEKS                       R19 R19 K67 ["Offset"]
      474 SUB                              R18 R19 R15
      475 GETTABLEKS                       R19 R14 K22 ["Size"]
      477 GETTABLEKS                       R19 R19 K68 ["Y"]
      479 GETTABLEKS                       R19 R19 K66 ["Scale"]
      481 GETTABLEKS                       R21 R14 K22 ["Size"]
      483 GETTABLEKS                       R21 R21 K68 ["Y"]
      485 GETTABLEKS                       R21 R21 K67 ["Offset"]
      487 SUB                              R20 R21 R15
      488 CALL                             R16 4 1
      489 SETTABLEKS                       R16 R14 K22 ["Size"]
      491 GETTABLEKS                       R17 R0 K69 ["_selectionLayer"]
      493 FASTCALL2                        TABLE_INSERT R17 R14 ; [+4]
      495 MOVE                             R18 R14
      496 GETIMPORT                        R16 K28 [table.insert]
      498 CALL                             R16 2 0
      499 MOVE                             R16 R1
      500 MOVE                             R17 R6
      501 MOVE                             R18 R11
      502 NAMECALL                         R14 R0 K70 ["fillTinybox"]
      504 CALL                             R14 4 0
      505 RETURN                           R0 0

PROTO_16:
        0 LOADN                            R1 1
        1 MOVE                             R2 R0
        2 LOADK                            R3 K0 [Infinity]
        3 MOVE                             R6 R0
        4 SUBK                             R8 R0 K1 [2]
        5 FASTCALL2K                       MATH_MAX R8 K1 ; [+4]
        7 LOADK                            R9 K1 [2]
        8 GETIMPORT                        R7 K4 [math.max]
       10 CALL                             R7 2 1
       11 MOVE                             R4 R7
       12 LOADN                            R5 -1
       13 FORNPREP                         R4
       14 FASTCALL1                        MATH_SQRT R6 ; [+3]
       15 MOVE                             R9 R6
       16 GETIMPORT                        R8 K6 [math.sqrt]
       18 CALL                             R8 1 1
       19 FASTCALL1                        MATH_CEIL R8 ; [+2]
       20 GETIMPORT                        R7 K8 [math.ceil]
       22 CALL                             R7 1 1
       23 LOADN                            R10 2
       24 MOVE                             R8 R7
       25 LOADN                            R9 1
       26 FORNPREP                         R8
       27 MOD                              R11 R6 R10
       28 JUMPIFNOTEQKN                    R11 K9 [0] ; [+26]
       30 DIV                              R11 R6 R10
       31 DIV                              R14 R10 R11
       32 GETUPVAL                         R15 0
       33 SUB                              R13 R14 R15
       34 FASTCALL1                        MATH_ABS R13 ; [+2]
       35 GETIMPORT                        R12 K11 [math.abs]
       37 CALL                             R12 1 1
       38 DIV                              R15 R11 R10
       39 GETUPVAL                         R16 0
       40 SUB                              R14 R15 R16
       41 FASTCALL1                        MATH_ABS R14 ; [+2]
       42 GETIMPORT                        R13 K11 [math.abs]
       44 CALL                             R13 1 1
       45 JUMPIFNOTLT                      R12 R3 ; [+4]
       47 MOVE                             R3 R12
       48 MOVE                             R1 R10
       49 MOVE                             R2 R11
       50 JUMPIFNOTLT                      R13 R3 ; [+4]
       52 MOVE                             R3 R13
       53 MOVE                             R1 R11
       54 MOVE                             R2 R10
       55 FORNLOOP                         R8
       56 FORNLOOP                         R4
       57 ADDK                             R4 R0 K12 [1]
       58 FASTCALL1                        MATH_SQRT R4 ; [+3]
       59 MOVE                             R7 R4
       60 GETIMPORT                        R6 K6 [math.sqrt]
       62 CALL                             R6 1 1
       63 FASTCALL1                        MATH_CEIL R6 ; [+2]
       64 GETIMPORT                        R5 K8 [math.ceil]
       66 CALL                             R5 1 1
       67 LOADN                            R8 2
       68 MOVE                             R6 R5
       69 LOADN                            R7 1
       70 FORNPREP                         R6
       71 MOD                              R9 R4 R8
       72 JUMPIFNOTEQKN                    R9 K9 [0] ; [+26]
       74 DIV                              R9 R4 R8
       75 DIV                              R12 R8 R9
       76 GETUPVAL                         R13 0
       77 SUB                              R11 R12 R13
       78 FASTCALL1                        MATH_ABS R11 ; [+2]
       79 GETIMPORT                        R10 K11 [math.abs]
       81 CALL                             R10 1 1
       82 DIV                              R13 R9 R8
       83 GETUPVAL                         R14 0
       84 SUB                              R12 R13 R14
       85 FASTCALL1                        MATH_ABS R12 ; [+2]
       86 GETIMPORT                        R11 K11 [math.abs]
       88 CALL                             R11 1 1
       89 JUMPIFNOTLT                      R10 R3 ; [+4]
       91 MOVE                             R3 R10
       92 MOVE                             R1 R8
       93 MOVE                             R2 R9
       94 JUMPIFNOTLT                      R11 R3 ; [+4]
       96 MOVE                             R3 R11
       97 MOVE                             R1 R9
       98 MOVE                             R2 R8
       99 FORNLOOP                         R6
      100 RETURN                           R1 2

PROTO_17:
        0 GETTABLEKS                       R4 R1 K0 ["rectangle"]
        2 JUMPIFNOTEQKNIL                  R4 ; [+2]
        4 RETURN                           R0 0
        5 GETTABLEKS                       R4 R1 K0 ["rectangle"]
        7 GETTABLEKS                       R4 R4 K1 ["width"]
        9 LOADN                            R5 3
       10 JUMPIFLT                         R4 R5 ; [+8]
       12 GETTABLEKS                       R4 R1 K0 ["rectangle"]
       14 GETTABLEKS                       R4 R4 K2 ["height"]
       16 LOADN                            R5 3
       17 JUMPIFNOTLT                      R4 R5 ; [+2]
       19 RETURN                           R0 0
       20 GETIMPORT                        R4 K5 [Instance.new]
       22 LOADK                            R5 K6 ["Frame"]
       23 CALL                             R4 1 1
       24 GETTABLEKS                       R5 R1 K7 ["original"]
       26 GETTABLEKS                       R5 R5 K8 ["Name"]
       28 JUMPIFNOT                        R5 ; [+6]
       29 GETTABLEKS                       R5 R1 K7 ["original"]
       31 GETTABLEKS                       R5 R5 K8 ["Name"]
       33 SETTABLEKS                       R5 R4 K8 ["Name"]
       35 GETUPVAL                         R5 0
       36 GETTABLEKS                       R5 R5 K9 ["cellGap"]
       38 GETIMPORT                        R6 K12 [UDim2.fromOffset]
       40 GETTABLEKS                       R8 R1 K0 ["rectangle"]
       42 GETTABLEKS                       R8 R8 K13 ["x"]
       44 ADD                              R7 R8 R5
       45 GETTABLEKS                       R9 R1 K0 ["rectangle"]
       47 GETTABLEKS                       R9 R9 K14 ["y"]
       49 ADD                              R8 R9 R5
       50 CALL                             R6 2 1
       51 SETTABLEKS                       R6 R4 K15 ["Position"]
       53 GETIMPORT                        R6 K12 [UDim2.fromOffset]
       55 GETTABLEKS                       R8 R1 K0 ["rectangle"]
       57 GETTABLEKS                       R8 R8 K1 ["width"]
       59 SUB                              R7 R8 R5
       60 GETTABLEKS                       R9 R1 K0 ["rectangle"]
       62 GETTABLEKS                       R9 R9 K2 ["height"]
       64 SUB                              R8 R9 R5
       65 CALL                             R6 2 1
       66 SETTABLEKS                       R6 R4 K16 ["Size"]
       68 LOADN                            R6 1
       69 SETTABLEKS                       R6 R4 K17 ["BorderSizePixel"]
       71 GETIMPORT                        R6 K19 [Color3.new]
       73 LOADN                            R7 0
       74 LOADN                            R8 0
       75 LOADN                            R9 0
       76 CALL                             R6 3 1
       77 SETTABLEKS                       R6 R4 K20 ["BorderColor3"]
       79 GETIMPORT                        R6 K5 [Instance.new]
       81 LOADK                            R7 K21 ["UICorner"]
       82 CALL                             R6 1 1
       83 GETIMPORT                        R7 K23 [UDim.new]
       85 LOADN                            R8 0
       86 GETUPVAL                         R9 0
       87 GETTABLEKS                       R9 R9 K24 ["cornerRadius"]
       89 CALL                             R7 2 1
       90 SETTABLEKS                       R7 R6 K25 ["CornerRadius"]
       92 SETTABLEKS                       R4 R6 K26 ["Parent"]
       94 GETTABLEKS                       R8 R1 K7 ["original"]
       96 JUMPIFNOT                        R8 ; [+10]
       97 GETTABLEKS                       R8 R1 K7 ["original"]
       99 GETTABLEKS                       R8 R8 K27 ["Color"]
      101 JUMPIFNOT                        R8 ; [+5]
      102 GETTABLEKS                       R7 R1 K7 ["original"]
      104 GETTABLEKS                       R7 R7 K27 ["Color"]
      106 JUMP                             ; [+19]
      107 GETTABLEKS                       R8 R1 K28 ["_ramp"]
      109 JUMPIF                           R8 ; [+12]
      110 GETTABLEKS                       R8 R1 K29 ["colorRamp"]
      112 JUMPIF                           R8 ; [+7]
      113 GETTABLEKS                       R8 R1 K7 ["original"]
      115 JUMPIFNOT                        R8 ; [+4]
      116 GETTABLEKS                       R8 R1 K7 ["original"]
      118 GETTABLEKS                       R8 R8 K29 ["colorRamp"]
      120 JUMPIF                           R8 ; [+1]
      121 GETUPVAL                         R8 1
      122 GETTABLEKS                       R10 R1 K31 ["colorRampIndex"]
      124 ORK                              R9 R10 K30 [1]
      125 GETTABLE                         R7 R8 R9
      126 GETTABLEKS                       R8 R1 K32 ["_inHeaderlessBranch"]
      128 JUMPIFNOT                        R8 ; [+17]
      129 NAMECALL                         R8 R7 K33 ["ToHSV"]
      131 CALL                             R8 1 3
      132 GETIMPORT                        R11 K35 [Color3.fromHSV]
      134 ADDK                             R13 R8 K36 [0.022222222222222223]
      135 MODK                             R12 R13 K30 [1]
      136 MOVE                             R13 R9
      137 MULK                             R15 R10 K37 [1.05]
      138 FASTCALL2K                       MATH_MIN R15 K30 ; [+4]
      140 LOADK                            R16 K30 [1]
      141 GETIMPORT                        R14 K40 [math.min]
      143 CALL                             R14 2 1
      144 CALL                             R11 3 1
      145 MOVE                             R7 R11
      146 JUMPIFNOT                        R3 ; [+12]
      147 GETIMPORT                        R12 K19 [Color3.new]
      149 LOADN                            R13 0
      150 LOADN                            R14 0
      151 LOADN                            R15 0
      152 CALL                             R12 3 1
      153 LOADK                            R13 K41 [0.5]
      154 NAMECALL                         R10 R7 K42 ["Lerp"]
      156 CALL                             R10 3 1
      157 MOVE                             R8 R10
      158 JUMP                             ; [+1]
      159 MOVE                             R8 R7
      160 SETTABLEKS                       R8 R4 K43 ["BackgroundColor3"]
      162 LOADB                            R8 1
      163 SETTABLEKS                       R8 R4 K44 ["ClipsDescendants"]
      165 GETTABLEKS                       R8 R1 K7 ["original"]
      167 JUMPIFNOT                        R8 ; [+4]
      168 GETTABLEKS                       R8 R1 K7 ["original"]
      170 GETTABLEKS                       R8 R8 K45 ["Boxes"]
      172 JUMPIFNOT                        R8 ; [+206]
      173 LOADN                            R9 1
      174 JUMPIFNOTLT                      R9 R8 ; [+204]
      176 GETTABLEKS                       R10 R1 K0 ["rectangle"]
      178 GETTABLEKS                       R10 R10 K1 ["width"]
      180 SUB                              R9 R10 R5
      181 GETTABLEKS                       R11 R1 K0 ["rectangle"]
      183 GETTABLEKS                       R11 R11 K2 ["height"]
      185 SUB                              R10 R11 R5
      186 FASTCALL2K                       MATH_MAX R10 K30 ; [+5]
      188 MOVE                             R13 R10
      189 LOADK                            R14 K30 [1]
      190 GETIMPORT                        R12 K47 [math.max]
      192 CALL                             R12 2 1
      193 DIV                              R11 R9 R12
      194 NEWCLOSURE                       R12 P0
      195 CAPTURE                          VAL R11
      196 LOADNIL                          R13
      197 LOADNIL                          R14
      198 JUMPIFEQKN                       R8 K48 [3] ; [+3]
      200 JUMPIFNOTEQKN                    R8 K49 [5] ; [+9]
      202 JUMPIFNOTLE                      R10 R9 ; [+4]
      204 MOVE                             R13 R8
      205 LOADN                            R14 1
      206 JUMP                             ; [+8]
      207 LOADN                            R13 1
      208 MOVE                             R14 R8
      209 JUMP                             ; [+5]
      210 MOVE                             R15 R12
      211 MOVE                             R16 R8
      212 CALL                             R15 1 2
      213 MOVE                             R13 R15
      214 MOVE                             R14 R16
      215 DIVK                             R16 R9 K50 [4]
      216 FASTCALL1                        MATH_FLOOR R16 ; [+2]
      217 GETIMPORT                        R15 K52 [math.floor]
      219 CALL                             R15 1 1
      220 DIVK                             R17 R10 K50 [4]
      221 FASTCALL1                        MATH_FLOOR R17 ; [+2]
      222 GETIMPORT                        R16 K52 [math.floor]
      224 CALL                             R16 1 1
      225 LOADN                            R17 1
      226 JUMPIFNOTLT                      R15 R17 ; [+2]
      228 LOADN                            R15 1
      229 LOADN                            R17 1
      230 JUMPIFNOTLT                      R16 R17 ; [+2]
      232 LOADN                            R16 1
      233 JUMPIFNOTLT                      R15 R13 ; [+2]
      235 MOVE                             R13 R15
      236 JUMPIFNOTLT                      R16 R14 ; [+2]
      238 MOVE                             R14 R16
      239 JUMPIFNOTLT                      R9 R10 ; [+19]
      241 FASTCALL2                        MATH_MIN R13 R14 ; [+5]
      243 MOVE                             R19 R13
      244 MOVE                             R20 R14
      245 GETIMPORT                        R18 K40 [math.min]
      247 CALL                             R18 2 1
      248 MOVE                             R17 R18
      249 FASTCALL2                        MATH_MAX R13 R14 ; [+5]
      251 MOVE                             R19 R13
      252 MOVE                             R20 R14
      253 GETIMPORT                        R18 K47 [math.max]
      255 CALL                             R18 2 1
      256 MOVE                             R14 R18
      257 MOVE                             R13 R17
      258 JUMP                             ; [+17]
      259 FASTCALL2                        MATH_MAX R13 R14 ; [+5]
      261 MOVE                             R19 R13
      262 MOVE                             R20 R14
      263 GETIMPORT                        R18 K47 [math.max]
      265 CALL                             R18 2 1
      266 MOVE                             R17 R18
      267 FASTCALL2                        MATH_MIN R13 R14 ; [+5]
      269 MOVE                             R19 R13
      270 MOVE                             R20 R14
      271 GETIMPORT                        R18 K40 [math.min]
      273 CALL                             R18 2 1
      274 MOVE                             R14 R18
      275 MOVE                             R13 R17
      276 DIV                              R17 R9 R13
      277 DIV                              R18 R10 R14
      278 LOADN                            R19 2
      279 JUMPIFNOTLE                      R19 R17 ; [+99]
      281 LOADN                            R19 2
      282 JUMPIFNOTLE                      R19 R18 ; [+96]
      284 GETIMPORT                        R21 K19 [Color3.new]
      286 LOADN                            R22 0
      287 LOADN                            R23 0
      288 LOADN                            R24 0
      289 CALL                             R21 3 1
      290 LOADK                            R22 K53 [0.35]
      291 NAMECALL                         R19 R7 K42 ["Lerp"]
      293 CALL                             R19 3 1
      294 JUMPIFNOT                        R3 ; [+12]
      295 MOVE                             R20 R19
      296 GETIMPORT                        R23 K19 [Color3.new]
      298 LOADN                            R24 0
      299 LOADN                            R25 0
      300 LOADN                            R26 0
      301 CALL                             R23 3 1
      302 LOADK                            R24 K41 [0.5]
      303 NAMECALL                         R21 R20 K42 ["Lerp"]
      305 CALL                             R21 3 1
      306 MOVE                             R19 R21
      307 LOADN                            R22 1
      308 SUBK                             R20 R13 K30 [1]
      309 LOADN                            R21 1
      310 FORNPREP                         R20
      311 GETIMPORT                        R23 K5 [Instance.new]
      313 LOADK                            R24 K6 ["Frame"]
      314 CALL                             R23 1 1
      315 GETIMPORT                        R24 K54 [UDim2.new]
      317 LOADN                            R25 0
      318 LOADN                            R26 1
      319 LOADN                            R27 1
      320 LOADN                            R28 0
      321 CALL                             R24 4 1
      322 SETTABLEKS                       R24 R23 K16 ["Size"]
      324 GETIMPORT                        R24 K12 [UDim2.fromOffset]
      326 MUL                              R26 R22 R17
      327 FASTCALL1                        MATH_FLOOR R26 ; [+2]
      328 GETIMPORT                        R25 K52 [math.floor]
      330 CALL                             R25 1 1
      331 LOADN                            R26 0
      332 CALL                             R24 2 1
      333 SETTABLEKS                       R24 R23 K15 ["Position"]
      335 SETTABLEKS                       R19 R23 K43 ["BackgroundColor3"]
      337 LOADN                            R24 0
      338 SETTABLEKS                       R24 R23 K17 ["BorderSizePixel"]
      340 SETTABLEKS                       R4 R23 K26 ["Parent"]
      342 FORNLOOP                         R20
      343 LOADN                            R22 1
      344 SUBK                             R20 R14 K30 [1]
      345 LOADN                            R21 1
      346 FORNPREP                         R20
      347 GETIMPORT                        R23 K5 [Instance.new]
      349 LOADK                            R24 K6 ["Frame"]
      350 CALL                             R23 1 1
      351 GETIMPORT                        R24 K54 [UDim2.new]
      353 LOADN                            R25 1
      354 LOADN                            R26 0
      355 LOADN                            R27 0
      356 LOADN                            R28 1
      357 CALL                             R24 4 1
      358 SETTABLEKS                       R24 R23 K16 ["Size"]
      360 GETIMPORT                        R24 K12 [UDim2.fromOffset]
      362 LOADN                            R25 0
      363 MUL                              R27 R22 R18
      364 FASTCALL1                        MATH_FLOOR R27 ; [+2]
      365 GETIMPORT                        R26 K52 [math.floor]
      367 CALL                             R26 1 1
      368 CALL                             R24 2 1
      369 SETTABLEKS                       R24 R23 K15 ["Position"]
      371 SETTABLEKS                       R19 R23 K43 ["BackgroundColor3"]
      373 LOADN                            R24 0
      374 SETTABLEKS                       R24 R23 K17 ["BorderSizePixel"]
      376 SETTABLEKS                       R4 R23 K26 ["Parent"]
      378 FORNLOOP                         R20
      379 FASTCALL2                        TABLE_INSERT R2 R4 ; [+5]
      381 MOVE                             R10 R2
      382 MOVE                             R11 R4
      383 GETIMPORT                        R9 K57 [table.insert]
      385 CALL                             R9 2 0
      386 SETTABLEKS                       R4 R1 K58 ["frame"]
      388 RETURN                           R0 0

PROTO_18:
        0 GETTABLEKS                       R4 R0 K0 ["original"]
        2 GETTABLEKS                       R6 R4 K2 ["Size"]
        4 ORK                              R5 R6 K1 [0]
        5 JUMPIFEQKS                       R1 K3 ["count"] ; [+3]
        7 JUMPIFNOTEQKS                    R1 K4 ["instanceCount"] ; [+8]
        9 FASTCALL1                        TOSTRING R5 ; [+3]
       10 MOVE                             R7 R5
       11 GETIMPORT                        R6 K6 [tostring]
       13 CALL                             R6 1 1
       14 MOVE                             R3 R6
       15 JUMP                             ; [+4]
       16 GETUPVAL                         R6 0
       17 MOVE                             R7 R5
       18 CALL                             R6 1 1
       19 MOVE                             R3 R6
       20 SETTABLEKS                       R3 R0 K7 ["formattedValue"]
       22 SETTABLEKS                       R2 R0 K8 ["totalSize"]
       24 GETTABLEKS                       R3 R0 K9 ["Children"]
       26 JUMPIFNOT                        R3 ; [+12]
       27 GETTABLEKS                       R3 R0 K9 ["Children"]
       29 LOADNIL                          R4
       30 LOADNIL                          R5
       31 FORGPREP                         R3
       32 GETUPVAL                         R8 1
       33 MOVE                             R9 R7
       34 MOVE                             R10 R1
       35 MOVE                             R11 R2
       36 CALL                             R8 3 0
       37 FORGLOOP                         R3 2 ; [-6]
       39 RETURN                           R0 0

PROTO_19:
        0 MOVE                             R5 R4
        1 JUMPIF                           R5 ; [+1]
        2 GETUPVAL                         R5 1
        3 SETUPVAL                         R5 0
        4 GETTABLEKS                       R5 R1 K0 ["layoutSize"]
        6 JUMPIF                           R5 ; [+4]
        7 GETTABLEKS                       R5 R1 K1 ["Size"]
        9 JUMPIF                           R5 ; [+1]
       10 LOADN                            R5 0
       11 LOADN                            R6 0
       12 JUMPIFNOTLE                      R5 R6 ; [+15]
       14 GETTABLEKS                       R6 R1 K2 ["Children"]
       16 JUMPIFNOT                        R6 ; [+11]
       17 GETTABLEKS                       R6 R1 K2 ["Children"]
       19 LOADNIL                          R7
       20 LOADNIL                          R8
       21 FORGPREP                         R6
       22 GETTABLEKS                       R12 R10 K0 ["layoutSize"]
       24 ORK                              R11 R12 K3 [0]
       25 ADD                              R5 R5 R11
       26 FORGLOOP                         R6 2 ; [-5]
       28 GETUPVAL                         R6 2
       29 MOVE                             R7 R1
       30 MOVE                             R8 R3
       31 MOVE                             R9 R5
       32 CALL                             R6 3 0
       33 DUPCLOSURE                       R6 K4 [PROTO_9]
       34 CAPTURE                          VAL R6
       35 CAPTURE                          UPVAL U3
       36 MOVE                             R7 R6
       37 MOVE                             R8 R1
       38 GETUPVAL                         R9 0
       39 CALL                             R7 2 0
       40 GETTABLEKS                       R6 R0 K5 ["_hoverOutline"]
       42 JUMPIFNOT                        R6 ; [+8]
       43 GETTABLEKS                       R6 R0 K5 ["_hoverOutline"]
       45 NAMECALL                         R6 R6 K6 ["Destroy"]
       47 CALL                             R6 1 0
       48 LOADNIL                          R6
       49 SETTABLEKS                       R6 R0 K5 ["_hoverOutline"]
       51 GETIMPORT                        R6 K9 [Instance.new]
       53 LOADK                            R7 K10 ["Frame"]
       54 CALL                             R6 1 1
       55 LOADN                            R7 1
       56 SETTABLEKS                       R7 R6 K11 ["BackgroundTransparency"]
       58 LOADN                            R7 0
       59 SETTABLEKS                       R7 R6 K12 ["BorderSizePixel"]
       61 GETIMPORT                        R7 K15 [UDim2.fromScale]
       63 LOADN                            R8 1
       64 LOADN                            R9 1
       65 CALL                             R7 2 1
       66 SETTABLEKS                       R7 R6 K1 ["Size"]
       68 NEWTABLE                         R7 0 0
       70 SETUPVAL                         R7 4
       71 NEWTABLE                         R7 0 0
       73 SETUPVAL                         R7 5
       74 NEWTABLE                         R7 0 0
       76 SETTABLEKS                       R7 R0 K16 ["_selectionLayer"]
       78 NEWTABLE                         R7 0 0
       80 GETTABLEKS                       R8 R1 K2 ["Children"]
       82 JUMPIFNOT                        R8 ; [+76]
       83 GETTABLEKS                       R8 R1 K2 ["Children"]
       85 LOADNIL                          R9
       86 LOADNIL                          R10
       87 FORGPREP                         R8
       88 DUPTABLE                         R15 K20 [{"name", "size", "color"}]
       89 GETTABLEKS                       R16 R12 K21 ["original"]
       91 GETTABLEKS                       R16 R16 K22 ["Name"]
       93 SETTABLEKS                       R16 R15 K17 ["name"]
       95 GETTABLEKS                       R16 R12 K0 ["layoutSize"]
       97 SETTABLEKS                       R16 R15 K18 ["size"]
       99 GETTABLEKS                       R17 R12 K21 ["original"]
      101 JUMPIFNOT                        R17 ; [+10]
      102 GETTABLEKS                       R17 R12 K21 ["original"]
      104 GETTABLEKS                       R17 R17 K23 ["Color"]
      106 JUMPIFNOT                        R17 ; [+5]
      107 GETTABLEKS                       R16 R12 K21 ["original"]
      109 GETTABLEKS                       R16 R16 K23 ["Color"]
      111 JUMP                             ; [+19]
      112 GETTABLEKS                       R17 R12 K24 ["_ramp"]
      114 JUMPIF                           R17 ; [+12]
      115 GETTABLEKS                       R17 R12 K25 ["colorRamp"]
      117 JUMPIF                           R17 ; [+7]
      118 GETTABLEKS                       R17 R12 K21 ["original"]
      120 JUMPIFNOT                        R17 ; [+4]
      121 GETTABLEKS                       R17 R12 K21 ["original"]
      123 GETTABLEKS                       R17 R17 K25 ["colorRamp"]
      125 JUMPIF                           R17 ; [+1]
      126 GETUPVAL                         R17 0
      127 GETTABLEKS                       R19 R12 K27 ["colorRampIndex"]
      129 ORK                              R18 R19 K26 [1]
      130 GETTABLE                         R16 R17 R18
      131 SETTABLEKS                       R16 R15 K19 ["color"]
      133 FASTCALL2                        TABLE_INSERT R7 R15 ; [+4]
      135 MOVE                             R14 R7
      136 GETIMPORT                        R13 K30 [table.insert]
      138 CALL                             R13 2 0
      139 GETTABLEKS                       R13 R12 K31 ["showHeader"]
      141 JUMPIFNOT                        R13 ; [+8]
      142 MOVE                             R15 R12
      143 MOVE                             R16 R6
      144 MOVE                             R17 R2
      145 LOADN                            R18 1
      146 NAMECALL                         R13 R0 K32 ["renderHeaderNode"]
      148 CALL                             R13 5 0
      149 JUMP                             ; [+7]
      150 MOVE                             R15 R12
      151 MOVE                             R16 R6
      152 MOVE                             R17 R2
      153 LOADN                            R18 1
      154 NAMECALL                         R13 R0 K33 ["renderStandardNode"]
      156 CALL                             R13 5 0
      157 FORGLOOP                         R8 2 ; [-70]
      159 GETUPVAL                         R8 5
      160 LOADNIL                          R9
      161 LOADNIL                          R10
      162 FORGPREP                         R8
      163 MOVE                             R13 R12
      164 LOADNIL                          R14
      165 LOADNIL                          R15
      166 FORGPREP                         R13
      167 SETTABLEKS                       R6 R17 K34 ["Parent"]
      169 FORGLOOP                         R13 2 ; [-3]
      171 FORGLOOP                         R8 2 ; [-9]
      173 GETIMPORT                        R8 K9 [Instance.new]
      175 LOADK                            R9 K10 ["Frame"]
      176 CALL                             R8 1 1
      177 LOADN                            R9 1
      178 SETTABLEKS                       R9 R8 K11 ["BackgroundTransparency"]
      180 LOADN                            R9 0
      181 SETTABLEKS                       R9 R8 K12 ["BorderSizePixel"]
      183 GETIMPORT                        R9 K15 [UDim2.fromScale]
      185 LOADN                            R10 1
      186 LOADN                            R11 1
      187 CALL                             R9 2 1
      188 SETTABLEKS                       R9 R8 K1 ["Size"]
      190 SETTABLEKS                       R6 R8 K34 ["Parent"]
      192 SETTABLEKS                       R8 R0 K35 ["_hoverLayer"]
      194 GETTABLEKS                       R9 R0 K16 ["_selectionLayer"]
      196 LOADNIL                          R10
      197 LOADNIL                          R11
      198 FORGPREP                         R9
      199 SETTABLEKS                       R6 R13 K34 ["Parent"]
      201 FORGLOOP                         R9 2 ; [-3]
      203 GETUPVAL                         R9 4
      204 LOADNIL                          R10
      205 LOADNIL                          R11
      206 FORGPREP                         R9
      207 SETTABLEKS                       R6 R13 K34 ["Parent"]
      209 FORGLOOP                         R9 2 ; [-3]
      211 NEWTABLE                         R9 0 0
      213 SETUPVAL                         R9 4
      214 NEWTABLE                         R9 0 0
      216 SETUPVAL                         R9 5
      217 RETURN                           R6 2

PROTO_20:
        0 RETURN                           R0 0

PROTO_21:
        0 GETTABLEKS                       R4 R0 K0 ["_lastHoveredNode"]
        2 JUMPIFNOTEQ                      R1 R4 ; [+2]
        4 RETURN                           R0 0
        5 GETTABLEKS                       R4 R0 K1 ["_hoverOutline"]
        7 JUMPIFNOT                        R4 ; [+8]
        8 GETTABLEKS                       R4 R0 K1 ["_hoverOutline"]
       10 NAMECALL                         R4 R4 K2 ["Destroy"]
       12 CALL                             R4 1 0
       13 LOADNIL                          R4
       14 SETTABLEKS                       R4 R0 K1 ["_hoverOutline"]
       16 SETTABLEKS                       R1 R0 K0 ["_lastHoveredNode"]
       18 JUMPIFNOT                        R1 ; [+101]
       19 GETTABLEKS                       R4 R1 K3 ["frame"]
       21 JUMPIFNOT                        R4 ; [+98]
       22 GETTABLEKS                       R4 R0 K4 ["_hoverLayer"]
       24 JUMPIFNOT                        R4 ; [+95]
       25 GETTABLEKS                       R5 R1 K5 ["_dimmed"]
       27 JUMPIFNOT                        R5 ; [+13]
       28 GETUPVAL                         R5 0
       29 GETIMPORT                        R8 K8 [Color3.new]
       31 LOADN                            R9 0
       32 LOADN                            R10 0
       33 LOADN                            R11 0
       34 CALL                             R8 3 1
       35 LOADK                            R9 K9 [0.5]
       36 NAMECALL                         R6 R5 K10 ["Lerp"]
       38 CALL                             R6 3 1
       39 MOVE                             R4 R6
       40 JUMP                             ; [+1]
       41 GETUPVAL                         R4 0
       42 GETUPVAL                         R5 1
       43 GETTABLEKS                       R6 R1 K3 ["frame"]
       45 MOVE                             R7 R4
       46 LOADN                            R8 1
       47 LOADN                            R9 1
       48 CALL                             R5 4 1
       49 GETTABLEKS                       R6 R1 K11 ["_isStandardNode"]
       51 JUMPIFNOT                        R6 ; [+62]
       52 GETIMPORT                        R6 K13 [UDim2.new]
       54 GETTABLEKS                       R7 R5 K14 ["Position"]
       56 GETTABLEKS                       R7 R7 K15 ["X"]
       58 GETTABLEKS                       R7 R7 K16 ["Scale"]
       60 GETTABLEKS                       R9 R5 K14 ["Position"]
       62 GETTABLEKS                       R9 R9 K15 ["X"]
       64 GETTABLEKS                       R9 R9 K18 ["Offset"]
       66 ADDK                             R8 R9 K17 [1]
       67 GETTABLEKS                       R9 R5 K14 ["Position"]
       69 GETTABLEKS                       R9 R9 K19 ["Y"]
       71 GETTABLEKS                       R9 R9 K16 ["Scale"]
       73 GETTABLEKS                       R11 R5 K14 ["Position"]
       75 GETTABLEKS                       R11 R11 K19 ["Y"]
       77 GETTABLEKS                       R11 R11 K18 ["Offset"]
       79 ADDK                             R10 R11 K17 [1]
       80 CALL                             R6 4 1
       81 SETTABLEKS                       R6 R5 K14 ["Position"]
       83 GETIMPORT                        R6 K13 [UDim2.new]
       85 GETTABLEKS                       R7 R5 K20 ["Size"]
       87 GETTABLEKS                       R7 R7 K15 ["X"]
       89 GETTABLEKS                       R7 R7 K16 ["Scale"]
       91 GETTABLEKS                       R9 R5 K20 ["Size"]
       93 GETTABLEKS                       R9 R9 K15 ["X"]
       95 GETTABLEKS                       R9 R9 K18 ["Offset"]
       97 SUBK                             R8 R9 K17 [1]
       98 GETTABLEKS                       R9 R5 K20 ["Size"]
      100 GETTABLEKS                       R9 R9 K19 ["Y"]
      102 GETTABLEKS                       R9 R9 K16 ["Scale"]
      104 GETTABLEKS                       R11 R5 K20 ["Size"]
      106 GETTABLEKS                       R11 R11 K19 ["Y"]
      108 GETTABLEKS                       R11 R11 K18 ["Offset"]
      110 SUBK                             R10 R11 K17 [1]
      111 CALL                             R6 4 1
      112 SETTABLEKS                       R6 R5 K20 ["Size"]
      114 GETTABLEKS                       R6 R0 K4 ["_hoverLayer"]
      116 SETTABLEKS                       R6 R5 K21 ["Parent"]
      118 SETTABLEKS                       R5 R0 K1 ["_hoverOutline"]
      120 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 16 0
        3 GETIMPORT                        R1 K2 [Color3.new]
        5 LOADN                            R2 1
        6 LOADN                            R3 1
        7 LOADN                            R4 1
        8 CALL                             R1 3 1
        9 DUPCLOSURE                       R2 K3 [PROTO_0]
       10 GETIMPORT                        R3 K5 [script]
       12 LOADK                            R5 K6 ["SceneAnalysis"]
       13 NAMECALL                         R3 R3 K7 ["FindFirstAncestor"]
       15 CALL                             R3 2 1
       16 GETIMPORT                        R4 K9 [require]
       18 GETTABLEKS                       R5 R3 K10 ["Src"]
       20 GETTABLEKS                       R5 R5 K11 ["Components"]
       22 GETTABLEKS                       R5 R5 K12 ["Treemap"]
       24 GETTABLEKS                       R5 R5 K13 ["TreemapTypes"]
       26 CALL                             R4 1 1
       27 GETIMPORT                        R5 K9 [require]
       29 GETTABLEKS                       R6 R3 K10 ["Src"]
       31 GETTABLEKS                       R6 R6 K14 ["Util"]
       33 GETTABLEKS                       R6 R6 K15 ["formatSize"]
       35 CALL                             R5 1 1
       36 DUPCLOSURE                       R6 K16 [PROTO_1]
       37 CAPTURE                          VAL R5
       38 NEWTABLE                         R7 0 0
       40 LOADN                            R8 0
       41 DUPTABLE                         R9 K42 [{["cellGap"] = 2, ["cornerRadius"] = 2, ["headerBarHeight"] = 22, ["textPadding"] = 4, ["textLineHeight"] = 16, ["textLineGap"] = 2, ["selectionOutlineThickness"] = 2, ["selectionOutlineNudge"] = 2, ["edgePadding"] = 1, ["textLabelHeight"] = 11, ["fontSize"] = 11, ["font"], ["fontBold"], ["fontColor"], ["headerFontColor"], ["headerColor"], ["minWidth"] = 20, ["minHeight"] = 20}]
       42 GETIMPORT                        R10 K46 [Enum.Font.SourceSans]
       44 SETTABLEKS                       R10 R9 K34 ["font"]
       46 GETIMPORT                        R10 K48 [Enum.Font.SourceSansBold]
       48 SETTABLEKS                       R10 R9 K35 ["fontBold"]
       50 GETIMPORT                        R10 K2 [Color3.new]
       52 LOADN                            R11 1
       53 LOADN                            R12 1
       54 LOADN                            R13 1
       55 CALL                             R10 3 1
       56 SETTABLEKS                       R10 R9 K36 ["fontColor"]
       58 GETIMPORT                        R10 K2 [Color3.new]
       60 LOADN                            R11 1
       61 LOADN                            R12 1
       62 LOADN                            R13 1
       63 CALL                             R10 3 1
       64 SETTABLEKS                       R10 R9 K37 ["headerFontColor"]
       66 GETIMPORT                        R10 K2 [Color3.new]
       68 LOADK                            R11 K49 [0.15294117647058825]
       69 LOADK                            R12 K50 [0.1607843137254902]
       70 LOADK                            R13 K51 [0.1803921568627451]
       71 CALL                             R10 3 1
       72 SETTABLEKS                       R10 R9 K38 ["headerColor"]
       74 NEWTABLE                         R10 0 0
       76 NEWTABLE                         R11 0 0
       78 NEWTABLE                         R12 0 0
       80 SETTABLEKS                       R12 R0 K52 ["_selectionLayer"]
       82 LOADNIL                          R12
       83 SETTABLEKS                       R12 R0 K53 ["_hoverOutline"]
       85 NEWCLOSURE                       R12 P2
       86 CAPTURE                          REF R10
       87 GETIMPORT                        R13 K9 [require]
       89 GETTABLEKS                       R14 R3 K10 ["Src"]
       91 GETTABLEKS                       R14 R14 K54 ["Resources"]
       93 GETTABLEKS                       R14 R14 K55 ["ColorRamps"]
       95 CALL                             R13 1 1
       96 GETTABLEKS                       R14 R13 K56 ["Default"]
       98 MOVE                             R15 R14
       99 DUPCLOSURE                       R16 K57 [PROTO_3]
      100 NEWCLOSURE                       R17 P4
      101 CAPTURE                          REF R15
      102 GETIMPORT                        R18 K9 [require]
      104 GETTABLEKS                       R19 R3 K10 ["Src"]
      106 GETTABLEKS                       R19 R19 K14 ["Util"]
      108 GETTABLEKS                       R19 R19 K58 ["abridgePath"]
      110 CALL                             R18 1 1
      111 DUPCLOSURE                       R19 K59 [PROTO_5]
      112 CAPTURE                          VAL R19
      113 DUPCLOSURE                       R20 K60 [PROTO_7]
      114 NEWCLOSURE                       R21 P7
      115 CAPTURE                          VAL R20
      116 CAPTURE                          REF R15
      117 NEWCLOSURE                       R22 P8
      118 CAPTURE                          REF R7
      119 CAPTURE                          REF R8
      120 DUPCLOSURE                       R23 K61 [PROTO_12]
      121 DUPCLOSURE                       R24 K62 [PROTO_13]
      122 NEWCLOSURE                       R25 P11
      123 CAPTURE                          REF R10
      124 CAPTURE                          VAL R9
      125 CAPTURE                          REF R15
      126 CAPTURE                          VAL R23
      127 CAPTURE                          VAL R13
      128 CAPTURE                          VAL R18
      129 CAPTURE                          REF R11
      130 CAPTURE                          VAL R22
      131 SETTABLEKS                       R25 R0 K63 ["renderHeaderNode"]
      133 NEWCLOSURE                       R25 P12
      134 CAPTURE                          REF R10
      135 CAPTURE                          VAL R9
      136 CAPTURE                          VAL R22
      137 CAPTURE                          VAL R18
      138 CAPTURE                          REF R11
      139 CAPTURE                          VAL R23
      140 SETTABLEKS                       R25 R0 K64 ["renderStandardNode"]
      142 NEWCLOSURE                       R25 P13
      143 CAPTURE                          VAL R9
      144 CAPTURE                          REF R15
      145 SETTABLEKS                       R25 R0 K65 ["fillTinybox"]
      147 DUPCLOSURE                       R25 K66 [PROTO_18]
      148 CAPTURE                          VAL R5
      149 CAPTURE                          VAL R25
      150 NEWCLOSURE                       R26 P15
      151 CAPTURE                          REF R15
      152 CAPTURE                          VAL R14
      153 CAPTURE                          VAL R25
      154 CAPTURE                          VAL R20
      155 CAPTURE                          REF R11
      156 CAPTURE                          REF R10
      157 SETTABLEKS                       R26 R0 K67 ["renderTreemap"]
      159 DUPCLOSURE                       R26 K68 [PROTO_20]
      160 SETTABLEKS                       R26 R0 K69 ["highlightGlowNode"]
      162 DUPCLOSURE                       R26 K70 [PROTO_21]
      163 CAPTURE                          VAL R1
      164 CAPTURE                          VAL R23
      165 SETTABLEKS                       R26 R0 K71 ["animateTreemap"]
      167 SETTABLEKS                       R9 R0 K72 ["settings"]
      169 DUPTABLE                         R26 K76 [{"formatNodeValue", "abridgePath", "collectRenderableNodes", "assignColorsByRank"}]
      170 SETTABLEKS                       R6 R26 K73 ["formatNodeValue"]
      172 SETTABLEKS                       R18 R26 K58 ["abridgePath"]
      174 SETTABLEKS                       R19 R26 K74 ["collectRenderableNodes"]
      176 SETTABLEKS                       R21 R26 K75 ["assignColorsByRank"]
      178 SETTABLEKS                       R26 R0 K77 ["_testOnly"]
      180 CLOSEUPVALS                      R7
      181 RETURN                           R0 1
