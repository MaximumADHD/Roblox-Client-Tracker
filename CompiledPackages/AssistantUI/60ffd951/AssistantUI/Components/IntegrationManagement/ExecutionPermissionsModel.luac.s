PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FFlagStudioAssistantPermissionsWildcardScopeBanner"]
        3 JUMPIFNOT                        R0 ; [+3]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["EngineFeatureStudioAssistantPermissionsWildcardScopes"]
        7 RETURN                           R0 1

PROTO_1:
        0 LENGTH                           R2 R0
        1 LENGTH                           R3 R1
        2 JUMPIFEQ                         R2 R3 ; [+3]
        4 LOADB                            R2 0
        5 RETURN                           R2 1
        6 LOADN                            R4 1
        7 LENGTH                           R2 R0
        8 LOADN                            R3 1
        9 FORNPREP                         R2
       10 GETTABLE                         R5 R0 R4
       11 GETTABLE                         R6 R1 R4
       12 JUMPIFEQ                         R5 R6 ; [+3]
       14 LOADB                            R5 0
       15 RETURN                           R5 1
       16 FORNLOOP                         R2
       17 LOADB                            R2 1
       18 RETURN                           R2 1

PROTO_2:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLE                         R7 R1 R5
        5 JUMPIFEQ                         R7 R6 ; [+3]
        7 LOADB                            R7 0
        8 RETURN                           R7 1
        9 FORGLOOP                         R2 2 ; [-6]
       11 MOVE                             R2 R1
       12 LOADNIL                          R3
       13 LOADNIL                          R4
       14 FORGPREP                         R2
       15 GETTABLE                         R7 R0 R5
       16 JUMPIFEQ                         R7 R6 ; [+3]
       18 LOADB                            R7 0
       19 RETURN                           R7 1
       20 FORGLOOP                         R2 2 ; [-6]
       22 LOADB                            R2 1
       23 RETURN                           R2 1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["_pendingValuesVersion"]
        2 ADDK                             R1 R1 K1 [1]
        3 SETTABLEKS                       R1 R0 K0 ["_pendingValuesVersion"]
        5 GETTABLEKS                       R1 R0 K0 ["_pendingValuesVersion"]
        7 RETURN                           R1 1

PROTO_4:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 FASTCALL2                        SETMETATABLE R2 R3 ; [+3]
        5 GETIMPORT                        R1 K1 [setmetatable]
        7 CALL                             R1 2 1
        8 SETTABLEKS                       R0 R1 K2 ["_bridge"]
       10 NEWTABLE                         R2 0 0
       12 SETTABLEKS                       R2 R1 K3 ["_permissions"]
       14 NEWTABLE                         R2 0 0
       16 SETTABLEKS                       R2 R1 K4 ["_categories"]
       18 NEWTABLE                         R2 0 0
       20 SETTABLEKS                       R2 R1 K5 ["_presets"]
       22 NEWTABLE                         R2 0 0
       24 SETTABLEKS                       R2 R1 K6 ["_forcedKeys"]
       26 NEWTABLE                         R2 0 0
       28 SETTABLEKS                       R2 R1 K7 ["_presetAcceptedSets"]
       30 LOADK                            R2 K8 ["custom"]
       31 SETTABLEKS                       R2 R1 K9 ["_committedPreset"]
       33 LOADK                            R2 K8 ["custom"]
       34 SETTABLEKS                       R2 R1 K10 ["_pendingPreset"]
       36 NEWTABLE                         R2 0 0
       38 SETTABLEKS                       R2 R1 K11 ["_committedValues"]
       40 NEWTABLE                         R2 0 0
       42 SETTABLEKS                       R2 R1 K12 ["_pendingValues"]
       44 NEWTABLE                         R2 0 0
       46 SETTABLEKS                       R2 R1 K13 ["_committedDomains"]
       48 NEWTABLE                         R2 0 0
       50 SETTABLEKS                       R2 R1 K14 ["_pendingDomains"]
       52 LOADB                            R2 0
       53 SETTABLEKS                       R2 R1 K15 ["_saveFailed"]
       55 LOADB                            R2 0
       56 SETTABLEKS                       R2 R1 K16 ["_saving"]
       58 LOADN                            R2 0
       59 SETTABLEKS                       R2 R1 K17 ["_pendingValuesVersion"]
       61 RETURN                           R1 1

PROTO_5:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["_permissions"]
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 GETTABLEKS                       R7 R6 K1 ["key"]
        9 GETTABLEKS                       R9 R0 K2 ["_bridge"]
       11 GETTABLEKS                       R11 R6 K1 ["key"]
       13 NAMECALL                         R9 R9 K3 ["GetPermissionAsync"]
       15 CALL                             R9 2 1
       16 JUMPIFEQKS                       R9 K4 ["accept"] ; [+2]
       18 LOADB                            R8 0 +1
       19 LOADB                            R8 1
       20 SETTABLE                         R8 R1 R7
       21 FORGLOOP                         R2 2 ; [-15]
       23 RETURN                           R1 1

PROTO_6:
        0 NAMECALL                         R1 R0 K0 ["_readPermissionStates"]
        2 CALL                             R1 1 1
        3 SETTABLEKS                       R1 R0 K1 ["_committedValues"]
        5 GETTABLEKS                       R1 R0 K2 ["_bridge"]
        7 NAMECALL                         R1 R1 K3 ["GetAllowedHttpDomainsAsync"]
        9 CALL                             R1 1 1
       10 NEWTABLE                         R2 0 0
       12 MOVE                             R3 R1
       13 LOADNIL                          R4
       14 LOADNIL                          R5
       15 FORGPREP                         R3
       16 FASTCALL1                        TYPEOF R7 ; [+3]
       17 MOVE                             R9 R7
       18 GETIMPORT                        R8 K5 [typeof]
       20 CALL                             R8 1 1
       21 JUMPIFNOTEQKS                    R8 K6 ["string"] ; [+8]
       23 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       25 MOVE                             R9 R2
       26 MOVE                             R10 R7
       27 GETIMPORT                        R8 K9 [table.insert]
       29 CALL                             R8 2 0
       30 FORGLOOP                         R3 2 ; [-15]
       32 SETTABLEKS                       R2 R0 K10 ["_committedDomains"]
       34 GETUPVAL                         R4 0
       35 GETTABLEKS                       R4 R4 K11 ["FFlagStudioAssistantPermissionsHideNetwork"]
       37 JUMPIFNOT                        R4 ; [+12]
       38 GETTABLEKS                       R5 R0 K12 ["_forcedKeys"]
       40 LENGTH                           R4 R5
       41 LOADN                            R5 0
       42 JUMPIFNOTLT                      R5 R4 ; [+7]
       44 GETTABLEKS                       R5 R0 K1 ["_committedValues"]
       46 NAMECALL                         R3 R0 K13 ["_derivePreset"]
       48 CALL                             R3 2 1
       49 JUMP                             ; [+5]
       50 GETTABLEKS                       R3 R0 K2 ["_bridge"]
       52 NAMECALL                         R3 R3 K14 ["GetSelectedPresetAsync"]
       54 CALL                             R3 1 1
       55 SETTABLEKS                       R3 R0 K15 ["_committedPreset"]
       57 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["FFlagStudioAssistantPermissionsHideNetwork"]
        3 FASTCALL2K                       ASSERT R3 K1 ; [+4]
        5 LOADK                            R4 K1 ["_derivePreset requires FFlagStudioAssistantPermissionsHideNetwork"]
        6 GETIMPORT                        R2 K3 [assert]
        8 CALL                             R2 2 0
        9 GETTABLEKS                       R2 R0 K4 ["_presets"]
       11 LOADNIL                          R3
       12 LOADNIL                          R4
       13 FORGPREP                         R2
       14 GETTABLEKS                       R8 R0 K5 ["_presetAcceptedSets"]
       16 GETTABLEKS                       R9 R6 K6 ["id"]
       18 GETTABLE                         R7 R8 R9
       19 JUMPIFNOT                        R7 ; [+30]
       20 LOADB                            R8 1
       21 GETTABLEKS                       R9 R0 K7 ["_permissions"]
       23 LOADNIL                          R10
       24 LOADNIL                          R11
       25 FORGPREP                         R9
       26 GETTABLEKS                       R16 R13 K8 ["key"]
       28 GETTABLE                         R15 R1 R16
       29 JUMPIFEQKB                       R15 TRUE ; [+2]
       31 LOADB                            R14 0 +1
       32 LOADB                            R14 1
       33 GETTABLEKS                       R17 R13 K8 ["key"]
       35 GETTABLE                         R16 R7 R17
       36 JUMPIFEQKB                       R16 TRUE ; [+2]
       38 LOADB                            R15 0 +1
       39 LOADB                            R15 1
       40 JUMPIFEQ                         R14 R15 ; [+3]
       42 LOADB                            R8 0
       43 JUMP                             ; [+2]
       44 FORGLOOP                         R9 2 ; [-19]
       46 JUMPIFNOT                        R8 ; [+3]
       47 GETTABLEKS                       R9 R6 K6 ["id"]
       49 RETURN                           R9 1
       50 FORGLOOP                         R2 2 ; [-37]
       52 LOADK                            R2 K9 ["custom"]
       53 RETURN                           R2 1

