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
       17 JUMPIFNOT                        R0 ; [+164]
       18 DUPTABLE                         R0 K12 [{"collisionSetting", "collisionHitAndTouchDetectionSetting", "collisionMethodSetting", "collisionSizeSetting", "characterControllerModeSetting", "defaultAbilitiesEnableClimbingSetting", "defaultAbilitiesEnableFallingDownSetting", "defaultAbilitiesEnableGettingUpSetting", "defaultAbilitiesEnableJumpingSetting", "defaultAbilitiesEnableRunningSetting", "defaultAbilitiesEnableSittingSetting", "defaultAbilitiesEnableSwimmingSetting"}]
       19 GETUPVAL                         R1 6
       20 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       22 GETIMPORT                        R2 K17 [Enum.AvatarSettingsCollisionMode.Default]
       24 CALL                             R1 1 1
       25 SETTABLEKS                       R1 R0 K0 ["collisionSetting"]
       27 GETUPVAL                         R1 6
       28 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       30 GETIMPORT                        R2 K20 [Enum.AvatarSettingsHitAndTouchDetectionMode.UseCollider]
       32 CALL                             R1 1 1
       33 SETTABLEKS                       R1 R0 K1 ["collisionHitAndTouchDetectionSetting"]
       35 GETUPVAL                         R1 6
       36 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       38 GETIMPORT                        R2 K23 [Enum.AvatarSettingsLegacyCollisionMode.InnerBoxColliders]
       40 CALL                             R1 1 1
       41 SETTABLEKS                       R1 R0 K2 ["collisionMethodSetting"]
       43 GETUPVAL                         R1 6
       44 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       46 LOADK                            R2 K24 [{0, 0, 0}]
       47 CALL                             R1 1 1
       48 SETTABLEKS                       R1 R0 K3 ["collisionSizeSetting"]
       50 GETUPVAL                         R1 6
       51 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       53 GETIMPORT                        R2 K27 [Enum.AvatarSettingsCharacterControllerMode.LegacyHumanoid]
       55 CALL                             R1 1 1
       56 SETTABLEKS                       R1 R0 K4 ["characterControllerModeSetting"]
       58 GETUPVAL                         R1 6
       59 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       61 LOADB                            R2 1
       62 CALL                             R1 1 1
       63 SETTABLEKS                       R1 R0 K5 ["defaultAbilitiesEnableClimbingSetting"]
       65 GETUPVAL                         R1 6
       66 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       68 LOADB                            R2 1
       69 CALL                             R1 1 1
       70 SETTABLEKS                       R1 R0 K6 ["defaultAbilitiesEnableFallingDownSetting"]
       72 GETUPVAL                         R1 6
       73 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       75 LOADB                            R2 1
       76 CALL                             R1 1 1
       77 SETTABLEKS                       R1 R0 K7 ["defaultAbilitiesEnableGettingUpSetting"]
       79 GETUPVAL                         R1 6
       80 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       82 LOADB                            R2 1
       83 CALL                             R1 1 1
       84 SETTABLEKS                       R1 R0 K8 ["defaultAbilitiesEnableJumpingSetting"]
       86 GETUPVAL                         R1 6
       87 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       89 LOADB                            R2 1
       90 CALL                             R1 1 1
       91 SETTABLEKS                       R1 R0 K9 ["defaultAbilitiesEnableRunningSetting"]
       93 GETUPVAL                         R1 6
       94 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       96 LOADB                            R2 1
       97 CALL                             R1 1 1
       98 SETTABLEKS                       R1 R0 K10 ["defaultAbilitiesEnableSittingSetting"]
      100 GETUPVAL                         R1 6
      101 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      103 LOADB                            R2 1
      104 CALL                             R1 1 1
      105 SETTABLEKS                       R1 R0 K11 ["defaultAbilitiesEnableSwimmingSetting"]
      107 GETUPVAL                         R1 3
      108 CALL                             R1 0 1
      109 JUMPIFNOT                        R1 ; [+7]
      110 GETUPVAL                         R1 6
      111 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      113 LOADB                            R2 1
      114 CALL                             R1 1 1
      115 SETTABLEKS                       R1 R0 K28 ["collisionBodyPartsCollidableOnDeathSetting"]
      117 GETUPVAL                         R1 4
      118 CALL                             R1 0 1
      119 JUMPIFNOT                        R1 ; [+7]
      120 GETUPVAL                         R1 6
      121 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      123 LOADK                            R2 K24 [{0, 0, 0}]
      124 CALL                             R1 1 1
      125 SETTABLEKS                       R1 R0 K29 ["collisionHitboxSizeSetting"]
      127 GETUPVAL                         R1 0
      128 CALL                             R1 0 1
      129 JUMPIFNOT                        R1 ; [+14]
      130 GETUPVAL                         R1 6
      131 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      133 LOADB                            R2 1
      134 CALL                             R1 1 1
      135 SETTABLEKS                       R1 R0 K30 ["defaultAbilitiesEnableCrouchingSetting"]
      137 GETUPVAL                         R1 6
      138 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      140 LOADB                            R2 1
      141 CALL                             R1 1 1
      142 SETTABLEKS                       R1 R0 K31 ["defaultAbilitiesEnableSprintingSetting"]
      144 GETUPVAL                         R1 2
      145 CALL                             R1 0 1
      146 JUMPIFNOT                        R1 ; [+7]
      147 GETUPVAL                         R1 6
      148 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      150 LOADB                            R2 1
      151 CALL                             R1 1 1
      152 SETTABLEKS                       R1 R0 K32 ["defaultAbilitiesEnableTurningSetting"]
      154 GETUPVAL                         R1 5
      155 CALL                             R1 0 1
      156 JUMPIFNOT                        R1 ; [+7]
      157 GETUPVAL                         R1 6
      158 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      160 LOADB                            R2 0
      161 CALL                             R1 1 1
      162 SETTABLEKS                       R1 R0 K33 ["highFidelityMotionEnabledSetting"]
      164 GETUPVAL                         R1 1
      165 CALL                             R1 0 1
      166 JUMPIFNOT                        R1 ; [+14]
      167 GETUPVAL                         R1 6
      168 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      170 LOADB                            R2 1
      171 CALL                             R1 1 1
      172 SETTABLEKS                       R1 R0 K34 ["defaultAbilitiesEnableHoldingSetting"]
      174 GETUPVAL                         R1 6
      175 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      177 LOADB                            R2 1
      178 CALL                             R1 1 1
      179 SETTABLEKS                       R1 R0 K35 ["defaultAbilitiesEnableReachingSetting"]
      181 RETURN                           R0 1
      182 DUPTABLE                         R0 K36 [{"collisionSetting", "collisionHitAndTouchDetectionSetting", "collisionMethodSetting", "collisionSizeSetting", "characterControllerModeSetting", "defaultAbilitiesEnableRunningSetting", "defaultAbilitiesEnableJumpingSetting", "defaultAbilitiesEnableSittingSetting", "defaultAbilitiesEnableFallingDownSetting", "defaultAbilitiesEnableGettingUpSetting", "defaultAbilitiesEnableClimbingSetting", "defaultAbilitiesEnableSwimmingSetting"}]
      183 GETUPVAL                         R1 6
      184 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      186 GETIMPORT                        R2 K17 [Enum.AvatarSettingsCollisionMode.Default]
      188 CALL                             R1 1 1
      189 SETTABLEKS                       R1 R0 K0 ["collisionSetting"]
      191 GETUPVAL                         R1 6
      192 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      194 GETIMPORT                        R2 K20 [Enum.AvatarSettingsHitAndTouchDetectionMode.UseCollider]
      196 CALL                             R1 1 1
      197 SETTABLEKS                       R1 R0 K1 ["collisionHitAndTouchDetectionSetting"]
      199 GETUPVAL                         R1 6
      200 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      202 GETIMPORT                        R2 K23 [Enum.AvatarSettingsLegacyCollisionMode.InnerBoxColliders]
      204 CALL                             R1 1 1
      205 SETTABLEKS                       R1 R0 K2 ["collisionMethodSetting"]
      207 GETUPVAL                         R1 6
      208 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      210 LOADK                            R2 K24 [{0, 0, 0}]
      211 CALL                             R1 1 1
      212 SETTABLEKS                       R1 R0 K3 ["collisionSizeSetting"]
      214 GETUPVAL                         R1 6
      215 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      217 GETIMPORT                        R2 K27 [Enum.AvatarSettingsCharacterControllerMode.LegacyHumanoid]
      219 CALL                             R1 1 1
      220 SETTABLEKS                       R1 R0 K4 ["characterControllerModeSetting"]
      222 GETUPVAL                         R1 6
      223 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      225 LOADB                            R2 1
      226 CALL                             R1 1 1
      227 SETTABLEKS                       R1 R0 K9 ["defaultAbilitiesEnableRunningSetting"]
      229 GETUPVAL                         R1 6
      230 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      232 LOADB                            R2 1
      233 CALL                             R1 1 1
      234 SETTABLEKS                       R1 R0 K8 ["defaultAbilitiesEnableJumpingSetting"]
      236 GETUPVAL                         R1 6
      237 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      239 LOADB                            R2 1
      240 CALL                             R1 1 1
      241 SETTABLEKS                       R1 R0 K10 ["defaultAbilitiesEnableSittingSetting"]
      243 GETUPVAL                         R1 6
      244 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      246 LOADB                            R2 1
      247 CALL                             R1 1 1
      248 SETTABLEKS                       R1 R0 K6 ["defaultAbilitiesEnableFallingDownSetting"]
      250 GETUPVAL                         R1 6
      251 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      253 LOADB                            R2 1
      254 CALL                             R1 1 1
      255 SETTABLEKS                       R1 R0 K7 ["defaultAbilitiesEnableGettingUpSetting"]
      257 GETUPVAL                         R1 6
      258 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      260 LOADB                            R2 1
      261 CALL                             R1 1 1
      262 SETTABLEKS                       R1 R0 K5 ["defaultAbilitiesEnableClimbingSetting"]
      264 GETUPVAL                         R1 6
      265 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      267 LOADB                            R2 1
      268 CALL                             R1 1 1
      269 SETTABLEKS                       R1 R0 K11 ["defaultAbilitiesEnableSwimmingSetting"]
      271 RETURN                           R0 1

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
       17 JUMPIFNOT                        R0 ; [+164]
       18 DUPTABLE                         R0 K12 [{"collisionSetting", "collisionHitAndTouchDetectionSetting", "collisionMethodSetting", "collisionSizeSetting", "characterControllerModeSetting", "defaultAbilitiesEnableClimbingSetting", "defaultAbilitiesEnableFallingDownSetting", "defaultAbilitiesEnableGettingUpSetting", "defaultAbilitiesEnableJumpingSetting", "defaultAbilitiesEnableRunningSetting", "defaultAbilitiesEnableSittingSetting", "defaultAbilitiesEnableSwimmingSetting"}]
       19 GETUPVAL                         R1 6
       20 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       22 GETIMPORT                        R2 K17 [Enum.AvatarSettingsCollisionMode.SingleCollider]
       24 CALL                             R1 1 1
       25 SETTABLEKS                       R1 R0 K0 ["collisionSetting"]
       27 GETUPVAL                         R1 6
       28 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       30 GETIMPORT                        R2 K20 [Enum.AvatarSettingsHitAndTouchDetectionMode.UseParts]
       32 CALL                             R1 1 1
       33 SETTABLEKS                       R1 R0 K1 ["collisionHitAndTouchDetectionSetting"]
       35 GETUPVAL                         R1 6
       36 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       38 GETIMPORT                        R2 K23 [Enum.AvatarSettingsLegacyCollisionMode.InnerBoxColliders]
       40 CALL                             R1 1 1
       41 SETTABLEKS                       R1 R0 K2 ["collisionMethodSetting"]
       43 GETUPVAL                         R1 6
       44 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       46 LOADK                            R2 K24 [{2, 2, 2}]
       47 CALL                             R1 1 1
       48 SETTABLEKS                       R1 R0 K3 ["collisionSizeSetting"]
       50 GETUPVAL                         R1 6
       51 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       53 GETIMPORT                        R2 K27 [Enum.AvatarSettingsCharacterControllerMode.LuaCharacterController]
       55 CALL                             R1 1 1
       56 SETTABLEKS                       R1 R0 K4 ["characterControllerModeSetting"]
       58 GETUPVAL                         R1 6
       59 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       61 LOADB                            R2 0
       62 CALL                             R1 1 1
       63 SETTABLEKS                       R1 R0 K5 ["defaultAbilitiesEnableClimbingSetting"]
       65 GETUPVAL                         R1 6
       66 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       68 LOADB                            R2 0
       69 CALL                             R1 1 1
       70 SETTABLEKS                       R1 R0 K6 ["defaultAbilitiesEnableFallingDownSetting"]
       72 GETUPVAL                         R1 6
       73 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       75 LOADB                            R2 0
       76 CALL                             R1 1 1
       77 SETTABLEKS                       R1 R0 K7 ["defaultAbilitiesEnableGettingUpSetting"]
       79 GETUPVAL                         R1 6
       80 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       82 LOADB                            R2 0
       83 CALL                             R1 1 1
       84 SETTABLEKS                       R1 R0 K8 ["defaultAbilitiesEnableJumpingSetting"]
       86 GETUPVAL                         R1 6
       87 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       89 LOADB                            R2 0
       90 CALL                             R1 1 1
       91 SETTABLEKS                       R1 R0 K9 ["defaultAbilitiesEnableRunningSetting"]
       93 GETUPVAL                         R1 6
       94 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
       96 LOADB                            R2 0
       97 CALL                             R1 1 1
       98 SETTABLEKS                       R1 R0 K10 ["defaultAbilitiesEnableSittingSetting"]
      100 GETUPVAL                         R1 6
      101 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      103 LOADB                            R2 0
      104 CALL                             R1 1 1
      105 SETTABLEKS                       R1 R0 K11 ["defaultAbilitiesEnableSwimmingSetting"]
      107 GETUPVAL                         R1 3
      108 CALL                             R1 0 1
      109 JUMPIFNOT                        R1 ; [+7]
      110 GETUPVAL                         R1 6
      111 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      113 LOADB                            R2 0
      114 CALL                             R1 1 1
      115 SETTABLEKS                       R1 R0 K28 ["collisionBodyPartsCollidableOnDeathSetting"]
      117 GETUPVAL                         R1 4
      118 CALL                             R1 0 1
      119 JUMPIFNOT                        R1 ; [+7]
      120 GETUPVAL                         R1 6
      121 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      123 LOADK                            R2 K29 [{3, 7, 2}]
      124 CALL                             R1 1 1
      125 SETTABLEKS                       R1 R0 K30 ["collisionHitboxSizeSetting"]
      127 GETUPVAL                         R1 0
      128 CALL                             R1 0 1
      129 JUMPIFNOT                        R1 ; [+14]
      130 GETUPVAL                         R1 6
      131 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      133 LOADB                            R2 0
      134 CALL                             R1 1 1
      135 SETTABLEKS                       R1 R0 K31 ["defaultAbilitiesEnableCrouchingSetting"]
      137 GETUPVAL                         R1 6
      138 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      140 LOADB                            R2 0
      141 CALL                             R1 1 1
      142 SETTABLEKS                       R1 R0 K32 ["defaultAbilitiesEnableSprintingSetting"]
      144 GETUPVAL                         R1 2
      145 CALL                             R1 0 1
      146 JUMPIFNOT                        R1 ; [+7]
      147 GETUPVAL                         R1 6
      148 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      150 LOADB                            R2 0
      151 CALL                             R1 1 1
      152 SETTABLEKS                       R1 R0 K33 ["defaultAbilitiesEnableTurningSetting"]
      154 GETUPVAL                         R1 5
      155 CALL                             R1 0 1
      156 JUMPIFNOT                        R1 ; [+7]
      157 GETUPVAL                         R1 6
      158 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      160 LOADB                            R2 0
      161 CALL                             R1 1 1
      162 SETTABLEKS                       R1 R0 K34 ["highFidelityMotionEnabledSetting"]
      164 GETUPVAL                         R1 1
      165 CALL                             R1 0 1
      166 JUMPIFNOT                        R1 ; [+14]
      167 GETUPVAL                         R1 6
      168 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      170 LOADB                            R2 0
      171 CALL                             R1 1 1
      172 SETTABLEKS                       R1 R0 K35 ["defaultAbilitiesEnableHoldingSetting"]
      174 GETUPVAL                         R1 6
      175 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      177 LOADB                            R2 0
      178 CALL                             R1 1 1
      179 SETTABLEKS                       R1 R0 K36 ["defaultAbilitiesEnableReachingSetting"]
      181 RETURN                           R0 1
      182 DUPTABLE                         R0 K37 [{"collisionSetting", "collisionHitAndTouchDetectionSetting", "collisionMethodSetting", "collisionSizeSetting", "characterControllerModeSetting", "defaultAbilitiesEnableRunningSetting", "defaultAbilitiesEnableJumpingSetting", "defaultAbilitiesEnableSittingSetting", "defaultAbilitiesEnableFallingDownSetting", "defaultAbilitiesEnableGettingUpSetting", "defaultAbilitiesEnableClimbingSetting", "defaultAbilitiesEnableSwimmingSetting"}]
      183 GETUPVAL                         R1 6
      184 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      186 GETIMPORT                        R2 K17 [Enum.AvatarSettingsCollisionMode.SingleCollider]
      188 CALL                             R1 1 1
      189 SETTABLEKS                       R1 R0 K0 ["collisionSetting"]
      191 GETUPVAL                         R1 6
      192 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      194 GETIMPORT                        R2 K20 [Enum.AvatarSettingsHitAndTouchDetectionMode.UseParts]
      196 CALL                             R1 1 1
      197 SETTABLEKS                       R1 R0 K1 ["collisionHitAndTouchDetectionSetting"]
      199 GETUPVAL                         R1 6
      200 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      202 GETIMPORT                        R2 K23 [Enum.AvatarSettingsLegacyCollisionMode.InnerBoxColliders]
      204 CALL                             R1 1 1
      205 SETTABLEKS                       R1 R0 K2 ["collisionMethodSetting"]
      207 GETUPVAL                         R1 6
      208 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      210 LOADK                            R2 K24 [{2, 2, 2}]
      211 CALL                             R1 1 1
      212 SETTABLEKS                       R1 R0 K3 ["collisionSizeSetting"]
      214 GETUPVAL                         R1 6
      215 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      217 GETIMPORT                        R2 K27 [Enum.AvatarSettingsCharacterControllerMode.LuaCharacterController]
      219 CALL                             R1 1 1
      220 SETTABLEKS                       R1 R0 K4 ["characterControllerModeSetting"]
      222 GETUPVAL                         R1 6
      223 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      225 LOADB                            R2 0
      226 CALL                             R1 1 1
      227 SETTABLEKS                       R1 R0 K9 ["defaultAbilitiesEnableRunningSetting"]
      229 GETUPVAL                         R1 6
      230 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      232 LOADB                            R2 0
      233 CALL                             R1 1 1
      234 SETTABLEKS                       R1 R0 K8 ["defaultAbilitiesEnableJumpingSetting"]
      236 GETUPVAL                         R1 6
      237 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      239 LOADB                            R2 0
      240 CALL                             R1 1 1
      241 SETTABLEKS                       R1 R0 K10 ["defaultAbilitiesEnableSittingSetting"]
      243 GETUPVAL                         R1 6
      244 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      246 LOADB                            R2 0
      247 CALL                             R1 1 1
      248 SETTABLEKS                       R1 R0 K6 ["defaultAbilitiesEnableFallingDownSetting"]
      250 GETUPVAL                         R1 6
      251 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      253 LOADB                            R2 0
      254 CALL                             R1 1 1
      255 SETTABLEKS                       R1 R0 K7 ["defaultAbilitiesEnableGettingUpSetting"]
      257 GETUPVAL                         R1 6
      258 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      260 LOADB                            R2 0
      261 CALL                             R1 1 1
      262 SETTABLEKS                       R1 R0 K5 ["defaultAbilitiesEnableClimbingSetting"]
      264 GETUPVAL                         R1 6
      265 GETTABLEKS                       R1 R1 K13 ["mockUseSetting"]
      267 LOADB                            R2 0
      268 CALL                             R1 1 1
      269 SETTABLEKS                       R1 R0 K11 ["defaultAbilitiesEnableSwimmingSetting"]
      271 RETURN                           R0 1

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
