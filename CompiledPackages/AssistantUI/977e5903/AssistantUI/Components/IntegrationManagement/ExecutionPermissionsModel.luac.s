PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FFlagStudioAssistantPermissionsWildcardScopeBanner"]
        3 JUMPIFNOT                        R0 ; [+3]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["EngineFeatureStudioAssistantPermissionsWildcardScopes"]
        7 RETURN                           R0 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["visibility"]
        2 FASTCALL1                        TYPEOF R1 ; [+3]
        3 MOVE                             R3 R1
        4 GETIMPORT                        R2 K2 [typeof]
        6 CALL                             R2 1 1
        7 JUMPIFEQKS                       R2 K3 ["table"] ; [+3]
        9 LOADB                            R2 1
       10 RETURN                           R2 1
       11 GETIMPORT                        R3 K5 [table.find]
       13 MOVE                             R4 R1
       14 LOADK                            R5 K6 ["experience"]
       15 CALL                             R3 2 1
       16 JUMPIFNOTEQKNIL                  R3 ; [+2]
       18 LOADB                            R2 0 +1
       19 LOADB                            R2 1
       20 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagStudioAssistantPermissionsHideAccountScopes"]
        3 FASTCALL2K                       ASSERT R1 K1 ; [+4]
        5 LOADK                            R2 K1 ["getDeniedKeys requires FFlagStudioAssistantPermissionsHideAccountScopes"]
        6 GETIMPORT                        R0 K3 [assert]
        8 CALL                             R0 2 0
        9 NEWTABLE                         R0 0 0
       11 GETIMPORT                        R1 K6 [string.split]
       13 GETUPVAL                         R2 0
       14 GETTABLEKS                       R2 R2 K7 ["FStringStudioAssistantPermissionsDenyListIds2"]
       16 LOADK                            R3 K8 [","]
       17 CALL                             R1 2 3
       18 FORGPREP                         R1
       19 GETIMPORT                        R6 K10 [string.match]
       21 MOVE                             R7 R5
       22 LOADK                            R8 K11 ["^%s*(.-)%s*$"]
       23 CALL                             R6 2 1
       24 JUMPIFNOT                        R6 ; [+4]
       25 JUMPIFEQKS                       R6 K12 [""] ; [+3]
       27 LOADB                            R7 1
       28 SETTABLE                         R7 R0 R6
       29 FORGLOOP                         R1 2 ; [-11]
       31 RETURN                           R0 1

PROTO_3:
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

PROTO_4:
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

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["_pendingValuesVersion"]
        2 ADDK                             R1 R1 K1 [1]
        3 SETTABLEKS                       R1 R0 K0 ["_pendingValuesVersion"]
        5 GETTABLEKS                       R1 R0 K0 ["_pendingValuesVersion"]
        7 RETURN                           R1 1

PROTO_6:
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
       28 SETTABLEKS                       R2 R1 K7 ["_hiddenKeys"]
       30 NEWTABLE                         R2 0 0
       32 SETTABLEKS                       R2 R1 K8 ["_presetAcceptedSets"]
       34 LOADK                            R2 K9 ["custom"]
       35 SETTABLEKS                       R2 R1 K10 ["_committedPreset"]
       37 LOADK                            R2 K9 ["custom"]
       38 SETTABLEKS                       R2 R1 K11 ["_pendingPreset"]
       40 NEWTABLE                         R2 0 0
       42 SETTABLEKS                       R2 R1 K12 ["_committedValues"]
       44 NEWTABLE                         R2 0 0
       46 SETTABLEKS                       R2 R1 K13 ["_pendingValues"]
       48 NEWTABLE                         R2 0 0
       50 SETTABLEKS                       R2 R1 K14 ["_committedDomains"]
       52 NEWTABLE                         R2 0 0
       54 SETTABLEKS                       R2 R1 K15 ["_pendingDomains"]
       56 LOADB                            R2 0
       57 SETTABLEKS                       R2 R1 K16 ["_saveFailed"]
       59 LOADB                            R2 0
       60 SETTABLEKS                       R2 R1 K17 ["_saving"]
       62 LOADN                            R2 0
       63 SETTABLEKS                       R2 R1 K18 ["_pendingValuesVersion"]
       65 RETURN                           R1 1