PROTO_8:
        0 NAMECALL                         R1 R0 K0 ["_readCommittedFromBridge"]
        2 CALL                             R1 1 0
        3 GETIMPORT                        R1 K3 [table.clone]
        5 GETTABLEKS                       R2 R0 K4 ["_committedValues"]
        7 CALL                             R1 1 1
        8 SETTABLEKS                       R1 R0 K5 ["_pendingValues"]
       10 GETTABLEKS                       R1 R0 K6 ["_pendingValuesVersion"]
       12 ADDK                             R1 R1 K7 [1]
       13 SETTABLEKS                       R1 R0 K6 ["_pendingValuesVersion"]
       15 GETTABLEKS                       R1 R0 K6 ["_pendingValuesVersion"]
       17 GETIMPORT                        R1 K3 [table.clone]
       19 GETTABLEKS                       R2 R0 K8 ["_committedDomains"]
       21 CALL                             R1 1 1
       22 SETTABLEKS                       R1 R0 K9 ["_pendingDomains"]
       24 GETTABLEKS                       R1 R0 K10 ["_committedPreset"]
       26 SETTABLEKS                       R1 R0 K11 ["_pendingPreset"]
       28 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["_bridge"]
        2 NAMECALL                         R1 R1 K1 ["GetAvailablePermissionsAsync"]
        4 CALL                             R1 1 1
        5 NEWTABLE                         R2 0 0
        7 NEWTABLE                         R3 0 0
        9 MOVE                             R4 R1
       10 LOADNIL                          R5
       11 LOADNIL                          R6
       12 FORGPREP                         R4
       13 FASTCALL1                        TYPEOF R8 ; [+3]
       14 MOVE                             R10 R8
       15 GETIMPORT                        R9 K3 [typeof]
       17 CALL                             R9 1 1
       18 JUMPIFNOTEQKS                    R9 K4 ["table"] ; [+88]
       20 GETTABLEKS                       R9 R8 K5 ["key"]
       22 JUMPIFNOT                        R9 ; [+84]
       23 GETUPVAL                         R9 0
       24 GETTABLEKS                       R9 R9 K6 ["FFlagStudioAssistantPermissionsHideNetwork"]
       26 JUMPIFNOT                        R9 ; [+16]
       27 GETUPVAL                         R10 1
       28 GETTABLEKS                       R10 R10 K7 ["KEYS"]
       30 GETTABLEKS                       R11 R8 K5 ["key"]
       32 GETTABLE                         R9 R10 R11
       33 JUMPIFNOT                        R9 ; [+9]
       34 GETTABLEKS                       R11 R8 K5 ["key"]
       36 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
       38 MOVE                             R10 R3
       39 GETIMPORT                        R9 K9 [table.insert]
       41 CALL                             R9 2 0
       42 JUMP                             ; [+64]
       43 DUPTABLE                         R11 K14 [{"key", "name", "description", "category", "appliesToAllExperiences"}]
       44 GETTABLEKS                       R12 R8 K5 ["key"]
       46 SETTABLEKS                       R12 R11 K5 ["key"]
       48 GETTABLEKS                       R12 R8 K10 ["name"]
       50 JUMPIF                           R12 ; [+2]
       51 GETTABLEKS                       R12 R8 K5 ["key"]
       53 SETTABLEKS                       R12 R11 K10 ["name"]
       55 GETTABLEKS                       R14 R8 K11 ["description"]
       57 FASTCALL1                        TYPEOF R14 ; [+2]
       58 GETIMPORT                        R13 K3 [typeof]
       60 CALL                             R13 1 1
       61 JUMPIFNOTEQKS                    R13 K15 ["string"] ; [+4]
       63 GETTABLEKS                       R12 R8 K11 ["description"]
       65 JUMP                             ; [+1]
       66 LOADK                            R12 K16 [""]
       67 SETTABLEKS                       R12 R11 K11 ["description"]
       69 GETTABLEKS                       R14 R8 K12 ["category"]
       71 FASTCALL1                        TYPEOF R14 ; [+2]
       72 GETIMPORT                        R13 K3 [typeof]
       74 CALL                             R13 1 1
       75 JUMPIFNOTEQKS                    R13 K15 ["string"] ; [+4]
       77 GETTABLEKS                       R12 R8 K12 ["category"]
       79 JUMP                             ; [+1]
       80 LOADNIL                          R12
       81 SETTABLEKS                       R12 R11 K12 ["category"]
       83 GETUPVAL                         R13 0
       84 GETTABLEKS                       R13 R13 K17 ["FFlagStudioAssistantPermissionsWildcardScopeBanner"]
       86 JUMPIFNOT                        R13 ; [+3]
       87 GETUPVAL                         R13 0
       88 GETTABLEKS                       R13 R13 K18 ["EngineFeatureStudioAssistantPermissionsWildcardScopes"]
       90 JUMPIFNOT                        R13 ; [+7]
       91 GETTABLEKS                       R13 R8 K13 ["appliesToAllExperiences"]
       93 JUMPIFEQKB                       R13 TRUE ; [+2]
       95 LOADB                            R12 0 +1
       96 LOADB                            R12 1
       97 JUMP                             ; [+1]
       98 LOADNIL                          R12
       99 SETTABLEKS                       R12 R11 K13 ["appliesToAllExperiences"]
      101 FASTCALL2                        TABLE_INSERT R2 R11 ; [+4]
      103 MOVE                             R10 R2
      104 GETIMPORT                        R9 K9 [table.insert]
      106 CALL                             R9 2 0
      107 FORGLOOP                         R4 2 ; [-95]
      109 SETTABLEKS                       R2 R0 K19 ["_permissions"]
      111 SETTABLEKS                       R3 R0 K20 ["_forcedKeys"]
      113 GETTABLEKS                       R4 R0 K0 ["_bridge"]
      115 NAMECALL                         R4 R4 K21 ["GetPermissionCategoriesAsync"]
      117 CALL                             R4 1 1
      118 NEWTABLE                         R5 0 0
      120 MOVE                             R6 R4
      121 LOADNIL                          R7
      122 LOADNIL                          R8
      123 FORGPREP                         R6
      124 FASTCALL1                        TYPEOF R10 ; [+3]
      125 MOVE                             R12 R10
      126 GETIMPORT                        R11 K3 [typeof]
      128 CALL                             R11 1 1
      129 JUMPIFNOTEQKS                    R11 K4 ["table"] ; [+59]
      131 GETTABLEKS                       R11 R10 K5 ["key"]
      133 JUMPIFNOT                        R11 ; [+55]
      134 GETTABLEKS                       R13 R10 K22 ["icon"]
      136 FASTCALL1                        TYPEOF R13 ; [+2]
      137 GETIMPORT                        R12 K3 [typeof]
      139 CALL                             R12 1 1
      140 JUMPIFNOTEQKS                    R12 K15 ["string"] ; [+4]
      142 GETTABLEKS                       R11 R10 K22 ["icon"]
      144 JUMP                             ; [+1]
      145 LOADK                            R11 K16 [""]
      146 DUPTABLE                         R14 K23 [{"key", "name", "description", "icon"}]
      147 GETTABLEKS                       R15 R10 K5 ["key"]
      149 SETTABLEKS                       R15 R14 K5 ["key"]
      151 GETTABLEKS                       R15 R10 K10 ["name"]
      153 JUMPIF                           R15 ; [+2]
      154 GETTABLEKS                       R15 R10 K5 ["key"]
      156 SETTABLEKS                       R15 R14 K10 ["name"]
      158 GETTABLEKS                       R17 R10 K11 ["description"]
      160 FASTCALL1                        TYPEOF R17 ; [+2]
      161 GETIMPORT                        R16 K3 [typeof]
      163 CALL                             R16 1 1
      164 JUMPIFNOTEQKS                    R16 K15 ["string"] ; [+4]
      166 GETTABLEKS                       R15 R10 K11 ["description"]
      168 JUMP                             ; [+1]
      169 LOADK                            R15 K16 [""]
      170 SETTABLEKS                       R15 R14 K11 ["description"]
      172 JUMPIFEQKS                       R11 K16 [""] ; [+3]
      174 MOVE                             R15 R11
      175 JUMP                             ; [+5]
      176 GETUPVAL                         R17 2
      177 GETTABLEKS                       R18 R10 K5 ["key"]
      179 GETTABLE                         R16 R17 R18
      180 ORK                              R15 R16 K16 [""]
      181 SETTABLEKS                       R15 R14 K22 ["icon"]
      183 FASTCALL2                        TABLE_INSERT R5 R14 ; [+4]
      185 MOVE                             R13 R5
      186 GETIMPORT                        R12 K9 [table.insert]
      188 CALL                             R12 2 0
      189 FORGLOOP                         R6 2 ; [-66]
      191 SETTABLEKS                       R5 R0 K24 ["_categories"]
      193 GETTABLEKS                       R6 R0 K0 ["_bridge"]
      195 NAMECALL                         R6 R6 K25 ["GetPresetsAsync"]
      197 CALL                             R6 1 1
      198 NEWTABLE                         R7 0 0
      200 MOVE                             R8 R6
      201 LOADNIL                          R9
      202 LOADNIL                          R10
      203 FORGPREP                         R8
      204 FASTCALL1                        TYPEOF R12 ; [+3]
      205 MOVE                             R14 R12
      206 GETIMPORT                        R13 K3 [typeof]
      208 CALL                             R13 1 1
      209 JUMPIFNOTEQKS                    R13 K4 ["table"] ; [+44]
      211 GETTABLEKS                       R13 R12 K26 ["id"]
      213 JUMPIFNOT                        R13 ; [+40]
      214 DUPTABLE                         R15 K28 [{"id", "name", "description", "isSelectable"}]
      215 GETTABLEKS                       R16 R12 K26 ["id"]
      217 SETTABLEKS                       R16 R15 K26 ["id"]
      219 GETTABLEKS                       R16 R12 K10 ["name"]
      221 JUMPIF                           R16 ; [+2]
      222 GETTABLEKS                       R16 R12 K26 ["id"]
      224 SETTABLEKS                       R16 R15 K10 ["name"]
      226 GETTABLEKS                       R18 R12 K11 ["description"]
      228 FASTCALL1                        TYPEOF R18 ; [+2]
      229 GETIMPORT                        R17 K3 [typeof]
      231 CALL                             R17 1 1
      232 JUMPIFNOTEQKS                    R17 K15 ["string"] ; [+4]
      234 GETTABLEKS                       R16 R12 K11 ["description"]
      236 JUMP                             ; [+1]
      237 LOADK                            R16 K16 [""]
      238 SETTABLEKS                       R16 R15 K11 ["description"]
      240 GETTABLEKS                       R17 R12 K26 ["id"]
      242 JUMPIFNOTEQKS                    R17 K29 ["custom"] ; [+2]
      244 LOADB                            R16 0 +1
      245 LOADB                            R16 1
      246 SETTABLEKS                       R16 R15 K27 ["isSelectable"]
      248 FASTCALL2                        TABLE_INSERT R7 R15 ; [+4]
      250 MOVE                             R14 R7
      251 GETIMPORT                        R13 K9 [table.insert]
      253 CALL                             R13 2 0
      254 FORGLOOP                         R8 2 ; [-51]
      256 SETTABLEKS                       R7 R0 K30 ["_presets"]
      258 NEWTABLE                         R8 0 0
      260 GETUPVAL                         R9 0
      261 GETTABLEKS                       R9 R9 K6 ["FFlagStudioAssistantPermissionsHideNetwork"]
      263 JUMPIFNOT                        R9 ; [+40]
      264 LENGTH                           R9 R3
      265 LOADN                            R10 0
      266 JUMPIFNOTLT                      R10 R9 ; [+37]
      268 MOVE                             R9 R7
      269 LOADNIL                          R10
      270 LOADNIL                          R11
      271 FORGPREP                         R9
      272 GETTABLEKS                       R14 R13 K27 ["isSelectable"]
      274 JUMPIFNOT                        R14 ; [+27]
      275 GETTABLEKS                       R14 R0 K0 ["_bridge"]
      277 GETTABLEKS                       R16 R13 K26 ["id"]
      279 NAMECALL                         R14 R14 K31 ["GetPresetPermissionsAsync"]
      281 CALL                             R14 2 1
      282 NEWTABLE                         R15 0 0
      284 MOVE                             R16 R14
      285 LOADNIL                          R17
      286 LOADNIL                          R18
      287 FORGPREP                         R16
      288 FASTCALL1                        TYPEOF R20 ; [+3]
      289 MOVE                             R22 R20
      290 GETIMPORT                        R21 K3 [typeof]
      292 CALL                             R21 1 1
      293 JUMPIFNOTEQKS                    R21 K15 ["string"] ; [+3]
      295 LOADB                            R21 1
      296 SETTABLE                         R21 R15 R20
      297 FORGLOOP                         R16 2 ; [-10]
      299 GETTABLEKS                       R16 R13 K26 ["id"]
      301 SETTABLE                         R15 R8 R16
      302 FORGLOOP                         R9 2 ; [-31]
      304 SETTABLEKS                       R8 R0 K32 ["_presetAcceptedSets"]
      306 NAMECALL                         R9 R0 K33 ["_syncFromBridge"]
      308 CALL                             R9 1 0
      309 GETUPVAL                         R9 0
      310 GETTABLEKS                       R9 R9 K6 ["FFlagStudioAssistantPermissionsHideNetwork"]
      312 JUMPIFNOT                        R9 ; [+3]
      313 NAMECALL                         R9 R0 K34 ["_grantForcedPermissionsAsync"]
      315 CALL                             R9 1 0
      316 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FFlagStudioAssistantPermissionsHideNetwork"]
        3 FASTCALL2K                       ASSERT R2 K1 ; [+4]
        5 LOADK                            R3 K1 ["_grantForcedPermissionsAsync requires FFlagStudioAssistantPermissionsHideNetwork"]
        6 GETIMPORT                        R1 K3 [assert]
        8 CALL                             R1 2 0
        9 GETTABLEKS                       R2 R0 K4 ["_forcedKeys"]
       11 LENGTH                           R1 R2
       12 JUMPIFNOTEQKN                    R1 K5 [0] ; [+2]
       14 RETURN                           R0 0
       15 GETUPVAL                         R2 1
       16 GETTABLEKS                       R2 R2 K6 ["grantAsync"]
       18 GETTABLEKS                       R3 R0 K7 ["_bridge"]
       20 FASTPCALL                        pcall 2 ; [+2]
       21 GETIMPORT                        R1 K9 [pcall]
       23 CALL                             R1 2 2
       24 JUMPIF                           R1 ; [+13]
       25 GETIMPORT                        R3 K11 [warn]
       27 LOADK                            R4 K12 ["[Assistant] Failed to grant forced execution permissions: %*"]
       28 FASTCALL1                        TOSTRING R2 ; [+3]
       29 MOVE                             R7 R2
       30 GETIMPORT                        R6 K14 [tostring]
       32 CALL                             R6 1 1
       33 NAMECALL                         R4 R4 K15 ["format"]
       35 CALL                             R4 2 1
       36 CALL                             R3 1 0
       37 RETURN                           R0 0
       38 JUMPIFNOT                        R2 ; [+3]
       39 NAMECALL                         R3 R0 K16 ["_syncFromBridge"]
       41 CALL                             R3 1 0
       42 RETURN                           R0 0

