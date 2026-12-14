PROTO_0:
        0 GETTABLEKS                       R4 R1 K0 ["Y"]
        2 FASTCALL1                        MATH_ABS R4 ; [+2]
        3 GETIMPORT                        R3 K3 [math.abs]
        5 CALL                             R3 1 1
        6 LOADK                            R4 K4 [1E-05]
        7 JUMPIFNOTLT                      R3 R4 ; [+3]
        9 LOADNIL                          R3
       10 RETURN                           R3 1
       11 GETTABLEKS                       R5 R0 K0 ["Y"]
       13 SUB                              R4 R2 R5
       14 GETTABLEKS                       R5 R1 K0 ["Y"]
       16 DIV                              R3 R4 R5
       17 LOADN                            R4 0
       18 JUMPIFNOTLT                      R3 R4 ; [+3]
       20 LOADNIL                          R4
       21 RETURN                           R4 1
       22 MUL                              R5 R1 R3
       23 ADD                              R4 R0 R5
       24 RETURN                           R4 1

PROTO_1:
        0 GETIMPORT                        R2 K2 [RaycastParams.new]
        2 CALL                             R2 0 1
        3 NEWTABLE                         R3 0 1
        5 GETIMPORT                        R4 K4 [workspace]
        7 GETTABLEKS                       R4 R4 K5 ["Terrain"]
        9 SETLIST                          R3 R4 1 [1]
       11 SETTABLEKS                       R3 R2 K6 ["FilterDescendantsInstances"]
       13 GETIMPORT                        R3 K10 [Enum.RaycastFilterType.Include]
       15 SETTABLEKS                       R3 R2 K11 ["FilterType"]
       17 LOADB                            R3 1
       18 SETTABLEKS                       R3 R2 K12 ["IgnoreWater"]
       20 GETUPVAL                         R3 0
       21 CALL                             R3 0 1
       22 JUMPIFNOT                        R3 ; [+2]
       23 LOADN                            R4 2048
       24 JUMP                             ; [+1]
       25 LOADN                            R4 15000
       26 JUMPIFNOT                        R3 ; [+2]
       27 LOADN                            R5 2048
       28 JUMP                             ; [+1]
       29 LOADN                            R5 512
       30 GETIMPORT                        R6 K4 [workspace]
       32 MOVE                             R8 R0
       33 MUL                              R9 R1 R4
       34 MOVE                             R10 R2
       35 NAMECALL                         R6 R6 K13 ["Raycast"]
       37 CALL                             R6 4 1
       38 JUMPIFNOT                        R6 ; [+3]
       39 GETTABLEKS                       R7 R6 K14 ["Position"]
       41 RETURN                           R7 1
       42 GETTABLEKS                       R9 R1 K15 ["Y"]
       44 FASTCALL1                        MATH_ABS R9 ; [+2]
       45 GETIMPORT                        R8 K18 [math.abs]
       47 CALL                             R8 1 1
       48 LOADK                            R9 K19 [1E-05]
       49 JUMPIFNOTLT                      R8 R9 ; [+3]
       51 LOADNIL                          R7
       52 JUMP                             ; [+13]
       53 GETTABLEKS                       R10 R0 K15 ["Y"]
       55 SUBRK                            R9 K20 [0] R10
       56 GETTABLEKS                       R10 R1 K15 ["Y"]
       58 DIV                              R8 R9 R10
       59 LOADN                            R9 0
       60 JUMPIFNOTLT                      R8 R9 ; [+3]
       62 LOADNIL                          R7
       63 JUMP                             ; [+2]
       64 MUL                              R9 R1 R8
       65 ADD                              R7 R0 R9
       66 JUMPIFNOT                        R7 ; [+6]
       67 SUB                              R8 R7 R0
       68 GETTABLEKS                       R8 R8 K21 ["Magnitude"]
       70 JUMPIFNOTLE                      R8 R4 ; [+2]
       72 RETURN                           R7 1
       73 MUL                              R9 R1 R5
       74 ADD                              R8 R0 R9
       75 GETTABLEKS                       R10 R8 K22 ["X"]
       77 GETTABLEKS                       R12 R8 K15 ["Y"]
       79 FASTCALL2K                       MATH_MAX R12 K20 ; [+4]
       81 LOADK                            R13 K20 [0]
       82 GETIMPORT                        R11 K24 [math.max]
       84 CALL                             R11 2 1
       85 GETTABLEKS                       R12 R8 K25 ["Z"]
       87 FASTCALL                         VECTOR ; [+2]
       88 GETIMPORT                        R9 K27 [Vector3.new]
       90 CALL                             R9 3 1
       91 GETIMPORT                        R10 K4 [workspace]
       93 MOVE                             R12 R9
       94 LOADK                            R13 K28 [{0, -15000, 0}]
       95 MOVE                             R14 R2
       96 NAMECALL                         R10 R10 K13 ["Raycast"]
       98 CALL                             R10 4 1
       99 JUMPIFNOT                        R10 ; [+3]
      100 GETTABLEKS                       R11 R10 K14 ["Position"]
      102 RETURN                           R11 1
      103 GETTABLEKS                       R12 R8 K22 ["X"]
      105 LOADN                            R13 0
      106 GETTABLEKS                       R14 R8 K25 ["Z"]
      108 FASTCALL                         VECTOR ; [+2]
      109 GETIMPORT                        R11 K27 [Vector3.new]
      111 CALL                             R11 3 1
      112 RETURN                           R11 1

