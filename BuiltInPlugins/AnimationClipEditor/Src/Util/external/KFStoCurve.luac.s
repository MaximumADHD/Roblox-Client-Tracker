PROTO_0:
        0 JUMPIFNOTEQKS                    R1 K0 ["X"] ; [+4]
        2 GETTABLEKS                       R2 R0 K0 ["X"]
        4 RETURN                           R2 1
        5 JUMPIFNOTEQKS                    R1 K1 ["Y"] ; [+4]
        7 GETTABLEKS                       R2 R0 K1 ["Y"]
        9 RETURN                           R2 1
       10 GETTABLEKS                       R2 R0 K2 ["Z"]
       12 RETURN                           R2 1

PROTO_1:
        0 ADDK                             R2 R0 K0 [0.5]
        1 FASTCALL1                        MATH_FLOOR R2 ; [+2]
        2 GETIMPORT                        R1 K3 [math.floor]
        4 CALL                             R1 1 1
        5 RETURN                           R1 1

PROTO_2:
        0 DUPTABLE                         R1 K2 [{"Keyframes", "Data"}]
        1 SETTABLEKS                       R0 R1 K0 ["Keyframes"]
        3 NEWTABLE                         R2 0 0
        5 SETTABLEKS                       R2 R1 K1 ["Data"]
        7 RETURN                           R1 1

PROTO_3:
        0 LOADB                            R2 0
        1 GETTABLEKS                       R3 R1 K0 ["Name"]
        3 JUMPIFNOTEQKS                    R3 K1 ["AnimSaves"] ; [+10]
        5 LOADK                            R4 K2 ["Model"]
        6 NAMECALL                         R2 R1 K3 ["IsA"]
        8 CALL                             R2 2 1
        9 JUMPIF                           R2 ; [+4]
       10 LOADK                            R4 K4 ["ObjectValue"]
       11 NAMECALL                         R2 R1 K3 ["IsA"]
       13 CALL                             R2 2 1
       14 JUMPIF                           R2 ; [+17]
       15 NAMECALL                         R3 R1 K5 ["GetChildren"]
       17 CALL                             R3 1 3
       18 FORGPREP                         R3
       19 FASTCALL2                        TABLE_INSERT R0 R7 ; [+5]
       21 MOVE                             R9 R0
       22 MOVE                             R10 R7
       23 GETIMPORT                        R8 K8 [table.insert]
       25 CALL                             R8 2 0
       26 GETUPVAL                         R8 0
       27 MOVE                             R9 R0
       28 MOVE                             R10 R7
       29 CALL                             R8 2 0
       30 FORGLOOP                         R3 2 ; [-12]
       32 RETURN                           R0 1

PROTO_4:
        0 MOVE                             R1 R0
        1 JUMPIFNOT                        R1 ; [+2]
        2 GETTABLEKS                       R1 R0 K0 ["Parent"]
        4 JUMPIFNOT                        R1 ; [+12]
        5 LOADK                            R5 K1 ["BasePart"]
        6 NAMECALL                         R3 R1 K2 ["IsA"]
        8 CALL                             R3 2 1
        9 JUMPIF                           R3 ; [+5]
       10 LOADK                            R5 K3 ["Attachment"]
       11 NAMECALL                         R3 R1 K2 ["IsA"]
       13 CALL                             R3 2 1
       14 JUMPIFNOT                        R3 ; [+2]
       15 MOVE                             R2 R1
       16 RETURN                           R2 1
       17 LOADNIL                          R2
       18 RETURN                           R2 1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 LOADB                            R3 1
        2 SETTABLE                         R3 R2 R0
        3 JUMPIFNOT                        R1 ; [+6]
        4 GETUPVAL                         R3 1
        5 GETTABLE                         R2 R3 R0
        6 JUMPIFNOTEQKNIL                  R2 ; [+3]
        8 GETUPVAL                         R2 1
        9 SETTABLE                         R1 R2 R0
       10 RETURN                           R0 0

PROTO_6:
        0 NEWTABLE                         R1 0 0
        2 NEWTABLE                         R2 0 0
        4 NEWTABLE                         R3 0 0
        6 NEWTABLE                         R4 0 0
        8 LOADNIL                          R5
        9 GETUPVAL                         R6 0
       10 NEWTABLE                         R7 0 0
       12 MOVE                             R8 R0
       13 CALL                             R6 2 3
       14 FORGPREP                         R6
       15 LOADK                            R13 K0 ["BasePart"]
       16 NAMECALL                         R11 R10 K1 ["IsA"]
       18 CALL                             R11 2 1
       19 JUMPIFNOT                        R11 ; [+8]
       20 FASTCALL2                        TABLE_INSERT R4 R10 ; [+5]
       22 MOVE                             R12 R4
       23 MOVE                             R13 R10
       24 GETIMPORT                        R11 K4 [table.insert]
       26 CALL                             R11 2 0
       27 JUMP                             ; [+81]
       28 LOADK                            R13 K5 ["Bone"]
       29 NAMECALL                         R11 R10 K1 ["IsA"]
       31 CALL                             R11 2 1
       32 JUMPIFNOT                        R11 ; [+4]
       33 GETTABLEKS                       R11 R10 K6 ["Name"]
       35 SETTABLE                         R10 R3 R11
       36 JUMP                             ; [+72]
       37 LOADK                            R13 K7 ["Motor6D"]
       38 NAMECALL                         R11 R10 K1 ["IsA"]
       40 CALL                             R11 2 1
       41 JUMPIFNOT                        R11 ; [+11]
       42 GETTABLEKS                       R11 R10 K8 ["Part1"]
       44 JUMPIFNOT                        R11 ; [+64]
       45 GETTABLEKS                       R12 R10 K8 ["Part1"]
       47 GETTABLE                         R11 R1 R12
       48 JUMPIF                           R11 ; [+60]
       49 GETTABLEKS                       R11 R10 K8 ["Part1"]
       51 SETTABLE                         R10 R1 R11
       52 JUMP                             ; [+56]
       53 LOADK                            R13 K9 ["AnimationConstraint"]
       54 NAMECALL                         R11 R10 K1 ["IsA"]
       56 CALL                             R11 2 1
       57 JUMPIFNOT                        R11 ; [+25]
       58 GETTABLEKS                       R12 R10 K10 ["Attachment1"]
       60 MOVE                             R13 R12
       61 JUMPIFNOT                        R13 ; [+2]
       62 GETTABLEKS                       R13 R12 K11 ["Parent"]
       64 JUMPIFNOT                        R13 ; [+12]
       65 LOADK                            R16 K0 ["BasePart"]
       66 NAMECALL                         R14 R13 K1 ["IsA"]
       68 CALL                             R14 2 1
       69 JUMPIF                           R14 ; [+5]
       70 LOADK                            R16 K12 ["Attachment"]
       71 NAMECALL                         R14 R13 K1 ["IsA"]
       73 CALL                             R14 2 1
       74 JUMPIFNOT                        R14 ; [+2]
       75 MOVE                             R11 R13
       76 JUMP                             ; [+1]
       77 LOADNIL                          R11
       78 JUMPIFNOT                        R11 ; [+30]
       79 GETTABLE                         R12 R2 R11
       80 JUMPIF                           R12 ; [+28]
       81 SETTABLE                         R10 R2 R11
       82 JUMP                             ; [+26]
       83 LOADK                            R13 K13 ["FaceControls"]
       84 NAMECALL                         R11 R10 K1 ["IsA"]
       86 CALL                             R11 2 1
       87 JUMPIFNOT                        R11 ; [+21]
       88 JUMPIFNOTEQKNIL                  R5 ; [+20]
       90 NEWTABLE                         R11 0 0
       92 MOVE                             R12 R10
       93 JUMPIFNOT                        R12 ; [+14]
       94 JUMPIFEQ                         R12 R0 ; [+13]
       96 LOADN                            R15 1
       97 GETTABLEKS                       R16 R12 K6 ["Name"]
       99 FASTCALL3                        TABLE_INSERT R11 R15 R16
      101 MOVE                             R14 R11
      102 GETIMPORT                        R13 K4 [table.insert]
      104 CALL                             R13 3 0
      105 GETTABLEKS                       R12 R12 K11 ["Parent"]
      107 JUMPBACK                         ; [-15]
      108 MOVE                             R5 R11
      109 FORGLOOP                         R6 2 ; [-95]
      111 NEWTABLE                         R6 0 0
      113 NEWTABLE                         R7 0 0
      115 MOVE                             R8 R4
      116 LOADNIL                          R9
      117 LOADNIL                          R10
      118 FORGPREP                         R8
      119 GETTABLEKS                       R13 R12 K6 ["Name"]
      121 GETTABLE                         R14 R1 R12
      122 JUMPIF                           R14 ; [+3]
      123 GETTABLEKS                       R15 R12 K6 ["Name"]
      125 GETTABLE                         R14 R6 R15
      126 SETTABLE                         R14 R6 R13
      127 GETTABLEKS                       R13 R12 K6 ["Name"]
      129 GETTABLE                         R14 R2 R12
      130 JUMPIF                           R14 ; [+3]
      131 GETTABLEKS                       R15 R12 K6 ["Name"]
      133 GETTABLE                         R14 R7 R15
      134 SETTABLE                         R14 R7 R13
      135 FORGLOOP                         R8 2 ; [-17]
      137 NEWTABLE                         R8 0 0
      139 NEWTABLE                         R9 0 0
      141 NEWCLOSURE                       R10 P0
      142 CAPTURE                          VAL R9
      143 CAPTURE                          VAL R8
      144 MOVE                             R11 R6
      145 LOADNIL                          R12
      146 LOADNIL                          R13
      147 FORGPREP                         R11
      148 GETTABLEKS                       R16 R15 K14 ["Part0"]
      150 JUMPIFNOT                        R16 ; [+4]
      151 GETTABLEKS                       R16 R15 K14 ["Part0"]
      153 GETTABLEKS                       R16 R16 K6 ["Name"]
      155 LOADB                            R17 1
      156 SETTABLE                         R17 R9 R14
      157 JUMPIFNOT                        R16 ; [+4]
      158 GETTABLE                         R17 R8 R14
      159 JUMPIFNOTEQKNIL                  R17 ; [+2]
      161 SETTABLE                         R16 R8 R14
      162 GETTABLEKS                       R16 R15 K14 ["Part0"]
      164 JUMPIFNOT                        R16 ; [+6]
      165 GETTABLEKS                       R16 R15 K14 ["Part0"]
      167 GETTABLEKS                       R16 R16 K6 ["Name"]
      169 LOADB                            R17 1
      170 SETTABLE                         R17 R9 R16
      171 FORGLOOP                         R11 2 ; [-24]
      173 MOVE                             R11 R3
      174 LOADNIL                          R12
      175 LOADNIL                          R13
      176 FORGPREP                         R11
      177 GETTABLEKS                       R16 R15 K11 ["Parent"]
      179 JUMPIFNOT                        R16 ; [+4]
      180 GETTABLEKS                       R16 R15 K11 ["Parent"]
      182 GETTABLEKS                       R16 R16 K6 ["Name"]
      184 LOADB                            R17 1
      185 SETTABLE                         R17 R9 R14
      186 JUMPIFNOT                        R16 ; [+4]
      187 GETTABLE                         R17 R8 R14
      188 JUMPIFNOTEQKNIL                  R17 ; [+2]
      190 SETTABLE                         R16 R8 R14
      191 GETTABLEKS                       R16 R15 K11 ["Parent"]
      193 JUMPIFNOT                        R16 ; [+6]
      194 GETTABLEKS                       R16 R15 K11 ["Parent"]
      196 GETTABLEKS                       R16 R16 K6 ["Name"]
      198 LOADB                            R17 1
      199 SETTABLE                         R17 R9 R16
      200 FORGLOOP                         R11 2 ; [-24]
      202 MOVE                             R11 R7
      203 LOADNIL                          R12
      204 LOADNIL                          R13
      205 FORGPREP                         R11
      206 GETTABLEKS                       R16 R15 K15 ["Attachment0"]
      208 MOVE                             R17 R16
      209 JUMPIFNOT                        R17 ; [+7]
      210 GETTABLEKS                       R17 R16 K11 ["Parent"]
      212 JUMPIFNOT                        R17 ; [+4]
      213 GETTABLEKS                       R17 R16 K11 ["Parent"]
      215 GETTABLEKS                       R17 R17 K6 ["Name"]
      217 LOADB                            R18 1
      218 SETTABLE                         R18 R9 R14
      219 JUMPIFNOT                        R17 ; [+4]
      220 GETTABLE                         R18 R8 R14
      221 JUMPIFNOTEQKNIL                  R18 ; [+2]
      223 SETTABLE                         R17 R8 R14
      224 MOVE                             R18 R16
      225 JUMPIFNOT                        R18 ; [+2]
      226 GETTABLEKS                       R18 R16 K11 ["Parent"]
      228 JUMPIFNOT                        R18 ; [+12]
      229 LOADK                            R21 K0 ["BasePart"]
      230 NAMECALL                         R19 R18 K1 ["IsA"]
      232 CALL                             R19 2 1
      233 JUMPIF                           R19 ; [+5]
      234 LOADK                            R21 K12 ["Attachment"]
      235 NAMECALL                         R19 R18 K1 ["IsA"]
      237 CALL                             R19 2 1
      238 JUMPIFNOT                        R19 ; [+2]
      239 MOVE                             R17 R18
      240 JUMP                             ; [+1]
      241 LOADNIL                          R17
      242 JUMPIFNOT                        R17 ; [+4]
      243 GETTABLEKS                       R18 R17 K6 ["Name"]
      245 LOADB                            R19 1
      246 SETTABLE                         R19 R9 R18
      247 FORGLOOP                         R11 2 ; [-42]
      249 DUPTABLE                         R11 K19 [{"ParentOf", "Known", "FaceControlsPath"}]
      250 SETTABLEKS                       R8 R11 K16 ["ParentOf"]
      252 SETTABLEKS                       R9 R11 K17 ["Known"]
      254 SETTABLEKS                       R5 R11 K18 ["FaceControlsPath"]
      256 RETURN                           R11 1

