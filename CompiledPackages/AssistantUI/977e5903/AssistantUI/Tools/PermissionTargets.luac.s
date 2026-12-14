PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetAllowPermissionRequestsAsync"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["EngineFeatureStudioAssistantPermissionsDefaultGrant"]
        3 JUMPIF                           R1 ; [+2]
        4 LOADB                            R1 0
        5 RETURN                           R1 1
        6 GETTABLEKS                       R1 R0 K1 ["getAssistantPermissionsBridge"]
        8 CALL                             R1 0 1
        9 JUMPIF                           R1 ; [+2]
       10 LOADB                            R2 0
       11 RETURN                           R2 1
       12 NEWCLOSURE                       R3 P0
       13 CAPTURE                          VAL R1
       14 FASTPCALL                        pcall 1 ; [+2]
       15 GETIMPORT                        R2 K3 [pcall]
       17 CALL                             R2 1 2
       18 MOVE                             R4 R2
       19 JUMPIFNOT                        R4 ; [+4]
       20 JUMPIFEQKB                       R3 TRUE ; [+2]
       22 LOADB                            R4 0 +1
       23 LOADB                            R4 1
       24 RETURN                           R4 1

PROTO_2:
        0 DUPTABLE                         R2 K2 [{"code", "message"}]
        1 SETTABLEKS                       R0 R2 K0 ["code"]
        3 SETTABLEKS                       R1 R2 K1 ["message"]
        5 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["EngineFeatureStudioAssistantPermissionsDefaultGrant"]
        3 JUMPIF                           R1 ; [+3]
        4 LOADNIL                          R1
        5 DUPTABLE                         R2 K5 [{["code"] = "UNIVERSE_UNAVAILABLE", ["message"] = "This Studio can't read or change permissions for an experience that isn't open. Open the experience first."}]
        6 RETURN                           R1 2
        7 DUPTABLE                         R1 K9 [{["kind"] = "universe", ["universeId"]}]
        8 SETTABLEKS                       R0 R1 K8 ["universeId"]
       10 LOADNIL                          R2
       11 RETURN                           R1 2

PROTO_4:
        0 GETTABLEKS                       R3 R0 K0 ["getFocusedDataModelType"]
        2 CALL                             R3 0 1
        3 GETUPVAL                         R4 0
        4 GETTABLEKS                       R4 R4 K1 ["Types"]
        6 GETTABLEKS                       R4 R4 K2 ["Unknown"]
        8 JUMPIFNOTEQ                      R3 R4 ; [+2]
       10 LOADB                            R2 0 +1
       11 LOADB                            R2 1
       12 JUMPIFNOT                        R2 ; [+29]
       13 GETTABLEKS                       R3 R0 K3 ["getPlaceSessionInfoAsync"]
       15 CALL                             R3 0 1
       16 JUMPIFNOT                        R3 ; [+6]
       17 GETTABLEKS                       R5 R3 K4 ["universeId"]
       19 JUMPIFNOT                        R5 ; [+3]
       20 GETTABLEKS                       R4 R3 K4 ["universeId"]
       22 JUMP                             ; [+1]
       23 LOADN                            R4 0
       24 JUMPIFEQKNIL                     R1 ; [+3]
       26 JUMPIFNOTEQ                      R1 R4 ; [+11]
       28 JUMPIFNOTEQKN                    R4 K5 [0] ; [+4]
       30 LOADNIL                          R5
       31 DUPTABLE                         R6 K10 [{["code"] = "PLACE_NOT_PUBLISHED", ["message"] = "The open place isn't published, so it has no permissions yet. Publish it first, or pass the experience_id of another experience."}]
       32 RETURN                           R5 2
       33 DUPTABLE                         R5 K13 [{["kind"] = "place", ["universeId"]}]
       34 SETTABLEKS                       R4 R5 K4 ["universeId"]
       36 LOADNIL                          R6
       37 RETURN                           R5 2
       38 GETUPVAL                         R5 1
       39 MOVE                             R6 R1
       40 CALL                             R5 1 -1
       41 RETURN                           R5 -1
       42 JUMPIFEQKNIL                     R1 ; [+5]
       44 GETUPVAL                         R3 1
       45 MOVE                             R4 R1
       46 CALL                             R3 1 -1
       47 RETURN                           R3 -1
       48 GETUPVAL                         R3 2
       49 GETTABLEKS                       R3 R3 K14 ["EngineFeatureStudioAssistantPermissionsDefaultGrant"]
       51 JUMPIF                           R3 ; [+3]
       52 LOADNIL                          R3
       53 DUPTABLE                         R4 K17 [{["code"] = "DEFAULT_UNAVAILABLE", ["message"] = "No place is open, and this Studio has no default permissions. Open the experience first."}]
       54 RETURN                           R3 2
       55 DUPTABLE                         R3 K19 [{["kind"] = "default"}]
       56 LOADNIL                          R4
       57 RETURN                           R3 2

