PROTO_0:
        0 DUPTABLE                         R5 K10 [{[1], ["_applyJointTransform"], ["_hrd"], ["_symmetryOn"], ["_initialTransform"] = , ["_initialJoint"] = , ["_initialWorldCFrame"] = , ["isDragging"] = False}]
        1 SETTABLEKS                       R0 R5 K0 ["_draggerContext"]
        3 SETTABLEKS                       R1 R5 K1 ["_applyJointTransform"]
        5 SETTABLEKS                       R2 R5 K2 ["_hrd"]
        7 SETTABLEKS                       R3 R5 K3 ["_symmetryOn"]
        9 GETUPVAL                         R6 0
       10 FASTCALL2                        SETMETATABLE R5 R6 ; [+3]
       12 GETIMPORT                        R4 K12 [setmetatable]
       14 CALL                             R4 2 1
       15 RETURN                           R4 1

PROTO_1:
        0 LOADB                            R3 1
        1 SETTABLEKS                       R3 R0 K0 ["isDragging"]
        3 LENGTH                           R3 R1
        4 JUMPIFNOTEQKN                    R3 K1 [0] ; [+7]
        6 GETIMPORT                        R3 K4 [CFrame.new]
        8 CALL                             R3 0 1
        9 SETTABLEKS                       R3 R0 K5 ["_initialTransform"]
       11 RETURN                           R0 0
       12 GETTABLEN                        R3 R1 1
       13 SETTABLEKS                       R3 R0 K6 ["_initialJoint"]
       15 GETUPVAL                         R3 0
       16 GETTABLEKS                       R3 R3 K7 ["getJointTransform"]
       18 GETTABLEKS                       R4 R0 K6 ["_initialJoint"]
       20 CALL                             R3 1 1
       21 JUMPIF                           R3 ; [+2]
       22 GETIMPORT                        R3 K9 [CFrame.identity]
       24 SETTABLEKS                       R3 R0 K5 ["_initialTransform"]
       26 JUMPIFNOT                        R2 ; [+27]
       27 GETTABLEKS                       R3 R2 K10 ["Get"]
       29 JUMPIFNOT                        R3 ; [+24]
       30 NAMECALL                         R3 R2 K10 ["Get"]
       32 CALL                             R3 1 1
       33 MOVE                             R4 R3
       34 JUMPIFNOT                        R4 ; [+1]
       35 GETTABLEN                        R4 R3 1
       36 JUMPIFNOT                        R4 ; [+8]
       37 GETTABLEKS                       R5 R4 K11 ["Transform"]
       39 JUMPIFNOT                        R5 ; [+5]
       40 GETTABLEKS                       R5 R4 K11 ["Transform"]
       42 SETTABLEKS                       R5 R0 K12 ["_initialWorldCFrame"]
       44 JUMP                             ; [+17]
       45 GETUPVAL                         R5 0
       46 GETTABLEKS                       R5 R5 K13 ["getGlobalCoordinateFrame"]
       48 GETTABLEKS                       R6 R0 K6 ["_initialJoint"]
       50 CALL                             R5 1 1
       51 SETTABLEKS                       R5 R0 K12 ["_initialWorldCFrame"]
       53 JUMP                             ; [+8]
       54 GETUPVAL                         R3 0
       55 GETTABLEKS                       R3 R3 K13 ["getGlobalCoordinateFrame"]
       57 GETTABLEKS                       R4 R0 K6 ["_initialJoint"]
       59 CALL                             R3 1 1
       60 SETTABLEKS                       R3 R0 K12 ["_initialWorldCFrame"]
       62 GETIMPORT                        R3 K9 [CFrame.identity]
       64 GETTABLEKS                       R4 R0 K14 ["_hrd"]
       66 JUMPIFNOT                        R4 ; [+60]
       67 GETTABLEKS                       R4 R0 K14 ["_hrd"]
       69 LOADK                            R6 K15 ["DigitsRigDescription"]
       70 NAMECALL                         R4 R4 K16 ["IsA"]
       72 CALL                             R4 2 1
       73 JUMPIFNOT                        R4 ; [+19]
       74 GETTABLEKS                       R4 R0 K14 ["_hrd"]
       76 GETUPVAL                         R5 1
       77 GETTABLEKS                       R5 R5 K17 ["getRigLabelForJoint"]
       79 MOVE                             R6 R4
       80 GETTABLEKS                       R7 R0 K6 ["_initialJoint"]
       82 CALL                             R5 2 1
       83 JUMPIFNOT                        R5 ; [+43]
       84 MOVE                             R8 R5
       85 NAMECALL                         R6 R4 K18 ["GetTposeAdjustment"]
       87 CALL                             R6 2 1
       88 JUMPIF                           R6 ; [+2]
       89 GETIMPORT                        R6 K9 [CFrame.identity]
       91 MOVE                             R3 R6
       92 JUMP                             ; [+34]
       93 GETTABLEKS                       R4 R0 K14 ["_hrd"]
       95 LOADK                            R6 K19 ["HumanoidRigDescription"]
       96 NAMECALL                         R4 R4 K16 ["IsA"]
       98 CALL                             R4 2 1
       99 JUMPIFNOT                        R4 ; [+27]
      100 GETUPVAL                         R4 0
      101 GETTABLEKS                       R4 R4 K20 ["bodyRigLabels"]
      103 LOADNIL                          R5
      104 LOADNIL                          R6
      105 FORGPREP                         R4
      106 GETTABLEKS                       R9 R0 K14 ["_hrd"]
      108 MOVE                             R12 R8
      109 NAMECALL                         R10 R9 K21 ["GetJoint"]
      111 CALL                             R10 2 1
      112 GETTABLEKS                       R11 R0 K6 ["_initialJoint"]
      114 JUMPIFNOTEQ                      R10 R11 ; [+10]
      116 MOVE                             R12 R8
      117 NAMECALL                         R10 R9 K18 ["GetTposeAdjustment"]
      119 CALL                             R10 2 1
      120 JUMPIF                           R10 ; [+2]
      121 GETIMPORT                        R10 K9 [CFrame.identity]
      123 MOVE                             R3 R10
      124 JUMP                             ; [+2]
      125 FORGLOOP                         R4 2 ; [-20]
      127 SETTABLEKS                       R3 R0 K22 ["_initialTPoseAdjustment"]
      129 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R2 R0 K0 ["_initialJoint"]
        2 JUMPIF                           R2 ; [+1]
        3 RETURN                           R1 1
        4 GETIMPORT                        R2 K3 [CFrame.fromMatrix]
        6 FASTCALL                         VECTOR ; [+2]
        7 GETIMPORT                        R3 K6 [Vector3.new]
        9 CALL                             R3 0 1
       10 GETTABLEKS                       R4 R1 K7 ["XVector"]
       12 GETTABLEKS                       R5 R1 K8 ["YVector"]
       14 GETTABLEKS                       R6 R1 K9 ["ZVector"]
       16 CALL                             R2 4 1
       17 GETTABLEKS                       R3 R0 K10 ["_applyJointTransform"]
       19 JUMPIFNOT                        R3 ; [+11]
       20 GETTABLEKS                       R3 R0 K10 ["_applyJointTransform"]
       22 GETTABLEKS                       R4 R0 K0 ["_initialJoint"]
       24 MOVE                             R5 R2
       25 GETTABLEKS                       R6 R0 K11 ["_initialWorldCFrame"]
       27 GETTABLEKS                       R7 R0 K12 ["_initialTPoseAdjustment"]
       29 LOADB                            R8 1
       30 CALL                             R3 5 0
       31 RETURN                           R1 1

