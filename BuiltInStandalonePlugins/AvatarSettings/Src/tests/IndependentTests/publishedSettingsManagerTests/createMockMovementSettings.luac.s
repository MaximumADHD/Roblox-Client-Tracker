PROTO_0:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+15]
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 1
        5 JUMPIF                           R0 ; [+12]
        6 GETUPVAL                         R0 2
        7 CALL                             R0 0 1
        8 JUMPIF                           R0 ; [+9]
        9 GETUPVAL                         R0 3
       10 CALL                             R0 0 1
       11 JUMPIF                           R0 ; [+6]
       12 GETUPVAL                         R0 4
       13 CALL                             R0 0 1
       14 JUMPIF                           R0 ; [+3]
       15 GETUPVAL                         R0 5
       16 CALL                             R0 0 1
       17 JUMPIFNOT                        R0 ; [+156]
       18 DUPTABLE                         R0 K11 [{"collisionSetting", "collisionHitAndTouchDetectionSetting", "collisionSizeSetting", "characterControllerModeSetting", "defaultAbilitiesEnableClimbingSetting", "defaultAbilitiesEnableFallingDownSetting", "defaultAbilitiesEnableGettingUpSetting", "defaultAbilitiesEnableJumpingSetting", "defaultAbilitiesEnableRunningSetting", "defaultAbilitiesEnableSittingSetting", "defaultAbilitiesEnableSwimmingSetting"}]
       19 GETUPVAL                         R1 6
       20 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       22 GETIMPORT                        R2 K16 [Enum.AvatarSettingsCollisionMode.Default]
       24 CALL                             R1 1 1
       25 SETTABLEKS                       R1 R0 K0 ["collisionSetting"]
       27 GETUPVAL                         R1 6
       28 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       30 GETIMPORT                        R2 K19 [Enum.AvatarSettingsHitAndTouchDetectionMode.UseCollider]
       32 CALL                             R1 1 1
       33 SETTABLEKS                       R1 R0 K1 ["collisionHitAndTouchDetectionSetting"]
       35 GETUPVAL                         R1 6
       36 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       38 LOADK                            R2 K20 [{0, 0, 0}]
       39 CALL                             R1 1 1
       40 SETTABLEKS                       R1 R0 K2 ["collisionSizeSetting"]
       42 GETUPVAL                         R1 6
       43 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       45 GETIMPORT                        R2 K23 [Enum.AvatarSettingsCharacterControllerMode.LegacyHumanoid]
       47 CALL                             R1 1 1
       48 SETTABLEKS                       R1 R0 K3 ["characterControllerModeSetting"]
       50 GETUPVAL                         R1 6
       51 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       53 LOADB                            R2 1
       54 CALL                             R1 1 1
       55 SETTABLEKS                       R1 R0 K4 ["defaultAbilitiesEnableClimbingSetting"]
       57 GETUPVAL                         R1 6
       58 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       60 LOADB                            R2 1
       61 CALL                             R1 1 1
       62 SETTABLEKS                       R1 R0 K5 ["defaultAbilitiesEnableFallingDownSetting"]
       64 GETUPVAL                         R1 6
       65 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       67 LOADB                            R2 1
       68 CALL                             R1 1 1
       69 SETTABLEKS                       R1 R0 K6 ["defaultAbilitiesEnableGettingUpSetting"]
       71 GETUPVAL                         R1 6
       72 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       74 LOADB                            R2 1
       75 CALL                             R1 1 1
       76 SETTABLEKS                       R1 R0 K7 ["defaultAbilitiesEnableJumpingSetting"]
       78 GETUPVAL                         R1 6
       79 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       81 LOADB                            R2 1
       82 CALL                             R1 1 1
       83 SETTABLEKS                       R1 R0 K8 ["defaultAbilitiesEnableRunningSetting"]
       85 GETUPVAL                         R1 6
       86 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       88 LOADB                            R2 1
       89 CALL                             R1 1 1
       90 SETTABLEKS                       R1 R0 K9 ["defaultAbilitiesEnableSittingSetting"]
       92 GETUPVAL                         R1 6
       93 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       95 LOADB                            R2 1
       96 CALL                             R1 1 1
       97 SETTABLEKS                       R1 R0 K10 ["defaultAbilitiesEnableSwimmingSetting"]
       99 GETUPVAL                         R1 3
      100 CALL                             R1 0 1
      101 JUMPIFNOT                        R1 ; [+7]
      102 GETUPVAL                         R1 6
      103 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      105 LOADB                            R2 1
      106 CALL                             R1 1 1
      107 SETTABLEKS                       R1 R0 K24 ["collisionBodyPartsCollidableOnDeathSetting"]
      109 GETUPVAL                         R1 4
      110 CALL                             R1 0 1
      111 JUMPIFNOT                        R1 ; [+7]
      112 GETUPVAL                         R1 6
      113 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      115 LOADK                            R2 K20 [{0, 0, 0}]
      116 CALL                             R1 1 1
      117 SETTABLEKS                       R1 R0 K25 ["collisionHitboxSizeSetting"]
      119 GETUPVAL                         R1 0
      120 CALL                             R1 0 1
      121 JUMPIFNOT                        R1 ; [+14]
      122 GETUPVAL                         R1 6
      123 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      125 LOADB                            R2 1
      126 CALL                             R1 1 1
      127 SETTABLEKS                       R1 R0 K26 ["defaultAbilitiesEnableCrouchingSetting"]
      129 GETUPVAL                         R1 6
      130 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      132 LOADB                            R2 1
      133 CALL                             R1 1 1
      134 SETTABLEKS                       R1 R0 K27 ["defaultAbilitiesEnableSprintingSetting"]
      136 GETUPVAL                         R1 2
      137 CALL                             R1 0 1
      138 JUMPIFNOT                        R1 ; [+7]
      139 GETUPVAL                         R1 6
      140 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      142 LOADB                            R2 1
      143 CALL                             R1 1 1
      144 SETTABLEKS                       R1 R0 K28 ["defaultAbilitiesEnableTurningSetting"]
      146 GETUPVAL                         R1 5
      147 CALL                             R1 0 1
      148 JUMPIFNOT                        R1 ; [+7]
      149 GETUPVAL                         R1 6
      150 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      152 LOADB                            R2 0
      153 CALL                             R1 1 1
      154 SETTABLEKS                       R1 R0 K29 ["highFidelityMotionEnabledSetting"]
      156 GETUPVAL                         R1 1
      157 CALL                             R1 0 1
      158 JUMPIFNOT                        R1 ; [+14]
      159 GETUPVAL                         R1 6
      160 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      162 LOADB                            R2 1
      163 CALL                             R1 1 1
      164 SETTABLEKS                       R1 R0 K30 ["defaultAbilitiesEnableHoldingSetting"]
      166 GETUPVAL                         R1 6
      167 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      169 LOADB                            R2 1
      170 CALL                             R1 1 1
      171 SETTABLEKS                       R1 R0 K31 ["defaultAbilitiesEnableReachingSetting"]
      173 RETURN                           R0 1
      174 DUPTABLE                         R0 K32 [{"collisionSetting", "collisionHitAndTouchDetectionSetting", "collisionSizeSetting", "characterControllerModeSetting", "defaultAbilitiesEnableRunningSetting", "defaultAbilitiesEnableJumpingSetting", "defaultAbilitiesEnableSittingSetting", "defaultAbilitiesEnableFallingDownSetting", "defaultAbilitiesEnableGettingUpSetting", "defaultAbilitiesEnableClimbingSetting", "defaultAbilitiesEnableSwimmingSetting"}]
      175 GETUPVAL                         R1 6
      176 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      178 GETIMPORT                        R2 K16 [Enum.AvatarSettingsCollisionMode.Default]
      180 CALL                             R1 1 1
      181 SETTABLEKS                       R1 R0 K0 ["collisionSetting"]
      183 GETUPVAL                         R1 6
      184 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      186 GETIMPORT                        R2 K19 [Enum.AvatarSettingsHitAndTouchDetectionMode.UseCollider]
      188 CALL                             R1 1 1
      189 SETTABLEKS                       R1 R0 K1 ["collisionHitAndTouchDetectionSetting"]
      191 GETUPVAL                         R1 6
      192 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      194 LOADK                            R2 K20 [{0, 0, 0}]
      195 CALL                             R1 1 1
      196 SETTABLEKS                       R1 R0 K2 ["collisionSizeSetting"]
      198 GETUPVAL                         R1 6
      199 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      201 GETIMPORT                        R2 K23 [Enum.AvatarSettingsCharacterControllerMode.LegacyHumanoid]
      203 CALL                             R1 1 1
      204 SETTABLEKS                       R1 R0 K3 ["characterControllerModeSetting"]
      206 GETUPVAL                         R1 6
      207 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      209 LOADB                            R2 1
      210 CALL                             R1 1 1
      211 SETTABLEKS                       R1 R0 K8 ["defaultAbilitiesEnableRunningSetting"]
      213 GETUPVAL                         R1 6
      214 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      216 LOADB                            R2 1
      217 CALL                             R1 1 1
      218 SETTABLEKS                       R1 R0 K7 ["defaultAbilitiesEnableJumpingSetting"]
      220 GETUPVAL                         R1 6
      221 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      223 LOADB                            R2 1
      224 CALL                             R1 1 1
      225 SETTABLEKS                       R1 R0 K9 ["defaultAbilitiesEnableSittingSetting"]
      227 GETUPVAL                         R1 6
      228 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      230 LOADB                            R2 1
      231 CALL                             R1 1 1
      232 SETTABLEKS                       R1 R0 K5 ["defaultAbilitiesEnableFallingDownSetting"]
      234 GETUPVAL                         R1 6
      235 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      237 LOADB                            R2 1
      238 CALL                             R1 1 1
      239 SETTABLEKS                       R1 R0 K6 ["defaultAbilitiesEnableGettingUpSetting"]
      241 GETUPVAL                         R1 6
      242 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      244 LOADB                            R2 1
      245 CALL                             R1 1 1
      246 SETTABLEKS                       R1 R0 K4 ["defaultAbilitiesEnableClimbingSetting"]
      248 GETUPVAL                         R1 6
      249 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      251 LOADB                            R2 1
      252 CALL                             R1 1 1
      253 SETTABLEKS                       R1 R0 K10 ["defaultAbilitiesEnableSwimmingSetting"]
      255 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+15]
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 1
        5 JUMPIF                           R0 ; [+12]
        6 GETUPVAL                         R0 2
        7 CALL                             R0 0 1
        8 JUMPIF                           R0 ; [+9]
        9 GETUPVAL                         R0 3
       10 CALL                             R0 0 1
       11 JUMPIF                           R0 ; [+6]
       12 GETUPVAL                         R0 4
       13 CALL                             R0 0 1
       14 JUMPIF                           R0 ; [+3]
       15 GETUPVAL                         R0 5
       16 CALL                             R0 0 1
       17 JUMPIFNOT                        R0 ; [+156]
       18 DUPTABLE                         R0 K11 [{"collisionSetting", "collisionHitAndTouchDetectionSetting", "collisionSizeSetting", "characterControllerModeSetting", "defaultAbilitiesEnableClimbingSetting", "defaultAbilitiesEnableFallingDownSetting", "defaultAbilitiesEnableGettingUpSetting", "defaultAbilitiesEnableJumpingSetting", "defaultAbilitiesEnableRunningSetting", "defaultAbilitiesEnableSittingSetting", "defaultAbilitiesEnableSwimmingSetting"}]
       19 GETUPVAL                         R1 6
       20 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       22 GETIMPORT                        R2 K16 [Enum.AvatarSettingsCollisionMode.SingleCollider]
       24 CALL                             R1 1 1
       25 SETTABLEKS                       R1 R0 K0 ["collisionSetting"]
       27 GETUPVAL                         R1 6
       28 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       30 GETIMPORT                        R2 K19 [Enum.AvatarSettingsHitAndTouchDetectionMode.UseParts]
       32 CALL                             R1 1 1
       33 SETTABLEKS                       R1 R0 K1 ["collisionHitAndTouchDetectionSetting"]
       35 GETUPVAL                         R1 6
       36 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       38 LOADK                            R2 K20 [{2, 2, 2}]
       39 CALL                             R1 1 1
       40 SETTABLEKS                       R1 R0 K2 ["collisionSizeSetting"]
       42 GETUPVAL                         R1 6
       43 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       45 GETIMPORT                        R2 K23 [Enum.AvatarSettingsCharacterControllerMode.LuaCharacterController]
       47 CALL                             R1 1 1
       48 SETTABLEKS                       R1 R0 K3 ["characterControllerModeSetting"]
       50 GETUPVAL                         R1 6
       51 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       53 LOADB                            R2 0
       54 CALL                             R1 1 1
       55 SETTABLEKS                       R1 R0 K4 ["defaultAbilitiesEnableClimbingSetting"]
       57 GETUPVAL                         R1 6
       58 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       60 LOADB                            R2 0
       61 CALL                             R1 1 1
       62 SETTABLEKS                       R1 R0 K5 ["defaultAbilitiesEnableFallingDownSetting"]
       64 GETUPVAL                         R1 6
       65 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       67 LOADB                            R2 0
       68 CALL                             R1 1 1
       69 SETTABLEKS                       R1 R0 K6 ["defaultAbilitiesEnableGettingUpSetting"]
       71 GETUPVAL                         R1 6
       72 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       74 LOADB                            R2 0
       75 CALL                             R1 1 1
       76 SETTABLEKS                       R1 R0 K7 ["defaultAbilitiesEnableJumpingSetting"]
       78 GETUPVAL                         R1 6
       79 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       81 LOADB                            R2 0
       82 CALL                             R1 1 1
       83 SETTABLEKS                       R1 R0 K8 ["defaultAbilitiesEnableRunningSetting"]
       85 GETUPVAL                         R1 6
       86 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       88 LOADB                            R2 0
       89 CALL                             R1 1 1
       90 SETTABLEKS                       R1 R0 K9 ["defaultAbilitiesEnableSittingSetting"]
       92 GETUPVAL                         R1 6
       93 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
       95 LOADB                            R2 0
       96 CALL                             R1 1 1
       97 SETTABLEKS                       R1 R0 K10 ["defaultAbilitiesEnableSwimmingSetting"]
       99 GETUPVAL                         R1 3
      100 CALL                             R1 0 1
      101 JUMPIFNOT                        R1 ; [+7]
      102 GETUPVAL                         R1 6
      103 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      105 LOADB                            R2 0
      106 CALL                             R1 1 1
      107 SETTABLEKS                       R1 R0 K24 ["collisionBodyPartsCollidableOnDeathSetting"]
      109 GETUPVAL                         R1 4
      110 CALL                             R1 0 1
      111 JUMPIFNOT                        R1 ; [+7]
      112 GETUPVAL                         R1 6
      113 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      115 LOADK                            R2 K25 [{3, 7, 2}]
      116 CALL                             R1 1 1
      117 SETTABLEKS                       R1 R0 K26 ["collisionHitboxSizeSetting"]
      119 GETUPVAL                         R1 0
      120 CALL                             R1 0 1
      121 JUMPIFNOT                        R1 ; [+14]
      122 GETUPVAL                         R1 6
      123 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      125 LOADB                            R2 0
      126 CALL                             R1 1 1
      127 SETTABLEKS                       R1 R0 K27 ["defaultAbilitiesEnableCrouchingSetting"]
      129 GETUPVAL                         R1 6
      130 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      132 LOADB                            R2 0
      133 CALL                             R1 1 1
      134 SETTABLEKS                       R1 R0 K28 ["defaultAbilitiesEnableSprintingSetting"]
      136 GETUPVAL                         R1 2
      137 CALL                             R1 0 1
      138 JUMPIFNOT                        R1 ; [+7]
      139 GETUPVAL                         R1 6
      140 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      142 LOADB                            R2 0
      143 CALL                             R1 1 1
      144 SETTABLEKS                       R1 R0 K29 ["defaultAbilitiesEnableTurningSetting"]
      146 GETUPVAL                         R1 5
      147 CALL                             R1 0 1
      148 JUMPIFNOT                        R1 ; [+7]
      149 GETUPVAL                         R1 6
      150 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      152 LOADB                            R2 0
      153 CALL                             R1 1 1
      154 SETTABLEKS                       R1 R0 K30 ["highFidelityMotionEnabledSetting"]
      156 GETUPVAL                         R1 1
      157 CALL                             R1 0 1
      158 JUMPIFNOT                        R1 ; [+14]
      159 GETUPVAL                         R1 6
      160 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      162 LOADB                            R2 0
      163 CALL                             R1 1 1
      164 SETTABLEKS                       R1 R0 K31 ["defaultAbilitiesEnableHoldingSetting"]
      166 GETUPVAL                         R1 6
      167 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      169 LOADB                            R2 0
      170 CALL                             R1 1 1
      171 SETTABLEKS                       R1 R0 K32 ["defaultAbilitiesEnableReachingSetting"]
      173 RETURN                           R0 1
      174 DUPTABLE                         R0 K33 [{"collisionSetting", "collisionHitAndTouchDetectionSetting", "collisionSizeSetting", "characterControllerModeSetting", "defaultAbilitiesEnableRunningSetting", "defaultAbilitiesEnableJumpingSetting", "defaultAbilitiesEnableSittingSetting", "defaultAbilitiesEnableFallingDownSetting", "defaultAbilitiesEnableGettingUpSetting", "defaultAbilitiesEnableClimbingSetting", "defaultAbilitiesEnableSwimmingSetting"}]
      175 GETUPVAL                         R1 6
      176 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      178 GETIMPORT                        R2 K16 [Enum.AvatarSettingsCollisionMode.SingleCollider]
      180 CALL                             R1 1 1
      181 SETTABLEKS                       R1 R0 K0 ["collisionSetting"]
      183 GETUPVAL                         R1 6
      184 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      186 GETIMPORT                        R2 K19 [Enum.AvatarSettingsHitAndTouchDetectionMode.UseParts]
      188 CALL                             R1 1 1
      189 SETTABLEKS                       R1 R0 K1 ["collisionHitAndTouchDetectionSetting"]
      191 GETUPVAL                         R1 6
      192 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      194 LOADK                            R2 K20 [{2, 2, 2}]
      195 CALL                             R1 1 1
      196 SETTABLEKS                       R1 R0 K2 ["collisionSizeSetting"]
      198 GETUPVAL                         R1 6
      199 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      201 GETIMPORT                        R2 K23 [Enum.AvatarSettingsCharacterControllerMode.LuaCharacterController]
      203 CALL                             R1 1 1
      204 SETTABLEKS                       R1 R0 K3 ["characterControllerModeSetting"]
      206 GETUPVAL                         R1 6
      207 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      209 LOADB                            R2 0
      210 CALL                             R1 1 1
      211 SETTABLEKS                       R1 R0 K8 ["defaultAbilitiesEnableRunningSetting"]
      213 GETUPVAL                         R1 6
      214 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      216 LOADB                            R2 0
      217 CALL                             R1 1 1
      218 SETTABLEKS                       R1 R0 K7 ["defaultAbilitiesEnableJumpingSetting"]
      220 GETUPVAL                         R1 6
      221 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      223 LOADB                            R2 0
      224 CALL                             R1 1 1
      225 SETTABLEKS                       R1 R0 K9 ["defaultAbilitiesEnableSittingSetting"]
      227 GETUPVAL                         R1 6
      228 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      230 LOADB                            R2 0
      231 CALL                             R1 1 1
      232 SETTABLEKS                       R1 R0 K5 ["defaultAbilitiesEnableFallingDownSetting"]
      234 GETUPVAL                         R1 6
      235 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      237 LOADB                            R2 0
      238 CALL                             R1 1 1
      239 SETTABLEKS                       R1 R0 K6 ["defaultAbilitiesEnableGettingUpSetting"]
      241 GETUPVAL                         R1 6
      242 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      244 LOADB                            R2 0
      245 CALL                             R1 1 1
      246 SETTABLEKS                       R1 R0 K4 ["defaultAbilitiesEnableClimbingSetting"]
      248 GETUPVAL                         R1 6
      249 GETTABLEKS                       R1 R1 K12 ["mockUseSetting"]
      251 LOADB                            R2 0
      252 CALL                             R1 1 1
      253 SETTABLEKS                       R1 R0 K10 ["defaultAbilitiesEnableSwimmingSetting"]
      255 RETURN                           R0 1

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
       22 GETTABLEKS                       R3 R3 K10 ["getEngineFeatureAvatarSettingsBodyPartsCollidableOnDeath"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Src"]
       29 GETTABLEKS                       R4 R4 K9 ["Flags"]
       31 GETTABLEKS                       R4 R4 K11 ["getEngineFeatureAvatarSettingsHighFidelityMotion"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K6 ["Src"]
       38 GETTABLEKS                       R5 R5 K9 ["Flags"]
       40 GETTABLEKS                       R5 R5 K12 ["getEngineFeatureAvatarSettingsHitbox"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K6 ["Src"]
       47 GETTABLEKS                       R6 R6 K9 ["Flags"]
       49 GETTABLEKS                       R6 R6 K13 ["getFFlagAvatarSettingsCrouchSprintStrafe"]
       51 CALL                             R5 1 1
       52 GETIMPORT                        R6 K5 [require]
       54 GETTABLEKS                       R7 R0 K6 ["Src"]
       56 GETTABLEKS                       R7 R7 K9 ["Flags"]
       58 GETTABLEKS                       R7 R7 K14 ["getFFlagAvatarSettingsReachHold"]
       60 CALL                             R6 1 1
       61 GETIMPORT                        R7 K5 [require]
       63 GETTABLEKS                       R8 R0 K6 ["Src"]
       65 GETTABLEKS                       R8 R8 K9 ["Flags"]
       67 GETTABLEKS                       R8 R8 K15 ["getFFlagAvatarSettingsTurning"]
       69 CALL                             R7 1 1
       70 GETIMPORT                        R8 K5 [require]
       72 GETTABLEKS                       R9 R0 K6 ["Src"]
       74 GETTABLEKS                       R9 R9 K16 ["tests"]
       76 GETTABLEKS                       R9 R9 K7 ["Util"]
       78 GETTABLEKS                       R9 R9 K17 ["mockUseSetting"]
       80 CALL                             R8 1 1
       81 NEWTABLE                         R9 2 0
       83 DUPCLOSURE                       R10 K18 [PROTO_0]
       84 CAPTURE                          VAL R5
       85 CAPTURE                          VAL R6
       86 CAPTURE                          VAL R7
       87 CAPTURE                          VAL R2
       88 CAPTURE                          VAL R4
       89 CAPTURE                          VAL R3
       90 CAPTURE                          VAL R8
       91 SETTABLEKS                       R10 R9 K19 ["primaryPreset"]
       93 DUPCLOSURE                       R10 K20 [PROTO_1]
       94 CAPTURE                          VAL R5
       95 CAPTURE                          VAL R6
       96 CAPTURE                          VAL R7
       97 CAPTURE                          VAL R2
       98 CAPTURE                          VAL R4
       99 CAPTURE                          VAL R3
      100 CAPTURE                          VAL R8
      101 SETTABLEKS                       R10 R9 K21 ["secondaryPreset"]
      103 RETURN                           R9 1