PROTO_11:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["_permissions"]
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 DUPTABLE                         R9 K6 [{"key", "name", "description", "enabled", "appliesToAllExperiences"}]
        8 GETTABLEKS                       R10 R6 K1 ["key"]
       10 SETTABLEKS                       R10 R9 K1 ["key"]
       12 GETTABLEKS                       R10 R6 K2 ["name"]
       14 SETTABLEKS                       R10 R9 K2 ["name"]
       16 GETTABLEKS                       R10 R6 K3 ["description"]
       18 SETTABLEKS                       R10 R9 K3 ["description"]
       20 GETTABLEKS                       R12 R0 K8 ["_pendingValues"]
       22 GETTABLEKS                       R13 R6 K1 ["key"]
       24 GETTABLE                         R11 R12 R13
       25 ORK                              R10 R11 K7 [False]
       26 SETTABLEKS                       R10 R9 K4 ["enabled"]
       28 GETTABLEKS                       R10 R6 K5 ["appliesToAllExperiences"]
       30 SETTABLEKS                       R10 R9 K5 ["appliesToAllExperiences"]
       32 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       34 MOVE                             R8 R1
       35 GETIMPORT                        R7 K11 [table.insert]
       37 CALL                             R7 2 0
       38 FORGLOOP                         R2 2 ; [-32]
       40 RETURN                           R1 1

