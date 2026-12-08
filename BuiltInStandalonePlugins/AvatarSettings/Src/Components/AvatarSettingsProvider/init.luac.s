PROTO_0:
        0 GETIMPORT                        R1 K1 [error]
        2 LOADK                            R2 K2 ["Should never call the temporary setAvatarPreset function"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_1:
        0 NEWTABLE                         R1 4 0
        2 GETUPVAL                         R2 0
        3 GETIMPORT                        R3 K3 [Enum.GameAvatarType.R15]
        5 GETUPVAL                         R4 1
        6 GETTABLEKS                       R4 R4 K4 ["createInvokeArgs"]
        8 MOVE                             R5 R0
        9 GETUPVAL                         R6 2
       10 GETTABLEKS                       R6 R6 K5 ["avatarType"]
       12 CALL                             R4 2 -1
       13 CALL                             R2 -1 1
       14 SETTABLEKS                       R2 R1 K5 ["avatarType"]
       16 DUPCLOSURE                       R2 K6 [PROTO_0]
       17 SETTABLEKS                       R2 R1 K7 ["setAvatarPreset"]
       19 GETUPVAL                         R2 3
       20 GETTABLEKS                       R2 R2 K8 ["useState"]
       22 LOADB                            R3 0
       23 CALL                             R2 1 2
       24 SETTABLEKS                       R2 R1 K9 ["previewToggled"]
       26 SETTABLEKS                       R3 R1 K10 ["setPreviewToggled"]
       28 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 0
        3 JUMPIF                           R1 ; [+8]
        4 GETUPVAL                         R2 1
        5 GETUPVAL                         R4 2
        6 GETTABLEKS                       R4 R4 K0 ["currentSettingsPage"]
        8 MOVE                             R5 R0
        9 NAMECALL                         R2 R2 K1 ["Invoke"]
       11 CALL                             R2 3 0
       12 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["select"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 GETUPVAL                         R4 2
        6 CALL                             R1 3 0
        7 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 [196.2]
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 NAMECALL                         R2 R2 K1 ["use"]
        6 CALL                             R2 1 1
        7 NAMECALL                         R2 R2 K2 ["get"]
        9 CALL                             R2 1 1
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K3 ["useState"]
       13 LOADK                            R4 K4 ["General"]
       14 CALL                             R3 1 2
       15 NEWCLOSURE                       R5 P0
       16 CAPTURE                          VAL R4
       17 CAPTURE                          VAL R2
       18 CAPTURE                          UPVAL U3
       19 GETUPVAL                         R6 2
       20 GETTABLEKS                       R6 R6 K5 ["useRef"]
       22 LOADNIL                          R7
       23 CALL                             R6 1 1
       24 DUPTABLE                         R7 K7 [{"settings"}]
       25 DUPTABLE                         R8 K18 [{"workspaceGravity", "navigationBarSettings", "currentSettingsPage", "setCurrentSettingsPage", "categoryListExpanded", "bodySettings", "movementSettings", "animationSettings", "accessoriesSettings", "clothingSettings"}]
       26 SETTABLEKS                       R1 R8 K8 ["workspaceGravity"]
       28 GETUPVAL                         R9 4
       29 MOVE                             R10 R2
       30 CALL                             R9 1 1
       31 SETTABLEKS                       R9 R8 K9 ["navigationBarSettings"]
       33 SETTABLEKS                       R3 R8 K10 ["currentSettingsPage"]
       35 SETTABLEKS                       R5 R8 K11 ["setCurrentSettingsPage"]
       37 GETUPVAL                         R9 5
       38 LOADB                            R10 0
       39 CALL                             R9 1 1
       40 SETTABLEKS                       R9 R8 K12 ["categoryListExpanded"]
       42 GETUPVAL                         R9 6
       43 MOVE                             R10 R2
       44 CALL                             R9 1 1
       45 SETTABLEKS                       R9 R8 K13 ["bodySettings"]
       47 GETUPVAL                         R9 7
       48 MOVE                             R10 R2
       49 CALL                             R9 1 1
       50 SETTABLEKS                       R9 R8 K14 ["movementSettings"]
       52 GETUPVAL                         R9 8
       53 MOVE                             R10 R2
       54 CALL                             R9 1 1
       55 SETTABLEKS                       R9 R8 K15 ["animationSettings"]
       57 GETUPVAL                         R9 9
       58 MOVE                             R10 R2
       59 CALL                             R9 1 1
       60 SETTABLEKS                       R9 R8 K16 ["accessoriesSettings"]
       62 GETUPVAL                         R9 10
       63 MOVE                             R10 R2
       64 CALL                             R9 1 1
       65 SETTABLEKS                       R9 R8 K17 ["clothingSettings"]
       67 SETTABLEKS                       R8 R7 K6 ["settings"]
       69 GETTABLEKS                       R10 R7 K6 ["settings"]
       71 JUMPIFNOTEQKNIL                  R10 ; [+2]
       73 LOADB                            R9 0 +1
       74 LOADB                            R9 1
       75 FASTCALL2K                       ASSERT R9 K19 ; [+4]
       77 LOADK                            R10 K19 ["Settings must not be nil in AvatarSettingsContext"]
       78 GETIMPORT                        R8 K21 [assert]
       80 CALL                             R8 2 0
       81 GETTABLEKS                       R8 R7 K6 ["settings"]
       83 GETTABLEKS                       R8 R8 K9 ["navigationBarSettings"]
       85 GETUPVAL                         R9 11
       86 GETTABLEKS                       R9 R9 K22 ["createPresetTypeSetter"]
       88 MOVE                             R10 R7
       89 CALL                             R9 1 1
       90 SETTABLEKS                       R9 R8 K23 ["setAvatarPreset"]
       92 GETTABLEKS                       R8 R7 K6 ["settings"]
       94 GETTABLEKS                       R9 R8 K14 ["movementSettings"]
       96 GETTABLEKS                       R9 R9 K24 ["highFidelityMotionEnabledSetting"]
       98 JUMPIFNOT                        R9 ; [+8]
       99 GETTABLEKS                       R9 R8 K14 ["movementSettings"]
      101 NEWCLOSURE                       R10 P1
      102 CAPTURE                          UPVAL U12
      103 CAPTURE                          VAL R8
      104 CAPTURE                          VAL R6
      105 SETTABLEKS                       R10 R9 K25 ["selectMotionSystem"]
      107 GETUPVAL                         R9 13
      108 MOVE                             R10 R7
      109 MOVE                             R11 R2
      110 CALL                             R9 2 0
      111 GETUPVAL                         R9 14
      112 MOVE                             R10 R7
      113 MOVE                             R11 R2
      114 CALL                             R9 2 0
      115 GETUPVAL                         R9 15
      116 MOVE                             R10 R7
      117 MOVE                             R11 R2
      118 CALL                             R9 2 0
      119 GETUPVAL                         R9 16
      120 MOVE                             R10 R7
      121 MOVE                             R11 R2
      122 CALL                             R9 2 0
      123 GETUPVAL                         R9 17
      124 MOVE                             R10 R7
      125 MOVE                             R11 R2
      126 CALL                             R9 2 0
      127 GETUPVAL                         R9 18
      128 MOVE                             R10 R7
      129 MOVE                             R11 R2
      130 CALL                             R9 2 0
      131 GETUPVAL                         R9 19
      132 MOVE                             R10 R7
      133 MOVE                             R11 R2
      134 CALL                             R9 2 0
      135 GETUPVAL                         R9 20
      136 MOVE                             R10 R7
      137 MOVE                             R11 R2
      138 CALL                             R9 2 0
      139 GETUPVAL                         R9 21
      140 GETUPVAL                         R10 22
      141 GETTABLEKS                       R10 R10 K26 ["Provider"]
      143 DUPTABLE                         R11 K28 [{"value"}]
      144 SETTABLEKS                       R7 R11 K27 ["value"]
      146 GETTABLEKS                       R12 R0 K29 ["children"]
      148 CALL                             R9 3 -1
      149 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["AvatarPresetUtil"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K9 ["Components"]
       22 GETTABLEKS                       R3 R3 K10 ["Contexts"]
       24 GETTABLEKS                       R3 R3 K11 ["AvatarSettingsContext"]
       26 CALL                             R2 1 1
       27 GETIMPORT                        R3 K5 [require]
       29 GETTABLEKS                       R4 R0 K6 ["Src"]
       31 GETTABLEKS                       R4 R4 K7 ["Util"]
       33 GETTABLEKS                       R4 R4 K12 ["AvatarSettingsProviderTypes"]
       35 CALL                             R3 1 1
       36 GETIMPORT                        R4 K5 [require]
       38 GETTABLEKS                       R5 R0 K13 ["Packages"]
       40 GETTABLEKS                       R5 R5 K14 ["Framework"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K13 ["Packages"]
       47 GETTABLEKS                       R6 R6 K15 ["React"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K6 ["Src"]
       54 GETTABLEKS                       R7 R7 K7 ["Util"]
       56 GETTABLEKS                       R7 R7 K16 ["InvokeKeys"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K6 ["Src"]
       63 GETTABLEKS                       R8 R8 K7 ["Util"]
       65 GETTABLEKS                       R8 R8 K17 ["motionSystemUtil"]
       67 CALL                             R7 1 1
       68 GETIMPORT                        R8 K5 [require]
       70 GETTABLEKS                       R9 R0 K6 ["Src"]
       72 GETTABLEKS                       R9 R9 K7 ["Util"]
       74 GETTABLEKS                       R9 R9 K18 ["settingUtil"]
       76 CALL                             R8 1 1
       77 GETIMPORT                        R9 K5 [require]
       79 GETTABLEKS                       R10 R0 K6 ["Src"]
       81 GETTABLEKS                       R10 R10 K7 ["Util"]
       83 GETTABLEKS                       R10 R10 K19 ["BridgingFiles"]
       85 GETTABLEKS                       R10 R10 K20 ["StandaloneFiles"]
       87 GETTABLEKS                       R10 R10 K21 ["useConnectAccessoriesSettingInvokes"]
       89 CALL                             R9 1 1
       90 GETIMPORT                        R10 K5 [require]
       92 GETTABLEKS                       R11 R0 K6 ["Src"]
       94 GETTABLEKS                       R11 R11 K7 ["Util"]
       96 GETTABLEKS                       R11 R11 K19 ["BridgingFiles"]
       98 GETTABLEKS                       R11 R11 K20 ["StandaloneFiles"]
      100 GETTABLEKS                       R11 R11 K22 ["useConnectAnimationSettingInvokes"]
      102 CALL                             R10 1 1
      103 GETIMPORT                        R11 K5 [require]
      105 GETTABLEKS                       R12 R0 K6 ["Src"]
      107 GETTABLEKS                       R12 R12 K7 ["Util"]
      109 GETTABLEKS                       R12 R12 K19 ["BridgingFiles"]
      111 GETTABLEKS                       R12 R12 K20 ["StandaloneFiles"]
      113 GETTABLEKS                       R12 R12 K23 ["useConnectBodySettingInvokes"]
      115 CALL                             R11 1 1
      116 GETIMPORT                        R12 K5 [require]
      118 GETTABLEKS                       R13 R0 K6 ["Src"]
      120 GETTABLEKS                       R13 R13 K7 ["Util"]
      122 GETTABLEKS                       R13 R13 K19 ["BridgingFiles"]
      124 GETTABLEKS                       R13 R13 K20 ["StandaloneFiles"]
      126 GETTABLEKS                       R13 R13 K24 ["useConnectClothingSettingInvokes"]
      128 CALL                             R12 1 1
      129 GETIMPORT                        R13 K5 [require]
      131 GETTABLEKS                       R14 R0 K6 ["Src"]
      133 GETTABLEKS                       R14 R14 K7 ["Util"]
      135 GETTABLEKS                       R14 R14 K19 ["BridgingFiles"]
      137 GETTABLEKS                       R14 R14 K20 ["StandaloneFiles"]
      139 GETTABLEKS                       R14 R14 K25 ["useConnectGeneralInvokes"]
      141 CALL                             R13 1 1
      142 GETIMPORT                        R14 K5 [require]
      144 GETTABLEKS                       R15 R0 K6 ["Src"]
      146 GETTABLEKS                       R15 R15 K7 ["Util"]
      148 GETTABLEKS                       R15 R15 K19 ["BridgingFiles"]
      150 GETTABLEKS                       R15 R15 K20 ["StandaloneFiles"]
      152 GETTABLEKS                       R15 R15 K26 ["useConnectMovementSettingInvokes"]
      154 CALL                             R14 1 1
      155 GETIMPORT                        R15 K5 [require]
      157 GETTABLEKS                       R16 R0 K6 ["Src"]
      159 GETTABLEKS                       R16 R16 K7 ["Util"]
      161 GETTABLEKS                       R16 R16 K19 ["BridgingFiles"]
      163 GETTABLEKS                       R16 R16 K20 ["StandaloneFiles"]
      165 GETTABLEKS                       R16 R16 K27 ["useConnectPreviewFunctionalityInvokes"]
      167 CALL                             R15 1 1
      168 GETIMPORT                        R16 K5 [require]
      170 GETTABLEKS                       R17 R0 K6 ["Src"]
      172 GETTABLEKS                       R17 R17 K7 ["Util"]
      174 GETTABLEKS                       R17 R17 K19 ["BridgingFiles"]
      176 GETTABLEKS                       R17 R17 K20 ["StandaloneFiles"]
      178 GETTABLEKS                       R17 R17 K28 ["useConnectSyncBehavior"]
      180 CALL                             R16 1 1
      181 GETIMPORT                        R17 K5 [require]
      183 GETTABLEKS                       R18 R0 K6 ["Src"]
      185 GETTABLEKS                       R18 R18 K9 ["Components"]
      187 GETTABLEKS                       R18 R18 K29 ["AvatarSettingsProvider"]
      189 GETTABLEKS                       R18 R18 K30 ["useGetAccessoriesSettingStates"]
      191 CALL                             R17 1 1
      192 GETIMPORT                        R18 K5 [require]
      194 GETTABLEKS                       R19 R0 K6 ["Src"]
      196 GETTABLEKS                       R19 R19 K9 ["Components"]
      198 GETTABLEKS                       R19 R19 K29 ["AvatarSettingsProvider"]
      200 GETTABLEKS                       R19 R19 K31 ["useGetAnimationSettingStates"]
      202 CALL                             R18 1 1
      203 GETIMPORT                        R19 K5 [require]
      205 GETTABLEKS                       R20 R0 K6 ["Src"]
      207 GETTABLEKS                       R20 R20 K9 ["Components"]
      209 GETTABLEKS                       R20 R20 K29 ["AvatarSettingsProvider"]
      211 GETTABLEKS                       R20 R20 K32 ["useGetBodySettingStates"]
      213 CALL                             R19 1 1
      214 GETIMPORT                        R20 K5 [require]
      216 GETTABLEKS                       R21 R0 K6 ["Src"]
      218 GETTABLEKS                       R21 R21 K9 ["Components"]
      220 GETTABLEKS                       R21 R21 K29 ["AvatarSettingsProvider"]
      222 GETTABLEKS                       R21 R21 K33 ["useGetClothingSettingStates"]
      224 CALL                             R20 1 1
      225 GETIMPORT                        R21 K5 [require]
      227 GETTABLEKS                       R22 R0 K6 ["Src"]
      229 GETTABLEKS                       R22 R22 K9 ["Components"]
      231 GETTABLEKS                       R22 R22 K29 ["AvatarSettingsProvider"]
      233 GETTABLEKS                       R22 R22 K34 ["useGetMovementSettingStates"]
      235 CALL                             R21 1 1
      236 GETIMPORT                        R22 K5 [require]
      238 GETTABLEKS                       R23 R0 K6 ["Src"]
      240 GETTABLEKS                       R23 R23 K35 ["Hooks"]
      242 GETTABLEKS                       R23 R23 K36 ["useToggleState"]
      244 CALL                             R22 1 1
      245 GETTABLEKS                       R23 R4 K37 ["ContextServices"]
      247 GETTABLEKS                       R24 R23 K38 ["Plugin"]
      249 GETTABLEKS                       R25 R8 K39 ["useSetting"]
      251 GETTABLEKS                       R26 R5 K40 ["createElement"]
      253 DUPCLOSURE                       R27 K41 [PROTO_1]
      254 CAPTURE                          VAL R25
      255 CAPTURE                          VAL R8
      256 CAPTURE                          VAL R6
      257 CAPTURE                          VAL R5
      258 DUPCLOSURE                       R28 K42 [PROTO_4]
      259 CAPTURE                          VAL R25
      260 CAPTURE                          VAL R24
      261 CAPTURE                          VAL R5
      262 CAPTURE                          VAL R6
      263 CAPTURE                          VAL R27
      264 CAPTURE                          VAL R22
      265 CAPTURE                          VAL R19
      266 CAPTURE                          VAL R21
      267 CAPTURE                          VAL R18
      268 CAPTURE                          VAL R17
      269 CAPTURE                          VAL R20
      270 CAPTURE                          VAL R1
      271 CAPTURE                          VAL R7
      272 CAPTURE                          VAL R16
      273 CAPTURE                          VAL R13
      274 CAPTURE                          VAL R11
      275 CAPTURE                          VAL R14
      276 CAPTURE                          VAL R10
      277 CAPTURE                          VAL R9
      278 CAPTURE                          VAL R12
      279 CAPTURE                          VAL R15
      280 CAPTURE                          VAL R26
      281 CAPTURE                          VAL R2
      282 RETURN                           R28 1