PROTO_7:
        0 NEWTABLE                         R2 0 0
        2 NEWTABLE                         R3 1 0
        4 LOADB                            R4 1
        5 SETTABLE                         R4 R3 R1
        6 GETTABLEKS                       R5 R0 K0 ["ParentOf"]
        8 GETTABLE                         R4 R5 R1
        9 JUMPIFNOT                        R4 ; [+16]
       10 GETTABLE                         R5 R3 R4
       11 JUMPIF                           R5 ; [+14]
       12 LOADB                            R5 1
       13 SETTABLE                         R5 R3 R4
       14 LOADN                            R7 1
       15 FASTCALL3                        TABLE_INSERT R2 R7 R4
       17 MOVE                             R6 R2
       18 MOVE                             R8 R4
       19 GETIMPORT                        R5 K3 [table.insert]
       21 CALL                             R5 3 0
       22 GETTABLEKS                       R5 R0 K0 ["ParentOf"]
       24 GETTABLE                         R4 R5 R4
       25 JUMPBACK                         ; [-17]
       26 RETURN                           R2 1

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["FaceControlsPath"]
        2 JUMPIFEQKNIL                     R1 ; [+19]
        4 LENGTH                           R2 R1
        5 LOADN                            R3 0
        6 JUMPIFNOTLT                      R3 R2 ; [+15]
        8 GETUPVAL                         R2 0
        9 MOVE                             R3 R0
       10 GETTABLEN                        R4 R1 1
       11 CALL                             R2 2 1
       12 GETIMPORT                        R3 K3 [table.move]
       14 MOVE                             R4 R1
       15 LOADN                            R5 1
       16 LENGTH                           R6 R1
       17 LENGTH                           R8 R2
       18 ADDK                             R7 R8 K4 [1]
       19 MOVE                             R8 R2
       20 CALL                             R3 5 0
       21 RETURN                           R2 1
       22 GETUPVAL                         R2 0
       23 MOVE                             R3 R0
       24 LOADK                            R4 K5 ["Head"]
       25 CALL                             R2 2 1
       26 FASTCALL2K                       TABLE_INSERT R2 K5 ; [+5]
       28 MOVE                             R4 R2
       29 LOADK                            R5 K5 ["Head"]
       30 GETIMPORT                        R3 K7 [table.insert]
       32 CALL                             R3 2 0
       33 FASTCALL2K                       TABLE_INSERT R2 K8 ; [+5]
       35 MOVE                             R4 R2
       36 LOADK                            R5 K8 ["FaceControls"]
       37 GETIMPORT                        R3 K7 [table.insert]
       39 CALL                             R3 2 0
       40 RETURN                           R2 1

PROTO_9:
        0 LOADNIL                          R2
        1 LOADK                            R5 K0 ["Keyframe"]
        2 NAMECALL                         R3 R0 K1 ["IsA"]
        4 CALL                             R3 2 1
        5 JUMPIFNOT                        R3 ; [+5]
        6 NAMECALL                         R3 R0 K2 ["GetPoses"]
        8 CALL                             R3 1 1
        9 MOVE                             R2 R3
       10 JUMP                             ; [+20]
       11 LOADK                            R5 K3 ["PoseBase"]
       12 NAMECALL                         R3 R0 K1 ["IsA"]
       14 CALL                             R3 2 1
       15 JUMPIF                           R3 ; [+9]
       16 LOADK                            R5 K4 ["Folder"]
       17 NAMECALL                         R3 R0 K1 ["IsA"]
       19 CALL                             R3 2 1
       20 JUMPIFNOT                        R3 ; [+9]
       21 GETTABLEKS                       R3 R0 K5 ["Name"]
       23 JUMPIFNOTEQKS                    R3 K6 ["FaceControls"] ; [+6]
       25 NAMECALL                         R3 R0 K7 ["GetChildren"]
       27 CALL                             R3 1 1
       28 MOVE                             R2 R3
       29 JUMP                             ; [+1]
       30 RETURN                           R0 0
       31 MOVE                             R3 R2
       32 LOADNIL                          R4
       33 LOADNIL                          R5
       34 FORGPREP                         R3
       35 LOADK                            R10 K3 ["PoseBase"]
       36 NAMECALL                         R8 R7 K1 ["IsA"]
       38 CALL                             R8 2 1
       39 JUMPIFNOT                        R8 ; [+3]
       40 MOVE                             R8 R1
       41 MOVE                             R9 R7
       42 CALL                             R8 1 0
       43 GETUPVAL                         R8 0
       44 MOVE                             R9 R7
       45 MOVE                             R10 R1
       46 CALL                             R8 2 0
       47 FORGLOOP                         R3 2 ; [-13]
       49 RETURN                           R0 0

PROTO_10:
        0 SUB                              R6 R3 R1
        1 JUMPIFNOT                        R5 ; [+2]
        2 LOADN                            R7 1
        3 JUMP                             ; [+5]
        4 GETTABLEKS                       R8 R4 K0 ["Value"]
        6 GETTABLEKS                       R9 R2 K0 ["Value"]
        8 SUB                              R7 R8 R9
        9 GETIMPORT                        R8 K4 [Enum.PoseEasingDirection.Out]
       11 JUMPIFNOTEQ                      R0 R8 ; [+10]
       13 LOADN                            R10 3
       14 MUL                              R9 R10 R7
       15 DIV                              R8 R9 R6
       16 SETTABLEKS                       R8 R2 K5 ["RightSlope"]
       18 LOADN                            R8 0
       19 SETTABLEKS                       R8 R4 K6 ["LeftSlope"]
       21 JUMP                             ; [+8]
       22 LOADN                            R8 0
       23 SETTABLEKS                       R8 R2 K5 ["RightSlope"]
       25 LOADN                            R10 3
       26 MUL                              R9 R10 R7
       27 DIV                              R8 R9 R6
       28 SETTABLEKS                       R8 R4 K6 ["LeftSlope"]
       30 NEWTABLE                         R8 0 0
       32 RETURN                           R8 1

PROTO_11:
        0 NEWTABLE                         R6 0 0
        2 SUB                              R7 R3 R1
        3 JUMPIFNOT                        R5 ; [+2]
        4 LOADN                            R8 1
        5 JUMP                             ; [+5]
        6 GETTABLEKS                       R9 R4 K0 ["Value"]
        8 GETTABLEKS                       R10 R2 K0 ["Value"]
       10 SUB                              R8 R9 R10
       11 LOADN                            R9 1
       12 ADDK                             R9 R9 K1 [1]
       13 ADDK                             R9 R9 K2 [0.5]
       14 ADDK                             R9 R9 K3 [0.25]
       15 LOADK                            R10 K2 [0.5]
       16 MULK                             R11 R9 K4 [2]
       17 LOADN                            R12 1
       18 LOADN                            R13 0
       19 LOADN                            R16 1
       20 LOADN                            R14 3
       21 LOADN                            R15 1
       22 FORNPREP                         R14
       23 DIV                              R17 R12 R9
       24 JUMPIFNOT                        R5 ; [+4]
       25 MULK                             R20 R9 K4 [2]
       26 MULK                             R19 R20 K2 [0.5]
       27 DIV                              R18 R19 R10
       28 JUMP                             ; [+1]
       29 MOVE                             R18 R11
       30 JUMPIFNOT                        R5 ; [+3]
       31 MULK                             R20 R9 K4 [2]
       32 DIV                              R19 R20 R10
       33 JUMP                             ; [+2]
       34 MINUS                            R20 R11
       35 MULK                             R19 R20 K2 [0.5]
       36 DIV                              R21 R10 R9
       37 ADD                              R20 R17 R21
       38 MUL                              R22 R10 R10
       39 SUBRK                            R21 K1 [1] R22
       40 GETIMPORT                        R22 K8 [Enum.PoseEasingDirection.In]
       42 JUMPIFNOTEQ                      R0 R22 ; [+7]
       44 SUBRK                            R17 K1 [1] R17
       45 MOVE                             R22 R19
       46 MOVE                             R19 R18
       47 MOVE                             R18 R22
       48 SUBRK                            R20 K1 [1] R20
       49 SUBRK                            R21 K1 [1] R21
       50 MUL                              R23 R18 R8
       51 DIV                              R22 R23 R7
       52 MUL                              R24 R19 R8
       53 DIV                              R23 R24 R7
       54 MUL                              R26 R17 R7
       55 ADD                              R25 R1 R26
       56 ADDK                             R27 R25 K2 [0.5]
       57 FASTCALL1                        MATH_FLOOR R27 ; [+2]
       58 GETIMPORT                        R26 K11 [math.floor]
       60 CALL                             R26 1 1
       61 MOVE                             R24 R26
       62 DUPTABLE                         R25 K15 [{"Value", "InterpolationMode", "LeftSlope", "RightSlope"}]
       63 GETIMPORT                        R27 K8 [Enum.PoseEasingDirection.In]
       65 JUMPIFNOTEQ                      R0 R27 ; [+4]
       67 GETTABLEKS                       R26 R2 K0 ["Value"]
       69 JUMP                             ; [+2]
       70 GETTABLEKS                       R26 R4 K0 ["Value"]
       72 SETTABLEKS                       R26 R25 K0 ["Value"]
       74 GETIMPORT                        R26 K18 [Enum.KeyInterpolationMode.Cubic]
       76 SETTABLEKS                       R26 R25 K12 ["InterpolationMode"]
       78 SETTABLEKS                       R22 R25 K13 ["LeftSlope"]
       80 SETTABLEKS                       R23 R25 K14 ["RightSlope"]
       82 SETTABLE                         R25 R6 R24
       83 GETIMPORT                        R24 K20 [Enum.PoseEasingDirection.Out]
       85 JUMPIFNOTEQ                      R0 R24 ; [+3]
       87 MOVE                             R13 R23
       88 JUMP                             ; [+1]
       89 MOVE                             R13 R22
       90 MUL                              R26 R20 R7
       91 ADD                              R25 R1 R26
       92 ADDK                             R27 R25 K2 [0.5]
       93 FASTCALL1                        MATH_FLOOR R27 ; [+2]
       94 GETIMPORT                        R26 K11 [math.floor]
       96 CALL                             R26 1 1
       97 MOVE                             R24 R26
       98 DUPTABLE                         R25 K22 [{[1], ["InterpolationMode"], ["LeftSlope"] = 0, ["RightSlope"] = 0}]
       99 JUMPIFNOT                        R5 ; [+9]
      100 GETTABLEKS                       R26 R2 K0 ["Value"]
      102 GETTABLEKS                       R28 R4 K0 ["Value"]
      104 MOVE                             R29 R21
      105 NAMECALL                         R26 R26 K23 ["Lerp"]
      107 CALL                             R26 3 1
      108 JUMP                             ; [+9]
      109 GETTABLEKS                       R27 R2 K0 ["Value"]
      111 GETTABLEKS                       R30 R4 K0 ["Value"]
      113 GETTABLEKS                       R31 R2 K0 ["Value"]
      115 SUB                              R29 R30 R31
      116 MUL                              R28 R21 R29
      117 ADD                              R26 R27 R28
      118 SETTABLEKS                       R26 R25 K0 ["Value"]
      120 GETIMPORT                        R26 K18 [Enum.KeyInterpolationMode.Cubic]
      122 SETTABLEKS                       R26 R25 K12 ["InterpolationMode"]
      124 SETTABLE                         R25 R6 R24
      125 MULK                             R24 R10 K4 [2]
      126 ADD                              R12 R12 R24
      127 MULK                             R10 R10 K2 [0.5]
      128 MULK                             R11 R11 K2 [0.5]
      129 FORNLOOP                         R14
      130 GETIMPORT                        R14 K8 [Enum.PoseEasingDirection.In]
      132 JUMPIFNOTEQ                      R0 R14 ; [+11]
      134 JUMPIFNOT                        R5 ; [+2]
      135 MOVE                             R14 R13
      136 JUMP                             ; [+1]
      137 MINUS                            R14 R13
      138 SETTABLEKS                       R14 R2 K14 ["RightSlope"]
      140 LOADN                            R14 0
      141 SETTABLEKS                       R14 R4 K13 ["LeftSlope"]
      143 RETURN                           R6 1
      144 LOADN                            R14 0
      145 SETTABLEKS                       R14 R2 K14 ["RightSlope"]
      147 JUMPIFNOT                        R5 ; [+2]
      148 MOVE                             R14 R13
      149 JUMP                             ; [+1]
      150 MINUS                            R14 R13
      151 SETTABLEKS                       R14 R4 K13 ["LeftSlope"]
      153 RETURN                           R6 1

