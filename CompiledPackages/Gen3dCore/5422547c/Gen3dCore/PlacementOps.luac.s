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

PROTO_5:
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

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["Flags"]
        9 GETTABLEKS                       R1 R1 K6 ["getFFlagGen3dPlacementGroundDistanceCap"]
       11 CALL                             R0 1 1
       12 NEWTABLE                         R1 4 0
       14 DUPCLOSURE                       R2 K7 [PROTO_0]
       15 DUPCLOSURE                       R3 K8 [PROTO_1]
       16 CAPTURE                          VAL R0
       17 DUPCLOSURE                       R4 K9 [PROTO_2]
       18 CAPTURE                          VAL R3
       19 SETTABLEKS                       R4 R1 K10 ["computeInsertLocation"]
       21 DUPCLOSURE                       R4 K11 [PROTO_3]
       22 CAPTURE                          VAL R1
       23 SETTABLEKS                       R4 R1 K12 ["computeDropCFrame"]
       25 DUPCLOSURE                       R4 K13 [PROTO_4]
       26 SETTABLEKS                       R4 R1 K14 ["computeBoundsFromInstance"]
       28 DUPCLOSURE                       R4 K15 [PROTO_5]
       29 CAPTURE                          VAL R1
       30 SETTABLEKS                       R4 R1 K16 ["computeCenteredPivot"]
       32 RETURN                           R1 1