PROTO_5:
        0 LOADB                            R2 0
        1 GETTABLEKS                       R3 R0 K0 ["kind"]
        3 GETTABLEKS                       R4 R1 K0 ["kind"]
        5 JUMPIFNOTEQ                      R3 R4 ; [+9]
        7 GETTABLEKS                       R3 R0 K1 ["universeId"]
        9 GETTABLEKS                       R4 R1 K1 ["universeId"]
       11 JUMPIFEQ                         R3 R4 ; [+2]
       13 LOADB                            R2 0 +1
       14 LOADB                            R2 1
       15 RETURN                           R2 1

PROTO_6:
        0 GETTABLEKS                       R2 R1 K0 ["kind"]
        2 JUMPIFNOTEQKS                    R2 K1 ["place"] ; [+5]
        4 NAMECALL                         R2 R0 K2 ["GetAvailablePermissionsAsync"]
        6 CALL                             R2 1 -1
        7 RETURN                           R2 -1
        8 GETTABLEKS                       R2 R1 K0 ["kind"]
       10 JUMPIFNOTEQKS                    R2 K3 ["universe"] ; [+7]
       12 GETTABLEKS                       R4 R1 K4 ["universeId"]
       14 NAMECALL                         R2 R0 K5 ["GetAvailablePermissionsForUniverseAsync"]
       16 CALL                             R2 2 -1
       17 RETURN                           R2 -1
       18 NAMECALL                         R2 R0 K6 ["GetAvailablePermissionsForDefaultAsync"]
       20 CALL                             R2 1 -1
       21 RETURN                           R2 -1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 NAMECALL                         R2 R2 K0 ["GetPermissionAsync"]
        4 CALL                             R2 2 1
        5 JUMPIFEQKS                       R2 K1 ["accept"] ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R4 1
        2 GETTABLEKS                       R4 R4 K0 ["universeId"]
        4 MOVE                             R5 R0
        5 NAMECALL                         R2 R2 K1 ["GetPermissionForUniverseAsync"]
        7 CALL                             R2 3 1
        8 JUMPIFEQKS                       R2 K2 ["accept"] ; [+2]
       10 LOADB                            R1 0 +1
       11 LOADB                            R1 1
       12 RETURN                           R1 1

PROTO_9:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+1]
        3 RETURN                           R1 1
        4 NEWTABLE                         R2 0 0
        6 GETUPVAL                         R3 1
        7 MOVE                             R5 R0
        8 NAMECALL                         R3 R3 K0 ["GetAcceptedPermissionsForDefaultAsync"]
       10 CALL                             R3 2 3
       11 FORGPREP                         R3
       12 LOADB                            R8 1
       13 SETTABLE                         R8 R2 R7
       14 FORGLOOP                         R3 2 ; [-3]
       16 GETUPVAL                         R3 0
       17 SETTABLE                         R2 R3 R0
       18 RETURN                           R2 1

PROTO_10:
        0 GETIMPORT                        R5 K2 [string.match]
        2 MOVE                             R6 R0
        3 LOADK                            R7 K3 ["^([^:]+):"]
        4 CALL                             R5 2 1
        5 OR                               R4 R5 R0
        6 GETUPVAL                         R6 0
        7 GETTABLE                         R5 R6 R4
        8 JUMPIFNOT                        R5 ; [+2]
        9 MOVE                             R3 R5
       10 JUMP                             ; [+15]
       11 NEWTABLE                         R6 0 0
       13 GETUPVAL                         R7 1
       14 MOVE                             R9 R4
       15 NAMECALL                         R7 R7 K4 ["GetAcceptedPermissionsForDefaultAsync"]
       17 CALL                             R7 2 3
       18 FORGPREP                         R7
       19 LOADB                            R12 1
       20 SETTABLE                         R12 R6 R11
       21 FORGLOOP                         R7 2 ; [-3]
       23 GETUPVAL                         R7 0
       24 SETTABLE                         R6 R7 R4
       25 MOVE                             R3 R6
       26 GETTABLE                         R2 R3 R0
       27 JUMPIFEQKB                       R2 TRUE ; [+2]
       29 LOADB                            R1 0 +1
       30 LOADB                            R1 1
       31 RETURN                           R1 1

