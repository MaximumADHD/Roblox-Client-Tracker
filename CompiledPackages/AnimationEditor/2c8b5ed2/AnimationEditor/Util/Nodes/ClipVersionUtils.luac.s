PROTO_0:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+7]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K3 ["getAssetIdAndVersion"]
       10 MOVE                             R2 R0
       11 CALL                             R1 1 1
       12 RETURN                           R1 1
       13 LOADNIL                          R1
       14 RETURN                           R1 1

PROTO_1:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+7]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K3 ["getAssetIdAndVersion"]
       10 MOVE                             R2 R0
       11 CALL                             R1 1 1
       12 JUMP                             ; [+1]
       13 LOADNIL                          R1
       14 JUMPIFNOT                        R1 ; [+3]
       15 GETTABLEKS                       R2 R1 K4 ["assetId"]
       17 RETURN                           R2 1
       18 LOADNIL                          R2
       19 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+25]
        4 GETUPVAL                         R2 1
        5 MOVE                             R3 R0
        6 FASTPCALL                        pcall 2 ; [+2]
        7 GETIMPORT                        R1 K1 [pcall]
        9 CALL                             R1 2 2
       10 JUMPIF                           R1 ; [+9]
       11 GETIMPORT                        R3 K3 [warn]
       13 LOADK                            R4 K4 ["[ClipVersionUtils] Failed to load %*: %*"]
       14 MOVE                             R6 R0
       15 MOVE                             R7 R2
       16 NAMECALL                         R4 R4 K5 ["format"]
       18 CALL                             R4 3 1
       19 CALL                             R3 1 0
       20 GETUPVAL                         R3 0
       21 JUMPIFNOT                        R1 ; [+4]
       22 JUMPIFNOT                        R2 ; [+3]
       23 GETTABLEKS                       R4 R2 K6 ["Length"]
       25 JUMP                             ; [+1]
       26 LOADB                            R4 0
       27 SETTABLE                         R4 R3 R0
       28 GETUPVAL                         R2 0
       29 GETTABLE                         R1 R2 R0
       30 FASTCALL1                        TYPEOF R1 ; [+3]
       31 MOVE                             R4 R1
       32 GETIMPORT                        R3 K8 [typeof]
       34 CALL                             R3 1 1
       35 JUMPIFNOTEQKS                    R3 K9 ["number"] ; [+3]
       37 MOVE                             R2 R1
       38 RETURN                           R2 1
       39 LOADNIL                          R2
       40 RETURN                           R2 1

PROTO_3:
        0 NEWTABLE                         R1 0 0
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          VAL R1
        4 CAPTURE                          VAL R0
        5 RETURN                           R2 1

PROTO_4:
        0 GETTABLEKS                       R2 R0 K0 ["AnimationId"]
        2 FASTCALL1                        TYPEOF R2 ; [+3]
        3 MOVE                             R4 R2
        4 GETIMPORT                        R3 K2 [typeof]
        6 CALL                             R3 1 1
        7 JUMPIFNOTEQKS                    R3 K3 ["string"] ; [+8]
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K4 ["getAssetIdAndVersion"]
       12 MOVE                             R4 R2
       13 CALL                             R3 1 1
       14 MOVE                             R1 R3
       15 JUMP                             ; [+1]
       16 LOADNIL                          R1
       17 LOADB                            R2 1
       18 GETUPVAL                         R4 1
       19 GETTABLEKS                       R4 R4 K5 ["ANIMATION_ID_VERSION_IS_LATEST_ATTRIBUTE"]
       21 GETTABLE                         R3 R0 R4
       22 JUMPIFEQKB                       R3 TRUE ; [+10]
       24 LOADB                            R2 0
       25 JUMPIFEQKNIL                     R1 ; [+7]
       27 GETTABLEKS                       R3 R1 K6 ["version"]
       29 JUMPIFEQKNIL                     R3 ; [+2]
       31 LOADB                            R2 0 +1
       32 LOADB                            R2 1
       33 RETURN                           R2 1

PROTO_5:
        0 GETTABLEKS                       R4 R0 K0 ["AnimationId"]
        2 FASTCALL1                        TYPEOF R4 ; [+3]
        3 MOVE                             R6 R4
        4 GETIMPORT                        R5 K2 [typeof]
        6 CALL                             R5 1 1
        7 JUMPIFNOTEQKS                    R5 K3 ["string"] ; [+8]
        9 GETUPVAL                         R5 0
       10 GETTABLEKS                       R5 R5 K4 ["getAssetIdAndVersion"]
       12 MOVE                             R6 R4
       13 CALL                             R5 1 1
       14 MOVE                             R3 R5
       15 JUMP                             ; [+1]
       16 LOADNIL                          R3
       17 GETUPVAL                         R4 0
       18 GETTABLEKS                       R4 R4 K5 ["getNewestVersion"]
       20 MOVE                             R5 R1
       21 CALL                             R4 1 1
       22 GETUPVAL                         R5 1
       23 GETTABLEKS                       R5 R5 K6 ["followsLatest"]
       25 MOVE                             R6 R0
       26 CALL                             R5 1 1
       27 JUMPIFEQKNIL                     R3 ; [+10]
       29 JUMPIFEQKNIL                     R4 ; [+8]
       31 JUMPIFNOT                        R5 ; [+4]
       32 GETTABLEKS                       R6 R3 K7 ["version"]
       34 JUMPIFEQ                         R6 R4 ; [+3]
       36 JUMPIF                           R5 ; [+3]
       37 JUMPIF                           R2 ; [+2]
       38 LOADNIL                          R6
       39 RETURN                           R6 1
       40 GETUPVAL                         R6 0
       41 GETTABLEKS                       R6 R6 K8 ["buildContentId"]
       43 GETTABLEKS                       R7 R3 K9 ["assetId"]
       45 MOVE                             R8 R4
       46 CALL                             R6 2 -1
       47 RETURN                           R6 -1

