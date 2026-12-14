PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildServices"]
        3 DUPTABLE                         R2 K2 [{"environment"}]
        4 SETTABLEKS                       R0 R2 K1 ["environment"]
        6 CALL                             R1 1 -1
        7 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 SETTABLE                         R1 R2 R0
        2 GETUPVAL                         R2 1
        3 GETUPVAL                         R4 2
        4 GETTABLEKS                       R4 R4 K0 ["Field"]
        6 GETTABLEKS                       R4 R4 K1 ["Images"]
        8 GETUPVAL                         R5 3
        9 GETUPVAL                         R7 0
       10 NAMECALL                         R5 R5 K2 ["JSONEncode"]
       12 CALL                             R5 2 -1
       13 NAMECALL                         R2 R2 K3 ["Set"]
       15 CALL                             R2 -1 0
       16 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getOrCreate"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Scope"]
        6 MOVE                             R3 R0
        7 CALL                             R1 2 1
        8 GETIMPORT                        R2 K4 [table.create]
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K5 ["PreviewCarousel"]
       13 GETTABLEKS                       R3 R3 K6 ["IMAGE_COUNT"]
       15 LOADK                            R4 K7 [""]
       16 CALL                             R2 2 1
       17 GETUPVAL                         R5 1
       18 GETTABLEKS                       R5 R5 K8 ["Field"]
       20 GETTABLEKS                       R5 R5 K9 ["Images"]
       22 GETUPVAL                         R6 3
       23 MOVE                             R8 R2
       24 NAMECALL                         R6 R6 K10 ["JSONEncode"]
       26 CALL                             R6 2 -1
       27 NAMECALL                         R3 R1 K11 ["Set"]
       29 CALL                             R3 -1 0
       30 NEWCLOSURE                       R3 P0
       31 CAPTURE                          VAL R2
       32 CAPTURE                          VAL R1
       33 CAPTURE                          UPVAL U1
       34 CAPTURE                          UPVAL U3
       35 RETURN                           R3 1

