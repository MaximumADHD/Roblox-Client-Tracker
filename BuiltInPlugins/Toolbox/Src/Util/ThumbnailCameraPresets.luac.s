PROTO_0:
        0 GETUPVAL                         R1 0
        1 LENGTH                           R0 R1
        2 RETURN                           R0 1

PROTO_1:
        0 LOADN                            R0 1
        1 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+3]
        3 GETTABLEKS                       R2 R1 K0 ["labelKey"]
        5 RETURN                           R2 1
        6 LOADNIL                          R2
        7 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETIMPORT                        R2 K2 [string.gmatch]
        4 MOVE                             R3 R1
        5 LOADK                            R4 K3 ["[^,]+"]
        6 CALL                             R2 2 3
        7 FORGPREP                         R2
        8 GETIMPORT                        R7 K5 [string.match]
       10 MOVE                             R8 R5
       11 LOADK                            R9 K6 ["^%s*(.-)%s*$"]
       12 CALL                             R7 2 1
       13 GETTABLEKS                       R8 R0 K7 ["Name"]
       15 JUMPIFNOTEQ                      R7 R8 ; [+3]
       17 LOADB                            R7 1
       18 RETURN                           R7 1
       19 FORGLOOP                         R2 1 ; [-12]
       21 LOADB                            R2 0
       22 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isCatalogAsset"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFNOT                        R1 ; [+16]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K1 ["isMakeupAsset"]
        9 MOVE                             R3 R0
       10 CALL                             R2 1 1
       11 NOT                              R1 R2
       12 JUMPIFNOT                        R1 ; [+9]
       13 LOADB                            R1 0
       14 GETIMPORT                        R2 K5 [Enum.AssetType.EmoteAnimation]
       16 JUMPIFEQ                         R0 R2 ; [+5]
       18 GETUPVAL                         R2 1
       19 MOVE                             R3 R0
       20 CALL                             R2 1 1
       21 NOT                              R1 R2
       22 RETURN                           R1 1