PROTO_2:
        0 GETTABLEKS                       R3 R0 K0 ["CFrame"]
        2 GETTABLEKS                       R4 R3 K1 ["Position"]
        4 GETTABLEKS                       R5 R3 K2 ["LookVector"]
        6 JUMPIFNOTEQKS                    R1 K3 ["TerrainOnly"] ; [+6]
        8 GETUPVAL                         R6 0
        9 MOVE                             R7 R4
       10 MOVE                             R8 R5
       11 CALL                             R6 2 1
       12 RETURN                           R6 1
       13 GETIMPORT                        R6 K6 [RaycastParams.new]
       15 CALL                             R6 0 1
       16 LOADB                            R7 1
       17 SETTABLEKS                       R7 R6 K7 ["IgnoreWater"]
       19 JUMPIFNOT                        R2 ; [+2]
       20 SETTABLEKS                       R2 R6 K8 ["FilterDescendantsInstances"]
       22 GETIMPORT                        R7 K10 [workspace]
       24 MOVE                             R9 R4
       25 MULK                             R10 R5 K11 [2048]
       26 MOVE                             R11 R6
       27 NAMECALL                         R7 R7 K12 ["Raycast"]
       29 CALL                             R7 4 1
       30 JUMPIFNOT                        R7 ; [+3]
       31 GETTABLEKS                       R8 R7 K1 ["Position"]
       33 RETURN                           R8 1
       34 GETTABLEKS                       R10 R5 K13 ["Y"]
       36 FASTCALL1                        MATH_ABS R10 ; [+2]
       37 GETIMPORT                        R9 K16 [math.abs]
       39 CALL                             R9 1 1
       40 LOADK                            R10 K17 [1E-05]
       41 JUMPIFNOTLT                      R9 R10 ; [+3]
       43 LOADNIL                          R8
       44 JUMP                             ; [+13]
       45 GETTABLEKS                       R11 R4 K13 ["Y"]
       47 SUBRK                            R10 K18 [0] R11
       48 GETTABLEKS                       R11 R5 K13 ["Y"]
       50 DIV                              R9 R10 R11
       51 LOADN                            R10 0
       52 JUMPIFNOTLT                      R9 R10 ; [+3]
       54 LOADNIL                          R8
       55 JUMP                             ; [+2]
       56 MUL                              R10 R5 R9
       57 ADD                              R8 R4 R10
       58 JUMPIFNOT                        R8 ; [+7]
       59 SUB                              R9 R8 R4
       60 GETTABLEKS                       R9 R9 K19 ["Magnitude"]
       62 LOADN                            R10 512
       63 JUMPIFNOTLT                      R9 R10 ; [+2]
       65 RETURN                           R8 1
       66 MULK                             R10 R5 K20 [512]
       67 ADD                              R9 R4 R10
       68 RETURN                           R9 1