PROTO_7:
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

PROTO_8:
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
       34 NAMECALL                         R4 R0 K11 ["_derivesPresetLocally"]
       36 CALL                             R4 1 1
       37 JUMPIFNOT                        R4 ; [+6]
       38 GETTABLEKS                       R5 R0 K1 ["_committedValues"]
       40 NAMECALL                         R3 R0 K12 ["_derivePreset"]
       42 CALL                             R3 2 1
       43 JUMP                             ; [+5]
       44 GETTABLEKS                       R3 R0 K2 ["_bridge"]
       46 NAMECALL                         R3 R3 K13 ["GetSelectedPresetAsync"]
       48 CALL                             R3 1 1
       49 SETTABLEKS                       R3 R0 K14 ["_committedPreset"]
       51 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagStudioAssistantPermissionsHideAccountScopes"]
        3 JUMPIFNOT                        R1 ; [+20]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K1 ["FFlagStudioAssistantPermissionsHideNetwork"]
        7 JUMPIFNOT                        R2 ; [+7]
        8 LOADB                            R1 1
        9 GETTABLEKS                       R3 R0 K2 ["_forcedKeys"]
       11 LENGTH                           R2 R3
       12 LOADN                            R3 0
       13 JUMPIFLT                         R3 R2 ; [+9]
       15 GETTABLEKS                       R3 R0 K3 ["_hiddenKeys"]
       17 LENGTH                           R2 R3
       18 LOADN                            R3 0
       19 JUMPIFLT                         R3 R2 ; [+2]
       21 LOADB                            R1 0 +1
       22 LOADB                            R1 1
       23 RETURN                           R1 1
       24 GETUPVAL                         R1 0
       25 GETTABLEKS                       R1 R1 K1 ["FFlagStudioAssistantPermissionsHideNetwork"]
       27 JUMPIFNOT                        R1 ; [+8]
       28 GETTABLEKS                       R3 R0 K2 ["_forcedKeys"]
       30 LENGTH                           R2 R3
       31 LOADN                            R3 0
       32 JUMPIFLT                         R3 R2 ; [+2]
       34 LOADB                            R1 0 +1
       35 LOADB                            R1 1
       36 RETURN                           R1 1

PROTO_10:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["FFlagStudioAssistantPermissionsHideNetwork"]
        3 JUMPIF                           R3 ; [+3]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K1 ["FFlagStudioAssistantPermissionsHideAccountScopes"]
        7 FASTCALL2K                       ASSERT R3 K2 ; [+4]
        9 LOADK                            R4 K2 ["_derivePreset requires FFlagStudioAssistantPermissionsHideNetwork or FFlagStudioAssistantPermissionsHideAccountScopes"]
       10 GETIMPORT                        R2 K4 [assert]
       12 CALL                             R2 2 0
       13 GETTABLEKS                       R2 R0 K5 ["_presets"]
       15 LOADNIL                          R3
       16 LOADNIL                          R4
       17 FORGPREP                         R2
       18 GETTABLEKS                       R8 R0 K6 ["_presetAcceptedSets"]
       20 GETTABLEKS                       R9 R6 K7 ["id"]
       22 GETTABLE                         R7 R8 R9
       23 JUMPIFNOT                        R7 ; [+30]
       24 LOADB                            R8 1
       25 GETTABLEKS                       R9 R0 K8 ["_permissions"]
       27 LOADNIL                          R10
       28 LOADNIL                          R11
       29 FORGPREP                         R9
       30 GETTABLEKS                       R16 R13 K9 ["key"]
       32 GETTABLE                         R15 R1 R16
       33 JUMPIFEQKB                       R15 TRUE ; [+2]
       35 LOADB                            R14 0 +1
       36 LOADB                            R14 1
       37 GETTABLEKS                       R17 R13 K9 ["key"]
       39 GETTABLE                         R16 R7 R17
       40 JUMPIFEQKB                       R16 TRUE ; [+2]
       42 LOADB                            R15 0 +1
       43 LOADB                            R15 1
       44 JUMPIFEQ                         R14 R15 ; [+3]
       46 LOADB                            R8 0
       47 JUMP                             ; [+2]
       48 FORGLOOP                         R9 2 ; [-19]
       50 JUMPIFNOT                        R8 ; [+3]
       51 GETTABLEKS                       R9 R6 K7 ["id"]
       53 RETURN                           R9 1
       54 FORGLOOP                         R2 2 ; [-37]
       56 LOADK                            R2 K10 ["custom"]
       57 RETURN                           R2 1

