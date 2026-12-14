PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 GETUPVAL                         R2 0
        3 NAMECALL                         R0 R0 K2 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_1:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R1 K1 [pcall]
        5 CALL                             R1 1 2
        6 JUMPIFNOT                        R1 ; [+2]
        7 MOVE                             R3 R2
        8 JUMPIF                           R3 ; [+1]
        9 LOADB                            R3 0
       10 RETURN                           R3 1

PROTO_2:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["AssistantExecuteLuauArguments"]
        3 NAMECALL                         R0 R0 K3 ["GetEngineFeature"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_3:
        0 DUPCLOSURE                       R1 K0 [PROTO_2]
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R0 K2 [pcall]
        4 CALL                             R0 1 2
        5 JUMPIFNOT                        R0 ; [+2]
        6 MOVE                             R2 R1
        7 JUMPIF                           R2 ; [+1]
        8 LOADB                            R2 0
        9 RETURN                           R2 1

PROTO_4:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["TextureGenStudioReplaceInPlace"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_5:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["TextureGenDraggablePopover"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_6:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["AssistantGenerateSceneQuality"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_7:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["TextureGenAsyncAssetUpload"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_8:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["TextureGenImageGenPromptTemplateEnabled"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_9:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["TextureGenTexturePromptTemplateEnabled"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_10:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["Gen3dTexturePreviewImageAssetUpload"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_11:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["Gen3dImageAndSceneGenImageAssetUpload"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_12:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["TextureGenDebugLog"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_13:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["Gen3dSeedImageViewportAlignedCapture"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_14:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["Gen3dSeedImageCaptureRespectsTransform"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_15:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["Gen3dTextureGenKeepPopupOnInvalidSelection"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_16:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["Gen3dUseActionsDirectly2"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_17:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_18:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_19:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["RibbonGenerateTab"]
        3 NAMECALL                         R0 R0 K3 ["GetEngineFeature"]
        5 CALL                             R0 2 1
        6 JUMPIFNOT                        R0 ; [+6]
        7 GETIMPORT                        R0 K1 [game]
        9 LOADK                            R2 K4 ["RibbonEnableGenerateButton"]
       10 NAMECALL                         R0 R0 K5 ["GetFastFlag"]
       12 CALL                             R0 2 1
       13 RETURN                           R0 1

PROTO_20:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["DebugGen3dMeshGen"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_21:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["Gen3dExclusivePopups"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_22:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["Texture2ModelSupportBetaFeature"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_23:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["AssistantMeshGenImageGenModelOverride"]
        3 NAMECALL                         R0 R0 K3 ["GetFastString"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_24:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_25:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["AssistantTextureGenImageGenModelOverride"]
        3 NAMECALL                         R0 R0 K3 ["GetFastString"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_26:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["CubeGenerationGatewayApiKey"]
        3 NAMECALL                         R0 R0 K3 ["GetFastString"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_27:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["CubeGenerationGatewayBaseUrlOverride"]
        3 NAMECALL                         R0 R0 K3 ["GetFastString"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_28:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["TextureGenImageGenPromptTemplate"]
        3 NAMECALL                         R0 R0 K3 ["GetFastString"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_29:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["TextureGenTexturePromptTemplate"]
        3 NAMECALL                         R0 R0 K3 ["GetFastString"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["TextureGenStudioReplaceInPlace"]
        4 LOADB                            R3 0
        5 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
        7 CALL                             R0 3 0
        8 GETIMPORT                        R0 K1 [game]
       10 LOADK                            R2 K4 ["TextureGenImageGenPromptTemplateEnabled"]
       11 LOADB                            R3 0
       12 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       14 CALL                             R0 3 0
       15 GETIMPORT                        R0 K1 [game]
       17 LOADK                            R2 K5 ["TextureGenTexturePromptTemplateEnabled"]
       18 LOADB                            R3 0
       19 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       21 CALL                             R0 3 0
       22 GETIMPORT                        R0 K1 [game]
       24 LOADK                            R2 K6 ["TextureGenDebugLog"]
       25 LOADB                            R3 0
       26 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       28 CALL                             R0 3 0
       29 GETIMPORT                        R0 K1 [game]
       31 LOADK                            R2 K7 ["Gen3dTexturePreviewImageAssetUpload"]
       32 LOADB                            R3 0
       33 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       35 CALL                             R0 3 0
       36 GETIMPORT                        R0 K1 [game]
       38 LOADK                            R2 K8 ["Gen3dImageAndSceneGenImageAssetUpload"]
       39 LOADB                            R3 0
       40 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       42 CALL                             R0 3 0
       43 GETIMPORT                        R0 K1 [game]
       45 LOADK                            R2 K9 ["Gen3dSeedImageViewportAlignedCapture"]
       46 LOADB                            R3 0
       47 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       49 CALL                             R0 3 0
       50 GETIMPORT                        R0 K1 [game]
       52 LOADK                            R2 K10 ["Gen3dSeedImageCaptureRespectsTransform"]
       53 LOADB                            R3 0
       54 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       56 CALL                             R0 3 0
       57 GETIMPORT                        R0 K1 [game]
       59 LOADK                            R2 K11 ["Gen3dTextureGenKeepPopupOnInvalidSelection"]
       60 LOADB                            R3 0
       61 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       63 CALL                             R0 3 0
       64 GETIMPORT                        R0 K1 [game]
       66 LOADK                            R2 K12 ["Gen3dUseActionsDirectly2"]
       67 LOADB                            R3 0
       68 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       70 CALL                             R0 3 0
       71 GETIMPORT                        R0 K1 [game]
       73 LOADK                            R2 K13 ["TextureGenDraggablePopover"]
       74 LOADB                            R3 0
       75 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       77 CALL                             R0 3 0
       78 GETIMPORT                        R0 K1 [game]
       80 LOADK                            R2 K14 ["AssistantGenerateSceneQuality"]
       81 LOADB                            R3 0
       82 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       84 CALL                             R0 3 0
       85 GETIMPORT                        R0 K1 [game]
       87 LOADK                            R2 K15 ["TextureGenAsyncAssetUpload"]
       88 LOADB                            R3 0
       89 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       91 CALL                             R0 3 0
       92 GETIMPORT                        R0 K1 [game]
       94 LOADK                            R2 K16 ["RibbonEnableGenerateButton"]
       95 LOADB                            R3 0
       96 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       98 CALL                             R0 3 0
       99 GETIMPORT                        R0 K1 [game]
      101 LOADK                            R2 K17 ["RibbonEnableGenProceduralModelButton"]
      102 LOADB                            R3 0
      103 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
      105 CALL                             R0 3 0
      106 GETIMPORT                        R0 K1 [game]
      108 LOADK                            R2 K18 ["DebugGen3dMeshGen"]
      109 LOADB                            R3 0
      110 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
      112 CALL                             R0 3 0
      113 GETIMPORT                        R0 K1 [game]
      115 LOADK                            R2 K19 ["Gen3dExclusivePopups"]
      116 LOADB                            R3 0
      117 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
      119 CALL                             R0 3 0
      120 GETIMPORT                        R0 K1 [game]
      122 LOADK                            R2 K20 ["Texture2ModelSupportBetaFeature"]
      123 LOADB                            R3 0
      124 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
      126 CALL                             R0 3 0
      127 GETIMPORT                        R0 K1 [game]
      129 LOADK                            R2 K21 ["AssistantTextureGenImageGenModelOverride"]
      130 LOADK                            R3 K22 ["gemini"]
      131 NAMECALL                         R0 R0 K23 ["DefineFastString"]
      133 CALL                             R0 3 0
      134 GETIMPORT                        R0 K1 [game]
      136 LOADK                            R2 K24 ["AssistantMeshGenImageGenModelOverride"]
      137 LOADK                            R3 K22 ["gemini"]
      138 NAMECALL                         R0 R0 K23 ["DefineFastString"]
      140 CALL                             R0 3 0
      141 GETIMPORT                        R0 K1 [game]
      143 LOADK                            R2 K25 ["CubeGenerationGatewayApiKey"]
      144 LOADK                            R3 K26 [""]
      145 NAMECALL                         R0 R0 K23 ["DefineFastString"]
      147 CALL                             R0 3 0
      148 GETIMPORT                        R0 K1 [game]
      150 LOADK                            R2 K27 ["CubeGenerationGatewayBaseUrlOverride"]
      151 LOADK                            R3 K26 [""]
      152 NAMECALL                         R0 R0 K23 ["DefineFastString"]
      154 CALL                             R0 3 0
      155 GETIMPORT                        R0 K1 [game]
      157 LOADK                            R2 K28 ["TextureGenImageGenPromptTemplate"]
      158 LOADK                            R3 K26 [""]
      159 NAMECALL                         R0 R0 K23 ["DefineFastString"]
      161 CALL                             R0 3 0
      162 GETIMPORT                        R0 K1 [game]
      164 LOADK                            R2 K29 ["TextureGenTexturePromptTemplate"]
      165 LOADK                            R3 K26 [""]
      166 NAMECALL                         R0 R0 K23 ["DefineFastString"]
      168 CALL                             R0 3 0
      169 DUPCLOSURE                       R0 K30 [PROTO_1]
      170 LOADK                            R4 K31 ["DebugLogAssistantUI"]
      171 NEWCLOSURE                       R3 P1
      172 CAPTURE                          VAL R4
      173 FASTPCALL                        pcall 1 ; [+2]
      174 GETIMPORT                        R2 K33 [pcall]
      176 CALL                             R2 1 2
      177 JUMPIFNOT                        R2 ; [+2]
      178 MOVE                             R1 R3
      179 JUMPIF                           R1 ; [+1]
      180 LOADB                            R1 0
      181 LOADK                            R5 K34 ["AssistantImageGenAbortPollOn4xx"]
      182 NEWCLOSURE                       R4 P1
      183 CAPTURE                          VAL R5
      184 FASTPCALL                        pcall 1 ; [+2]
      185 GETIMPORT                        R3 K33 [pcall]
      187 CALL                             R3 1 2
      188 JUMPIFNOT                        R3 ; [+2]
      189 MOVE                             R2 R4
      190 JUMPIF                           R2 ; [+1]
      191 LOADB                            R2 0
      192 DUPCLOSURE                       R5 K35 [PROTO_2]
      193 FASTPCALL                        pcall 1 ; [+2]
      194 GETIMPORT                        R4 K33 [pcall]
      196 CALL                             R4 1 2
      197 JUMPIFNOT                        R4 ; [+2]
      198 MOVE                             R3 R5
      199 JUMPIF                           R3 ; [+1]
      200 LOADB                            R3 0
      201 DUPTABLE                         R4 K62 [{"getFFlagTextureGenStudioReplaceInPlace", "getFFlagTextureGenDraggablePopover", "getFFlagAssistantGenerateSceneQuality", "getFFlagTextureGenAsyncAssetUpload", "getFFlagTextureGenImageGenPromptTemplateEnabled", "getFFlagTextureGenTexturePromptTemplateEnabled", "getFFlagGen3dTexturePreviewImageAssetUpload", "getFFlagGen3dImageAndSceneGenImageAssetUpload", "getFFlagTextureGenDebugLog", "getFFlagGen3dSeedImageViewportAlignedCapture", "getFFlagGen3dSeedImageCaptureRespectsTransform", "getFFlagGen3dTextureGenKeepPopupOnInvalidSelection", "getFFlagGen3dUseActionsDirectly", "getFFlagDebugLogAssistantUI", "getFFlagAssistantImageGenAbortPollOn4xx", "getFFlagRibbonEnableGenerateButton", "getFFlagGen3dMeshGen", "getFFlagGen3dExclusivePopups", "getFFlagTexture2ModelSupportBetaFeature", "getFStringAssistantMeshGenImageGenModelOverride", "getEngineFeatureAssistantExecuteLuauArguments", "getFStringAssistantTextureGenImageGenModelOverride", "getFStringCubeGenerationGatewayApiKey", "getFStringCubeGenerationGatewayBaseUrlOverride", "getFStringTextureGenImageGenPromptTemplate", "getFStringTextureGenTexturePromptTemplate"}]
      202 DUPCLOSURE                       R5 K63 [PROTO_4]
      203 SETTABLEKS                       R5 R4 K36 ["getFFlagTextureGenStudioReplaceInPlace"]
      205 DUPCLOSURE                       R5 K64 [PROTO_5]
      206 SETTABLEKS                       R5 R4 K37 ["getFFlagTextureGenDraggablePopover"]
      208 DUPCLOSURE                       R5 K65 [PROTO_6]
      209 SETTABLEKS                       R5 R4 K38 ["getFFlagAssistantGenerateSceneQuality"]
      211 DUPCLOSURE                       R5 K66 [PROTO_7]
      212 SETTABLEKS                       R5 R4 K39 ["getFFlagTextureGenAsyncAssetUpload"]
      214 DUPCLOSURE                       R5 K67 [PROTO_8]
      215 SETTABLEKS                       R5 R4 K40 ["getFFlagTextureGenImageGenPromptTemplateEnabled"]
      217 DUPCLOSURE                       R5 K68 [PROTO_9]
      218 SETTABLEKS                       R5 R4 K41 ["getFFlagTextureGenTexturePromptTemplateEnabled"]
      220 DUPCLOSURE                       R5 K69 [PROTO_10]
      221 SETTABLEKS                       R5 R4 K42 ["getFFlagGen3dTexturePreviewImageAssetUpload"]
      223 DUPCLOSURE                       R5 K70 [PROTO_11]
      224 SETTABLEKS                       R5 R4 K43 ["getFFlagGen3dImageAndSceneGenImageAssetUpload"]
      226 DUPCLOSURE                       R5 K71 [PROTO_12]
      227 SETTABLEKS                       R5 R4 K44 ["getFFlagTextureGenDebugLog"]
      229 DUPCLOSURE                       R5 K72 [PROTO_13]
      230 SETTABLEKS                       R5 R4 K45 ["getFFlagGen3dSeedImageViewportAlignedCapture"]
      232 DUPCLOSURE                       R5 K73 [PROTO_14]
      233 SETTABLEKS                       R5 R4 K46 ["getFFlagGen3dSeedImageCaptureRespectsTransform"]
      235 DUPCLOSURE                       R5 K74 [PROTO_15]
      236 SETTABLEKS                       R5 R4 K47 ["getFFlagGen3dTextureGenKeepPopupOnInvalidSelection"]
      238 DUPCLOSURE                       R5 K75 [PROTO_16]
      239 SETTABLEKS                       R5 R4 K48 ["getFFlagGen3dUseActionsDirectly"]
      241 DUPCLOSURE                       R5 K76 [PROTO_17]
      242 CAPTURE                          VAL R1
      243 SETTABLEKS                       R5 R4 K49 ["getFFlagDebugLogAssistantUI"]
      245 DUPCLOSURE                       R5 K77 [PROTO_18]
      246 CAPTURE                          VAL R2
      247 SETTABLEKS                       R5 R4 K50 ["getFFlagAssistantImageGenAbortPollOn4xx"]
      249 DUPCLOSURE                       R5 K78 [PROTO_19]
      250 SETTABLEKS                       R5 R4 K51 ["getFFlagRibbonEnableGenerateButton"]
      252 DUPCLOSURE                       R5 K79 [PROTO_20]
      253 SETTABLEKS                       R5 R4 K52 ["getFFlagGen3dMeshGen"]
      255 DUPCLOSURE                       R5 K80 [PROTO_21]
      256 SETTABLEKS                       R5 R4 K53 ["getFFlagGen3dExclusivePopups"]
      258 DUPCLOSURE                       R5 K81 [PROTO_22]
      259 SETTABLEKS                       R5 R4 K54 ["getFFlagTexture2ModelSupportBetaFeature"]
      261 DUPCLOSURE                       R5 K82 [PROTO_23]
      262 SETTABLEKS                       R5 R4 K55 ["getFStringAssistantMeshGenImageGenModelOverride"]
      264 DUPCLOSURE                       R5 K83 [PROTO_24]
      265 CAPTURE                          VAL R3
      266 SETTABLEKS                       R5 R4 K56 ["getEngineFeatureAssistantExecuteLuauArguments"]
      268 DUPCLOSURE                       R5 K84 [PROTO_25]
      269 SETTABLEKS                       R5 R4 K57 ["getFStringAssistantTextureGenImageGenModelOverride"]
      271 DUPCLOSURE                       R5 K85 [PROTO_26]
      272 SETTABLEKS                       R5 R4 K58 ["getFStringCubeGenerationGatewayApiKey"]
      274 DUPCLOSURE                       R5 K86 [PROTO_27]
      275 SETTABLEKS                       R5 R4 K59 ["getFStringCubeGenerationGatewayBaseUrlOverride"]
      277 DUPCLOSURE                       R5 K87 [PROTO_28]
      278 SETTABLEKS                       R5 R4 K60 ["getFStringTextureGenImageGenPromptTemplate"]
      280 DUPCLOSURE                       R5 K88 [PROTO_29]
      281 SETTABLEKS                       R5 R4 K61 ["getFStringTextureGenTexturePromptTemplate"]
      283 RETURN                           R4 1