PROTO_12:
        0 GETIMPORT                        R4 K2 [string.lower]
        2 GETTABLEKS                       R5 R0 K3 ["name"]
        4 CALL                             R4 1 1
        5 MOVE                             R2 R4
        6 GETIMPORT                        R3 K2 [string.lower]
        8 GETTABLEKS                       R4 R1 K3 ["name"]
       10 CALL                             R3 1 1
       11 JUMPIFNOTEQ                      R2 R3 ; [+10]
       13 GETTABLEKS                       R5 R0 K4 ["key"]
       15 GETTABLEKS                       R6 R1 K4 ["key"]
       17 JUMPIFLT                         R5 R6 ; [+2]
       19 LOADB                            R4 0 +1
       20 LOADB                            R4 1
       21 RETURN                           R4 1
       22 JUMPIFLT                         R2 R3 ; [+2]
       24 LOADB                            R4 0 +1
       25 LOADB                            R4 1
       26 RETURN                           R4 1

PROTO_13:
        0 NEWTABLE                         R1 0 0
        2 NEWTABLE                         R2 0 0
        4 GETTABLEKS                       R3 R0 K0 ["_permissions"]
        6 LOADNIL                          R4
        7 LOADNIL                          R5
        8 FORGPREP                         R3
        9 GETTABLEKS                       R9 R7 K2 ["category"]
       11 ORK                              R8 R9 K1 [""]
       12 GETTABLE                         R9 R1 R8
       13 JUMPIF                           R9 ; [+10]
       14 NEWTABLE                         R9 0 0
       16 SETTABLE                         R9 R1 R8
       17 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       19 MOVE                             R11 R2
       20 MOVE                             R12 R8
       21 GETIMPORT                        R10 K5 [table.insert]
       23 CALL                             R10 2 0
       24 DUPTABLE                         R12 K11 [{"key", "name", "description", "enabled", "appliesToAllExperiences"}]
       25 GETTABLEKS                       R13 R7 K6 ["key"]
       27 SETTABLEKS                       R13 R12 K6 ["key"]
       29 GETTABLEKS                       R13 R7 K7 ["name"]
       31 SETTABLEKS                       R13 R12 K7 ["name"]
       33 GETTABLEKS                       R13 R7 K8 ["description"]
       35 SETTABLEKS                       R13 R12 K8 ["description"]
       37 GETTABLEKS                       R15 R0 K13 ["_pendingValues"]
       39 GETTABLEKS                       R16 R7 K6 ["key"]
       41 GETTABLE                         R14 R15 R16
       42 ORK                              R13 R14 K12 [False]
       43 SETTABLEKS                       R13 R12 K9 ["enabled"]
       45 GETTABLEKS                       R13 R7 K10 ["appliesToAllExperiences"]
       47 SETTABLEKS                       R13 R12 K10 ["appliesToAllExperiences"]
       49 FASTCALL2                        TABLE_INSERT R9 R12 ; [+4]
       51 MOVE                             R11 R9
       52 GETIMPORT                        R10 K5 [table.insert]
       54 CALL                             R10 2 0
       55 FORGLOOP                         R3 2 ; [-47]
       57 DUPCLOSURE                       R3 K14 [PROTO_12]
       58 MOVE                             R4 R1
       59 LOADNIL                          R5
       60 LOADNIL                          R6
       61 FORGPREP                         R4
       62 GETIMPORT                        R9 K16 [table.sort]
       64 MOVE                             R10 R8
       65 MOVE                             R11 R3
       66 CALL                             R9 2 0
       67 FORGLOOP                         R4 2 ; [-6]
       69 NEWTABLE                         R4 0 0
       71 NEWTABLE                         R5 0 0
       73 GETTABLEKS                       R6 R0 K17 ["_categories"]
       75 LOADNIL                          R7
       76 LOADNIL                          R8
       77 FORGPREP                         R6
       78 GETTABLEKS                       R12 R10 K6 ["key"]
       80 GETTABLE                         R11 R1 R12
       81 JUMPIFNOT                        R11 ; [+33]
       82 LENGTH                           R12 R11
       83 LOADN                            R13 0
       84 JUMPIFNOTLT                      R13 R12 ; [+30]
       86 DUPTABLE                         R14 K20 [{"key", "name", "description", "icon", "permissions"}]
       87 GETTABLEKS                       R15 R10 K6 ["key"]
       89 SETTABLEKS                       R15 R14 K6 ["key"]
       91 GETTABLEKS                       R15 R10 K7 ["name"]
       93 SETTABLEKS                       R15 R14 K7 ["name"]
       95 GETTABLEKS                       R15 R10 K8 ["description"]
       97 SETTABLEKS                       R15 R14 K8 ["description"]
       99 GETTABLEKS                       R15 R10 K18 ["icon"]
      101 SETTABLEKS                       R15 R14 K18 ["icon"]
      103 SETTABLEKS                       R11 R14 K19 ["permissions"]
      105 FASTCALL2                        TABLE_INSERT R4 R14 ; [+4]
      107 MOVE                             R13 R4
      108 GETIMPORT                        R12 K5 [table.insert]
      110 CALL                             R12 2 0
      111 GETTABLEKS                       R12 R10 K6 ["key"]
      113 LOADB                            R13 1
      114 SETTABLE                         R13 R5 R12
      115 FORGLOOP                         R6 2 ; [-38]
      117 MOVE                             R6 R2
      118 LOADNIL                          R7
      119 LOADNIL                          R8
      120 FORGPREP                         R6
      121 GETTABLE                         R11 R1 R10
      122 GETTABLE                         R12 R5 R10
      123 JUMPIF                           R12 ; [+28]
      124 JUMPIFNOT                        R11 ; [+27]
      125 LENGTH                           R12 R11
      126 LOADN                            R13 0
      127 JUMPIFNOTLT                      R13 R12 ; [+24]
      129 JUMPIFNOTEQKS                    R10 K1 [""] ; [+8]
      131 GETUPVAL                         R12 0
      132 LOADK                            R14 K21 ["Permissions"]
      133 LOADK                            R15 K22 ["UncategorizedCategory"]
      134 NAMECALL                         R12 R12 K23 ["getText"]
      136 CALL                             R12 3 1
      137 JUMP                             ; [+1]
      138 MOVE                             R12 R10
      139 DUPTABLE                         R15 K24 [{["key"], ["name"], ["description"] = "", ["icon"] = "", ["permissions"]}]
      140 SETTABLEKS                       R10 R15 K6 ["key"]
      142 SETTABLEKS                       R12 R15 K7 ["name"]
      144 SETTABLEKS                       R11 R15 K19 ["permissions"]
      146 FASTCALL2                        TABLE_INSERT R4 R15 ; [+4]
      148 MOVE                             R14 R4
      149 GETIMPORT                        R13 K5 [table.insert]
      151 CALL                             R13 2 0
      152 FORGLOOP                         R6 2 ; [-32]
      154 RETURN                           R4 1

