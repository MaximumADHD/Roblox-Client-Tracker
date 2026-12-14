PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["x"]
        2 GETTABLEKS                       R3 R0 K1 ["y"]
        4 GETTABLEKS                       R4 R0 K2 ["z"]
        6 FASTCALL                         VECTOR ; [+2]
        7 GETIMPORT                        R1 K5 [Vector3.new]
        9 CALL                             R1 3 1
       10 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R2 R1 K0 ["camera"]
        2 JUMPIF                           R2 ; [+2]
        3 LOADNIL                          R3
        4 RETURN                           R3 1
        5 GETTABLEKS                       R6 R2 K2 ["fieldOfView"]
        7 FASTCALL1                        MATH_RAD R6 ; [+2]
        8 GETIMPORT                        R5 K5 [math.rad]
       10 CALL                             R5 1 1
       11 DIVK                             R4 R5 K1 [2]
       12 FASTCALL1                        MATH_TAN R4 ; [+2]
       13 GETIMPORT                        R3 K7 [math.tan]
       15 CALL                             R3 1 1
       16 GETTABLEKS                       R5 R1 K8 ["viewportSize"]
       18 GETTABLEKS                       R5 R5 K9 ["X"]
       20 GETTABLEKS                       R6 R1 K8 ["viewportSize"]
       22 GETTABLEKS                       R6 R6 K10 ["Y"]
       24 DIV                              R4 R5 R6
       25 GETTABLEKS                       R5 R2 K11 ["transform"]
       27 GETTABLEKS                       R12 R0 K13 ["x"]
       29 MULK                             R11 R12 K1 [2]
       30 SUBK                             R10 R11 K12 [1]
       31 MUL                              R9 R10 R3
       32 MUL                              R8 R9 R4
       33 GETTABLEKS                       R12 R0 K14 ["y"]
       35 MULK                             R11 R12 K1 [2]
       36 SUBRK                            R10 K12 [1] R11
       37 MUL                              R9 R10 R3
       38 LOADN                            R10 -1
       39 FASTCALL                         VECTOR ; [+2]
       40 GETIMPORT                        R7 K17 [Vector3.new]
       42 CALL                             R7 3 1
       43 GETTABLEKS                       R7 R7 K18 ["Unit"]
       45 NAMECALL                         R5 R5 K19 ["VectorToWorldSpace"]
       47 CALL                             R5 2 1
       48 GETIMPORT                        R6 K21 [Ray.new]
       50 GETTABLEKS                       R7 R2 K11 ["transform"]
       52 GETTABLEKS                       R7 R7 K22 ["Position"]
       54 MOVE                             R8 R5
       55 CALL                             R6 2 -1
       56 RETURN                           R6 -1

