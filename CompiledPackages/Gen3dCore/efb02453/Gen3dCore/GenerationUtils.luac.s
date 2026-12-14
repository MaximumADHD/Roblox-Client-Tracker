PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+9]
        3 LOADK                            R4 K0 ["FaceInstance"]
        4 LOADB                            R5 1
        5 NAMECALL                         R2 R0 K1 ["FindFirstChildWhichIsA"]
        7 CALL                             R2 3 1
        8 JUMPIFNOTEQKNIL                  R2 ; [+2]
       10 LOADB                            R1 0 +1
       11 LOADB                            R1 1
       12 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+1]
        3 RETURN                           R0 0
        4 NAMECALL                         R1 R0 K0 ["GetDescendants"]
        6 CALL                             R1 1 3
        7 FORGPREP                         R1
        8 LOADK                            R8 K1 ["FaceInstance"]
        9 NAMECALL                         R6 R5 K2 ["IsA"]
       11 CALL                             R6 2 1
       12 JUMPIFNOT                        R6 ; [+3]
       13 NAMECALL                         R6 R5 K3 ["Destroy"]
       15 CALL                             R6 1 0
       16 FORGLOOP                         R1 2 ; [-9]
       18 RETURN                           R0 0

PROTO_2:
        0 LOADK                            R3 K0 ["BasePart"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+3]
        5 GETTABLEKS                       R1 R0 K2 ["Size"]
        7 RETURN                           R1 1
        8 LOADK                            R3 K3 ["Model"]
        9 NAMECALL                         R1 R0 K1 ["IsA"]
       11 CALL                             R1 2 1
       12 JUMPIFNOT                        R1 ; [+4]
       13 NAMECALL                         R1 R0 K4 ["GetBoundingBox"]
       15 CALL                             R1 1 2
       16 RETURN                           R2 1
       17 LOADNIL                          R1
       18 RETURN                           R1 1

PROTO_3:
        0 GETTABLEKS                       R2 R0 K0 ["X"]
        2 GETTABLEKS                       R3 R0 K1 ["Y"]
        4 GETTABLEKS                       R4 R0 K2 ["Z"]
        6 FASTCALL                         MATH_MAX ; [+2]
        7 GETIMPORT                        R1 K5 [math.max]
        9 CALL                             R1 3 1
       10 LOADN                            R2 0
       11 JUMPIFNOTLE                      R1 R2 ; [+3]
       13 LOADN                            R2 1
       14 RETURN                           R2 1
       15 DIVRK                            R2 K6 [2] R1
       16 RETURN                           R2 1

PROTO_4:
        0 GETTABLEKS                       R2 R0 K1 ["Size"]
        2 DIVK                             R1 R2 K0 [2]
        3 GETUPVAL                         R2 0
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 GETTABLEKS                       R8 R0 K2 ["CFrame"]
        9 MUL                              R9 R1 R6
       10 MUL                              R7 R8 R9
       11 GETUPVAL                         R9 1
       12 JUMPIFNOT                        R9 ; [+6]
       13 GETUPVAL                         R8 1
       14 MOVE                             R10 R7
       15 NAMECALL                         R8 R8 K3 ["Min"]
       17 CALL                             R8 2 1
       18 JUMP                             ; [+1]
       19 MOVE                             R8 R7
       20 SETUPVAL                         R8 1
       21 GETUPVAL                         R9 2
       22 JUMPIFNOT                        R9 ; [+6]
       23 GETUPVAL                         R8 2
       24 MOVE                             R10 R7
       25 NAMECALL                         R8 R8 K4 ["Max"]
       27 CALL                             R8 2 1
       28 JUMP                             ; [+1]
       29 MOVE                             R8 R7
       30 SETUPVAL                         R8 2
       31 FORGLOOP                         R2 2 ; [-25]
       33 RETURN                           R0 0

PROTO_5:
        0 LOADNIL                          R1
        1 LOADNIL                          R2
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          REF R1
        5 CAPTURE                          REF R2
        6 LOADK                            R6 K0 ["BasePart"]
        7 NAMECALL                         R4 R0 K1 ["IsA"]
        9 CALL                             R4 2 1
       10 JUMPIFNOT                        R4 ; [+3]
       11 MOVE                             R4 R3
       12 MOVE                             R5 R0
       13 CALL                             R4 1 0
       14 NAMECALL                         R4 R0 K2 ["GetDescendants"]
       16 CALL                             R4 1 3
       17 FORGPREP                         R4
       18 LOADK                            R11 K0 ["BasePart"]
       19 NAMECALL                         R9 R8 K1 ["IsA"]
       21 CALL                             R9 2 1
       22 JUMPIFNOT                        R9 ; [+3]
       23 MOVE                             R9 R3
       24 MOVE                             R10 R8
       25 CALL                             R9 1 0
       26 FORGLOOP                         R4 2 ; [-9]
       28 CLOSEUPVALS                      R1
       29 RETURN                           R1 2