PROTO_12:
        0 NEWTABLE                         R6 0 0
        2 SUB                              R7 R3 R1
        3 JUMPIFNOT                        R5 ; [+2]
        4 LOADN                            R8 1
        5 JUMP                             ; [+5]
        6 GETTABLEKS                       R9 R4 K0 ["Value"]
        8 GETTABLEKS                       R10 R2 K0 ["Value"]
       10 SUB                              R8 R9 R10
       11 LOADN                            R11 1
       12 LOADK                            R9 K1 [6.666666666666667]
       13 LOADN                            R10 1
       14 FORNPREP                         R9
       15 LOADK                            R13 K2 [-0.015260114346405299]
       16 DIVK                             R14 R11 K1 [6.666666666666667]
       17 ADD                              R12 R13 R14
       18 LOADN                            R16 2
       19 LOADN                            R18 -10
       20 MUL                              R17 R18 R12
       21 FASTCALL2                        MATH_POW R16 R17 ; [+3]
       23 GETIMPORT                        R15 K6 [math.pow]
       25 CALL                             R15 2 1
       26 LOADK                            R18 K7 [20.943951023931955]
       27 MUL                              R17 R18 R12
       28 FASTCALL1                        MATH_COS R17 ; [+2]
       29 GETIMPORT                        R16 K9 [math.cos]
       31 CALL                             R16 1 1
       32 MUL                              R14 R15 R16
       33 SUBRK                            R13 K3 [1] R14
       34 GETIMPORT                        R14 K13 [Enum.PoseEasingDirection.In]
       36 JUMPIFNOTEQ                      R0 R14 ; [+3]
       38 SUBRK                            R12 K3 [1] R12
       39 SUBRK                            R13 K3 [1] R13
       40 MUL                              R16 R12 R7
       41 ADD                              R15 R1 R16
       42 ADDK                             R17 R15 K14 [0.5]
       43 FASTCALL1                        MATH_FLOOR R17 ; [+2]
       44 GETIMPORT                        R16 K16 [math.floor]
       46 CALL                             R16 1 1
       47 MOVE                             R14 R16
       48 DUPTABLE                         R15 K21 [{[1], ["InterpolationMode"], ["LeftSlope"] = 0, ["RightSlope"] = 0}]
       49 JUMPIFNOT                        R5 ; [+9]
       50 GETTABLEKS                       R16 R2 K0 ["Value"]
       52 GETTABLEKS                       R18 R4 K0 ["Value"]
       54 MOVE                             R19 R13
       55 NAMECALL                         R16 R16 K22 ["Lerp"]
       57 CALL                             R16 3 1
       58 JUMP                             ; [+9]
       59 GETTABLEKS                       R17 R2 K0 ["Value"]
       61 GETTABLEKS                       R20 R4 K0 ["Value"]
       63 GETTABLEKS                       R21 R2 K0 ["Value"]
       65 SUB                              R19 R20 R21
       66 MUL                              R18 R13 R19
       67 ADD                              R16 R17 R18
       68 SETTABLEKS                       R16 R15 K0 ["Value"]
       70 GETIMPORT                        R16 K25 [Enum.KeyInterpolationMode.Cubic]
       72 SETTABLEKS                       R16 R15 K17 ["InterpolationMode"]
       74 SETTABLE                         R15 R6 R14
       75 FORNLOOP                         R9
       76 GETIMPORT                        R9 K13 [Enum.PoseEasingDirection.In]
       78 JUMPIFNOTEQ                      R0 R9 ; [+10]
       80 LOADN                            R9 0
       81 SETTABLEKS                       R9 R2 K20 ["RightSlope"]
       83 LOADK                            R11 K26 [6.931471805599453]
       84 MUL                              R10 R11 R8
       85 DIV                              R9 R10 R7
       86 SETTABLEKS                       R9 R4 K18 ["LeftSlope"]
       88 RETURN                           R6 1
       89 LOADK                            R11 K26 [6.931471805599453]
       90 MUL                              R10 R11 R8
       91 DIV                              R9 R10 R7
       92 SETTABLEKS                       R9 R2 K20 ["RightSlope"]
       94 LOADN                            R9 0
       95 SETTABLEKS                       R9 R4 K18 ["LeftSlope"]
       97 RETURN                           R6 1

PROTO_13:
        0 GETUPVAL                         R8 0
        1 GETTABLE                         R7 R8 R1
        2 SETTABLEKS                       R7 R4 K0 ["InterpolationMode"]
        4 GETIMPORT                        R7 K4 [Enum.PoseEasingDirection.InOut]
        6 JUMPIFNOTEQ                      R2 R7 ; [+66]
        8 GETIMPORT                        R7 K7 [Enum.PoseEasingStyle.Constant]
       10 JUMPIFEQ                         R1 R7 ; [+62]
       12 GETIMPORT                        R7 K9 [Enum.PoseEasingStyle.Linear]
       14 JUMPIFEQ                         R1 R7 ; [+58]
       16 ADD                              R9 R3 R5
       17 MULK                             R8 R9 K10 [0.5]
       18 ADDK                             R10 R8 K10 [0.5]
       19 FASTCALL1                        MATH_FLOOR R10 ; [+2]
       20 GETIMPORT                        R9 K13 [math.floor]
       22 CALL                             R9 1 1
       23 MOVE                             R7 R9
       24 DUPTABLE                         R8 K15 [{"Value"}]
       25 JUMPIFNOT                        R0 ; [+9]
       26 GETTABLEKS                       R9 R4 K14 ["Value"]
       28 GETTABLEKS                       R11 R6 K14 ["Value"]
       30 LOADK                            R12 K10 [0.5]
       31 NAMECALL                         R9 R9 K16 ["Lerp"]
       33 CALL                             R9 3 1
       34 JUMP                             ; [+6]
       35 GETTABLEKS                       R11 R4 K14 ["Value"]
       37 GETTABLEKS                       R12 R6 K14 ["Value"]
       39 ADD                              R10 R11 R12
       40 MULK                             R9 R10 K10 [0.5]
       41 SETTABLEKS                       R9 R8 K14 ["Value"]
       43 GETUPVAL                         R9 1
       44 MOVE                             R10 R0
       45 MOVE                             R11 R1
       46 GETIMPORT                        R12 K18 [Enum.PoseEasingDirection.In]
       48 MOVE                             R13 R3
       49 MOVE                             R14 R4
       50 MOVE                             R15 R7
       51 MOVE                             R16 R8
       52 CALL                             R9 7 1
       53 GETUPVAL                         R10 1
       54 MOVE                             R11 R0
       55 MOVE                             R12 R1
       56 GETIMPORT                        R13 K20 [Enum.PoseEasingDirection.Out]
       58 MOVE                             R14 R7
       59 MOVE                             R15 R8
       60 MOVE                             R16 R5
       61 MOVE                             R17 R6
       62 CALL                             R10 7 3
       63 FORGPREP                         R10
       64 SETTABLE                         R14 R9 R13
       65 FORGLOOP                         R10 2 ; [-2]
       67 GETIMPORT                        R10 K22 [Enum.PoseEasingStyle.Elastic]
       69 JUMPIFEQ                         R1 R10 ; [+2]
       71 SETTABLE                         R8 R9 R7
       72 RETURN                           R9 1
       73 GETUPVAL                         R8 2
       74 GETTABLE                         R7 R8 R1
       75 JUMPIFNOT                        R7 ; [+9]
       76 MOVE                             R8 R7
       77 MOVE                             R9 R2
       78 MOVE                             R10 R3
       79 MOVE                             R11 R4
       80 MOVE                             R12 R5
       81 MOVE                             R13 R6
       82 MOVE                             R14 R0
       83 CALL                             R8 6 -1
       84 RETURN                           R8 -1
       85 NEWTABLE                         R8 0 0
       87 RETURN                           R8 1

PROTO_14:
        0 GETTABLEKS                       R2 R0 K0 ["Keyframes"]
        2 GETTABLEKS                       R3 R0 K1 ["Data"]
        4 GETIMPORT                        R4 K4 [table.clone]
        6 MOVE                             R5 R2
        7 CALL                             R4 1 1
        8 MOVE                             R5 R4
        9 LOADNIL                          R6
       10 LOADNIL                          R7
       11 FORGPREP                         R5
       12 GETTABLE                         R10 R3 R9
       13 GETTABLEKS                       R11 R10 K5 ["EasingStyle"]
       15 LENGTH                           R12 R4
       16 JUMPIFNOTLT                      R8 R12 ; [+32]
       18 ADDK                             R13 R8 K6 [1]
       19 GETTABLE                         R12 R4 R13
       20 GETUPVAL                         R13 0
       21 MOVE                             R14 R1
       22 MOVE                             R15 R11
       23 GETTABLEKS                       R16 R10 K7 ["EasingDirection"]
       25 MOVE                             R17 R9
       26 MOVE                             R18 R10
       27 MOVE                             R19 R12
       28 GETTABLE                         R20 R3 R12
       29 CALL                             R13 7 1
       30 MOVE                             R14 R13
       31 LOADNIL                          R15
       32 LOADNIL                          R16
       33 FORGPREP                         R14
       34 JUMPIFNOTLT                      R9 R17 ; [+11]
       36 JUMPIFNOTLT                      R17 R12 ; [+9]
       38 FASTCALL2                        TABLE_INSERT R2 R17 ; [+5]
       40 MOVE                             R20 R2
       41 MOVE                             R21 R17
       42 GETIMPORT                        R19 K9 [table.insert]
       44 CALL                             R19 2 0
       45 SETTABLE                         R18 R3 R17
       46 FORGLOOP                         R14 2 ; [-13]
       48 JUMP                             ; [+4]
       49 GETUPVAL                         R13 1
       50 GETTABLE                         R12 R13 R11
       51 SETTABLEKS                       R12 R10 K10 ["InterpolationMode"]
       53 FORGLOOP                         R5 2 ; [-42]
       55 GETIMPORT                        R5 K12 [table.sort]
       57 MOVE                             R6 R2
       58 CALL                             R5 1 0
       59 RETURN                           R0 0

PROTO_15:
        0 GETTABLEKS                       R1 R0 K0 ["Z"]
        2 GETTABLEKS                       R2 R0 K1 ["Y"]
        4 GETTABLEKS                       R3 R0 K2 ["X"]
        6 RETURN                           R1 3

PROTO_16:
        0 GETTABLEKS                       R1 R0 K0 ["Y"]
        2 GETTABLEKS                       R2 R0 K1 ["Z"]
        4 GETTABLEKS                       R3 R0 K2 ["X"]
        6 RETURN                           R1 3

PROTO_17:
        0 GETTABLEKS                       R1 R0 K0 ["Z"]
        2 GETTABLEKS                       R2 R0 K1 ["X"]
        4 GETTABLEKS                       R3 R0 K2 ["Y"]
        6 RETURN                           R1 3

PROTO_18:
        0 GETTABLEKS                       R1 R0 K0 ["X"]
        2 GETTABLEKS                       R2 R0 K1 ["Z"]
        4 GETTABLEKS                       R3 R0 K2 ["Y"]
        6 RETURN                           R1 3

PROTO_19:
        0 GETTABLEKS                       R1 R0 K0 ["Y"]
        2 GETTABLEKS                       R2 R0 K1 ["X"]
        4 GETTABLEKS                       R3 R0 K2 ["Z"]
        6 RETURN                           R1 3

PROTO_20:
        0 GETTABLEKS                       R1 R0 K0 ["X"]
        2 GETTABLEKS                       R2 R0 K1 ["Y"]
        4 GETTABLEKS                       R3 R0 K2 ["Z"]
        6 RETURN                           R1 3

PROTO_21:
        0 FASTCALL3                        VECTOR R2 R1 R0
        2 MOVE                             R4 R2
        3 MOVE                             R5 R1
        4 MOVE                             R6 R0
        5 GETIMPORT                        R3 K2 [Vector3.new]
        7 CALL                             R3 3 1
        8 RETURN                           R3 1

PROTO_22:
        0 FASTCALL3                        VECTOR R2 R0 R1
        2 MOVE                             R4 R2
        3 MOVE                             R5 R0
        4 MOVE                             R6 R1
        5 GETIMPORT                        R3 K2 [Vector3.new]
        7 CALL                             R3 3 1
        8 RETURN                           R3 1

PROTO_23:
        0 FASTCALL3                        VECTOR R1 R2 R0
        2 MOVE                             R4 R1
        3 MOVE                             R5 R2
        4 MOVE                             R6 R0
        5 GETIMPORT                        R3 K2 [Vector3.new]
        7 CALL                             R3 3 1
        8 RETURN                           R3 1

PROTO_24:
        0 FASTCALL3                        VECTOR R0 R2 R1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R2
        4 MOVE                             R6 R1
        5 GETIMPORT                        R3 K2 [Vector3.new]
        7 CALL                             R3 3 1
        8 RETURN                           R3 1

PROTO_25:
        0 FASTCALL3                        VECTOR R1 R0 R2
        2 MOVE                             R4 R1
        3 MOVE                             R5 R0
        4 MOVE                             R6 R2
        5 GETIMPORT                        R3 K2 [Vector3.new]
        7 CALL                             R3 3 1
        8 RETURN                           R3 1

PROTO_26:
        0 FASTCALL3                        VECTOR R0 R1 R2
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 MOVE                             R6 R2
        5 GETIMPORT                        R3 K2 [Vector3.new]
        7 CALL                             R3 3 1
        8 RETURN                           R3 1

PROTO_27:
        0 SUB                              R5 R0 R1
        1 DIVK                             R4 R5 K1 [6.283185307179586]
        2 ADDK                             R3 R4 K0 [0.5]
        3 FASTCALL1                        MATH_FLOOR R3 ; [+2]
        4 GETIMPORT                        R2 K4 [math.floor]
        6 CALL                             R2 1 1
        7 MULK                             R5 R2 K6 [3.141592653589793]
        8 MULK                             R4 R5 K5 [2]
        9 ADD                              R3 R1 R4
       10 RETURN                           R3 1

