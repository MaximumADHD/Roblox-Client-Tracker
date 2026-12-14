PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["setup"]
        3 MOVE                             R4 R0
        4 MOVE                             R5 R1
        5 CALL                             R3 2 0
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K1 ["enforceTpose"]
        9 MOVE                             R4 R0
       10 MOVE                             R5 R1
       11 CALL                             R3 2 0
       12 NEWTABLE                         R3 0 0
       14 JUMPIFNOT                        R2 ; [+112]
       15 NEWTABLE                         R4 0 2
       17 GETIMPORT                        R7 K5 [Enum.DigitsRigDescriptionSide.Left]
       19 GETIMPORT                        R8 K7 [Enum.DigitsRigDescriptionSide.Right]
       21 SETLIST                          R4 R7 2 [1]
       23 LOADNIL                          R5
       24 LOADNIL                          R6
       25 FORGPREP                         R4
       26 GETIMPORT                        R10 K5 [Enum.DigitsRigDescriptionSide.Left]
       28 JUMPIFNOTEQ                      R8 R10 ; [+4]
       30 GETIMPORT                        R9 K10 [Enum.RigLabel.LeftWrist]
       32 JUMP                             ; [+2]
       33 GETIMPORT                        R9 K12 [Enum.RigLabel.RightWrist]
       35 MOVE                             R12 R9
       36 NAMECALL                         R10 R0 K13 ["GetJoint"]
       38 CALL                             R10 2 1
       39 JUMPIFNOT                        R10 ; [+72]
       40 LOADK                            R14 K14 ["> DigitsRigDescription [Side = %*]"]
       41 GETTABLEKS                       R16 R8 K15 ["Name"]
       43 NAMECALL                         R14 R14 K16 ["format"]
       45 CALL                             R14 2 1
       46 NAMECALL                         R12 R0 K17 ["QueryDescendants"]
       48 CALL                             R12 2 1
       49 GETTABLEN                        R11 R12 1
       50 JUMPIFEQKNIL                     R11 ; [+2]
       52 LOADB                            R12 0 +1
       53 LOADB                            R12 1
       54 JUMPIF                           R11 ; [+18]
       55 GETIMPORT                        R13 K20 [Instance.new]
       57 LOADK                            R14 K21 ["DigitsRigDescription"]
       58 CALL                             R13 1 1
       59 SETTABLEKS                       R8 R13 K22 ["Side"]
       61 SETTABLEKS                       R0 R13 K23 ["Parent"]
       63 GETIMPORT                        R15 K5 [Enum.DigitsRigDescriptionSide.Left]
       65 JUMPIFNOTEQ                      R8 R15 ; [+3]
       67 LOADK                            R14 K24 ["LeftHandDescription"]
       68 JUMP                             ; [+1]
       69 LOADK                            R14 K25 ["RightHandDescription"]
       70 SETTABLEKS                       R14 R13 K15 ["Name"]
       72 MOVE                             R11 R13
       73 GETUPVAL                         R13 2
       74 GETTABLEKS                       R13 R13 K26 ["autoMapHand"]
       76 MOVE                             R14 R11
       77 MOVE                             R15 R0
       78 CALL                             R13 2 0
       79 LOADB                            R13 0
       80 JUMPIFNOT                        R11 ; [+15]
       81 GETUPVAL                         R14 3
       82 GETTABLEKS                       R14 R14 K27 ["handRigLabels"]
       84 LOADNIL                          R15
       85 LOADNIL                          R16
       86 FORGPREP                         R14
       87 MOVE                             R21 R18
       88 NAMECALL                         R19 R11 K13 ["GetJoint"]
       90 CALL                             R19 2 1
       91 JUMPIFNOT                        R19 ; [+2]
       92 LOADB                            R13 1
       93 JUMP                             ; [+2]
       94 FORGLOOP                         R14 2 ; [-8]
       96 JUMPIFNOT                        R12 ; [+6]
       97 JUMPIFNOT                        R11 ; [+5]
       98 JUMPIF                           R13 ; [+4]
       99 NAMECALL                         R14 R11 K28 ["Destroy"]
      101 CALL                             R14 1 0
      102 JUMP                             ; [+9]
      103 JUMPIFNOT                        R11 ; [+8]
      104 JUMPIFNOT                        R13 ; [+7]
      105 FASTCALL2                        TABLE_INSERT R3 R11 ; [+5]
      107 MOVE                             R15 R3
      108 MOVE                             R16 R11
      109 GETIMPORT                        R14 K31 [table.insert]
      111 CALL                             R14 2 0
      112 FORGLOOP                         R4 2 ; [-87]
      114 MOVE                             R4 R3
      115 LOADNIL                          R5
      116 LOADNIL                          R6
      117 FORGPREP                         R4
      118 GETUPVAL                         R9 1
      119 GETTABLEKS                       R9 R9 K32 ["enforceTposeForHand"]
      121 MOVE                             R10 R8
      122 MOVE                             R11 R0
      123 MOVE                             R12 R1
      124 CALL                             R9 3 0
      125 FORGLOOP                         R4 2 ; [-8]
      127 GETUPVAL                         R4 1
      128 GETTABLEKS                       R4 R4 K33 ["sampleTposeAdjustment"]
      130 MOVE                             R5 R0
      131 CALL                             R4 1 0
      132 MOVE                             R4 R3
      133 LOADNIL                          R5
      134 LOADNIL                          R6
      135 FORGPREP                         R4
      136 GETUPVAL                         R9 1
      137 GETTABLEKS                       R9 R9 K34 ["sampleTposeAdjustmentForHand"]
      139 MOVE                             R10 R8
      140 CALL                             R9 1 0
      141 FORGLOOP                         R4 2 ; [-6]
      143 GETUPVAL                         R4 1
      144 GETTABLEKS                       R4 R4 K35 ["clearTransforms"]
      146 MOVE                             R5 R1
      147 CALL                             R4 1 0
      148 GETUPVAL                         R4 1
      149 GETTABLEKS                       R4 R4 K36 ["automaticSize"]
      151 MOVE                             R5 R0
      152 CALL                             R4 1 0
      153 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["clearMapping"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 0
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["clearTposeAdjustment"]
        8 MOVE                             R3 R0
        9 CALL                             R2 1 0
       10 NAMECALL                         R2 R0 K2 ["GetChildren"]
       12 CALL                             R2 1 3
       13 FORGPREP                         R2
       14 LOADK                            R9 K3 ["DigitsRigDescription"]
       15 NAMECALL                         R7 R6 K4 ["IsA"]
       17 CALL                             R7 2 1
       18 JUMPIFNOT                        R7 ; [+5]
       19 GETUPVAL                         R7 0
       20 GETTABLEKS                       R7 R7 K5 ["clearTposeAdjustmentForHand"]
       22 MOVE                             R8 R6
       23 CALL                             R7 1 0
       24 FORGLOOP                         R2 2 ; [-11]
       26 GETUPVAL                         R2 0
       27 GETTABLEKS                       R2 R2 K6 ["clearTransforms"]
       29 MOVE                             R3 R1
       30 CALL                             R2 1 0
       31 GETUPVAL                         R2 0
       32 GETTABLEKS                       R2 R2 K7 ["clearSize"]
       34 MOVE                             R3 R0
       35 CALL                             R2 1 0
       36 GETUPVAL                         R2 0
       37 GETTABLEKS                       R2 R2 K8 ["clearRange"]
       39 MOVE                             R3 R0
       40 CALL                             R2 1 0
       41 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["setup"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["clearMapping"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["enforceTpose"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["enforceTposeForHand"]
        3 MOVE                             R4 R0
        4 MOVE                             R5 R1
        5 MOVE                             R6 R2
        6 CALL                             R3 3 0
        7 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["enforceTposeAllHands"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["sampleTposeAdjustment"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 0
        5 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["sampleTposeAdjustmentForHand"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["clearTposeAdjustment"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 0
        5 NAMECALL                         R2 R0 K1 ["GetChildren"]
        7 CALL                             R2 1 3
        8 FORGPREP                         R2
        9 LOADK                            R9 K2 ["DigitsRigDescription"]
       10 NAMECALL                         R7 R6 K3 ["IsA"]
       12 CALL                             R7 2 1
       13 JUMPIFNOT                        R7 ; [+5]
       14 GETUPVAL                         R7 0
       15 GETTABLEKS                       R7 R7 K4 ["clearTposeAdjustmentForHand"]
       17 MOVE                             R8 R6
       18 CALL                             R7 1 0
       19 FORGLOOP                         R2 2 ; [-11]
       21 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["clearTposeAdjustmentForHand"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["poseAsHrdTposeAdjustment"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["clearTransforms"]
        3 MOVE                             R3 R1
        4 CALL                             R2 1 0
        5 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["automaticSize"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 0
        5 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["clearSize"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 0
        5 RETURN                           R0 0

PROTO_15:
        0 MOVE                             R3 R2
        1 JUMPIF                           R3 ; [+3]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K0 ["handRigLabels"]
        5 GETTABLEKS                       R4 R0 K1 ["Side"]
        7 JUMPIF                           R4 ; [+1]
        8 RETURN                           R0 0
        9 GETIMPORT                        R6 K5 [Enum.DigitsRigDescriptionSide.Left]
       11 JUMPIFNOTEQ                      R4 R6 ; [+4]
       13 GETIMPORT                        R5 K8 [Enum.RigLabel.LeftWrist]
       15 JUMP                             ; [+2]
       16 GETIMPORT                        R5 K10 [Enum.RigLabel.RightWrist]
       18 MOVE                             R8 R5
       19 NAMECALL                         R6 R1 K11 ["GetJoint"]
       21 CALL                             R6 2 1
       22 JUMPIF                           R6 ; [+1]
       23 RETURN                           R0 0
       24 GETUPVAL                         R7 1
       25 GETTABLEKS                       R7 R7 K12 ["setupHand"]
       27 MOVE                             R8 R0
       28 MOVE                             R9 R6
       29 MOVE                             R10 R4
       30 MOVE                             R11 R3
       31 CALL                             R7 4 0
       32 RETURN                           R0 0

PROTO_16:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["bodyRigLabels"]
        5 MOVE                             R2 R1
        6 LOADNIL                          R3
        7 LOADNIL                          R4
        8 FORGPREP                         R2
        9 GETUPVAL                         R8 1
       10 GETTABLEKS                       R8 R8 K1 ["parentRigLabel"]
       12 GETTABLE                         R7 R8 R6
       13 JUMPIFEQKNIL                     R7 ; [+14]
       15 GETTABLE                         R8 R0 R7
       16 JUMPIFNOTEQKNIL                  R8 ; [+4]
       18 NEWTABLE                         R8 0 0
       20 SETTABLE                         R8 R0 R7
       21 FASTCALL2                        TABLE_INSERT R8 R6 ; [+5]
       23 MOVE                             R10 R8
       24 MOVE                             R11 R6
       25 GETIMPORT                        R9 K4 [table.insert]
       27 CALL                             R9 2 0
       28 FORGLOOP                         R2 2 ; [-20]
       30 RETURN                           R0 1

PROTO_17:
        0 NEWTABLE                         R1 0 0
        2 NEWTABLE                         R2 0 0
        4 NAMECALL                         R3 R0 K0 ["GetDescendants"]
        6 CALL                             R3 1 3
        7 FORGPREP                         R3
        8 LOADK                            R10 K1 ["Motor6D"]
        9 NAMECALL                         R8 R7 K2 ["IsA"]
       11 CALL                             R8 2 1
       12 JUMPIF                           R8 ; [+10]
       13 LOADK                            R10 K3 ["Bone"]
       14 NAMECALL                         R8 R7 K2 ["IsA"]
       16 CALL                             R8 2 1
       17 JUMPIF                           R8 ; [+5]
       18 LOADK                            R10 K4 ["AnimationConstraint"]
       19 NAMECALL                         R8 R7 K2 ["IsA"]
       21 CALL                             R8 2 1
       22 JUMPIFNOT                        R8 ; [+7]
       23 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       25 MOVE                             R9 R2
       26 MOVE                             R10 R7
       27 GETIMPORT                        R8 K7 [table.insert]
       29 CALL                             R8 2 0
       30 FORGLOOP                         R3 2 ; [-23]
       32 MOVE                             R3 R2
       33 LOADNIL                          R4
       34 LOADNIL                          R5
       35 FORGPREP                         R3
       36 DUPTABLE                         R8 K10 [{"joint", "children"}]
       37 SETTABLEKS                       R7 R8 K8 ["joint"]
       39 NEWTABLE                         R9 0 0
       41 SETTABLEKS                       R9 R8 K9 ["children"]
       43 SETTABLE                         R8 R1 R7
       44 FORGLOOP                         R3 2 ; [-9]
       46 NEWTABLE                         R3 0 0
       48 MOVE                             R4 R2
       49 LOADNIL                          R5
       50 LOADNIL                          R6
       51 FORGPREP                         R4
       52 GETUPVAL                         R9 0
       53 GETTABLEKS                       R9 R9 K11 ["getJointParent"]
       55 GETTABLE                         R10 R1 R8
       56 GETTABLEKS                       R10 R10 K8 ["joint"]
       58 CALL                             R9 1 1
       59 JUMPIFNOT                        R9 ; [+13]
       60 GETTABLE                         R10 R1 R9
       61 JUMPIFNOT                        R10 ; [+11]
       62 GETTABLE                         R10 R1 R9
       63 GETTABLE                         R11 R1 R8
       64 GETTABLEKS                       R13 R10 K9 ["children"]
       66 FASTCALL2                        TABLE_INSERT R13 R11 ; [+4]
       68 MOVE                             R14 R11
       69 GETIMPORT                        R12 K7 [table.insert]
       71 CALL                             R12 2 0
       72 JUMP                             ; [+7]
       73 GETTABLE                         R12 R1 R8
       74 FASTCALL2                        TABLE_INSERT R3 R12 ; [+4]
       76 MOVE                             R11 R3
       77 GETIMPORT                        R10 K7 [table.insert]
       79 CALL                             R10 2 0
       80 FORGLOOP                         R4 2 ; [-29]
       82 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Automapper"]
        7 CALL                             R0 1 1
        8 GETIMPORT                        R1 K1 [require]
       10 GETIMPORT                        R2 K3 [script]
       12 GETTABLEKS                       R2 R2 K5 ["HandAutomapper"]
       14 CALL                             R1 1 1
       15 GETIMPORT                        R2 K1 [require]
       17 GETIMPORT                        R3 K3 [script]
       19 GETTABLEKS                       R3 R3 K6 ["HrdTools"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K1 [require]
       24 GETIMPORT                        R4 K3 [script]
       26 GETTABLEKS                       R4 R4 K7 ["SymmetryUtils"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K1 [require]
       31 GETIMPORT                        R5 K3 [script]
       33 GETTABLEKS                       R5 R5 K8 ["TransformUtils"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K1 [require]
       38 GETIMPORT                        R6 K3 [script]
       40 GETTABLEKS                       R6 R6 K9 ["Types"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K1 [require]
       45 GETIMPORT                        R7 K3 [script]
       47 GETTABLEKS                       R7 R7 K10 ["Utils"]
       49 CALL                             R6 1 1
       50 NEWTABLE                         R7 64 0
       52 DUPCLOSURE                       R8 K11 [PROTO_0]
       53 CAPTURE                          VAL R0
       54 CAPTURE                          VAL R2
       55 CAPTURE                          VAL R7
       56 CAPTURE                          VAL R6
       57 SETTABLEKS                       R8 R7 K12 ["autoAll"]
       59 DUPCLOSURE                       R8 K13 [PROTO_1]
       60 CAPTURE                          VAL R2
       61 SETTABLEKS                       R8 R7 K14 ["clearAll"]
       63 DUPCLOSURE                       R8 K15 [PROTO_2]
       64 CAPTURE                          VAL R0
       65 SETTABLEKS                       R8 R7 K16 ["autoMap"]
       67 DUPCLOSURE                       R8 K17 [PROTO_3]
       68 CAPTURE                          VAL R2
       69 SETTABLEKS                       R8 R7 K18 ["clearMapping"]
       71 DUPCLOSURE                       R8 K19 [PROTO_4]
       72 CAPTURE                          VAL R2
       73 SETTABLEKS                       R8 R7 K20 ["enforceTpose"]
       75 DUPCLOSURE                       R8 K21 [PROTO_5]
       76 CAPTURE                          VAL R2
       77 SETTABLEKS                       R8 R7 K22 ["enforceTposeForHand"]
       79 DUPCLOSURE                       R8 K23 [PROTO_6]
       80 CAPTURE                          VAL R2
       81 SETTABLEKS                       R8 R7 K24 ["enforceTposeAllHands"]
       83 DUPCLOSURE                       R8 K25 [PROTO_7]
       84 CAPTURE                          VAL R2
       85 SETTABLEKS                       R8 R7 K26 ["sampleTposeAdjustment"]
       87 DUPCLOSURE                       R8 K27 [PROTO_8]
       88 CAPTURE                          VAL R2
       89 SETTABLEKS                       R8 R7 K28 ["sampleTposeAdjustmentForHand"]
       91 DUPCLOSURE                       R8 K29 [PROTO_9]
       92 CAPTURE                          VAL R2
       93 SETTABLEKS                       R8 R7 K30 ["clearTposeAdjustment"]
       95 DUPCLOSURE                       R8 K31 [PROTO_10]
       96 CAPTURE                          VAL R2
       97 SETTABLEKS                       R8 R7 K32 ["clearTposeAdjustmentForHand"]
       99 DUPCLOSURE                       R8 K33 [PROTO_11]
      100 CAPTURE                          VAL R2
      101 SETTABLEKS                       R8 R7 K34 ["applyTposeAdjustment"]
      103 DUPCLOSURE                       R8 K35 [PROTO_12]
      104 CAPTURE                          VAL R2
      105 SETTABLEKS                       R8 R7 K36 ["clearTransforms"]
      107 DUPCLOSURE                       R8 K37 [PROTO_13]
      108 CAPTURE                          VAL R2
      109 SETTABLEKS                       R8 R7 K38 ["autoSize"]
      111 DUPCLOSURE                       R8 K39 [PROTO_14]
      112 CAPTURE                          VAL R2
      113 SETTABLEKS                       R8 R7 K40 ["clearSize"]
      115 GETTABLEKS                       R8 R6 K41 ["getJointParent"]
      117 SETTABLEKS                       R8 R7 K41 ["getJointParent"]
      119 GETTABLEKS                       R8 R6 K42 ["getJointPosition"]
      121 SETTABLEKS                       R8 R7 K42 ["getJointPosition"]
      123 GETTABLEKS                       R8 R6 K43 ["getJointRotation"]
      125 SETTABLEKS                       R8 R7 K43 ["getJointRotation"]
      127 GETTABLEKS                       R8 R6 K44 ["setJointRotation"]
      129 SETTABLEKS                       R8 R7 K44 ["setJointRotation"]
      131 GETTABLEKS                       R8 R6 K45 ["getGlobalCoordinateFrame"]
      133 SETTABLEKS                       R8 R7 K45 ["getGlobalCoordinateFrame"]
      135 GETTABLEKS                       R8 R6 K46 ["setGlobalCoordinateFrame"]
      137 SETTABLEKS                       R8 R7 K46 ["setGlobalCoordinateFrame"]
      139 GETTABLEKS                       R8 R6 K47 ["getJointTransform"]
      141 SETTABLEKS                       R8 R7 K47 ["getJointTransform"]
      143 GETTABLEKS                       R8 R6 K48 ["setJointTransform"]
      145 SETTABLEKS                       R8 R7 K48 ["setJointTransform"]
      147 GETTABLEKS                       R8 R6 K49 ["getRigLabelForJoint"]
      149 SETTABLEKS                       R8 R7 K49 ["getRigLabelForJoint"]
      151 GETTABLEKS                       R8 R6 K50 ["isValidTJoint"]
      153 SETTABLEKS                       R8 R7 K50 ["isValidTJoint"]
      155 GETTABLEKS                       R8 R6 K51 ["bodyRigLabels"]
      157 SETTABLEKS                       R8 R7 K51 ["bodyRigLabels"]
      159 GETTABLEKS                       R8 R6 K52 ["handRigLabels"]
      161 SETTABLEKS                       R8 R7 K52 ["handRigLabels"]
      163 GETTABLEKS                       R8 R0 K53 ["symmetryCounterparts"]
      165 SETTABLEKS                       R8 R7 K53 ["symmetryCounterparts"]
      167 SETTABLEKS                       R1 R7 K5 ["HandAutomapper"]
      169 SETTABLEKS                       R3 R7 K7 ["SymmetryUtils"]
      171 SETTABLEKS                       R4 R7 K8 ["TransformUtils"]
      173 DUPCLOSURE                       R8 K54 [PROTO_15]
      174 CAPTURE                          VAL R6
      175 CAPTURE                          VAL R1
      176 SETTABLEKS                       R8 R7 K55 ["autoMapHand"]
      178 DUPCLOSURE                       R8 K56 [PROTO_16]
      179 CAPTURE                          VAL R6
      180 CAPTURE                          VAL R0
      181 SETTABLEKS                       R8 R7 K57 ["getChildrenByParent"]
      183 DUPCLOSURE                       R8 K58 [PROTO_17]
      184 CAPTURE                          VAL R7
      185 SETTABLEKS                       R8 R7 K59 ["buildSkeleton"]
      187 RETURN                           R7 1