PROTO_14:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 GETTABLEKS                       R2 R0 K3 ["_presets"]
        4 CALL                             R1 1 -1
        5 RETURN                           R1 -1

PROTO_15:
        0 GETTABLEKS                       R1 R0 K0 ["_pendingPreset"]
        2 RETURN                           R1 1

PROTO_16:
        0 GETTABLEKS                       R3 R0 K0 ["_pendingValuesVersion"]
        2 ADDK                             R3 R3 K1 [1]
        3 SETTABLEKS                       R3 R0 K0 ["_pendingValuesVersion"]
        5 GETTABLEKS                       R2 R0 K0 ["_pendingValuesVersion"]
        7 GETTABLEKS                       R3 R0 K2 ["_bridge"]
        9 MOVE                             R5 R1
       10 NAMECALL                         R3 R3 K3 ["GetPresetPermissionsAsync"]
       12 CALL                             R3 2 1
       13 GETTABLEKS                       R4 R0 K0 ["_pendingValuesVersion"]
       15 JUMPIFEQ                         R4 R2 ; [+2]
       17 RETURN                           R0 0
       18 NEWTABLE                         R4 0 0
       20 MOVE                             R5 R3
       21 LOADNIL                          R6
       22 LOADNIL                          R7
       23 FORGPREP                         R5
       24 FASTCALL1                        TYPEOF R9 ; [+3]
       25 MOVE                             R11 R9
       26 GETIMPORT                        R10 K5 [typeof]
       28 CALL                             R10 1 1
       29 JUMPIFNOTEQKS                    R10 K6 ["string"] ; [+3]
       31 LOADB                            R10 1
       32 SETTABLE                         R10 R4 R9
       33 FORGLOOP                         R5 2 ; [-10]
       35 NEWTABLE                         R5 0 0
       37 GETTABLEKS                       R6 R0 K7 ["_permissions"]
       39 LOADNIL                          R7
       40 LOADNIL                          R8
       41 FORGPREP                         R6
       42 GETTABLEKS                       R11 R10 K8 ["key"]
       44 GETTABLEKS                       R14 R10 K8 ["key"]
       46 GETTABLE                         R13 R4 R14
       47 JUMPIFEQKB                       R13 TRUE ; [+2]
       49 LOADB                            R12 0 +1
       50 LOADB                            R12 1
       51 SETTABLE                         R12 R5 R11
       52 FORGLOOP                         R6 2 ; [-11]
       54 SETTABLEKS                       R5 R0 K9 ["_pendingValues"]
       56 SETTABLEKS                       R1 R0 K10 ["_pendingPreset"]
       58 RETURN                           R0 0