PROTO_3:
        0 GETTABLEKS                       R2 R0 K0 ["hintImage"]
        2 LOADNIL                          R3
        3 LOADNIL                          R4
        4 JUMPIFNOT                        R2 ; [+12]
        5 GETUPVAL                         R5 0
        6 GETIMPORT                        R7 K3 [buffer.fromstring]
        8 GETTABLEKS                       R8 R2 K4 ["data"]
       10 CALL                             R7 1 -1
       11 NAMECALL                         R5 R5 K5 ["Base64Decode"]
       13 CALL                             R5 -1 1
       14 MOVE                             R3 R5
       15 GETTABLEKS                       R4 R2 K6 ["mimeType"]
       17 LOADNIL                          R5
       18 GETUPVAL                         R6 1
       19 GETTABLEKS                       R6 R6 K7 ["FFlagAssistantTextureGenHintImageAssetUpload"]
       21 JUMPIFNOT                        R6 ; [+36]
       22 JUMPIFEQKNIL                     R3 ; [+35]
       24 GETTABLEKS                       R6 R0 K8 ["texturePreviewReference"]
       26 JUMPIFNOTEQKNIL                  R6 ; [+31]
       28 GETUPVAL                         R7 2
       29 MOVE                             R8 R1
       30 GETIMPORT                        R9 K10 [buffer.tostring]
       32 MOVE                             R10 R3
       33 CALL                             R9 1 1
       34 LOADK                            R10 K11 ["TextureGenHintImage"]
       35 LOADK                            R11 K12 ["Hint image for texture generation"]
       36 FASTPCALL                        pcall 5 ; [+2]
       37 GETIMPORT                        R6 K14 [pcall]
       39 CALL                             R6 5 2
       40 JUMPIFNOT                        R6 ; [+9]
       41 FASTCALL1                        TYPEOF R7 ; [+3]
       42 MOVE                             R9 R7
       43 GETIMPORT                        R8 K16 [typeof]
       45 CALL                             R8 1 1
       46 JUMPIFNOTEQKS                    R8 K17 ["number"] ; [+3]
       48 MOVE                             R5 R7
       49 JUMP                             ; [+8]
       50 GETIMPORT                        R8 K19 [warn]
       52 LOADK                            R9 K20 ["[TextureGen] hint image asset upload failed:"]
       53 JUMPIFNOT                        R6 ; [+2]
       54 LOADK                            R10 K21 ["no AssetId"]
       55 JUMP                             ; [+1]
       56 MOVE                             R10 R7
       57 CALL                             R8 2 0
       58 LOADNIL                          R6
       59 GETTABLEKS                       R7 R0 K22 ["selectedUniqueId"]
       61 JUMPIFEQKNIL                     R7 ; [+21]
       63 GETUPVAL                         R8 1
       64 GETTABLEKS                       R8 R8 K23 ["FFlagAssistantTextureGenMcpPreviewReference"]
       66 JUMPIFNOT                        R8 ; [+6]
       67 GETTABLEKS                       R9 R0 K8 ["texturePreviewReference"]
       69 JUMPIFNOTEQKNIL                  R9 ; [+2]
       71 LOADB                            R8 0 +1
       72 LOADB                            R8 1
       73 GETTABLEKS                       R9 R0 K24 ["cameraExtrinsic"]
       75 JUMPIFNOTEQKNIL                  R9 ; [+2]
       77 JUMPIFNOT                        R8 ; [+2]
       78 GETUPVAL                         R9 3
       79 GETTABLE                         R6 R9 R7
       80 GETUPVAL                         R9 3
       81 LOADNIL                          R10
       82 SETTABLE                         R10 R9 R7
       83 GETUPVAL                         R8 4
       84 GETTABLEKS                       R8 R8 K25 ["TextureGenOps"]
       86 GETTABLEKS                       R8 R8 K26 ["generateTextureAsync"]
       88 DUPTABLE                         R9 K39 [{"requestId", "textPrompt", "selectedUniqueId", "hintImage", "hintImageContentType", "hintImageAssetId", "model", "telemetryContext", "cameraExtrinsic", "cameraIntrinsic", "texturePreviewReference", "autoSelectView", "keepExistingUv", "cachedExport", "cachedAssetId", "cachedAssetScale"}]
       89 GETTABLEKS                       R10 R0 K27 ["requestId"]
       91 SETTABLEKS                       R10 R9 K27 ["requestId"]
       93 GETTABLEKS                       R10 R0 K28 ["textPrompt"]
       95 SETTABLEKS                       R10 R9 K28 ["textPrompt"]
       97 GETTABLEKS                       R10 R0 K22 ["selectedUniqueId"]
       99 SETTABLEKS                       R10 R9 K22 ["selectedUniqueId"]
      101 SETTABLEKS                       R3 R9 K0 ["hintImage"]
      103 SETTABLEKS                       R4 R9 K29 ["hintImageContentType"]
      105 SETTABLEKS                       R5 R9 K30 ["hintImageAssetId"]
      107 GETTABLEKS                       R10 R0 K31 ["model"]
      109 SETTABLEKS                       R10 R9 K31 ["model"]
      111 DUPTABLE                         R10 K43 [{"surface", "isManualRun", "conversationId"}]
      112 GETUPVAL                         R11 4
      113 GETTABLEKS                       R11 R11 K44 ["Gen3dTypes"]
      115 GETTABLEKS                       R11 R11 K45 ["Enums"]
      117 GETTABLEKS                       R11 R11 K46 ["TextureGenSurface"]
      119 GETTABLEKS                       R11 R11 K47 ["Assistant"]
      121 SETTABLEKS                       R11 R10 K40 ["surface"]
      123 GETTABLEKS                       R11 R0 K41 ["isManualRun"]
      125 SETTABLEKS                       R11 R10 K41 ["isManualRun"]
      127 GETTABLEKS                       R11 R0 K42 ["conversationId"]
      129 SETTABLEKS                       R11 R10 K42 ["conversationId"]
      131 SETTABLEKS                       R10 R9 K32 ["telemetryContext"]
      133 GETTABLEKS                       R10 R0 K24 ["cameraExtrinsic"]
      135 SETTABLEKS                       R10 R9 K24 ["cameraExtrinsic"]
      137 GETTABLEKS                       R10 R0 K33 ["cameraIntrinsic"]
      139 SETTABLEKS                       R10 R9 K33 ["cameraIntrinsic"]
      141 GETTABLEKS                       R10 R0 K8 ["texturePreviewReference"]
      143 SETTABLEKS                       R10 R9 K8 ["texturePreviewReference"]
      145 GETTABLEKS                       R10 R0 K34 ["autoSelectView"]
      147 SETTABLEKS                       R10 R9 K34 ["autoSelectView"]
      149 GETTABLEKS                       R10 R0 K35 ["keepExistingUv"]
      151 SETTABLEKS                       R10 R9 K35 ["keepExistingUv"]
      153 JUMPIFNOT                        R6 ; [+3]
      154 GETTABLEKS                       R10 R6 K36 ["cachedExport"]
      156 JUMP                             ; [+1]
      157 LOADNIL                          R10
      158 SETTABLEKS                       R10 R9 K36 ["cachedExport"]
      160 JUMPIFNOT                        R6 ; [+3]
      161 GETTABLEKS                       R10 R6 K48 ["assetId"]
      163 JUMP                             ; [+1]
      164 LOADNIL                          R10
      165 SETTABLEKS                       R10 R9 K37 ["cachedAssetId"]
      167 JUMPIFNOT                        R6 ; [+3]
      168 GETTABLEKS                       R10 R6 K49 ["assetScale"]
      170 JUMP                             ; [+1]
      171 LOADNIL                          R10
      172 SETTABLEKS                       R10 R9 K38 ["cachedAssetScale"]
      174 GETUPVAL                         R10 5
      175 GETTABLEKS                       R10 R10 K50 ["buildServices"]
      177 DUPTABLE                         R11 K52 [{"environment"}]
      178 SETTABLEKS                       R1 R11 K51 ["environment"]
      180 CALL                             R10 1 1
      181 GETUPVAL                         R11 6
      182 DUPTABLE                         R12 K54 [{"setPreviewImage"}]
      183 GETUPVAL                         R13 7
      184 GETTABLEKS                       R14 R0 K27 ["requestId"]
      186 CALL                             R13 1 1
      187 SETTABLEKS                       R13 R12 K53 ["setPreviewImage"]
      189 CALL                             R8 4 -1
      190 RETURN                           R8 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["TextureGenOps"]
        3 GETTABLEKS                       R1 R1 K1 ["cancelGenerationAsync"]
        5 MOVE                             R2 R0
        6 GETUPVAL                         R3 1
        7 CALL                             R1 2 0
        8 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["TextureGenOps"]
        3 GETTABLEKS                       R2 R2 K1 ["insertTexturedModelAsync"]
        5 DUPTABLE                         R3 K6 [{["requestId"], ["replaceInPlace"] = True, ["useSourceMeshCFrameForPivot"]}]
        6 GETTABLEKS                       R4 R0 K2 ["requestId"]
        8 SETTABLEKS                       R4 R3 K2 ["requestId"]
       10 GETUPVAL                         R4 1
       11 GETTABLEKS                       R4 R4 K7 ["FFlagAssistantTextureGenUseSourceMeshCFrame"]
       13 SETTABLEKS                       R4 R3 K5 ["useSourceMeshCFrameForPivot"]
       15 GETUPVAL                         R4 2
       16 GETTABLEKS                       R4 R4 K8 ["buildServices"]
       18 DUPTABLE                         R5 K10 [{"environment"}]
       19 SETTABLEKS                       R1 R5 K9 ["environment"]
       21 CALL                             R4 1 1
       22 GETUPVAL                         R5 3
       23 CALL                             R2 3 0
       24 GETUPVAL                         R2 0
       25 GETTABLEKS                       R2 R2 K11 ["getFFlagGen3dTextureGenReapplyMeshInPlace"]
       27 CALL                             R2 0 1
       28 JUMPIFNOT                        R2 ; [+12]
       29 GETUPVAL                         R2 0
       30 GETTABLEKS                       R2 R2 K0 ["TextureGenOps"]
       32 GETTABLEKS                       R2 R2 K12 ["releaseRevertSnapshot"]
       34 DUPTABLE                         R3 K13 [{"requestId"}]
       35 GETTABLEKS                       R4 R0 K2 ["requestId"]
       37 SETTABLEKS                       R4 R3 K2 ["requestId"]
       39 GETUPVAL                         R4 3
       40 CALL                             R2 2 0
       41 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Selection"]
        3 GETTABLEKS                       R1 R1 K1 ["getSelectedMeshRef"]
        5 GETUPVAL                         R2 1
        6 MOVE                             R3 R0
        7 CALL                             R2 1 -1
        8 CALL                             R1 -1 -1
        9 RETURN                           R1 -1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["buildServices"]
        3 DUPTABLE                         R3 K2 [{"environment"}]
        4 SETTABLEKS                       R1 R3 K1 ["environment"]
        6 CALL                             R2 1 1
        7 GETTABLEKS                       R3 R2 K3 ["instances"]
        9 GETTABLEKS                       R3 R3 K4 ["getInstanceFromUniqueId"]
       11 GETTABLEKS                       R4 R0 K5 ["uniqueId"]
       13 CALL                             R3 1 1
       14 LOADB                            R4 0
       15 JUMPIFEQKNIL                     R3 ; [+8]
       17 GETUPVAL                         R4 1
       18 GETTABLEKS                       R4 R4 K6 ["Selection"]
       20 GETTABLEKS                       R4 R4 K7 ["isTextureableInstance"]
       22 MOVE                             R5 R3
       23 CALL                             R4 1 1
       24 RETURN                           R4 1

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["TextureGenOps"]
        3 GETTABLEKS                       R2 R2 K1 ["captureSourceInstanceImageAsync"]
        5 DUPTABLE                         R3 K3 [{"selectedUniqueId"}]
        6 GETTABLEKS                       R4 R0 K2 ["selectedUniqueId"]
        8 SETTABLEKS                       R4 R3 K2 ["selectedUniqueId"]
       10 GETUPVAL                         R4 1
       11 MOVE                             R5 R1
       12 CALL                             R4 1 -1
       13 CALL                             R2 -1 -1
       14 RETURN                           R2 -1

