PROTO_0:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+2]
        2 NEWTABLE                         R1 0 0
        4 GETIMPORT                        R2 K2 [Instance.new]
        6 LOADK                            R3 K3 ["FloatCurve"]
        7 CALL                             R2 1 1
        8 GETTABLEKS                       R4 R1 K5 ["Name"]
       10 ORK                              R3 R4 K4 ["TestFloatCurve"]
       11 SETTABLEKS                       R3 R2 K5 ["Name"]
       13 NEWTABLE                         R3 0 3
       15 GETIMPORT                        R6 K7 [FloatCurveKey.new]
       17 LOADN                            R7 0
       18 LOADN                            R8 0
       19 GETIMPORT                        R9 K11 [Enum.KeyInterpolationMode.Cubic]
       21 CALL                             R6 3 1
       22 GETIMPORT                        R7 K7 [FloatCurveKey.new]
       24 LOADN                            R8 1
       25 LOADN                            R9 1
       26 GETIMPORT                        R10 K11 [Enum.KeyInterpolationMode.Cubic]
       28 CALL                             R7 3 1
       29 GETIMPORT                        R8 K7 [FloatCurveKey.new]
       31 LOADN                            R9 2
       32 LOADN                            R10 0
       33 GETIMPORT                        R11 K11 [Enum.KeyInterpolationMode.Cubic]
       35 CALL                             R8 3 -1
       36 SETLIST                          R3 R6 -1 [1]
       38 LOADNIL                          R4
       39 LOADNIL                          R5
       40 FORGPREP                         R3
       41 MOVE                             R10 R7
       42 NAMECALL                         R8 R2 K12 ["InsertKey"]
       44 CALL                             R8 2 0
       45 FORGLOOP                         R3 2 ; [-5]
       47 GETTABLEKS                       R3 R1 K13 ["Parent"]
       49 SETTABLEKS                       R3 R2 K13 ["Parent"]
       51 RETURN                           R2 1

PROTO_1:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["KeyframeSequence"]
        3 CALL                             R1 1 1
        4 GETIMPORT                        R2 K2 [Instance.new]
        6 LOADK                            R3 K4 ["Keyframe"]
        7 CALL                             R2 1 1
        8 SETTABLEKS                       R0 R2 K5 ["Time"]
       10 SETTABLEKS                       R1 R2 K6 ["Parent"]
       12 RETURN                           R1 1

PROTO_2:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["RotationCurve"]
        3 CALL                             R0 1 1
        4 LOADK                            R1 K4 ["Rotation"]
        5 SETTABLEKS                       R1 R0 K5 ["Name"]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K6 ["makeFloatCurve"]
       10 DUPTABLE                         R2 K9 [{["Name"] = "X", ["Parent"]}]
       11 SETTABLEKS                       R0 R2 K8 ["Parent"]
       13 CALL                             R1 1 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K6 ["makeFloatCurve"]
       17 DUPTABLE                         R2 K11 [{["Name"] = "Y", ["Parent"]}]
       18 SETTABLEKS                       R0 R2 K8 ["Parent"]
       20 CALL                             R1 1 0
       21 GETUPVAL                         R1 0
       22 GETTABLEKS                       R1 R1 K6 ["makeFloatCurve"]
       24 DUPTABLE                         R2 K13 [{["Name"] = "Z", ["Parent"]}]
       25 SETTABLEKS                       R0 R2 K8 ["Parent"]
       27 CALL                             R1 1 0
       28 RETURN                           R0 1

PROTO_3:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["Vector3Curve"]
        3 CALL                             R0 1 1
        4 LOADK                            R1 K4 ["Position"]
        5 SETTABLEKS                       R1 R0 K5 ["Name"]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K6 ["makeFloatCurve"]
       10 DUPTABLE                         R2 K9 [{["Name"] = "X", ["Parent"]}]
       11 SETTABLEKS                       R0 R2 K8 ["Parent"]
       13 CALL                             R1 1 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K6 ["makeFloatCurve"]
       17 DUPTABLE                         R2 K11 [{["Name"] = "Y", ["Parent"]}]
       18 SETTABLEKS                       R0 R2 K8 ["Parent"]
       20 CALL                             R1 1 0
       21 GETUPVAL                         R1 0
       22 GETTABLEKS                       R1 R1 K6 ["makeFloatCurve"]
       24 DUPTABLE                         R2 K13 [{["Name"] = "Z", ["Parent"]}]
       25 SETTABLEKS                       R0 R2 K8 ["Parent"]
       27 CALL                             R1 1 0
       28 RETURN                           R0 1