PROTO_17:
        0 GETTABLEKS                       R4 R0 K0 ["_pendingValues"]
        2 GETTABLE                         R3 R4 R1
        3 JUMPIFNOTEQ                      R3 R2 ; [+2]
        5 RETURN                           R0 0
        6 GETTABLEKS                       R3 R0 K0 ["_pendingValues"]
        8 SETTABLE                         R2 R3 R1
        9 GETTABLEKS                       R3 R0 K1 ["_pendingValuesVersion"]
       11 ADDK                             R3 R3 K2 [1]
       12 SETTABLEKS                       R3 R0 K1 ["_pendingValuesVersion"]
       14 GETTABLEKS                       R3 R0 K1 ["_pendingValuesVersion"]
       16 LOADK                            R3 K3 ["custom"]
       17 SETTABLEKS                       R3 R0 K4 ["_pendingPreset"]
       19 RETURN                           R0 0

PROTO_18:
        0 LOADB                            R3 0
        1 GETTABLEKS                       R4 R0 K0 ["_permissions"]
        3 LOADNIL                          R5
        4 LOADNIL                          R6
        5 FORGPREP                         R4
        6 GETTABLEKS                       R10 R8 K2 ["category"]
        8 ORK                              R9 R10 K1 [""]
        9 JUMPIFNOTEQ                      R9 R1 ; [+14]
       11 GETTABLEKS                       R10 R0 K3 ["_pendingValues"]
       13 GETTABLEKS                       R11 R8 K4 ["key"]
       15 GETTABLE                         R9 R10 R11
       16 JUMPIFEQ                         R9 R2 ; [+7]
       18 GETTABLEKS                       R9 R0 K3 ["_pendingValues"]
       20 GETTABLEKS                       R10 R8 K4 ["key"]
       22 SETTABLE                         R2 R9 R10
       23 LOADB                            R3 1
       24 FORGLOOP                         R4 2 ; [-19]
       26 JUMPIFNOT                        R3 ; [+10]
       27 GETTABLEKS                       R4 R0 K5 ["_pendingValuesVersion"]
       29 ADDK                             R4 R4 K6 [1]
       30 SETTABLEKS                       R4 R0 K5 ["_pendingValuesVersion"]
       32 GETTABLEKS                       R4 R0 K5 ["_pendingValuesVersion"]
       34 LOADK                            R4 K7 ["custom"]
       35 SETTABLEKS                       R4 R0 K8 ["_pendingPreset"]
       37 RETURN                           R0 0

PROTO_19:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 GETTABLEKS                       R2 R0 K3 ["_pendingDomains"]
        4 CALL                             R1 1 -1
        5 RETURN                           R1 -1

PROTO_20:
        0 GETIMPORT                        R2 K2 [string.match]
        2 MOVE                             R3 R1
        3 LOADK                            R4 K3 ["^%s*(.-)%s*$"]
        4 CALL                             R2 2 1
        5 JUMPIFNOT                        R2 ; [+3]
        6 LENGTH                           R3 R2
        7 JUMPIFNOTEQKN                    R3 K4 [0] ; [+2]
        9 RETURN                           R0 0
       10 GETTABLEKS                       R3 R0 K5 ["_pendingDomains"]
       12 LOADNIL                          R4
       13 LOADNIL                          R5
       14 FORGPREP                         R3
       15 JUMPIFNOTEQ                      R7 R2 ; [+2]
       17 RETURN                           R0 0
       18 FORGLOOP                         R3 2 ; [-4]
       20 GETTABLEKS                       R4 R0 K5 ["_pendingDomains"]
       22 FASTCALL2                        TABLE_INSERT R4 R2 ; [+4]
       24 MOVE                             R5 R2
       25 GETIMPORT                        R3 K8 [table.insert]
       27 CALL                             R3 2 0
       28 LOADK                            R3 K9 ["custom"]
       29 SETTABLEKS                       R3 R0 K10 ["_pendingPreset"]
       31 RETURN                           R0 0

PROTO_21:
        0 GETTABLEKS                       R2 R0 K0 ["_pendingDomains"]
        2 LOADNIL                          R3
        3 LOADNIL                          R4
        4 FORGPREP                         R2
        5 JUMPIFNOTEQ                      R6 R1 ; [+11]
        7 GETIMPORT                        R7 K3 [table.remove]
        9 GETTABLEKS                       R8 R0 K0 ["_pendingDomains"]
       11 MOVE                             R9 R5
       12 CALL                             R7 2 0
       13 LOADK                            R7 K4 ["custom"]
       14 SETTABLEKS                       R7 R0 K5 ["_pendingPreset"]
       16 RETURN                           R0 0
       17 FORGLOOP                         R2 2 ; [-13]
       19 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_bridge"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 NAMECALL                         R0 R0 K1 ["SavePermissionsAsync"]
        7 CALL                             R0 3 -1
        8 RETURN                           R0 -1