PROTO_28:
        0 MOVE                             R6 R0
        1 NAMECALL                         R4 R2 K0 ["ToEulerAngles"]
        3 CALL                             R4 2 -1
        4 FASTCALL                         VECTOR ; [+2]
        5 GETIMPORT                        R3 K3 [Vector3.new]
        7 CALL                             R3 -1 1
        8 JUMPIF                           R1 ; [+1]
        9 RETURN                           R3 1
       10 GETUPVAL                         R5 0
       11 GETTABLE                         R4 R5 R0
       12 MOVE                             R5 R3
       13 CALL                             R4 1 3
       14 GETUPVAL                         R8 0
       15 GETTABLE                         R7 R8 R0
       16 MOVE                             R8 R1
       17 CALL                             R7 1 3
       18 ADDK                             R10 R4 K4 [3.141592653589793]
       19 SUBRK                            R11 K4 [3.141592653589793] R5
       20 ADDK                             R12 R6 K4 [3.141592653589793]
       21 MOVE                             R13 R4
       22 SUB                              R17 R7 R13
       23 DIVK                             R16 R17 K6 [6.283185307179586]
       24 ADDK                             R15 R16 K5 [0.5]
       25 FASTCALL1                        MATH_FLOOR R15 ; [+2]
       26 GETIMPORT                        R14 K9 [math.floor]
       28 CALL                             R14 1 1
       29 MULK                             R16 R14 K4 [3.141592653589793]
       30 MULK                             R15 R16 K10 [2]
       31 ADD                              R4 R13 R15
       32 MOVE                             R13 R10
       33 SUB                              R17 R7 R13
       34 DIVK                             R16 R17 K6 [6.283185307179586]
       35 ADDK                             R15 R16 K5 [0.5]
       36 FASTCALL1                        MATH_FLOOR R15 ; [+2]
       37 GETIMPORT                        R14 K9 [math.floor]
       39 CALL                             R14 1 1
       40 MULK                             R16 R14 K4 [3.141592653589793]
       41 MULK                             R15 R16 K10 [2]
       42 ADD                              R10 R13 R15
       43 MOVE                             R13 R5
       44 SUB                              R17 R8 R13
       45 DIVK                             R16 R17 K6 [6.283185307179586]
       46 ADDK                             R15 R16 K5 [0.5]
       47 FASTCALL1                        MATH_FLOOR R15 ; [+2]
       48 GETIMPORT                        R14 K9 [math.floor]
       50 CALL                             R14 1 1
       51 MULK                             R16 R14 K4 [3.141592653589793]
       52 MULK                             R15 R16 K10 [2]
       53 ADD                              R5 R13 R15
       54 MOVE                             R13 R11
       55 SUB                              R17 R8 R13
       56 DIVK                             R16 R17 K6 [6.283185307179586]
       57 ADDK                             R15 R16 K5 [0.5]
       58 FASTCALL1                        MATH_FLOOR R15 ; [+2]
       59 GETIMPORT                        R14 K9 [math.floor]
       61 CALL                             R14 1 1
       62 MULK                             R16 R14 K4 [3.141592653589793]
       63 MULK                             R15 R16 K10 [2]
       64 ADD                              R11 R13 R15
       65 MOVE                             R13 R6
       66 SUB                              R17 R9 R13
       67 DIVK                             R16 R17 K6 [6.283185307179586]
       68 ADDK                             R15 R16 K5 [0.5]
       69 FASTCALL1                        MATH_FLOOR R15 ; [+2]
       70 GETIMPORT                        R14 K9 [math.floor]
       72 CALL                             R14 1 1
       73 MULK                             R16 R14 K4 [3.141592653589793]
       74 MULK                             R15 R16 K10 [2]
       75 ADD                              R6 R13 R15
       76 MOVE                             R13 R12
       77 SUB                              R17 R9 R13
       78 DIVK                             R16 R17 K6 [6.283185307179586]
       79 ADDK                             R15 R16 K5 [0.5]
       80 FASTCALL1                        MATH_FLOOR R15 ; [+2]
       81 GETIMPORT                        R14 K9 [math.floor]
       83 CALL                             R14 1 1
       84 MULK                             R16 R14 K4 [3.141592653589793]
       85 MULK                             R15 R16 K10 [2]
       86 ADD                              R12 R13 R15
       87 SUB                              R16 R7 R4
       88 POWK                             R15 R16 K10 [2]
       89 SUB                              R17 R8 R5
       90 POWK                             R16 R17 K10 [2]
       91 ADD                              R14 R15 R16
       92 SUB                              R16 R9 R6
       93 POWK                             R15 R16 K10 [2]
       94 ADD                              R13 R14 R15
       95 SUB                              R17 R7 R10
       96 POWK                             R16 R17 K10 [2]
       97 SUB                              R18 R8 R11
       98 POWK                             R17 R18 K10 [2]
       99 ADD                              R15 R16 R17
      100 SUB                              R17 R9 R12
      101 POWK                             R16 R17 K10 [2]
      102 ADD                              R14 R15 R16
      103 JUMPIFNOTLE                      R13 R14 ; [+8]
      105 GETUPVAL                         R16 1
      106 GETTABLE                         R15 R16 R0
      107 MOVE                             R16 R4
      108 MOVE                             R17 R5
      109 MOVE                             R18 R6
      110 CALL                             R15 3 -1
      111 RETURN                           R15 -1
      112 GETUPVAL                         R16 1
      113 GETTABLE                         R15 R16 R0
      114 MOVE                             R16 R10
      115 MOVE                             R17 R11
      116 MOVE                             R18 R12
      117 CALL                             R15 3 -1
      118 RETURN                           R15 -1

PROTO_29:
        0 GETTABLEKS                       R2 R0 K0 ["Keyframes"]
        2 GETTABLEKS                       R3 R0 K1 ["Data"]
        4 DUPTABLE                         R4 K5 [{"X", "Y", "Z"}]
        5 GETIMPORT                        R6 K8 [table.clone]
        7 MOVE                             R7 R2
        8 CALL                             R6 1 1
        9 DUPTABLE                         R5 K9 [{"Keyframes", "Data"}]
       10 SETTABLEKS                       R6 R5 K0 ["Keyframes"]
       12 NEWTABLE                         R7 0 0
       14 SETTABLEKS                       R7 R5 K1 ["Data"]
       16 SETTABLEKS                       R5 R4 K2 ["X"]
       18 GETIMPORT                        R6 K8 [table.clone]
       20 MOVE                             R7 R2
       21 CALL                             R6 1 1
       22 DUPTABLE                         R5 K9 [{"Keyframes", "Data"}]
       23 SETTABLEKS                       R6 R5 K0 ["Keyframes"]
       25 NEWTABLE                         R7 0 0
       27 SETTABLEKS                       R7 R5 K1 ["Data"]
       29 SETTABLEKS                       R5 R4 K3 ["Y"]
       31 GETIMPORT                        R6 K8 [table.clone]
       33 MOVE                             R7 R2
       34 CALL                             R6 1 1
       35 DUPTABLE                         R5 K9 [{"Keyframes", "Data"}]
       36 SETTABLEKS                       R6 R5 K0 ["Keyframes"]
       38 NEWTABLE                         R7 0 0
       40 SETTABLEKS                       R7 R5 K1 ["Data"]
       42 SETTABLEKS                       R5 R4 K4 ["Z"]
       44 LOADNIL                          R5
       45 MOVE                             R6 R2
       46 LOADNIL                          R7
       47 LOADNIL                          R8
       48 FORGPREP                         R6
       49 GETTABLE                         R11 R3 R10
       50 GETUPVAL                         R12 0
       51 MOVE                             R13 R1
       52 MOVE                             R14 R5
       53 GETTABLEKS                       R15 R11 K10 ["Value"]
       55 CALL                             R12 3 1
       56 MOVE                             R5 R12
       57 GETUPVAL                         R12 1
       58 LOADNIL                          R13
       59 LOADNIL                          R14
       60 FORGPREP                         R12
       61 GETTABLE                         R17 R4 R16
       62 GETTABLEKS                       R17 R17 K1 ["Data"]
       64 DUPTABLE                         R18 K12 [{"Value", "InterpolationMode"}]
       65 JUMPIFNOTEQKS                    R16 K2 ["X"] ; [+4]
       67 GETTABLEKS                       R19 R5 K2 ["X"]
       69 JUMP                             ; [+7]
       70 JUMPIFNOTEQKS                    R16 K3 ["Y"] ; [+4]
       72 GETTABLEKS                       R19 R5 K3 ["Y"]
       74 JUMP                             ; [+2]
       75 GETTABLEKS                       R19 R5 K4 ["Z"]
       77 SETTABLEKS                       R19 R18 K10 ["Value"]
       79 GETTABLEKS                       R19 R11 K11 ["InterpolationMode"]
       81 SETTABLEKS                       R19 R18 K11 ["InterpolationMode"]
       83 SETTABLE                         R18 R17 R10
       84 FORGLOOP                         R12 2 ; [-24]
       86 FORGLOOP                         R6 2 ; [-38]
       88 GETUPVAL                         R6 1
       89 LOADNIL                          R7
       90 LOADNIL                          R8
       91 FORGPREP                         R6
       92 GETTABLE                         R11 R4 R10
       93 GETTABLEKS                       R11 R11 K1 ["Data"]
       95 MOVE                             R12 R2
       96 LOADNIL                          R13
       97 LOADNIL                          R14
       98 FORGPREP                         R12
       99 SUBK                             R18 R15 K13 [1]
      100 GETTABLE                         R17 R2 R18
      101 ADDK                             R19 R15 K13 [1]
      102 GETTABLE                         R18 R2 R19
      103 GETTABLE                         R19 R3 R16
      104 GETTABLE                         R20 R11 R16
      105 GETTABLEKS                       R21 R19 K14 ["LeftSlope"]
      107 JUMPIFEQKNIL                     R21 ; [+13]
      109 JUMPIFNOT                        R17 ; [+11]
      110 GETTABLEKS                       R22 R19 K14 ["LeftSlope"]
      112 GETTABLEKS                       R24 R20 K10 ["Value"]
      114 GETTABLE                         R25 R11 R17
      115 GETTABLEKS                       R25 R25 K10 ["Value"]
      117 SUB                              R23 R24 R25
      118 MUL                              R21 R22 R23
      119 SETTABLEKS                       R21 R20 K14 ["LeftSlope"]
      121 GETTABLEKS                       R21 R19 K15 ["RightSlope"]
      123 JUMPIFEQKNIL                     R21 ; [+13]
      125 JUMPIFNOT                        R18 ; [+11]
      126 GETTABLEKS                       R22 R19 K15 ["RightSlope"]
      128 GETTABLE                         R24 R11 R18
      129 GETTABLEKS                       R24 R24 K10 ["Value"]
      131 GETTABLEKS                       R25 R20 K10 ["Value"]
      133 SUB                              R23 R24 R25
      134 MUL                              R21 R22 R23
      135 SETTABLEKS                       R21 R20 K15 ["RightSlope"]
      137 FORGLOOP                         R12 2 ; [-39]
      139 FORGLOOP                         R6 2 ; [-48]
      141 RETURN                           R4 1

PROTO_30:
        0 SUB                              R4 R0 R1
        1 FASTCALL1                        MATH_ABS R4 ; [+2]
        2 GETIMPORT                        R3 K2 [math.abs]
        4 CALL                             R3 1 1
        5 LOADK                            R4 K3 [0.0001]
        6 JUMPIFLT                         R3 R4 ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 RETURN                           R2 1

PROTO_31:
        0 NEWTABLE                         R2 0 1
        2 NAMECALL                         R3 R0 K0 ["GetComponents"]
        4 CALL                             R3 1 -1
        5 SETLIST                          R2 R3 -1 [1]
        7 NEWTABLE                         R3 0 1
        9 NAMECALL                         R4 R1 K0 ["GetComponents"]
       11 CALL                             R4 1 -1
       12 SETLIST                          R3 R4 -1 [1]
       14 LOADN                            R6 1
       15 LOADN                            R4 12
       16 LOADN                            R5 1
       17 FORNPREP                         R4
       18 GETTABLE                         R8 R2 R6
       19 GETTABLE                         R9 R3 R6
       20 SUB                              R11 R8 R9
       21 FASTCALL1                        MATH_ABS R11 ; [+2]
       22 GETIMPORT                        R10 K3 [math.abs]
       24 CALL                             R10 1 1
       25 LOADK                            R11 K4 [0.0001]
       26 JUMPIFLT                         R10 R11 ; [+2]
       28 LOADB                            R7 0 +1
       29 LOADB                            R7 1
       30 JUMPIF                           R7 ; [+2]
       31 LOADB                            R7 0
       32 RETURN                           R7 1
       33 FORNLOOP                         R4
       34 LOADB                            R4 1
       35 RETURN                           R4 1