PROTO_3:
        0 LOADB                            R1 0
        1 SETTABLEKS                       R1 R0 K0 ["isDragging"]
        3 GETTABLEKS                       R1 R0 K1 ["_initialJoint"]
        5 JUMPIFNOT                        R1 ; [+8]
        6 GETTABLEKS                       R1 R0 K2 ["_hrd"]
        8 JUMPIFNOT                        R1 ; [+5]
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K3 ["addTPoseWaypoint"]
       12 LOADK                            R2 K4 ["Bone Rotate"]
       13 CALL                             R1 1 0
       14 LOADNIL                          R1
       15 SETTABLEKS                       R1 R0 K5 ["_initialTransform"]
       17 LOADNIL                          R1
       18 SETTABLEKS                       R1 R0 K1 ["_initialJoint"]
       20 LOADNIL                          R1
       21 SETTABLEKS                       R1 R0 K6 ["_initialWorldCFrame"]
       23 RETURN                           R0 0

PROTO_4:
        0 LOADK                            R4 K0 [{0.1, 0.1, 0.1}]
        1 LOADK                            R5 K1 [{100, 100, 100}]
        2 RETURN                           R4 2

PROTO_5:
        0 LOADNIL                          R2
        1 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AdaptiveAnimationSupport"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Utils"]
       13 GETTABLEKS                       R2 R2 K8 ["UndoUtils"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Packages"]
       20 GETTABLEKS                       R3 R3 K10 ["AdaptiveAnimationTools"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Src"]
       27 GETTABLEKS                       R4 R4 K7 ["Utils"]
       29 GETTABLEKS                       R4 R4 K11 ["DigitsRigUtils"]
       31 CALL                             R3 1 1
       32 NEWTABLE                         R4 8 0
       34 SETTABLEKS                       R4 R4 K12 ["__index"]
       36 DUPCLOSURE                       R5 K13 [PROTO_0]
       37 CAPTURE                          VAL R4
       38 SETTABLEKS                       R5 R4 K14 ["new"]
       40 DUPCLOSURE                       R5 K15 [PROTO_1]
       41 CAPTURE                          VAL R2
       42 CAPTURE                          VAL R3
       43 SETTABLEKS                       R5 R4 K16 ["beginDrag"]
       45 DUPCLOSURE                       R5 K17 [PROTO_2]
       46 SETTABLEKS                       R5 R4 K18 ["updateDrag"]
       48 DUPCLOSURE                       R5 K19 [PROTO_3]
       49 CAPTURE                          VAL R1
       50 SETTABLEKS                       R5 R4 K20 ["endDrag"]
       52 DUPCLOSURE                       R5 K21 [PROTO_4]
       53 SETTABLEKS                       R5 R4 K22 ["getMinMaxSizes"]
       55 DUPCLOSURE                       R5 K23 [PROTO_5]
       56 SETTABLEKS                       R5 R4 K24 ["render"]
       58 RETURN                           R4 1
