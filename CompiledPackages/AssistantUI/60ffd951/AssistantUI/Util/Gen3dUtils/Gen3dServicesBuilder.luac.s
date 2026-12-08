PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["segmentMesh"]
        3 GETTABLEKS                       R1 R1 K1 ["getStatusAsync"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 DUPTABLE                         R2 K5 [{"status", "modelGlbUrl", "modelRbxmUrl"}]
        8 GETTABLEKS                       R3 R1 K2 ["status"]
       10 SETTABLEKS                       R3 R2 K2 ["status"]
       12 GETTABLEKS                       R3 R1 K3 ["modelGlbUrl"]
       14 SETTABLEKS                       R3 R2 K3 ["modelGlbUrl"]
       16 GETTABLEKS                       R3 R1 K4 ["modelRbxmUrl"]
       18 SETTABLEKS                       R3 R2 K4 ["modelRbxmUrl"]
       20 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["textureGeneration"]
        3 GETTABLEKS                       R1 R1 K1 ["getStatusAsync"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 DUPTABLE                         R2 K5 [{"status", "modelGlbUrl", "modelRbxmUrl"}]
        8 GETTABLEKS                       R3 R1 K2 ["status"]
       10 SETTABLEKS                       R3 R2 K2 ["status"]
       12 GETTABLEKS                       R3 R1 K3 ["modelGlbUrl"]
       14 SETTABLEKS                       R3 R2 K3 ["modelGlbUrl"]
       16 GETTABLEKS                       R3 R1 K4 ["modelRbxmUrl"]
       18 SETTABLEKS                       R3 R2 K4 ["modelRbxmUrl"]
       20 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["tools"]
        3 GETTABLEKS                       R2 R2 K1 ["screenCapture"]
        5 GETTABLEKS                       R2 R2 K2 ["getImageDataBase64Async"]
        7 MOVE                             R3 R0
        8 DUPTABLE                         R4 K4 [{"format"}]
        9 GETTABLEKS                       R5 R1 K3 ["format"]
       11 SETTABLEKS                       R5 R4 K3 ["format"]
       13 CALL                             R2 2 -1
       14 RETURN                           R2 -1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["environment"]
        2 DUPTABLE                         R2 K10 [{"selection", "instances", "segmentMesh", "textureGeneration", "meshGen", "preview", "recording", "translator", "eventLogger"}]
        3 GETTABLEKS                       R3 R1 K1 ["selection"]
        5 SETTABLEKS                       R3 R2 K1 ["selection"]
        7 DUPTABLE                         R3 K13 [{"getUniqueId", "getInstanceFromUniqueId"}]
        8 GETTABLEKS                       R4 R1 K2 ["instances"]
       10 GETTABLEKS                       R4 R4 K11 ["getUniqueId"]
       12 SETTABLEKS                       R4 R3 K11 ["getUniqueId"]
       14 GETTABLEKS                       R4 R1 K2 ["instances"]
       16 GETTABLEKS                       R4 R4 K12 ["getInstanceFromUniqueId"]
       18 SETTABLEKS                       R4 R3 K12 ["getInstanceFromUniqueId"]
       20 SETTABLEKS                       R3 R2 K2 ["instances"]
       22 DUPTABLE                         R3 K18 [{"startAsync", "getStatusAsync", "publishAssetAsync", "loadAssetAsync"}]
       23 GETTABLEKS                       R4 R1 K3 ["segmentMesh"]
       25 GETTABLEKS                       R4 R4 K14 ["startAsync"]
       27 SETTABLEKS                       R4 R3 K14 ["startAsync"]
       29 NEWCLOSURE                       R4 P0
       30 CAPTURE                          VAL R1
       31 SETTABLEKS                       R4 R3 K15 ["getStatusAsync"]
       33 GETTABLEKS                       R4 R1 K3 ["segmentMesh"]
       35 GETTABLEKS                       R4 R4 K16 ["publishAssetAsync"]
       37 SETTABLEKS                       R4 R3 K16 ["publishAssetAsync"]
       39 GETTABLEKS                       R4 R1 K3 ["segmentMesh"]
       41 GETTABLEKS                       R4 R4 K17 ["loadAssetAsync"]
       43 SETTABLEKS                       R4 R3 K17 ["loadAssetAsync"]
       45 SETTABLEKS                       R3 R2 K3 ["segmentMesh"]
       47 GETTABLEKS                       R4 R1 K4 ["textureGeneration"]
       49 JUMPIFNOT                        R4 ; [+32]
       50 DUPTABLE                         R3 K20 [{"startAsync", "getStatusAsync", "publishAssetAsync", "loadAssetAsync", "capabilities"}]
       51 GETTABLEKS                       R4 R1 K4 ["textureGeneration"]
       53 GETTABLEKS                       R4 R4 K14 ["startAsync"]
       55 SETTABLEKS                       R4 R3 K14 ["startAsync"]
       57 NEWCLOSURE                       R4 P1
       58 CAPTURE                          VAL R1
       59 SETTABLEKS                       R4 R3 K15 ["getStatusAsync"]
       61 GETTABLEKS                       R4 R1 K4 ["textureGeneration"]
       63 GETTABLEKS                       R4 R4 K16 ["publishAssetAsync"]
       65 SETTABLEKS                       R4 R3 K16 ["publishAssetAsync"]
       67 GETTABLEKS                       R4 R1 K4 ["textureGeneration"]
       69 GETTABLEKS                       R4 R4 K17 ["loadAssetAsync"]
       71 SETTABLEKS                       R4 R3 K17 ["loadAssetAsync"]
       73 DUPTABLE                         R4 K22 [{"debugLog"}]
       74 GETUPVAL                         R5 0
       75 GETTABLEKS                       R5 R5 K23 ["FFlagDebugLogAssistantUI"]
       77 SETTABLEKS                       R5 R4 K21 ["debugLog"]
       79 SETTABLEKS                       R4 R3 K19 ["capabilities"]
       81 JUMP                             ; [+1]
       82 LOADNIL                          R3
       83 SETTABLEKS                       R3 R2 K4 ["textureGeneration"]
       85 DUPTABLE                         R3 K29 [{"exportInstanceToGlbAsync", "exportMeshToGlbAsync", "loadModelFromUrlAsync", "publishInstanceAsAssetAsync", "checkAssetPermissionsAsync"}]
       86 GETTABLEKS                       R4 R1 K30 ["tools"]
       88 GETTABLEKS                       R4 R4 K5 ["meshGen"]
       90 GETTABLEKS                       R4 R4 K24 ["exportInstanceToGlbAsync"]
       92 SETTABLEKS                       R4 R3 K24 ["exportInstanceToGlbAsync"]
       94 GETTABLEKS                       R4 R1 K30 ["tools"]
       96 GETTABLEKS                       R4 R4 K5 ["meshGen"]
       98 GETTABLEKS                       R4 R4 K25 ["exportMeshToGlbAsync"]
      100 SETTABLEKS                       R4 R3 K25 ["exportMeshToGlbAsync"]
      102 GETTABLEKS                       R4 R1 K30 ["tools"]
      104 GETTABLEKS                       R4 R4 K5 ["meshGen"]
      106 GETTABLEKS                       R4 R4 K26 ["loadModelFromUrlAsync"]
      108 SETTABLEKS                       R4 R3 K26 ["loadModelFromUrlAsync"]
      110 GETUPVAL                         R5 1
      111 GETTABLEKS                       R5 R5 K31 ["getFFlagGen3dTextureGenAssetIdUpload"]
      113 CALL                             R5 0 1
      114 JUMPIF                           R5 ; [+5]
      115 GETUPVAL                         R5 1
      116 GETTABLEKS                       R5 R5 K32 ["getFFlagGen3dSegmentMeshAssetIdUpload"]
      118 CALL                             R5 0 1
      119 JUMPIFNOT                        R5 ; [+7]
      120 GETTABLEKS                       R4 R1 K30 ["tools"]
      122 GETTABLEKS                       R4 R4 K5 ["meshGen"]
      124 GETTABLEKS                       R4 R4 K27 ["publishInstanceAsAssetAsync"]
      126 JUMP                             ; [+1]
      127 LOADNIL                          R4
      128 SETTABLEKS                       R4 R3 K27 ["publishInstanceAsAssetAsync"]
      130 GETTABLEKS                       R4 R1 K30 ["tools"]
      132 GETTABLEKS                       R4 R4 K5 ["meshGen"]
      134 GETTABLEKS                       R4 R4 K28 ["checkAssetPermissionsAsync"]
      136 SETTABLEKS                       R4 R3 K28 ["checkAssetPermissionsAsync"]
      138 SETTABLEKS                       R3 R2 K5 ["meshGen"]
      140 DUPTABLE                         R3 K36 [{"captureSinglePreviewImageAsync", "capturePreviewImages", "getImageDataBase64Async"}]
      141 GETUPVAL                         R4 2
      142 GETTABLEKS                       R4 R4 K33 ["captureSinglePreviewImageAsync"]
      144 SETTABLEKS                       R4 R3 K33 ["captureSinglePreviewImageAsync"]
      146 GETUPVAL                         R4 2
      147 GETTABLEKS                       R4 R4 K34 ["capturePreviewImages"]
      149 SETTABLEKS                       R4 R3 K34 ["capturePreviewImages"]
      151 NEWCLOSURE                       R4 P2
      152 CAPTURE                          VAL R1
      153 SETTABLEKS                       R4 R3 K35 ["getImageDataBase64Async"]
      155 SETTABLEKS                       R3 R2 K6 ["preview"]
      157 DUPTABLE                         R3 K39 [{"startRecording", "endRecording"}]
      158 GETTABLEKS                       R4 R1 K37 ["startRecording"]
      160 SETTABLEKS                       R4 R3 K37 ["startRecording"]
      162 GETTABLEKS                       R4 R1 K38 ["endRecording"]
      164 SETTABLEKS                       R4 R3 K38 ["endRecording"]
      166 SETTABLEKS                       R3 R2 K7 ["recording"]
      168 GETUPVAL                         R3 3
      169 SETTABLEKS                       R3 R2 K8 ["translator"]
      171 DUPTABLE                         R3 K41 [{"logTextureGenCompleted"}]
      172 GETTABLEKS                       R4 R1 K42 ["EventLogger"]
      174 GETTABLEKS                       R4 R4 K40 ["logTextureGenCompleted"]
      176 SETTABLEKS                       R4 R3 K40 ["logTextureGenCompleted"]
      178 SETTABLEKS                       R3 R2 K9 ["eventLogger"]
      180 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R4 0
        1 MOVE                             R5 R0
        2 GETIMPORT                        R6 K2 [buffer.tostring]
        4 MOVE                             R7 R2
        5 CALL                             R6 1 1
        6 MOVE                             R8 R1
        7 LOADK                            R9 K3 ["Image"]
        8 CONCAT                           R7 R8 R9
        9 LOADK                            R9 K4 ["Reference image for "]
       10 MOVE                             R10 R1
       11 CONCAT                           R8 R9 R10
       12 FASTPCALL                        pcall 5 ; [+2]
       13 GETIMPORT                        R3 K6 [pcall]
       15 CALL                             R3 5 2
       16 JUMPIF                           R3 ; [+11]
       17 GETIMPORT                        R5 K8 [warn]
       19 LOADK                            R6 K9 ["[%*] reference image upload failed, sending bytes: %*"]
       20 MOVE                             R8 R1
       21 MOVE                             R9 R4
       22 NAMECALL                         R6 R6 K10 ["format"]
       24 CALL                             R6 3 1
       25 CALL                             R5 1 0
       26 LOADNIL                          R5
       27 RETURN                           R5 1
       28 RETURN                           R4 1

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["image"]
        2 JUMPIFNOTEQKNIL                  R1 ; [+7]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K1 ["startAsync"]
        7 MOVE                             R3 R0
        8 CALL                             R2 1 -1
        9 RETURN                           R2 -1
       10 GETUPVAL                         R3 1
       11 GETUPVAL                         R5 2
       12 MOVE                             R6 R3
       13 GETIMPORT                        R7 K4 [buffer.tostring]
       15 MOVE                             R8 R1
       16 CALL                             R7 1 1
       17 LOADK                            R8 K5 ["TexturePreviewImage"]
       18 LOADK                            R9 K6 ["Reference image for TexturePreview"]
       19 FASTPCALL                        pcall 5 ; [+2]
       20 GETIMPORT                        R4 K8 [pcall]
       22 CALL                             R4 5 2
       23 JUMPIF                           R4 ; [+10]
       24 GETIMPORT                        R6 K10 [warn]
       26 LOADK                            R7 K11 ["[TexturePreview] reference image upload failed, sending bytes: %*"]
       27 MOVE                             R9 R5
       28 NAMECALL                         R7 R7 K12 ["format"]
       30 CALL                             R7 2 1
       31 CALL                             R6 1 0
       32 LOADNIL                          R2
       33 JUMP                             ; [+1]
       34 MOVE                             R2 R5
       35 JUMPIFNOTEQKNIL                  R2 ; [+7]
       37 GETUPVAL                         R3 0
       38 GETTABLEKS                       R3 R3 K1 ["startAsync"]
       40 MOVE                             R4 R0
       41 CALL                             R3 1 -1
       42 RETURN                           R3 -1
       43 GETIMPORT                        R3 K15 [table.clone]
       45 MOVE                             R4 R0
       46 CALL                             R3 1 1
       47 LOADNIL                          R4
       48 SETTABLEKS                       R4 R3 K0 ["image"]
       50 LOADNIL                          R4
       51 SETTABLEKS                       R4 R3 K16 ["imageContentType"]
       53 SETTABLEKS                       R2 R3 K17 ["imageAssetId"]
       55 GETUPVAL                         R4 0
       56 GETTABLEKS                       R4 R4 K1 ["startAsync"]
       58 MOVE                             R5 R3
       59 CALL                             R4 1 -1
       60 RETURN                           R4 -1

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["texturePreview"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["FFlagAssistantTextureGenHintImageAssetUpload"]
        5 JUMPIF                           R2 ; [+1]
        6 RETURN                           R1 1
        7 DUPTABLE                         R2 K4 [{"getStatusAsync", "startAsync"}]
        8 GETTABLEKS                       R3 R1 K2 ["getStatusAsync"]
       10 SETTABLEKS                       R3 R2 K2 ["getStatusAsync"]
       12 NEWCLOSURE                       R3 P0
       13 CAPTURE                          VAL R1
       14 CAPTURE                          VAL R0
       15 CAPTURE                          UPVAL U1
       16 SETTABLEKS                       R3 R2 K3 ["startAsync"]
       18 RETURN                           R2 1

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["images"]
        2 JUMPIFEQKNIL                     R1 ; [+8]
        4 LENGTH                           R2 R1
        5 JUMPIFEQKN                       R2 K1 [0] ; [+5]
        7 LENGTH                           R2 R1
        8 LOADN                            R3 4
        9 JUMPIFNOTLT                      R3 R2 ; [+7]
       11 GETUPVAL                         R2 0
       12 GETTABLEKS                       R2 R2 K2 ["startAsync"]
       14 MOVE                             R3 R0
       15 CALL                             R2 1 -1
       16 RETURN                           R2 -1
       17 NEWTABLE                         R2 0 0
       19 MOVE                             R3 R1
       20 LOADNIL                          R4
       21 LOADNIL                          R5
       22 FORGPREP                         R3
       23 GETUPVAL                         R9 1
       24 GETTABLEKS                       R10 R7 K3 ["content"]
       26 GETUPVAL                         R12 2
       27 MOVE                             R13 R9
       28 GETIMPORT                        R14 K6 [buffer.tostring]
       30 MOVE                             R15 R10
       31 CALL                             R14 1 1
       32 LOADK                            R15 K7 ["ImageGenerationImage"]
       33 LOADK                            R16 K8 ["Reference image for ImageGeneration"]
       34 FASTPCALL                        pcall 5 ; [+2]
       35 GETIMPORT                        R11 K10 [pcall]
       37 CALL                             R11 5 2
       38 JUMPIF                           R11 ; [+10]
       39 GETIMPORT                        R13 K12 [warn]
       41 LOADK                            R14 K13 ["[ImageGeneration] reference image upload failed, sending bytes: %*"]
       42 MOVE                             R16 R12
       43 NAMECALL                         R14 R14 K14 ["format"]
       45 CALL                             R14 2 1
       46 CALL                             R13 1 0
       47 LOADNIL                          R8
       48 JUMP                             ; [+1]
       49 MOVE                             R8 R12
       50 JUMPIFNOTEQKNIL                  R8 ; [+7]
       52 GETUPVAL                         R9 0
       53 GETTABLEKS                       R9 R9 K2 ["startAsync"]
       55 MOVE                             R10 R0
       56 CALL                             R9 1 -1
       57 RETURN                           R9 -1
       58 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       60 MOVE                             R10 R2
       61 MOVE                             R11 R8
       62 GETIMPORT                        R9 K17 [table.insert]
       64 CALL                             R9 2 0
       65 FORGLOOP                         R3 2 ; [-43]
       67 GETIMPORT                        R3 K19 [table.clone]
       69 MOVE                             R4 R0
       70 CALL                             R3 1 1
       71 LOADNIL                          R4
       72 SETTABLEKS                       R4 R3 K0 ["images"]
       74 SETTABLEKS                       R2 R3 K20 ["imageAssetIds"]
       76 GETUPVAL                         R4 0
       77 GETTABLEKS                       R4 R4 K2 ["startAsync"]
       79 MOVE                             R5 R3
       80 CALL                             R4 1 -1
       81 RETURN                           R4 -1

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["imageGeneration"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["FFlagAssistantTextureGenHintImageAssetUpload"]
        5 JUMPIF                           R2 ; [+1]
        6 RETURN                           R1 1
        7 DUPTABLE                         R2 K4 [{"getStatusAsync", "startAsync"}]
        8 GETTABLEKS                       R3 R1 K2 ["getStatusAsync"]
       10 SETTABLEKS                       R3 R2 K2 ["getStatusAsync"]
       12 NEWCLOSURE                       R3 P0
       13 CAPTURE                          VAL R1
       14 CAPTURE                          VAL R0
       15 CAPTURE                          UPVAL U1
       16 SETTABLEKS                       R3 R2 K3 ["startAsync"]
       18 RETURN                           R2 1

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["environment"]
        2 DUPTABLE                         R2 K7 [{"imageGeneration", "texturePreview", "http", "base64EncodeAsync", "convertImageDataToTempIdAsync", "capabilities"}]
        3 GETTABLEKS                       R4 R1 K1 ["imageGeneration"]
        5 GETUPVAL                         R5 0
        6 GETTABLEKS                       R5 R5 K8 ["FFlagAssistantTextureGenHintImageAssetUpload"]
        8 JUMPIF                           R5 ; [+2]
        9 MOVE                             R3 R4
       10 JUMP                             ; [+11]
       11 DUPTABLE                         R3 K11 [{"getStatusAsync", "startAsync"}]
       12 GETTABLEKS                       R5 R4 K9 ["getStatusAsync"]
       14 SETTABLEKS                       R5 R3 K9 ["getStatusAsync"]
       16 NEWCLOSURE                       R5 P0
       17 CAPTURE                          VAL R4
       18 CAPTURE                          VAL R1
       19 CAPTURE                          UPVAL U1
       20 SETTABLEKS                       R5 R3 K10 ["startAsync"]
       22 SETTABLEKS                       R3 R2 K1 ["imageGeneration"]
       24 GETTABLEKS                       R4 R1 K2 ["texturePreview"]
       26 GETUPVAL                         R5 0
       27 GETTABLEKS                       R5 R5 K8 ["FFlagAssistantTextureGenHintImageAssetUpload"]
       29 JUMPIF                           R5 ; [+2]
       30 MOVE                             R3 R4
       31 JUMP                             ; [+11]
       32 DUPTABLE                         R3 K11 [{"getStatusAsync", "startAsync"}]
       33 GETTABLEKS                       R5 R4 K9 ["getStatusAsync"]
       35 SETTABLEKS                       R5 R3 K9 ["getStatusAsync"]
       37 NEWCLOSURE                       R5 P1
       38 CAPTURE                          VAL R4
       39 CAPTURE                          VAL R1
       40 CAPTURE                          UPVAL U1
       41 SETTABLEKS                       R5 R3 K10 ["startAsync"]
       43 SETTABLEKS                       R3 R2 K2 ["texturePreview"]
       45 DUPTABLE                         R3 K13 [{"requestAsync"}]
       46 GETTABLEKS                       R4 R1 K3 ["http"]
       48 GETTABLEKS                       R4 R4 K12 ["requestAsync"]
       50 SETTABLEKS                       R4 R3 K12 ["requestAsync"]
       52 SETTABLEKS                       R3 R2 K3 ["http"]
       54 GETTABLEKS                       R3 R1 K4 ["base64EncodeAsync"]
       56 SETTABLEKS                       R3 R2 K4 ["base64EncodeAsync"]
       58 GETTABLEKS                       R3 R1 K5 ["convertImageDataToTempIdAsync"]
       60 SETTABLEKS                       R3 R2 K5 ["convertImageDataToTempIdAsync"]
       62 DUPTABLE                         R3 K18 [{"debugLog", "abortPollOn4xx", "batchedPreview", "texturePreviewReferences"}]
       63 GETUPVAL                         R4 0
       64 GETTABLEKS                       R4 R4 K19 ["FFlagDebugLogAssistantUI"]
       66 SETTABLEKS                       R4 R3 K14 ["debugLog"]
       68 GETUPVAL                         R4 0
       69 GETTABLEKS                       R4 R4 K20 ["FFlagAssistantImageGenAbortPollOn4xx"]
       71 SETTABLEKS                       R4 R3 K15 ["abortPollOn4xx"]
       73 GETUPVAL                         R4 2
       74 GETTABLEKS                       R4 R4 K21 ["getFFlagGen3dTextureGenBatchedPreview"]
       76 CALL                             R4 0 1
       77 SETTABLEKS                       R4 R3 K16 ["batchedPreview"]
       79 GETUPVAL                         R4 2
       80 GETTABLEKS                       R4 R4 K22 ["getFFlagGen3dTexturePreviewReferences"]
       82 CALL                             R4 0 1
       83 SETTABLEKS                       R4 R3 K17 ["texturePreviewReferences"]
       85 SETTABLEKS                       R3 R2 K6 ["capabilities"]
       87 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Guest"]
       11 GETTABLEKS                       R2 R2 K7 ["Environment"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Flags"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K9 ["Parent"]
       23 GETTABLEKS                       R4 R4 K10 ["Gen3dCore"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K11 ["Resources"]
       30 GETTABLEKS                       R5 R5 K12 ["Localization"]
       32 GETTABLEKS                       R5 R5 K13 ["Translator"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K14 ["Util"]
       39 GETTABLEKS                       R6 R6 K15 ["Gen3dUtils"]
       41 GETTABLEKS                       R6 R6 K16 ["ViewportPreviewUtils"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K14 ["Util"]
       48 GETTABLEKS                       R7 R7 K17 ["ImageAssetUpload"]
       50 CALL                             R6 1 1
       51 DUPCLOSURE                       R7 K18 [PROTO_3]
       52 CAPTURE                          VAL R2
       53 CAPTURE                          VAL R3
       54 CAPTURE                          VAL R5
       55 CAPTURE                          VAL R4
       56 DUPCLOSURE                       R8 K19 [PROTO_4]
       57 CAPTURE                          VAL R6
       58 DUPCLOSURE                       R9 K20 [PROTO_6]
       59 CAPTURE                          VAL R2
       60 CAPTURE                          VAL R6
       61 DUPCLOSURE                       R10 K21 [PROTO_8]
       62 CAPTURE                          VAL R2
       63 CAPTURE                          VAL R6
       64 DUPCLOSURE                       R11 K22 [PROTO_9]
       65 CAPTURE                          VAL R2
       66 CAPTURE                          VAL R6
       67 CAPTURE                          VAL R3
       68 DUPTABLE                         R12 K25 [{"buildServices", "buildImageSelectionServices"}]
       69 SETTABLEKS                       R7 R12 K23 ["buildServices"]
       71 SETTABLEKS                       R11 R12 K24 ["buildImageSelectionServices"]
       73 RETURN                           R12 1