PROTO_11:
        0 GETTABLEKS                       R2 R1 K0 ["kind"]
        2 JUMPIFNOTEQKS                    R2 K1 ["place"] ; [+4]
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          VAL R0
        6 RETURN                           R2 1
        7 GETTABLEKS                       R2 R1 K0 ["kind"]
        9 JUMPIFNOTEQKS                    R2 K2 ["universe"] ; [+5]
       11 NEWCLOSURE                       R2 P1
       12 CAPTURE                          VAL R0
       13 CAPTURE                          VAL R1
       14 RETURN                           R2 1
       15 NEWTABLE                         R2 0 0
       17 NEWCLOSURE                       R3 P2
       18 CAPTURE                          VAL R2
       19 CAPTURE                          VAL R0
       20 NEWCLOSURE                       R4 P3
       21 CAPTURE                          VAL R2
       22 CAPTURE                          VAL R0
       23 RETURN                           R4 1

PROTO_12:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 CALL                             R3 2 1
        4 MOVE                             R4 R2
        5 CALL                             R3 1 -1
        6 RETURN                           R3 -1

PROTO_13:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 CALL                             R3 2 1
        4 NEWTABLE                         R4 0 0
        6 MOVE                             R5 R2
        7 LOADNIL                          R6
        8 LOADNIL                          R7
        9 FORGPREP                         R5
       10 MOVE                             R10 R3
       11 MOVE                             R11 R9
       12 CALL                             R10 1 1
       13 SETTABLE                         R10 R4 R9
       14 FORGLOOP                         R5 2 ; [-5]
       16 RETURN                           R4 1

PROTO_14:
        0 GETTABLEKS                       R2 R1 K0 ["kind"]
        2 JUMPIFNOTEQKS                    R2 K1 ["place"] ; [+5]
        4 NAMECALL                         R2 R0 K2 ["GetAllowedHttpDomainsAsync"]
        6 CALL                             R2 1 -1
        7 RETURN                           R2 -1
        8 GETTABLEKS                       R2 R1 K0 ["kind"]
       10 JUMPIFNOTEQKS                    R2 K3 ["universe"] ; [+7]
       12 GETTABLEKS                       R4 R1 K4 ["universeId"]
       14 NAMECALL                         R2 R0 K5 ["GetAllowedHttpDomainsForUniverseAsync"]
       16 CALL                             R2 2 -1
       17 RETURN                           R2 -1
       18 NAMECALL                         R2 R0 K6 ["GetAllowedHttpDomainsForDefaultAsync"]
       20 CALL                             R2 1 -1
       21 RETURN                           R2 -1

PROTO_15:
        0 NEWTABLE                         R2 0 0
        2 GETTABLEKS                       R6 R1 K0 ["kind"]
        4 JUMPIFNOTEQKS                    R6 K1 ["place"] ; [+8]
        6 NAMECALL                         R6 R0 K2 ["GetAllowedHttpDomainsAsync"]
        8 CALL                             R6 1 3
        9 MOVE                             R3 R6
       10 MOVE                             R4 R7
       11 MOVE                             R5 R8
       12 JUMP                             ; [+19]
       13 GETTABLEKS                       R6 R1 K0 ["kind"]
       15 JUMPIFNOTEQKS                    R6 K3 ["universe"] ; [+10]
       17 GETTABLEKS                       R8 R1 K4 ["universeId"]
       19 NAMECALL                         R6 R0 K5 ["GetAllowedHttpDomainsForUniverseAsync"]
       21 CALL                             R6 2 3
       22 MOVE                             R3 R6
       23 MOVE                             R4 R7
       24 MOVE                             R5 R8
       25 JUMP                             ; [+6]
       26 NAMECALL                         R6 R0 K6 ["GetAllowedHttpDomainsForDefaultAsync"]
       28 CALL                             R6 1 3
       29 MOVE                             R3 R6
       30 MOVE                             R4 R7
       31 MOVE                             R5 R8
       32 FORGPREP                         R3
       33 FASTCALL1                        TYPEOF R7 ; [+3]
       34 MOVE                             R9 R7
       35 GETIMPORT                        R8 K8 [typeof]
       37 CALL                             R8 1 1
       38 JUMPIFNOTEQKS                    R8 K9 ["string"] ; [+8]
       40 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       42 MOVE                             R9 R2
       43 MOVE                             R10 R7
       44 GETIMPORT                        R8 K12 [table.insert]
       46 CALL                             R8 2 0
       47 FORGLOOP                         R3 2 ; [-15]
       49 RETURN                           R2 1