PROTO_3:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["computeInsertLocation"]
        3 MOVE                             R5 R0
        4 MOVE                             R6 R2
        5 MOVE                             R7 R3
        6 CALL                             R4 3 1
        7 GETIMPORT                        R5 K3 [CFrame.new]
        9 LOADN                            R8 0
       10 GETTABLEKS                       R10 R1 K5 ["Y"]
       12 DIVK                             R9 R10 K4 [2]
       13 LOADN                            R10 0
       14 FASTCALL                         VECTOR ; [+2]
       15 GETIMPORT                        R7 K7 [Vector3.new]
       17 CALL                             R7 3 1
       18 ADD                              R6 R4 R7
       19 CALL                             R5 1 -1
       20 RETURN                           R5 -1

PROTO_4:
        0 GETTABLEKS                       R5 R2 K0 ["X"]
        2 LOADN                            R6 0
        3 GETTABLEKS                       R7 R2 K1 ["Z"]
        5 FASTCALL                         VECTOR ; [+2]
        6 GETIMPORT                        R4 K4 [Vector3.new]
        8 CALL                             R4 3 1
        9 GETTABLEKS                       R6 R4 K5 ["Magnitude"]
       11 LOADK                            R7 K6 [1E-05]
       12 JUMPIFNOTLT                      R7 R6 ; [+4]
       14 GETTABLEKS                       R5 R4 K7 ["Unit"]
       16 JUMP                             ; [+1]
       17 LOADK                            R5 K8 [{1, 0, 0}]
       18 GETTABLEKS                       R10 R5 K0 ["X"]
       20 FASTCALL1                        MATH_ABS R10 ; [+2]
       21 GETIMPORT                        R9 K12 [math.abs]
       23 CALL                             R9 1 1
       24 GETTABLEKS                       R10 R1 K0 ["X"]
       26 MUL                              R8 R9 R10
       27 GETTABLEKS                       R11 R5 K1 ["Z"]
       29 FASTCALL1                        MATH_ABS R11 ; [+2]
       30 GETIMPORT                        R10 K12 [math.abs]
       32 CALL                             R10 1 1
       33 GETTABLEKS                       R11 R1 K1 ["Z"]
       35 MUL                              R9 R10 R11
       36 ADD                              R7 R8 R9
       37 ADDK                             R6 R7 K9 [2]
       38 GETIMPORT                        R7 K14 [RaycastParams.new]
       40 CALL                             R7 0 1
       41 LOADB                            R8 1
       42 SETTABLEKS                       R8 R7 K15 ["IgnoreWater"]
       44 GETIMPORT                        R8 K19 [Enum.RaycastFilterType.Exclude]
       46 SETTABLEKS                       R8 R7 K20 ["FilterType"]
       48 SETTABLEKS                       R3 R7 K21 ["FilterDescendantsInstances"]
       50 GETIMPORT                        R8 K23 [OverlapParams.new]
       52 CALL                             R8 0 1
       53 LOADB                            R9 1
       54 SETTABLEKS                       R9 R8 K24 ["RespectCanCollide"]
       56 LOADN                            R9 1
       57 SETTABLEKS                       R9 R8 K25 ["MaxParts"]
       59 GETIMPORT                        R9 K19 [Enum.RaycastFilterType.Exclude]
       61 SETTABLEKS                       R9 R8 K20 ["FilterType"]
       63 SETTABLEKS                       R3 R8 K21 ["FilterDescendantsInstances"]
       65 GETUPVAL                         R9 0
       66 GETTABLEKS                       R9 R9 K26 ["_isClear"]
       68 MOVE                             R10 R0
       69 MOVE                             R11 R1
       70 MOVE                             R12 R3
       71 MOVE                             R13 R8
       72 CALL                             R9 4 1
       73 JUMPIFNOT                        R9 ; [+1]
       74 RETURN                           R0 1
       75 LOADN                            R11 1
       76 LOADN                            R9 10
       77 LOADN                            R10 1
       78 FORNPREP                         R9
       79 GETUPVAL                         R12 1
       80 LOADNIL                          R13
       81 LOADNIL                          R14
       82 FORGPREP                         R12
       83 GETUPVAL                         R17 0
       84 GETTABLEKS                       R17 R17 K27 ["_dropOntoSurface"]
       86 GETTABLEKS                       R19 R0 K28 ["Position"]
       88 MUL                              R22 R5 R6
       89 MUL                              R21 R22 R11
       90 MUL                              R20 R21 R16
       91 ADD                              R18 R19 R20
       92 MOVE                             R19 R1
       93 MOVE                             R20 R7
       94 CALL                             R17 3 1
       95 GETUPVAL                         R18 0
       96 GETTABLEKS                       R18 R18 K26 ["_isClear"]
       98 MOVE                             R19 R17
       99 MOVE                             R20 R1
      100 MOVE                             R21 R3
      101 MOVE                             R22 R8
      102 CALL                             R18 4 1
      103 JUMPIFNOT                        R18 ; [+1]
      104 RETURN                           R17 1
      105 FORGLOOP                         R12 2 ; [-23]
      107 FORNLOOP                         R9
      108 RETURN                           R0 1

