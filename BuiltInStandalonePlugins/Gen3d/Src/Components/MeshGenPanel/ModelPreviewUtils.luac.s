PROTO_0:
        0 NAMECALL                         R1 R0 K0 ["GetBoundingBox"]
        2 CALL                             R1 1 2
        3 DUPTABLE                         R3 K3 [{"center", "radius"}]
        4 GETTABLEKS                       R4 R1 K4 ["Position"]
        6 SETTABLEKS                       R4 R3 K1 ["center"]
        8 GETTABLEKS                       R5 R2 K6 ["Magnitude"]
       10 DIVK                             R4 R5 K5 [2]
       11 SETTABLEKS                       R4 R3 K2 ["radius"]
       13 RETURN                           R3 1

PROTO_1:
        0 FASTCALL1                        MATH_RAD R1 ; [+3]
        1 MOVE                             R5 R1
        2 GETIMPORT                        R4 K3 [math.rad]
        4 CALL                             R4 1 1
        5 DIVK                             R3 R4 K0 [2]
        6 LOADN                            R4 1
        7 JUMPIFNOTLT                      R2 R4 ; [+12]
        9 FASTCALL1                        MATH_TAN R3 ; [+3]
       10 MOVE                             R7 R3
       11 GETIMPORT                        R6 K5 [math.tan]
       13 CALL                             R6 1 1
       14 MUL                              R5 R2 R6
       15 FASTCALL1                        MATH_ATAN R5 ; [+2]
       16 GETIMPORT                        R4 K7 [math.atan]
       18 CALL                             R4 1 1
       19 MOVE                             R3 R4
       20 FASTCALL1                        MATH_SIN R3 ; [+3]
       21 MOVE                             R6 R3
       22 GETIMPORT                        R5 K9 [math.sin]
       24 CALL                             R5 1 1
       25 DIV                              R4 R0 R5
       26 RETURN                           R4 1

PROTO_2:
        0 FASTCALL1                        MATH_COS R0 ; [+3]
        1 MOVE                             R5 R0
        2 GETIMPORT                        R4 K2 [math.cos]
        4 CALL                             R4 1 1
        5 FASTCALL1                        MATH_SIN R1 ; [+3]
        6 MOVE                             R6 R1
        7 GETIMPORT                        R5 K4 [math.sin]
        9 CALL                             R5 1 1
       10 MUL                              R3 R4 R5
       11 FASTCALL1                        MATH_SIN R0 ; [+3]
       12 MOVE                             R5 R0
       13 GETIMPORT                        R4 K4 [math.sin]
       15 CALL                             R4 1 1
       16 FASTCALL1                        MATH_COS R0 ; [+3]
       17 MOVE                             R7 R0
       18 GETIMPORT                        R6 K2 [math.cos]
       20 CALL                             R6 1 1
       21 FASTCALL1                        MATH_COS R1 ; [+3]
       22 MOVE                             R8 R1
       23 GETIMPORT                        R7 K2 [math.cos]
       25 CALL                             R7 1 1
       26 MUL                              R5 R6 R7
       27 FASTCALL                         VECTOR ; [+2]
       28 GETIMPORT                        R2 K7 [Vector3.new]
       30 CALL                             R2 3 1
       31 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 4 0
        3 DUPCLOSURE                       R1 K0 [PROTO_0]
        4 SETTABLEKS                       R1 R0 K1 ["getBoundingSphere"]
        6 DUPCLOSURE                       R1 K2 [PROTO_1]
        7 SETTABLEKS                       R1 R0 K3 ["getFitDistance"]
        9 DUPCLOSURE                       R1 K4 [PROTO_2]
       10 SETTABLEKS                       R1 R0 K5 ["getCameraDirection"]
       12 RETURN                           R0 1