PROTO_6:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 2
        3 JUMPIFNOT                        R1 ; [+1]
        4 JUMPIF                           R2 ; [+2]
        5 LOADNIL                          R3
        6 RETURN                           R3 1
        7 ADD                              R4 R1 R2
        8 DIVK                             R3 R4 K0 [2]
        9 RETURN                           R3 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+8]
        3 LOADK                            R3 K0 ["BasePart"]
        4 NAMECALL                         R1 R0 K1 ["IsA"]
        6 CALL                             R1 2 1
        7 JUMPIFNOT                        R1 ; [+3]
        8 GETTABLEKS                       R1 R0 K2 ["Position"]
       10 RETURN                           R1 1
       11 NAMECALL                         R1 R0 K3 ["GetPivot"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R1 R1 K2 ["Position"]
       16 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 2
        3 JUMPIFNOT                        R1 ; [+1]
        4 JUMPIF                           R2 ; [+2]
        5 LOADNIL                          R3
        6 RETURN                           R3 1
        7 ADD                              R4 R1 R2
        8 DIVK                             R3 R4 K0 [2]
        9 SUB                              R5 R2 R1
       10 DIVK                             R4 R5 K0 [2]
       11 GETIMPORT                        R5 K3 [table.create]
       13 LOADN                            R6 8
       14 CALL                             R5 1 1
       15 GETUPVAL                         R6 1
       16 LOADNIL                          R7
       17 LOADNIL                          R8
       18 FORGPREP                         R6
       19 MUL                              R14 R4 R10
       20 ADD                              R13 R3 R14
       21 FASTCALL2                        TABLE_INSERT R5 R13 ; [+4]
       23 MOVE                             R12 R5
       24 GETIMPORT                        R11 K5 [table.insert]
       26 CALL                             R11 2 0
       27 FORGLOOP                         R6 2 ; [-9]
       29 RETURN                           R5 1

PROTO_9:
        0 GETTABLEKS                       R3 R1 K1 ["Size"]
        2 DIVK                             R2 R3 K0 [2]
        3 GETUPVAL                         R3 0
        4 LOADNIL                          R4
        5 LOADNIL                          R5
        6 FORGPREP                         R3
        7 GETTABLEKS                       R11 R1 K2 ["CFrame"]
        9 MUL                              R12 R2 R7
       10 MUL                              R10 R11 R12
       11 FASTCALL2                        TABLE_INSERT R0 R10 ; [+4]
       13 MOVE                             R9 R0
       14 GETIMPORT                        R8 K5 [table.insert]
       16 CALL                             R8 2 0
       17 FORGLOOP                         R3 2 ; [-11]
       19 RETURN                           R0 0

PROTO_10:
        0 NEWTABLE                         R1 0 0
        2 LOADK                            R4 K0 ["BasePart"]
        3 NAMECALL                         R2 R0 K1 ["IsA"]
        5 CALL                             R2 2 1
        6 JUMPIFNOT                        R2 ; [+7]
        7 FASTCALL2                        TABLE_INSERT R1 R0 ; [+5]
        9 MOVE                             R3 R1
       10 MOVE                             R4 R0
       11 GETIMPORT                        R2 K4 [table.insert]
       13 CALL                             R2 2 0
       14 NAMECALL                         R2 R0 K5 ["GetDescendants"]
       16 CALL                             R2 1 3
       17 FORGPREP                         R2
       18 LOADK                            R9 K0 ["BasePart"]
       19 NAMECALL                         R7 R6 K1 ["IsA"]
       21 CALL                             R7 2 1
       22 JUMPIFNOT                        R7 ; [+7]
       23 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       25 MOVE                             R8 R1
       26 MOVE                             R9 R6
       27 GETIMPORT                        R7 K4 [table.insert]
       29 CALL                             R7 2 0
       30 FORGLOOP                         R2 2 ; [-13]
       32 RETURN                           R1 1

PROTO_11:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 MOVE                             R3 R0
        4 CALL                             R2 1 3
        5 FORGPREP                         R2
        6 GETTABLEKS                       R8 R6 K1 ["Size"]
        8 DIVK                             R7 R8 K0 [2]
        9 GETUPVAL                         R8 1
       10 LOADNIL                          R9
       11 LOADNIL                          R10
       12 FORGPREP                         R8
       13 GETTABLEKS                       R16 R6 K2 ["CFrame"]
       15 MUL                              R17 R7 R12
       16 MUL                              R15 R16 R17
       17 FASTCALL2                        TABLE_INSERT R1 R15 ; [+4]
       19 MOVE                             R14 R1
       20 GETIMPORT                        R13 K5 [table.insert]
       22 CALL                             R13 2 0
       23 FORGLOOP                         R8 2 ; [-11]
       25 FORGLOOP                         R2 2 ; [-20]
       27 LENGTH                           R3 R1
       28 LOADN                            R4 0
       29 JUMPIFNOTLT                      R4 R3 ; [+3]
       31 MOVE                             R2 R1
       32 RETURN                           R2 1
       33 LOADNIL                          R2
       34 RETURN                           R2 1

PROTO_12:
        0 LOADB                            R1 0
        1 JUMPIFNOTEQ                      R0 R0 ; [+8]
        3 GETTABLEKS                       R2 R0 K0 ["Magnitude"]
        5 LOADK                            R3 K1 [Infinity]
        6 JUMPIFLT                         R2 R3 ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 RETURN                           R1 1

PROTO_13:
        0 MOVE                             R4 R2
        1 MOVE                             R5 R1
        2 FASTPCALL                        pcall 2 ; [+2]
        3 GETIMPORT                        R3 K1 [pcall]
        5 CALL                             R3 2 2
        6 JUMPIFNOT                        R3 ; [+2]
        7 JUMPIFNOTEQKNIL                  R4 ; [+3]
        9 LOADB                            R5 0
       10 RETURN                           R5 1
       11 NEWTABLE                         R5 0 0
       13 NAMECALL                         R6 R4 K2 ["GetVertices"]
       15 CALL                             R6 1 3
       16 FORGPREP                         R6
       17 MOVE                             R13 R10
       18 NAMECALL                         R11 R4 K3 ["GetPosition"]
       20 CALL                             R11 2 1
       21 LOADB                            R12 0
       22 JUMPIFNOTEQ                      R11 R11 ; [+8]
       24 GETTABLEKS                       R13 R11 K4 ["Magnitude"]
       26 LOADK                            R14 K5 [Infinity]
       27 JUMPIFLT                         R13 R14 ; [+2]
       29 LOADB                            R12 0 +1
       30 LOADB                            R12 1
       31 JUMPIFNOT                        R12 ; [+7]
       32 FASTCALL2                        TABLE_INSERT R5 R11 ; [+5]
       34 MOVE                             R13 R5
       35 MOVE                             R14 R11
       36 GETIMPORT                        R12 K8 [table.insert]
       38 CALL                             R12 2 0
       39 FORGLOOP                         R6 2 ; [-23]
       41 NAMECALL                         R6 R4 K9 ["Destroy"]
       43 CALL                             R6 1 0
       44 LENGTH                           R6 R5
       45 JUMPIFNOTEQKN                    R6 K10 [0] ; [+3]
       47 LOADB                            R6 0
       48 RETURN                           R6 1
       49 GETTABLEN                        R6 R5 1
       50 GETTABLEN                        R7 R5 1
       51 MOVE                             R8 R5
       52 LOADNIL                          R9
       53 LOADNIL                          R10
       54 FORGPREP                         R8
       55 MOVE                             R15 R12
       56 NAMECALL                         R13 R6 K11 ["Min"]
       58 CALL                             R13 2 1
       59 MOVE                             R6 R13
       60 MOVE                             R15 R12
       61 NAMECALL                         R13 R7 K12 ["Max"]
       63 CALL                             R13 2 1
       64 MOVE                             R7 R13
       65 FORGLOOP                         R8 2 ; [-11]
       67 SUB                              R8 R7 R6
       68 LOADK                            R10 K13 [{1E-06, 1E-06, 1E-06}]
       69 NAMECALL                         R8 R8 K12 ["Max"]
       71 CALL                             R8 2 1
       72 ADD                              R10 R6 R7
       73 DIVK                             R9 R10 K14 [2]
       74 GETTABLEKS                       R11 R1 K15 ["Size"]
       76 DIV                              R10 R11 R8
       77 DIVK                             R11 R8 K16 [48]
       78 NEWTABLE                         R12 0 0
       80 MOVE                             R13 R5
       81 LOADNIL                          R14
       82 LOADNIL                          R15
       83 FORGPREP                         R13
       84 SUB                              R19 R17 R6
       85 DIV                              R18 R19 R11
       86 NAMECALL                         R18 R18 K17 ["Floor"]
       88 CALL                             R18 1 1
       89 GETTABLEKS                       R23 R18 K19 ["X"]
       91 MULK                             R22 R23 K18 [49]
       92 GETTABLEKS                       R23 R18 K20 ["Y"]
       94 ADD                              R21 R22 R23
       95 MULK                             R20 R21 K18 [49]
       96 GETTABLEKS                       R21 R18 K21 ["Z"]
       98 ADD                              R19 R20 R21
       99 GETTABLE                         R20 R12 R19
      100 JUMPIF                           R20 ; [+13]
      101 LOADB                            R20 1
      102 SETTABLE                         R20 R12 R19
      103 GETTABLEKS                       R23 R1 K22 ["CFrame"]
      105 SUB                              R25 R17 R9
      106 MUL                              R24 R25 R10
      107 MUL                              R22 R23 R24
      108 FASTCALL2                        TABLE_INSERT R0 R22 ; [+4]
      110 MOVE                             R21 R0
      111 GETIMPORT                        R20 K8 [table.insert]
      113 CALL                             R20 2 0
      114 FORGLOOP                         R13 2 ; [-31]
      116 LOADB                            R13 1
      117 RETURN                           R13 1

PROTO_14:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 MOVE                             R4 R0
        4 CALL                             R3 1 3
        5 FORGPREP                         R3
        6 LOADK                            R10 K0 ["MeshPart"]
        7 NAMECALL                         R8 R7 K1 ["IsA"]
        9 CALL                             R8 2 1
       10 JUMPIFNOT                        R8 ; [+5]
       11 GETUPVAL                         R8 1
       12 MOVE                             R9 R2
       13 MOVE                             R10 R7
       14 MOVE                             R11 R1
       15 CALL                             R8 3 1
       16 JUMPIF                           R8 ; [+19]
       17 GETTABLEKS                       R10 R7 K3 ["Size"]
       19 DIVK                             R9 R10 K2 [2]
       20 GETUPVAL                         R10 2
       21 LOADNIL                          R11
       22 LOADNIL                          R12
       23 FORGPREP                         R10
       24 GETTABLEKS                       R18 R7 K4 ["CFrame"]
       26 MUL                              R19 R9 R14
       27 MUL                              R17 R18 R19
       28 FASTCALL2                        TABLE_INSERT R2 R17 ; [+4]
       30 MOVE                             R16 R2
       31 GETIMPORT                        R15 K7 [table.insert]
       33 CALL                             R15 2 0
       34 FORGLOOP                         R10 2 ; [-11]
       36 FORGLOOP                         R3 2 ; [-31]
       38 LENGTH                           R4 R2
       39 LOADN                            R5 0
       40 JUMPIFNOTLT                      R5 R4 ; [+3]
       42 MOVE                             R3 R2
       43 RETURN                           R3 1
       44 LOADNIL                          R3
       45 RETURN                           R3 1

PROTO_15:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 JUMPIF                           R3 ; [+19]
        3 JUMPIF                           R2 ; [+18]
        4 GETUPVAL                         R3 1
        5 CALL                             R3 0 1
        6 JUMPIFNOT                        R3 ; [+9]
        7 LOADK                            R6 K0 ["FaceInstance"]
        8 LOADB                            R7 1
        9 NAMECALL                         R4 R0 K1 ["FindFirstChildWhichIsA"]
       11 CALL                             R4 3 1
       12 JUMPIFNOTEQKNIL                  R4 ; [+2]
       14 LOADB                            R3 0 +1
       15 LOADB                            R3 1
       16 JUMPIF                           R3 ; [+5]
       17 MOVE                             R3 R1
       18 MOVE                             R4 R0
       19 CALL                             R3 1 1
       20 LOADN                            R4 1
       21 RETURN                           R3 2
       22 GETTABLEKS                       R3 R0 K2 ["Archivable"]
       24 LOADB                            R4 1
       25 SETTABLEKS                       R4 R0 K2 ["Archivable"]
       27 NAMECALL                         R4 R0 K3 ["Clone"]
       29 CALL                             R4 1 1
       30 SETTABLEKS                       R3 R0 K2 ["Archivable"]
       32 JUMPIF                           R4 ; [+5]
       33 MOVE                             R5 R1
       34 MOVE                             R6 R0
       35 CALL                             R5 1 1
       36 LOADN                            R6 1
       37 RETURN                           R5 2
       38 GETUPVAL                         R5 2
       39 MOVE                             R6 R4
       40 CALL                             R5 1 0
       41 GETUPVAL                         R5 0
       42 CALL                             R5 0 1
       43 JUMPIFNOT                        R5 ; [+7]
       44 GETTABLEKS                       R6 R0 K4 ["CFrame"]
       46 GETTABLEKS                       R7 R0 K5 ["Position"]
       48 SUB                              R5 R6 R7
       49 SETTABLEKS                       R5 R4 K4 ["CFrame"]
       51 LOADN                            R5 1
       52 JUMPIFNOT                        R2 ; [+23]
       53 GETTABLEKS                       R6 R4 K6 ["Size"]
       55 GETTABLEKS                       R8 R6 K7 ["X"]
       57 GETTABLEKS                       R9 R6 K8 ["Y"]
       59 GETTABLEKS                       R10 R6 K9 ["Z"]
       61 FASTCALL                         MATH_MAX ; [+2]
       62 GETIMPORT                        R7 K12 [math.max]
       64 CALL                             R7 3 1
       65 LOADN                            R8 0
       66 JUMPIFNOTLE                      R7 R8 ; [+3]
       68 LOADN                            R5 1
       69 JUMP                             ; [+1]
       70 DIVRK                            R5 K13 [2] R7
       71 GETTABLEKS                       R6 R4 K6 ["Size"]
       73 MUL                              R6 R6 R5
       74 SETTABLEKS                       R6 R4 K6 ["Size"]
       76 MOVE                             R7 R1
       77 MOVE                             R8 R4
       78 FASTPCALL                        pcall 2 ; [+2]
       79 GETIMPORT                        R6 K15 [pcall]
       81 CALL                             R6 2 2
       82 NAMECALL                         R8 R4 K16 ["Destroy"]
       84 CALL                             R8 1 0
       85 JUMPIF                           R6 ; [+5]
       86 GETIMPORT                        R8 K18 [error]
       88 MOVE                             R9 R7
       89 LOADN                            R10 0
       90 CALL                             R8 2 0
       91 MOVE                             R8 R7
       92 MOVE                             R9 R5
       93 RETURN                           R8 2

PROTO_16:
        0 NEWTABLE                         R2 1 0
        2 GETTABLEKS                       R3 R0 K0 ["Archivable"]
        4 SETTABLE                         R3 R2 R0
        5 NAMECALL                         R3 R0 K1 ["GetDescendants"]
        7 CALL                             R3 1 1
        8 LOADB                            R4 1
        9 SETTABLEKS                       R4 R0 K0 ["Archivable"]
       11 MOVE                             R4 R3
       12 LOADNIL                          R5
       13 LOADNIL                          R6
       14 FORGPREP                         R4
       15 GETTABLEKS                       R9 R8 K0 ["Archivable"]
       17 SETTABLE                         R9 R2 R8
       18 LOADB                            R9 1
       19 SETTABLEKS                       R9 R8 K0 ["Archivable"]
       21 FORGLOOP                         R4 2 ; [-7]
       23 NAMECALL                         R4 R0 K2 ["Clone"]
       25 CALL                             R4 1 1
       26 MOVE                             R5 R2
       27 LOADNIL                          R6
       28 LOADNIL                          R7
       29 FORGPREP                         R5
       30 SETTABLEKS                       R9 R8 K0 ["Archivable"]
       32 FORGLOOP                         R5 2 ; [-3]
       34 JUMPIFNOT                        R4 ; [+18]
       35 JUMPIFNOT                        R1 ; [+17]
       36 GETTABLE                         R5 R2 R0
       37 SETTABLEKS                       R5 R4 K0 ["Archivable"]
       39 NAMECALL                         R5 R4 K1 ["GetDescendants"]
       41 CALL                             R5 1 1
       42 MOVE                             R6 R3
       43 LOADNIL                          R7
       44 LOADNIL                          R8
       45 FORGPREP                         R6
       46 GETTABLE                         R11 R5 R9
       47 JUMPIFNOT                        R11 ; [+3]
       48 GETTABLE                         R12 R2 R10
       49 SETTABLEKS                       R12 R11 K0 ["Archivable"]
       51 FORGLOOP                         R6 2 ; [-6]
       53 RETURN                           R4 1

PROTO_17:
        0 LOADK                            R3 K0 ["PVInstance"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIF                           R1 ; [+2]
        5 LOADNIL                          R1
        6 RETURN                           R1 1
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K2 ["getLocalBoundingBoxSize"]
       10 MOVE                             R2 R0
       11 CALL                             R1 1 1
       12 JUMPIF                           R1 ; [+2]
       13 LOADNIL                          R2
       14 RETURN                           R2 1
       15 DUPTABLE                         R2 K5 [{"pivot", "size"}]
       16 NAMECALL                         R3 R0 K6 ["GetPivot"]
       18 CALL                             R3 1 1
       19 SETTABLEKS                       R3 R2 K3 ["pivot"]
       21 SETTABLEKS                       R1 R2 K4 ["size"]
       23 RETURN                           R2 1

PROTO_18:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["snapshotExportFingerprint"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 LOADB                            R3 0
        6 JUMPIFEQKNIL                     R2 ; [+16]
        8 LOADB                            R3 0
        9 GETTABLEKS                       R4 R2 K1 ["pivot"]
       11 GETTABLEKS                       R5 R1 K1 ["pivot"]
       13 JUMPIFNOTEQ                      R4 R5 ; [+9]
       15 GETTABLEKS                       R4 R2 K2 ["size"]
       17 GETTABLEKS                       R5 R1 K2 ["size"]
       19 JUMPIFEQ                         R4 R5 ; [+2]
       21 LOADB                            R3 0 +1
       22 LOADB                            R3 1
       23 RETURN                           R3 1

PROTO_19:
        0 LOADK                            R6 K0 ["PVInstance"]
        1 NAMECALL                         R4 R0 K1 ["IsA"]
        3 CALL                             R4 2 1
        4 JUMPIF                           R4 ; [+3]
        5 LOADNIL                          R4
        6 LOADN                            R5 1
        7 RETURN                           R4 2
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K2 ["cloneAsArchivable"]
       11 MOVE                             R5 R0
       12 CALL                             R4 1 1
       13 JUMPIF                           R4 ; [+3]
       14 LOADNIL                          R5
       15 LOADN                            R6 1
       16 RETURN                           R5 2
       17 GETUPVAL                         R5 1
       18 MOVE                             R6 R4
       19 CALL                             R5 1 0
       20 JUMPIFNOT                        R3 ; [+3]
       21 MOVE                             R5 R3
       22 MOVE                             R6 R4
       23 CALL                             R5 1 0
       24 JUMPIFNOT                        R1 ; [+23]
       25 NAMECALL                         R5 R4 K3 ["GetPivot"]
       27 CALL                             R5 1 1
       28 GETUPVAL                         R10 2
       29 CALL                             R10 0 1
       30 JUMPIFNOT                        R10 ; [+8]
       31 LOADK                            R12 K4 ["BasePart"]
       32 NAMECALL                         R10 R4 K1 ["IsA"]
       34 CALL                             R10 2 1
       35 JUMPIFNOT                        R10 ; [+3]
       36 GETTABLEKS                       R9 R4 K5 ["Position"]
       38 JUMP                             ; [+5]
       39 NAMECALL                         R9 R4 K3 ["GetPivot"]
       41 CALL                             R9 1 1
       42 GETTABLEKS                       R9 R9 K5 ["Position"]
       44 SUB                              R8 R5 R9
       45 NAMECALL                         R6 R4 K6 ["PivotTo"]
       47 CALL                             R6 2 0
       48 LOADN                            R5 1
       49 JUMPIFNOT                        R2 ; [+42]
       50 GETUPVAL                         R6 0
       51 GETTABLEKS                       R6 R6 K7 ["getLocalBoundingBoxSize"]
       53 MOVE                             R7 R4
       54 CALL                             R6 1 1
       55 JUMPIFNOT                        R6 ; [+36]
       56 GETTABLEKS                       R8 R6 K8 ["X"]
       58 GETTABLEKS                       R9 R6 K9 ["Y"]
       60 GETTABLEKS                       R10 R6 K10 ["Z"]
       62 FASTCALL                         MATH_MAX ; [+2]
       63 GETIMPORT                        R7 K13 [math.max]
       65 CALL                             R7 3 1
       66 LOADN                            R8 0
       67 JUMPIFNOTLE                      R7 R8 ; [+3]
       69 LOADN                            R5 1
       70 JUMP                             ; [+1]
       71 DIVRK                            R5 K14 [2] R7
       72 LOADK                            R9 K15 ["Model"]
       73 NAMECALL                         R7 R4 K1 ["IsA"]
       75 CALL                             R7 2 1
       76 JUMPIFNOT                        R7 ; [+5]
       77 MOVE                             R9 R5
       78 NAMECALL                         R7 R4 K16 ["ScaleTo"]
       80 CALL                             R7 2 0
       81 RETURN                           R4 2
       82 LOADK                            R9 K4 ["BasePart"]
       83 NAMECALL                         R7 R4 K1 ["IsA"]
       85 CALL                             R7 2 1
       86 JUMPIFNOT                        R7 ; [+5]
       87 GETTABLEKS                       R7 R4 K17 ["Size"]
       89 MUL                              R7 R7 R5
       90 SETTABLEKS                       R7 R4 K17 ["Size"]
       92 RETURN                           R4 2

PROTO_20:
        0 JUMPIF                           R2 ; [+21]
        1 JUMPIF                           R3 ; [+20]
        2 JUMPIF                           R4 ; [+19]
        3 JUMPIF                           R5 ; [+18]
        4 GETUPVAL                         R6 0
        5 CALL                             R6 0 1
        6 JUMPIFNOT                        R6 ; [+9]
        7 LOADK                            R9 K0 ["FaceInstance"]
        8 LOADB                            R10 1
        9 NAMECALL                         R7 R0 K1 ["FindFirstChildWhichIsA"]
       11 CALL                             R7 3 1
       12 JUMPIFNOTEQKNIL                  R7 ; [+2]
       14 LOADB                            R6 0 +1
       15 LOADB                            R6 1
       16 JUMPIF                           R6 ; [+5]
       17 MOVE                             R6 R1
       18 MOVE                             R7 R0
       19 CALL                             R6 1 1
       20 LOADN                            R7 1
       21 RETURN                           R6 2
       22 LOADK                            R8 K2 ["PVInstance"]
       23 NAMECALL                         R6 R0 K3 ["IsA"]
       25 CALL                             R6 2 1
       26 JUMPIF                           R6 ; [+5]
       27 MOVE                             R6 R1
       28 MOVE                             R7 R0
       29 CALL                             R6 1 1
       30 LOADN                            R7 1
       31 RETURN                           R6 2
       32 JUMPIF                           R4 ; [+30]
       33 JUMPIFNOT                        R5 ; [+29]
       34 GETUPVAL                         R7 1
       35 GETTABLEKS                       R7 R7 K4 ["snapshotExportFingerprint"]
       37 MOVE                             R8 R0
       38 CALL                             R7 1 1
       39 LOADB                            R6 0
       40 JUMPIFEQKNIL                     R7 ; [+16]
       42 LOADB                            R6 0
       43 GETTABLEKS                       R8 R7 K5 ["pivot"]
       45 GETTABLEKS                       R9 R5 K5 ["pivot"]
       47 JUMPIFNOTEQ                      R8 R9 ; [+9]
       49 GETTABLEKS                       R8 R7 K6 ["size"]
       51 GETTABLEKS                       R9 R5 K6 ["size"]
       53 JUMPIFEQ                         R8 R9 ; [+2]
       55 LOADB                            R6 0 +1
       56 LOADB                            R6 1
       57 JUMPIFNOT                        R6 ; [+5]
       58 GETTABLEKS                       R6 R5 K7 ["glb"]
       60 GETTABLEKS                       R7 R5 K8 ["scale"]
       62 RETURN                           R6 2
       63 GETUPVAL                         R6 1
       64 GETTABLEKS                       R6 R6 K9 ["cloneAsArchivable"]
       66 MOVE                             R7 R0
       67 CALL                             R6 1 1
       68 JUMPIF                           R6 ; [+5]
       69 MOVE                             R7 R1
       70 MOVE                             R8 R0
       71 CALL                             R7 1 1
       72 LOADN                            R8 1
       73 RETURN                           R7 2
       74 GETUPVAL                         R7 2
       75 MOVE                             R8 R6
       76 CALL                             R7 1 0
       77 JUMPIFNOT                        R4 ; [+3]
       78 MOVE                             R7 R4
       79 MOVE                             R8 R6
       80 CALL                             R7 1 0
       81 JUMPIFNOT                        R2 ; [+23]
       82 NAMECALL                         R7 R6 K10 ["GetPivot"]
       84 CALL                             R7 1 1
       85 GETUPVAL                         R12 3
       86 CALL                             R12 0 1
       87 JUMPIFNOT                        R12 ; [+8]
       88 LOADK                            R14 K11 ["BasePart"]
       89 NAMECALL                         R12 R6 K3 ["IsA"]
       91 CALL                             R12 2 1
       92 JUMPIFNOT                        R12 ; [+3]
       93 GETTABLEKS                       R11 R6 K12 ["Position"]
       95 JUMP                             ; [+5]
       96 NAMECALL                         R11 R6 K10 ["GetPivot"]
       98 CALL                             R11 1 1
       99 GETTABLEKS                       R11 R11 K12 ["Position"]
      101 SUB                              R10 R7 R11
      102 NAMECALL                         R8 R6 K13 ["PivotTo"]
      104 CALL                             R8 2 0
      105 LOADN                            R7 1
      106 JUMPIFNOT                        R3 ; [+42]
      107 GETUPVAL                         R8 1
      108 GETTABLEKS                       R8 R8 K14 ["getLocalBoundingBoxSize"]
      110 MOVE                             R9 R6
      111 CALL                             R8 1 1
      112 JUMPIFNOT                        R8 ; [+36]
      113 GETTABLEKS                       R10 R8 K15 ["X"]
      115 GETTABLEKS                       R11 R8 K16 ["Y"]
      117 GETTABLEKS                       R12 R8 K17 ["Z"]
      119 FASTCALL                         MATH_MAX ; [+2]
      120 GETIMPORT                        R9 K20 [math.max]
      122 CALL                             R9 3 1
      123 LOADN                            R10 0
      124 JUMPIFNOTLE                      R9 R10 ; [+3]
      126 LOADN                            R7 1
      127 JUMP                             ; [+1]
      128 DIVRK                            R7 K21 [2] R9
      129 LOADK                            R11 K22 ["Model"]
      130 NAMECALL                         R9 R6 K3 ["IsA"]
      132 CALL                             R9 2 1
      133 JUMPIFNOT                        R9 ; [+5]
      134 MOVE                             R11 R7
      135 NAMECALL                         R9 R6 K23 ["ScaleTo"]
      137 CALL                             R9 2 0
      138 JUMP                             ; [+10]
      139 LOADK                            R11 K11 ["BasePart"]
      140 NAMECALL                         R9 R6 K3 ["IsA"]
      142 CALL                             R9 2 1
      143 JUMPIFNOT                        R9 ; [+5]
      144 GETTABLEKS                       R9 R6 K24 ["Size"]
      146 MUL                              R9 R9 R7
      147 SETTABLEKS                       R9 R6 K24 ["Size"]
      149 MOVE                             R9 R1
      150 MOVE                             R10 R6
      151 FASTPCALL                        pcall 2 ; [+2]
      152 GETIMPORT                        R8 K26 [pcall]
      154 CALL                             R8 2 2
      155 NAMECALL                         R10 R6 K27 ["Destroy"]
      157 CALL                             R10 1 0
      158 JUMPIF                           R8 ; [+5]
      159 GETIMPORT                        R10 K29 [error]
      161 MOVE                             R11 R9
      162 LOADN                            R12 0
      163 CALL                             R10 2 0
      164 MOVE                             R10 R9
      165 MOVE                             R11 R7
      166 RETURN                           R10 2

PROTO_21:
        0 LOADK                            R3 K0 ["MeshPart"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+1]
        5 RETURN                           R0 1
        6 LOADK                            R3 K2 ["Model"]
        7 NAMECALL                         R1 R0 K1 ["IsA"]
        9 CALL                             R1 2 1
       10 JUMPIF                           R1 ; [+2]
       11 LOADNIL                          R1
       12 RETURN                           R1 1
       13 LOADNIL                          R1
       14 NAMECALL                         R2 R0 K3 ["GetDescendants"]
       16 CALL                             R2 1 3
       17 FORGPREP                         R2
       18 LOADK                            R9 K0 ["MeshPart"]
       19 NAMECALL                         R7 R6 K1 ["IsA"]
       21 CALL                             R7 2 1
       22 JUMPIFNOT                        R7 ; [+4]
       23 JUMPIFNOT                        R1 ; [+2]
       24 LOADNIL                          R7
       25 RETURN                           R7 1
       26 MOVE                             R1 R6
       27 FORGLOOP                         R2 2 ; [-10]
       29 RETURN                           R1 1

PROTO_22:
        0 NAMECALL                         R1 R0 K0 ["GetDescendants"]
        2 CALL                             R1 1 3
        3 FORGPREP                         R1
        4 LOADK                            R8 K1 ["BasePart"]
        5 NAMECALL                         R6 R5 K2 ["IsA"]
        7 CALL                             R6 2 1
        8 JUMPIFNOT                        R6 ; [+7]
        9 LOADK                            R8 K3 ["MeshPart"]
       10 NAMECALL                         R6 R5 K2 ["IsA"]
       12 CALL                             R6 2 1
       13 JUMPIF                           R6 ; [+2]
       14 LOADB                            R6 1
       15 RETURN                           R6 1
       16 FORGLOOP                         R1 2 ; [-13]
       18 LOADB                            R1 0
       19 RETURN                           R1 1

PROTO_23:
        0 LOADK                            R3 K0 ["Model"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+9]
        5 GETUPVAL                         R1 0
        6 CALL                             R1 0 1
        7 JUMPIFNOT                        R1 ; [+6]
        8 GETUPVAL                         R1 1
        9 MOVE                             R2 R0
       10 CALL                             R1 1 1
       11 JUMPIFNOT                        R1 ; [+2]
       12 LOADNIL                          R1
       13 RETURN                           R1 1
       14 GETUPVAL                         R1 2
       15 GETTABLEKS                       R1 R1 K2 ["resolveSingleMeshPart"]
       17 MOVE                             R2 R0
       18 CALL                             R1 1 -1
       19 RETURN                           R1 -1

PROTO_24:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+8]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["isMultiMeshModel"]
        6 MOVE                             R2 R0
        7 CALL                             R1 1 1
        8 JUMPIFNOT                        R1 ; [+2]
        9 LOADB                            R1 1
       10 RETURN                           R1 1
       11 LOADK                            R3 K1 ["Model"]
       12 NAMECALL                         R1 R0 K2 ["IsA"]
       14 CALL                             R1 2 1
       15 JUMPIFNOT                        R1 ; [+6]
       16 GETUPVAL                         R1 2
       17 CALL                             R1 0 1
       18 JUMPIFNOT                        R1 ; [+3]
       19 GETUPVAL                         R1 3
       20 MOVE                             R2 R0
       21 CALL                             R1 1 1
       22 RETURN                           R1 1

PROTO_25:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolveTextureGenMeshPart"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFNOT                        R1 ; [+6]
        6 MOVE                             R2 R1
        7 GETUPVAL                         R3 1
        8 CALL                             R3 0 1
        9 GETUPVAL                         R4 1
       10 CALL                             R4 0 -1
       11 RETURN                           R2 -1
       12 MOVE                             R2 R0
       13 LOADB                            R3 1
       14 LOADNIL                          R4
       15 RETURN                           R2 3

PROTO_26:
        0 LOADK                            R3 K0 ["PVInstance"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+17]
        5 GETUPVAL                         R2 0
        6 CALL                             R2 0 1
        7 JUMPIFNOT                        R2 ; [+8]
        8 LOADK                            R4 K2 ["BasePart"]
        9 NAMECALL                         R2 R0 K1 ["IsA"]
       11 CALL                             R2 2 1
       12 JUMPIFNOT                        R2 ; [+3]
       13 GETTABLEKS                       R1 R0 K3 ["Position"]
       15 RETURN                           R1 1
       16 NAMECALL                         R1 R0 K4 ["GetPivot"]
       18 CALL                             R1 1 1
       19 GETTABLEKS                       R1 R1 K3 ["Position"]
       21 RETURN                           R1 1
       22 LOADK                            R1 K5 [{0, 0, 0}]
       23 RETURN                           R1 1

PROTO_27:
        0 GETUPVAL                         R3 0
        1 SUB                              R2 R0 R3
        2 GETUPVAL                         R3 1
        3 MUL                              R1 R2 R3
        4 RETURN                           R1 1

PROTO_28:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolveTextureGenExportTarget"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 3
        5 GETUPVAL                         R5 1
        6 MOVE                             R6 R1
        7 CALL                             R5 1 2
        8 JUMPIFNOT                        R5 ; [+1]
        9 JUMPIF                           R6 ; [+2]
       10 LOADNIL                          R4
       11 JUMP                             ; [+2]
       12 ADD                              R7 R5 R6
       13 DIVK                             R4 R7 K1 [2]
       14 LOADK                            R8 K2 ["PVInstance"]
       15 NAMECALL                         R6 R1 K3 ["IsA"]
       17 CALL                             R6 2 1
       18 JUMPIFNOT                        R6 ; [+17]
       19 GETUPVAL                         R6 2
       20 CALL                             R6 0 1
       21 JUMPIFNOT                        R6 ; [+8]
       22 LOADK                            R8 K4 ["BasePart"]
       23 NAMECALL                         R6 R1 K3 ["IsA"]
       25 CALL                             R6 2 1
       26 JUMPIFNOT                        R6 ; [+3]
       27 GETTABLEKS                       R5 R1 K5 ["Position"]
       29 JUMP                             ; [+7]
       30 NAMECALL                         R5 R1 K6 ["GetPivot"]
       32 CALL                             R5 1 1
       33 GETTABLEKS                       R5 R5 K5 ["Position"]
       35 JUMP                             ; [+1]
       36 LOADK                            R5 K7 [{0, 0, 0}]
       37 JUMPIFNOT                        R2 ; [+2]
       38 MOVE                             R6 R5
       39 JUMP                             ; [+1]
       40 LOADK                            R6 K7 [{0, 0, 0}]
       41 GETUPVAL                         R7 0
       42 GETTABLEKS                       R7 R7 K8 ["getLocalBoundingBoxSize"]
       44 MOVE                             R8 R1
       45 CALL                             R7 1 1
       46 LOADN                            R8 1
       47 JUMPIFNOT                        R3 ; [+17]
       48 JUMPIFNOT                        R7 ; [+16]
       49 GETTABLEKS                       R10 R7 K9 ["X"]
       51 GETTABLEKS                       R11 R7 K10 ["Y"]
       53 GETTABLEKS                       R12 R7 K11 ["Z"]
       55 FASTCALL                         MATH_MAX ; [+2]
       56 GETIMPORT                        R9 K14 [math.max]
       58 CALL                             R9 3 1
       59 LOADN                            R10 0
       60 JUMPIFNOTLE                      R9 R10 ; [+3]
       62 LOADN                            R8 1
       63 JUMP                             ; [+1]
       64 DIVRK                            R8 K1 [2] R9
       65 NEWCLOSURE                       R9 P0
       66 CAPTURE                          VAL R6
       67 CAPTURE                          REF R8
       68 JUMPIFNOT                        R7 ; [+2]
       69 MUL                              R10 R7 R8
       70 JUMP                             ; [+1]
       71 LOADNIL                          R10
       72 MOVE                             R11 R9
       73 MOVE                             R12 R5
       74 MOVE                             R13 R10
       75 OR                               R14 R4 R5
       76 CLOSEUPVALS                      R8
       77 RETURN                           R11 4

PROTO_29:
        0 LOADK                            R3 K0 ["Model"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIF                           R1 ; [+2]
        5 LOADB                            R1 0
        6 RETURN                           R1 1
        7 LOADN                            R1 0
        8 NAMECALL                         R2 R0 K2 ["GetDescendants"]
       10 CALL                             R2 1 3
       11 FORGPREP                         R2
       12 LOADK                            R9 K3 ["MeshPart"]
       13 NAMECALL                         R7 R6 K1 ["IsA"]
       15 CALL                             R7 2 1
       16 JUMPIFNOT                        R7 ; [+6]
       17 ADDK                             R1 R1 K4 [1]
       18 LOADN                            R7 1
       19 JUMPIFNOTLT                      R7 R1 ; [+3]
       21 LOADB                            R7 1
       22 RETURN                           R7 1
       23 FORGLOOP                         R2 2 ; [-12]
       25 LOADB                            R2 0
       26 RETURN                           R2 1

PROTO_30:
        0 LOADK                            R3 K0 ["Model"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIF                           R1 ; [+2]
        5 LOADB                            R1 0
        6 RETURN                           R1 1
        7 NAMECALL                         R1 R0 K2 ["GetChildren"]
        9 CALL                             R1 1 1
       10 LOADB                            R2 0
       11 LENGTH                           R3 R1
       12 JUMPIFNOTEQKN                    R3 K3 [1] ; [+18]
       14 GETTABLEN                        R2 R1 1
       15 LOADK                            R4 K4 ["MeshPart"]
       16 NAMECALL                         R2 R2 K1 ["IsA"]
       18 CALL                             R2 2 1
       19 JUMPIFNOT                        R2 ; [+11]
       20 GETTABLEKS                       R3 R0 K5 ["Name"]
       22 GETTABLEN                        R5 R1 1
       23 GETTABLEKS                       R5 R5 K5 ["Name"]
       25 LOADK                            R6 K6 ["_Node"]
       26 CONCAT                           R4 R5 R6
       27 JUMPIFEQ                         R3 R4 ; [+2]
       29 LOADB                            R2 0 +1
       30 LOADB                            R2 1
       31 RETURN                           R2 1

PROTO_31:
        0 LOADK                            R4 K0 ["Model"]
        1 NAMECALL                         R2 R0 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 JUMPIF                           R2 ; [+2]
        5 LOADB                            R1 0
        6 JUMP                             ; [+25]
        7 NAMECALL                         R2 R0 K2 ["GetChildren"]
        9 CALL                             R2 1 1
       10 LOADB                            R1 0
       11 LENGTH                           R3 R2
       12 JUMPIFNOTEQKN                    R3 K3 [1] ; [+19]
       14 GETTABLEN                        R3 R2 1
       15 LOADK                            R5 K4 ["MeshPart"]
       16 NAMECALL                         R3 R3 K1 ["IsA"]
       18 CALL                             R3 2 1
       19 MOVE                             R1 R3
       20 JUMPIFNOT                        R1 ; [+11]
       21 GETTABLEKS                       R3 R0 K5 ["Name"]
       23 GETTABLEN                        R5 R2 1
       24 GETTABLEKS                       R5 R5 K5 ["Name"]
       26 LOADK                            R6 K6 ["_Node"]
       27 CONCAT                           R4 R5 R6
       28 JUMPIFEQ                         R3 R4 ; [+2]
       30 LOADB                            R1 0 +1
       31 LOADB                            R1 1
       32 JUMPIFNOT                        R1 ; [+12]
       33 NAMECALL                         R2 R0 K2 ["GetChildren"]
       35 CALL                             R2 1 1
       36 GETTABLEN                        R1 R2 1
       37 GETTABLEKS                       R2 R0 K7 ["Parent"]
       39 SETTABLEKS                       R2 R1 K7 ["Parent"]
       41 NAMECALL                         R2 R0 K8 ["Destroy"]
       43 CALL                             R2 1 0
       44 RETURN                           R1 1
       45 NAMECALL                         R1 R0 K9 ["GetDescendants"]
       47 CALL                             R1 1 3
       48 FORGPREP                         R1
       49 LOADK                            R9 K0 ["Model"]
       50 NAMECALL                         R7 R5 K1 ["IsA"]
       52 CALL                             R7 2 1
       53 JUMPIF                           R7 ; [+2]
       54 LOADB                            R6 0
       55 JUMP                             ; [+25]
       56 NAMECALL                         R7 R5 K2 ["GetChildren"]
       58 CALL                             R7 1 1
       59 LOADB                            R6 0
       60 LENGTH                           R8 R7
       61 JUMPIFNOTEQKN                    R8 K3 [1] ; [+19]
       63 GETTABLEN                        R8 R7 1
       64 LOADK                            R10 K4 ["MeshPart"]
       65 NAMECALL                         R8 R8 K1 ["IsA"]
       67 CALL                             R8 2 1
       68 MOVE                             R6 R8
       69 JUMPIFNOT                        R6 ; [+11]
       70 GETTABLEKS                       R8 R5 K5 ["Name"]
       72 GETTABLEN                        R10 R7 1
       73 GETTABLEKS                       R10 R10 K5 ["Name"]
       75 LOADK                            R11 K6 ["_Node"]
       76 CONCAT                           R9 R10 R11
       77 JUMPIFEQ                         R8 R9 ; [+2]
       79 LOADB                            R6 0 +1
       80 LOADB                            R6 1
       81 JUMPIFNOT                        R6 ; [+11]
       82 NAMECALL                         R7 R5 K2 ["GetChildren"]
       84 CALL                             R7 1 1
       85 GETTABLEN                        R6 R7 1
       86 GETTABLEKS                       R7 R5 K7 ["Parent"]
       88 SETTABLEKS                       R7 R6 K7 ["Parent"]
       90 NAMECALL                         R6 R5 K8 ["Destroy"]
       92 CALL                             R6 1 0
       93 FORGLOOP                         R1 2 ; [-45]
       95 RETURN                           R0 1

PROTO_32:
        0 LOADK                            R3 K0 ["Model"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+7]
        5 GETTABLEKS                       R1 R0 K2 ["Name"]
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K3 ["WORKSPACE_WRAPPER_NAME"]
       10 JUMPIFEQ                         R1 R2 ; [+3]
       12 LOADNIL                          R1
       13 RETURN                           R1 1
       14 NAMECALL                         R1 R0 K4 ["GetChildren"]
       16 CALL                             R1 1 1
       17 LENGTH                           R2 R1
       18 JUMPIFNOTEQKN                    R2 K5 [1] ; [+12]
       20 GETTABLEN                        R2 R1 1
       21 LOADK                            R4 K0 ["Model"]
       22 NAMECALL                         R2 R2 K1 ["IsA"]
       24 CALL                             R2 2 1
       25 JUMPIFNOT                        R2 ; [+5]
       26 GETTABLEN                        R2 R1 1
       27 NAMECALL                         R2 R2 K4 ["GetChildren"]
       29 CALL                             R2 1 -1
       30 RETURN                           R2 -1
       31 RETURN                           R1 1

PROTO_33:
        0 LOADK                            R4 K0 ["Model"]
        1 NAMECALL                         R2 R0 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 JUMPIFNOT                        R2 ; [+16]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R4 R0 K2 ["Name"]
        8 GETTABLE                         R2 R3 R4
        9 JUMPIFNOT                        R2 ; [+11]
       10 NAMECALL                         R2 R0 K3 ["GetChildren"]
       12 CALL                             R2 1 3
       13 FORGPREP                         R2
       14 GETUPVAL                         R7 1
       15 MOVE                             R8 R6
       16 LOADB                            R9 1
       17 CALL                             R7 2 0
       18 FORGLOOP                         R2 2 ; [-5]
       20 RETURN                           R0 0
       21 GETUPVAL                         R3 2
       22 JUMPIFNOT                        R3 ; [+5]
       23 JUMPIFNOT                        R1 ; [+4]
       24 GETUPVAL                         R2 3
       25 MOVE                             R3 R0
       26 CALL                             R2 1 1
       27 JUMP                             ; [+1]
       28 LOADNIL                          R2
       29 JUMPIFNOT                        R2 ; [+11]
       30 MOVE                             R3 R2
       31 LOADNIL                          R4
       32 LOADNIL                          R5
       33 FORGPREP                         R3
       34 GETUPVAL                         R8 1
       35 MOVE                             R9 R7
       36 LOADB                            R10 0
       37 CALL                             R8 2 0
       38 FORGLOOP                         R3 2 ; [-5]
       40 RETURN                           R0 0
       41 GETUPVAL                         R4 4
       42 GETUPVAL                         R6 2
       43 JUMPIFNOT                        R6 ; [+4]
       44 GETUPVAL                         R5 5
       45 MOVE                             R6 R0
       46 CALL                             R5 1 1
       47 JUMP                             ; [+1]
       48 MOVE                             R5 R0
       49 FASTCALL2                        TABLE_INSERT R4 R5 ; [+3]
       51 GETIMPORT                        R3 K6 [table.insert]
       53 CALL                             R3 2 0
       54 RETURN                           R0 0

PROTO_34:
        0 LOADB                            R2 0
        1 JUMPIFEQKNIL                     R1 ; [+7]
        3 GETTABLEKS                       R3 R1 K0 ["exporterWrappers"]
        5 JUMPIFEQKB                       R3 TRUE ; [+2]
        7 LOADB                            R2 0 +1
        8 LOADB                            R2 1
        9 NEWTABLE                         R3 0 0
       11 NEWCLOSURE                       R4 P0
       12 CAPTURE                          UPVAL U0
       13 CAPTURE                          VAL R4
       14 CAPTURE                          VAL R2
       15 CAPTURE                          UPVAL U1
       16 CAPTURE                          VAL R3
       17 CAPTURE                          UPVAL U2
       18 MOVE                             R5 R0
       19 LOADNIL                          R6
       20 LOADNIL                          R7
       21 FORGPREP                         R5
       22 MOVE                             R10 R4
       23 MOVE                             R11 R9
       24 LOADB                            R12 1
       25 CALL                             R10 2 0
       26 FORGLOOP                         R5 2 ; [-5]
       28 RETURN                           R3 1

PROTO_35:
        0 JUMPIF                           R1 ; [+2]
        1 LOADN                            R2 0
        2 RETURN                           R2 1
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K0 ["getLocalBoundingBoxSize"]
        6 MOVE                             R3 R0
        7 CALL                             R2 1 1
        8 JUMPIFNOT                        R2 ; [+3]
        9 GETTABLEKS                       R3 R2 K1 ["X"]
       11 JUMP                             ; [+2]
       12 GETTABLEKS                       R3 R1 K1 ["X"]
       14 GETTABLEKS                       R7 R1 K1 ["X"]
       16 DIVK                             R6 R7 K3 [2]
       17 DIVK                             R7 R3 K3 [2]
       18 ADD                              R5 R6 R7
       19 ADDK                             R4 R5 K2 [1]
       20 RETURN                           R4 1

PROTO_36:
        0 LOADK                            R4 K0 ["PVInstance"]
        1 NAMECALL                         R2 R0 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 JUMPIF                           R2 ; [+1]
        5 RETURN                           R0 0
        6 NAMECALL                         R5 R0 K2 ["GetPivot"]
        8 CALL                             R5 1 1
        9 MUL                              R4 R1 R5
       10 NAMECALL                         R2 R0 K3 ["PivotTo"]
       12 CALL                             R2 2 0
       13 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["applyWorldTransform"]
        3 MOVE                             R3 R0
        4 GETIMPORT                        R4 K3 [CFrame.new]
        6 MOVE                             R5 R1
        7 CALL                             R4 1 -1
        8 CALL                             R2 -1 0
        9 RETURN                           R0 0

PROTO_38:
        0 LOADK                            R3 K0 ["PVInstance"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIF                           R1 ; [+1]
        5 RETURN                           R0 0
        6 NAMECALL                         R4 R0 K2 ["GetPivot"]
        8 CALL                             R4 1 1
        9 GETIMPORT                        R5 K5 [CFrame.Angles]
       11 LOADN                            R6 0
       12 LOADK                            R7 K6 [3.141592653589793]
       13 LOADN                            R8 0
       14 CALL                             R5 3 1
       15 MUL                              R3 R4 R5
       16 NAMECALL                         R1 R0 K7 ["PivotTo"]
       18 CALL                             R1 2 0
       19 RETURN                           R0 0

PROTO_39:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+8]
        3 LOADK                            R4 K0 ["BasePart"]
        4 NAMECALL                         R2 R0 K1 ["IsA"]
        6 CALL                             R2 2 1
        7 JUMPIFNOT                        R2 ; [+3]
        8 GETTABLEKS                       R1 R0 K2 ["Position"]
       10 JUMP                             ; [+5]
       11 NAMECALL                         R1 R0 K3 ["GetPivot"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R1 R1 K2 ["Position"]
       16 GETIMPORT                        R4 K6 [CFrame.new]
       18 MOVE                             R5 R1
       19 CALL                             R4 1 1
       20 GETIMPORT                        R5 K8 [CFrame.Angles]
       22 LOADN                            R6 0
       23 LOADK                            R7 K9 [3.141592653589793]
       24 LOADN                            R8 0
       25 CALL                             R5 3 1
       26 MUL                              R3 R4 R5
       27 GETIMPORT                        R4 K6 [CFrame.new]
       29 MINUS                            R5 R1
       30 CALL                             R4 1 1
       31 MUL                              R2 R3 R4
       32 RETURN                           R2 1

PROTO_40:
        0 LOADK                            R5 K0 ["PVInstance"]
        1 NAMECALL                         R3 R0 K1 ["IsA"]
        3 CALL                             R3 2 1
        4 JUMPIFNOT                        R3 ; [+1]
        5 JUMPIF                           R1 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K2 ["computeBesideSourceOffsetX"]
       10 MOVE                             R4 R0
       11 MOVE                             R5 R2
       12 CALL                             R3 2 1
       13 GETIMPORT                        R7 K5 [CFrame.new]
       15 MOVE                             R8 R3
       16 LOADN                            R9 0
       17 LOADN                            R10 0
       18 CALL                             R7 3 1
       19 MUL                              R6 R1 R7
       20 NAMECALL                         R4 R0 K6 ["PivotTo"]
       22 CALL                             R4 2 0
       23 RETURN                           R0 0

PROTO_41:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["translate"]
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 1
        5 MOVE                             R5 R1
        6 GETUPVAL                         R8 2
        7 GETTABLE                         R7 R8 R1
        8 OR                               R6 R7 R1
        9 CALL                             R2 4 -1
       10 RETURN                           R2 -1

PROTO_42:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 RETURN                           R2 1

PROTO_43:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["string"] ; [+18]
        7 GETIMPORT                        R1 K4 [string.find]
        9 GETIMPORT                        R2 K6 [string.lower]
       11 MOVE                             R3 R0
       12 CALL                             R2 1 1
       13 LOADK                            R3 K7 ["moderat"]
       14 CALL                             R1 2 1
       15 JUMPIFNOT                        R1 ; [+8]
       16 GETUPVAL                         R1 0
       17 GETTABLEKS                       R1 R1 K8 ["Enums"]
       19 GETTABLEKS                       R1 R1 K9 ["FailureReason"]
       21 GETTABLEKS                       R1 R1 K10 ["GenerationModerated"]
       23 RETURN                           R1 1
       24 GETUPVAL                         R1 0
       25 GETTABLEKS                       R1 R1 K8 ["Enums"]
       27 GETTABLEKS                       R1 R1 K9 ["FailureReason"]
       29 GETTABLEKS                       R1 R1 K11 ["GenerationFailed"]
       31 RETURN                           R1 1

PROTO_44:
        0 MOVE                             R7 R6
        1 JUMPIF                           R7 ; [+3]
        2 GETUPVAL                         R7 0
        3 GETTABLEKS                       R7 R7 K0 ["MAX_POLL_ATTEMPTS"]
        5 LOADN                            R8 0
        6 JUMPIFNOTLT                      R8 R7 ; [+151]
        8 ADDK                             R8 R8 K1 [1]
        9 MOVE                             R9 R0
       10 MOVE                             R10 R1
       11 CALL                             R9 1 1
       12 GETTABLEKS                       R10 R9 K2 ["ok"]
       14 JUMPIFNOTEQKB                    R10 FALSE ; [+53]
       16 GETTABLEKS                       R10 R9 K3 ["statusCode"]
       18 JUMPIFNOTEQKNIL                  R10 ; [+23]
       20 GETIMPORT                        R11 K5 [warn]
       22 LOADK                            R12 K6 ["[%*] %* transient poll failure: %*"]
       23 MOVE                             R14 R5
       24 MOVE                             R15 R1
       25 GETTABLEKS                       R17 R9 K7 ["errorMessage"]
       27 FASTCALL1                        TOSTRING R17 ; [+2]
       28 GETIMPORT                        R16 K9 [tostring]
       30 CALL                             R16 1 1
       31 NAMECALL                         R12 R12 K10 ["format"]
       33 CALL                             R12 4 1
       34 CALL                             R11 1 0
       35 GETIMPORT                        R11 K13 [task.wait]
       37 GETUPVAL                         R12 0
       38 GETTABLEKS                       R12 R12 K14 ["POLL_INTERVAL_SEC"]
       40 CALL                             R11 1 0
       41 JUMP                             ; [+115]
       42 GETTABLEKS                       R12 R9 K7 ["errorMessage"]
       44 JUMPIF                           R12 ; [+3]
       45 MOVE                             R12 R3
       46 MOVE                             R13 R4
       47 CALL                             R12 1 1
       48 FASTCALL1                        TOSTRING R12 ; [+2]
       49 GETIMPORT                        R11 K9 [tostring]
       51 CALL                             R11 1 1
       52 GETIMPORT                        R12 K5 [warn]
       54 LOADK                            R13 K15 ["[%*] %* aborted (statusCode=%*): %*"]
       55 MOVE                             R15 R5
       56 MOVE                             R16 R1
       57 MOVE                             R17 R10
       58 MOVE                             R18 R11
       59 NAMECALL                         R13 R13 K10 ["format"]
       61 CALL                             R13 5 1
       62 CALL                             R12 1 0
       63 GETIMPORT                        R12 K17 [error]
       65 MOVE                             R13 R11
       66 LOADN                            R14 0
       67 CALL                             R12 2 0
       68 GETTABLEKS                       R10 R9 K18 ["status"]
       70 JUMPIFNOTEQKS                    R10 K19 ["Completed"] ; [+31]
       72 MOVE                             R11 R2
       73 MOVE                             R12 R9
       74 CALL                             R11 1 1
       75 FASTCALL1                        TYPEOF R11 ; [+3]
       76 MOVE                             R13 R11
       77 GETIMPORT                        R12 K21 [typeof]
       79 CALL                             R12 1 1
       80 JUMPIFNOTEQKS                    R12 K22 ["string"] ; [+4]
       82 LENGTH                           R12 R11
       83 JUMPIFNOTEQKN                    R12 K23 [0] ; [+17]
       85 GETIMPORT                        R12 K5 [warn]
       87 LOADK                            R13 K24 ["[%*] %* status COMPLETED but result is missing"]
       88 MOVE                             R15 R5
       89 MOVE                             R16 R1
       90 NAMECALL                         R13 R13 K10 ["format"]
       92 CALL                             R13 3 1
       93 CALL                             R12 1 0
       94 GETIMPORT                        R12 K17 [error]
       96 MOVE                             R13 R3
       97 MOVE                             R14 R4
       98 CALL                             R13 1 1
       99 LOADN                            R14 0
      100 CALL                             R12 2 0
      101 RETURN                           R11 1
      102 JUMPIFNOTEQKS                    R10 K25 ["Failed"] ; [+30]
      104 GETIMPORT                        R11 K5 [warn]
      106 LOADK                            R12 K26 ["[%*] %* failed at stage=%* errorMessage=%*"]
      107 MOVE                             R14 R5
      108 MOVE                             R15 R1
      109 GETTABLEKS                       R17 R9 K27 ["currentStage"]
      111 FASTCALL1                        TOSTRING R17 ; [+2]
      112 GETIMPORT                        R16 K9 [tostring]
      114 CALL                             R16 1 1
      115 GETTABLEKS                       R18 R9 K7 ["errorMessage"]
      117 FASTCALL1                        TOSTRING R18 ; [+2]
      118 GETIMPORT                        R17 K9 [tostring]
      120 CALL                             R17 1 1
      121 NAMECALL                         R12 R12 K10 ["format"]
      123 CALL                             R12 5 1
      124 CALL                             R11 1 0
      125 GETIMPORT                        R11 K17 [error]
      127 MOVE                             R12 R3
      128 MOVE                             R13 R4
      129 CALL                             R12 1 1
      130 LOADN                            R13 0
      131 CALL                             R11 2 0
      132 JUMP                             ; [+18]
      133 JUMPIFNOTEQKS                    R10 K28 ["Canceled"] ; [+17]
      135 GETIMPORT                        R11 K5 [warn]
      137 LOADK                            R12 K29 ["[%*] %* cancelled"]
      138 MOVE                             R14 R5
      139 MOVE                             R15 R1
      140 NAMECALL                         R12 R12 K10 ["format"]
      142 CALL                             R12 3 1
      143 CALL                             R11 1 0
      144 GETIMPORT                        R11 K17 [error]
      146 MOVE                             R12 R3
      147 LOADK                            R13 K30 ["UserCancelled"]
      148 CALL                             R12 1 1
      149 LOADN                            R13 0
      150 CALL                             R11 2 0
      151 GETIMPORT                        R11 K13 [task.wait]
      153 GETUPVAL                         R12 0
      154 GETTABLEKS                       R12 R12 K14 ["POLL_INTERVAL_SEC"]
      156 CALL                             R11 1 0
      157 JUMPBACK                         ; [-152]
      158 GETIMPORT                        R9 K5 [warn]
      160 LOADK                            R10 K31 ["[%*] %* polling timed out after %* attempts"]
      161 MOVE                             R12 R5
      162 MOVE                             R13 R1
      163 MOVE                             R14 R7
      164 NAMECALL                         R10 R10 K10 ["format"]
      166 CALL                             R10 4 1
      167 CALL                             R9 1 0
      168 GETIMPORT                        R9 K17 [error]
      170 LOADK                            R10 K32 ["%* polling timed out after %* attempts"]
      171 MOVE                             R12 R5
      172 MOVE                             R13 R7
      173 NAMECALL                         R10 R10 K10 ["format"]
      175 CALL                             R10 3 1
      176 LOADN                            R11 0
      177 CALL                             R9 2 0
      178 RETURN                           R0 0

PROTO_45:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 GETUPVAL                         R4 2
        3 GETTABLE                         R2 R3 R4
        4 GETUPVAL                         R3 2
        5 FASTPCALL                        pcall 3 ; [+2]
        6 GETIMPORT                        R0 K1 [pcall]
        8 CALL                             R0 3 2
        9 JUMPIF                           R0 ; [+13]
       10 GETIMPORT                        R2 K3 [warn]
       12 GETIMPORT                        R3 K6 [string.format]
       14 LOADK                            R4 K7 ["[GenerationUtils.runWithConcurrencyAsync] worker %d errored: %s"]
       15 GETUPVAL                         R5 2
       16 FASTCALL1                        TOSTRING R1 ; [+3]
       17 MOVE                             R7 R1
       18 GETIMPORT                        R6 K9 [tostring]
       20 CALL                             R6 1 1
       21 CALL                             R3 3 -1
       22 CALL                             R2 -1 0
       23 GETUPVAL                         R2 3
       24 ADDK                             R2 R2 K10 [1]
       25 SETUPVAL                         R2 3
       26 GETUPVAL                         R2 4
       27 NAMECALL                         R2 R2 K11 ["Fire"]
       29 CALL                             R2 1 0
       30 GETUPVAL                         R2 5
       31 CALL                             R2 0 0
       32 RETURN                           R0 0

PROTO_46:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 JUMPIFNOTLT                      R1 R0 ; [+2]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 0
        6 ADDK                             R1 R1 K0 [1]
        7 SETUPVAL                         R1 0
        8 GETIMPORT                        R1 K3 [task.spawn]
       10 NEWCLOSURE                       R2 P0
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          VAL R0
       14 CAPTURE                          UPVAL U4
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          UPVAL U6
       17 CALL                             R1 1 0
       18 RETURN                           R0 0

PROTO_47:
        0 LENGTH                           R3 R0
        1 JUMPIFNOTEQKN                    R3 K0 [0] ; [+2]
        3 RETURN                           R0 0
        4 LOADN                            R4 1
        5 LOADN                            R5 0
        6 GETIMPORT                        R6 K3 [Instance.new]
        8 LOADK                            R7 K4 ["BindableEvent"]
        9 CALL                             R6 1 1
       10 NEWCLOSURE                       R7 P0
       11 CAPTURE                          REF R4
       12 CAPTURE                          VAL R3
       13 CAPTURE                          VAL R2
       14 CAPTURE                          VAL R0
       15 CAPTURE                          REF R5
       16 CAPTURE                          VAL R6
       17 CAPTURE                          VAL R7
       18 LOADN                            R10 1
       19 FASTCALL2                        MATH_MIN R1 R3 ; [+5]
       21 MOVE                             R12 R1
       22 MOVE                             R13 R3
       23 GETIMPORT                        R11 K7 [math.min]
       25 CALL                             R11 2 1
       26 MOVE                             R8 R11
       27 LOADN                            R9 1
       28 FORNPREP                         R8
       29 MOVE                             R11 R4
       30 JUMPIFNOTLT                      R3 R11 ; [+2]
       32 JUMP                             ; [+11]
       33 ADDK                             R4 R4 K8 [1]
       34 GETIMPORT                        R12 K11 [task.spawn]
       36 NEWCLOSURE                       R13 P1
       37 CAPTURE                          VAL R2
       38 CAPTURE                          VAL R0
       39 CAPTURE                          VAL R11
       40 CAPTURE                          REF R5
       41 CAPTURE                          VAL R6
       42 CAPTURE                          VAL R7
       43 CALL                             R12 1 0
       44 FORNLOOP                         R8
       45 JUMPIFNOTLT                      R5 R3 ; [+7]
       47 GETTABLEKS                       R8 R6 K12 ["Event"]
       49 NAMECALL                         R8 R8 K13 ["Wait"]
       51 CALL                             R8 1 0
       52 JUMPBACK                         ; [-8]
       53 NAMECALL                         R8 R6 K14 ["Destroy"]
       55 CALL                             R8 1 0
       56 CLOSEUPVALS                      R4
       57 RETURN                           R0 0

PROTO_48:
        0 LOADNIL                          R0
        1 LOADNIL                          R1
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["resolveInsertAsync"]
        5 JUMPIFNOT                        R2 ; [+10]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K0 ["resolveInsertAsync"]
        9 GETUPVAL                         R3 1
       10 GETUPVAL                         R4 2
       11 GETUPVAL                         R5 3
       12 CALL                             R2 3 2
       13 MOVE                             R0 R2
       14 MOVE                             R1 R3
       15 JUMP                             ; [+13]
       16 GETUPVAL                         R2 2
       17 GETTABLEKS                       R2 R2 K1 ["publishAssetAsync"]
       19 GETUPVAL                         R3 3
       20 CALL                             R2 1 1
       21 MOVE                             R0 R2
       22 GETUPVAL                         R2 2
       23 GETTABLEKS                       R2 R2 K2 ["loadAssetAsync"]
       25 GETTABLEKS                       R3 R0 K3 ["assetId"]
       27 CALL                             R2 1 1
       28 MOVE                             R1 R2
       29 GETUPVAL                         R2 0
       30 GETTABLEKS                       R2 R2 K4 ["assembleResult"]
       32 MOVE                             R3 R1
       33 GETUPVAL                         R4 4
       34 CALL                             R2 2 1
       35 GETUPVAL                         R3 5
       36 JUMPIFNOT                        R3 ; [+3]
       37 GETUPVAL                         R3 5
       38 GETTABLEKS                       R3 R3 K5 ["processLoadedModel"]
       40 JUMPIFNOT                        R3 ; [+3]
       41 MOVE                             R4 R3
       42 MOVE                             R5 R2
       43 CALL                             R4 1 0
       44 GETUPVAL                         R5 0
       45 GETTABLEKS                       R5 R5 K6 ["shouldCompensateImportRotation"]
       47 JUMPIFNOT                        R5 ; [+6]
       48 GETUPVAL                         R4 0
       49 GETTABLEKS                       R4 R4 K6 ["shouldCompensateImportRotation"]
       51 GETUPVAL                         R5 1
       52 CALL                             R4 1 1
       53 JUMP                             ; [+2]
       54 GETUPVAL                         R4 6
       55 CALL                             R4 0 1
       56 LOADNIL                          R5
       57 GETUPVAL                         R6 0
       58 GETTABLEKS                       R6 R6 K7 ["applyInPlace"]
       60 JUMPIFNOT                        R6 ; [+28]
       61 GETUPVAL                         R6 0
       62 GETTABLEKS                       R6 R6 K7 ["applyInPlace"]
       64 MOVE                             R7 R2
       65 DUPTABLE                         R8 K13 [{"sourceInstance", "sourceParent", "sourcePivotCFrame", "sourceLocalSize", "replaceInPlace"}]
       66 GETUPVAL                         R9 7
       67 SETTABLEKS                       R9 R8 K8 ["sourceInstance"]
       69 GETUPVAL                         R9 8
       70 SETTABLEKS                       R9 R8 K9 ["sourceParent"]
       72 GETUPVAL                         R9 9
       73 SETTABLEKS                       R9 R8 K10 ["sourcePivotCFrame"]
       75 GETUPVAL                         R9 10
       76 SETTABLEKS                       R9 R8 K11 ["sourceLocalSize"]
       78 GETUPVAL                         R10 4
       79 GETTABLEKS                       R10 R10 K12 ["replaceInPlace"]
       81 JUMPIFEQKB                       R10 TRUE ; [+2]
       83 LOADB                            R9 0 +1
       84 LOADB                            R9 1
       85 SETTABLEKS                       R9 R8 K12 ["replaceInPlace"]
       87 CALL                             R6 2 1
       88 MOVE                             R5 R6
       89 JUMPIF                           R5 ; [+9]
       90 GETUPVAL                         R6 0
       91 GETTABLEKS                       R6 R6 K14 ["cleanupLoadedInstance"]
       93 JUMPIFNOT                        R6 ; [+5]
       94 GETUPVAL                         R6 0
       95 GETTABLEKS                       R6 R6 K14 ["cleanupLoadedInstance"]
       97 MOVE                             R7 R2
       98 CALL                             R6 1 0
       99 JUMPIFNOT                        R5 ; [+2]
      100 MOVE                             R2 R5
      101 JUMP                             ; [+81]
      102 GETUPVAL                         R6 4
      103 GETTABLEKS                       R6 R6 K12 ["replaceInPlace"]
      105 JUMPIFNOT                        R6 ; [+44]
      106 GETUPVAL                         R6 0
      107 GETTABLEKS                       R6 R6 K15 ["applyReplaceTransform"]
      109 MOVE                             R7 R2
      110 DUPTABLE                         R8 K17 [{"sourcePivotCFrame", "sourceMeshCFrame"}]
      111 GETUPVAL                         R9 9
      112 SETTABLEKS                       R9 R8 K10 ["sourcePivotCFrame"]
      114 GETUPVAL                         R9 1
      115 GETTABLEKS                       R9 R9 K16 ["sourceMeshCFrame"]
      117 SETTABLEKS                       R9 R8 K16 ["sourceMeshCFrame"]
      119 CALL                             R6 2 0
      120 GETUPVAL                         R6 7
      121 GETTABLEKS                       R6 R6 K18 ["Name"]
      123 SETTABLEKS                       R6 R2 K18 ["Name"]
      125 GETUPVAL                         R6 7
      126 LOADNIL                          R7
      127 SETTABLEKS                       R7 R6 K19 ["Parent"]
      129 GETUPVAL                         R6 1
      130 GETUPVAL                         R7 7
      131 SETTABLEKS                       R7 R6 K20 ["replacedInstance"]
      133 GETUPVAL                         R6 1
      134 GETUPVAL                         R7 8
      135 SETTABLEKS                       R7 R6 K21 ["replacedInstanceParent"]
      137 GETUPVAL                         R6 8
      138 JUMPIF                           R6 ; [+2]
      139 GETIMPORT                        R6 K23 [workspace]
      141 SETTABLEKS                       R6 R2 K19 ["Parent"]
      143 JUMPIFNOT                        R4 ; [+39]
      144 GETUPVAL                         R6 11
      145 GETTABLEKS                       R6 R6 K24 ["compensateImportRotation"]
      147 MOVE                             R7 R2
      148 CALL                             R6 1 0
      149 JUMP                             ; [+33]
      150 GETUPVAL                         R6 0
      151 GETTABLEKS                       R6 R6 K25 ["placeBesideSource"]
      153 JUMPIF                           R6 ; [+3]
      154 GETUPVAL                         R6 11
      155 GETTABLEKS                       R6 R6 K26 ["placeAssetNextToSource"]
      157 MOVE                             R7 R6
      158 MOVE                             R8 R2
      159 GETUPVAL                         R9 9
      160 GETUPVAL                         R10 10
      161 CALL                             R7 3 0
      162 GETUPVAL                         R8 7
      163 GETTABLEKS                       R8 R8 K18 ["Name"]
      165 GETUPVAL                         R9 0
      166 GETTABLEKS                       R9 R9 K27 ["suffix"]
      168 CONCAT                           R7 R8 R9
      169 SETTABLEKS                       R7 R2 K18 ["Name"]
      171 GETUPVAL                         R7 8
      172 JUMPIF                           R7 ; [+2]
      173 GETIMPORT                        R7 K23 [workspace]
      175 SETTABLEKS                       R7 R2 K19 ["Parent"]
      177 JUMPIFNOT                        R4 ; [+5]
      178 GETUPVAL                         R7 11
      179 GETTABLEKS                       R7 R7 K24 ["compensateImportRotation"]
      181 MOVE                             R8 R2
      182 CALL                             R7 1 0
      183 GETUPVAL                         R6 1
      184 GETUPVAL                         R7 12
      185 GETTABLEKS                       R7 R7 K28 ["captureAIGeneratedMarks"]
      187 MOVE                             R8 R2
      188 CALL                             R7 1 1
      189 SETTABLEKS                       R7 R6 K29 ["priorAIMarks"]
      191 GETUPVAL                         R8 13
      192 GETTABLEKS                       R8 R8 K30 ["getUniqueTag"]
      194 GETUPVAL                         R9 0
      195 GETTABLEKS                       R9 R9 K31 ["tagKind"]
      197 GETUPVAL                         R10 14
      198 CALL                             R8 2 -1
      199 NAMECALL                         R6 R2 K32 ["AddTag"]
      201 CALL                             R6 -1 0
      202 GETUPVAL                         R6 12
      203 GETTABLEKS                       R6 R6 K33 ["markAsAIGeneratedAsset"]
      205 MOVE                             R7 R2
      206 GETTABLEKS                       R8 R0 K34 ["generationId"]
      208 GETUPVAL                         R9 0
      209 GETTABLEKS                       R9 R9 K35 ["generationType"]
      211 GETUPVAL                         R10 1
      212 GETTABLEKS                       R10 R10 K36 ["textureGenModel"]
      214 CALL                             R6 4 0
      215 GETUPVAL                         R6 1
      216 SETTABLEKS                       R2 R6 K37 ["loadedModel"]
      218 GETUPVAL                         R6 4
      219 GETTABLEKS                       R6 R6 K38 ["selectInserted"]
      221 JUMPIFNOTEQKB                    R6 FALSE ; [+8]
      223 GETUPVAL                         R6 4
      224 GETTABLEKS                       R6 R6 K12 ["replaceInPlace"]
      226 JUMPIFNOTEQKB                    R6 TRUE ; [+14]
      228 GETUPVAL                         R6 15
      229 JUMPIFNOT                        R6 ; [+11]
      230 GETUPVAL                         R6 16
      231 GETTABLEKS                       R6 R6 K39 ["selection"]
      233 GETTABLEKS                       R6 R6 K40 ["set"]
      235 NEWTABLE                         R7 0 1
      237 MOVE                             R8 R2
      238 SETLIST                          R7 R8 1 [1]
      240 CALL                             R6 1 0
      241 GETUPVAL                         R6 1
      242 GETTABLEKS                       R6 R6 K41 ["previewAssets"]
      244 JUMPIFNOT                        R6 ; [+7]
      245 NAMECALL                         R7 R6 K42 ["Destroy"]
      247 CALL                             R7 1 0
      248 GETUPVAL                         R7 1
      249 LOADNIL                          R8
      250 SETTABLEKS                       R8 R7 K41 ["previewAssets"]
      252 RETURN                           R0 0

PROTO_49:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["%* failed (requestId=%*, generationId=%*): %*\n%*"]
        3 GETUPVAL                         R4 0
        4 GETTABLEKS                       R4 R4 K3 ["opName"]
        6 GETUPVAL                         R5 1
        7 GETUPVAL                         R6 2
        8 MOVE                             R7 R0
        9 GETIMPORT                        R8 K6 [debug.traceback]
       11 CALL                             R8 0 1
       12 NAMECALL                         R2 R2 K7 ["format"]
       14 CALL                             R2 6 1
       15 CALL                             R1 1 0
       16 FASTCALL1                        TOSTRING R0 ; [+3]
       17 MOVE                             R2 R0
       18 GETIMPORT                        R1 K9 [tostring]
       20 CALL                             R1 1 1
       21 SETUPVAL                         R1 3
       22 RETURN                           R0 0

PROTO_50:
        0 GETTABLEKS                       R5 R0 K0 ["requestId"]
        2 GETTABLEKS                       R6 R2 K1 ["getGenerationSession"]
        4 MOVE                             R7 R5
        5 CALL                             R6 1 1
        6 GETTABLEKS                       R7 R6 K2 ["generationId"]
        8 FASTCALL1                        TYPEOF R7 ; [+3]
        9 MOVE                             R11 R7
       10 GETIMPORT                        R10 K4 [typeof]
       12 CALL                             R10 1 1
       13 JUMPIFEQKS                       R10 K5 ["string"] ; [+2]
       15 LOADB                            R9 0 +1
       16 LOADB                            R9 1
       17 FASTCALL2K                       ASSERT R9 K6 ; [+4]
       19 LOADK                            R10 K6 ["generationId not found in session"]
       20 GETIMPORT                        R8 K8 [assert]
       22 CALL                             R8 2 0
       23 GETTABLEKS                       R8 R6 K9 ["sourceInstance"]
       25 FASTCALL2K                       ASSERT R8 K10 ; [+5]
       27 MOVE                             R10 R8
       28 LOADK                            R11 K10 ["Source instance not found in session"]
       29 GETIMPORT                        R9 K8 [assert]
       31 CALL                             R9 2 0
       32 GETTABLEKS                       R9 R3 K11 ["requireService"]
       34 MOVE                             R10 R1
       35 CALL                             R9 1 1
       36 GETTABLEKS                       R10 R8 K12 ["Parent"]
       38 GETTABLEKS                       R11 R3 K13 ["computeSourcePivot"]
       40 MOVE                             R12 R0
       41 MOVE                             R13 R8
       42 MOVE                             R14 R6
       43 CALL                             R11 3 1
       44 GETUPVAL                         R12 0
       45 GETTABLEKS                       R12 R12 K14 ["getLocalBoundingBoxSize"]
       47 MOVE                             R13 R8
       48 CALL                             R12 1 1
       49 LOADB                            R13 0
       50 GETTABLEKS                       R14 R1 K15 ["selection"]
       52 GETTABLEKS                       R14 R14 K16 ["get"]
       54 CALL                             R14 0 3
       55 FORGPREP                         R14
       56 JUMPIFNOTEQ                      R18 R8 ; [+3]
       58 LOADB                            R13 1
       59 JUMP                             ; [+2]
       60 FORGLOOP                         R14 2 ; [-5]
       62 GETTABLEKS                       R14 R1 K17 ["recording"]
       64 LOADB                            R15 0
       65 JUMPIFNOT                        R14 ; [+12]
       66 GETTABLEKS                       R16 R14 K18 ["startRecording"]
       68 MOVE                             R17 R5
       69 LOADK                            R18 K19 ["%* %*"]
       70 GETTABLEKS                       R20 R3 K20 ["recordingLabel"]
       72 MOVE                             R21 R5
       73 NAMECALL                         R18 R18 K21 ["format"]
       75 CALL                             R18 3 1
       76 CALL                             R16 2 1
       77 MOVE                             R15 R16
       78 LOADNIL                          R16
       79 NEWCLOSURE                       R18 P0
       80 CAPTURE                          VAL R3
       81 CAPTURE                          VAL R6
       82 CAPTURE                          VAL R9
       83 CAPTURE                          VAL R7
       84 CAPTURE                          VAL R0
       85 CAPTURE                          VAL R4
       86 CAPTURE                          UPVAL U1
       87 CAPTURE                          VAL R8
       88 CAPTURE                          VAL R10
       89 CAPTURE                          VAL R11
       90 CAPTURE                          VAL R12
       91 CAPTURE                          UPVAL U0
       92 CAPTURE                          VAL R2
       93 CAPTURE                          UPVAL U2
       94 CAPTURE                          VAL R5
       95 CAPTURE                          REF R13
       96 CAPTURE                          VAL R1
       97 NEWCLOSURE                       R19 P1
       98 CAPTURE                          VAL R3
       99 CAPTURE                          VAL R5
      100 CAPTURE                          VAL R7
      101 CAPTURE                          REF R16
      102 FASTPCALL                        xpcall 2 ; [+2]
      103 GETIMPORT                        R17 K23 [xpcall]
      105 CALL                             R17 2 0
      106 JUMPIFNOT                        R14 ; [+5]
      107 JUMPIFNOT                        R15 ; [+4]
      108 GETTABLEKS                       R17 R14 K24 ["endRecording"]
      110 MOVE                             R18 R5
      111 CALL                             R17 1 0
      112 JUMPIFEQKNIL                     R16 ; [+6]
      114 GETIMPORT                        R17 K26 [error]
      116 MOVE                             R18 R16
      117 LOADN                            R19 0
      118 CALL                             R17 2 0
      119 CLOSEUPVALS                      R13
      120 RETURN                           R0 0

PROTO_51:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+31]
        2 GETUPVAL                         R0 0
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 JUMPIF                           R0 ; [+3]
        6 LOADB                            R1 1
        7 SETUPVAL                         R1 2
        8 RETURN                           R0 0
        9 GETUPVAL                         R1 3
       10 GETTABLEKS                       R1 R1 K0 ["selection"]
       12 GETTABLEKS                       R1 R1 K1 ["set"]
       14 NEWTABLE                         R2 0 1
       16 MOVE                             R3 R0
       17 SETLIST                          R2 R3 1 [1]
       19 CALL                             R1 1 0
       20 GETUPVAL                         R1 1
       21 LOADNIL                          R2
       22 SETTABLEKS                       R2 R1 K2 ["loadedModel"]
       24 GETUPVAL                         R1 1
       25 LOADNIL                          R2
       26 SETTABLEKS                       R2 R1 K3 ["reappliedTarget"]
       28 GETUPVAL                         R1 1
       29 LOADNIL                          R2
       30 SETTABLEKS                       R2 R1 K4 ["reappliedClone"]
       32 RETURN                           R0 0
       33 GETUPVAL                         R0 4
       34 GETUPVAL                         R1 5
       35 LOADNIL                          R2
       36 SETTABLEKS                       R2 R0 K5 ["Parent"]
       38 GETUPVAL                         R2 1
       39 GETTABLEKS                       R2 R2 K6 ["replacedInstanceParent"]
       41 SETTABLEKS                       R2 R1 K5 ["Parent"]
       43 GETUPVAL                         R2 3
       44 GETTABLEKS                       R2 R2 K0 ["selection"]
       46 GETTABLEKS                       R2 R2 K1 ["set"]
       48 NEWTABLE                         R3 0 1
       50 MOVE                             R4 R1
       51 SETLIST                          R3 R4 1 [1]
       53 CALL                             R2 1 0
       54 GETUPVAL                         R2 1
       55 LOADNIL                          R3
       56 SETTABLEKS                       R3 R2 K2 ["loadedModel"]
       58 GETUPVAL                         R2 1
       59 LOADNIL                          R3
       60 SETTABLEKS                       R3 R2 K7 ["replacedInstance"]
       62 GETUPVAL                         R2 1
       63 LOADNIL                          R3
       64 SETTABLEKS                       R3 R2 K6 ["replacedInstanceParent"]
       66 RETURN                           R0 0

PROTO_52:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["%* failed (requestId=%*): %*\n%*"]
        3 GETUPVAL                         R4 0
        4 GETTABLEKS                       R4 R4 K3 ["opName"]
        6 GETUPVAL                         R5 1
        7 MOVE                             R6 R0
        8 GETIMPORT                        R7 K6 [debug.traceback]
       10 CALL                             R7 0 1
       11 NAMECALL                         R2 R2 K7 ["format"]
       13 CALL                             R2 5 1
       14 CALL                             R1 1 0
       15 FASTCALL1                        TOSTRING R0 ; [+3]
       16 MOVE                             R2 R0
       17 GETIMPORT                        R1 K9 [tostring]
       19 CALL                             R1 1 1
       20 SETUPVAL                         R1 2
       21 RETURN                           R0 0

PROTO_53:
        0 GETTABLEKS                       R4 R0 K0 ["requestId"]
        2 GETTABLEKS                       R5 R2 K1 ["getGenerationSession"]
        4 MOVE                             R6 R4
        5 CALL                             R5 1 1
        6 GETTABLEKS                       R6 R5 K2 ["replacedInstance"]
        8 GETTABLEKS                       R7 R5 K3 ["loadedModel"]
       10 GETTABLEKS                       R9 R5 K4 ["reappliedTarget"]
       12 JUMPIFEQKNIL                     R9 ; [+4]
       14 GETTABLEKS                       R8 R3 K5 ["revertInPlace"]
       16 JUMP                             ; [+1]
       17 LOADNIL                          R8
       18 JUMPIFNOTEQKNIL                  R8 ; [+7]
       20 JUMPIFEQKNIL                     R6 ; [+3]
       22 JUMPIFNOTEQKNIL                  R7 ; [+3]
       24 LOADB                            R9 0
       25 RETURN                           R9 1
       26 GETTABLEKS                       R9 R1 K6 ["recording"]
       28 LOADB                            R10 0
       29 JUMPIFNOT                        R9 ; [+12]
       30 GETTABLEKS                       R11 R9 K7 ["startRecording"]
       32 MOVE                             R12 R4
       33 LOADK                            R13 K8 ["%* %*"]
       34 GETTABLEKS                       R15 R3 K9 ["recordingLabel"]
       36 MOVE                             R16 R4
       37 NAMECALL                         R13 R13 K10 ["format"]
       39 CALL                             R13 3 1
       40 CALL                             R11 2 1
       41 MOVE                             R10 R11
       42 LOADNIL                          R11
       43 LOADB                            R12 0
       44 NEWCLOSURE                       R14 P0
       45 CAPTURE                          VAL R8
       46 CAPTURE                          VAL R5
       47 CAPTURE                          REF R12
       48 CAPTURE                          VAL R1
       49 CAPTURE                          VAL R7
       50 CAPTURE                          VAL R6
       51 NEWCLOSURE                       R15 P1
       52 CAPTURE                          VAL R3
       53 CAPTURE                          VAL R4
       54 CAPTURE                          REF R11
       55 FASTPCALL                        xpcall 2 ; [+2]
       56 GETIMPORT                        R13 K12 [xpcall]
       58 CALL                             R13 2 0
       59 JUMPIFNOT                        R9 ; [+5]
       60 JUMPIFNOT                        R10 ; [+4]
       61 GETTABLEKS                       R13 R9 K13 ["endRecording"]
       63 MOVE                             R14 R4
       64 CALL                             R13 1 0
       65 JUMPIFEQKNIL                     R11 ; [+6]
       67 GETIMPORT                        R13 K15 [error]
       69 MOVE                             R14 R11
       70 LOADN                            R15 0
       71 CALL                             R13 2 0
       72 NOT                              R13 R12
       73 CLOSEUPVALS                      R11
       74 RETURN                           R13 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["Constants"]
        9 CALL                             R0 1 1
       10 GETIMPORT                        R1 K1 [require]
       12 GETIMPORT                        R2 K3 [script]
       14 GETTABLEKS                       R2 R2 K4 ["Parent"]
       16 GETTABLEKS                       R2 R2 K6 ["Gen3dTypes"]
       18 CALL                             R1 1 1
       19 GETIMPORT                        R2 K1 [require]
       21 GETIMPORT                        R3 K3 [script]
       23 GETTABLEKS                       R3 R3 K4 ["Parent"]
       25 GETTABLEKS                       R3 R3 K7 ["GenerationSessions"]
       27 CALL                             R2 1 1
       28 GETIMPORT                        R3 K1 [require]
       30 GETIMPORT                        R4 K3 [script]
       32 GETTABLEKS                       R4 R4 K4 ["Parent"]
       34 GETTABLEKS                       R4 R4 K8 ["HostSurface"]
       36 CALL                             R3 1 1
       37 GETIMPORT                        R4 K1 [require]
       39 GETIMPORT                        R5 K3 [script]
       41 GETTABLEKS                       R5 R5 K4 ["Parent"]
       43 GETTABLEKS                       R5 R5 K9 ["Flags"]
       45 GETTABLEKS                       R5 R5 K10 ["getFFlagGen3dCompensateImportRotation"]
       47 CALL                             R4 1 1
       48 GETIMPORT                        R5 K1 [require]
       50 GETIMPORT                        R6 K3 [script]
       52 GETTABLEKS                       R6 R6 K4 ["Parent"]
       54 GETTABLEKS                       R6 R6 K9 ["Flags"]
       56 GETTABLEKS                       R6 R6 K11 ["getFFlagGen3dExportMeshAtOrigin"]
       58 CALL                             R5 1 1
       59 GETIMPORT                        R6 K1 [require]
       61 GETIMPORT                        R7 K3 [script]
       63 GETTABLEKS                       R7 R7 K4 ["Parent"]
       65 GETTABLEKS                       R7 R7 K9 ["Flags"]
       67 GETTABLEKS                       R7 R7 K12 ["getFFlagGen3dExportOriginBasePartCFrameFix"]
       69 CALL                             R6 1 1
       70 GETIMPORT                        R7 K1 [require]
       72 GETIMPORT                        R8 K3 [script]
       74 GETTABLEKS                       R8 R8 K4 ["Parent"]
       76 GETTABLEKS                       R8 R8 K9 ["Flags"]
       78 GETTABLEKS                       R8 R8 K13 ["getFFlagGen3dStripFaceInstancesFromExport"]
       80 CALL                             R7 1 1
       81 GETIMPORT                        R8 K1 [require]
       83 GETIMPORT                        R9 K3 [script]
       85 GETTABLEKS                       R9 R9 K4 ["Parent"]
       87 GETTABLEKS                       R9 R9 K9 ["Flags"]
       89 GETTABLEKS                       R9 R9 K14 ["getFFlagGen3dTextureGenMultiMeshExport"]
       91 CALL                             R8 1 1
       92 GETIMPORT                        R9 K1 [require]
       94 GETIMPORT                        R10 K3 [script]
       96 GETTABLEKS                       R10 R10 K4 ["Parent"]
       98 GETTABLEKS                       R10 R10 K9 ["Flags"]
      100 GETTABLEKS                       R10 R10 K15 ["isTextureGenPartReplacementEnabled"]
      102 CALL                             R9 1 1
      103 NEWTABLE                         R10 32 0
      105 DUPCLOSURE                       R11 K16 [PROTO_0]
      106 CAPTURE                          VAL R7
      107 DUPCLOSURE                       R12 K17 [PROTO_1]
      108 CAPTURE                          VAL R7
      109 DUPCLOSURE                       R13 K18 [PROTO_2]
      110 SETTABLEKS                       R13 R10 K19 ["getLocalBoundingBoxSize"]
      112 DUPCLOSURE                       R13 K20 [PROTO_3]
      113 NEWTABLE                         R14 0 8
      115 LOADK                            R15 K21 [{-1, -1, -1}]
      116 LOADK                            R16 K22 [{-1, -1, 1}]
      117 LOADK                            R17 K23 [{-1, 1, -1}]
      118 LOADK                            R18 K24 [{-1, 1, 1}]
      119 LOADK                            R19 K25 [{1, -1, -1}]
      120 LOADK                            R20 K26 [{1, -1, 1}]
      121 LOADK                            R21 K27 [{1, 1, -1}]
      122 LOADK                            R22 K28 [{1, 1, 1}]
      123 SETLIST                          R14 R15 8 [1]
      125 DUPCLOSURE                       R15 K29 [PROTO_5]
      126 CAPTURE                          VAL R14
      127 DUPCLOSURE                       R16 K30 [PROTO_6]
      128 CAPTURE                          VAL R15
      129 DUPCLOSURE                       R17 K31 [PROTO_7]
      130 CAPTURE                          VAL R6
      131 DUPCLOSURE                       R18 K32 [PROTO_8]
      132 CAPTURE                          VAL R15
      133 CAPTURE                          VAL R14
      134 SETTABLEKS                       R18 R10 K33 ["getWorldAxisAlignedBoundsCorners"]
      136 DUPCLOSURE                       R18 K34 [PROTO_9]
      137 CAPTURE                          VAL R14
      138 DUPCLOSURE                       R19 K35 [PROTO_10]
      139 DUPCLOSURE                       R20 K36 [PROTO_11]
      140 CAPTURE                          VAL R19
      141 CAPTURE                          VAL R14
      142 SETTABLEKS                       R20 R10 K37 ["getPartBoundsCorners"]
      144 DUPCLOSURE                       R20 K38 [PROTO_12]
      145 DUPCLOSURE                       R21 K39 [PROTO_13]
      146 DUPCLOSURE                       R22 K40 [PROTO_14]
      147 CAPTURE                          VAL R19
      148 CAPTURE                          VAL R21
      149 CAPTURE                          VAL R14
      150 SETTABLEKS                       R22 R10 K41 ["getFramingPointsAsync"]
      152 DUPCLOSURE                       R22 K42 [PROTO_15]
      153 CAPTURE                          VAL R5
      154 CAPTURE                          VAL R7
      155 CAPTURE                          VAL R12
      156 SETTABLEKS                       R22 R10 K43 ["exportMeshToGlbAsync"]
      158 DUPCLOSURE                       R22 K44 [PROTO_16]
      159 SETTABLEKS                       R22 R10 K45 ["cloneAsArchivable"]
      161 DUPCLOSURE                       R22 K46 [PROTO_17]
      162 CAPTURE                          VAL R10
      163 SETTABLEKS                       R22 R10 K47 ["snapshotExportFingerprint"]
      165 DUPCLOSURE                       R22 K48 [PROTO_18]
      166 CAPTURE                          VAL R10
      167 DUPCLOSURE                       R23 K49 [PROTO_19]
      168 CAPTURE                          VAL R10
      169 CAPTURE                          VAL R12
      170 CAPTURE                          VAL R6
      171 SETTABLEKS                       R23 R10 K50 ["createNormalizedExportClone"]
      173 DUPCLOSURE                       R23 K51 [PROTO_20]
      174 CAPTURE                          VAL R7
      175 CAPTURE                          VAL R10
      176 CAPTURE                          VAL R12
      177 CAPTURE                          VAL R6
      178 SETTABLEKS                       R23 R10 K52 ["exportInstanceToGlbAsync"]
      180 DUPCLOSURE                       R23 K53 [PROTO_21]
      181 SETTABLEKS                       R23 R10 K54 ["resolveSingleMeshPart"]
      183 DUPCLOSURE                       R23 K55 [PROTO_22]
      184 DUPCLOSURE                       R24 K56 [PROTO_23]
      185 CAPTURE                          VAL R9
      186 CAPTURE                          VAL R23
      187 CAPTURE                          VAL R10
      188 SETTABLEKS                       R24 R10 K57 ["resolveTextureGenMeshPart"]
      190 DUPCLOSURE                       R24 K58 [PROTO_24]
      191 CAPTURE                          VAL R8
      192 CAPTURE                          VAL R10
      193 CAPTURE                          VAL R9
      194 CAPTURE                          VAL R23
      195 SETTABLEKS                       R24 R10 K59 ["isTextureGenModelSource"]
      197 DUPCLOSURE                       R24 K60 [PROTO_25]
      198 CAPTURE                          VAL R10
      199 CAPTURE                          VAL R5
      200 SETTABLEKS                       R24 R10 K61 ["resolveTextureGenExportTarget"]
      202 DUPCLOSURE                       R24 K62 [PROTO_26]
      203 CAPTURE                          VAL R6
      204 DUPCLOSURE                       R25 K63 [PROTO_28]
      205 CAPTURE                          VAL R10
      206 CAPTURE                          VAL R15
      207 CAPTURE                          VAL R6
      208 SETTABLEKS                       R25 R10 K64 ["resolveTextureGenExportTransform"]
      210 DUPCLOSURE                       R25 K65 [PROTO_29]
      211 SETTABLEKS                       R25 R10 K66 ["isMultiMeshModel"]
      213 LOADK                            R25 K67 ["world"]
      214 SETTABLEKS                       R25 R10 K68 ["WORLD_WRAPPER_NAME"]
      216 LOADK                            R25 K69 ["Workspace"]
      217 SETTABLEKS                       R25 R10 K70 ["WORKSPACE_WRAPPER_NAME"]
      219 NEWTABLE                         R25 2 0
      221 LOADB                            R26 1
      222 SETTABLEKS                       R26 R25 K71 ["Roblox Generated Object"]
      224 GETTABLEKS                       R26 R10 K68 ["WORLD_WRAPPER_NAME"]
      226 LOADB                            R27 1
      227 SETTABLE                         R27 R25 R26
      228 DUPCLOSURE                       R26 K72 [PROTO_30]
      229 DUPCLOSURE                       R27 K73 [PROTO_31]
      230 DUPCLOSURE                       R28 K74 [PROTO_32]
      231 CAPTURE                          VAL R10
      232 DUPCLOSURE                       R29 K75 [PROTO_34]
      233 CAPTURE                          VAL R25
      234 CAPTURE                          VAL R28
      235 CAPTURE                          VAL R27
      236 SETTABLEKS                       R29 R10 K76 ["collectFlattenedParts"]
      238 DUPCLOSURE                       R29 K77 [PROTO_35]
      239 CAPTURE                          VAL R10
      240 SETTABLEKS                       R29 R10 K78 ["computeBesideSourceOffsetX"]
      242 DUPCLOSURE                       R29 K79 [PROTO_36]
      243 SETTABLEKS                       R29 R10 K80 ["applyWorldTransform"]
      245 DUPCLOSURE                       R29 K81 [PROTO_37]
      246 CAPTURE                          VAL R10
      247 SETTABLEKS                       R29 R10 K82 ["translateAssetBy"]
      249 DUPCLOSURE                       R29 K83 [PROTO_38]
      250 SETTABLEKS                       R29 R10 K84 ["compensateImportRotation"]
      252 DUPCLOSURE                       R29 K85 [PROTO_39]
      253 CAPTURE                          VAL R6
      254 SETTABLEKS                       R29 R10 K86 ["getImportFlipTransform"]
      256 DUPCLOSURE                       R29 K87 [PROTO_40]
      257 CAPTURE                          VAL R10
      258 SETTABLEKS                       R29 R10 K88 ["placeAssetNextToSource"]
      260 DUPCLOSURE                       R29 K89 [PROTO_42]
      261 CAPTURE                          VAL R3
      262 SETTABLEKS                       R29 R10 K90 ["makeTranslator"]
      264 DUPCLOSURE                       R29 K91 [PROTO_43]
      265 CAPTURE                          VAL R1
      266 SETTABLEKS                       R29 R10 K92 ["classifyFailureReason"]
      268 DUPCLOSURE                       R29 K93 [PROTO_44]
      269 CAPTURE                          VAL R0
      270 SETTABLEKS                       R29 R10 K94 ["pollForCompletedStatus"]
      272 DUPCLOSURE                       R29 K95 [PROTO_47]
      273 SETTABLEKS                       R29 R10 K96 ["runWithConcurrencyAsync"]
      275 DUPCLOSURE                       R29 K97 [PROTO_50]
      276 CAPTURE                          VAL R10
      277 CAPTURE                          VAL R4
      278 CAPTURE                          VAL R1
      279 SETTABLEKS                       R29 R10 K98 ["insertGeneratedModelAsync"]
      281 DUPCLOSURE                       R29 K99 [PROTO_53]
      282 SETTABLEKS                       R29 R10 K100 ["revertInsertedModelAsync"]
      284 RETURN                           R10 1
