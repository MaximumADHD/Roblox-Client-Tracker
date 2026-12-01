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
        2 LOADK                            R2 K2 ["EnableAssetQualityValidation"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_3:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["EnableAssetQualityValidationIcon"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_4:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["AssetQualityValidationTimeoutSeconds"]
        3 NAMECALL                         R0 R0 K3 ["GetFastInt"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_5:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["AssetQualityValidationMode"]
        3 NAMECALL                         R0 R0 K3 ["GetFastString"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_6:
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
       24 LOADK                            R2 K6 ["AssetQualityValidationTimeoutSeconds"]
       25 LOADN                            R3 60
       26 NAMECALL                         R0 R0 K7 ["DefineFastInt"]
       28 CALL                             R0 3 0
       29 GETIMPORT                        R0 K1 [game]
       31 LOADK                            R2 K8 ["AssetQualityValidationMode"]
       32 LOADK                            R3 K9 ["shadow"]
       33 NAMECALL                         R0 R0 K10 ["DefineFastString"]
       35 CALL                             R0 3 0
       36 DUPTABLE                         R0 K18 [{"getEngineFeatureAssetQualityVisualizationShapes", "getFFlagAQVFollowup", "getFFlagEnableAssetQualityValidation", "getFFlagEnableAssetQualityValidationIcon", "getFIntAssetQualityValidationTimeoutSeconds", "getFStringAssetQualityValidationMode", "getEngineFeatureUGCValidationConsumerEntrypoint"}]
       37 DUPCLOSURE                       R1 K19 [PROTO_0]
       38 SETTABLEKS                       R1 R0 K11 ["getEngineFeatureAssetQualityVisualizationShapes"]
       40 DUPCLOSURE                       R1 K20 [PROTO_1]
       41 SETTABLEKS                       R1 R0 K12 ["getFFlagAQVFollowup"]
       43 DUPCLOSURE                       R1 K21 [PROTO_2]
       44 SETTABLEKS                       R1 R0 K13 ["getFFlagEnableAssetQualityValidation"]
       46 DUPCLOSURE                       R1 K22 [PROTO_3]
       47 SETTABLEKS                       R1 R0 K14 ["getFFlagEnableAssetQualityValidationIcon"]
       49 DUPCLOSURE                       R1 K23 [PROTO_4]
       50 SETTABLEKS                       R1 R0 K15 ["getFIntAssetQualityValidationTimeoutSeconds"]
       52 DUPCLOSURE                       R1 K24 [PROTO_5]
       53 SETTABLEKS                       R1 R0 K16 ["getFStringAssetQualityValidationMode"]
       55 DUPCLOSURE                       R1 K25 [PROTO_6]
       56 SETTABLEKS                       R1 R0 K17 ["getEngineFeatureUGCValidationConsumerEntrypoint"]
       58 RETURN                           R0 1
