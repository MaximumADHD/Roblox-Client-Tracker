PROTO_0:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["table"] ; [+11]
        7 LENGTH                           R1 R0
        8 JUMPIFNOTEQKN                    R1 K3 [1] ; [+8]
       10 GETTABLEN                        R2 R0 1
       11 FASTCALL1                        TYPEOF R2 ; [+2]
       12 GETIMPORT                        R1 K1 [typeof]
       14 CALL                             R1 1 1
       15 JUMPIFEQKS                       R1 K4 ["Instance"] ; [+3]
       17 LOADNIL                          R1
       18 RETURN                           R1 1
       19 GETTABLEN                        R1 R0 1
       20 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 SETTABLE                         R1 R0 R6
        5 FORGLOOP                         R2 2 ; [-2]
        7 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["UGCBundleTypes"]
        3 GETTABLEKS                       R2 R2 K1 ["Body"]
        5 JUMPIFEQ                         R0 R2 ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["supportsAssetType"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 JUMPIFNOT                        R2 ; [+24]
        6 FASTCALL1                        TYPEOF R1 ; [+3]
        7 MOVE                             R5 R1
        8 GETIMPORT                        R4 K2 [typeof]
       10 CALL                             R4 1 1
       11 JUMPIFNOTEQKS                    R4 K3 ["table"] ; [+11]
       13 LENGTH                           R4 R1
       14 JUMPIFNOTEQKN                    R4 K4 [1] ; [+8]
       16 GETTABLEN                        R5 R1 1
       17 FASTCALL1                        TYPEOF R5 ; [+2]
       18 GETIMPORT                        R4 K2 [typeof]
       20 CALL                             R4 1 1
       21 JUMPIFEQKS                       R4 K5 ["Instance"] ; [+3]
       23 LOADNIL                          R3
       24 JUMP                             ; [+1]
       25 GETTABLEN                        R3 R1 1
       26 JUMPIFNOTEQKNIL                  R3 ; [+2]
       28 LOADB                            R2 0 +1
       29 LOADB                            R2 1
       30 RETURN                           R2 1

PROTO_4:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+11]
        7 LENGTH                           R2 R0
        8 JUMPIFNOTEQKN                    R2 K3 [1] ; [+8]
       10 GETTABLEN                        R3 R0 1
       11 FASTCALL1                        TYPEOF R3 ; [+2]
       12 GETIMPORT                        R2 K1 [typeof]
       14 CALL                             R2 1 1
       15 JUMPIFEQKS                       R2 K4 ["Instance"] ; [+3]
       17 LOADNIL                          R1
       18 JUMP                             ; [+1]
       19 GETTABLEN                        R1 R0 1
       20 JUMPIF                           R1 ; [+2]
       21 LOADNIL                          R2
       22 RETURN                           R2 1
       23 LOADK                            R4 K5 ["BodyColors"]
       24 NAMECALL                         R2 R1 K6 ["FindFirstChildWhichIsA"]
       26 CALL                             R2 2 1
       27 JUMPIFNOT                        R2 ; [+3]
       28 GETTABLEKS                       R3 R2 K7 ["HeadColor3"]
       30 RETURN                           R3 1
       31 LOADNIL                          R3
       32 RETURN                           R3 1

PROTO_5:
        0 LOADB                            R3 0
        1 JUMPIFNOTEQKNIL                  R2 ; [+17]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K0 ["canApply"]
        6 MOVE                             R4 R0
        7 MOVE                             R5 R1
        8 CALL                             R3 2 1
        9 JUMPIFNOT                        R3 ; [+9]
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K1 ["getStudioColor"]
       13 MOVE                             R5 R1
       14 CALL                             R4 1 1
       15 JUMPIFEQKNIL                     R4 ; [+2]
       17 LOADB                            R3 0 +1
       18 LOADB                            R3 1
       19 RETURN                           R3 1

PROTO_6:
        0 NAMECALL                         R2 R0 K0 ["GetDescendants"]
        2 CALL                             R2 1 1
        3 FASTCALL2                        TABLE_INSERT R2 R0 ; [+5]
        5 MOVE                             R4 R2
        6 MOVE                             R5 R0
        7 GETIMPORT                        R3 K3 [table.insert]
        9 CALL                             R3 2 0
       10 MOVE                             R3 R2
       11 LOADNIL                          R4
       12 LOADNIL                          R5
       13 FORGPREP                         R3
       14 LOADK                            R10 K4 ["BasePart"]
       15 NAMECALL                         R8 R7 K5 ["IsA"]
       17 CALL                             R8 2 1
       18 JUMPIFNOT                        R8 ; [+8]
       19 GETUPVAL                         R9 0
       20 GETTABLEKS                       R10 R7 K6 ["Name"]
       22 GETTABLE                         R8 R9 R10
       23 JUMPIFNOT                        R8 ; [+3]
       24 SETTABLEKS                       R1 R7 K7 ["Color"]
       26 JUMP                             ; [+12]
       27 LOADK                            R10 K8 ["BodyColors"]
       28 NAMECALL                         R8 R7 K5 ["IsA"]
       30 CALL                             R8 2 1
       31 JUMPIFNOT                        R8 ; [+7]
       32 GETUPVAL                         R8 1
       33 LOADNIL                          R9
       34 LOADNIL                          R10
       35 FORGPREP                         R8
       36 SETTABLE                         R1 R7 R12
       37 FORGLOOP                         R8 2 ; [-2]
       39 FORGLOOP                         R3 2 ; [-26]
       41 RETURN                           R0 0

