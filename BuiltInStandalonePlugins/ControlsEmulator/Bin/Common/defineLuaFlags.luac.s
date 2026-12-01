PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["StudioDeviceSimulatorAndroidTV"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_1:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["StudioControlsEmulatorReconnectDeviceSignalOnReopen"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_2:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["StudioControlsEmulatorWaitForDeviceEmulator"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_3:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["StudioControlsEmulatorVRFooterFitContent"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_4:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["ControlsEmulatorStandaloneLazyLoad"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_5:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["EnableMicroGamepadKeycodes"]
        3 NAMECALL                         R0 R0 K3 ["GetEngineFeature"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["StudioDeviceSimulatorAndroidTV"]
        4 LOADB                            R3 0
        5 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
        7 CALL                             R0 3 0
        8 GETIMPORT                        R0 K1 [game]
       10 LOADK                            R2 K4 ["StudioControlsEmulatorReconnectDeviceSignalOnReopen"]
       11 LOADB                            R3 0
       12 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       14 CALL                             R0 3 0
       15 GETIMPORT                        R0 K1 [game]
       17 LOADK                            R2 K5 ["StudioControlsEmulatorWaitForDeviceEmulator"]
       18 LOADB                            R3 0
       19 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       21 CALL                             R0 3 0
       22 GETIMPORT                        R0 K1 [game]
       24 LOADK                            R2 K6 ["StudioControlsEmulatorVRFooterFitContent"]
       25 LOADB                            R3 0
       26 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       28 CALL                             R0 3 0
       29 GETIMPORT                        R0 K1 [game]
       31 LOADK                            R2 K7 ["ControlsEmulatorStandaloneLazyLoad"]
       32 LOADB                            R3 0
       33 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
       35 CALL                             R0 3 0
       36 DUPTABLE                         R0 K14 [{"getFFlagStudioDeviceSimulatorAndroidTV", "getFFlagReconnectDeviceSignalOnReopen", "getFFlagWaitForDeviceEmulator", "getFFlagVRFooterFitContent", "getFFlagStandaloneLazyLoad", "getEngineFeatureEnableMicroGamepadKeycodes"}]
       37 DUPCLOSURE                       R1 K15 [PROTO_0]
       38 SETTABLEKS                       R1 R0 K8 ["getFFlagStudioDeviceSimulatorAndroidTV"]
       40 DUPCLOSURE                       R1 K16 [PROTO_1]
       41 SETTABLEKS                       R1 R0 K9 ["getFFlagReconnectDeviceSignalOnReopen"]
       43 DUPCLOSURE                       R1 K17 [PROTO_2]
       44 SETTABLEKS                       R1 R0 K10 ["getFFlagWaitForDeviceEmulator"]
       46 DUPCLOSURE                       R1 K18 [PROTO_3]
       47 SETTABLEKS                       R1 R0 K11 ["getFFlagVRFooterFitContent"]
       49 DUPCLOSURE                       R1 K19 [PROTO_4]
       50 SETTABLEKS                       R1 R0 K12 ["getFFlagStandaloneLazyLoad"]
       52 DUPCLOSURE                       R1 K20 [PROTO_5]
       53 SETTABLEKS                       R1 R0 K13 ["getEngineFeatureEnableMicroGamepadKeycodes"]
       55 RETURN                           R0 1