PROTO_11:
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

PROTO_12:
        0 GETTABLEKS                       R1 R0 K0 ["_bridge"]
        2 NAMECALL                         R1 R1 K1 ["GetAvailablePermissionsAsync"]
        4 CALL                             R1 1 1
        5 NEWTABLE                         R2 0 0
        7 NEWTABLE                         R3 0 0
        9 NEWTABLE                         R4 0 0
       11 GETUPVAL                         R6 0
       12 GETTABLEKS                       R6 R6 K2 ["FFlagStudioAssistantPermissionsHideAccountScopes"]
       14 JUMPIFNOT                        R6 ; [+3]
       15 GETUPVAL                         R5 1
       16 CALL                             R5 0 1
       17 JUMP                             ; [+2]
       18 NEWTABLE                         R5 0 0
       20 MOVE                             R6 R1
       21 LOADNIL                          R7
       22 LOADNIL                          R8
       23 FORGPREP                         R6
       24 FASTCALL1                        TYPEOF R10 ; [+3]
       25 MOVE                             R12 R10
       26 GETIMPORT                        R11 K4 [typeof]
       28 CALL                             R11 1 1
       29 JUMPIFNOTEQKS                    R11 K5 ["table"] ; [+111]
       31 GETTABLEKS                       R11 R10 K6 ["key"]
       33 JUMPIFNOT                        R11 ; [+107]
       34 GETUPVAL                         R11 0
       35 GETTABLEKS                       R11 R11 K7 ["FFlagStudioAssistantPermissionsHideNetwork"]
       37 JUMPIFNOT                        R11 ; [+16]
       38 GETUPVAL                         R12 2
       39 GETTABLEKS                       R12 R12 K8 ["KEYS"]
       41 GETTABLEKS                       R13 R10 K6 ["key"]
       43 GETTABLE                         R11 R12 R13
       44 JUMPIFNOT                        R11 ; [+9]
       45 GETTABLEKS                       R13 R10 K6 ["key"]
       47 FASTCALL2                        TABLE_INSERT R3 R13 ; [+4]
       49 MOVE                             R12 R3
       50 GETIMPORT                        R11 K10 [table.insert]
       52 CALL                             R11 2 0
       53 JUMP                             ; [+87]
       54 GETUPVAL                         R11 0
       55 GETTABLEKS                       R11 R11 K2 ["FFlagStudioAssistantPermissionsHideAccountScopes"]
       57 JUMPIFNOT                        R11 ; [+19]
       58 GETTABLEKS                       R12 R10 K6 ["key"]
       60 GETTABLE                         R11 R5 R12
       61 JUMPIF                           R11 ; [+6]
       62 GETUPVAL                         R11 3
       63 GETTABLEKS                       R11 R11 K11 ["isVisibleAtExperienceLevel"]
       65 MOVE                             R12 R10
       66 CALL                             R11 1 1
       67 JUMPIF                           R11 ; [+9]
       68 GETTABLEKS                       R13 R10 K6 ["key"]
       70 FASTCALL2                        TABLE_INSERT R4 R13 ; [+4]
       72 MOVE                             R12 R4
       73 GETIMPORT                        R11 K10 [table.insert]
       75 CALL                             R11 2 0
       76 JUMP                             ; [+64]
       77 DUPTABLE                         R13 K16 [{"key", "name", "description", "category", "appliesToAllExperiences"}]
       78 GETTABLEKS                       R14 R10 K6 ["key"]
       80 SETTABLEKS                       R14 R13 K6 ["key"]
       82 GETTABLEKS                       R14 R10 K12 ["name"]
       84 JUMPIF                           R14 ; [+2]
       85 GETTABLEKS                       R14 R10 K6 ["key"]
       87 SETTABLEKS                       R14 R13 K12 ["name"]
       89 GETTABLEKS                       R16 R10 K13 ["description"]
       91 FASTCALL1                        TYPEOF R16 ; [+2]
       92 GETIMPORT                        R15 K4 [typeof]
       94 CALL                             R15 1 1
       95 JUMPIFNOTEQKS                    R15 K17 ["string"] ; [+4]
       97 GETTABLEKS                       R14 R10 K13 ["description"]
       99 JUMP                             ; [+1]
      100 LOADK                            R14 K18 [""]
      101 SETTABLEKS                       R14 R13 K13 ["description"]
      103 GETTABLEKS                       R16 R10 K14 ["category"]
      105 FASTCALL1                        TYPEOF R16 ; [+2]
      106 GETIMPORT                        R15 K4 [typeof]
      108 CALL                             R15 1 1
      109 JUMPIFNOTEQKS                    R15 K17 ["string"] ; [+4]
      111 GETTABLEKS                       R14 R10 K14 ["category"]
      113 JUMP                             ; [+1]
      114 LOADNIL                          R14
      115 SETTABLEKS                       R14 R13 K14 ["category"]
      117 GETUPVAL                         R15 0
      118 GETTABLEKS                       R15 R15 K19 ["FFlagStudioAssistantPermissionsWildcardScopeBanner"]
      120 JUMPIFNOT                        R15 ; [+3]
      121 GETUPVAL                         R15 0
      122 GETTABLEKS                       R15 R15 K20 ["EngineFeatureStudioAssistantPermissionsWildcardScopes"]
      124 JUMPIFNOT                        R15 ; [+7]
      125 GETTABLEKS                       R15 R10 K15 ["appliesToAllExperiences"]
      127 JUMPIFEQKB                       R15 TRUE ; [+2]
      129 LOADB                            R14 0 +1
      130 LOADB                            R14 1
      131 JUMP                             ; [+1]
      132 LOADNIL                          R14
      133 SETTABLEKS                       R14 R13 K15 ["appliesToAllExperiences"]
      135 FASTCALL2                        TABLE_INSERT R2 R13 ; [+4]
      137 MOVE                             R12 R2
      138 GETIMPORT                        R11 K10 [table.insert]
      140 CALL                             R11 2 0
      141 FORGLOOP                         R6 2 ; [-118]
      143 SETTABLEKS                       R2 R0 K21 ["_permissions"]
      145 SETTABLEKS                       R3 R0 K22 ["_forcedKeys"]
      147 SETTABLEKS                       R4 R0 K23 ["_hiddenKeys"]
      149 GETTABLEKS                       R6 R0 K0 ["_bridge"]
      151 NAMECALL                         R6 R6 K24 ["GetPermissionCategoriesAsync"]
      153 CALL                             R6 1 1
      154 NEWTABLE                         R7 0 0
      156 MOVE                             R8 R6
      157 LOADNIL                          R9
      158 LOADNIL                          R10
      159 FORGPREP                         R8
      160 FASTCALL1                        TYPEOF R12 ; [+3]
      161 MOVE                             R14 R12
      162 GETIMPORT                        R13 K4 [typeof]
      164 CALL                             R13 1 1
      165 JUMPIFNOTEQKS                    R13 K5 ["table"] ; [+59]
      167 GETTABLEKS                       R13 R12 K6 ["key"]
      169 JUMPIFNOT                        R13 ; [+55]
      170 GETTABLEKS                       R15 R12 K25 ["icon"]
      172 FASTCALL1                        TYPEOF R15 ; [+2]
      173 GETIMPORT                        R14 K4 [typeof]
      175 CALL                             R14 1 1
      176 JUMPIFNOTEQKS                    R14 K17 ["string"] ; [+4]
      178 GETTABLEKS                       R13 R12 K25 ["icon"]
      180 JUMP                             ; [+1]
      181 LOADK                            R13 K18 [""]
      182 DUPTABLE                         R16 K26 [{"key", "name", "description", "icon"}]
      183 GETTABLEKS                       R17 R12 K6 ["key"]
      185 SETTABLEKS                       R17 R16 K6 ["key"]
      187 GETTABLEKS                       R17 R12 K12 ["name"]
      189 JUMPIF                           R17 ; [+2]
      190 GETTABLEKS                       R17 R12 K6 ["key"]
      192 SETTABLEKS                       R17 R16 K12 ["name"]
      194 GETTABLEKS                       R19 R12 K13 ["description"]
      196 FASTCALL1                        TYPEOF R19 ; [+2]
      197 GETIMPORT                        R18 K4 [typeof]
      199 CALL                             R18 1 1
      200 JUMPIFNOTEQKS                    R18 K17 ["string"] ; [+4]
      202 GETTABLEKS                       R17 R12 K13 ["description"]
      204 JUMP                             ; [+1]
      205 LOADK                            R17 K18 [""]
      206 SETTABLEKS                       R17 R16 K13 ["description"]
      208 JUMPIFEQKS                       R13 K18 [""] ; [+3]
      210 MOVE                             R17 R13
      211 JUMP                             ; [+5]
      212 GETUPVAL                         R19 4
      213 GETTABLEKS                       R20 R12 K6 ["key"]
      215 GETTABLE                         R18 R19 R20
      216 ORK                              R17 R18 K18 [""]
      217 SETTABLEKS                       R17 R16 K25 ["icon"]
      219 FASTCALL2                        TABLE_INSERT R7 R16 ; [+4]
      221 MOVE                             R15 R7
      222 GETIMPORT                        R14 K10 [table.insert]
      224 CALL                             R14 2 0
      225 FORGLOOP                         R8 2 ; [-66]
      227 SETTABLEKS                       R7 R0 K27 ["_categories"]
      229 GETTABLEKS                       R8 R0 K0 ["_bridge"]
      231 NAMECALL                         R8 R8 K28 ["GetPresetsAsync"]
      233 CALL                             R8 1 1
      234 NEWTABLE                         R9 0 0
      236 MOVE                             R10 R8
      237 LOADNIL                          R11
      238 LOADNIL                          R12
      239 FORGPREP                         R10
      240 FASTCALL1                        TYPEOF R14 ; [+3]
      241 MOVE                             R16 R14
      242 GETIMPORT                        R15 K4 [typeof]
      244 CALL                             R15 1 1
      245 JUMPIFNOTEQKS                    R15 K5 ["table"] ; [+44]
      247 GETTABLEKS                       R15 R14 K29 ["id"]
      249 JUMPIFNOT                        R15 ; [+40]
      250 DUPTABLE                         R17 K31 [{"id", "name", "description", "isSelectable"}]
      251 GETTABLEKS                       R18 R14 K29 ["id"]
      253 SETTABLEKS                       R18 R17 K29 ["id"]
      255 GETTABLEKS                       R18 R14 K12 ["name"]
      257 JUMPIF                           R18 ; [+2]
      258 GETTABLEKS                       R18 R14 K29 ["id"]
      260 SETTABLEKS                       R18 R17 K12 ["name"]
      262 GETTABLEKS                       R20 R14 K13 ["description"]
      264 FASTCALL1                        TYPEOF R20 ; [+2]
      265 GETIMPORT                        R19 K4 [typeof]
      267 CALL                             R19 1 1
      268 JUMPIFNOTEQKS                    R19 K17 ["string"] ; [+4]
      270 GETTABLEKS                       R18 R14 K13 ["description"]
      272 JUMP                             ; [+1]
      273 LOADK                            R18 K18 [""]
      274 SETTABLEKS                       R18 R17 K13 ["description"]
      276 GETTABLEKS                       R19 R14 K29 ["id"]
      278 JUMPIFNOTEQKS                    R19 K32 ["custom"] ; [+2]
      280 LOADB                            R18 0 +1
      281 LOADB                            R18 1
      282 SETTABLEKS                       R18 R17 K30 ["isSelectable"]
      284 FASTCALL2                        TABLE_INSERT R9 R17 ; [+4]
      286 MOVE                             R16 R9
      287 GETIMPORT                        R15 K10 [table.insert]
      289 CALL                             R15 2 0
      290 FORGLOOP                         R10 2 ; [-51]
      292 SETTABLEKS                       R9 R0 K33 ["_presets"]
      294 NEWTABLE                         R10 0 0
      296 NAMECALL                         R11 R0 K34 ["_derivesPresetLocally"]
      298 CALL                             R11 1 1
      299 JUMPIFNOT                        R11 ; [+36]
      300 MOVE                             R11 R9
      301 LOADNIL                          R12
      302 LOADNIL                          R13
      303 FORGPREP                         R11
      304 GETTABLEKS                       R16 R15 K30 ["isSelectable"]
      306 JUMPIFNOT                        R16 ; [+27]
      307 GETTABLEKS                       R16 R0 K0 ["_bridge"]
      309 GETTABLEKS                       R18 R15 K29 ["id"]
      311 NAMECALL                         R16 R16 K35 ["GetPresetPermissionsAsync"]
      313 CALL                             R16 2 1
      314 NEWTABLE                         R17 0 0
      316 MOVE                             R18 R16
      317 LOADNIL                          R19
      318 LOADNIL                          R20
      319 FORGPREP                         R18
      320 FASTCALL1                        TYPEOF R22 ; [+3]
      321 MOVE                             R24 R22
      322 GETIMPORT                        R23 K4 [typeof]
      324 CALL                             R23 1 1
      325 JUMPIFNOTEQKS                    R23 K17 ["string"] ; [+3]
      327 LOADB                            R23 1
      328 SETTABLE                         R23 R17 R22
      329 FORGLOOP                         R18 2 ; [-10]
      331 GETTABLEKS                       R18 R15 K29 ["id"]
      333 SETTABLE                         R17 R10 R18
      334 FORGLOOP                         R11 2 ; [-31]
      336 SETTABLEKS                       R10 R0 K36 ["_presetAcceptedSets"]
      338 NAMECALL                         R11 R0 K37 ["_syncFromBridge"]
      340 CALL                             R11 1 0
      341 GETUPVAL                         R11 0
      342 GETTABLEKS                       R11 R11 K7 ["FFlagStudioAssistantPermissionsHideNetwork"]
      344 JUMPIFNOT                        R11 ; [+3]
      345 NAMECALL                         R11 R0 K38 ["_grantForcedPermissionsAsync"]
      347 CALL                             R11 1 0
      348 RETURN                           R0 0

