PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 DUPTABLE                         R1 K7 [{"imageGeneration", "texturePreview", "http", "base64EncodeAsync", "convertImageDataToTempIdAsync", "capabilities"}]
        5 GETUPVAL                         R2 1
        6 DUPTABLE                         R3 K10 [{"startAsync", "getStatusAsync"}]
        7 GETTABLEKS                       R4 R0 K1 ["imageGeneration"]
        9 GETTABLEKS                       R4 R4 K8 ["startAsync"]
       11 SETTABLEKS                       R4 R3 K8 ["startAsync"]
       13 GETTABLEKS                       R4 R0 K1 ["imageGeneration"]
       15 GETTABLEKS                       R4 R4 K9 ["getStatusAsync"]
       17 SETTABLEKS                       R4 R3 K9 ["getStatusAsync"]
       19 CALL                             R2 1 1
       20 SETTABLEKS                       R2 R1 K1 ["imageGeneration"]
       22 GETUPVAL                         R2 2
       23 GETTABLEKS                       R3 R0 K2 ["texturePreview"]
       25 CALL                             R2 1 1
       26 SETTABLEKS                       R2 R1 K2 ["texturePreview"]
       28 DUPTABLE                         R2 K12 [{"requestAsync"}]
       29 GETTABLEKS                       R3 R0 K3 ["http"]
       31 GETTABLEKS                       R3 R3 K11 ["requestAsync"]
       33 SETTABLEKS                       R3 R2 K11 ["requestAsync"]
       35 SETTABLEKS                       R2 R1 K3 ["http"]
       37 GETTABLEKS                       R2 R0 K4 ["base64EncodeAsync"]
       39 SETTABLEKS                       R2 R1 K4 ["base64EncodeAsync"]
       41 GETTABLEKS                       R2 R0 K5 ["convertImageDataToTempIdAsync"]
       43 SETTABLEKS                       R2 R1 K5 ["convertImageDataToTempIdAsync"]
       45 DUPTABLE                         R2 K17 [{"debugLog", "abortPollOn4xx", "batchedPreview", "texturePreviewReferences"}]
       46 GETUPVAL                         R3 3
       47 GETTABLEKS                       R3 R3 K18 ["getFFlagDebugLogAssistantUI"]
       49 CALL                             R3 0 1
       50 SETTABLEKS                       R3 R2 K13 ["debugLog"]
       52 GETUPVAL                         R3 3
       53 GETTABLEKS                       R3 R3 K19 ["getFFlagAssistantImageGenAbortPollOn4xx"]
       55 CALL                             R3 0 1
       56 SETTABLEKS                       R3 R2 K14 ["abortPollOn4xx"]
       58 GETUPVAL                         R3 4
       59 GETTABLEKS                       R3 R3 K20 ["getFFlagGen3dTextureGenBatchedPreview"]
       61 CALL                             R3 0 1
       62 SETTABLEKS                       R3 R2 K15 ["batchedPreview"]
       64 GETUPVAL                         R3 4
       65 GETTABLEKS                       R3 R3 K21 ["getFFlagGen3dTexturePreviewReferences"]
       67 CALL                             R3 0 1
       68 SETTABLEKS                       R3 R2 K16 ["texturePreviewReferences"]
       70 SETTABLEKS                       R2 R1 K6 ["capabilities"]
       72 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Gen3dCore"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Guest"]
       20 GETTABLEKS                       R3 R3 K10 ["GuestEnvironmentStore"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K11 ["Bin"]
       27 GETTABLEKS                       R4 R4 K12 ["Common"]
       29 GETTABLEKS                       R4 R4 K13 ["defineLuaFlags"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Src"]
       36 GETTABLEKS                       R5 R5 K9 ["Guest"]
       38 GETTABLEKS                       R5 R5 K14 ["withImageAssetUpload"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K8 ["Src"]
       45 GETTABLEKS                       R6 R6 K9 ["Guest"]
       47 GETTABLEKS                       R6 R6 K15 ["withImageGenerationAssetUpload"]
       49 CALL                             R5 1 1
       50 DUPCLOSURE                       R6 K16 [PROTO_0]
       51 CAPTURE                          VAL R2
       52 CAPTURE                          VAL R5
       53 CAPTURE                          VAL R4
       54 CAPTURE                          VAL R3
       55 CAPTURE                          VAL R1
       56 RETURN                           R6 1