PROTO_32:
        0 GETTABLEKS                       R2 R0 K0 ["Keyframes"]
        2 GETTABLEKS                       R3 R0 K1 ["Data"]
        4 GETTABLEN                        R4 R2 1
        5 JUMPIFNOTEQKNIL                  R4 ; [+2]
        7 RETURN                           R0 0
        8 JUMPIFNOT                        R1 ; [+2]
        9 GETUPVAL                         R4 0
       10 JUMP                             ; [+1]
       11 GETUPVAL                         R4 1
       12 GETTABLEN                        R5 R2 1
       13 GETTABLE                         R6 R3 R5
       14 LOADNIL                          R7
       15 NEWTABLE                         R8 0 0
       17 LOADN                            R11 2
       18 LENGTH                           R9 R2
       19 LOADN                            R10 1
       20 FORNPREP                         R9
       21 GETTABLE                         R12 R2 R11
       22 MOVE                             R13 R4
       23 GETTABLE                         R14 R3 R12
       24 GETTABLEKS                       R14 R14 K2 ["Value"]
       26 GETTABLEKS                       R15 R6 K2 ["Value"]
       28 CALL                             R13 2 1
       29 JUMPIFNOT                        R13 ; [+3]
       30 LOADB                            R13 1
       31 SETTABLE                         R13 R8 R12
       32 JUMP                             ; [+7]
       33 JUMPIFEQ                         R12 R5 ; [+6]
       35 JUMPIFNOT                        R7 ; [+2]
       36 LOADNIL                          R13
       37 SETTABLE                         R13 R8 R7
       38 MOVE                             R5 R12
       39 GETTABLE                         R6 R3 R5
       40 MOVE                             R7 R12
       41 FORNLOOP                         R9
       42 JUMPIFNOT                        R7 ; [+4]
       43 JUMPIFEQ                         R7 R5 ; [+3]
       45 LOADNIL                          R9
       46 SETTABLE                         R9 R8 R7
       47 NEWTABLE                         R9 0 0
       49 MOVE                             R10 R2
       50 LOADNIL                          R11
       51 LOADNIL                          R12
       52 FORGPREP                         R10
       53 GETTABLE                         R15 R8 R14
       54 JUMPIFNOT                        R15 ; [+3]
       55 LOADNIL                          R15
       56 SETTABLE                         R15 R3 R14
       57 JUMP                             ; [+7]
       58 FASTCALL2                        TABLE_INSERT R9 R14 ; [+5]
       60 MOVE                             R16 R9
       61 MOVE                             R17 R14
       62 GETIMPORT                        R15 K5 [table.insert]
       64 CALL                             R15 2 0
       65 FORGLOOP                         R10 2 ; [-13]
       67 SETTABLEKS                       R9 R0 K0 ["Keyframes"]
       69 LENGTH                           R10 R9
       70 JUMPIFNOTEQKN                    R10 K6 [2] ; [+32]
       72 GETTABLEN                        R11 R9 1
       73 GETTABLE                         R10 R3 R11
       74 GETTABLEKS                       R10 R10 K2 ["Value"]
       76 JUMPIFNOT                        R1 ; [+4]
       77 GETIMPORT                        R11 K9 [CFrame.new]
       79 CALL                             R11 0 1
       80 JUMP                             ; [+1]
       81 LOADN                            R11 0
       82 MOVE                             R12 R4
       83 MOVE                             R13 R10
       84 GETTABLEN                        R15 R9 2
       85 GETTABLE                         R14 R3 R15
       86 GETTABLEKS                       R14 R14 K2 ["Value"]
       88 CALL                             R12 2 1
       89 JUMPIFNOT                        R12 ; [+13]
       90 MOVE                             R12 R4
       91 MOVE                             R13 R10
       92 MOVE                             R14 R11
       93 CALL                             R12 2 1
       94 JUMPIFNOT                        R12 ; [+8]
       95 NEWTABLE                         R12 0 0
       97 SETTABLEKS                       R12 R0 K1 ["Data"]
       99 NEWTABLE                         R12 0 0
      101 SETTABLEKS                       R12 R0 K0 ["Keyframes"]
      103 RETURN                           R0 0

PROTO_33:
        0 DUPTABLE                         R1 K3 [{"X", "Y", "Z"}]
        1 GETIMPORT                        R3 K6 [table.clone]
        3 GETTABLEKS                       R4 R0 K7 ["Keyframes"]
        5 CALL                             R3 1 1
        6 DUPTABLE                         R2 K9 [{"Keyframes", "Data"}]
        7 SETTABLEKS                       R3 R2 K7 ["Keyframes"]
        9 NEWTABLE                         R4 0 0
       11 SETTABLEKS                       R4 R2 K8 ["Data"]
       13 SETTABLEKS                       R2 R1 K0 ["X"]
       15 GETIMPORT                        R3 K6 [table.clone]
       17 GETTABLEKS                       R4 R0 K7 ["Keyframes"]
       19 CALL                             R3 1 1
       20 DUPTABLE                         R2 K9 [{"Keyframes", "Data"}]
       21 SETTABLEKS                       R3 R2 K7 ["Keyframes"]
       23 NEWTABLE                         R4 0 0
       25 SETTABLEKS                       R4 R2 K8 ["Data"]
       27 SETTABLEKS                       R2 R1 K1 ["Y"]
       29 GETIMPORT                        R3 K6 [table.clone]
       31 GETTABLEKS                       R4 R0 K7 ["Keyframes"]
       33 CALL                             R3 1 1
       34 DUPTABLE                         R2 K9 [{"Keyframes", "Data"}]
       35 SETTABLEKS                       R3 R2 K7 ["Keyframes"]
       37 NEWTABLE                         R4 0 0
       39 SETTABLEKS                       R4 R2 K8 ["Data"]
       41 SETTABLEKS                       R2 R1 K2 ["Z"]
       43 GETTABLEKS                       R2 R0 K7 ["Keyframes"]
       45 LOADNIL                          R3
       46 LOADNIL                          R4
       47 FORGPREP                         R2
       48 GETTABLEKS                       R8 R0 K8 ["Data"]
       50 GETTABLE                         R7 R8 R6
       51 GETTABLEKS                       R8 R7 K10 ["Value"]
       53 GETTABLEKS                       R8 R8 K11 ["Position"]
       55 GETUPVAL                         R9 0
       56 LOADNIL                          R10
       57 LOADNIL                          R11
       58 FORGPREP                         R9
       59 GETIMPORT                        R14 K6 [table.clone]
       61 MOVE                             R15 R7
       62 CALL                             R14 1 1
       63 JUMPIFNOTEQKS                    R13 K0 ["X"] ; [+4]
       65 GETTABLEKS                       R15 R8 K0 ["X"]
       67 JUMP                             ; [+7]
       68 JUMPIFNOTEQKS                    R13 K1 ["Y"] ; [+4]
       70 GETTABLEKS                       R15 R8 K1 ["Y"]
       72 JUMP                             ; [+2]
       73 GETTABLEKS                       R15 R8 K2 ["Z"]
       75 SETTABLEKS                       R15 R14 K10 ["Value"]
       77 GETTABLE                         R15 R1 R13
       78 GETTABLEKS                       R15 R15 K8 ["Data"]
       80 SETTABLE                         R14 R15 R6
       81 FORGLOOP                         R9 2 ; [-23]
       83 FORGLOOP                         R2 2 ; [-36]
       85 RETURN                           R1 1

PROTO_34:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 GETTABLEKS                       R3 R0 K3 ["Keyframes"]
        4 CALL                             R2 1 1
        5 DUPTABLE                         R1 K5 [{"Keyframes", "Data"}]
        6 SETTABLEKS                       R2 R1 K3 ["Keyframes"]
        8 NEWTABLE                         R3 0 0
       10 SETTABLEKS                       R3 R1 K4 ["Data"]
       12 GETTABLEKS                       R2 R0 K3 ["Keyframes"]
       14 LOADNIL                          R3
       15 LOADNIL                          R4
       16 FORGPREP                         R2
       17 GETIMPORT                        R7 K2 [table.clone]
       19 GETTABLEKS                       R9 R0 K4 ["Data"]
       21 GETTABLE                         R8 R9 R6
       22 CALL                             R7 1 1
       23 GETTABLEKS                       R8 R7 K6 ["Value"]
       25 GETTABLEKS                       R10 R8 K7 ["Position"]
       27 SUB                              R9 R8 R10
       28 SETTABLEKS                       R9 R7 K6 ["Value"]
       30 GETTABLEKS                       R9 R1 K4 ["Data"]
       32 SETTABLE                         R7 R9 R6
       33 FORGLOOP                         R2 2 ; [-17]
       35 RETURN                           R1 1

PROTO_35:
        0 LOADNIL                          R3
        1 GETTABLEKS                       R4 R0 K0 ["Keyframes"]
        3 LOADNIL                          R5
        4 LOADNIL                          R6
        5 FORGPREP                         R4
        6 GETTABLEKS                       R10 R0 K1 ["Data"]
        8 GETTABLE                         R9 R10 R8
        9 MOVE                             R10 R2
       10 DIVK                             R11 R8 K2 [2400]
       11 GETTABLEKS                       R12 R9 K3 ["Value"]
       13 GETTABLEKS                       R13 R9 K4 ["InterpolationMode"]
       15 JUMPIF                           R13 ; [+2]
       16 GETIMPORT                        R13 K8 [Enum.KeyInterpolationMode.Cubic]
       18 CALL                             R10 3 1
       19 JUMPIFNOT                        R3 ; [+15]
       20 GETTABLEKS                       R11 R3 K4 ["InterpolationMode"]
       22 GETIMPORT                        R12 K8 [Enum.KeyInterpolationMode.Cubic]
       24 JUMPIFNOTEQ                      R11 R12 ; [+10]
       26 GETTABLEKS                       R11 R9 K9 ["LeftSlope"]
       28 JUMPIFNOT                        R11 ; [+6]
       29 GETTABLEKS                       R12 R9 K9 ["LeftSlope"]
       31 MULK                             R11 R12 K2 [2400]
       32 SETTABLEKS                       R11 R10 K10 ["LeftTangent"]
       34 JUMP                             ; [+3]
       35 LOADNIL                          R11
       36 SETTABLEKS                       R11 R10 K10 ["LeftTangent"]
       38 GETTABLEKS                       R11 R9 K4 ["InterpolationMode"]
       40 GETIMPORT                        R12 K8 [Enum.KeyInterpolationMode.Cubic]
       42 JUMPIFNOTEQ                      R11 R12 ; [+11]
       44 GETTABLEKS                       R12 R9 K11 ["RightSlope"]
       46 JUMPIFNOT                        R12 ; [+4]
       47 GETTABLEKS                       R12 R9 K11 ["RightSlope"]
       49 MULK                             R11 R12 K2 [2400]
       50 JUMP                             ; [+1]
       51 LOADNIL                          R11
       52 SETTABLEKS                       R11 R10 K12 ["RightTangent"]
       54 MOVE                             R13 R10
       55 NAMECALL                         R11 R1 K13 ["InsertKey"]
       57 CALL                             R11 2 0
       58 MOVE                             R3 R9
       59 FORGLOOP                         R4 2 ; [-54]
       61 RETURN                           R0 0

PROTO_36:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R5 R0 K0 ["X"]
        3 MOVE                             R6 R1
        4 GETIMPORT                        R7 K3 [FloatCurveKey.new]
        6 CALL                             R4 3 0
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R5 R0 K4 ["Y"]
       10 MOVE                             R6 R2
       11 GETIMPORT                        R7 K3 [FloatCurveKey.new]
       13 CALL                             R4 3 0
       14 GETUPVAL                         R4 0
       15 GETTABLEKS                       R5 R0 K5 ["Z"]
       17 MOVE                             R6 R3
       18 GETIMPORT                        R7 K3 [FloatCurveKey.new]
       20 CALL                             R4 3 0
       21 RETURN                           R0 0

PROTO_37:
        0 MOVE                             R2 R0
        1 MOVE                             R3 R1
        2 LOADNIL                          R4
        3 LOADNIL                          R5
        4 FORGPREP                         R3
        5 MOVE                             R10 R7
        6 NAMECALL                         R8 R2 K0 ["FindFirstChild"]
        8 CALL                             R8 2 1
        9 JUMPIF                           R8 ; [+9]
       10 GETIMPORT                        R9 K3 [Instance.new]
       12 LOADK                            R10 K4 ["Folder"]
       13 CALL                             R9 1 1
       14 SETTABLEKS                       R7 R9 K5 ["Name"]
       16 SETTABLEKS                       R2 R9 K6 ["Parent"]
       18 MOVE                             R8 R9
       19 MOVE                             R2 R8
       20 FORGLOOP                         R3 2 ; [-16]
       22 RETURN                           R2 1