PROTO_9:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["buildServices"]
        3 DUPTABLE                         R3 K2 [{"environment"}]
        4 SETTABLEKS                       R1 R3 K1 ["environment"]
        6 CALL                             R2 1 1
        7 GETTABLEKS                       R3 R2 K3 ["instances"]
        9 GETTABLEKS                       R3 R3 K4 ["getInstanceFromUniqueId"]
       11 GETTABLEKS                       R4 R0 K5 ["selectedUniqueId"]
       13 CALL                             R3 1 1
       14 JUMPIFNOT                        R3 ; [+8]
       15 GETUPVAL                         R4 1
       16 GETTABLEKS                       R4 R4 K6 ["Selection"]
       18 GETTABLEKS                       R4 R4 K7 ["isTextureableInstance"]
       20 MOVE                             R5 R3
       21 CALL                             R4 1 1
       22 JUMPIF                           R4 ; [+2]
       23 LOADNIL                          R4
       24 RETURN                           R4 1
       25 GETUPVAL                         R4 1
       26 GETTABLEKS                       R4 R4 K8 ["TextureGenOps"]
       28 GETTABLEKS                       R4 R4 K9 ["captureSourceInstanceImageAsync"]
       30 DUPTABLE                         R5 K10 [{"selectedUniqueId"}]
       31 GETTABLEKS                       R6 R0 K5 ["selectedUniqueId"]
       33 SETTABLEKS                       R6 R5 K5 ["selectedUniqueId"]
       35 MOVE                             R6 R2
       36 CALL                             R4 2 1
       37 GETUPVAL                         R5 1
       38 GETTABLEKS                       R5 R5 K11 ["TexturePreviewSourceOps"]
       40 GETTABLEKS                       R5 R5 K12 ["prepareSourceAsync"]
       42 MOVE                             R6 R3
       43 GETTABLEKS                       R7 R2 K13 ["meshGen"]
       45 CALL                             R5 2 1
       46 GETUPVAL                         R6 2
       47 GETTABLEKS                       R7 R0 K5 ["selectedUniqueId"]
       49 SETTABLE                         R5 R6 R7
       50 LOADNIL                          R6
       51 LOADNIL                          R7
       52 GETUPVAL                         R8 1
       53 GETTABLEKS                       R8 R8 K11 ["TexturePreviewSourceOps"]
       55 GETTABLEKS                       R8 R8 K14 ["getStudioCamera"]
       57 CALL                             R8 0 1
       58 JUMPIFEQKNIL                     R8 ; [+11]
       60 GETUPVAL                         R9 1
       61 GETTABLEKS                       R9 R9 K11 ["TexturePreviewSourceOps"]
       63 GETTABLEKS                       R9 R9 K15 ["computeStudioCameraAsync"]
       65 MOVE                             R10 R3
       66 MOVE                             R11 R8
       67 CALL                             R9 2 2
       68 MOVE                             R6 R9
       69 MOVE                             R7 R10
       70 DUPTABLE                         R9 K21 [{"seedImageBase64", "glbBase64", "assetId", "cameraExtrinsic", "cameraIntrinsic"}]
       71 JUMPIFNOT                        R4 ; [+3]
       72 GETTABLEKS                       R10 R4 K22 ["imageBase64"]
       74 JUMP                             ; [+1]
       75 LOADNIL                          R10
       76 SETTABLEKS                       R10 R9 K16 ["seedImageBase64"]
       78 GETTABLEKS                       R11 R5 K23 ["glb"]
       80 JUMPIFNOT                        R11 ; [+13]
       81 GETIMPORT                        R10 K26 [buffer.tostring]
       83 GETUPVAL                         R11 3
       84 GETIMPORT                        R13 K28 [buffer.fromstring]
       86 GETTABLEKS                       R14 R5 K23 ["glb"]
       88 CALL                             R13 1 -1
       89 NAMECALL                         R11 R11 K29 ["Base64Encode"]
       91 CALL                             R11 -1 -1
       92 CALL                             R10 -1 1
       93 JUMP                             ; [+1]
       94 LOADNIL                          R10
       95 SETTABLEKS                       R10 R9 K17 ["glbBase64"]
       97 GETTABLEKS                       R10 R5 K18 ["assetId"]
       99 SETTABLEKS                       R10 R9 K18 ["assetId"]
      101 SETTABLEKS                       R6 R9 K19 ["cameraExtrinsic"]
      103 SETTABLEKS                       R7 R9 K20 ["cameraIntrinsic"]
      105 RETURN                           R9 1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R0 2 -1
        4 RETURN                           R0 -1

