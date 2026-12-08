PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["MeshId"]
        2 JUMPIFNOTEQKS                    R1 K1 [""] ; [+3]
        4 LOADNIL                          R1
        5 RETURN                           R1 1
        6 GETUPVAL                         R1 0
        7 GETIMPORT                        R3 K4 [Content.fromUri]
        9 GETTABLEKS                       R4 R0 K0 ["MeshId"]
       11 CALL                             R3 1 -1
       12 NAMECALL                         R1 R1 K5 ["CreateEditableMeshAsync"]
       14 CALL                             R1 -1 -1
       15 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CurrentCamera"]
        3 JUMPIFNOTEQKNIL                  R0 ; [+3]
        5 LOADNIL                          R1
        6 RETURN                           R1 1
        7 DUPTABLE                         R1 K5 [{"cframe", "fieldOfView", "viewportWidthPx", "viewportHeightPx"}]
        8 GETTABLEKS                       R2 R0 K6 ["CFrame"]
       10 SETTABLEKS                       R2 R1 K1 ["cframe"]
       12 GETTABLEKS                       R2 R0 K7 ["FieldOfView"]
       14 SETTABLEKS                       R2 R1 K2 ["fieldOfView"]
       16 GETTABLEKS                       R2 R0 K8 ["ViewportSize"]
       18 GETTABLEKS                       R2 R2 K9 ["X"]
       20 SETTABLEKS                       R2 R1 K3 ["viewportWidthPx"]
       22 GETTABLEKS                       R2 R0 K8 ["ViewportSize"]
       24 GETTABLEKS                       R2 R2 K10 ["Y"]
       26 SETTABLEKS                       R2 R1 K4 ["viewportHeightPx"]
       28 RETURN                           R1 1

PROTO_2:
        0 DUPTABLE                         R1 K2 [{"primaryOnly", "allowRotatedParts"}]
        1 LOADK                            R4 K3 ["BasePart"]
        2 NAMECALL                         R2 R0 K4 ["IsA"]
        4 CALL                             R2 2 1
        5 JUMPIFNOT                        R2 ; [+2]
        6 GETUPVAL                         R2 0
        7 CALL                             R2 0 1
        8 SETTABLEKS                       R2 R1 K0 ["primaryOnly"]
       10 GETUPVAL                         R2 1
       11 CALL                             R2 0 1
       12 SETTABLEKS                       R2 R1 K1 ["allowRotatedParts"]
       14 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+2]
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 1
        5 RETURN                           R0 1