PROTO_23:
        0 GETTABLEKS                       R1 R0 K0 ["_saving"]
        2 JUMPIFNOT                        R1 ; [+1]
        3 RETURN                           R0 0
        4 LOADB                            R1 0
        5 SETTABLEKS                       R1 R0 K1 ["_saveFailed"]
        7 NAMECALL                         R1 R0 K2 ["hasUnsavedChanges"]
        9 CALL                             R1 1 1
       10 JUMPIF                           R1 ; [+1]
       11 RETURN                           R0 0
       12 GETIMPORT                        R1 K5 [table.clone]
       14 GETTABLEKS                       R2 R0 K6 ["_pendingValues"]
       16 CALL                             R1 1 1
       17 GETIMPORT                        R2 K5 [table.clone]
       19 GETTABLEKS                       R3 R0 K7 ["_pendingDomains"]
       21 CALL                             R2 1 1
       22 GETTABLEKS                       R3 R0 K8 ["_pendingPreset"]
       24 NEWTABLE                         R4 0 0
       26 GETTABLEKS                       R5 R0 K9 ["_permissions"]
       28 LOADNIL                          R6
       29 LOADNIL                          R7
       30 FORGPREP                         R5
       31 GETTABLEKS                       R11 R9 K10 ["key"]
       33 GETTABLE                         R10 R1 R11
       34 JUMPIFNOT                        R10 ; [+8]
       35 GETTABLEKS                       R12 R9 K10 ["key"]
       37 FASTCALL2                        TABLE_INSERT R4 R12 ; [+4]
       39 MOVE                             R11 R4
       40 GETIMPORT                        R10 K12 [table.insert]
       42 CALL                             R10 2 0
       43 FORGLOOP                         R5 2 ; [-13]
       45 GETUPVAL                         R5 0
       46 GETTABLEKS                       R5 R5 K13 ["FFlagStudioAssistantPermissionsHideNetwork"]
       48 JUMPIFNOT                        R5 ; [+14]
       49 GETTABLEKS                       R5 R0 K14 ["_forcedKeys"]
       51 LOADNIL                          R6
       52 LOADNIL                          R7
       53 FORGPREP                         R5
       54 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       56 MOVE                             R11 R4
       57 MOVE                             R12 R9
       58 GETIMPORT                        R10 K12 [table.insert]
       60 CALL                             R10 2 0
       61 FORGLOOP                         R5 2 ; [-8]
       63 LOADB                            R5 1
       64 SETTABLEKS                       R5 R0 K0 ["_saving"]
       66 NEWCLOSURE                       R6 P0
       67 CAPTURE                          VAL R0
       68 CAPTURE                          VAL R4
       69 CAPTURE                          VAL R2
       70 FASTPCALL                        pcall 1 ; [+2]
       71 GETIMPORT                        R5 K16 [pcall]
       73 CALL                             R5 1 2
       74 LOADB                            R7 0
       75 SETTABLEKS                       R7 R0 K0 ["_saving"]
       77 JUMPIFNOT                        R5 ; [+85]
       78 JUMPIFNOTEQKB                    R6 TRUE ; [+84]
       80 NAMECALL                         R7 R0 K17 ["_readCommittedFromBridge"]
       82 CALL                             R7 1 0
       83 GETTABLEKS                       R8 R0 K6 ["_pendingValues"]
       85 MOVE                             R9 R8
       86 LOADNIL                          R10
       87 LOADNIL                          R11
       88 FORGPREP                         R9
       89 GETTABLE                         R14 R1 R12
       90 JUMPIFEQ                         R14 R13 ; [+3]
       92 LOADB                            R7 0
       93 JUMP                             ; [+14]
       94 FORGLOOP                         R9 2 ; [-6]
       96 MOVE                             R9 R1
       97 LOADNIL                          R10
       98 LOADNIL                          R11
       99 FORGPREP                         R9
      100 GETTABLE                         R14 R8 R12
      101 JUMPIFEQ                         R14 R13 ; [+3]
      103 LOADB                            R7 0
      104 JUMP                             ; [+3]
      105 FORGLOOP                         R9 2 ; [-6]
      107 LOADB                            R7 1
      108 JUMPIFNOT                        R7 ; [+27]
      109 GETTABLEKS                       R8 R0 K7 ["_pendingDomains"]
      111 LENGTH                           R9 R8
      112 LENGTH                           R10 R2
      113 JUMPIFEQ                         R9 R10 ; [+3]
      115 LOADB                            R7 0
      116 JUMP                             ; [+12]
      117 LOADN                            R11 1
      118 LENGTH                           R9 R8
      119 LOADN                            R10 1
      120 FORNPREP                         R9
      121 GETTABLE                         R12 R8 R11
      122 GETTABLE                         R13 R2 R11
      123 JUMPIFEQ                         R12 R13 ; [+3]
      125 LOADB                            R7 0
      126 JUMP                             ; [+2]
      127 FORNLOOP                         R9
      128 LOADB                            R7 1
      129 JUMPIFNOT                        R7 ; [+6]
      130 GETTABLEKS                       R8 R0 K8 ["_pendingPreset"]
      132 JUMPIFEQ                         R8 R3 ; [+2]
      134 LOADB                            R7 0 +1
      135 LOADB                            R7 1
      136 JUMPIFNOT                        R7 ; [+29]
      137 GETIMPORT                        R8 K5 [table.clone]
      139 GETTABLEKS                       R9 R0 K18 ["_committedValues"]
      141 CALL                             R8 1 1
      142 SETTABLEKS                       R8 R0 K6 ["_pendingValues"]
      144 GETTABLEKS                       R8 R0 K19 ["_pendingValuesVersion"]
      146 ADDK                             R8 R8 K20 [1]
      147 SETTABLEKS                       R8 R0 K19 ["_pendingValuesVersion"]
      149 GETTABLEKS                       R8 R0 K19 ["_pendingValuesVersion"]
      151 GETIMPORT                        R8 K5 [table.clone]
      153 GETTABLEKS                       R9 R0 K21 ["_committedDomains"]
      155 CALL                             R8 1 1
      156 SETTABLEKS                       R8 R0 K7 ["_pendingDomains"]
      158 GETTABLEKS                       R8 R0 K22 ["_committedPreset"]
      160 SETTABLEKS                       R8 R0 K8 ["_pendingPreset"]
      162 RETURN                           R0 0
      163 LOADB                            R7 1
      164 SETTABLEKS                       R7 R0 K1 ["_saveFailed"]
      166 RETURN                           R0 0

PROTO_24:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 GETTABLEKS                       R2 R0 K3 ["_committedValues"]
        4 CALL                             R1 1 1
        5 SETTABLEKS                       R1 R0 K4 ["_pendingValues"]
        7 GETTABLEKS                       R1 R0 K5 ["_pendingValuesVersion"]
        9 ADDK                             R1 R1 K6 [1]
       10 SETTABLEKS                       R1 R0 K5 ["_pendingValuesVersion"]
       12 GETTABLEKS                       R1 R0 K5 ["_pendingValuesVersion"]
       14 GETIMPORT                        R1 K2 [table.clone]
       16 GETTABLEKS                       R2 R0 K7 ["_committedDomains"]
       18 CALL                             R1 1 1
       19 SETTABLEKS                       R1 R0 K8 ["_pendingDomains"]
       21 GETTABLEKS                       R1 R0 K9 ["_committedPreset"]
       23 SETTABLEKS                       R1 R0 K10 ["_pendingPreset"]
       25 LOADB                            R1 0
       26 SETTABLEKS                       R1 R0 K11 ["_saveFailed"]
       28 RETURN                           R0 0

PROTO_25:
        0 GETTABLEKS                       R1 R0 K0 ["_saveFailed"]
        2 RETURN                           R1 1

PROTO_26:
        0 GETTABLEKS                       R1 R0 K0 ["_saving"]
        2 RETURN                           R1 1