PROTO_13:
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

PROTO_14:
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

PROTO_15:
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

PROTO_16:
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
       57 DUPCLOSURE                       R3 K14 [PROTO_15]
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

PROTO_17:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 GETTABLEKS                       R2 R0 K3 ["_presets"]
        4 CALL                             R1 1 -1
        5 RETURN                           R1 -1

PROTO_18:
        0 GETTABLEKS                       R1 R0 K0 ["_pendingPreset"]
        2 RETURN                           R1 1

PROTO_19:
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

PROTO_20:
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

PROTO_21:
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

PROTO_22:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 GETTABLEKS                       R2 R0 K3 ["_pendingDomains"]
        4 CALL                             R1 1 -1
        5 RETURN                           R1 -1

PROTO_23:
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

PROTO_24:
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

PROTO_25:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_bridge"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 NAMECALL                         R0 R0 K1 ["SavePermissionsAsync"]
        7 CALL                             R0 3 -1
        8 RETURN                           R0 -1

PROTO_26:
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

PROTO_27:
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

PROTO_28:
        0 GETTABLEKS                       R1 R0 K0 ["_saveFailed"]
        2 RETURN                           R1 1

PROTO_29:
        0 GETTABLEKS                       R1 R0 K0 ["_saving"]
        2 RETURN                           R1 1

