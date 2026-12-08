PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["highFidelityMotionEnabledSetting"]
        2 LOADB                            R2 0
        3 JUMPIFEQKNIL                     R1 ; [+3]
        5 GETTABLEKS                       R2 R1 K1 ["value"]
        7 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isEnabled"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFNOT                        R1 ; [+2]
        6 LOADK                            R1 K1 ["HighFidelity"]
        7 RETURN                           R1 1
        8 GETTABLEKS                       R1 R0 K2 ["characterControllerModeSetting"]
       10 GETTABLEKS                       R1 R1 K3 ["value"]
       12 GETIMPORT                        R2 K7 [Enum.AvatarSettingsCharacterControllerMode.LuaCharacterController]
       14 JUMPIFNOTEQ                      R1 R2 ; [+3]
       16 LOADK                            R1 K8 ["ClassicMovement"]
       17 RETURN                           R1 1
       18 LOADK                            R1 K9 ["LegacyHumanoid"]
       19 RETURN                           R1 1

PROTO_2:
        0 GETTABLEKS                       R3 R0 K0 ["highFidelityMotionEnabledSetting"]
        2 FASTCALL2K                       ASSERT R3 K1 ; [+4]
        4 LOADK                            R4 K1 ["Expected High-Fidelity Motion setting"]
        5 GETIMPORT                        R2 K3 [assert]
        7 CALL                             R2 2 1
        8 GETTABLEKS                       R3 R0 K4 ["characterControllerModeSetting"]
       10 JUMPIFNOTEQKS                    R1 K5 ["HighFidelity"] ; [+11]
       12 GETTABLEKS                       R4 R3 K6 ["set"]
       14 GETIMPORT                        R5 K10 [Enum.AvatarSettingsCharacterControllerMode.LuaCharacterController]
       16 CALL                             R4 1 0
       17 GETTABLEKS                       R4 R2 K6 ["set"]
       19 LOADB                            R5 1
       20 CALL                             R4 1 0
       21 RETURN                           R0 0
       22 GETTABLEKS                       R4 R2 K6 ["set"]
       24 LOADB                            R5 0
       25 CALL                             R4 1 0
       26 GETTABLEKS                       R4 R3 K6 ["set"]
       28 JUMPIFNOTEQKS                    R1 K11 ["LegacyHumanoid"] ; [+4]
       30 GETIMPORT                        R5 K12 [Enum.AvatarSettingsCharacterControllerMode.LegacyHumanoid]
       32 JUMP                             ; [+2]
       33 GETIMPORT                        R5 K10 [Enum.AvatarSettingsCharacterControllerMode.LuaCharacterController]
       35 CALL                             R4 1 0
       36 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 NOT                              R0 R1
        3 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["isEnabled"]
        3 GETTABLEKS                       R4 R0 K1 ["movementSettings"]
        5 CALL                             R3 1 1
        6 GETTABLEKS                       R4 R0 K2 ["navigationBarSettings"]
        8 GETTABLEKS                       R4 R4 K3 ["avatarType"]
       10 GETTABLEKS                       R5 R0 K4 ["animationSettings"]
       12 GETTABLEKS                       R5 R5 K5 ["animationPacksSetting"]
       14 GETTABLEKS                       R6 R0 K4 ["animationSettings"]
       16 GETTABLEKS                       R6 R6 K6 ["animationClipsSetting"]
       18 GETUPVAL                         R7 0
       19 GETTABLEKS                       R7 R7 K7 ["requiresR15"]
       21 CALL                             R7 0 1
       22 JUMPIFNOTEQKS                    R1 K8 ["HighFidelity"] ; [+33]
       24 JUMPIF                           R3 ; [+31]
       25 DUPTABLE                         R8 K11 [{"avatarType", "animationPacksMode", "animationClipsMode"}]
       26 GETTABLEKS                       R9 R4 K12 ["value"]
       28 SETTABLEKS                       R9 R8 K3 ["avatarType"]
       30 GETTABLEKS                       R9 R5 K12 ["value"]
       32 SETTABLEKS                       R9 R8 K9 ["animationPacksMode"]
       34 GETTABLEKS                       R9 R6 K12 ["value"]
       36 SETTABLEKS                       R9 R8 K10 ["animationClipsMode"]
       38 SETTABLEKS                       R8 R2 K13 ["current"]
       40 JUMPIFNOT                        R7 ; [+5]
       41 GETTABLEKS                       R8 R4 K14 ["set"]
       43 GETIMPORT                        R9 K18 [Enum.GameAvatarType.R15]
       45 CALL                             R8 1 0
       46 GETTABLEKS                       R8 R5 K14 ["set"]
       48 GETIMPORT                        R9 K21 [Enum.AvatarSettingsAnimationPacksMode.PlayerChoice]
       50 CALL                             R8 1 0
       51 GETTABLEKS                       R8 R6 K14 ["set"]
       53 GETIMPORT                        R9 K23 [Enum.AvatarSettingsAnimationClipsMode.PlayerChoice]
       55 CALL                             R8 1 0
       56 GETUPVAL                         R8 0
       57 GETTABLEKS                       R8 R8 K14 ["set"]
       59 GETTABLEKS                       R9 R0 K1 ["movementSettings"]
       61 MOVE                             R10 R1
       62 CALL                             R8 2 0
       63 JUMPIFEQKS                       R1 K8 ["HighFidelity"] ; [+25]
       65 JUMPIFNOT                        R3 ; [+23]
       66 GETTABLEKS                       R8 R2 K13 ["current"]
       68 JUMPIFEQKNIL                     R8 ; [+20]
       70 JUMPIFNOT                        R7 ; [+5]
       71 GETTABLEKS                       R9 R4 K14 ["set"]
       73 GETTABLEKS                       R10 R8 K3 ["avatarType"]
       75 CALL                             R9 1 0
       76 GETTABLEKS                       R9 R5 K14 ["set"]
       78 GETTABLEKS                       R10 R8 K9 ["animationPacksMode"]
       80 CALL                             R9 1 0
       81 GETTABLEKS                       R9 R6 K14 ["set"]
       83 GETTABLEKS                       R10 R8 K10 ["animationClipsMode"]
       85 CALL                             R9 1 0
       86 LOADNIL                          R9
       87 SETTABLEKS                       R9 R2 K13 ["current"]
       89 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["AvatarSettingsProviderTypes"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K9 ["Flags"]
       22 GETTABLEKS                       R3 R3 K10 ["getEngineFeatureAvatarSettingsHighFidelityMotionR6"]
       24 CALL                             R2 1 1
       25 NEWTABLE                         R3 8 0
       27 DUPCLOSURE                       R4 K11 [PROTO_0]
       28 SETTABLEKS                       R4 R3 K12 ["isEnabled"]
       30 DUPCLOSURE                       R4 K13 [PROTO_1]
       31 CAPTURE                          VAL R3
       32 SETTABLEKS                       R4 R3 K14 ["get"]
       34 DUPCLOSURE                       R4 K15 [PROTO_2]
       35 SETTABLEKS                       R4 R3 K16 ["set"]
       37 DUPCLOSURE                       R4 K17 [PROTO_3]
       38 CAPTURE                          VAL R2
       39 SETTABLEKS                       R4 R3 K18 ["requiresR15"]
       41 DUPCLOSURE                       R4 K19 [PROTO_4]
       42 CAPTURE                          VAL R3
       43 SETTABLEKS                       R4 R3 K20 ["select"]
       45 RETURN                           R3 1