PROTO_27:
        0 GETTABLEKS                       R1 R0 K0 ["_pendingPreset"]
        2 GETTABLEKS                       R2 R0 K1 ["_committedPreset"]
        4 JUMPIFEQ                         R1 R2 ; [+3]
        6 LOADB                            R1 1
        7 RETURN                           R1 1
        8 GETTABLEKS                       R1 R0 K2 ["_pendingValues"]
       10 LOADNIL                          R2
       11 LOADNIL                          R3
       12 FORGPREP                         R1
       13 GETTABLEKS                       R7 R0 K3 ["_committedValues"]
       15 GETTABLE                         R6 R7 R4
       16 JUMPIFEQ                         R5 R6 ; [+3]
       18 LOADB                            R6 1
       19 RETURN                           R6 1
       20 FORGLOOP                         R1 2 ; [-8]
       22 GETTABLEKS                       R2 R0 K4 ["_pendingDomains"]
       24 GETTABLEKS                       R3 R0 K5 ["_committedDomains"]
       26 LENGTH                           R4 R2
       27 LENGTH                           R5 R3
       28 JUMPIFEQ                         R4 R5 ; [+3]
       30 LOADB                            R1 0
       31 JUMP                             ; [+12]
       32 LOADN                            R6 1
       33 LENGTH                           R4 R2
       34 LOADN                            R5 1
       35 FORNPREP                         R4
       36 GETTABLE                         R7 R2 R6
       37 GETTABLE                         R8 R3 R6
       38 JUMPIFEQ                         R7 R8 ; [+3]
       40 LOADB                            R1 0
       41 JUMP                             ; [+2]
       42 FORNLOOP                         R4
       43 LOADB                            R1 1
       44 JUMPIF                           R1 ; [+2]
       45 LOADB                            R1 1
       46 RETURN                           R1 1
       47 LOADB                            R1 0
       48 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Flags"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["Components"]
       16 GETTABLEKS                       R3 R3 K8 ["IntegrationManagement"]
       18 GETTABLEKS                       R3 R3 K9 ["ForcedExecutionPermissions"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Resources"]
       25 GETTABLEKS                       R4 R4 K11 ["Localization"]
       27 GETTABLEKS                       R4 R4 K12 ["Translator"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K13 ["Parent"]
       34 GETTABLEKS                       R5 R5 K14 ["Foundation"]
       36 CALL                             R4 1 1
       37 GETTABLEKS                       R5 R4 K15 ["Enums"]
       39 GETTABLEKS                       R5 R5 K16 ["IconName"]
       41 NEWTABLE                         R6 1 0
       43 NEWTABLE                         R7 16 0
       45 GETTABLEKS                       R8 R5 K17 ["Eye"]
       47 SETTABLEKS                       R8 R7 K18 ["look-at-your-game"]
       49 GETTABLEKS                       R8 R5 K19 ["Pencil"]
       51 SETTABLEKS                       R8 R7 K20 ["edit-your-game"]
       53 GETTABLEKS                       R8 R5 K21 ["TwoPeople"]
       55 SETTABLEKS                       R8 R7 K22 ["players-and-social"]
       57 GETTABLEKS                       R8 R5 K23 ["FloppyDisk"]
       59 SETTABLEKS                       R8 R7 K24 ["save-and-load-data"]
       61 GETTABLEKS                       R8 R5 K25 ["GlobeSimplified"]
       63 SETTABLEKS                       R8 R7 K26 ["connect-to-the-internet"]
       65 GETTABLEKS                       R8 R5 K27 ["Cloud"]
       67 SETTABLEKS                       R8 R7 K28 ["publish-and-manage-assets"]
       69 GETTABLEKS                       R8 R5 K29 ["Robux"]
       71 SETTABLEKS                       R8 R7 K30 ["money-and-monetization"]
       73 GETTABLEKS                       R8 R5 K31 ["PersonCircleSlash"]
       75 SETTABLEKS                       R8 R7 K32 ["player-consequences"]
       77 GETTABLEKS                       R8 R5 K33 ["ShieldLock"]
       79 SETTABLEKS                       R8 R7 K34 ["security-and-credentials"]
       81 GETTABLEKS                       R8 R5 K35 ["ChartLine"]
       83 SETTABLEKS                       R8 R7 K36 ["analytics"]
       85 GETTABLEKS                       R8 R5 K37 ["CircleThreeDotsHorizontal"]
       87 SETTABLEKS                       R8 R7 K38 ["other"]
       89 DUPCLOSURE                       R8 K39 [PROTO_0]
       90 CAPTURE                          VAL R1
       91 NEWTABLE                         R9 32 0
       93 SETTABLEKS                       R9 R9 K40 ["__index"]
       95 DUPCLOSURE                       R10 K41 [PROTO_1]
       96 DUPCLOSURE                       R11 K42 [PROTO_2]
       97 DUPCLOSURE                       R12 K43 [PROTO_3]
       98 DUPCLOSURE                       R13 K44 [PROTO_4]
       99 CAPTURE                          VAL R9
      100 SETTABLEKS                       R13 R9 K45 ["new"]
      102 DUPCLOSURE                       R13 K46 [PROTO_5]
      103 SETTABLEKS                       R13 R9 K47 ["_readPermissionStates"]
      105 DUPCLOSURE                       R13 K48 [PROTO_6]
      106 CAPTURE                          VAL R1
      107 SETTABLEKS                       R13 R9 K49 ["_readCommittedFromBridge"]
      109 DUPCLOSURE                       R13 K50 [PROTO_7]
      110 CAPTURE                          VAL R1
      111 SETTABLEKS                       R13 R9 K51 ["_derivePreset"]
      113 DUPCLOSURE                       R13 K52 [PROTO_8]
      114 SETTABLEKS                       R13 R9 K53 ["_syncFromBridge"]
      116 DUPCLOSURE                       R13 K54 [PROTO_9]
      117 CAPTURE                          VAL R1
      118 CAPTURE                          VAL R2
      119 CAPTURE                          VAL R7
      120 SETTABLEKS                       R13 R9 K55 ["loadAsync"]
      122 DUPCLOSURE                       R13 K56 [PROTO_10]
      123 CAPTURE                          VAL R1
      124 CAPTURE                          VAL R2
      125 SETTABLEKS                       R13 R9 K57 ["_grantForcedPermissionsAsync"]
      127 DUPCLOSURE                       R13 K58 [PROTO_11]
      128 SETTABLEKS                       R13 R9 K59 ["getCapabilities"]
      130 DUPCLOSURE                       R13 K60 [PROTO_13]
      131 CAPTURE                          VAL R3
      132 SETTABLEKS                       R13 R9 K61 ["getCategories"]
      134 DUPCLOSURE                       R13 K62 [PROTO_14]
      135 SETTABLEKS                       R13 R9 K63 ["getPresets"]
      137 DUPCLOSURE                       R13 K64 [PROTO_15]
      138 SETTABLEKS                       R13 R9 K65 ["getSelectedPreset"]
      140 DUPCLOSURE                       R13 K66 [PROTO_16]
      141 SETTABLEKS                       R13 R9 K67 ["setPreset"]
      143 DUPCLOSURE                       R13 K68 [PROTO_17]
      144 SETTABLEKS                       R13 R9 K69 ["setPendingValue"]
      146 DUPCLOSURE                       R13 K70 [PROTO_18]
      147 SETTABLEKS                       R13 R9 K71 ["setCategoryValue"]
      149 DUPCLOSURE                       R13 K72 [PROTO_19]
      150 SETTABLEKS                       R13 R9 K73 ["getHttpDomains"]
      152 DUPCLOSURE                       R13 K74 [PROTO_20]
      153 SETTABLEKS                       R13 R9 K75 ["addHttpDomain"]
      155 DUPCLOSURE                       R13 K76 [PROTO_21]
      156 SETTABLEKS                       R13 R9 K77 ["removeHttpDomain"]
      158 DUPCLOSURE                       R13 K78 [PROTO_23]
      159 CAPTURE                          VAL R1
      160 SETTABLEKS                       R13 R9 K79 ["save"]
      162 DUPCLOSURE                       R13 K80 [PROTO_24]
      163 SETTABLEKS                       R13 R9 K81 ["revert"]
      165 DUPCLOSURE                       R13 K82 [PROTO_25]
      166 SETTABLEKS                       R13 R9 K83 ["hasSaveFailed"]
      168 DUPCLOSURE                       R13 K84 [PROTO_26]
      169 SETTABLEKS                       R13 R9 K85 ["isSaving"]
      171 DUPCLOSURE                       R13 K86 [PROTO_27]
      172 SETTABLEKS                       R13 R9 K87 ["hasUnsavedChanges"]
      174 SETTABLEKS                       R9 R6 K88 ["AssistantExecutionPermissionsModel"]
      176 RETURN                           R6 1