PROTO_2:
        0 GETTABLEKS                       R2 R0 K0 ["kind"]
        2 JUMPIFNOTEQKS                    R2 K1 ["world"] ; [+48]
        4 GETTABLEKS                       R2 R0 K2 ["target"]
        6 GETTABLEKS                       R3 R0 K3 ["localPosition"]
        8 DUPTABLE                         R4 K6 [{[1] = "world", ["position"], ["part"], ["localPosition"]}]
        9 GETTABLEKS                       R6 R0 K4 ["position"]
       11 GETTABLEKS                       R8 R6 K7 ["x"]
       13 GETTABLEKS                       R9 R6 K8 ["y"]
       15 GETTABLEKS                       R10 R6 K9 ["z"]
       17 FASTCALL                         VECTOR ; [+2]
       18 GETIMPORT                        R7 K12 [Vector3.new]
       20 CALL                             R7 3 1
       21 MOVE                             R5 R7
       22 SETTABLEKS                       R5 R4 K4 ["position"]
       24 JUMPIFNOT                        R2 ; [+7]
       25 LOADK                            R8 K13 ["BasePart"]
       26 NAMECALL                         R6 R2 K14 ["IsA"]
       28 CALL                             R6 2 1
       29 JUMPIFNOT                        R6 ; [+2]
       30 MOVE                             R5 R2
       31 JUMP                             ; [+1]
       32 LOADNIL                          R5
       33 SETTABLEKS                       R5 R4 K5 ["part"]
       35 JUMPIFNOT                        R3 ; [+11]
       36 GETTABLEKS                       R6 R3 K7 ["x"]
       38 GETTABLEKS                       R7 R3 K8 ["y"]
       40 GETTABLEKS                       R8 R3 K9 ["z"]
       42 FASTCALL                         VECTOR ; [+2]
       43 GETIMPORT                        R5 K12 [Vector3.new]
       45 CALL                             R5 3 1
       46 JUMP                             ; [+1]
       47 LOADNIL                          R5
       48 SETTABLEKS                       R5 R4 K3 ["localPosition"]
       50 RETURN                           R4 1
       51 GETUPVAL                         R2 0
       52 GETTABLEKS                       R3 R0 K4 ["position"]
       54 GETUPVAL                         R4 1
       55 GETTABLEKS                       R4 R4 K15 ["readView"]
       57 MOVE                             R5 R1
       58 CALL                             R4 1 -1
       59 CALL                             R2 -1 1
       60 JUMPIF                           R2 ; [+19]
       61 DUPTABLE                         R3 K18 [{[1] = "screen", ["position"], ["viewportSize"]}]
       62 GETIMPORT                        R4 K20 [Vector2.new]
       64 GETTABLEKS                       R5 R0 K4 ["position"]
       66 GETTABLEKS                       R5 R5 K7 ["x"]
       68 GETTABLEKS                       R6 R0 K4 ["position"]
       70 GETTABLEKS                       R6 R6 K8 ["y"]
       72 CALL                             R4 2 1
       73 SETTABLEKS                       R4 R3 K4 ["position"]
       75 GETIMPORT                        R4 K22 [Vector2.one]
       77 SETTABLEKS                       R4 R3 K17 ["viewportSize"]
       79 RETURN                           R3 1
       80 GETUPVAL                         R3 2
       81 GETTABLEKS                       R3 R3 K23 ["raycastVisibleSurface"]
       83 MOVE                             R4 R2
       84 CALL                             R3 1 1
       85 JUMPIF                           R3 ; [+10]
       86 DUPTABLE                         R4 K24 [{[1] = "world", ["position"]}]
       87 GETTABLEKS                       R6 R2 K25 ["Origin"]
       89 GETTABLEKS                       R8 R2 K27 ["Direction"]
       91 MULK                             R7 R8 K26 [100]
       92 ADD                              R5 R6 R7
       93 SETTABLEKS                       R5 R4 K4 ["position"]
       95 RETURN                           R4 1
       96 GETTABLEKS                       R4 R3 K28 ["Instance"]
       98 DUPTABLE                         R5 K6 [{[1] = "world", ["position"], ["part"], ["localPosition"]}]
       99 GETTABLEKS                       R6 R3 K29 ["Position"]
      101 SETTABLEKS                       R6 R5 K4 ["position"]
      103 LOADK                            R9 K13 ["BasePart"]
      104 NAMECALL                         R7 R4 K14 ["IsA"]
      106 CALL                             R7 2 1
      107 JUMPIFNOT                        R7 ; [+2]
      108 MOVE                             R6 R4
      109 JUMP                             ; [+1]
      110 LOADNIL                          R6
      111 SETTABLEKS                       R6 R5 K5 ["part"]
      113 LOADK                            R9 K30 ["Terrain"]
      114 NAMECALL                         R7 R4 K14 ["IsA"]
      116 CALL                             R7 2 1
      117 JUMPIFNOT                        R7 ; [+2]
      118 LOADNIL                          R6
      119 JUMP                             ; [+7]
      120 GETTABLEKS                       R6 R4 K31 ["CFrame"]
      122 GETTABLEKS                       R8 R3 K29 ["Position"]
      124 NAMECALL                         R6 R6 K32 ["PointToObjectSpace"]
      126 CALL                             R6 2 1
      127 SETTABLEKS                       R6 R5 K3 ["localPosition"]
      129 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Tools"]
       11 GETTABLEKS                       R2 R2 K7 ["Comment"]
       13 GETTABLEKS                       R2 R2 K8 ["Capture"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Adapters"]
       20 GETTABLEKS                       R3 R3 K10 ["Persistence"]
       22 GETTABLEKS                       R3 R3 K11 ["CommonTypes"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K9 ["Adapters"]
       29 GETTABLEKS                       R4 R4 K10 ["Persistence"]
       31 GETTABLEKS                       R4 R4 K12 ["Serialization"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K13 ["Viewport"]
       38 GETTABLEKS                       R5 R5 K14 ["Types"]
       40 CALL                             R4 1 1
       41 DUPCLOSURE                       R5 K15 [PROTO_0]
       42 DUPCLOSURE                       R6 K16 [PROTO_1]
       43 DUPCLOSURE                       R7 K17 [PROTO_2]
       44 CAPTURE                          VAL R6
       45 CAPTURE                          VAL R3
       46 CAPTURE                          VAL R1
       47 RETURN                           R7 1