PROTO_16:
        0 GETTABLEKS                       R2 R1 K0 ["kind"]
        2 JUMPIFNOTEQKS                    R2 K1 ["place"] ; [+5]
        4 NAMECALL                         R2 R0 K2 ["GetSelectedPresetAsync"]
        6 CALL                             R2 1 -1
        7 RETURN                           R2 -1
        8 GETTABLEKS                       R2 R1 K0 ["kind"]
       10 JUMPIFNOTEQKS                    R2 K3 ["universe"] ; [+7]
       12 GETTABLEKS                       R4 R1 K4 ["universeId"]
       14 NAMECALL                         R2 R0 K5 ["GetSelectedPresetForUniverseAsync"]
       16 CALL                             R2 2 -1
       17 RETURN                           R2 -1
       18 NAMECALL                         R2 R0 K6 ["GetSelectedPresetForDefaultAsync"]
       20 CALL                             R2 1 -1
       21 RETURN                           R2 -1

PROTO_17:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 MOVE                             R4 R0
        4 MOVE                             R5 R1
        5 CALL                             R3 2 1
        6 GETTABLEKS                       R7 R1 K0 ["kind"]
        8 JUMPIFNOTEQKS                    R7 K1 ["place"] ; [+8]
       10 NAMECALL                         R7 R0 K2 ["GetAvailablePermissionsAsync"]
       12 CALL                             R7 1 3
       13 MOVE                             R4 R7
       14 MOVE                             R5 R8
       15 MOVE                             R6 R9
       16 JUMP                             ; [+19]
       17 GETTABLEKS                       R7 R1 K0 ["kind"]
       19 JUMPIFNOTEQKS                    R7 K3 ["universe"] ; [+10]
       21 GETTABLEKS                       R9 R1 K4 ["universeId"]
       23 NAMECALL                         R7 R0 K5 ["GetAvailablePermissionsForUniverseAsync"]
       25 CALL                             R7 2 3
       26 MOVE                             R4 R7
       27 MOVE                             R5 R8
       28 MOVE                             R6 R9
       29 JUMP                             ; [+6]
       30 NAMECALL                         R7 R0 K6 ["GetAvailablePermissionsForDefaultAsync"]
       32 CALL                             R7 1 3
       33 MOVE                             R4 R7
       34 MOVE                             R5 R8
       35 MOVE                             R6 R9
       36 FORGPREP                         R4
       37 FASTCALL1                        TYPEOF R8 ; [+3]
       38 MOVE                             R10 R8
       39 GETIMPORT                        R9 K8 [typeof]
       41 CALL                             R9 1 1
       42 JUMPIFNOTEQKS                    R9 K9 ["table"] ; [+69]
       44 GETTABLEKS                       R10 R8 K10 ["key"]
       46 FASTCALL1                        TYPEOF R10 ; [+2]
       47 GETIMPORT                        R9 K8 [typeof]
       49 CALL                             R9 1 1
       50 JUMPIFNOTEQKS                    R9 K11 ["string"] ; [+61]
       52 DUPTABLE                         R11 K16 [{"key", "name", "description", "category", "allowed"}]
       53 GETTABLEKS                       R12 R8 K10 ["key"]
       55 SETTABLEKS                       R12 R11 K10 ["key"]
       57 GETTABLEKS                       R14 R8 K12 ["name"]
       59 FASTCALL1                        TYPEOF R14 ; [+2]
       60 GETIMPORT                        R13 K8 [typeof]
       62 CALL                             R13 1 1
       63 JUMPIFNOTEQKS                    R13 K11 ["string"] ; [+4]
       65 GETTABLEKS                       R12 R8 K12 ["name"]
       67 JUMP                             ; [+2]
       68 GETTABLEKS                       R12 R8 K10 ["key"]
       70 SETTABLEKS                       R12 R11 K12 ["name"]
       72 GETTABLEKS                       R14 R8 K13 ["description"]
       74 FASTCALL1                        TYPEOF R14 ; [+2]
       75 GETIMPORT                        R13 K8 [typeof]
       77 CALL                             R13 1 1
       78 JUMPIFNOTEQKS                    R13 K11 ["string"] ; [+4]
       80 GETTABLEKS                       R12 R8 K13 ["description"]
       82 JUMP                             ; [+1]
       83 LOADK                            R12 K17 [""]
       84 SETTABLEKS                       R12 R11 K13 ["description"]
       86 GETTABLEKS                       R14 R8 K14 ["category"]
       88 FASTCALL1                        TYPEOF R14 ; [+2]
       89 GETIMPORT                        R13 K8 [typeof]
       91 CALL                             R13 1 1
       92 JUMPIFNOTEQKS                    R13 K11 ["string"] ; [+4]
       94 GETTABLEKS                       R12 R8 K14 ["category"]
       96 JUMP                             ; [+1]
       97 LOADNIL                          R12
       98 SETTABLEKS                       R12 R11 K14 ["category"]
      100 MOVE                             R12 R3
      101 GETTABLEKS                       R13 R8 K10 ["key"]
      103 CALL                             R12 1 1
      104 SETTABLEKS                       R12 R11 K15 ["allowed"]
      106 FASTCALL2                        TABLE_INSERT R2 R11 ; [+4]
      108 MOVE                             R10 R2
      109 GETIMPORT                        R9 K19 [table.insert]
      111 CALL                             R9 2 0
      112 FORGLOOP                         R4 2 ; [-76]
      114 GETUPVAL                         R4 1
      115 GETTABLEKS                       R4 R4 K20 ["getAllowedHttpDomainsAsync"]
      117 MOVE                             R5 R0
      118 MOVE                             R6 R1
      119 CALL                             R4 2 1
      120 LOADNIL                          R5
      121 GETTABLEKS                       R6 R1 K0 ["kind"]
      123 JUMPIFEQKS                       R6 K21 ["default"] ; [+14]
      125 GETUPVAL                         R6 2
      126 GETTABLEKS                       R6 R6 K22 ["EngineFeatureStudioAssistantPermissionsDefaultGrant"]
      128 JUMPIFNOT                        R6 ; [+9]
      129 GETTABLEKS                       R8 R1 K4 ["universeId"]
      131 NAMECALL                         R6 R0 K23 ["HasOwnPermissionsForUniverseAsync"]
      133 CALL                             R6 2 1
      134 JUMPIFEQKB                       R6 TRUE ; [+2]
      136 LOADB                            R5 0 +1
      137 LOADB                            R5 1
      138 DUPTABLE                         R6 K28 [{"permissions", "httpDomains", "preset", "hasOwnPermissions"}]
      139 SETTABLEKS                       R2 R6 K24 ["permissions"]
      141 SETTABLEKS                       R4 R6 K25 ["httpDomains"]
      143 GETUPVAL                         R7 1
      144 GETTABLEKS                       R7 R7 K29 ["getSelectedPresetAsync"]
      146 MOVE                             R8 R0
      147 MOVE                             R9 R1
      148 CALL                             R7 2 1
      149 SETTABLEKS                       R7 R6 K26 ["preset"]
      151 SETTABLEKS                       R5 R6 K27 ["hasOwnPermissions"]
      153 RETURN                           R6 1