PROTO_5:
        0 LOADK                            R3 K0 ["Handle"]
        1 NAMECALL                         R1 R0 K1 ["FindFirstChild"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+6]
        5 LOADK                            R4 K2 ["BasePart"]
        6 NAMECALL                         R2 R1 K3 ["IsA"]
        8 CALL                             R2 2 1
        9 JUMPIFNOT                        R2 ; [+1]
       10 RETURN                           R1 1
       11 LOADNIL                          R2
       12 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["supportsAssetType"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 JUMPIFNOT                        R2 ; [+38]
        6 LOADB                            R2 0
        7 FASTCALL1                        TYPEOF R1 ; [+3]
        8 MOVE                             R4 R1
        9 GETIMPORT                        R3 K2 [typeof]
       11 CALL                             R3 1 1
       12 JUMPIFNOTEQKS                    R3 K3 ["table"] ; [+31]
       14 LOADB                            R2 0
       15 LENGTH                           R3 R1
       16 JUMPIFNOTEQKN                    R3 K4 [1] ; [+27]
       18 LOADB                            R2 0
       19 GETTABLEN                        R4 R1 1
       20 FASTCALL1                        TYPEOF R4 ; [+2]
       21 GETIMPORT                        R3 K2 [typeof]
       23 CALL                             R3 1 1
       24 JUMPIFNOTEQKS                    R3 K5 ["Instance"] ; [+19]
       26 GETTABLEN                        R4 R1 1
       27 LOADK                            R7 K6 ["Handle"]
       28 NAMECALL                         R5 R4 K7 ["FindFirstChild"]
       30 CALL                             R5 2 1
       31 JUMPIFNOT                        R5 ; [+7]
       32 LOADK                            R8 K8 ["BasePart"]
       33 NAMECALL                         R6 R5 K9 ["IsA"]
       35 CALL                             R6 2 1
       36 JUMPIFNOT                        R6 ; [+2]
       37 MOVE                             R3 R5
       38 JUMP                             ; [+1]
       39 LOADNIL                          R3
       40 JUMPIFNOTEQKNIL                  R3 ; [+2]
       42 LOADB                            R2 0 +1
       43 LOADB                            R2 1
       44 RETURN                           R2 1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 LOADB                            R2 0
        3 JUMPIFEQKNIL                     R1 ; [+7]
        5 GETTABLEKS                       R3 R1 K0 ["yaw"]
        7 JUMPIFEQKNIL                     R3 ; [+2]
        9 LOADB                            R2 0 +1
       10 LOADB                            R2 1
       11 RETURN                           R2 1

PROTO_8:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R1
        2 JUMPIF                           R3 ; [+2]
        3 GETUPVAL                         R4 0
        4 GETTABLEN                        R3 R4 1
        5 GETTABLEKS                       R4 R3 K0 ["yaw"]
        7 JUMPIFNOTEQKNIL                  R4 ; [+2]
        9 RETURN                           R2 1
       10 NAMECALL                         R4 R0 K1 ["GetModelCFrame"]
       12 CALL                             R4 1 1
       13 GETTABLEKS                       R4 R4 K2 ["Position"]
       15 GETTABLEKS                       R6 R2 K2 ["Position"]
       17 SUB                              R5 R6 R4
       18 GETTABLEKS                       R6 R5 K3 ["Magnitude"]
       20 LOADK                            R7 K4 [0.0001]
       21 JUMPIFNOTLT                      R6 R7 ; [+2]
       23 RETURN                           R2 1
       24 GETTABLEKS                       R8 R5 K5 ["X"]
       26 LOADN                            R9 0
       27 GETTABLEKS                       R10 R5 K6 ["Z"]
       29 FASTCALL                         VECTOR ; [+2]
       30 GETIMPORT                        R7 K9 [Vector3.new]
       32 CALL                             R7 3 1
       33 GETTABLEKS                       R8 R7 K3 ["Magnitude"]
       35 LOADK                            R9 K4 [0.0001]
       36 JUMPIFNOTLT                      R8 R9 ; [+3]
       38 LOADK                            R7 K10 [{0, 0, 1}]
       39 JUMP                             ; [+2]
       40 GETTABLEKS                       R7 R7 K11 ["Unit"]
       42 GETIMPORT                        R8 K14 [CFrame.fromAxisAngle]
       44 LOADK                            R9 K15 [{0, 1, 0}]
       45 GETTABLEKS                       R10 R3 K0 ["yaw"]
       47 CALL                             R8 2 1
       48 MOVE                             R10 R7
       49 NAMECALL                         R8 R8 K16 ["VectorToWorldSpace"]
       51 CALL                             R8 2 1
       52 GETIMPORT                        R9 K18 [CFrame.lookAt]
       54 MUL                              R11 R8 R6
       55 ADD                              R10 R4 R11
       56 MOVE                             R11 R4
       57 CALL                             R9 2 -1
       58 RETURN                           R9 -1

PROTO_9:
        0 MOVE                             R5 R2
        1 NAMECALL                         R3 R0 K0 ["FindFirstChild"]
        3 CALL                             R3 2 1
        4 JUMPIFNOT                        R3 ; [+14]
        5 MOVE                             R6 R1
        6 NAMECALL                         R4 R3 K1 ["IsA"]
        8 CALL                             R4 2 1
        9 JUMPIF                           R4 ; [+9]
       10 NAMECALL                         R4 R3 K2 ["Destroy"]
       12 CALL                             R4 1 0
       13 MOVE                             R6 R2
       14 NAMECALL                         R4 R0 K0 ["FindFirstChild"]
       16 CALL                             R4 2 1
       17 MOVE                             R3 R4
       18 JUMPBACK                         ; [-15]
       19 JUMPIF                           R3 ; [+9]
       20 GETIMPORT                        R4 K5 [Instance.new]
       22 MOVE                             R5 R1
       23 CALL                             R4 1 1
       24 MOVE                             R3 R4
       25 SETTABLEKS                       R2 R3 K6 ["Name"]
       27 SETTABLEKS                       R0 R3 K7 ["Parent"]
       29 RETURN                           R3 1

PROTO_10:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["resolveDefaultCameraCFrame"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K1 ["computeCameraCFrame"]
        8 MOVE                             R4 R0
        9 MOVE                             R5 R1
       10 MOVE                             R6 R2
       11 CALL                             R3 3 1
       12 GETUPVAL                         R4 0
       13 GETTABLEKS                       R4 R4 K2 ["placeCameraAtDistance"]
       15 MOVE                             R5 R0
       16 MOVE                             R6 R3
       17 CALL                             R4 2 -1
       18 RETURN                           R4 -1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Clone"]
        3 CALL                             R0 1 1
        4 NAMECALL                         R1 R0 K1 ["GetDescendants"]
        6 CALL                             R1 1 3
        7 FORGPREP                         R1
        8 LOADK                            R8 K2 ["LuaSourceContainer"]
        9 NAMECALL                         R6 R5 K3 ["IsA"]
       11 CALL                             R6 2 1
       12 JUMPIFNOT                        R6 ; [+4]
       13 NAMECALL                         R6 R5 K4 ["Destroy"]
       15 CALL                             R6 1 0
       16 JUMP                             ; [+8]
       17 LOADK                            R8 K5 ["Sound"]
       18 NAMECALL                         R6 R5 K3 ["IsA"]
       20 CALL                             R6 2 1
       21 JUMPIFNOT                        R6 ; [+3]
       22 LOADB                            R6 0
       23 SETTABLEKS                       R6 R5 K6 ["Playing"]
       25 FORGLOOP                         R1 2 ; [-18]
       27 GETUPVAL                         R1 1
       28 SETTABLEKS                       R1 R0 K7 ["Parent"]
       30 RETURN                           R0 0

PROTO_12:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Model"]
        3 CALL                             R1 1 1
        4 MOVE                             R2 R0
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 LOADK                            R9 K4 ["LuaSourceContainer"]
        9 NAMECALL                         R7 R6 K5 ["IsA"]
       11 CALL                             R7 2 1
       12 JUMPIF                           R7 ; [+7]
       13 NEWCLOSURE                       R8 P0
       14 CAPTURE                          VAL R6
       15 CAPTURE                          VAL R1
       16 FASTPCALL                        pcall 1 ; [+2]
       17 GETIMPORT                        R7 K7 [pcall]
       19 CALL                             R7 1 0
       20 FORGLOOP                         R2 2 ; [-13]
       22 RETURN                           R1 1

PROTO_13:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+20]
        7 LENGTH                           R2 R0
        8 JUMPIFNOTEQKN                    R2 K3 [1] ; [+17]
       10 GETTABLEN                        R3 R0 1
       11 FASTCALL1                        TYPEOF R3 ; [+2]
       12 GETIMPORT                        R2 K1 [typeof]
       14 CALL                             R2 1 1
       15 JUMPIFNOTEQKS                    R2 K4 ["Instance"] ; [+10]
       17 GETUPVAL                         R2 0
       18 GETTABLEKS                       R2 R2 K5 ["isIdentityPreset"]
       20 MOVE                             R3 R1
       21 CALL                             R2 1 1
       22 JUMPIF                           R2 ; [+3]
       23 GETUPVAL                         R3 1
       24 GETTABLE                         R2 R3 R1
       25 JUMPIF                           R2 ; [+1]
       26 RETURN                           R0 1
       27 GETTABLEN                        R2 R0 1
       28 NAMECALL                         R2 R2 K6 ["Clone"]
       30 CALL                             R2 1 1
       31 GETUPVAL                         R3 0
       32 GETTABLEKS                       R3 R3 K7 ["applyToInstances"]
       34 NEWTABLE                         R4 0 1
       36 MOVE                             R5 R2
       37 SETLIST                          R4 R5 1 [1]
       39 MOVE                             R5 R1
       40 CALL                             R3 2 0
       41 NEWTABLE                         R3 0 1
       43 MOVE                             R4 R2
       44 SETLIST                          R3 R4 1 [1]
       46 RETURN                           R3 1

PROTO_14:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+4]
        7 LENGTH                           R2 R0
        8 JUMPIFEQKN                       R2 K3 [1] ; [+2]
       10 RETURN                           R0 0
       11 GETTABLEN                        R2 R0 1
       12 FASTCALL1                        TYPEOF R2 ; [+3]
       13 MOVE                             R4 R2
       14 GETIMPORT                        R3 K1 [typeof]
       16 CALL                             R3 1 1
       17 JUMPIFEQKS                       R3 K4 ["Instance"] ; [+2]
       19 RETURN                           R0 0
       20 GETUPVAL                         R3 0
       21 GETTABLEKS                       R3 R3 K5 ["isIdentityPreset"]
       23 MOVE                             R4 R1
       24 CALL                             R3 1 1
       25 JUMPIF                           R3 ; [+3]
       26 GETUPVAL                         R4 1
       27 GETTABLE                         R3 R4 R1
       28 JUMPIF                           R3 ; [+1]
       29 RETURN                           R0 0
       30 LOADK                            R6 K6 ["Handle"]
       31 NAMECALL                         R4 R2 K7 ["FindFirstChild"]
       33 CALL                             R4 2 1
       34 JUMPIFNOT                        R4 ; [+7]
       35 LOADK                            R7 K8 ["BasePart"]
       36 NAMECALL                         R5 R4 K9 ["IsA"]
       38 CALL                             R5 2 1
       39 JUMPIFNOT                        R5 ; [+2]
       40 MOVE                             R3 R4
       41 JUMP                             ; [+1]
       42 LOADNIL                          R3
       43 JUMPIF                           R3 ; [+1]
       44 RETURN                           R0 0
       45 GETIMPORT                        R4 K11 [Instance.new]
       47 LOADK                            R5 K12 ["Model"]
       48 CALL                             R4 1 1
       49 NAMECALL                         R5 R2 K13 ["Clone"]
       51 CALL                             R5 1 1
       52 SETTABLEKS                       R4 R5 K14 ["Parent"]
       54 LOADK                            R9 K6 ["Handle"]
       55 NAMECALL                         R7 R5 K7 ["FindFirstChild"]
       57 CALL                             R7 2 1
       58 JUMPIFNOT                        R7 ; [+7]
       59 LOADK                            R10 K8 ["BasePart"]
       60 NAMECALL                         R8 R7 K9 ["IsA"]
       62 CALL                             R8 2 1
       63 JUMPIFNOT                        R8 ; [+2]
       64 MOVE                             R6 R7
       65 JUMP                             ; [+1]
       66 LOADNIL                          R6
       67 JUMPIF                           R6 ; [+4]
       68 NAMECALL                         R7 R4 K15 ["Destroy"]
       70 CALL                             R7 1 0
       71 RETURN                           R0 0
       72 GETUPVAL                         R7 0
       73 GETTABLEKS                       R7 R7 K16 ["computePresetCameraCFrame"]
       75 MOVE                             R8 R4
       76 MOVE                             R9 R1
       77 CALL                             R7 2 1
       78 GETTABLEKS                       R8 R6 K17 ["CFrame"]
       80 MOVE                             R10 R7
       81 NAMECALL                         R8 R8 K18 ["toObjectSpace"]
       83 CALL                             R8 2 1
       84 NAMECALL                         R9 R4 K15 ["Destroy"]
       86 CALL                             R9 1 0
       87 LOADK                            R11 K19 ["ThumbnailCamera"]
       88 NAMECALL                         R9 R2 K7 ["FindFirstChild"]
       90 CALL                             R9 2 1
       91 JUMPIFNOT                        R9 ; [+8]
       92 LOADK                            R12 K20 ["Camera"]
       93 NAMECALL                         R10 R9 K9 ["IsA"]
       95 CALL                             R10 2 1
       96 JUMPIFNOT                        R10 ; [+3]
       97 NAMECALL                         R10 R9 K15 ["Destroy"]
       99 CALL                             R10 1 0
      100 GETUPVAL                         R10 2
      101 MOVE                             R11 R2
      102 LOADK                            R12 K21 ["Configuration"]
      103 LOADK                            R13 K22 ["ThumbnailConfiguration"]
      104 CALL                             R10 3 1
      105 GETUPVAL                         R11 2
      106 MOVE                             R12 R10
      107 LOADK                            R13 K23 ["ObjectValue"]
      108 LOADK                            R14 K24 ["ThumbnailCameraTarget"]
      109 CALL                             R11 3 1
      110 SETTABLEKS                       R3 R11 K25 ["Value"]
      112 GETUPVAL                         R12 2
      113 MOVE                             R13 R10
      114 LOADK                            R14 K26 ["CFrameValue"]
      115 LOADK                            R15 K27 ["ThumbnailCameraValue"]
      116 CALL                             R12 3 1
      117 SETTABLEKS                       R8 R12 K25 ["Value"]
      119 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K1 [script]
       11 GETTABLEKS                       R1 R1 K2 ["Parent"]
       13 GETIMPORT                        R2 K4 [require]
       15 GETTABLEKS                       R3 R1 K5 ["AssetConfigUtil"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K4 [require]
       20 GETTABLEKS                       R4 R1 K6 ["ThumbnailCamera"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K4 [require]
       25 GETTABLEKS                       R5 R0 K7 ["Src"]
       27 GETTABLEKS                       R5 R5 K8 ["Flags"]
       29 GETTABLEKS                       R5 R5 K9 ["getFStringToolboxThumbnailCameraPresetsDisabledAssetTypes"]
       31 CALL                             R4 1 1
       32 NEWTABLE                         R5 16 0
       34 NEWTABLE                         R6 0 7
       36 NEWTABLE                         R7 0 0
       38 DUPTABLE                         R8 K14 [{["labelKey"] = "FrontLabel", ["yaw"] = 0}]
       39 DUPTABLE                         R9 K17 [{["labelKey"] = "FrontRightLabel", ["yaw"] = -0.7853981633974483}]
       40 DUPTABLE                         R10 K20 [{["labelKey"] = "FrontLeftLabel", ["yaw"] = 0.7853981633974483}]
       41 DUPTABLE                         R11 K23 [{["labelKey"] = "BackLabel", ["yaw"] = 3.141592653589793}]
       42 DUPTABLE                         R12 K26 [{["labelKey"] = "BackRightLabel", ["yaw"] = -2.356194490192345}]
       43 DUPTABLE                         R13 K29 [{["labelKey"] = "BackLeftLabel", ["yaw"] = 2.356194490192345}]
       44 SETLIST                          R6 R7 7 [1]
       46 DUPCLOSURE                       R7 K30 [PROTO_0]
       47 CAPTURE                          VAL R6
       48 SETTABLEKS                       R7 R5 K31 ["getCount"]
       50 DUPCLOSURE                       R7 K32 [PROTO_1]
       51 SETTABLEKS                       R7 R5 K33 ["getDefaultIndex"]
       53 DUPCLOSURE                       R7 K34 [PROTO_2]
       54 CAPTURE                          VAL R6
       55 SETTABLEKS                       R7 R5 K35 ["getLabelKey"]
       57 DUPCLOSURE                       R7 K36 [PROTO_3]
       58 CAPTURE                          VAL R4
       59 DUPCLOSURE                       R8 K37 [PROTO_4]
       60 CAPTURE                          VAL R2
       61 CAPTURE                          VAL R7
       62 SETTABLEKS                       R8 R5 K38 ["supportsAssetType"]
       64 DUPCLOSURE                       R8 K39 [PROTO_5]
       65 DUPCLOSURE                       R9 K40 [PROTO_6]
       66 CAPTURE                          VAL R5
       67 SETTABLEKS                       R9 R5 K41 ["canApply"]
       69 DUPCLOSURE                       R9 K42 [PROTO_7]
       70 CAPTURE                          VAL R6
       71 SETTABLEKS                       R9 R5 K43 ["isIdentityPreset"]
       73 DUPCLOSURE                       R9 K44 [PROTO_8]
       74 CAPTURE                          VAL R6
       75 SETTABLEKS                       R9 R5 K45 ["computeCameraCFrame"]
       77 DUPCLOSURE                       R9 K46 [PROTO_9]
       78 DUPCLOSURE                       R10 K47 [PROTO_10]
       79 CAPTURE                          VAL R3
       80 CAPTURE                          VAL R5
       81 SETTABLEKS                       R10 R5 K48 ["computePresetCameraCFrame"]
       83 DUPCLOSURE                       R10 K49 [PROTO_12]
       84 SETTABLEKS                       R10 R5 K50 ["createPreviewModel"]
       86 DUPCLOSURE                       R10 K51 [PROTO_13]
       87 CAPTURE                          VAL R5
       88 CAPTURE                          VAL R6
       89 SETTABLEKS                       R10 R5 K52 ["prepareInstancesForUpload"]
       91 DUPCLOSURE                       R10 K53 [PROTO_14]
       92 CAPTURE                          VAL R5
       93 CAPTURE                          VAL R6
       94 CAPTURE                          VAL R9
       95 SETTABLEKS                       R10 R5 K54 ["applyToInstances"]
       97 RETURN                           R5 1
