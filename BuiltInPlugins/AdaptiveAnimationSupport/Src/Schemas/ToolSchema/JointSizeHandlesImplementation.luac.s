PROTO_0:
        0 DUPTABLE                         R4 K9 [{[1], ["_hrd"], ["_symmetryOn"], ["_joint"] = , ["_label"] = , ["_startSize"] = 0, ["_startDisplaySize"] = 0}]
        1 SETTABLEKS                       R0 R4 K0 ["_draggerContext"]
        3 SETTABLEKS                       R1 R4 K1 ["_hrd"]
        5 SETTABLEKS                       R2 R4 K2 ["_symmetryOn"]
        7 GETUPVAL                         R5 0
        8 FASTCALL2                        SETMETATABLE R4 R5 ; [+3]
       10 GETIMPORT                        R3 K11 [setmetatable]
       12 CALL                             R3 2 1
       13 RETURN                           R3 1

PROTO_1:
        0 GETTABLEKS                       R3 R0 K0 ["_hrd"]
        2 MOVE                             R5 R1
        3 NAMECALL                         R3 R3 K1 ["GetJointSize"]
        5 CALL                             R3 2 1
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K2 ["JOINT_SIZE_HANDLE_MIN"]
        9 FASTCALL2                        MATH_MAX R3 R4 ; [+3]
       11 GETIMPORT                        R2 K5 [math.max]
       13 CALL                             R2 2 1
       14 RETURN                           R2 1

PROTO_2:
        0 MOVE                             R3 R1
        1 JUMPIFNOT                        R3 ; [+1]
        2 GETTABLEN                        R3 R1 1
        3 MOVE                             R4 R3
        4 JUMPIFNOT                        R4 ; [+7]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K0 ["getRigLabelForJoint"]
        8 GETTABLEKS                       R5 R0 K1 ["_hrd"]
       10 MOVE                             R6 R3
       11 CALL                             R4 2 1
       12 JUMPIFNOT                        R3 ; [+1]
       13 JUMPIF                           R4 ; [+6]
       14 GETIMPORT                        R5 K4 [CFrame.new]
       16 CALL                             R5 0 1
       17 LOADK                            R6 K5 [{0, 0, 0}]
       18 LOADK                            R7 K5 [{0, 0, 0}]
       19 RETURN                           R5 3
       20 GETUPVAL                         R5 0
       21 GETTABLEKS                       R5 R5 K6 ["getGlobalCoordinateFrame"]
       23 MOVE                             R6 R3
       24 CALL                             R5 1 1
       25 GETTABLEKS                       R5 R5 K7 ["Position"]
       27 GETIMPORT                        R6 K4 [CFrame.new]
       29 MOVE                             R7 R5
       30 CALL                             R6 1 1
       31 LOADK                            R7 K5 [{0, 0, 0}]
       32 LOADK                            R9 K8 [{1, 1, 1}]
       33 MOVE                             R12 R4
       34 NAMECALL                         R10 R0 K9 ["_getDisplaySize"]
       36 CALL                             R10 2 1
       37 MUL                              R8 R9 R10
       38 RETURN                           R6 3

PROTO_3:
        0 GETTABLEN                        R4 R1 1
        1 SETTABLEKS                       R4 R0 K0 ["_joint"]
        3 MOVE                             R5 R4
        4 JUMPIFNOT                        R5 ; [+7]
        5 GETUPVAL                         R5 0
        6 GETTABLEKS                       R5 R5 K1 ["getRigLabelForJoint"]
        8 GETTABLEKS                       R6 R0 K2 ["_hrd"]
       10 MOVE                             R7 R4
       11 CALL                             R5 2 1
       12 SETTABLEKS                       R5 R0 K3 ["_label"]
       14 GETTABLEKS                       R6 R0 K3 ["_label"]
       16 JUMPIFNOT                        R6 ; [+8]
       17 GETTABLEKS                       R5 R0 K2 ["_hrd"]
       19 GETTABLEKS                       R7 R0 K3 ["_label"]
       21 NAMECALL                         R5 R5 K4 ["GetJointSize"]
       23 CALL                             R5 2 1
       24 JUMP                             ; [+1]
       25 LOADN                            R5 0
       26 SETTABLEKS                       R5 R0 K5 ["_startSize"]
       28 GETTABLEKS                       R6 R0 K3 ["_label"]
       30 JUMPIFNOT                        R6 ; [+6]
       31 GETTABLEKS                       R7 R0 K3 ["_label"]
       33 NAMECALL                         R5 R0 K6 ["_getDisplaySize"]
       35 CALL                             R5 2 1
       36 JUMP                             ; [+1]
       37 LOADN                            R5 0
       38 SETTABLEKS                       R5 R0 K7 ["_startDisplaySize"]
       40 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R3 R0 K0 ["_label"]
        2 JUMPIF                           R3 ; [+3]
        3 LOADK                            R4 K1 [{0, 0, 0}]
        4 LOADK                            R5 K1 [{0, 0, 0}]
        5 RETURN                           R4 2
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K2 ["clampSize"]
        9 GETTABLEKS                       R6 R0 K3 ["_startSize"]
       11 GETTABLEKS                       R7 R1 K4 ["X"]
       13 ADD                              R5 R6 R7
       14 CALL                             R4 1 1
       15 GETUPVAL                         R5 0
       16 GETTABLEKS                       R5 R5 K5 ["setJointSize"]
       18 GETTABLEKS                       R6 R0 K6 ["_hrd"]
       20 MOVE                             R7 R3
       21 MOVE                             R8 R4
       22 GETTABLEKS                       R9 R0 K7 ["_symmetryOn"]
       24 CALL                             R5 4 0
       25 GETUPVAL                         R7 1
       26 GETTABLEKS                       R7 R7 K8 ["JOINT_SIZE_HANDLE_MIN"]
       28 FASTCALL2                        MATH_MAX R4 R7 ; [+4]
       30 MOVE                             R6 R4
       31 GETIMPORT                        R5 K11 [math.max]
       33 CALL                             R5 2 1
       34 LOADK                            R7 K12 [{1, 1, 1}]
       35 GETTABLEKS                       R9 R0 K13 ["_startDisplaySize"]
       37 SUB                              R8 R5 R9
       38 MUL                              R6 R7 R8
       39 LOADK                            R7 K1 [{0, 0, 0}]
       40 RETURN                           R6 2

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["_joint"]
        2 JUMPIFNOT                        R1 ; [+7]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["addSizeWaypoint"]
        6 GETTABLEKS                       R3 R1 K2 ["Name"]
        8 LOADK                            R4 K3 ["scale"]
        9 CALL                             R2 2 0
       10 LOADNIL                          R2
       11 SETTABLEKS                       R2 R0 K0 ["_joint"]
       13 LOADNIL                          R2
       14 SETTABLEKS                       R2 R0 K4 ["_label"]
       16 RETURN                           R0 0