PROTO_18:
        0 LOADNIL                          R4
        1 GETTABLEKS                       R5 R1 K0 ["kind"]
        3 JUMPIFNOTEQKS                    R5 K1 ["place"] ; [+8]
        5 MOVE                             R7 R2
        6 MOVE                             R8 R3
        7 NAMECALL                         R5 R0 K2 ["SavePermissionsAsync"]
        9 CALL                             R5 3 1
       10 MOVE                             R4 R5
       11 JUMP                             ; [+19]
       12 GETTABLEKS                       R5 R1 K0 ["kind"]
       14 JUMPIFNOTEQKS                    R5 K3 ["universe"] ; [+10]
       16 GETTABLEKS                       R7 R1 K4 ["universeId"]
       18 MOVE                             R8 R2
       19 MOVE                             R9 R3
       20 NAMECALL                         R5 R0 K5 ["SavePermissionsForUniverseAsync"]
       22 CALL                             R5 4 1
       23 MOVE                             R4 R5
       24 JUMP                             ; [+6]
       25 MOVE                             R7 R2
       26 MOVE                             R8 R3
       27 NAMECALL                         R5 R0 K6 ["SavePermissionsForDefaultAsync"]
       29 CALL                             R5 3 1
       30 MOVE                             R4 R5
       31 JUMPIFEQKB                       R4 TRUE ; [+2]
       33 LOADB                            R5 0 +1
       34 LOADB                            R5 1
       35 RETURN                           R5 1

