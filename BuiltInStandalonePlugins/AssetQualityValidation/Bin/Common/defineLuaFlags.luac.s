PROTO_0:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["EngineAssetQualityVisualizationShapes"]
        3 NAMECALL                         R1 R1 K3 ["GetEngineFeature"]
        5 CALL                             R1 2 1
        6 JUMPIFEQKB                       R1 TRUE ; [+2]
        8 LOADB                            R0 0 +1
        9 LOADB                            R0 1
       10 RETURN                           R0 1

PROTO_1:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["AQVFollowup"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_2:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["AQVIgnoreLateResults"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_3:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["AQVLegend"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_4:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["AQVRememberCategory"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_5:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["EnableAssetQualityValidation"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_6:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["EnableAssetQualityValidationIcon"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_7:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["AssetQualityValidationTimeoutSeconds"]
        3 NAMECALL                         R0 R0 K3 ["GetFastInt"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_8:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["AssetQualityValidationMode"]
        3 NAMECALL                         R0 R0 K3 ["GetFastString"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_9:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["EngineUGCValidationConsumerEntrypoint"]
        3 NAMECALL                         R0 R0 K3 ["GetEngineFeature"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["EnableAssetQualityValidation"]
        4 LOADB                            R3 0
        5 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
        7 CALL                             R0 3 0
        8 GETIMPORT                        R0 K1 [game]
       10 LOADK                            R2 K4 ["EnableAssetQualityValidationIcon"]
       11 LOADB                            R3 0
       12 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       14 CALL                             R0 3 0
       15 GETIMPORT                        R0 K1 [game]
       17 LOADK                            R2 K5 ["AQVFollowup"]
       18 LOADB                            R3 0
       19 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       21 CALL                             R0 3 0
       22 GETIMPORT                        R0 K1 [game]
       24 LOADK                            R2 K6 ["AQVLegend"]
       25 LOADB                            R3 0
       26 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       28 CALL                             R0 3 0
       29 GETIMPORT                        R0 K1 [game]
       31 LOADK                            R2 K7 ["AQVRememberCategory"]
       32 LOADB                            R3 0
       33 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       35 CALL                             R0 3 0
       36 GETIMPORT                        R0 K1 [game]
       38 LOADK                            R2 K8 ["AQVIgnoreLateResults"]
       39 LOADB                            R3 0
       40 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       42 CALL                             R0 3 0
       43 GETIMPORT                        R0 K1 [game]
       45 LOADK                            R2 K9 ["AssetQualityValidationTimeoutSeconds"]
       46 LOADN                            R3 60
       47 NAMECALL                         R0 R0 K10 ["DefineFastInt"]
       49 CALL                             R0 3 0
       50 GETIMPORT                        R0 K1 [game]
       52 LOADK                            R2 K11 ["AssetQualityValidationMode"]
       53 LOADK                            R3 K12 ["shadow"]
       54 NAMECALL                         R0 R0 K13 ["DefineFastString"]
       56 CALL                             R0 3 0
       57 DUPTABLE                         R0 K24 [{"getEngineFeatureAssetQualityVisualizationShapes", "getFFlagAQVFollowup", "getFFlagAQVIgnoreLateResults", "getFFlagAQVLegend", "getFFlagAQVRememberCategory", "getFFlagEnableAssetQualityValidation", "getFFlagEnableAssetQualityValidationIcon", "getFIntAssetQualityValidationTimeoutSeconds", "getFStringAssetQualityValidationMode", "getEngineFeatureUGCValidationConsumerEntrypoint"}]
       58 DUPCLOSURE                       R1 K25 [PROTO_0]
       59 SETTABLEKS                       R1 R0 K14 ["getEngineFeatureAssetQualityVisualizationShapes"]
       61 DUPCLOSURE                       R1 K26 [PROTO_1]
       62 SETTABLEKS                       R1 R0 K15 ["getFFlagAQVFollowup"]
       64 DUPCLOSURE                       R1 K27 [PROTO_2]
       65 SETTABLEKS                       R1 R0 K16 ["getFFlagAQVIgnoreLateResults"]
       67 DUPCLOSURE                       R1 K28 [PROTO_3]
       68 SETTABLEKS                       R1 R0 K17 ["getFFlagAQVLegend"]
       70 DUPCLOSURE                       R1 K29 [PROTO_4]
       71 SETTABLEKS                       R1 R0 K18 ["getFFlagAQVRememberCategory"]
       73 DUPCLOSURE                       R1 K30 [PROTO_5]
       74 SETTABLEKS                       R1 R0 K19 ["getFFlagEnableAssetQualityValidation"]
       76 DUPCLOSURE                       R1 K31 [PROTO_6]
       77 SETTABLEKS                       R1 R0 K20 ["getFFlagEnableAssetQualityValidationIcon"]
       79 DUPCLOSURE                       R1 K32 [PROTO_7]
       80 SETTABLEKS                       R1 R0 K21 ["getFIntAssetQualityValidationTimeoutSeconds"]
       82 DUPCLOSURE                       R1 K33 [PROTO_8]
       83 SETTABLEKS                       R1 R0 K22 ["getFStringAssetQualityValidationMode"]
       85 DUPCLOSURE                       R1 K34 [PROTO_9]
       86 SETTABLEKS                       R1 R0 K23 ["getEngineFeatureUGCValidationConsumerEntrypoint"]
       88 RETURN                           R0 1