PROTO_38:
        0 GETUPVAL                         R4 0
        1 MOVE                             R5 R0
        2 CALL                             R4 1 1
        3 GETUPVAL                         R5 1
        4 LOADNIL                          R6
        5 LOADNIL                          R7
        6 FORGPREP                         R5
        7 GETTABLE                         R10 R4 R9
        8 GETUPVAL                         R11 2
        9 MOVE                             R12 R10
       10 LOADB                            R13 0
       11 CALL                             R11 2 0
       12 GETUPVAL                         R11 3
       13 MOVE                             R12 R10
       14 LOADB                            R13 0
       15 CALL                             R11 2 0
       16 FORGLOOP                         R5 2 ; [-10]
       18 GETIMPORT                        R5 K2 [Instance.new]
       20 LOADK                            R6 K3 ["Vector3Curve"]
       21 CALL                             R5 1 1
       22 NAMECALL                         R6 R5 K4 ["X"]
       24 CALL                             R6 1 1
       25 NAMECALL                         R7 R5 K5 ["Y"]
       27 CALL                             R7 1 1
       28 NAMECALL                         R8 R5 K6 ["Z"]
       30 CALL                             R8 1 1
       31 GETUPVAL                         R9 4
       32 GETTABLEKS                       R10 R4 K4 ["X"]
       34 MOVE                             R11 R6
       35 GETIMPORT                        R12 K8 [FloatCurveKey.new]
       37 CALL                             R9 3 0
       38 GETUPVAL                         R9 4
       39 GETTABLEKS                       R10 R4 K5 ["Y"]
       41 MOVE                             R11 R7
       42 GETIMPORT                        R12 K8 [FloatCurveKey.new]
       44 CALL                             R9 3 0
       45 GETUPVAL                         R9 4
       46 GETTABLEKS                       R10 R4 K6 ["Z"]
       48 MOVE                             R11 R8
       49 GETIMPORT                        R12 K8 [FloatCurveKey.new]
       51 CALL                             R9 3 0
       52 LOADK                            R6 K9 ["Position"]
       53 SETTABLEKS                       R6 R5 K10 ["Name"]
       55 SETTABLEKS                       R1 R5 K11 ["Parent"]
       57 GETUPVAL                         R6 5
       58 MOVE                             R7 R0
       59 CALL                             R6 1 1
       60 GETUPVAL                         R7 2
       61 MOVE                             R8 R6
       62 LOADB                            R9 1
       63 CALL                             R7 2 0
       64 LOADNIL                          R7
       65 JUMPIFNOTEQKS                    R2 K12 ["Euler"] ; [+53]
       67 GETUPVAL                         R8 6
       68 MOVE                             R9 R6
       69 MOVE                             R10 R3
       70 CALL                             R8 2 1
       71 GETUPVAL                         R9 1
       72 LOADNIL                          R10
       73 LOADNIL                          R11
       74 FORGPREP                         R9
       75 GETUPVAL                         R14 3
       76 GETTABLE                         R15 R8 R13
       77 LOADB                            R16 0
       78 CALL                             R14 2 0
       79 FORGLOOP                         R9 2 ; [-5]
       81 GETIMPORT                        R9 K2 [Instance.new]
       83 LOADK                            R10 K13 ["EulerRotationCurve"]
       84 CALL                             R9 1 1
       85 SETTABLEKS                       R3 R9 K14 ["RotationOrder"]
       87 NAMECALL                         R10 R9 K4 ["X"]
       89 CALL                             R10 1 1
       90 NAMECALL                         R11 R9 K5 ["Y"]
       92 CALL                             R11 1 1
       93 NAMECALL                         R12 R9 K6 ["Z"]
       95 CALL                             R12 1 1
       96 GETUPVAL                         R13 4
       97 GETTABLEKS                       R14 R8 K4 ["X"]
       99 MOVE                             R15 R10
      100 GETIMPORT                        R16 K8 [FloatCurveKey.new]
      102 CALL                             R13 3 0
      103 GETUPVAL                         R13 4
      104 GETTABLEKS                       R14 R8 K5 ["Y"]
      106 MOVE                             R15 R11
      107 GETIMPORT                        R16 K8 [FloatCurveKey.new]
      109 CALL                             R13 3 0
      110 GETUPVAL                         R13 4
      111 GETTABLEKS                       R14 R8 K6 ["Z"]
      113 MOVE                             R15 R12
      114 GETIMPORT                        R16 K8 [FloatCurveKey.new]
      116 CALL                             R13 3 0
      117 MOVE                             R7 R9
      118 JUMP                             ; [+15]
      119 GETUPVAL                         R8 3
      120 MOVE                             R9 R6
      121 LOADB                            R10 1
      122 CALL                             R8 2 0
      123 GETIMPORT                        R8 K2 [Instance.new]
      125 LOADK                            R9 K15 ["RotationCurve"]
      126 CALL                             R8 1 1
      127 GETUPVAL                         R9 4
      128 MOVE                             R10 R6
      129 MOVE                             R11 R8
      130 GETIMPORT                        R12 K17 [RotationCurveKey.new]
      132 CALL                             R9 3 0
      133 MOVE                             R7 R8
      134 LOADK                            R8 K18 ["Rotation"]
      135 SETTABLEKS                       R8 R7 K10 ["Name"]
      137 SETTABLEKS                       R1 R7 K11 ["Parent"]
      139 RETURN                           R0 0

PROTO_39:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 LOADB                            R7 1
        5 JUMPIFEQKS                       R4 K0 ["rotationType"] ; [+8]
        7 LOADB                            R7 1
        8 JUMPIFEQKS                       R4 K1 ["eulerOrder"] ; [+5]
       10 JUMPIFEQKS                       R4 K2 ["frameRate"] ; [+2]
       12 LOADB                            R7 0 +1
       13 LOADB                            R7 1
       14 LOADK                            R8 K3 ["KFStoCurve: unknown option \"%*\""]
       15 FASTCALL1                        TOSTRING R4 ; [+3]
       16 MOVE                             R11 R4
       17 GETIMPORT                        R10 K5 [tostring]
       19 CALL                             R10 1 1
       20 NAMECALL                         R8 R8 K6 ["format"]
       22 CALL                             R8 2 1
       23 FASTCALL2                        ASSERT R7 R8 ; [+3]
       25 GETIMPORT                        R6 K8 [assert]
       27 CALL                             R6 2 0
       28 FORGLOOP                         R1 1 ; [-25]
       30 LOADB                            R2 1
       31 GETTABLEKS                       R3 R0 K0 ["rotationType"]
       33 JUMPIFEQKNIL                     R3 ; [+12]
       35 LOADB                            R2 1
       36 GETTABLEKS                       R3 R0 K0 ["rotationType"]
       38 JUMPIFEQKS                       R3 K9 ["Quaternion"] ; [+7]
       40 GETTABLEKS                       R3 R0 K0 ["rotationType"]
       42 JUMPIFEQKS                       R3 K10 ["Euler"] ; [+2]
       44 LOADB                            R2 0 +1
       45 LOADB                            R2 1
       46 FASTCALL2K                       ASSERT R2 K11 ; [+4]
       48 LOADK                            R3 K11 ["KFStoCurve: rotationType must be \"Quaternion\" or \"Euler\""]
       49 GETIMPORT                        R1 K8 [assert]
       51 CALL                             R1 2 0
       52 LOADB                            R2 1
       53 GETTABLEKS                       R3 R0 K1 ["eulerOrder"]
       55 JUMPIFEQKNIL                     R3 ; [+20]
       57 LOADB                            R2 0
       58 GETTABLEKS                       R4 R0 K1 ["eulerOrder"]
       60 FASTCALL1                        TYPEOF R4 ; [+2]
       61 GETIMPORT                        R3 K13 [typeof]
       63 CALL                             R3 1 1
       64 JUMPIFNOTEQKS                    R3 K14 ["EnumItem"] ; [+11]
       66 GETTABLEKS                       R3 R0 K1 ["eulerOrder"]
       68 GETTABLEKS                       R3 R3 K15 ["EnumType"]
       70 GETIMPORT                        R4 K18 [Enum.RotationOrder]
       72 JUMPIFEQ                         R3 R4 ; [+2]
       74 LOADB                            R2 0 +1
       75 LOADB                            R2 1
       76 FASTCALL2K                       ASSERT R2 K19 ; [+4]
       78 LOADK                            R3 K19 ["KFStoCurve: eulerOrder must be an Enum.RotationOrder"]
       79 GETIMPORT                        R1 K8 [assert]
       81 CALL                             R1 2 0
       82 LOADB                            R2 1
       83 GETTABLEKS                       R3 R0 K2 ["frameRate"]
       85 JUMPIFEQKNIL                     R3 ; [+17]
       87 LOADB                            R2 0
       88 GETTABLEKS                       R4 R0 K2 ["frameRate"]
       90 FASTCALL1                        TYPEOF R4 ; [+2]
       91 GETIMPORT                        R3 K13 [typeof]
       93 CALL                             R3 1 1
       94 JUMPIFNOTEQKS                    R3 K20 ["number"] ; [+8]
       96 GETTABLEKS                       R3 R0 K2 ["frameRate"]
       98 LOADN                            R4 0
       99 JUMPIFLT                         R4 R3 ; [+2]
      101 LOADB                            R2 0 +1
      102 LOADB                            R2 1
      103 FASTCALL2K                       ASSERT R2 K21 ; [+4]
      105 LOADK                            R3 K21 ["KFStoCurve: frameRate must be a positive number"]
      106 GETIMPORT                        R1 K8 [assert]
      108 CALL                             R1 2 0
      109 RETURN                           R0 0

PROTO_40:
        0 GETTABLEKS                       R4 R0 K0 ["Data"]
        2 GETTABLE                         R3 R4 R1
        3 JUMPIFNOTEQKNIL                  R3 ; [+9]
        5 GETTABLEKS                       R4 R0 K1 ["Keyframes"]
        7 FASTCALL2                        TABLE_INSERT R4 R1 ; [+4]
        9 MOVE                             R5 R1
       10 GETIMPORT                        R3 K4 [table.insert]
       12 CALL                             R3 2 0
       13 GETTABLEKS                       R3 R0 K0 ["Data"]
       15 SETTABLE                         R2 R3 R1
       16 RETURN                           R0 0