PROTO_6:
        0 NEWTABLE                         R3 2 0
        2 GETTABLEKS                       R4 R0 K0 ["TrimStart"]
        4 GETTABLEKS                       R5 R0 K1 ["TrimEnd"]
        6 FASTCALL1                        TYPEOF R5 ; [+3]
        7 MOVE                             R7 R5
        8 GETIMPORT                        R6 K3 [typeof]
       10 CALL                             R6 1 1
       11 JUMPIFNOTEQKS                    R6 K4 ["number"] ; [+7]
       13 JUMPIFLT                         R2 R5 ; [+3]
       15 JUMPIFNOTEQ                      R5 R1 ; [+3]
       17 SETTABLEKS                       R2 R3 K1 ["TrimEnd"]
       19 FASTCALL1                        TYPEOF R4 ; [+3]
       20 MOVE                             R7 R4
       21 GETIMPORT                        R6 K3 [typeof]
       23 CALL                             R6 1 1
       24 JUMPIFNOTEQKS                    R6 K4 ["number"] ; [+6]
       26 JUMPIFNOTLE                      R2 R4 ; [+4]
       28 LOADN                            R6 0
       29 SETTABLEKS                       R6 R3 K0 ["TrimStart"]
       31 RETURN                           R3 1

PROTO_7:
        0 MOVE                             R4 R0
        1 MOVE                             R5 R2
        2 CALL                             R4 1 1
        3 JUMPIFNOTEQKNIL                  R4 ; [+3]
        5 LOADNIL                          R5
        6 RETURN                           R5 1
        7 GETTABLEKS                       R5 R1 K0 ["AnimationId"]
        9 FASTCALL1                        TYPEOF R5 ; [+3]
       10 MOVE                             R8 R5
       11 GETIMPORT                        R7 K2 [typeof]
       13 CALL                             R7 1 1
       14 JUMPIFNOTEQKS                    R7 K3 ["string"] ; [+5]
       16 MOVE                             R6 R0
       17 MOVE                             R7 R5
       18 CALL                             R6 1 1
       19 JUMP                             ; [+1]
       20 LOADNIL                          R6
       21 NEWTABLE                         R7 2 0
       23 GETUPVAL                         R8 0
       24 GETTABLEKS                       R8 R8 K4 ["ANIMATION_ID_VERSION_IS_LATEST_ATTRIBUTE"]
       26 SETTABLE                         R3 R7 R8
       27 SETTABLEKS                       R2 R7 K0 ["AnimationId"]
       29 GETUPVAL                         R8 1
       30 GETTABLEKS                       R8 R8 K5 ["getTrimChanges"]
       32 MOVE                             R9 R1
       33 MOVE                             R10 R6
       34 MOVE                             R11 R4
       35 CALL                             R8 3 3
       36 FORGPREP                         R8
       37 SETTABLE                         R12 R7 R11
       38 FORGLOOP                         R8 2 ; [-2]
       40 RETURN                           R7 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["AssetVersions"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Util"]
       18 GETTABLEKS                       R3 R3 K9 ["Constants"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R1 K10 ["AssetIdUtils"]
       23 NEWTABLE                         R4 8 0
       25 GETIMPORT                        R5 K13 [table.freeze]
       27 NEWTABLE                         R6 0 4
       29 LOADK                            R7 K14 ["AnimationId"]
       30 GETTABLEKS                       R8 R2 K15 ["ANIMATION_ID_VERSION_IS_LATEST_ATTRIBUTE"]
       32 LOADK                            R9 K16 ["TrimStart"]
       33 LOADK                            R10 K17 ["TrimEnd"]
       34 SETLIST                          R6 R7 4 [1]
       36 CALL                             R5 1 1
       37 SETTABLEKS                       R5 R4 K18 ["VERSION_CHANGE_ATTRIBUTES"]
       39 DUPCLOSURE                       R5 K19 [PROTO_0]
       40 CAPTURE                          VAL R3
       41 DUPCLOSURE                       R6 K20 [PROTO_1]
       42 CAPTURE                          VAL R3
       43 SETTABLEKS                       R6 R4 K21 ["getAssetId"]
       45 DUPCLOSURE                       R6 K22 [PROTO_3]
       46 SETTABLEKS                       R6 R4 K23 ["createClipLengthLoader"]
       48 DUPCLOSURE                       R6 K24 [PROTO_4]
       49 CAPTURE                          VAL R3
       50 CAPTURE                          VAL R2
       51 SETTABLEKS                       R6 R4 K25 ["followsLatest"]
       53 DUPCLOSURE                       R6 K26 [PROTO_5]
       54 CAPTURE                          VAL R3
       55 CAPTURE                          VAL R4
       56 SETTABLEKS                       R6 R4 K27 ["getLatestAnimationId"]
       58 DUPCLOSURE                       R6 K28 [PROTO_6]
       59 SETTABLEKS                       R6 R4 K29 ["getTrimChanges"]
       61 DUPCLOSURE                       R6 K30 [PROTO_7]
       62 CAPTURE                          VAL R2
       63 CAPTURE                          VAL R4
       64 SETTABLEKS                       R6 R4 K31 ["getVersionChangePropertiesAsync"]
       66 RETURN                           R4 1
