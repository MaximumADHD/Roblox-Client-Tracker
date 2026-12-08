PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["EnableAudioViewportVisualizations"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_1:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["RenderGroundRings"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_2:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["EnableAudioViewportVisualizationsTelemetry"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_3:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["AudioViewportVisualizationsMeterUnknownSources"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_4:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["AudioViewportVisualizationsFixScrolling"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_5:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["AudioViewportVisualizationsUsageThrottleHundredthsPercent"]
        3 NAMECALL                         R0 R0 K3 ["GetFastInt"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["EnableAudioViewportVisualizations"]
        4 LOADB                            R3 0
        5 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
        7 CALL                             R0 3 0
        8 GETIMPORT                        R0 K1 [game]
       10 LOADK                            R2 K4 ["RenderGroundRings"]
       11 LOADB                            R3 0
       12 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       14 CALL                             R0 3 0
       15 GETIMPORT                        R0 K1 [game]
       17 LOADK                            R2 K5 ["EnableAudioViewportVisualizationsTelemetry"]
       18 LOADB                            R3 0
       19 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       21 CALL                             R0 3 0
       22 GETIMPORT                        R0 K1 [game]
       24 LOADK                            R2 K6 ["AudioViewportVisualizationsMeterUnknownSources"]
       25 LOADB                            R3 0
       26 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       28 CALL                             R0 3 0
       29 GETIMPORT                        R0 K1 [game]
       31 LOADK                            R2 K7 ["AudioViewportVisualizationsFixScrolling"]
       32 LOADB                            R3 0
       33 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       35 CALL                             R0 3 0
       36 GETIMPORT                        R0 K1 [game]
       38 LOADK                            R2 K8 ["AudioViewportVisualizationsUsageThrottleHundredthsPercent"]
       39 LOADN                            R3 10000
       40 NAMECALL                         R0 R0 K9 ["DefineFastInt"]
       42 CALL                             R0 3 0
       43 DUPTABLE                         R0 K16 [{"getFFlagEnableAudioViewportVisualizations", "getFFlagRenderGroundRings", "getFFlagEnableAudioViewportVisualizationsTelemetry", "getFFlagAudioViewportVisualizationsMeterUnknownSources", "getFFlagAudioViewportVisualizationsFixScrolling", "getFIntAudioViewportVisualizationsUsageThrottleHundredthsPercent"}]
       44 DUPCLOSURE                       R1 K17 [PROTO_0]
       45 SETTABLEKS                       R1 R0 K10 ["getFFlagEnableAudioViewportVisualizations"]
       47 DUPCLOSURE                       R1 K18 [PROTO_1]
       48 SETTABLEKS                       R1 R0 K11 ["getFFlagRenderGroundRings"]
       50 DUPCLOSURE                       R1 K19 [PROTO_2]
       51 SETTABLEKS                       R1 R0 K12 ["getFFlagEnableAudioViewportVisualizationsTelemetry"]
       53 DUPCLOSURE                       R1 K20 [PROTO_3]
       54 SETTABLEKS                       R1 R0 K13 ["getFFlagAudioViewportVisualizationsMeterUnknownSources"]
       56 DUPCLOSURE                       R1 K21 [PROTO_4]
       57 SETTABLEKS                       R1 R0 K14 ["getFFlagAudioViewportVisualizationsFixScrolling"]
       59 DUPCLOSURE                       R1 K22 [PROTO_5]
       60 SETTABLEKS                       R1 R0 K15 ["getFIntAudioViewportVisualizationsUsageThrottleHundredthsPercent"]
       62 RETURN                           R0 1