PROTO_41:
        0 GETTABLEKS                       R3 R0 K0 ["Time"]
        2 GETTABLEKS                       R4 R1 K0 ["Time"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_42:
        0 GETTABLEKS                       R1 R0 K0 ["Name"]
        2 JUMPIFEQKS                       R1 K1 ["HumanoidRootPart"] ; [+5]
        4 GETTABLEKS                       R2 R0 K2 ["Weight"]
        6 JUMPIFNOTEQKN                    R2 K3 [0] ; [+2]
        8 RETURN                           R0 0
        9 GETUPVAL                         R3 0
       10 GETTABLE                         R2 R3 R1
       11 JUMPIFNOTEQKNIL                  R2 ; [+28]
       13 LOADK                            R5 K4 ["Pose"]
       14 NAMECALL                         R3 R0 K5 ["IsA"]
       16 CALL                             R3 2 1
       17 JUMPIFNOT                        R3 ; [+8]
       18 GETUPVAL                         R5 1
       19 GETTABLEKS                       R5 R5 K6 ["Known"]
       21 GETTABLE                         R4 R5 R1
       22 JUMPIF                           R4 ; [+3]
       23 GETUPVAL                         R4 2
       24 LOADB                            R5 1
       25 SETTABLE                         R5 R4 R1
       26 DUPTABLE                         R4 K10 [{"IsCFrame", "Keyframes", "Data"}]
       27 SETTABLEKS                       R3 R4 K7 ["IsCFrame"]
       29 NEWTABLE                         R5 0 0
       31 SETTABLEKS                       R5 R4 K8 ["Keyframes"]
       33 NEWTABLE                         R5 0 0
       35 SETTABLEKS                       R5 R4 K9 ["Data"]
       37 MOVE                             R2 R4
       38 GETUPVAL                         R4 0
       39 SETTABLE                         R2 R4 R1
       40 GETUPVAL                         R4 3
       41 DUPTABLE                         R5 K14 [{"Value", "EasingStyle", "EasingDirection"}]
       42 LOADK                            R9 K4 ["Pose"]
       43 NAMECALL                         R7 R0 K5 ["IsA"]
       45 CALL                             R7 2 1
       46 JUMPIFNOT                        R7 ; [+3]
       47 GETTABLEKS                       R6 R0 K15 ["CFrame"]
       49 JUMP                             ; [+2]
       50 GETTABLEKS                       R6 R0 K11 ["Value"]
       52 SETTABLEKS                       R6 R5 K11 ["Value"]
       54 GETTABLEKS                       R6 R0 K12 ["EasingStyle"]
       56 SETTABLEKS                       R6 R5 K12 ["EasingStyle"]
       58 GETTABLEKS                       R6 R0 K13 ["EasingDirection"]
       60 SETTABLEKS                       R6 R5 K13 ["EasingDirection"]
       62 GETTABLEKS                       R7 R2 K9 ["Data"]
       64 GETTABLE                         R6 R7 R4
       65 JUMPIFNOTEQKNIL                  R6 ; [+9]
       67 GETTABLEKS                       R7 R2 K8 ["Keyframes"]
       69 FASTCALL2                        TABLE_INSERT R7 R4 ; [+4]
       71 MOVE                             R8 R4
       72 GETIMPORT                        R6 K18 [table.insert]
       74 CALL                             R6 2 0
       75 GETTABLEKS                       R6 R2 K9 ["Data"]
       77 SETTABLE                         R5 R6 R4
       78 RETURN                           R0 0

PROTO_43:
        0 NAMECALL                         R3 R0 K0 ["GetKeyframes"]
        2 CALL                             R3 1 1
        3 GETIMPORT                        R4 K3 [table.sort]
        5 MOVE                             R5 R3
        6 DUPCLOSURE                       R6 K4 [PROTO_41]
        7 CALL                             R4 2 0
        8 NEWTABLE                         R4 0 0
       10 NEWTABLE                         R5 0 0
       12 NEWTABLE                         R6 0 0
       14 NEWTABLE                         R7 0 0
       16 NEWTABLE                         R8 0 0
       18 LOADNIL                          R9
       19 MOVE                             R10 R3
       20 LOADNIL                          R11
       21 LOADNIL                          R12
       22 FORGPREP                         R10
       23 MOVE                             R15 R2
       24 GETTABLEKS                       R16 R14 K5 ["Time"]
       26 CALL                             R15 1 1
       27 JUMPIFNOTEQ                      R15 R9 ; [+23]
       29 LENGTH                           R17 R8
       30 GETTABLE                         R16 R8 R17
       31 JUMPIFNOT                        R16 ; [+10]
       32 GETTABLEKS                       R17 R16 K6 ["Tick"]
       34 JUMPIFNOTEQ                      R17 R15 ; [+7]
       36 GETTABLEKS                       R17 R16 K7 ["Count"]
       38 ADDK                             R17 R17 K8 [1]
       39 SETTABLEKS                       R17 R16 K7 ["Count"]
       41 JUMP                             ; [+9]
       42 DUPTABLE                         R19 K10 [{["Tick"], ["Count"] = 2}]
       43 SETTABLEKS                       R15 R19 K6 ["Tick"]
       45 FASTCALL2                        TABLE_INSERT R8 R19 ; [+4]
       47 MOVE                             R18 R8
       48 GETIMPORT                        R17 K12 [table.insert]
       50 CALL                             R17 2 0
       51 MOVE                             R9 R15
       52 GETUPVAL                         R16 0
       53 MOVE                             R17 R14
       54 NEWCLOSURE                       R18 P1
       55 CAPTURE                          VAL R4
       56 CAPTURE                          VAL R1
       57 CAPTURE                          VAL R7
       58 CAPTURE                          VAL R15
       59 CALL                             R16 2 0
       60 NEWTABLE                         R16 0 0
       62 NAMECALL                         R17 R14 K13 ["GetChildren"]
       64 CALL                             R17 1 3
       65 FORGPREP                         R17
       66 LOADK                            R24 K14 ["KeyframeMarker"]
       67 NAMECALL                         R22 R21 K15 ["IsA"]
       69 CALL                             R22 2 1
       70 JUMPIFNOT                        R22 ; [+20]
       71 GETTABLEKS                       R23 R21 K16 ["Name"]
       73 GETTABLE                         R22 R16 R23
       74 JUMPIF                           R22 ; [+16]
       75 GETTABLEKS                       R22 R21 K16 ["Name"]
       77 LOADB                            R23 1
       78 SETTABLE                         R23 R16 R22
       79 GETTABLEKS                       R23 R21 K16 ["Name"]
       81 GETTABLE                         R22 R5 R23
       82 JUMPIF                           R22 ; [+2]
       83 NEWTABLE                         R22 0 0
       85 GETTABLEKS                       R23 R21 K16 ["Name"]
       87 SETTABLE                         R22 R5 R23
       88 GETTABLEKS                       R23 R21 K17 ["Value"]
       90 SETTABLE                         R23 R22 R15
       91 FORGLOOP                         R17 2 ; [-26]
       93 GETTABLEKS                       R17 R14 K16 ["Name"]
       95 JUMPIFEQKS                       R17 K18 ["Keyframe"] ; [+4]
       97 GETTABLEKS                       R17 R14 K16 ["Name"]
       99 SETTABLE                         R17 R6 R15
      100 FORGLOOP                         R10 2 ; [-78]
      102 LENGTH                           R11 R3
      103 GETTABLE                         R10 R3 R11
      104 JUMPIFNOT                        R10 ; [+54]
      105 NAMECALL                         R12 R10 K13 ["GetChildren"]
      107 CALL                             R12 1 1
      108 LENGTH                           R11 R12
      109 JUMPIFNOTEQKN                    R11 K19 [0] ; [+49]
      111 MOVE                             R11 R2
      112 GETTABLEKS                       R12 R10 K5 ["Time"]
      114 CALL                             R11 1 1
      115 MOVE                             R12 R4
      116 LOADNIL                          R13
      117 LOADNIL                          R14
      118 FORGPREP                         R12
      119 DUPTABLE                         R17 K22 [{"Value", "EasingStyle", "EasingDirection"}]
      120 GETTABLEKS                       R19 R16 K23 ["Data"]
      122 GETTABLEKS                       R21 R16 K24 ["Keyframes"]
      124 GETTABLEKS                       R23 R16 K24 ["Keyframes"]
      126 LENGTH                           R22 R23
      127 GETTABLE                         R20 R21 R22
      128 GETTABLE                         R18 R19 R20
      129 GETTABLEKS                       R18 R18 K17 ["Value"]
      131 SETTABLEKS                       R18 R17 K17 ["Value"]
      133 GETIMPORT                        R18 K28 [Enum.PoseEasingStyle.Linear]
      135 SETTABLEKS                       R18 R17 K20 ["EasingStyle"]
      137 GETIMPORT                        R18 K31 [Enum.PoseEasingDirection.In]
      139 SETTABLEKS                       R18 R17 K21 ["EasingDirection"]
      141 GETTABLEKS                       R19 R16 K23 ["Data"]
      143 GETTABLE                         R18 R19 R11
      144 JUMPIFNOTEQKNIL                  R18 ; [+9]
      146 GETTABLEKS                       R19 R16 K24 ["Keyframes"]
      148 FASTCALL2                        TABLE_INSERT R19 R11 ; [+4]
      150 MOVE                             R20 R11
      151 GETIMPORT                        R18 K12 [table.insert]
      153 CALL                             R18 2 0
      154 GETTABLEKS                       R18 R16 K23 ["Data"]
      156 SETTABLE                         R17 R18 R11
      157 FORGLOOP                         R12 2 ; [-39]
      159 GETIMPORT                        R11 K33 [next]
      161 MOVE                             R12 R6
      162 CALL                             R11 1 1
      163 JUMPIFNOT                        R11 ; [+2]
      164 SETTABLEKS                       R6 R5 K34 ["NamedKeyframeEvent"]
      166 DUPTABLE                         R11 K39 [{"Tracks", "MarkerChannels", "Unmapped", "Merged"}]
      167 SETTABLEKS                       R4 R11 K35 ["Tracks"]
      169 SETTABLEKS                       R5 R11 K36 ["MarkerChannels"]
      171 SETTABLEKS                       R7 R11 K37 ["Unmapped"]
      173 SETTABLEKS                       R8 R11 K38 ["Merged"]
      175 RETURN                           R11 1

PROTO_44:
        0 NEWTABLE                         R3 0 0
        2 GETIMPORT                        R4 K1 [next]
        4 GETTABLEKS                       R5 R0 K2 ["Unmapped"]
        6 CALL                             R4 1 1
        7 JUMPIFNOT                        R4 ; [+37]
        8 NEWTABLE                         R4 0 0
       10 GETTABLEKS                       R5 R0 K2 ["Unmapped"]
       12 LOADNIL                          R6
       13 LOADNIL                          R7
       14 FORGPREP                         R5
       15 FASTCALL2                        TABLE_INSERT R4 R8 ; [+5]
       17 MOVE                             R11 R4
       18 MOVE                             R12 R8
       19 GETIMPORT                        R10 K5 [table.insert]
       21 CALL                             R10 2 0
       22 FORGLOOP                         R5 1 ; [-8]
       24 GETIMPORT                        R5 K7 [table.sort]
       26 MOVE                             R6 R4
       27 CALL                             R5 1 0
       28 LOADK                            R7 K8 ["poses with no matching part in rig \"%*\" were placed at the root: %*"]
       29 GETTABLEKS                       R9 R1 K9 ["Name"]
       31 GETIMPORT                        R10 K11 [table.concat]
       33 MOVE                             R11 R4
       34 LOADK                            R12 K12 [", "]
       35 CALL                             R10 2 1
       36 NAMECALL                         R7 R7 K13 ["format"]
       38 CALL                             R7 3 1
       39 FASTCALL2                        TABLE_INSERT R3 R7 ; [+4]
       41 MOVE                             R6 R3
       42 GETIMPORT                        R5 K5 [table.insert]
       44 CALL                             R5 2 0
       45 GETTABLEKS                       R5 R0 K14 ["Merged"]
       47 LENGTH                           R4 R5
       48 LOADN                            R5 0
       49 JUMPIFNOTLT                      R5 R4 ; [+39]
       51 NEWTABLE                         R4 0 0
       53 GETTABLEKS                       R5 R0 K14 ["Merged"]
       55 LOADNIL                          R6
       56 LOADNIL                          R7
       57 FORGPREP                         R5
       58 MOVE                             R11 R4
       59 GETIMPORT                        R12 K16 [string.format]
       61 LOADK                            R13 K17 ["%.4gs (x%d)"]
       62 GETTABLEKS                       R15 R9 K19 ["Tick"]
       64 DIVK                             R14 R15 K18 [2400]
       65 GETTABLEKS                       R15 R9 K20 ["Count"]
       67 CALL                             R12 3 -1
       68 FASTCALL                         TABLE_INSERT ; [+2]
       69 GETIMPORT                        R10 K5 [table.insert]
       71 CALL                             R10 -1 0
       72 FORGLOOP                         R5 2 ; [-15]
       74 LOADK                            R7 K21 ["merged keyframes that snapped to the same time (later keyframe wins): %*"]
       75 GETIMPORT                        R9 K11 [table.concat]
       77 MOVE                             R10 R4
       78 LOADK                            R11 K12 [", "]
       79 CALL                             R9 2 1
       80 NAMECALL                         R7 R7 K13 ["format"]
       82 CALL                             R7 2 1
       83 FASTCALL2                        TABLE_INSERT R3 R7 ; [+4]
       85 MOVE                             R6 R3
       86 GETIMPORT                        R5 K5 [table.insert]
       88 CALL                             R5 2 0
       89 LENGTH                           R4 R3
       90 LOADN                            R5 0
       91 JUMPIFNOTLT                      R5 R4 ; [+15]
       93 GETIMPORT                        R4 K23 [warn]
       95 LOADK                            R5 K24 ["KFStoCurve \"%*\": %*"]
       96 GETTABLEKS                       R7 R2 K9 ["Name"]
       98 GETIMPORT                        R8 K11 [table.concat]
      100 MOVE                             R9 R3
      101 LOADK                            R10 K25 ["; "]
      102 CALL                             R8 2 1
      103 NAMECALL                         R5 R5 K13 ["format"]
      105 CALL                             R5 3 1
      106 CALL                             R4 1 0
      107 RETURN                           R0 0

PROTO_45:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+10]
        2 GETUPVAL                         R3 0
        3 MUL                              R2 R0 R3
        4 ADDK                             R4 R2 K0 [0.5]
        5 FASTCALL1                        MATH_FLOOR R4 ; [+2]
        6 GETIMPORT                        R3 K3 [math.floor]
        8 CALL                             R3 1 1
        9 MOVE                             R1 R3
       10 GETUPVAL                         R2 0
       11 DIV                              R0 R1 R2
       12 MULK                             R2 R0 K4 [2400]
       13 ADDK                             R4 R2 K0 [0.5]
       14 FASTCALL1                        MATH_FLOOR R4 ; [+2]
       15 GETIMPORT                        R3 K3 [math.floor]
       17 CALL                             R3 1 1
       18 MOVE                             R1 R3
       19 RETURN                           R1 1