PROTO_19:
        0 NEWTABLE                         R1 0 0
        2 NAMECALL                         R2 R0 K0 ["GetPermissionCategoriesAsync"]
        4 CALL                             R2 1 3
        5 FORGPREP                         R2
        6 FASTCALL1                        TYPEOF R6 ; [+3]
        7 MOVE                             R8 R6
        8 GETIMPORT                        R7 K2 [typeof]
       10 CALL                             R7 1 1
       11 JUMPIFNOTEQKS                    R7 K3 ["table"] ; [+25]
       13 GETTABLEKS                       R8 R6 K4 ["key"]
       15 FASTCALL1                        TYPEOF R8 ; [+2]
       16 GETIMPORT                        R7 K2 [typeof]
       18 CALL                             R7 1 1
       19 JUMPIFNOTEQKS                    R7 K5 ["string"] ; [+17]
       21 GETTABLEKS                       R7 R6 K4 ["key"]
       23 GETTABLEKS                       R10 R6 K6 ["name"]
       25 FASTCALL1                        TYPEOF R10 ; [+2]
       26 GETIMPORT                        R9 K2 [typeof]
       28 CALL                             R9 1 1
       29 JUMPIFNOTEQKS                    R9 K5 ["string"] ; [+4]
       31 GETTABLEKS                       R8 R6 K6 ["name"]
       33 JUMP                             ; [+2]
       34 GETTABLEKS                       R8 R6 K4 ["key"]
       36 SETTABLE                         R8 R1 R7
       37 FORGLOOP                         R2 2 ; [-32]
       39 RETURN                           R1 1

PROTO_20:
        0 GETTABLEKS                       R2 R1 K0 ["universeId"]
        2 GETTABLEKS                       R3 R1 K1 ["kind"]
        4 JUMPIFEQKS                       R3 K2 ["default"] ; [+2]
        6 JUMPIF                           R2 ; [+2]
        7 LOADNIL                          R3
        8 RETURN                           R3 1
        9 GETTABLEKS                       R4 R0 K3 ["getUniverseNamesAsync"]
       11 NEWTABLE                         R5 0 1
       13 MOVE                             R6 R2
       14 SETLIST                          R5 R6 1 [1]
       16 FASTPCALL                        pcall 2 ; [+2]
       17 GETIMPORT                        R3 K5 [pcall]
       19 CALL                             R3 2 2
       20 JUMPIFNOT                        R3 ; [+9]
       21 FASTCALL1                        TYPEOF R4 ; [+3]
       22 MOVE                             R7 R4
       23 GETIMPORT                        R6 K7 [typeof]
       25 CALL                             R6 1 1
       26 JUMPIFNOTEQKS                    R6 K8 ["table"] ; [+3]
       28 GETTABLE                         R5 R4 R2
       29 JUMP                             ; [+1]
       30 LOADNIL                          R5
       31 FASTCALL1                        TYPEOF R5 ; [+3]
       32 MOVE                             R8 R5
       33 GETIMPORT                        R7 K7 [typeof]
       35 CALL                             R7 1 1
       36 JUMPIFNOTEQKS                    R7 K9 ["string"] ; [+5]
       38 JUMPIFEQKS                       R5 K10 [""] ; [+3]
       40 MOVE                             R6 R5
       41 RETURN                           R6 1
       42 LOADNIL                          R6
       43 RETURN                           R6 1

PROTO_21:
        0 LOADN                            R3 1
        1 LOADN                            R4 11
        2 FASTCALL3                        STRING_SUB R0 R3 R4
        4 MOVE                             R2 R0
        5 GETIMPORT                        R1 K2 [string.sub]
        7 CALL                             R1 3 1
        8 JUMPIFNOTEQKS                    R1 K3 ["open-cloud:"] ; [+9]
       10 FASTCALL2K                       STRING_SUB R0 K4 ; [+5]
       12 MOVE                             R2 R0
       13 LOADK                            R3 K4 [12]
       14 GETIMPORT                        R1 K2 [string.sub]
       16 CALL                             R1 2 1
       17 RETURN                           R1 1
       18 LOADNIL                          R1
       19 RETURN                           R1 1

PROTO_22:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getOpenCloudScope"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFNOT                        R1 ; [+2]
        6 LOADK                            R1 K1 ["open_cloud"]
        7 RETURN                           R1 1
        8 LOADN                            R3 1
        9 LOADN                            R4 18
       10 FASTCALL3                        STRING_SUB R0 R3 R4
       12 MOVE                             R2 R0
       13 GETIMPORT                        R1 K4 [string.sub]
       15 CALL                             R1 3 1
       16 JUMPIFNOTEQKS                    R1 K5 ["script-capability:"] ; [+3]
       18 LOADK                            R1 K6 ["script_capability"]
       19 RETURN                           R1 1
       20 LOADK                            R1 K7 ["other"]
       21 RETURN                           R1 1