PROTO_7:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K1 [typeof]
        4 CALL                             R3 1 1
        5 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+11]
        7 LENGTH                           R3 R0
        8 JUMPIFNOTEQKN                    R3 K3 [1] ; [+8]
       10 GETTABLEN                        R4 R0 1
       11 FASTCALL1                        TYPEOF R4 ; [+2]
       12 GETIMPORT                        R3 K1 [typeof]
       14 CALL                             R3 1 1
       15 JUMPIFEQKS                       R3 K4 ["Instance"] ; [+3]
       17 LOADNIL                          R2
       18 JUMP                             ; [+1]
       19 GETTABLEN                        R2 R0 1
       20 JUMPIFNOT                        R2 ; [+1]
       21 JUMPIF                           R1 ; [+1]
       22 RETURN                           R0 1
       23 NAMECALL                         R3 R2 K5 ["Clone"]
       25 CALL                             R3 1 1
       26 GETUPVAL                         R4 0
       27 GETTABLEKS                       R4 R4 K6 ["applyToBodyParts"]
       29 MOVE                             R5 R3
       30 MOVE                             R6 R1
       31 CALL                             R4 2 0
       32 LOADK                            R6 K7 ["BodyColors"]
       33 NAMECALL                         R4 R3 K8 ["FindFirstChildWhichIsA"]
       35 CALL                             R4 2 1
       36 JUMPIF                           R4 ; [+7]
       37 GETIMPORT                        R5 K10 [Instance.new]
       39 LOADK                            R6 K7 ["BodyColors"]
       40 CALL                             R5 1 1
       41 MOVE                             R4 R5
       42 SETTABLEKS                       R3 R4 K11 ["Parent"]
       44 GETUPVAL                         R6 1
       45 LOADNIL                          R7
       46 LOADNIL                          R8
       47 FORGPREP                         R6
       48 SETTABLE                         R1 R4 R10
       49 FORGLOOP                         R6 2 ; [-2]
       51 NEWTABLE                         R5 0 1
       53 MOVE                             R6 R3
       54 SETLIST                          R5 R6 1 [1]
       56 RETURN                           R5 1

PROTO_8:
        0 LOADK                            R3 K0 ["BodyColors"]
        1 NAMECALL                         R1 R0 K1 ["FindFirstChildWhichIsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+1]
        5 RETURN                           R0 1
        6 NAMECALL                         R1 R0 K2 ["Clone"]
        8 CALL                             R1 1 1
        9 GETIMPORT                        R2 K5 [Instance.new]
       11 LOADK                            R3 K0 ["BodyColors"]
       12 CALL                             R2 1 1
       13 SETTABLEKS                       R1 R2 K6 ["Parent"]
       15 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETIMPORT                        R1 K4 [require]
        7 GETTABLEKS                       R2 R0 K5 ["AssetConfigConstants"]
        9 CALL                             R1 1 1
       10 NEWTABLE                         R2 8 0
       12 NEWTABLE                         R3 0 6
       14 LOADK                            R4 K6 ["HeadColor3"]
       15 LOADK                            R5 K7 ["TorsoColor3"]
       16 LOADK                            R6 K8 ["LeftArmColor3"]
       17 LOADK                            R7 K9 ["RightArmColor3"]
       18 LOADK                            R8 K10 ["LeftLegColor3"]
       19 LOADK                            R9 K11 ["RightLegColor3"]
       20 SETLIST                          R3 R4 6 [1]
       22 DUPTABLE                         R4 K28 [{["Head"] = True, ["UpperTorso"] = True, ["LowerTorso"] = True, ["LeftUpperArm"] = True, ["LeftLowerArm"] = True, ["LeftHand"] = True, ["RightUpperArm"] = True, ["RightLowerArm"] = True, ["RightHand"] = True, ["LeftUpperLeg"] = True, ["LeftLowerLeg"] = True, ["LeftFoot"] = True, ["RightUpperLeg"] = True, ["RightLowerLeg"] = True, ["RightFoot"] = True}]
       23 DUPCLOSURE                       R5 K29 [PROTO_0]
       24 DUPCLOSURE                       R6 K30 [PROTO_1]
       25 CAPTURE                          VAL R3
       26 DUPCLOSURE                       R7 K31 [PROTO_2]
       27 CAPTURE                          VAL R1
       28 SETTABLEKS                       R7 R2 K32 ["supportsAssetType"]
       30 DUPCLOSURE                       R7 K33 [PROTO_3]
       31 CAPTURE                          VAL R2
       32 SETTABLEKS                       R7 R2 K34 ["canApply"]
       34 DUPCLOSURE                       R7 K35 [PROTO_4]
       35 SETTABLEKS                       R7 R2 K36 ["getStudioColor"]
       37 DUPCLOSURE                       R7 K37 [PROTO_5]
       38 CAPTURE                          VAL R2
       39 SETTABLEKS                       R7 R2 K38 ["isMissing"]
       41 DUPCLOSURE                       R7 K39 [PROTO_6]
       42 CAPTURE                          VAL R4
       43 CAPTURE                          VAL R3
       44 SETTABLEKS                       R7 R2 K40 ["applyToBodyParts"]
       46 DUPCLOSURE                       R7 K41 [PROTO_7]
       47 CAPTURE                          VAL R2
       48 CAPTURE                          VAL R3
       49 SETTABLEKS                       R7 R2 K42 ["prepareInstancesForUpload"]
       51 DUPCLOSURE                       R7 K43 [PROTO_8]
       52 SETTABLEKS                       R7 R2 K44 ["withDefaultBodyColors"]
       54 RETURN                           R2 1