PROTO_11:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["run"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R1
        6 CAPTURE                          UPVAL U2
        7 CALL                             R2 1 -1
        8 RETURN                           R2 -1

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["TextureGenOps"]
        4 GETTABLEKS                       R1 R1 K1 ["cancelGenerationAsync"]
        6 MOVE                             R2 R0
        7 GETUPVAL                         R3 2
        8 CALL                             R1 2 0
        9 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["cancel"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          VAL R1
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CALL                             R2 1 0
        8 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 GETUPVAL                         R4 1
        3 CALL                             R2 2 0
        4 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 -1
        3 RETURN                           R0 -1

PROTO_16:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 GETTABLEKS                       R4 R4 K0 ["buildServices"]
        4 DUPTABLE                         R5 K2 [{"environment"}]
        5 SETTABLEKS                       R3 R5 K1 ["environment"]
        7 CALL                             R4 1 1
        8 GETTABLEKS                       R5 R4 K3 ["instances"]
       10 GETTABLEKS                       R5 R5 K4 ["getInstanceFromUniqueId"]
       12 GETTABLEKS                       R6 R1 K5 ["uniqueId"]
       14 CALL                             R5 1 1
       15 LOADB                            R2 0
       16 JUMPIFEQKNIL                     R5 ; [+9]
       18 GETUPVAL                         R6 2
       19 GETTABLEKS                       R6 R6 K6 ["Selection"]
       21 GETTABLEKS                       R6 R6 K7 ["isTextureableInstance"]
       23 MOVE                             R7 R5
       24 CALL                             R6 1 1
       25 MOVE                             R2 R6
       26 RETURN                           R2 1

PROTO_17:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 GETUPVAL                         R4 1
        3 CALL                             R2 2 -1
        4 RETURN                           R2 -1

PROTO_18:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 GETUPVAL                         R4 1
        3 CALL                             R2 2 1
        4 RETURN                           R2 1

PROTO_19:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["new"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 GETUPVAL                         R3 1
        6 CALL                             R3 0 1
        7 GETUPVAL                         R4 2
        8 GETTABLEKS                       R4 R4 K0 ["new"]
       10 CALL                             R4 0 1
       11 GETTABLEKS                       R7 R2 K1 ["generateTexture"]
       13 NEWCLOSURE                       R9 P0
       14 CAPTURE                          VAL R3
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          VAL R1
       17 NAMECALL                         R7 R7 K2 ["Connect"]
       19 CALL                             R7 2 -1
       20 NAMECALL                         R5 R4 K3 ["Add"]
       22 CALL                             R5 -1 0
       23 GETTABLEKS                       R7 R2 K4 ["cancelGeneration"]
       25 NEWCLOSURE                       R9 P1
       26 CAPTURE                          VAL R3
       27 CAPTURE                          UPVAL U4
       28 CAPTURE                          UPVAL U5
       29 NAMECALL                         R7 R7 K2 ["Connect"]
       31 CALL                             R7 2 -1
       32 NAMECALL                         R5 R4 K3 ["Add"]
       34 CALL                             R5 -1 0
       35 GETTABLEKS                       R7 R2 K5 ["insertTexturedModel"]
       37 NEWCLOSURE                       R9 P2
       38 CAPTURE                          UPVAL U6
       39 CAPTURE                          VAL R1
       40 NAMECALL                         R7 R7 K2 ["Connect"]
       42 CALL                             R7 2 -1
       43 NAMECALL                         R5 R4 K3 ["Add"]
       45 CALL                             R5 -1 0
       46 GETTABLEKS                       R7 R2 K6 ["getSelectedMeshRef"]
       48 NEWCLOSURE                       R9 P3
       49 CAPTURE                          UPVAL U7
       50 CAPTURE                          VAL R1
       51 NAMECALL                         R7 R7 K2 ["Connect"]
       53 CALL                             R7 2 -1
       54 NAMECALL                         R5 R4 K3 ["Add"]
       56 CALL                             R5 -1 0
       57 GETTABLEKS                       R7 R2 K7 ["isTextureableInstance"]
       59 NEWCLOSURE                       R9 P4
       60 CAPTURE                          VAL R1
       61 CAPTURE                          UPVAL U8
       62 CAPTURE                          UPVAL U4
       63 NAMECALL                         R7 R7 K2 ["Connect"]
       65 CALL                             R7 2 -1
       66 NAMECALL                         R5 R4 K3 ["Add"]
       68 CALL                             R5 -1 0
       69 GETTABLEKS                       R7 R2 K8 ["captureSourceInstanceImage"]
       71 NEWCLOSURE                       R9 P5
       72 CAPTURE                          UPVAL U9
       73 CAPTURE                          VAL R1
       74 NAMECALL                         R7 R7 K2 ["Connect"]
       76 CALL                             R7 2 -1
       77 NAMECALL                         R5 R4 K3 ["Add"]
       79 CALL                             R5 -1 0
       80 GETTABLEKS                       R7 R2 K9 ["prepareTexturePreview"]
       82 NEWCLOSURE                       R9 P6
       83 CAPTURE                          UPVAL U10
       84 CAPTURE                          VAL R1
       85 NAMECALL                         R7 R7 K2 ["Connect"]
       87 CALL                             R7 2 -1
       88 NAMECALL                         R5 R4 K3 ["Add"]
       90 CALL                             R5 -1 0
       91 GETTABLEKS                       R5 R1 K10 ["Destroying"]
       93 NEWCLOSURE                       R7 P7
       94 CAPTURE                          VAL R4
       95 NAMECALL                         R5 R5 K11 ["Once"]
       97 CALL                             R5 2 0
       98 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["EncodingService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K5 [game]
       15 LOADK                            R4 K8 ["HttpService"]
       16 NAMECALL                         R2 R2 K7 ["GetService"]
       18 CALL                             R2 2 1
       19 GETTABLEKS                       R3 R0 K9 ["Parent"]
       21 GETIMPORT                        R4 K11 [require]
       23 GETTABLEKS                       R5 R3 K12 ["Bin"]
       25 CALL                             R4 1 1
       26 GETIMPORT                        R5 K11 [require]
       28 GETTABLEKS                       R6 R3 K13 ["DMNetworking"]
       30 CALL                             R5 1 1
       31 GETIMPORT                        R6 K11 [require]
       33 GETTABLEKS                       R7 R3 K14 ["Gen3dCore"]
       35 CALL                             R6 1 1
       36 GETIMPORT                        R7 K11 [require]
       38 GETTABLEKS                       R8 R0 K15 ["Guest"]
       40 GETTABLEKS                       R8 R8 K16 ["Environment"]
       42 CALL                             R7 1 1
       43 GETIMPORT                        R8 K11 [require]
       45 GETTABLEKS                       R9 R0 K17 ["Flags"]
       47 CALL                             R8 1 1
       48 GETIMPORT                        R9 K11 [require]
       50 GETTABLEKS                       R10 R0 K18 ["Util"]
       52 GETTABLEKS                       R10 R10 K19 ["Gen3dUtils"]
       54 GETTABLEKS                       R10 R10 K20 ["Gen3dServicesBuilder"]
       56 CALL                             R9 1 1
       57 GETIMPORT                        R10 K11 [require]
       59 GETTABLEKS                       R11 R0 K18 ["Util"]
       61 GETTABLEKS                       R11 R11 K21 ["InstanceChannel"]
       63 GETTABLEKS                       R11 R11 K21 ["InstanceChannel"]
       65 CALL                             R10 1 1
       66 GETIMPORT                        R11 K11 [require]
       68 GETTABLEKS                       R12 R0 K18 ["Util"]
       70 GETTABLEKS                       R12 R12 K22 ["TextureGen"]
       72 GETTABLEKS                       R12 R12 K23 ["TextureGenChannel"]
       74 CALL                             R11 1 1
       75 GETIMPORT                        R12 K11 [require]
       77 GETTABLEKS                       R13 R0 K24 ["Remotes"]
       79 GETTABLEKS                       R13 R13 K25 ["TextureGenRemotes"]
       81 CALL                             R12 1 1
       82 GETIMPORT                        R13 K11 [require]
       84 GETTABLEKS                       R14 R0 K18 ["Util"]
       86 GETTABLEKS                       R14 R14 K22 ["TextureGen"]
       88 GETTABLEKS                       R14 R14 K26 ["TextureGenTypes"]
       90 CALL                             R13 1 1
       91 GETIMPORT                        R14 K11 [require]
       93 GETTABLEKS                       R15 R0 K18 ["Util"]
       95 GETTABLEKS                       R15 R15 K27 ["createCancellableHandlers"]
       97 CALL                             R14 1 1
       98 GETIMPORT                        R15 K11 [require]
      100 GETTABLEKS                       R16 R0 K18 ["Util"]
      102 GETTABLEKS                       R16 R16 K28 ["ImageAssetUpload"]
      104 CALL                             R15 1 1
      105 GETTABLEKS                       R16 R6 K29 ["createGenerationSessions"]
      107 CALL                             R16 0 1
      108 NEWTABLE                         R17 0 0
      110 DUPCLOSURE                       R18 K30 [PROTO_0]
      111 CAPTURE                          VAL R9
      112 DUPCLOSURE                       R19 K31 [PROTO_2]
      113 CAPTURE                          VAL R10
      114 CAPTURE                          VAL R11
      115 CAPTURE                          VAL R6
      116 CAPTURE                          VAL R2
      117 DUPCLOSURE                       R20 K32 [PROTO_3]
      118 CAPTURE                          VAL R1
      119 CAPTURE                          VAL R8
      120 CAPTURE                          VAL R15
      121 CAPTURE                          VAL R17
      122 CAPTURE                          VAL R6
      123 CAPTURE                          VAL R9
      124 CAPTURE                          VAL R16
      125 CAPTURE                          VAL R19
      126 DUPCLOSURE                       R21 K33 [PROTO_4]
      127 CAPTURE                          VAL R6
      128 CAPTURE                          VAL R16
      129 DUPCLOSURE                       R22 K34 [PROTO_5]
      130 CAPTURE                          VAL R6
      131 CAPTURE                          VAL R8
      132 CAPTURE                          VAL R9
      133 CAPTURE                          VAL R16
      134 DUPCLOSURE                       R23 K35 [PROTO_6]
      135 CAPTURE                          VAL R6
      136 CAPTURE                          VAL R18
      137 DUPCLOSURE                       R24 K36 [PROTO_7]
      138 CAPTURE                          VAL R9
      139 CAPTURE                          VAL R6
      140 DUPCLOSURE                       R25 K37 [PROTO_8]
      141 CAPTURE                          VAL R6
      142 CAPTURE                          VAL R18
      143 DUPCLOSURE                       R26 K38 [PROTO_9]
      144 CAPTURE                          VAL R9
      145 CAPTURE                          VAL R6
      146 CAPTURE                          VAL R17
      147 CAPTURE                          VAL R1
      148 DUPCLOSURE                       R27 K39 [PROTO_20]
      149 CAPTURE                          VAL R12
      150 CAPTURE                          VAL R14
      151 CAPTURE                          VAL R4
      152 CAPTURE                          VAL R20
      153 CAPTURE                          VAL R6
      154 CAPTURE                          VAL R16
      155 CAPTURE                          VAL R22
      156 CAPTURE                          VAL R23
      157 CAPTURE                          VAL R9
      158 CAPTURE                          VAL R25
      159 CAPTURE                          VAL R26
      160 DUPTABLE                         R28 K41 [{"connectRemotes"}]
      161 SETTABLEKS                       R27 R28 K40 ["connectRemotes"]
      163 RETURN                           R28 1