PROTO_23:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FFlagStudioAssistantPermissionsHideNetwork"]
        3 JUMPIFNOT                        R2 ; [+10]
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["KEYS"]
        7 GETTABLEKS                       R5 R0 K2 ["key"]
        9 GETTABLE                         R3 R4 R5
       10 JUMPIFEQKB                       R3 TRUE ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 DUPTABLE                         R3 K11 [{"key", "scope", "kind", "name", "description", "category", "category_name", "allowed", "always_allowed"}]
       15 GETTABLEKS                       R4 R0 K2 ["key"]
       17 SETTABLEKS                       R4 R3 K2 ["key"]
       19 GETUPVAL                         R4 2
       20 GETTABLEKS                       R4 R4 K12 ["getOpenCloudScope"]
       22 GETTABLEKS                       R5 R0 K2 ["key"]
       24 CALL                             R4 1 1
       25 SETTABLEKS                       R4 R3 K3 ["scope"]
       27 GETTABLEKS                       R5 R0 K2 ["key"]
       29 GETUPVAL                         R6 2
       30 GETTABLEKS                       R6 R6 K12 ["getOpenCloudScope"]
       32 MOVE                             R7 R5
       33 CALL                             R6 1 1
       34 JUMPIFNOT                        R6 ; [+2]
       35 LOADK                            R4 K13 ["open_cloud"]
       36 JUMP                             ; [+13]
       37 LOADN                            R8 1
       38 LOADN                            R9 18
       39 FASTCALL3                        STRING_SUB R5 R8 R9
       41 MOVE                             R7 R5
       42 GETIMPORT                        R6 K16 [string.sub]
       44 CALL                             R6 3 1
       45 JUMPIFNOTEQKS                    R6 K17 ["script-capability:"] ; [+3]
       47 LOADK                            R4 K18 ["script_capability"]
       48 JUMP                             ; [+1]
       49 LOADK                            R4 K19 ["other"]
       50 SETTABLEKS                       R4 R3 K4 ["kind"]
       52 GETTABLEKS                       R4 R0 K5 ["name"]
       54 SETTABLEKS                       R4 R3 K5 ["name"]
       56 GETTABLEKS                       R4 R0 K6 ["description"]
       58 SETTABLEKS                       R4 R3 K6 ["description"]
       60 GETTABLEKS                       R4 R0 K7 ["category"]
       62 SETTABLEKS                       R4 R3 K7 ["category"]
       64 GETTABLEKS                       R5 R0 K7 ["category"]
       66 JUMPIFNOT                        R5 ; [+4]
       67 GETTABLEKS                       R5 R0 K7 ["category"]
       69 GETTABLE                         R4 R1 R5
       70 JUMP                             ; [+1]
       71 LOADNIL                          R4
       72 SETTABLEKS                       R4 R3 K8 ["category_name"]
       74 GETTABLEKS                       R4 R0 K9 ["allowed"]
       76 SETTABLEKS                       R4 R3 K9 ["allowed"]
       78 JUMPIFNOT                        R2 ; [+2]
       79 LOADB                            R4 1
       80 JUMP                             ; [+1]
       81 LOADNIL                          R4
       82 SETTABLEKS                       R4 R3 K10 ["always_allowed"]
       84 RETURN                           R3 1

PROTO_24:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 GETUPVAL                         R4 1
        3 DUPTABLE                         R6 K2 [{"error", "message"}]
        4 SETTABLEKS                       R0 R6 K0 ["error"]
        6 SETTABLEKS                       R1 R6 K1 ["message"]
        8 NAMECALL                         R4 R4 K3 ["JSONEncode"]
       10 CALL                             R4 2 -1
       11 NAMECALL                         R2 R2 K4 ["addText"]
       13 CALL                             R2 -1 1
       14 LOADB                            R4 1
       15 NAMECALL                         R2 R2 K5 ["setError"]
       17 CALL                             R2 2 1
       18 NAMECALL                         R2 R2 K6 ["build"]
       20 CALL                             R2 1 -1
       21 RETURN                           R2 -1