PROTO_5:
        0 LOADK                            R3 K0 ["Terrain"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIF                           R1 ; [+5]
        5 LOADK                            R3 K2 ["Workspace"]
        6 NAMECALL                         R1 R0 K1 ["IsA"]
        8 CALL                             R1 2 1
        9 JUMPIFNOT                        R1 ; [+5]
       10 GETIMPORT                        R1 K5 [CFrame.new]
       12 CALL                             R1 0 1
       13 LOADK                            R2 K6 [{0, 0, 0}]
       14 RETURN                           R1 2
       15 LOADK                            R3 K7 ["Model"]
       16 NAMECALL                         R1 R0 K1 ["IsA"]
       18 CALL                             R1 2 1
       19 JUMPIFNOT                        R1 ; [+4]
       20 NAMECALL                         R1 R0 K8 ["GetBoundingBox"]
       22 CALL                             R1 1 -1
       23 RETURN                           R1 -1
       24 LOADK                            R3 K9 ["BasePart"]
       25 NAMECALL                         R1 R0 K1 ["IsA"]
       27 CALL                             R1 2 1
       28 JUMPIFNOT                        R1 ; [+5]
       29 GETTABLEKS                       R1 R0 K3 ["CFrame"]
       31 GETTABLEKS                       R2 R0 K10 ["Size"]
       33 RETURN                           R1 2
       34 GETIMPORT                        R1 K5 [CFrame.new]
       36 CALL                             R1 0 1
       37 LOADK                            R2 K6 [{0, 0, 0}]
       38 RETURN                           R1 2

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["computeBoundsFromInstance"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 NAMECALL                         R6 R0 K1 ["GetPivot"]
        7 CALL                             R6 1 -1
        8 NAMECALL                         R4 R2 K2 ["ToObjectSpace"]
       10 CALL                             R4 -1 1
       11 MUL                              R3 R1 R4
       12 RETURN                           R3 1

PROTO_7:
        0 DIVK                             R2 R1 K0 [2]
        1 GETTABLEKS                       R3 R0 K1 ["RightVector"]
        3 GETTABLEKS                       R4 R0 K2 ["UpVector"]
        5 GETTABLEKS                       R6 R0 K3 ["LookVector"]
        7 MINUS                            R5 R6
        8 GETTABLEKS                       R11 R3 K4 ["X"]
       10 FASTCALL1                        MATH_ABS R11 ; [+2]
       11 GETIMPORT                        R10 K7 [math.abs]
       13 CALL                             R10 1 1
       14 GETTABLEKS                       R11 R2 K4 ["X"]
       16 MUL                              R9 R10 R11
       17 GETTABLEKS                       R12 R4 K4 ["X"]
       19 FASTCALL1                        MATH_ABS R12 ; [+2]
       20 GETIMPORT                        R11 K7 [math.abs]
       22 CALL                             R11 1 1
       23 GETTABLEKS                       R12 R2 K8 ["Y"]
       25 MUL                              R10 R11 R12
       26 ADD                              R8 R9 R10
       27 GETTABLEKS                       R11 R5 K4 ["X"]
       29 FASTCALL1                        MATH_ABS R11 ; [+2]
       30 GETIMPORT                        R10 K7 [math.abs]
       32 CALL                             R10 1 1
       33 GETTABLEKS                       R11 R2 K9 ["Z"]
       35 MUL                              R9 R10 R11
       36 ADD                              R7 R8 R9
       37 GETTABLEKS                       R12 R3 K8 ["Y"]
       39 FASTCALL1                        MATH_ABS R12 ; [+2]
       40 GETIMPORT                        R11 K7 [math.abs]
       42 CALL                             R11 1 1
       43 GETTABLEKS                       R12 R2 K4 ["X"]
       45 MUL                              R10 R11 R12
       46 GETTABLEKS                       R13 R4 K8 ["Y"]
       48 FASTCALL1                        MATH_ABS R13 ; [+2]
       49 GETIMPORT                        R12 K7 [math.abs]
       51 CALL                             R12 1 1
       52 GETTABLEKS                       R13 R2 K8 ["Y"]
       54 MUL                              R11 R12 R13
       55 ADD                              R9 R10 R11
       56 GETTABLEKS                       R12 R5 K8 ["Y"]
       58 FASTCALL1                        MATH_ABS R12 ; [+2]
       59 GETIMPORT                        R11 K7 [math.abs]
       61 CALL                             R11 1 1
       62 GETTABLEKS                       R12 R2 K9 ["Z"]
       64 MUL                              R10 R11 R12
       65 ADD                              R8 R9 R10
       66 GETTABLEKS                       R13 R3 K9 ["Z"]
       68 FASTCALL1                        MATH_ABS R13 ; [+2]
       69 GETIMPORT                        R12 K7 [math.abs]
       71 CALL                             R12 1 1
       72 GETTABLEKS                       R13 R2 K4 ["X"]
       74 MUL                              R11 R12 R13
       75 GETTABLEKS                       R14 R4 K9 ["Z"]
       77 FASTCALL1                        MATH_ABS R14 ; [+2]
       78 GETIMPORT                        R13 K7 [math.abs]
       80 CALL                             R13 1 1
       81 GETTABLEKS                       R14 R2 K8 ["Y"]
       83 MUL                              R12 R13 R14
       84 ADD                              R10 R11 R12
       85 GETTABLEKS                       R13 R5 K9 ["Z"]
       87 FASTCALL1                        MATH_ABS R13 ; [+2]
       88 GETIMPORT                        R12 K7 [math.abs]
       90 CALL                             R12 1 1
       91 GETTABLEKS                       R13 R2 K9 ["Z"]
       93 MUL                              R11 R12 R13
       94 ADD                              R9 R10 R11
       95 FASTCALL                         VECTOR ; [+2]
       96 GETIMPORT                        R6 K12 [Vector3.new]
       98 CALL                             R6 3 1
       99 RETURN                           R6 1

PROTO_8:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["_getAxisAlignedHalfExtents"]
        3 GETTABLEKS                       R4 R2 K1 ["CFrame"]
        5 GETTABLEKS                       R5 R2 K2 ["Size"]
        7 CALL                             R3 2 1
        8 GETTABLEKS                       R5 R2 K3 ["Position"]
       10 SUB                              R4 R0 R5
       11 LOADB                            R5 0
       12 GETTABLEKS                       R7 R4 K4 ["X"]
       14 FASTCALL1                        MATH_ABS R7 ; [+2]
       15 GETIMPORT                        R6 K7 [math.abs]
       17 CALL                             R6 1 1
       18 GETTABLEKS                       R8 R1 K4 ["X"]
       20 GETTABLEKS                       R9 R3 K4 ["X"]
       22 ADD                              R7 R8 R9
       23 JUMPIFNOTLT                      R6 R7 ; [+30]
       25 LOADB                            R5 0
       26 GETTABLEKS                       R7 R4 K8 ["Y"]
       28 FASTCALL1                        MATH_ABS R7 ; [+2]
       29 GETIMPORT                        R6 K7 [math.abs]
       31 CALL                             R6 1 1
       32 GETTABLEKS                       R8 R1 K8 ["Y"]
       34 GETTABLEKS                       R9 R3 K8 ["Y"]
       36 ADD                              R7 R8 R9
       37 JUMPIFNOTLT                      R6 R7 ; [+16]
       39 GETTABLEKS                       R7 R4 K9 ["Z"]
       41 FASTCALL1                        MATH_ABS R7 ; [+2]
       42 GETIMPORT                        R6 K7 [math.abs]
       44 CALL                             R6 1 1
       45 GETTABLEKS                       R8 R1 K9 ["Z"]
       47 GETTABLEKS                       R9 R3 K9 ["Z"]
       49 ADD                              R7 R8 R9
       50 JUMPIFLT                         R6 R7 ; [+2]
       52 LOADB                            R5 0 +1
       53 LOADB                            R5 1
       54 RETURN                           R5 1

PROTO_9:
        0 MOVE                             R4 R2
        1 LOADNIL                          R5
        2 LOADNIL                          R6
        3 FORGPREP                         R4
        4 GETUPVAL                         R9 0
        5 GETTABLEKS                       R9 R9 K0 ["_overlapsPart"]
        7 GETTABLEKS                       R10 R0 K1 ["Position"]
        9 DIVK                             R11 R1 K2 [2]
       10 MOVE                             R12 R8
       11 CALL                             R9 3 1
       12 JUMPIFNOT                        R9 ; [+2]
       13 LOADB                            R9 0
       14 RETURN                           R9 1
       15 FORGLOOP                         R4 2 ; [-12]
       17 GETIMPORT                        R6 K4 [workspace]
       19 MOVE                             R8 R0
       20 MULK                             R9 R1 K5 [0.75]
       21 MOVE                             R10 R3
       22 NAMECALL                         R6 R6 K6 ["GetPartBoundsInBox"]
       24 CALL                             R6 4 1
       25 LENGTH                           R5 R6
       26 JUMPIFEQKN                       R5 K7 [0] ; [+2]
       28 LOADB                            R4 0 +1
       29 LOADB                            R4 1
       30 RETURN                           R4 1

PROTO_10:
        0 LOADN                            R5 0
        1 GETTABLEKS                       R7 R1 K1 ["Y"]
        3 DIVK                             R6 R7 K0 [2]
        4 LOADN                            R7 0
        5 FASTCALL                         VECTOR ; [+2]
        6 GETIMPORT                        R4 K4 [Vector3.new]
        8 CALL                             R4 3 1
        9 ADD                              R3 R0 R4
       10 GETIMPORT                        R4 K6 [workspace]
       12 MOVE                             R6 R3
       13 LOADN                            R8 0
       14 GETTABLEKS                       R11 R1 K1 ["Y"]
       16 MINUS                            R10 R11
       17 MULK                             R9 R10 K0 [2]
       18 LOADN                            R10 0
       19 FASTCALL                         VECTOR ; [+2]
       20 GETIMPORT                        R7 K4 [Vector3.new]
       22 CALL                             R7 3 1
       23 MOVE                             R8 R2
       24 NAMECALL                         R4 R4 K7 ["Raycast"]
       26 CALL                             R4 4 1
       27 GETIMPORT                        R5 K9 [CFrame.new]
       29 JUMPIFNOT                        R4 ; [+17]
       30 GETTABLEKS                       R7 R0 K10 ["X"]
       32 GETTABLEKS                       R9 R4 K11 ["Position"]
       34 GETTABLEKS                       R9 R9 K1 ["Y"]
       36 GETTABLEKS                       R11 R1 K1 ["Y"]
       38 DIVK                             R10 R11 K0 [2]
       39 ADD                              R8 R9 R10
       40 GETTABLEKS                       R9 R0 K12 ["Z"]
       42 FASTCALL                         VECTOR ; [+2]
       43 GETIMPORT                        R6 K4 [Vector3.new]
       45 CALL                             R6 3 1
       46 JUMP                             ; [+1]
       47 MOVE                             R6 R0
       48 CALL                             R5 1 -1
       49 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["Flags"]
        9 GETTABLEKS                       R1 R1 K6 ["getFFlagGen3dPlacementGroundDistanceCap"]
       11 CALL                             R0 1 1
       12 NEWTABLE                         R1 16 0
       14 NEWTABLE                         R2 0 2
       16 LOADN                            R3 1
       17 LOADN                            R4 -1
       18 SETLIST                          R2 R3 2 [1]
       20 DUPCLOSURE                       R3 K7 [PROTO_0]
       21 DUPCLOSURE                       R4 K8 [PROTO_1]
       22 CAPTURE                          VAL R0
       23 DUPCLOSURE                       R5 K9 [PROTO_2]
       24 CAPTURE                          VAL R4
       25 SETTABLEKS                       R5 R1 K10 ["computeInsertLocation"]
       27 DUPCLOSURE                       R5 K11 [PROTO_3]
       28 CAPTURE                          VAL R1
       29 SETTABLEKS                       R5 R1 K12 ["computeDropCFrame"]
       31 DUPCLOSURE                       R5 K13 [PROTO_4]
       32 CAPTURE                          VAL R1
       33 CAPTURE                          VAL R2
       34 SETTABLEKS                       R5 R1 K14 ["computeClearCFrame"]
       36 DUPCLOSURE                       R5 K15 [PROTO_5]
       37 SETTABLEKS                       R5 R1 K16 ["computeBoundsFromInstance"]
       39 DUPCLOSURE                       R5 K17 [PROTO_6]
       40 CAPTURE                          VAL R1
       41 SETTABLEKS                       R5 R1 K18 ["computeCenteredPivot"]
       43 DUPCLOSURE                       R5 K19 [PROTO_7]
       44 SETTABLEKS                       R5 R1 K20 ["_getAxisAlignedHalfExtents"]
       46 DUPCLOSURE                       R5 K21 [PROTO_8]
       47 CAPTURE                          VAL R1
       48 SETTABLEKS                       R5 R1 K22 ["_overlapsPart"]
       50 DUPCLOSURE                       R5 K23 [PROTO_9]
       51 CAPTURE                          VAL R1
       52 SETTABLEKS                       R5 R1 K24 ["_isClear"]
       54 DUPCLOSURE                       R5 K25 [PROTO_10]
       55 SETTABLEKS                       R5 R1 K26 ["_dropOntoSurface"]
       57 RETURN                           R1 1