PROTO_4:
        0 DUPTABLE                         R1 K2 [{"primaryOnly", "allowRotatedParts"}]
        1 LOADK                            R4 K3 ["BasePart"]
        2 NAMECALL                         R2 R0 K4 ["IsA"]
        4 CALL                             R2 2 1
        5 JUMPIFNOT                        R2 ; [+2]
        6 GETUPVAL                         R2 0
        7 CALL                             R2 0 1
        8 SETTABLEKS                       R2 R1 K0 ["primaryOnly"]
       10 GETUPVAL                         R2 1
       11 CALL                             R2 0 1
       12 SETTABLEKS                       R2 R1 K1 ["allowRotatedParts"]
       14 GETUPVAL                         R2 2
       15 CALL                             R2 0 1
       16 JUMPIFNOT                        R2 ; [+2]
       17 GETUPVAL                         R2 3
       18 CALL                             R2 0 1
       19 JUMPIFNOT                        R2 ; [+11]
       20 GETUPVAL                         R2 4
       21 GETTABLEKS                       R2 R2 K5 ["destroyPlan"]
       23 GETUPVAL                         R3 4
       24 GETTABLEKS                       R3 R3 K6 ["createPlan"]
       26 MOVE                             R4 R0
       27 MOVE                             R5 R1
       28 CALL                             R3 2 -1
       29 CALL                             R2 -1 0
       30 RETURN                           R0 0
       31 GETUPVAL                         R2 4
       32 GETTABLEKS                       R2 R2 K7 ["isUnrotated"]
       34 MOVE                             R3 R0
       35 MOVE                             R4 R1
       36 CALL                             R2 2 1
       37 JUMPIFNOT                        R2 ; [+6]
       38 GETUPVAL                         R2 4
       39 GETTABLEKS                       R2 R2 K6 ["createPlan"]
       41 MOVE                             R3 R0
       42 MOVE                             R4 R1
       43 CALL                             R2 2 0
       44 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["assertCanExportAsync"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 0
        6 LOADNIL                          R0
        7 RETURN                           R0 1

PROTO_6:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R2 K1 [pcall]
        7 CALL                             R2 1 2
        8 JUMPIFNOT                        R2 ; [+2]
        9 LOADNIL                          R4
       10 RETURN                           R4 1
       11 FASTCALL1                        TOSTRING R3 ; [+3]
       12 MOVE                             R5 R3
       13 GETIMPORT                        R4 K3 [tostring]
       15 CALL                             R4 1 1
       16 RETURN                           R4 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createNormalizedExportClone"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 GETUPVAL                         R3 3
        6 GETUPVAL                         R4 4
        7 CALL                             R0 4 2
        8 GETUPVAL                         R2 5
        9 MOVE                             R3 R0
       10 JUMPIF                           R3 ; [+1]
       11 GETUPVAL                         R3 1
       12 CALL                             R2 1 1
       13 JUMPIFNOT                        R0 ; [+3]
       14 NAMECALL                         R3 R0 K1 ["Destroy"]
       16 CALL                             R3 1 0
       17 MOVE                             R3 R2
       18 MOVE                             R4 R1
       19 RETURN                           R3 2

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["exportInstanceToGlbAsync"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 GETTABLEKS                       R2 R2 K0 ["exportInstanceToGlbAsync"]
        7 GETUPVAL                         R3 3
        8 GETUPVAL                         R4 4
        9 GETUPVAL                         R6 5
       10 CALL                             R6 0 1
       11 JUMPIFNOT                        R6 ; [+2]
       12 GETUPVAL                         R6 6
       13 CALL                             R6 0 1
       14 JUMPIFNOT                        R6 ; [+2]
       15 GETUPVAL                         R5 7
       16 JUMP                             ; [+1]
       17 LOADNIL                          R5
       18 CALL                             R0 5 -1
       19 RETURN                           R0 -1

PROTO_9:
        0 NEWCLOSURE                       R4 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R3 K1 [pcall]
        7 CALL                             R3 1 2
        8 JUMPIFNOT                        R3 ; [+2]
        9 LOADNIL                          R2
       10 JUMP                             ; [+6]
       11 FASTCALL1                        TOSTRING R4 ; [+3]
       12 MOVE                             R6 R4
       13 GETIMPORT                        R5 K3 [tostring]
       15 CALL                             R5 1 1
       16 MOVE                             R2 R5
       17 JUMPIFNOT                        R2 ; [+12]
       18 GETIMPORT                        R3 K5 [warn]
       20 LOADK                            R4 K6 ["[TexturePreviewSourceOps] %*"]
       21 MOVE                             R6 R2
       22 NAMECALL                         R4 R4 K7 ["format"]
       24 CALL                             R4 2 1
       25 CALL                             R3 1 0
       26 DUPTABLE                         R3 K9 [{"errorMessage"}]
       27 SETTABLEKS                       R2 R3 K8 ["errorMessage"]
       29 RETURN                           R3 1
       30 GETTABLEKS                       R3 R1 K10 ["publishInstanceAsAssetAsync"]
       32 GETUPVAL                         R4 1
       33 CALL                             R4 0 1
       34 JUMPIFNOT                        R4 ; [+64]
       35 JUMPIFNOT                        R3 ; [+63]
       36 GETUPVAL                         R4 2
       37 GETTABLEKS                       R4 R4 K11 ["resolveTextureGenExportTarget"]
       39 MOVE                             R5 R0
       40 CALL                             R4 1 3
       41 GETUPVAL                         R8 3
       42 CALL                             R8 0 1
       43 JUMPIFNOT                        R8 ; [+2]
       44 GETUPVAL                         R8 4
       45 CALL                             R8 0 1
       46 JUMPIF                           R8 ; [+6]
       47 GETUPVAL                         R8 5
       48 CALL                             R8 0 1
       49 JUMPIFNOT                        R8 ; [+5]
       50 GETUPVAL                         R8 4
       51 CALL                             R8 0 1
       52 JUMPIFNOT                        R8 ; [+2]
       53 GETUPVAL                         R7 6
       54 JUMP                             ; [+1]
       55 LOADNIL                          R7
       56 NEWCLOSURE                       R9 P1
       57 CAPTURE                          UPVAL U2
       58 CAPTURE                          VAL R4
       59 CAPTURE                          VAL R5
       60 CAPTURE                          VAL R6
       61 CAPTURE                          VAL R7
       62 CAPTURE                          VAL R3
       63 FASTPCALL                        pcall 1 ; [+2]
       64 GETIMPORT                        R8 K1 [pcall]
       66 CALL                             R8 1 3
       67 JUMPIFNOT                        R8 ; [+13]
       68 FASTCALL1                        TYPEOF R9 ; [+3]
       69 MOVE                             R12 R9
       70 GETIMPORT                        R11 K13 [typeof]
       72 CALL                             R11 1 1
       73 JUMPIFNOTEQKS                    R11 K14 ["number"] ; [+7]
       75 DUPTABLE                         R11 K17 [{"assetId", "assetScale"}]
       76 SETTABLEKS                       R9 R11 K15 ["assetId"]
       78 SETTABLEKS                       R10 R11 K16 ["assetScale"]
       80 RETURN                           R11 1
       81 GETIMPORT                        R11 K5 [warn]
       83 LOADK                            R12 K18 ["[TexturePreviewSourceOps] asset-id publish failed: %*"]
       84 FASTCALL1                        TOSTRING R9 ; [+3]
       85 MOVE                             R15 R9
       86 GETIMPORT                        R14 K3 [tostring]
       88 CALL                             R14 1 1
       89 NAMECALL                         R12 R12 K7 ["format"]
       91 CALL                             R12 2 1
       92 CALL                             R11 1 0
       93 GETUPVAL                         R11 7
       94 CALL                             R11 0 1
       95 JUMPIFNOT                        R11 ; [+3]
       96 NEWTABLE                         R11 0 0
       98 RETURN                           R11 1
       99 GETUPVAL                         R4 2
      100 GETTABLEKS                       R4 R4 K11 ["resolveTextureGenExportTarget"]
      102 MOVE                             R5 R0
      103 CALL                             R4 1 3
      104 NEWCLOSURE                       R8 P2
      105 CAPTURE                          UPVAL U2
      106 CAPTURE                          VAL R4
      107 CAPTURE                          VAL R1
      108 CAPTURE                          VAL R5
      109 CAPTURE                          VAL R6
      110 CAPTURE                          UPVAL U3
      111 CAPTURE                          UPVAL U4
      112 CAPTURE                          UPVAL U6
      113 FASTPCALL                        pcall 1 ; [+2]
      114 GETIMPORT                        R7 K1 [pcall]
      116 CALL                             R7 1 3
      117 JUMPIFNOT                        R7 ; [+10]
      118 FASTCALL1                        TYPEOF R8 ; [+3]
      119 MOVE                             R11 R8
      120 GETIMPORT                        R10 K13 [typeof]
      122 CALL                             R10 1 1
      123 JUMPIFNOTEQKS                    R10 K19 ["string"] ; [+4]
      125 LENGTH                           R10 R8
      126 JUMPIFNOTEQKN                    R10 K20 [0] ; [+16]
      128 GETIMPORT                        R10 K5 [warn]
      130 LOADK                            R11 K21 ["[TexturePreviewSourceOps] GLB export failed: %*"]
      131 FASTCALL1                        TOSTRING R8 ; [+3]
      132 MOVE                             R14 R8
      133 GETIMPORT                        R13 K3 [tostring]
      135 CALL                             R13 1 1
      136 NAMECALL                         R11 R11 K7 ["format"]
      138 CALL                             R11 2 1
      139 CALL                             R10 1 0
      140 NEWTABLE                         R10 0 0
      142 RETURN                           R10 1
      143 GETUPVAL                         R10 2
      144 GETTABLEKS                       R10 R10 K22 ["snapshotExportFingerprint"]
      146 MOVE                             R11 R4
      147 CALL                             R10 1 1
      148 DUPTABLE                         R11 K25 [{"glb", "cachedExport"}]
      149 SETTABLEKS                       R8 R11 K23 ["glb"]
      151 JUMPIFNOT                        R10 ; [+14]
      152 DUPTABLE                         R12 K29 [{"glb", "scale", "pivot", "size"}]
      153 SETTABLEKS                       R8 R12 K23 ["glb"]
      155 SETTABLEKS                       R9 R12 K26 ["scale"]
      157 GETTABLEKS                       R13 R10 K27 ["pivot"]
      159 SETTABLEKS                       R13 R12 K27 ["pivot"]
      161 GETTABLEKS                       R13 R10 K28 ["size"]
      163 SETTABLEKS                       R13 R12 K28 ["size"]
      165 JUMP                             ; [+1]
      166 LOADNIL                          R12
      167 SETTABLEKS                       R12 R11 K24 ["cachedExport"]
      169 RETURN                           R11 1

PROTO_10:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["resolveTextureGenExportTransform"]
        3 MOVE                             R4 R0
        4 CALL                             R3 1 4
        5 MOVE                             R7 R3
        6 GETTABLEKS                       R8 R1 K1 ["cframe"]
        8 GETTABLEKS                       R8 R8 K2 ["Position"]
       10 CALL                             R7 1 1
       11 MOVE                             R8 R3
       12 OR                               R9 R6 R4
       13 CALL                             R8 1 1
       14 SUB                              R9 R7 R8
       15 GETTABLEKS                       R10 R9 K3 ["Magnitude"]
       17 LOADK                            R11 K4 [0.001]
       18 JUMPIFNOTLT                      R10 R11 ; [+2]
       20 LOADK                            R9 K5 [{0, 0, 1}]
       21 JUMPIFNOT                        R5 ; [+8]
       22 GETUPVAL                         R10 1
       23 GETTABLEKS                       R10 R10 K6 ["getCameraDistance"]
       25 GETTABLEKS                       R11 R1 K7 ["fieldOfView"]
       27 MOVE                             R12 R5
       28 CALL                             R10 2 1
       29 JUMP                             ; [+2]
       30 GETTABLEKS                       R10 R9 K3 ["Magnitude"]
       32 GETUPVAL                         R11 2
       33 CALL                             R11 0 1
       34 GETUPVAL                         R12 0
       35 GETTABLEKS                       R12 R12 K8 ["resolveTextureGenExportTarget"]
       37 MOVE                             R13 R0
       38 CALL                             R12 1 1
       39 JUMPIFNOT                        R11 ; [+9]
       40 GETUPVAL                         R13 0
       41 GETTABLEKS                       R13 R13 K9 ["getFramingPointsAsync"]
       43 MOVE                             R14 R12
       44 MOVE                             R15 R2
       45 JUMPIF                           R15 ; [+1]
       46 GETUPVAL                         R15 3
       47 CALL                             R13 2 1
       48 JUMP                             ; [+5]
       49 GETUPVAL                         R13 0
       50 GETTABLEKS                       R13 R13 K10 ["getWorldAxisAlignedBoundsCorners"]
       52 MOVE                             R14 R12
       53 CALL                             R13 1 1
       54 NEWTABLE                         R14 0 0
       56 JUMPIFNOT                        R13 ; [+14]
       57 MOVE                             R15 R13
       58 LOADNIL                          R16
       59 LOADNIL                          R17
       60 FORGPREP                         R15
       61 MOVE                             R21 R14
       62 MOVE                             R22 R3
       63 MOVE                             R23 R19
       64 CALL                             R22 1 -1
       65 FASTCALL                         TABLE_INSERT ; [+2]
       66 GETIMPORT                        R20 K13 [table.insert]
       68 CALL                             R20 -1 0
       69 FORGLOOP                         R15 2 ; [-9]
       71 GETUPVAL                         R15 4
       72 GETTABLEKS                       R15 R15 K14 ["fitCameraFraming"]
       74 MOVE                             R16 R14
       75 MOVE                             R17 R8
       76 MOVE                             R18 R9
       77 MOVE                             R19 R10
       78 DUPTABLE                         R20 K16 [{"fovDeg"}]
       79 GETTABLEKS                       R21 R1 K7 ["fieldOfView"]
       81 SETTABLEKS                       R21 R20 K15 ["fovDeg"]
       83 CALL                             R15 5 3
       84 GETTABLEKS                       R19 R9 K17 ["Unit"]
       86 MUL                              R18 R19 R15
       87 ADD                              R7 R8 R18
       88 GETUPVAL                         R18 5
       89 GETTABLEKS                       R18 R18 K18 ["lookAtExtrinsic"]
       91 MOVE                             R19 R7
       92 MOVE                             R20 R8
       93 GETUPVAL                         R21 4
       94 GETTABLEKS                       R21 R21 K19 ["resolveUpVector"]
       96 MOVE                             R22 R9
       97 CALL                             R21 1 -1
       98 CALL                             R18 -1 1
       99 GETUPVAL                         R19 6
      100 CALL                             R19 0 1
      101 JUMPIFNOT                        R19 ; [+2]
      102 GETUPVAL                         R19 7
      103 CALL                             R19 0 1
      104 JUMPIFNOT                        R19 ; [+36]
      105 GETUPVAL                         R19 8
      106 GETTABLEKS                       R19 R19 K20 ["getDerotation"]
      108 MOVE                             R20 R12
      109 DUPTABLE                         R21 K23 [{"primaryOnly", "allowRotatedParts"}]
      110 LOADK                            R24 K24 ["BasePart"]
      111 NAMECALL                         R22 R12 K25 ["IsA"]
      113 CALL                             R22 2 1
      114 JUMPIFNOT                        R22 ; [+2]
      115 GETUPVAL                         R22 9
      116 CALL                             R22 0 1
      117 SETTABLEKS                       R22 R21 K21 ["primaryOnly"]
      119 GETUPVAL                         R22 10
      120 CALL                             R22 0 1
      121 SETTABLEKS                       R22 R21 K22 ["allowRotatedParts"]
      123 CALL                             R19 2 1
      124 JUMPIFNOT                        R19 ; [+16]
      125 GETUPVAL                         R20 0
      126 GETTABLEKS                       R20 R20 K8 ["resolveTextureGenExportTarget"]
      128 MOVE                             R21 R0
      129 CALL                             R20 1 2
      130 GETUPVAL                         R22 5
      131 GETTABLEKS                       R22 R22 K26 ["transformExtrinsic"]
      133 MOVE                             R23 R18
      134 JUMPIFNOT                        R21 ; [+3]
      135 GETTABLEKS                       R24 R19 K27 ["Rotation"]
      137 JUMP                             ; [+1]
      138 MOVE                             R24 R19
      139 CALL                             R22 2 1
      140 MOVE                             R18 R22
      141 GETUPVAL                         R19 5
      142 GETTABLEKS                       R19 R19 K28 ["fieldOfViewToIntrinsic"]
      144 GETTABLEKS                       R20 R1 K7 ["fieldOfView"]
      146 JUMPIFNOT                        R11 ; [+4]
      147 GETUPVAL                         R21 11
      148 GETTABLEKS                       R21 R21 K29 ["TEXTURE_CAMERA_CANVAS_PX"]
      150 JUMP                             ; [+2]
      151 GETTABLEKS                       R21 R1 K30 ["viewportWidthPx"]
      153 JUMPIFNOT                        R11 ; [+4]
      154 GETUPVAL                         R22 11
      155 GETTABLEKS                       R22 R22 K29 ["TEXTURE_CAMERA_CANVAS_PX"]
      157 JUMP                             ; [+2]
      158 GETTABLEKS                       R22 R1 K31 ["viewportHeightPx"]
      160 JUMPIFNOT                        R11 ; [+5]
      161 GETUPVAL                         R24 11
      162 GETTABLEKS                       R24 R24 K32 ["TEXTURE_CAMERA_SHIFT_SCALE"]
      164 MUL                              R23 R16 R24
      165 JUMP                             ; [+1]
      166 MOVE                             R23 R16
      167 JUMPIFNOT                        R11 ; [+5]
      168 GETUPVAL                         R25 11
      169 GETTABLEKS                       R25 R25 K32 ["TEXTURE_CAMERA_SHIFT_SCALE"]
      171 MUL                              R24 R17 R25
      172 JUMP                             ; [+1]
      173 MOVE                             R24 R17
      174 CALL                             R19 5 1
      175 RETURN                           R18 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3dCore"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["AssetService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K5 [game]
       15 LOADK                            R4 K8 ["Workspace"]
       16 NAMECALL                         R2 R2 K7 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K10 [require]
       21 GETTABLEKS                       R4 R0 K11 ["Preview"]
       23 GETTABLEKS                       R4 R4 K12 ["AdaptiveFramingOps"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K10 [require]
       28 GETTABLEKS                       R5 R0 K13 ["AssetPermissionOps"]
       30 CALL                             R4 1 1
       31 GETIMPORT                        R5 K10 [require]
       33 GETTABLEKS                       R6 R0 K11 ["Preview"]
       35 GETTABLEKS                       R6 R6 K14 ["CameraMathOps"]
       37 CALL                             R5 1 1
       38 GETIMPORT                        R6 K10 [require]
       40 GETTABLEKS                       R7 R0 K15 ["Constants"]
       42 CALL                             R6 1 1
       43 GETIMPORT                        R7 K10 [require]
       45 GETTABLEKS                       R8 R0 K16 ["GenerationUtils"]
       47 CALL                             R7 1 1
       48 GETIMPORT                        R8 K10 [require]
       50 GETTABLEKS                       R9 R0 K17 ["HostSurface"]
       52 CALL                             R8 1 1
       53 GETIMPORT                        R9 K10 [require]
       55 GETTABLEKS                       R10 R0 K18 ["MeshReapply"]
       57 CALL                             R9 1 1
       58 GETIMPORT                        R10 K10 [require]
       60 GETTABLEKS                       R11 R0 K11 ["Preview"]
       62 GETTABLEKS                       R11 R11 K19 ["PreviewCaptureOps"]
       64 CALL                             R10 1 1
       65 GETIMPORT                        R11 K10 [require]
       67 GETTABLEKS                       R12 R0 K20 ["Flags"]
       69 GETTABLEKS                       R12 R12 K21 ["getFFlagGen3dExportPermissionCheck"]
       71 CALL                             R11 1 1
       72 GETIMPORT                        R12 K10 [require]
       74 GETTABLEKS                       R13 R0 K20 ["Flags"]
       76 GETTABLEKS                       R13 R13 K22 ["getFFlagGen3dTextureCameraBackendCanvas"]
       78 CALL                             R12 1 1
       79 GETIMPORT                        R13 K10 [require]
       81 GETTABLEKS                       R14 R0 K20 ["Flags"]
       83 GETTABLEKS                       R14 R14 K23 ["getFFlagGen3dTextureGenDerotatePreviewExport"]
       85 CALL                             R13 1 1
       86 GETIMPORT                        R14 K10 [require]
       88 GETTABLEKS                       R15 R0 K20 ["Flags"]
       90 GETTABLEKS                       R15 R15 K24 ["getFFlagGen3dTextureGenPartialReapply"]
       92 CALL                             R14 1 1
       93 GETIMPORT                        R15 K10 [require]
       95 GETTABLEKS                       R16 R0 K20 ["Flags"]
       97 GETTABLEKS                       R16 R16 K25 ["getFFlagGen3dTextureGenPreviewAssetIdUpload"]
       99 CALL                             R15 1 1
      100 GETIMPORT                        R16 K10 [require]
      102 GETTABLEKS                       R17 R0 K20 ["Flags"]
      104 GETTABLEKS                       R17 R17 K26 ["getFFlagGen3dTextureGenReapplyCachedAssetId"]
      106 CALL                             R16 1 1
      107 GETIMPORT                        R17 K10 [require]
      109 GETTABLEKS                       R18 R0 K20 ["Flags"]
      111 GETTABLEKS                       R18 R18 K27 ["getFFlagGen3dTextureGenReapplyMeshInPlace"]
      113 CALL                             R17 1 1
      114 GETIMPORT                        R18 K10 [require]
      116 GETTABLEKS                       R19 R0 K20 ["Flags"]
      118 GETTABLEKS                       R19 R19 K28 ["getFFlagGen3dTextureGenTolerateExtraMeshParts"]
      120 CALL                             R18 1 1
      121 NEWTABLE                         R19 4 0
      123 DUPCLOSURE                       R20 K29 [PROTO_0]
      124 CAPTURE                          VAL R1
      125 DUPCLOSURE                       R21 K30 [PROTO_1]
      126 CAPTURE                          VAL R2
      127 SETTABLEKS                       R21 R19 K31 ["getStudioCamera"]
      129 DUPCLOSURE                       R21 K32 [PROTO_2]
      130 CAPTURE                          VAL R18
      131 CAPTURE                          VAL R14
      132 DUPCLOSURE                       R22 K33 [PROTO_3]
      133 CAPTURE                          VAL R13
      134 CAPTURE                          VAL R17
      135 DUPCLOSURE                       R23 K34 [PROTO_4]
      136 CAPTURE                          VAL R18
      137 CAPTURE                          VAL R14
      138 CAPTURE                          VAL R13
      139 CAPTURE                          VAL R17
      140 CAPTURE                          VAL R9
      141 DUPCLOSURE                       R24 K35 [PROTO_6]
      142 CAPTURE                          VAL R4
      143 DUPCLOSURE                       R25 K36 [PROTO_9]
      144 CAPTURE                          VAL R4
      145 CAPTURE                          VAL R15
      146 CAPTURE                          VAL R7
      147 CAPTURE                          VAL R13
      148 CAPTURE                          VAL R17
      149 CAPTURE                          VAL R16
      150 CAPTURE                          VAL R23
      151 CAPTURE                          VAL R11
      152 SETTABLEKS                       R25 R19 K37 ["prepareSourceAsync"]
      154 DUPCLOSURE                       R25 K38 [PROTO_10]
      155 CAPTURE                          VAL R7
      156 CAPTURE                          VAL R10
      157 CAPTURE                          VAL R12
      158 CAPTURE                          VAL R20
      159 CAPTURE                          VAL R3
      160 CAPTURE                          VAL R5
      161 CAPTURE                          VAL R13
      162 CAPTURE                          VAL R17
      163 CAPTURE                          VAL R9
      164 CAPTURE                          VAL R18
      165 CAPTURE                          VAL R14
      166 CAPTURE                          VAL R6
      167 SETTABLEKS                       R25 R19 K39 ["computeStudioCameraAsync"]
      169 RETURN                           R19 1