PROTO_25:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R1
        3 RETURN                           R1 1
        4 FASTCALL1                        TYPEOF R0 ; [+3]
        5 MOVE                             R2 R0
        6 GETIMPORT                        R1 K1 [typeof]
        8 CALL                             R1 1 1
        9 JUMPIFNOTEQKS                    R1 K2 ["number"] ; [+7]
       11 LOADN                            R1 0
       12 JUMPIFLE                         R0 R1 ; [+4]
       14 MODK                             R1 R0 K3 [1]
       15 JUMPIFEQKN                       R1 K4 [0] ; [+3]
       17 LOADK                            R1 K5 ["experience_id must be a positive integer"]
       18 RETURN                           R1 1
       19 LOADNIL                          R1
       20 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["HttpService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Util"]
       17 GETTABLEKS                       R3 R3 K11 ["DataModelType"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R0 K12 ["Guest"]
       24 GETTABLEKS                       R4 R4 K13 ["Environment"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R0 K14 ["Flags"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K9 [require]
       34 GETTABLEKS                       R6 R0 K15 ["Components"]
       36 GETTABLEKS                       R6 R6 K16 ["IntegrationManagement"]
       38 GETTABLEKS                       R6 R6 K17 ["ForcedExecutionPermissions"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K9 [require]
       43 GETTABLEKS                       R7 R0 K18 ["Parent"]
       45 GETTABLEKS                       R7 R7 K19 ["ModelContextProtocol"]
       47 CALL                             R6 1 1
       48 GETTABLEKS                       R7 R6 K10 ["Util"]
       50 GETTABLEKS                       R7 R7 K20 ["ToolResult"]
       52 NEWTABLE                         R8 16 0
       54 LOADK                            R9 K21 ["open-cloud:"]
       55 SETTABLEKS                       R9 R8 K22 ["OPEN_CLOUD_PREFIX"]
       57 DUPCLOSURE                       R9 K23 [PROTO_1]
       58 CAPTURE                          VAL R4
       59 SETTABLEKS                       R9 R8 K24 ["areRequestsEnabledAsync"]
       61 DUPCLOSURE                       R9 K25 [PROTO_2]
       62 DUPCLOSURE                       R10 K26 [PROTO_3]
       63 CAPTURE                          VAL R4
       64 DUPCLOSURE                       R11 K27 [PROTO_4]
       65 CAPTURE                          VAL R2
       66 CAPTURE                          VAL R10
       67 CAPTURE                          VAL R4
       68 SETTABLEKS                       R11 R8 K28 ["resolve"]
       70 DUPCLOSURE                       R11 K29 [PROTO_5]
       71 SETTABLEKS                       R11 R8 K30 ["isSameTarget"]
       73 DUPCLOSURE                       R11 K31 [PROTO_6]
       74 DUPCLOSURE                       R12 K32 [PROTO_11]
       75 DUPCLOSURE                       R13 K33 [PROTO_12]
       76 CAPTURE                          VAL R12
       77 SETTABLEKS                       R13 R8 K34 ["getPermissionAsync"]
       79 DUPCLOSURE                       R13 K35 [PROTO_13]
       80 CAPTURE                          VAL R12
       81 SETTABLEKS                       R13 R8 K36 ["getPermissionsAsync"]
       83 DUPCLOSURE                       R13 K37 [PROTO_14]
       84 DUPCLOSURE                       R14 K38 [PROTO_15]
       85 SETTABLEKS                       R14 R8 K39 ["getAllowedHttpDomainsAsync"]
       87 DUPCLOSURE                       R14 K40 [PROTO_16]
       88 SETTABLEKS                       R14 R8 K41 ["getSelectedPresetAsync"]
       90 DUPCLOSURE                       R14 K42 [PROTO_17]
       91 CAPTURE                          VAL R12
       92 CAPTURE                          VAL R8
       93 CAPTURE                          VAL R4
       94 SETTABLEKS                       R14 R8 K43 ["readAsync"]
       96 DUPCLOSURE                       R14 K44 [PROTO_18]
       97 SETTABLEKS                       R14 R8 K45 ["saveAsync"]
       99 DUPCLOSURE                       R14 K46 [PROTO_19]
      100 SETTABLEKS                       R14 R8 K47 ["getCategoryNamesAsync"]
      102 DUPCLOSURE                       R14 K48 [PROTO_20]
      103 SETTABLEKS                       R14 R8 K49 ["getExperienceNameAsync"]
      105 DUPCLOSURE                       R14 K50 [PROTO_21]
      106 SETTABLEKS                       R14 R8 K51 ["getOpenCloudScope"]
      108 DUPCLOSURE                       R14 K52 [PROTO_22]
      109 CAPTURE                          VAL R8
      110 DUPCLOSURE                       R15 K53 [PROTO_23]
      111 CAPTURE                          VAL R4
      112 CAPTURE                          VAL R5
      113 CAPTURE                          VAL R8
      114 SETTABLEKS                       R15 R8 K54 ["encodePermission"]
      116 DUPCLOSURE                       R15 K55 [PROTO_24]
      117 CAPTURE                          VAL R7
      118 CAPTURE                          VAL R1
      119 SETTABLEKS                       R15 R8 K56 ["errorResult"]
      121 DUPCLOSURE                       R15 K57 [PROTO_25]
      122 SETTABLEKS                       R15 R8 K58 ["validateExperienceId"]
      124 RETURN                           R8 1