PROTO_6:
        0 LOADB                            R4 1
        1 RETURN                           R4 1

PROTO_7:
        0 DUPTABLE                         R3 K4 [{[1] = True, ["Y"] = True, ["Z"] = True}]
        1 RETURN                           R3 1

PROTO_8:
        0 LOADK                            R5 K0 [{1, 1, 1}]
        1 GETUPVAL                         R6 0
        2 GETTABLEKS                       R6 R6 K1 ["JOINT_SIZE_MIN"]
        4 MUL                              R4 R5 R6
        5 LOADK                            R6 K0 [{1, 1, 1}]
        6 GETUPVAL                         R7 0
        7 GETTABLEKS                       R7 R7 K2 ["JOINT_SIZE_MAX"]
        9 MUL                              R5 R6 R7
       10 RETURN                           R4 2

PROTO_9:
        0 LOADNIL                          R3
        1 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AdaptiveAnimationSupport"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["AdaptiveAnimationTools"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Resources"]
       20 GETTABLEKS                       R3 R3 K10 ["Constants"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K11 ["SizeActions"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K8 ["Src"]
       34 GETTABLEKS                       R5 R5 K12 ["Utils"]
       36 GETTABLEKS                       R5 R5 K13 ["UndoUtils"]
       38 CALL                             R4 1 1
       39 NEWTABLE                         R5 16 0
       41 SETTABLEKS                       R5 R5 K14 ["__index"]
       43 DUPCLOSURE                       R6 K15 [PROTO_0]
       44 CAPTURE                          VAL R5
       45 SETTABLEKS                       R6 R5 K16 ["new"]
       47 DUPCLOSURE                       R6 K17 [PROTO_1]
       48 CAPTURE                          VAL R2
       49 SETTABLEKS                       R6 R5 K18 ["_getDisplaySize"]
       51 DUPCLOSURE                       R6 K19 [PROTO_2]
       52 CAPTURE                          VAL R1
       53 SETTABLEKS                       R6 R5 K20 ["getBoundingBox"]
       55 DUPCLOSURE                       R6 K21 [PROTO_3]
       56 CAPTURE                          VAL R1
       57 SETTABLEKS                       R6 R5 K22 ["beginScale"]
       59 DUPCLOSURE                       R6 K23 [PROTO_4]
       60 CAPTURE                          VAL R3
       61 CAPTURE                          VAL R2
       62 SETTABLEKS                       R6 R5 K24 ["updateScale"]
       64 DUPCLOSURE                       R6 K25 [PROTO_5]
       65 CAPTURE                          VAL R4
       66 SETTABLEKS                       R6 R5 K26 ["endScale"]
       68 DUPCLOSURE                       R6 K27 [PROTO_6]
       69 SETTABLEKS                       R6 R5 K28 ["shouldScaleFromCenter"]
       71 DUPCLOSURE                       R6 K29 [PROTO_7]
       72 SETTABLEKS                       R6 R5 K30 ["axesToScale"]
       74 DUPCLOSURE                       R6 K31 [PROTO_8]
       75 CAPTURE                          VAL R2
       76 SETTABLEKS                       R6 R5 K32 ["getMinMaxSizes"]
       78 DUPCLOSURE                       R6 K33 [PROTO_9]
       79 SETTABLEKS                       R6 R5 K34 ["render"]
       81 RETURN                           R5 1