PROTO_4:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["CurveAnimation"]
        3 CALL                             R0 1 1
        4 LOADK                            R1 K4 ["TestCurveAnimation"]
        5 SETTABLEKS                       R1 R0 K5 ["Name"]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K6 ["makeRotationCurve"]
       10 CALL                             R1 0 1
       11 SETTABLEKS                       R0 R1 K7 ["Parent"]
       13 GETUPVAL                         R2 0
       14 GETTABLEKS                       R2 R2 K8 ["makePositionCurve"]
       16 CALL                             R2 0 1
       17 SETTABLEKS                       R0 R2 K7 ["Parent"]
       19 RETURN                           R0 1

PROTO_5:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["KeyframeSequence"]
        3 CALL                             R1 1 1
        4 MOVE                             R2 R0
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 GETIMPORT                        R7 K2 [Instance.new]
       10 LOADK                            R8 K4 ["Keyframe"]
       11 CALL                             R7 1 1
       12 GETTABLEKS                       R8 R6 K5 ["time"]
       14 SETTABLEKS                       R8 R7 K6 ["Time"]
       16 GETIMPORT                        R8 K2 [Instance.new]
       18 LOADK                            R9 K7 ["Pose"]
       19 CALL                             R8 1 1
       20 LOADK                            R9 K8 ["HumanoidRootPart"]
       21 SETTABLEKS                       R9 R8 K9 ["Name"]
       23 GETIMPORT                        R9 K2 [Instance.new]
       25 LOADK                            R10 K7 ["Pose"]
       26 CALL                             R9 1 1
       27 LOADK                            R10 K10 ["LowerTorso"]
       28 SETTABLEKS                       R10 R9 K9 ["Name"]
       30 GETIMPORT                        R10 K12 [CFrame.new]
       32 LOADN                            R11 0
       33 GETTABLEKS                       R12 R6 K13 ["height"]
       35 LOADN                            R13 0
       36 CALL                             R10 3 1
       37 SETTABLEKS                       R10 R9 K11 ["CFrame"]
       39 GETIMPORT                        R10 K17 [Enum.PoseEasingStyle.Linear]
       41 SETTABLEKS                       R10 R9 K18 ["EasingStyle"]
       43 SETTABLEKS                       R8 R9 K19 ["Parent"]
       45 SETTABLEKS                       R7 R8 K19 ["Parent"]
       47 SETTABLEKS                       R1 R7 K19 ["Parent"]
       49 FORGLOOP                         R2 2 ; [-42]
       51 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TestAssets"]
        3 GETTABLEKS                       R0 R0 K1 ["AttackAnimationCurve"]
        5 NAMECALL                         R0 R0 K2 ["Clone"]
        7 CALL                             R0 1 1
        8 RETURN                           R0 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["Destroy"]
        3 CALL                             R1 1 0
        4 GETUPVAL                         R1 1
        5 NAMECALL                         R1 R1 K0 ["Destroy"]
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TestAssets"]
        3 GETTABLEKS                       R0 R0 K1 ["TestRig"]
        5 NAMECALL                         R0 R0 K2 ["Clone"]
        7 CALL                             R0 1 1
        8 GETTABLEKS                       R1 R0 K3 ["HumanoidRootPart"]
       10 LOADB                            R2 1
       11 SETTABLEKS                       R2 R1 K4 ["Anchored"]
       13 GETTABLEKS                       R1 R0 K5 ["Humanoid"]
       15 GETUPVAL                         R2 1
       16 GETTABLEKS                       R2 R2 K6 ["getOrCreateAnimSavesFolder"]
       18 MOVE                             R3 R0
       19 CALL                             R2 1 1
       20 GETUPVAL                         R3 2
       21 GETTABLEKS                       R3 R3 K7 ["mockAttackCurveAnimation"]
       23 CALL                             R3 0 1
       24 SETTABLEKS                       R2 R3 K8 ["Parent"]
       26 GETUPVAL                         R4 3
       27 SETTABLEKS                       R4 R0 K8 ["Parent"]
       29 DUPTABLE                         R4 K13 [{"character", "humanoid", "curveAnimation", "destroy"}]
       30 SETTABLEKS                       R0 R4 K9 ["character"]
       32 SETTABLEKS                       R1 R4 K10 ["humanoid"]
       34 SETTABLEKS                       R3 R4 K11 ["curveAnimation"]
       36 NEWCLOSURE                       R5 P0
       37 CAPTURE                          VAL R0
       38 CAPTURE                          VAL R2
       39 SETTABLEKS                       R5 R4 K12 ["destroy"]
       41 RETURN                           R4 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETTABLEKS                       R5 R4 K0 ["Length"]
        6 LOADN                            R6 0
        7 JUMPIFNOTLE                      R5 R6 ; [+3]
        9 LOADB                            R5 0
       10 RETURN                           R5 1
       11 FORGLOOP                         R0 2 ; [-8]
       13 LOADB                            R0 1
       14 RETURN                           R0 1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["mockAnimSavesCharacter"]
        3 CALL                             R1 0 1
        4 GETTABLEKS                       R3 R1 K1 ["humanoid"]
        6 LOADK                            R5 K2 ["Animator"]
        7 NAMECALL                         R3 R3 K3 ["FindFirstChildWhichIsA"]
        9 CALL                             R3 2 1
       10 FASTCALL2K                       ASSERT R3 K4 ; [+4]
       12 LOADK                            R4 K4 ["TestRig has no Animator"]
       13 GETIMPORT                        R2 K6 [assert]
       15 CALL                             R2 2 1
       16 NEWTABLE                         R3 0 0
       18 MOVE                             R4 R0
       19 LOADNIL                          R5
       20 LOADNIL                          R6
       21 FORGPREP                         R4
       22 GETIMPORT                        R9 K9 [Instance.new]
       24 LOADK                            R10 K10 ["Animation"]
       25 CALL                             R9 1 1
       26 GETUPVAL                         R10 1
       27 MOVE                             R12 R8
       28 NAMECALL                         R10 R10 K11 ["RegisterAnimationClip"]
       30 CALL                             R10 2 1
       31 SETTABLEKS                       R10 R9 K12 ["AnimationId"]
       33 MOVE                             R11 R3
       34 MOVE                             R14 R9
       35 NAMECALL                         R12 R2 K13 ["LoadAnimation"]
       37 CALL                             R12 2 -1
       38 FASTCALL                         TABLE_INSERT ; [+2]
       39 GETIMPORT                        R10 K16 [table.insert]
       41 CALL                             R10 -1 0
       42 NAMECALL                         R10 R9 K17 ["Destroy"]
       44 CALL                             R10 1 0
       45 FORGLOOP                         R4 2 ; [-24]
       47 NEWCLOSURE                       R4 P0
       48 CAPTURE                          VAL R3
       49 LOADN                            R7 1
       50 LOADN                            R5 30
       51 LOADN                            R6 1
       52 FORNPREP                         R5
       53 MOVE                             R9 R3
       54 LOADNIL                          R10
       55 LOADNIL                          R11
       56 FORGPREP                         R9
       57 GETTABLEKS                       R14 R13 K18 ["Length"]
       59 LOADN                            R15 0
       60 JUMPIFNOTLE                      R14 R15 ; [+3]
       62 LOADB                            R8 0
       63 JUMP                             ; [+3]
       64 FORGLOOP                         R9 2 ; [-8]
       66 LOADB                            R8 1
       67 JUMPIF                           R8 ; [+7]
       68 GETUPVAL                         R8 2
       69 GETTABLEKS                       R8 R8 K19 ["Heartbeat"]
       71 NAMECALL                         R8 R8 K20 ["Wait"]
       73 CALL                             R8 1 0
       74 FORNLOOP                         R5
       75 MOVE                             R6 R3
       76 LOADNIL                          R7
       77 LOADNIL                          R8
       78 FORGPREP                         R6
       79 GETTABLEKS                       R11 R10 K18 ["Length"]
       81 LOADN                            R12 0
       82 JUMPIFNOTLE                      R11 R12 ; [+3]
       84 LOADB                            R5 0
       85 JUMP                             ; [+3]
       86 FORGLOOP                         R6 2 ; [-8]
       88 LOADB                            R5 1
       89 NAMECALL                         R6 R1 K21 ["destroy"]
       91 CALL                             R6 1 0
       92 LOADK                            R8 K22 ["Clips didn't load within %* frames"]
       93 LOADN                            R10 30
       94 NAMECALL                         R8 R8 K23 ["format"]
       96 CALL                             R8 2 1
       97 FASTCALL2                        ASSERT R5 R8 ; [+4]
       99 MOVE                             R7 R5
      100 GETIMPORT                        R6 K6 [assert]
      102 CALL                             R6 2 0
      103 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["AnimationClipProvider"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K5 [game]
       15 LOADK                            R4 K8 ["RunService"]
       16 NAMECALL                         R2 R2 K7 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K5 [game]
       21 LOADK                            R5 K9 ["ServerStorage"]
       22 NAMECALL                         R3 R3 K7 ["GetService"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K5 [game]
       27 LOADK                            R6 K10 ["Workspace"]
       28 NAMECALL                         R4 R4 K7 ["GetService"]
       30 CALL                             R4 2 1
       31 GETIMPORT                        R5 K12 [require]
       33 GETTABLEKS                       R6 R0 K13 ["Util"]
       35 GETTABLEKS                       R6 R6 K14 ["Rig"]
       37 GETTABLEKS                       R6 R6 K15 ["AnimationRigDataUtils"]
       39 CALL                             R5 1 1
       40 NEWTABLE                         R6 16 0
       42 DUPCLOSURE                       R7 K16 [PROTO_0]
       43 SETTABLEKS                       R7 R6 K17 ["makeFloatCurve"]
       45 DUPCLOSURE                       R7 K18 [PROTO_1]
       46 SETTABLEKS                       R7 R6 K19 ["makeKeyframeSequence"]
       48 DUPCLOSURE                       R7 K20 [PROTO_2]
       49 CAPTURE                          VAL R6
       50 SETTABLEKS                       R7 R6 K21 ["makeRotationCurve"]
       52 DUPCLOSURE                       R7 K22 [PROTO_3]
       53 CAPTURE                          VAL R6
       54 SETTABLEKS                       R7 R6 K23 ["makePositionCurve"]
       56 DUPCLOSURE                       R7 K24 [PROTO_4]
       57 CAPTURE                          VAL R6
       58 SETTABLEKS                       R7 R6 K25 ["makeCurveAnimationWithRotationAndPositionCurve"]
       60 DUPCLOSURE                       R7 K26 [PROTO_5]
       61 SETTABLEKS                       R7 R6 K27 ["makeLowerTorsoKeyframeSequence"]
       63 DUPCLOSURE                       R7 K28 [PROTO_6]
       64 CAPTURE                          VAL R3
       65 SETTABLEKS                       R7 R6 K29 ["mockAttackCurveAnimation"]
       67 DUPCLOSURE                       R7 K30 [PROTO_8]
       68 CAPTURE                          VAL R3
       69 CAPTURE                          VAL R5
       70 CAPTURE                          VAL R6
       71 CAPTURE                          VAL R4
       72 SETTABLEKS                       R7 R6 K31 ["mockAnimSavesCharacter"]
       74 DUPCLOSURE                       R7 K32 [PROTO_10]
       75 CAPTURE                          VAL R6
       76 CAPTURE                          VAL R1
       77 CAPTURE                          VAL R2
       78 SETTABLEKS                       R7 R6 K33 ["preloadClipsAsync"]
       80 RETURN                           R6 1