PROTO_30:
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
       41 NEWTABLE                         R6 2 0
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
       96 SETTABLEKS                       R10 R6 K42 ["isVisibleAtExperienceLevel"]
       98 DUPCLOSURE                       R10 K43 [PROTO_2]
       99 CAPTURE                          VAL R1
      100 DUPCLOSURE                       R11 K44 [PROTO_3]
      101 DUPCLOSURE                       R12 K45 [PROTO_4]
      102 DUPCLOSURE                       R13 K46 [PROTO_5]
      103 DUPCLOSURE                       R14 K47 [PROTO_6]
      104 CAPTURE                          VAL R9
      105 SETTABLEKS                       R14 R9 K48 ["new"]
      107 DUPCLOSURE                       R14 K49 [PROTO_7]
      108 SETTABLEKS                       R14 R9 K50 ["_readPermissionStates"]
      110 DUPCLOSURE                       R14 K51 [PROTO_8]
      111 SETTABLEKS                       R14 R9 K52 ["_readCommittedFromBridge"]
      113 DUPCLOSURE                       R14 K53 [PROTO_9]
      114 CAPTURE                          VAL R1
      115 SETTABLEKS                       R14 R9 K54 ["_derivesPresetLocally"]
      117 DUPCLOSURE                       R14 K55 [PROTO_10]
      118 CAPTURE                          VAL R1
      119 SETTABLEKS                       R14 R9 K56 ["_derivePreset"]
      121 DUPCLOSURE                       R14 K57 [PROTO_11]
      122 SETTABLEKS                       R14 R9 K58 ["_syncFromBridge"]
      124 DUPCLOSURE                       R14 K59 [PROTO_12]
      125 CAPTURE                          VAL R1
      126 CAPTURE                          VAL R10
      127 CAPTURE                          VAL R2
      128 CAPTURE                          VAL R6
      129 CAPTURE                          VAL R7
      130 SETTABLEKS                       R14 R9 K60 ["loadAsync"]
      132 DUPCLOSURE                       R14 K61 [PROTO_13]
      133 CAPTURE                          VAL R1
      134 CAPTURE                          VAL R2
      135 SETTABLEKS                       R14 R9 K62 ["_grantForcedPermissionsAsync"]
      137 DUPCLOSURE                       R14 K63 [PROTO_14]
      138 SETTABLEKS                       R14 R9 K64 ["getCapabilities"]
      140 DUPCLOSURE                       R14 K65 [PROTO_16]
      141 CAPTURE                          VAL R3
      142 SETTABLEKS                       R14 R9 K66 ["getCategories"]
      144 DUPCLOSURE                       R14 K67 [PROTO_17]
      145 SETTABLEKS                       R14 R9 K68 ["getPresets"]
      147 DUPCLOSURE                       R14 K69 [PROTO_18]
      148 SETTABLEKS                       R14 R9 K70 ["getSelectedPreset"]
      150 DUPCLOSURE                       R14 K71 [PROTO_19]
      151 SETTABLEKS                       R14 R9 K72 ["setPreset"]
      153 DUPCLOSURE                       R14 K73 [PROTO_20]
      154 SETTABLEKS                       R14 R9 K74 ["setPendingValue"]
      156 DUPCLOSURE                       R14 K75 [PROTO_21]
      157 SETTABLEKS                       R14 R9 K76 ["setCategoryValue"]
      159 DUPCLOSURE                       R14 K77 [PROTO_22]
      160 SETTABLEKS                       R14 R9 K78 ["getHttpDomains"]
      162 DUPCLOSURE                       R14 K79 [PROTO_23]
      163 SETTABLEKS                       R14 R9 K80 ["addHttpDomain"]
      165 DUPCLOSURE                       R14 K81 [PROTO_24]
      166 SETTABLEKS                       R14 R9 K82 ["removeHttpDomain"]
      168 DUPCLOSURE                       R14 K83 [PROTO_26]
      169 CAPTURE                          VAL R1
      170 SETTABLEKS                       R14 R9 K84 ["save"]
      172 DUPCLOSURE                       R14 K85 [PROTO_27]
      173 SETTABLEKS                       R14 R9 K86 ["revert"]
      175 DUPCLOSURE                       R14 K87 [PROTO_28]
      176 SETTABLEKS                       R14 R9 K88 ["hasSaveFailed"]
      178 DUPCLOSURE                       R14 K89 [PROTO_29]
      179 SETTABLEKS                       R14 R9 K90 ["isSaving"]
      181 DUPCLOSURE                       R14 K91 [PROTO_30]
      182 SETTABLEKS                       R14 R9 K92 ["hasUnsavedChanges"]
      184 SETTABLEKS                       R9 R6 K93 ["AssistantExecutionPermissionsModel"]
      186 RETURN                           R6 1
