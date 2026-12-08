PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["EnableAudioActivityMonitor"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_1:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["EnableAudioActivityMonitorCpp"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_2:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["DebugLoadAudioActivityMonitorInAssetDM"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_3:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["AudioActivityMonitorTelemetryThrottleHundredthsPercent"]
        3 NAMECALL                         R0 R0 K3 ["GetFastInt"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["EnableAudioActivityMonitor"]
        4 LOADN                            R3 2
        5 NAMECALL                         R0 R0 K3 ["SetFlagVersion"]
        7 CALL                             R0 3 0
        8 GETIMPORT                        R0 K1 [game]
       10 LOADK                            R2 K2 ["EnableAudioActivityMonitor"]
       11 LOADB                            R3 0
       12 NAMECALL                         R0 R0 K4 ["DefineFastFlag"]
       14 CALL                             R0 3 0
       15 GETIMPORT                        R0 K1 [game]
       17 LOADK                            R2 K5 ["EnableAudioActivityMonitorCpp"]
       18 LOADB                            R3 0
       19 NAMECALL                         R0 R0 K4 ["DefineFastFlag"]
       21 CALL                             R0 3 0
       22 GETIMPORT                        R0 K1 [game]
       24 LOADK                            R2 K6 ["DebugLoadAudioActivityMonitorInAssetDM"]
       25 LOADB                            R3 0
       26 NAMECALL                         R0 R0 K4 ["DefineFastFlag"]
       28 CALL                             R0 3 0
       29 GETIMPORT                        R0 K1 [game]
       31 LOADK                            R2 K7 ["AudioActivityMonitorTelemetryThrottleHundredthsPercent"]
       32 LOADN                            R3 0
       33 NAMECALL                         R0 R0 K8 ["DefineFastInt"]
       35 CALL                             R0 3 0
       36 DUPTABLE                         R0 K13 [{"getFFlagEnableAudioActivityMonitor", "getFFlagEnableAudioActivityMonitorCpp", "getFFlagDebugLoadAudioActivityMonitorInAssetDM", "getFIntAudioActivityMonitorTelemetryThrottleHundredthsPercent"}]
       37 DUPCLOSURE                       R1 K14 [PROTO_0]
       38 SETTABLEKS                       R1 R0 K9 ["getFFlagEnableAudioActivityMonitor"]
       40 DUPCLOSURE                       R1 K15 [PROTO_1]
       41 SETTABLEKS                       R1 R0 K10 ["getFFlagEnableAudioActivityMonitorCpp"]
       43 DUPCLOSURE                       R1 K16 [PROTO_2]
       44 SETTABLEKS                       R1 R0 K11 ["getFFlagDebugLoadAudioActivityMonitorInAssetDM"]
       46 DUPCLOSURE                       R1 K17 [PROTO_3]
       47 SETTABLEKS                       R1 R0 K12 ["getFIntAudioActivityMonitorTelemetryThrottleHundredthsPercent"]
       49 RETURN                           R0 1