PROTO_46:
        0 LOADB                            R4 0
        1 FASTCALL1                        TYPEOF R0 ; [+3]
        2 MOVE                             R6 R0
        3 GETIMPORT                        R5 K1 [typeof]
        5 CALL                             R5 1 1
        6 JUMPIFNOTEQKS                    R5 K2 ["Instance"] ; [+5]
        8 LOADK                            R6 K3 ["Model"]
        9 NAMECALL                         R4 R0 K4 ["IsA"]
       11 CALL                             R4 2 1
       12 FASTCALL2K                       ASSERT R4 K5 ; [+4]
       14 LOADK                            R5 K5 ["KFStoCurve: rig must be a Model"]
       15 GETIMPORT                        R3 K7 [assert]
       17 CALL                             R3 2 0
       18 LOADB                            R4 0
       19 FASTCALL1                        TYPEOF R1 ; [+3]
       20 MOVE                             R6 R1
       21 GETIMPORT                        R5 K1 [typeof]
       23 CALL                             R5 1 1
       24 JUMPIFNOTEQKS                    R5 K2 ["Instance"] ; [+5]
       26 LOADK                            R6 K8 ["KeyframeSequence"]
       27 NAMECALL                         R4 R1 K4 ["IsA"]
       29 CALL                             R4 2 1
       30 FASTCALL2K                       ASSERT R4 K9 ; [+4]
       32 LOADK                            R5 K9 ["KFStoCurve: keyframeSequence must be a KeyframeSequence"]
       33 GETIMPORT                        R3 K7 [assert]
       35 CALL                             R3 2 0
       36 MOVE                             R3 R2
       37 JUMPIF                           R3 ; [+2]
       38 NEWTABLE                         R3 0 0
       40 FASTCALL1                        TYPEOF R3 ; [+3]
       41 MOVE                             R7 R3
       42 GETIMPORT                        R6 K1 [typeof]
       44 CALL                             R6 1 1
       45 JUMPIFEQKS                       R6 K10 ["table"] ; [+2]
       47 LOADB                            R5 0 +1
       48 LOADB                            R5 1
       49 FASTCALL2K                       ASSERT R5 K11 ; [+4]
       51 LOADK                            R6 K11 ["KFStoCurve: options must be a table"]
       52 GETIMPORT                        R4 K7 [assert]
       54 CALL                             R4 2 0
       55 GETUPVAL                         R4 0
       56 MOVE                             R5 R3
       57 CALL                             R4 1 0
       58 GETTABLEKS                       R5 R3 K13 ["rotationType"]
       60 ORK                              R4 R5 K12 ["Quaternion"]
       61 GETTABLEKS                       R5 R3 K14 ["eulerOrder"]
       63 JUMPIF                           R5 ; [+2]
       64 GETIMPORT                        R5 K18 [Enum.RotationOrder.XYZ]
       66 GETTABLEKS                       R6 R3 K19 ["frameRate"]
       68 NEWCLOSURE                       R7 P0
       69 CAPTURE                          VAL R6
       70 GETUPVAL                         R8 1
       71 MOVE                             R9 R0
       72 CALL                             R8 1 1
       73 GETUPVAL                         R9 2
       74 MOVE                             R10 R1
       75 MOVE                             R11 R8
       76 MOVE                             R12 R7
       77 CALL                             R9 3 1
       78 GETIMPORT                        R10 K21 [Instance.new]
       80 LOADK                            R11 K22 ["CurveAnimation"]
       81 CALL                             R10 1 1
       82 GETTABLEKS                       R11 R1 K23 ["Name"]
       84 SETTABLEKS                       R11 R10 K23 ["Name"]
       86 GETTABLEKS                       R11 R1 K24 ["Loop"]
       88 SETTABLEKS                       R11 R10 K24 ["Loop"]
       90 GETTABLEKS                       R11 R1 K25 ["Priority"]
       92 SETTABLEKS                       R11 R10 K25 ["Priority"]
       94 LOADNIL                          R11
       95 GETTABLEKS                       R12 R9 K26 ["Tracks"]
       97 LOADNIL                          R13
       98 LOADNIL                          R14
       99 FORGPREP                         R12
      100 GETTABLEKS                       R17 R16 K27 ["IsCFrame"]
      102 JUMPIFNOT                        R17 ; [+21]
      103 GETUPVAL                         R17 3
      104 MOVE                             R18 R10
      105 GETUPVAL                         R19 4
      106 MOVE                             R20 R8
      107 MOVE                             R21 R15
      108 CALL                             R19 2 1
      109 CALL                             R17 2 1
      110 GETUPVAL                         R18 5
      111 MOVE                             R19 R16
      112 GETUPVAL                         R20 3
      113 MOVE                             R21 R17
      114 NEWTABLE                         R22 0 1
      116 MOVE                             R23 R15
      117 SETLIST                          R22 R23 1 [1]
      119 CALL                             R20 2 1
      120 MOVE                             R21 R4
      121 MOVE                             R22 R5
      122 CALL                             R18 4 0
      123 JUMP                             ; [+37]
      124 GETUPVAL                         R17 6
      125 MOVE                             R18 R16
      126 LOADB                            R19 0
      127 CALL                             R17 2 0
      128 GETUPVAL                         R17 7
      129 MOVE                             R18 R16
      130 LOADB                            R19 0
      131 CALL                             R17 2 0
      132 GETTABLEKS                       R18 R16 K28 ["Keyframes"]
      134 LENGTH                           R17 R18
      135 LOADN                            R18 0
      136 JUMPIFNOTLT                      R18 R17 ; [+24]
      138 MOVE                             R17 R11
      139 JUMPIF                           R17 ; [+6]
      140 GETUPVAL                         R17 3
      141 MOVE                             R18 R10
      142 GETUPVAL                         R19 8
      143 MOVE                             R20 R8
      144 CALL                             R19 1 1
      145 CALL                             R17 2 1
      146 MOVE                             R11 R17
      147 GETIMPORT                        R17 K21 [Instance.new]
      149 LOADK                            R18 K29 ["FloatCurve"]
      150 CALL                             R17 1 1
      151 GETUPVAL                         R18 9
      152 MOVE                             R19 R16
      153 MOVE                             R20 R17
      154 GETIMPORT                        R21 K31 [FloatCurveKey.new]
      156 CALL                             R18 3 0
      157 SETTABLEKS                       R15 R17 K23 ["Name"]
      159 SETTABLEKS                       R11 R17 K32 ["Parent"]
      161 FORGLOOP                         R12 2 ; [-62]
      163 GETTABLEKS                       R12 R9 K33 ["MarkerChannels"]
      165 LOADNIL                          R13
      166 LOADNIL                          R14
      167 FORGPREP                         R12
      168 GETIMPORT                        R17 K21 [Instance.new]
      170 LOADK                            R18 K34 ["MarkerCurve"]
      171 CALL                             R17 1 1
      172 SETTABLEKS                       R15 R17 K23 ["Name"]
      174 MOVE                             R18 R16
      175 LOADNIL                          R19
      176 LOADNIL                          R20
      177 FORGPREP                         R18
      178 DIVK                             R25 R21 K35 [2400]
      179 MOVE                             R26 R22
      180 NAMECALL                         R23 R17 K36 ["InsertMarkerAtTime"]
      182 CALL                             R23 3 0
      183 FORGLOOP                         R18 2 ; [-6]
      185 SETTABLEKS                       R10 R17 K32 ["Parent"]
      187 FORGLOOP                         R12 2 ; [-20]
      189 LOADK                            R14 K37 ["AnimationRigData"]
      190 NAMECALL                         R12 R1 K38 ["FindFirstChildOfClass"]
      192 CALL                             R12 2 1
      193 JUMPIFNOT                        R12 ; [+5]
      194 NAMECALL                         R13 R12 K39 ["Clone"]
      196 CALL                             R13 1 1
      197 SETTABLEKS                       R10 R13 K32 ["Parent"]
      199 GETUPVAL                         R13 10
      200 MOVE                             R14 R9
      201 MOVE                             R15 R0
      202 MOVE                             R16 R1
      203 CALL                             R13 3 0
      204 RETURN                           R10 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 0 3
        3 LOADK                            R1 K0 ["X"]
        4 LOADK                            R2 K1 ["Y"]
        5 LOADK                            R3 K2 ["Z"]
        6 SETLIST                          R0 R1 3 [1]
        8 NEWTABLE                         R1 8 0
       10 GETIMPORT                        R2 K6 [Enum.PoseEasingStyle.Constant]
       12 GETIMPORT                        R3 K8 [Enum.KeyInterpolationMode.Constant]
       14 SETTABLE                         R3 R1 R2
       15 GETIMPORT                        R2 K10 [Enum.PoseEasingStyle.Linear]
       17 GETIMPORT                        R3 K11 [Enum.KeyInterpolationMode.Linear]
       19 SETTABLE                         R3 R1 R2
       20 GETIMPORT                        R2 K13 [Enum.PoseEasingStyle.Cubic]
       22 GETIMPORT                        R3 K14 [Enum.KeyInterpolationMode.Cubic]
       24 SETTABLE                         R3 R1 R2
       25 GETIMPORT                        R2 K16 [Enum.PoseEasingStyle.Bounce]
       27 GETIMPORT                        R3 K14 [Enum.KeyInterpolationMode.Cubic]
       29 SETTABLE                         R3 R1 R2
       30 GETIMPORT                        R2 K18 [Enum.PoseEasingStyle.Elastic]
       32 GETIMPORT                        R3 K14 [Enum.KeyInterpolationMode.Cubic]
       34 SETTABLE                         R3 R1 R2
       35 GETIMPORT                        R2 K20 [Enum.PoseEasingStyle.CubicV2]
       37 GETIMPORT                        R3 K14 [Enum.KeyInterpolationMode.Cubic]
       39 SETTABLE                         R3 R1 R2
       40 DUPCLOSURE                       R2 K21 [PROTO_0]
       41 DUPCLOSURE                       R3 K22 [PROTO_1]
       42 DUPCLOSURE                       R4 K23 [PROTO_2]
       43 DUPCLOSURE                       R5 K24 [PROTO_3]
       44 CAPTURE                          VAL R5
       45 DUPCLOSURE                       R6 K25 [PROTO_4]
       46 DUPCLOSURE                       R7 K26 [PROTO_6]
       47 CAPTURE                          VAL R5
       48 DUPCLOSURE                       R8 K27 [PROTO_7]
       49 DUPCLOSURE                       R9 K28 [PROTO_8]
       50 CAPTURE                          VAL R8
       51 DUPCLOSURE                       R10 K29 [PROTO_9]
       52 CAPTURE                          VAL R10
       53 DUPCLOSURE                       R11 K30 [PROTO_10]
       54 DUPCLOSURE                       R12 K31 [PROTO_11]
       55 DUPCLOSURE                       R13 K32 [PROTO_12]
       56 NEWTABLE                         R14 4 0
       58 GETIMPORT                        R15 K13 [Enum.PoseEasingStyle.Cubic]
       60 SETTABLE                         R11 R14 R15
       61 GETIMPORT                        R15 K16 [Enum.PoseEasingStyle.Bounce]
       63 SETTABLE                         R12 R14 R15
       64 GETIMPORT                        R15 K18 [Enum.PoseEasingStyle.Elastic]
       66 SETTABLE                         R13 R14 R15
       67 GETIMPORT                        R15 K20 [Enum.PoseEasingStyle.CubicV2]
       69 SETTABLE                         R11 R14 R15
       70 DUPCLOSURE                       R15 K33 [PROTO_13]
       71 CAPTURE                          VAL R1
       72 CAPTURE                          VAL R15
       73 CAPTURE                          VAL R14
       74 DUPCLOSURE                       R16 K34 [PROTO_14]
       75 CAPTURE                          VAL R15
       76 CAPTURE                          VAL R1
       77 NEWTABLE                         R17 8 0
       79 GETIMPORT                        R18 K37 [Enum.RotationOrder.XYZ]
       81 DUPCLOSURE                       R19 K38 [PROTO_15]
       82 SETTABLE                         R19 R17 R18
       83 GETIMPORT                        R18 K40 [Enum.RotationOrder.XZY]
       85 DUPCLOSURE                       R19 K41 [PROTO_16]
       86 SETTABLE                         R19 R17 R18
       87 GETIMPORT                        R18 K43 [Enum.RotationOrder.YXZ]
       89 DUPCLOSURE                       R19 K44 [PROTO_17]
       90 SETTABLE                         R19 R17 R18
       91 GETIMPORT                        R18 K46 [Enum.RotationOrder.YZX]
       93 DUPCLOSURE                       R19 K47 [PROTO_18]
       94 SETTABLE                         R19 R17 R18
       95 GETIMPORT                        R18 K49 [Enum.RotationOrder.ZXY]
       97 DUPCLOSURE                       R19 K50 [PROTO_19]
       98 SETTABLE                         R19 R17 R18
       99 GETIMPORT                        R18 K52 [Enum.RotationOrder.ZYX]
      101 DUPCLOSURE                       R19 K53 [PROTO_20]
      102 SETTABLE                         R19 R17 R18
      103 NEWTABLE                         R18 8 0
      105 GETIMPORT                        R19 K37 [Enum.RotationOrder.XYZ]
      107 DUPCLOSURE                       R20 K54 [PROTO_21]
      108 SETTABLE                         R20 R18 R19
      109 GETIMPORT                        R19 K40 [Enum.RotationOrder.XZY]
      111 DUPCLOSURE                       R20 K55 [PROTO_22]
      112 SETTABLE                         R20 R18 R19
      113 GETIMPORT                        R19 K43 [Enum.RotationOrder.YXZ]
      115 DUPCLOSURE                       R20 K56 [PROTO_23]
      116 SETTABLE                         R20 R18 R19
      117 GETIMPORT                        R19 K46 [Enum.RotationOrder.YZX]
      119 DUPCLOSURE                       R20 K57 [PROTO_24]
      120 SETTABLE                         R20 R18 R19
      121 GETIMPORT                        R19 K49 [Enum.RotationOrder.ZXY]
      123 DUPCLOSURE                       R20 K58 [PROTO_25]
      124 SETTABLE                         R20 R18 R19
      125 GETIMPORT                        R19 K52 [Enum.RotationOrder.ZYX]
      127 DUPCLOSURE                       R20 K59 [PROTO_26]
      128 SETTABLE                         R20 R18 R19
      129 DUPCLOSURE                       R19 K60 [PROTO_27]
      130 DUPCLOSURE                       R20 K61 [PROTO_28]
      131 CAPTURE                          VAL R17
      132 CAPTURE                          VAL R18
      133 DUPCLOSURE                       R21 K62 [PROTO_29]
      134 CAPTURE                          VAL R20
      135 CAPTURE                          VAL R0
      136 DUPCLOSURE                       R22 K63 [PROTO_30]
      137 DUPCLOSURE                       R23 K64 [PROTO_31]
      138 DUPCLOSURE                       R24 K65 [PROTO_32]
      139 CAPTURE                          VAL R23
      140 CAPTURE                          VAL R22
      141 DUPCLOSURE                       R25 K66 [PROTO_33]
      142 CAPTURE                          VAL R0
      143 DUPCLOSURE                       R26 K67 [PROTO_34]
      144 DUPCLOSURE                       R27 K68 [PROTO_35]
      145 DUPCLOSURE                       R28 K69 [PROTO_36]
      146 CAPTURE                          VAL R27
      147 DUPCLOSURE                       R29 K70 [PROTO_37]
      148 DUPCLOSURE                       R30 K71 [PROTO_38]
      149 CAPTURE                          VAL R25
      150 CAPTURE                          VAL R0
      151 CAPTURE                          VAL R16
      152 CAPTURE                          VAL R24
      153 CAPTURE                          VAL R27
      154 CAPTURE                          VAL R26
      155 CAPTURE                          VAL R21
      156 DUPCLOSURE                       R31 K72 [PROTO_39]
      157 DUPCLOSURE                       R32 K73 [PROTO_40]
      158 DUPCLOSURE                       R33 K74 [PROTO_43]
      159 CAPTURE                          VAL R10
      160 DUPCLOSURE                       R34 K75 [PROTO_44]
      161 DUPCLOSURE                       R35 K76 [PROTO_46]
      162 CAPTURE                          VAL R31
      163 CAPTURE                          VAL R7
      164 CAPTURE                          VAL R33
      165 CAPTURE                          VAL R29
      166 CAPTURE                          VAL R8
      167 CAPTURE                          VAL R30
      168 CAPTURE                          VAL R16
      169 CAPTURE                          VAL R24
      170 CAPTURE                          VAL R9
      171 CAPTURE                          VAL R27
      172 CAPTURE                          VAL R34
      173 RETURN                           R35 1
