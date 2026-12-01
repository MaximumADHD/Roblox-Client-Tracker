PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["JOINT_SIZE_MIN"]
        3 GETUPVAL                         R4 0
        4 GETTABLEKS                       R4 R4 K1 ["JOINT_SIZE_MAX"]
        6 FASTCALL3                        MATH_CLAMP R0 R3 R4
        8 MOVE                             R2 R0
        9 GETIMPORT                        R1 K4 [math.clamp]
       11 CALL                             R1 3 1
       12 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["clampSize"]
        3 MOVE                             R5 R2
        4 CALL                             R4 1 1
        5 MOVE                             R7 R1
        6 MOVE                             R8 R4
        7 NAMECALL                         R5 R0 K1 ["SetJointSize"]
        9 CALL                             R5 3 0
       10 JUMPIF                           R3 ; [+1]
       11 RETURN                           R0 0
       12 GETUPVAL                         R6 1
       13 GETTABLEKS                       R6 R6 K2 ["symmetryCounterparts"]
       15 GETTABLE                         R5 R6 R1
       16 JUMPIFNOT                        R5 ; [+10]
       17 MOVE                             R8 R5
       18 NAMECALL                         R6 R0 K3 ["GetJoint"]
       20 CALL                             R6 2 1
       21 JUMPIFNOT                        R6 ; [+5]
       22 MOVE                             R8 R5
       23 MOVE                             R9 R4
       24 NAMECALL                         R6 R0 K1 ["SetJointSize"]
       26 CALL                             R6 3 0
       27 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["autoSize"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 0
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["addSizeWaypoint"]
        9 LOADK                            R3 K2 ["all"]
       10 LOADK                            R4 K3 ["auto"]
       11 CALL                             R2 2 0
       12 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["bodyRigLabels"]
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 MOVE                             R8 R5
        7 GETUPVAL                         R9 1
        8 GETTABLEKS                       R9 R9 K1 ["JOINT_SIZE_MIN"]
       10 NAMECALL                         R6 R0 K2 ["SetJointSize"]
       12 CALL                             R6 3 0
       13 FORGLOOP                         R1 2 ; [-8]
       15 GETUPVAL                         R1 2
       16 GETTABLEKS                       R1 R1 K3 ["addSizeWaypoint"]
       18 LOADK                            R2 K4 ["all"]
       19 LOADK                            R3 K5 ["reset"]
       20 CALL                             R1 2 0
       21 RETURN                           R0 0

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
       27 GETTABLEKS                       R4 R4 K11 ["Utils"]
       29 GETTABLEKS                       R4 R4 K12 ["UndoUtils"]
       31 CALL                             R3 1 1
       32 NEWTABLE                         R4 4 0
       34 DUPCLOSURE                       R5 K13 [PROTO_0]
       35 CAPTURE                          VAL R2
       36 SETTABLEKS                       R5 R4 K14 ["clampSize"]
       38 DUPCLOSURE                       R5 K15 [PROTO_1]
       39 CAPTURE                          VAL R4
       40 CAPTURE                          VAL R1
       41 SETTABLEKS                       R5 R4 K16 ["setJointSize"]
       43 DUPCLOSURE                       R5 K17 [PROTO_2]
       44 CAPTURE                          VAL R1
       45 CAPTURE                          VAL R3
       46 SETTABLEKS                       R5 R4 K18 ["autoSize"]
       48 DUPCLOSURE                       R5 K19 [PROTO_3]
       49 CAPTURE                          VAL R1
       50 CAPTURE                          VAL R2
       51 CAPTURE                          VAL R3
       52 SETTABLEKS                       R5 R4 K20 ["resetSize"]
       54 RETURN                           R4 1
