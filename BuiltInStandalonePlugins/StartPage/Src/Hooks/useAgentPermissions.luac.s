PROTO_0:
        0 DUPTABLE                         R1 K7 [{[1] = "failed", ["generation"], ["experiencePermsLoaded"], ["isSaving"] = False, ["saveFailed"] = False}]
        1 SETTABLEKS                       R0 R1 K2 ["generation"]
        3 NEWTABLE                         R2 0 0
        5 SETTABLEKS                       R2 R1 K3 ["experiencePermsLoaded"]
        7 RETURN                           R1 1

PROTO_1:
        0 NEWTABLE                         R1 0 0
        2 NEWTABLE                         R2 0 0
        4 GETTABLEN                        R3 R0 1
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 FORGPREP                         R3
        8 FASTCALL1                        TYPEOF R7 ; [+3]
        9 MOVE                             R9 R7
       10 GETIMPORT                        R8 K1 [typeof]
       12 CALL                             R8 1 1
       13 JUMPIFNOTEQKS                    R8 K2 ["table"] ; [+93]
       15 GETTABLEKS                       R9 R7 K3 ["key"]
       17 FASTCALL1                        TYPEOF R9 ; [+2]
       18 GETIMPORT                        R8 K1 [typeof]
       20 CALL                             R8 1 1
       21 JUMPIFNOTEQKS                    R8 K4 ["string"] ; [+85]
       23 GETTABLEKS                       R8 R7 K3 ["key"]
       25 LOADB                            R9 1
       26 SETTABLE                         R9 R1 R8
       27 GETTABLEKS                       R10 R7 K5 ["description"]
       29 FASTCALL1                        TYPEOF R10 ; [+2]
       30 GETIMPORT                        R9 K1 [typeof]
       32 CALL                             R9 1 1
       33 JUMPIFNOTEQKS                    R9 K4 ["string"] ; [+4]
       35 GETTABLEKS                       R8 R7 K5 ["description"]
       37 JUMP                             ; [+1]
       38 LOADNIL                          R8
       39 GETTABLEKS                       R11 R7 K6 ["category"]
       41 FASTCALL1                        TYPEOF R11 ; [+2]
       42 GETIMPORT                        R10 K1 [typeof]
       44 CALL                             R10 1 1
       45 JUMPIFNOTEQKS                    R10 K4 ["string"] ; [+4]
       47 GETTABLEKS                       R9 R7 K6 ["category"]
       49 JUMP                             ; [+1]
       50 LOADNIL                          R9
       51 GETTABLEKS                       R10 R7 K7 ["visibility"]
       53 LOADB                            R11 0
       54 LOADB                            R12 0
       55 FASTCALL1                        TYPEOF R10 ; [+3]
       56 MOVE                             R14 R10
       57 GETIMPORT                        R13 K1 [typeof]
       59 CALL                             R13 1 1
       60 JUMPIFNOTEQKS                    R13 K2 ["table"] ; [+27]
       62 GETIMPORT                        R14 K9 [table.find]
       64 MOVE                             R15 R10
       65 LOADK                            R16 K10 ["account"]
       66 CALL                             R14 2 1
       67 JUMPIFNOTEQKNIL                  R14 ; [+2]
       69 LOADB                            R13 0 +1
       70 LOADB                            R13 1
       71 GETIMPORT                        R15 K9 [table.find]
       73 MOVE                             R16 R10
       74 LOADK                            R17 K11 ["experience"]
       75 CALL                             R15 2 1
       76 JUMPIFNOTEQKNIL                  R15 ; [+2]
       78 LOADB                            R14 0 +1
       79 LOADB                            R14 1
       80 NOT                              R15 R13
       81 JUMPIFNOT                        R15 ; [+1]
       82 NOT                              R15 R14
       83 MOVE                             R11 R15
       84 MOVE                             R15 R13
       85 JUMPIFNOT                        R15 ; [+1]
       86 NOT                              R15 R14
       87 MOVE                             R12 R15
       88 DUPTABLE                         R15 K14 [{"key", "description", "category", "isAccountOnly", "isHidden"}]
       89 GETTABLEKS                       R16 R7 K3 ["key"]
       91 SETTABLEKS                       R16 R15 K3 ["key"]
       93 SETTABLEKS                       R8 R15 K5 ["description"]
       95 SETTABLEKS                       R9 R15 K6 ["category"]
       97 SETTABLEKS                       R12 R15 K12 ["isAccountOnly"]
       99 SETTABLEKS                       R11 R15 K13 ["isHidden"]
      101 FASTCALL2                        TABLE_INSERT R2 R15 ; [+4]
      103 MOVE                             R14 R2
      104 GETIMPORT                        R13 K16 [table.insert]
      106 CALL                             R13 2 0
      107 FORGLOOP                         R3 2 ; [-100]
      109 NEWTABLE                         R3 0 0
      111 GETUPVAL                         R4 0
      112 GETTABLEKS                       R4 R4 K17 ["LEVELS"]
      114 LOADNIL                          R5
      115 LOADNIL                          R6
      116 FORGPREP                         R4
      117 GETUPVAL                         R9 1
      118 GETTABLEKS                       R9 R9 K18 ["setOf"]
      120 ADDK                             R11 R7 K19 [1]
      121 GETTABLE                         R10 R0 R11
      122 CALL                             R9 1 1
      123 SETTABLE                         R9 R3 R8
      124 FORGLOOP                         R4 2 ; [-8]
      126 GETUPVAL                         R4 1
      127 GETTABLEKS                       R4 R4 K20 ["placeRows"]
      129 MOVE                             R5 R2
      130 CALL                             R4 1 1
      131 DUPTABLE                         R5 K27 [{"available", "presets", "account", "assets", "accountOther", "universe", "accountLevelKeys"}]
      132 SETTABLEKS                       R1 R5 K21 ["available"]
      134 SETTABLEKS                       R3 R5 K22 ["presets"]
      136 GETTABLEKS                       R6 R4 K10 ["account"]
      138 SETTABLEKS                       R6 R5 K10 ["account"]
      140 GETTABLEKS                       R6 R4 K23 ["assets"]
      142 SETTABLEKS                       R6 R5 K23 ["assets"]
      144 GETTABLEKS                       R6 R4 K24 ["accountOther"]
      146 SETTABLEKS                       R6 R5 K24 ["accountOther"]
      148 GETTABLEKS                       R6 R4 K25 ["universe"]
      150 SETTABLEKS                       R6 R5 K25 ["universe"]
      152 GETTABLEKS                       R6 R4 K26 ["accountLevelKeys"]
      154 SETTABLEKS                       R6 R5 K26 ["accountLevelKeys"]
      156 RETURN                           R5 1

PROTO_2:
        0 NEWTABLE                         R1 0 1
        2 GETTABLEKS                       R2 R0 K0 ["getAvailablePermissionsForDefault"]
        4 CALL                             R2 0 -1
        5 SETLIST                          R1 R2 -1 [1]
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K1 ["LEVELS"]
       10 LOADNIL                          R3
       11 LOADNIL                          R4
       12 FORGPREP                         R2
       13 MOVE                             R8 R1
       14 GETTABLEKS                       R9 R0 K2 ["getPresetPermissionsForDefault"]
       16 GETUPVAL                         R11 1
       17 GETTABLEKS                       R11 R11 K3 ["PRESET_IDS"]
       19 GETTABLE                         R10 R11 R6
       20 CALL                             R9 1 -1
       21 FASTCALL                         TABLE_INSERT ; [+2]
       22 GETIMPORT                        R7 K6 [table.insert]
       24 CALL                             R7 -1 0
       25 FORGLOOP                         R2 2 ; [-13]
       27 GETUPVAL                         R2 2
       28 GETTABLEKS                       R2 R2 K7 ["all"]
       30 MOVE                             R3 R1
       31 CALL                             R2 1 1
       32 DUPCLOSURE                       R4 K8 [PROTO_1]
       33 CAPTURE                          UPVAL U0
       34 CAPTURE                          UPVAL U1
       35 NAMECALL                         R2 R2 K9 ["andThen"]
       37 CALL                             R2 2 1
       38 RETURN                           R2 1

PROTO_3:
        0 NEWTABLE                         R1 0 0
        2 NEWTABLE                         R2 0 3
        4 GETTABLEKS                       R5 R0 K0 ["account"]
        6 GETTABLEKS                       R6 R0 K1 ["assets"]
        8 GETTABLEKS                       R7 R0 K2 ["accountOther"]
       10 SETLIST                          R2 R5 3 [1]
       12 LOADNIL                          R3
       13 LOADNIL                          R4
       14 FORGPREP                         R2
       15 MOVE                             R7 R6
       16 LOADNIL                          R8
       17 LOADNIL                          R9
       18 FORGPREP                         R7
       19 GETUPVAL                         R12 0
       20 GETTABLEKS                       R12 R12 K3 ["rowKeys"]
       22 MOVE                             R13 R11
       23 CALL                             R12 1 3
       24 FORGPREP                         R12
       25 GETTABLEKS                       R18 R0 K4 ["available"]
       27 GETTABLE                         R17 R18 R16
       28 JUMPIFNOT                        R17 ; [+2]
       29 LOADB                            R17 1
       30 SETTABLE                         R17 R1 R16
       31 FORGLOOP                         R12 2 ; [-7]
       33 FORGLOOP                         R7 2 ; [-15]
       35 FORGLOOP                         R2 2 ; [-21]
       37 GETTABLEKS                       R2 R0 K5 ["accountLevelKeys"]
       39 LOADNIL                          R3
       40 LOADNIL                          R4
       41 FORGPREP                         R2
       42 GETTABLEKS                       R8 R0 K4 ["available"]
       44 GETTABLE                         R7 R8 R5
       45 JUMPIFNOT                        R7 ; [+2]
       46 LOADB                            R7 1
       47 SETTABLE                         R7 R1 R5
       48 FORGLOOP                         R2 1 ; [-7]
       50 RETURN                           R1 1

PROTO_4:
        0 NEWTABLE                         R1 0 0
        2 LOADN                            R4 1
        3 GETUPVAL                         R5 0
        4 LENGTH                           R2 R5
        5 LOADN                            R3 1
        6 FORNPREP                         R2
        7 ADDK                             R8 R4 K0 [2]
        8 GETTABLE                         R5 R0 R8
        9 LOADNIL                          R6
       10 LOADNIL                          R7
       11 FORGPREP                         R5
       12 GETUPVAL                         R11 1
       13 GETTABLEKS                       R11 R11 K1 ["available"]
       15 GETTABLE                         R10 R11 R9
       16 JUMPIFNOT                        R10 ; [+2]
       17 LOADB                            R10 1
       18 SETTABLE                         R10 R1 R9
       19 FORGLOOP                         R5 2 ; [-8]
       21 FORNLOOP                         R2
       22 DUPTABLE                         R2 K5 [{"grantedKeys", "domains", "storedPreset"}]
       23 SETTABLEKS                       R1 R2 K2 ["grantedKeys"]
       25 GETTABLEN                        R3 R0 1
       26 SETTABLEKS                       R3 R2 K3 ["domains"]
       28 GETUPVAL                         R3 2
       29 GETTABLEKS                       R3 R3 K6 ["storedLevel"]
       31 GETTABLEN                        R4 R0 2
       32 MOVE                             R5 R1
       33 GETUPVAL                         R6 1
       34 GETTABLEKS                       R6 R6 K1 ["available"]
       36 GETUPVAL                         R7 1
       37 GETTABLEKS                       R7 R7 K7 ["presets"]
       39 GETUPVAL                         R8 3
       40 CALL                             R3 5 1
       41 SETTABLEKS                       R3 R2 K4 ["storedPreset"]
       43 RETURN                           R2 1

PROTO_5:
        0 NEWTABLE                         R5 0 2
        2 MOVE                             R6 R3
        3 MOVE                             R7 R4
        4 SETLIST                          R5 R6 2 [1]
        6 GETUPVAL                         R6 0
        7 LOADNIL                          R7
        8 LOADNIL                          R8
        9 FORGPREP                         R6
       10 MOVE                             R12 R5
       11 MOVE                             R13 R2
       12 MOVE                             R14 R10
       13 CALL                             R13 1 -1
       14 FASTCALL                         TABLE_INSERT ; [+2]
       15 GETIMPORT                        R11 K2 [table.insert]
       17 CALL                             R11 -1 0
       18 FORGLOOP                         R6 2 ; [-9]
       20 GETUPVAL                         R6 1
       21 GETTABLEKS                       R6 R6 K3 ["all"]
       23 MOVE                             R7 R5
       24 CALL                             R6 1 1
       25 NEWCLOSURE                       R8 P0
       26 CAPTURE                          UPVAL U0
       27 CAPTURE                          VAL R0
       28 CAPTURE                          UPVAL U2
       29 CAPTURE                          VAL R1
       30 NAMECALL                         R6 R6 K4 ["andThen"]
       32 CALL                             R6 2 1
       33 RETURN                           R6 1

PROTO_6:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 GETTABLEKS                       R6 R0 K0 ["getAcceptedPermissionsForDefault"]
        5 GETTABLEKS                       R7 R0 K1 ["getAllowedHttpDomainsForDefault"]
        7 CALL                             R7 0 1
        8 GETTABLEKS                       R8 R0 K2 ["getSelectedPresetForDefault"]
       10 CALL                             R8 0 -1
       11 CALL                             R3 -1 1
       12 RETURN                           R3 1

PROTO_7:
        0 NEWTABLE                         R1 0 0
        2 LOADN                            R4 1
        3 GETUPVAL                         R5 0
        4 LENGTH                           R2 R5
        5 LOADN                            R3 1
        6 FORNPREP                         R2
        7 GETTABLE                         R5 R0 R4
        8 LOADNIL                          R6
        9 LOADNIL                          R7
       10 FORGPREP                         R5
       11 GETUPVAL                         R11 1
       12 GETTABLEKS                       R11 R11 K0 ["available"]
       14 GETTABLE                         R10 R11 R9
       15 JUMPIFNOT                        R10 ; [+2]
       16 LOADB                            R10 1
       17 SETTABLE                         R10 R1 R9
       18 FORGLOOP                         R5 2 ; [-8]
       20 FORNLOOP                         R2
       21 DUPTABLE                         R2 K3 [{"grantedKeys", "domains"}]
       22 SETTABLEKS                       R1 R2 K1 ["grantedKeys"]
       24 NEWTABLE                         R3 0 0
       26 SETTABLEKS                       R3 R2 K2 ["domains"]
       28 RETURN                           R2 1

PROTO_8:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 MOVE                             R9 R2
        7 GETTABLEKS                       R10 R0 K0 ["getAcceptedPermissionsForAccount"]
        9 MOVE                             R11 R7
       10 CALL                             R10 1 -1
       11 FASTCALL                         TABLE_INSERT ; [+2]
       12 GETIMPORT                        R8 K3 [table.insert]
       14 CALL                             R8 -1 0
       15 FORGLOOP                         R3 2 ; [-10]
       17 GETUPVAL                         R3 1
       18 GETTABLEKS                       R3 R3 K4 ["all"]
       20 MOVE                             R4 R2
       21 CALL                             R3 1 1
       22 NEWCLOSURE                       R5 P0
       23 CAPTURE                          UPVAL U0
       24 CAPTURE                          VAL R1
       25 NAMECALL                         R3 R3 K5 ["andThen"]
       27 CALL                             R3 2 1
       28 RETURN                           R3 1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getAcceptedPermissionsForUniverse"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_10:
        0 DUPTABLE                         R1 K5 [{[1] = "ready", ["canManage"] = True, ["grant"]}]
        1 SETTABLEKS                       R0 R1 K4 ["grant"]
        3 RETURN                           R1 1

PROTO_11:
        0 JUMPIF                           R0 ; [+2]
        1 DUPTABLE                         R1 K4 [{[1] = "ready", ["canManage"] = True}]
        2 RETURN                           R1 1
        3 GETUPVAL                         R1 0
        4 GETUPVAL                         R2 1
        5 GETUPVAL                         R3 2
        6 NEWCLOSURE                       R4 P0
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 GETUPVAL                         R5 3
       10 GETTABLEKS                       R5 R5 K5 ["getAllowedHttpDomainsForUniverse"]
       12 GETUPVAL                         R6 4
       13 CALL                             R5 1 1
       14 GETUPVAL                         R6 3
       15 GETTABLEKS                       R6 R6 K6 ["getSelectedPresetForUniverse"]
       17 GETUPVAL                         R7 4
       18 CALL                             R6 1 -1
       19 CALL                             R1 -1 1
       20 DUPCLOSURE                       R3 K7 [PROTO_10]
       21 NAMECALL                         R1 R1 K8 ["andThen"]
       23 CALL                             R1 2 -1
       24 RETURN                           R1 -1

PROTO_12:
        0 JUMPIF                           R0 ; [+2]
        1 DUPTABLE                         R1 K4 [{[1] = "ready", ["canManage"] = False}]
        2 RETURN                           R1 1
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K5 ["hasOwnPermissionsForUniverse"]
        6 GETUPVAL                         R2 1
        7 CALL                             R1 1 1
        8 NEWCLOSURE                       R3 P0
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 CAPTURE                          UPVAL U0
       13 CAPTURE                          UPVAL U1
       14 NAMECALL                         R1 R1 K6 ["andThen"]
       16 CALL                             R1 2 -1
       17 RETURN                           R1 -1

PROTO_13:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["Background agents permissions failed to load experience %*: %*"]
        3 GETUPVAL                         R4 0
        4 MOVE                             R5 R0
        5 NAMECALL                         R2 R2 K3 ["format"]
        7 CALL                             R2 3 1
        8 CALL                             R1 1 0
        9 DUPTABLE                         R1 K6 [{["status"] = "failed"}]
       10 RETURN                           R1 1

PROTO_14:
        0 GETTABLEKS                       R4 R2 K0 ["supportedPermissions"]
        2 GETTABLEKS                       R6 R2 K1 ["isGroup"]
        4 NOT                              R5 R6
        5 JUMPIFNOT                        R5 ; [+9]
        6 GETTABLEKS                       R7 R2 K2 ["sharedExperienceIds"]
        8 FASTCALL1                        TOSTRING R1 ; [+3]
        9 MOVE                             R9 R1
       10 GETIMPORT                        R8 K4 [tostring]
       12 CALL                             R8 1 1
       13 GETTABLE                         R6 R7 R8
       14 NOT                              R5 R6
       15 JUMPIFNOT                        R5 ; [+6]
       16 GETUPVAL                         R6 0
       17 GETTABLEKS                       R6 R6 K5 ["resolve"]
       19 LOADB                            R7 1
       20 CALL                             R6 1 1
       21 JUMP                             ; [+4]
       22 GETTABLEKS                       R6 R0 K6 ["canManageUniverse"]
       24 MOVE                             R7 R1
       25 CALL                             R6 1 1
       26 NEWCLOSURE                       R9 P0
       27 CAPTURE                          VAL R0
       28 CAPTURE                          VAL R1
       29 CAPTURE                          UPVAL U1
       30 CAPTURE                          VAL R4
       31 CAPTURE                          VAL R3
       32 NAMECALL                         R7 R6 K7 ["andThen"]
       34 CALL                             R7 2 1
       35 NEWCLOSURE                       R9 P1
       36 CAPTURE                          VAL R1
       37 NAMECALL                         R7 R7 K8 ["catch"]
       39 CALL                             R7 2 1
       40 RETURN                           R7 1

PROTO_15:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETTABLE                         R7 R0 R5
        7 SETTABLE                         R7 R1 R6
        8 FORGLOOP                         R2 2 ; [-3]
       10 RETURN                           R1 1

PROTO_16:
        0 NEWTABLE                         R4 0 0
        2 MOVE                             R5 R1
        3 LOADNIL                          R6
        4 LOADNIL                          R7
        5 FORGPREP                         R5
        6 GETUPVAL                         R12 0
        7 MOVE                             R13 R0
        8 FASTCALL1                        TONUMBER R9 ; [+3]
        9 MOVE                             R15 R9
       10 GETIMPORT                        R14 K1 [tonumber]
       12 CALL                             R14 1 1
       13 MOVE                             R15 R2
       14 MOVE                             R16 R3
       15 CALL                             R12 4 1
       16 FASTCALL2                        TABLE_INSERT R4 R12 ; [+4]
       18 MOVE                             R11 R4
       19 GETIMPORT                        R10 K4 [table.insert]
       21 CALL                             R10 2 0
       22 FORGLOOP                         R5 2 ; [-17]
       24 GETUPVAL                         R5 1
       25 GETTABLEKS                       R5 R5 K5 ["all"]
       27 MOVE                             R6 R4
       28 CALL                             R5 1 1
       29 NEWCLOSURE                       R7 P0
       30 CAPTURE                          VAL R1
       31 NAMECALL                         R5 R5 K6 ["andThen"]
       33 CALL                             R5 2 1
       34 RETURN                           R5 1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 [1.5]
        2 GETIMPORT                        R5 K4 [math.random]
        4 CALL                             R5 0 1
        5 MULK                             R4 R5 K1 [0.5]
        6 ADD                              R2 R3 R4
        7 MOVE                             R3 R0
        8 CALL                             R1 2 0
        9 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETUPVAL                         R3 3
        4 GETUPVAL                         R4 4
        5 CALL                             R0 4 1
        6 RETURN                           R0 1

PROTO_19:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 GETUPVAL                         R2 0
        3 CALL                             R1 1 1
        4 MOVE                             R2 R0
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 SETTABLE                         R6 R1 R5
        9 FORGLOOP                         R2 2 ; [-2]
       11 RETURN                           R1 1

PROTO_20:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETTABLE                         R7 R0 R6
        7 GETTABLEKS                       R7 R7 K0 ["status"]
        9 JUMPIFNOTEQKS                    R7 K1 ["failed"] ; [+8]
       11 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       13 MOVE                             R8 R1
       14 MOVE                             R9 R6
       15 GETIMPORT                        R7 K4 [table.insert]
       17 CALL                             R7 2 0
       18 FORGLOOP                         R2 2 ; [-13]
       20 LENGTH                           R2 R1
       21 JUMPIFNOTEQKN                    R2 K5 [0] ; [+2]
       23 RETURN                           R0 1
       24 GETUPVAL                         R2 1
       25 GETTABLEKS                       R2 R2 K6 ["new"]
       27 NEWCLOSURE                       R3 P0
       28 CAPTURE                          UPVAL U2
       29 CALL                             R2 1 1
       30 NEWCLOSURE                       R4 P1
       31 CAPTURE                          UPVAL U3
       32 CAPTURE                          UPVAL U4
       33 CAPTURE                          VAL R1
       34 CAPTURE                          UPVAL U5
       35 CAPTURE                          UPVAL U6
       36 NAMECALL                         R2 R2 K7 ["andThen"]
       38 CALL                             R2 2 1
       39 NEWCLOSURE                       R4 P2
       40 CAPTURE                          VAL R0
       41 NAMECALL                         R2 R2 K7 ["andThen"]
       43 CALL                             R2 2 -1
       44 RETURN                           R2 -1

PROTO_21:
        0 GETUPVAL                         R5 0
        1 MOVE                             R6 R0
        2 MOVE                             R7 R1
        3 MOVE                             R8 R2
        4 MOVE                             R9 R3
        5 CALL                             R5 4 1
        6 NEWCLOSURE                       R7 P0
        7 CAPTURE                          VAL R1
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          VAL R4
       10 CAPTURE                          UPVAL U0
       11 CAPTURE                          VAL R0
       12 CAPTURE                          VAL R2
       13 CAPTURE                          VAL R3
       14 NAMECALL                         R5 R5 K0 ["andThen"]
       16 CALL                             R5 2 1
       17 RETURN                           R5 1

PROTO_22:
        0 DUPTABLE                         R1 K3 [{[1] = "ready", ["allowed"]}]
        1 SETTABLEKS                       R0 R1 K2 ["allowed"]
        3 RETURN                           R1 1

PROTO_23:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["Background agents permissions failed to load the permission requests setting: %*"]
        3 MOVE                             R4 R0
        4 NAMECALL                         R2 R2 K3 ["format"]
        6 CALL                             R2 2 1
        7 CALL                             R1 1 0
        8 DUPTABLE                         R1 K6 [{["status"] = "failed"}]
        9 RETURN                           R1 1

PROTO_24:
        0 GETTABLEKS                       R1 R0 K0 ["getAllowPermissionRequests"]
        2 CALL                             R1 0 1
        3 DUPCLOSURE                       R3 K1 [PROTO_22]
        4 NAMECALL                         R1 R1 K2 ["andThen"]
        6 CALL                             R1 2 1
        7 DUPCLOSURE                       R3 K3 [PROTO_23]
        8 NAMECALL                         R1 R1 K4 ["catch"]
       10 CALL                             R1 2 1
       11 RETURN                           R1 1

PROTO_25:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["Background agents permissions failed to list shared experiences: %*"]
        3 MOVE                             R4 R0
        4 NAMECALL                         R2 R2 K3 ["format"]
        6 CALL                             R2 2 1
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 0
        9 RETURN                           R1 1

PROTO_26:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["sharedWith"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 DUPCLOSURE                       R3 K1 [PROTO_25]
        6 CAPTURE                          UPVAL U1
        7 NAMECALL                         R1 R1 K2 ["catch"]
        9 CALL                             R1 2 1
       10 RETURN                           R1 1

PROTO_27:
        0 GETUPVAL                         R1 0
        1 GETTABLEN                        R2 R0 1
        2 SETTABLEKS                       R2 R1 K0 ["default"]
        4 GETUPVAL                         R1 0
        5 GETTABLEN                        R2 R0 2
        6 SETTABLEKS                       R2 R1 K1 ["account"]
        8 GETUPVAL                         R1 0
        9 RETURN                           R1 1

PROTO_28:
        0 GETTABLEN                        R1 R0 2
        1 GETTABLEN                        R2 R0 3
        2 GETTABLEKS                       R3 R1 K0 ["experiences"]
        4 NEWTABLE                         R4 0 0
        6 MOVE                             R5 R3
        7 LOADNIL                          R6
        8 LOADNIL                          R7
        9 FORGPREP                         R5
       10 GETTABLEKS                       R10 R9 K1 ["id"]
       12 LOADB                            R11 1
       13 SETTABLE                         R11 R4 R10
       14 FORGLOOP                         R5 2 ; [-5]
       16 NEWTABLE                         R5 0 0
       18 NEWTABLE                         R6 0 0
       20 GETTABLEKS                       R7 R2 K0 ["experiences"]
       22 LOADNIL                          R8
       23 LOADNIL                          R9
       24 FORGPREP                         R7
       25 GETTABLEKS                       R13 R11 K1 ["id"]
       27 GETTABLE                         R12 R4 R13
       28 JUMPIF                           R12 ; [+15]
       29 FASTCALL2                        TABLE_INSERT R5 R11 ; [+5]
       31 MOVE                             R13 R5
       32 MOVE                             R14 R11
       33 GETIMPORT                        R12 K4 [table.insert]
       35 CALL                             R12 2 0
       36 GETTABLEKS                       R13 R11 K1 ["id"]
       38 FASTCALL1                        TOSTRING R13 ; [+2]
       39 GETIMPORT                        R12 K6 [tostring]
       41 CALL                             R12 1 1
       42 LOADB                            R13 1
       43 SETTABLE                         R13 R6 R12
       44 FORGLOOP                         R7 2 ; [-20]
       46 DUPTABLE                         R7 K14 [{"isGroup", "permissionRequests", "supportedPermissions", "experiences", "sharedExperiences", "sharedExperienceIds", "isTruncated", "isSharedTruncated"}]
       47 GETUPVAL                         R8 0
       48 SETTABLEKS                       R8 R7 K7 ["isGroup"]
       50 GETTABLEN                        R8 R0 4
       51 SETTABLEKS                       R8 R7 K8 ["permissionRequests"]
       53 GETTABLEN                        R8 R0 1
       54 SETTABLEKS                       R8 R7 K9 ["supportedPermissions"]
       56 SETTABLEKS                       R3 R7 K0 ["experiences"]
       58 SETTABLEKS                       R5 R7 K10 ["sharedExperiences"]
       60 SETTABLEKS                       R6 R7 K11 ["sharedExperienceIds"]
       62 GETTABLEKS                       R8 R1 K12 ["isTruncated"]
       64 SETTABLEKS                       R8 R7 K12 ["isTruncated"]
       66 GETTABLEKS                       R8 R2 K12 ["isTruncated"]
       68 SETTABLEKS                       R8 R7 K13 ["isSharedTruncated"]
       70 GETUPVAL                         R8 0
       71 JUMPIFNOT                        R8 ; [+1]
       72 RETURN                           R7 1
       73 NEWTABLE                         R8 0 2
       75 GETUPVAL                         R10 1
       76 GETTABLEKS                       R11 R7 K9 ["supportedPermissions"]
       78 GETUPVAL                         R12 2
       79 GETUPVAL                         R13 3
       80 MOVE                             R14 R11
       81 MOVE                             R15 R12
       82 GETTABLEKS                       R16 R10 K15 ["getAcceptedPermissionsForDefault"]
       84 GETTABLEKS                       R17 R10 K16 ["getAllowedHttpDomainsForDefault"]
       86 CALL                             R17 0 1
       87 GETTABLEKS                       R18 R10 K17 ["getSelectedPresetForDefault"]
       89 CALL                             R18 0 -1
       90 CALL                             R13 -1 1
       91 MOVE                             R9 R13
       92 GETUPVAL                         R10 4
       93 GETUPVAL                         R11 1
       94 GETTABLEKS                       R12 R7 K9 ["supportedPermissions"]
       96 CALL                             R10 2 1
       97 SETLIST                          R8 R9 2 [1]
       99 GETUPVAL                         R9 5
      100 GETTABLEKS                       R9 R9 K18 ["all"]
      102 MOVE                             R10 R8
      103 CALL                             R9 1 1
      104 NEWCLOSURE                       R11 P0
      105 CAPTURE                          VAL R7
      106 NAMECALL                         R9 R9 K19 ["andThen"]
      108 CALL                             R9 2 -1
      109 RETURN                           R9 -1

PROTO_29:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["all"]
        3 NEWTABLE                         R5 0 4
        5 GETUPVAL                         R6 1
        6 MOVE                             R7 R0
        7 CALL                             R6 1 1
        8 GETUPVAL                         R7 2
        9 GETTABLEKS                       R7 R7 K1 ["ownedBy"]
       11 MOVE                             R8 R1
       12 CALL                             R7 1 1
       13 JUMPIFNOT                        R2 ; [+6]
       14 GETUPVAL                         R8 3
       15 GETTABLEKS                       R8 R8 K2 ["resolve"]
       17 GETUPVAL                         R9 4
       18 CALL                             R8 1 1
       19 JUMP                             ; [+13]
       20 GETTABLEKS                       R9 R1 K3 ["id"]
       22 GETUPVAL                         R10 2
       23 GETTABLEKS                       R10 R10 K4 ["sharedWith"]
       25 MOVE                             R11 R9
       26 CALL                             R10 1 1
       27 DUPCLOSURE                       R12 K5 [PROTO_25]
       28 CAPTURE                          UPVAL U4
       29 NAMECALL                         R10 R10 K6 ["catch"]
       31 CALL                             R10 2 1
       32 MOVE                             R8 R10
       33 GETUPVAL                         R9 5
       34 MOVE                             R10 R0
       35 CALL                             R9 1 1
       36 SETLIST                          R5 R6 4 [1]
       38 CALL                             R4 1 1
       39 NEWCLOSURE                       R6 P1
       40 CAPTURE                          VAL R2
       41 CAPTURE                          VAL R0
       42 CAPTURE                          VAL R3
       43 CAPTURE                          UPVAL U6
       44 CAPTURE                          UPVAL U7
       45 CAPTURE                          UPVAL U0
       46 NAMECALL                         R4 R4 K7 ["andThen"]
       48 CALL                             R4 2 1
       49 RETURN                           R4 1

PROTO_30:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["presets"]
        3 GETTABLE                         R1 R2 R0
        4 GETUPVAL                         R2 1
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 GETUPVAL                         R9 2
        9 GETTABLEKS                       R9 R9 K1 ["grantedKeys"]
       11 GETTABLE                         R8 R9 R5
       12 JUMPIFEQKB                       R8 TRUE ; [+2]
       14 LOADB                            R7 0 +1
       15 LOADB                            R7 1
       16 GETTABLE                         R9 R1 R5
       17 JUMPIFEQKB                       R9 TRUE ; [+2]
       19 LOADB                            R8 0 +1
       20 LOADB                            R8 1
       21 JUMPIFEQ                         R7 R8 ; [+3]
       23 LOADB                            R7 0
       24 RETURN                           R7 1
       25 FORGLOOP                         R2 1 ; [-18]
       27 LOADB                            R2 1
       28 RETURN                           R2 1

PROTO_31:
        0 GETTABLEKS                       R2 R0 K0 ["default"]
        2 GETTABLEKS                       R3 R0 K1 ["account"]
        4 JUMPIFNOT                        R2 ; [+1]
        5 JUMPIF                           R3 ; [+2]
        6 LOADK                            R4 K2 ["manual"]
        7 RETURN                           R4 1
        8 GETTABLEKS                       R4 R0 K3 ["supportedPermissions"]
       10 GETUPVAL                         R5 0
       11 MOVE                             R6 R4
       12 CALL                             R5 1 1
       13 NEWCLOSURE                       R6 P0
       14 CAPTURE                          VAL R4
       15 CAPTURE                          VAL R5
       16 CAPTURE                          VAL R3
       17 GETTABLEKS                       R7 R2 K4 ["storedPreset"]
       19 JUMPIFNOT                        R7 ; [+34]
       20 GETTABLEKS                       R9 R2 K4 ["storedPreset"]
       22 GETTABLEKS                       R11 R4 K5 ["presets"]
       24 GETTABLE                         R10 R11 R9
       25 MOVE                             R11 R5
       26 LOADNIL                          R12
       27 LOADNIL                          R13
       28 FORGPREP                         R11
       29 GETTABLEKS                       R18 R3 K6 ["grantedKeys"]
       31 GETTABLE                         R17 R18 R14
       32 JUMPIFEQKB                       R17 TRUE ; [+2]
       34 LOADB                            R16 0 +1
       35 LOADB                            R16 1
       36 GETTABLE                         R18 R10 R14
       37 JUMPIFEQKB                       R18 TRUE ; [+2]
       39 LOADB                            R17 0 +1
       40 LOADB                            R17 1
       41 JUMPIFEQ                         R16 R17 ; [+3]
       43 LOADB                            R8 0
       44 JUMP                             ; [+3]
       45 FORGLOOP                         R11 1 ; [-17]
       47 LOADB                            R8 1
       48 JUMPIFNOT                        R8 ; [+3]
       49 GETTABLEKS                       R7 R2 K4 ["storedPreset"]
       51 RETURN                           R7 1
       52 LOADK                            R7 K2 ["manual"]
       53 RETURN                           R7 1
       54 MOVE                             R7 R1
       55 JUMPIFNOT                        R7 ; [+10]
       56 GETTABLEKS                       R9 R4 K7 ["available"]
       58 GETUPVAL                         R10 1
       59 GETTABLEKS                       R10 R10 K8 ["NETWORK_KEY"]
       61 GETTABLE                         R8 R9 R10
       62 JUMPIFNOTEQKNIL                  R8 ; [+2]
       64 LOADB                            R7 0 +1
       65 LOADB                            R7 1
       66 GETIMPORT                        R8 K11 [table.clone]
       68 GETTABLEKS                       R9 R2 K6 ["grantedKeys"]
       70 CALL                             R8 1 1
       71 MOVE                             R9 R5
       72 LOADNIL                          R10
       73 LOADNIL                          R11
       74 FORGPREP                         R9
       75 GETTABLEKS                       R15 R3 K6 ["grantedKeys"]
       77 GETTABLE                         R14 R15 R12
       78 SETTABLE                         R14 R8 R12
       79 FORGLOOP                         R9 1 ; [-5]
       81 GETUPVAL                         R9 2
       82 GETTABLEKS                       R9 R9 K12 ["LEVELS"]
       84 LOADNIL                          R10
       85 LOADNIL                          R11
       86 FORGPREP                         R9
       87 GETTABLEKS                       R15 R4 K5 ["presets"]
       89 GETTABLE                         R14 R15 R13
       90 LOADB                            R15 1
       91 GETTABLEKS                       R16 R4 K7 ["available"]
       93 LOADNIL                          R17
       94 LOADNIL                          R18
       95 FORGPREP                         R16
       96 JUMPIFNOT                        R7 ; [+5]
       97 GETUPVAL                         R21 1
       98 GETTABLEKS                       R21 R21 K8 ["NETWORK_KEY"]
      100 JUMPIFEQ                         R19 R21 ; [+15]
      102 GETTABLE                         R22 R8 R19
      103 JUMPIFEQKB                       R22 TRUE ; [+2]
      105 LOADB                            R21 0 +1
      106 LOADB                            R21 1
      107 GETTABLE                         R23 R14 R19
      108 JUMPIFEQKB                       R23 TRUE ; [+2]
      110 LOADB                            R22 0 +1
      111 LOADB                            R22 1
      112 JUMPIFEQ                         R21 R22 ; [+3]
      114 LOADB                            R15 0
      115 JUMP                             ; [+2]
      116 FORGLOOP                         R16 1 ; [-21]
      118 JUMPIFNOT                        R15 ; [+1]
      119 RETURN                           R13 1
      120 FORGLOOP                         R9 2 ; [-34]
      122 LOADK                            R9 K2 ["manual"]
      123 RETURN                           R9 1

PROTO_32:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["valuesOf"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["supportedPermissions"]
        6 GETTABLEKS                       R2 R2 K2 ["universe"]
        8 MOVE                             R3 R0
        9 CALL                             R1 2 -1
       10 RETURN                           R1 -1

PROTO_33:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 NEWTABLE                         R4 0 0
        5 GETTABLEKS                       R5 R0 K0 ["sharedExperiences"]
        7 LOADNIL                          R6
        8 LOADNIL                          R7
        9 FORGPREP                         R5
       10 GETTABLEKS                       R11 R9 K1 ["id"]
       12 FASTCALL1                        TOSTRING R11 ; [+2]
       13 GETIMPORT                        R10 K3 [tostring]
       15 CALL                             R10 1 1
       16 LOADB                            R11 1
       17 SETTABLE                         R11 R4 R10
       18 FORGLOOP                         R5 2 ; [-9]
       20 NEWTABLE                         R5 0 0
       22 MOVE                             R6 R1
       23 LOADNIL                          R7
       24 LOADNIL                          R8
       25 FORGPREP                         R6
       26 GETTABLEKS                       R11 R10 K4 ["grant"]
       28 JUMPIFNOT                        R11 ; [+15]
       29 GETTABLEKS                       R12 R10 K4 ["grant"]
       31 GETTABLEKS                       R12 R12 K5 ["grantedKeys"]
       33 GETUPVAL                         R13 0
       34 GETTABLEKS                       R13 R13 K6 ["valuesOf"]
       36 GETTABLEKS                       R14 R0 K7 ["supportedPermissions"]
       38 GETTABLEKS                       R14 R14 K8 ["universe"]
       40 MOVE                             R15 R12
       41 CALL                             R13 2 1
       42 MOVE                             R11 R13
       43 SETTABLE                         R11 R5 R9
       44 FORGLOOP                         R6 2 ; [-19]
       46 GETTABLEKS                       R6 R0 K9 ["default"]
       48 JUMPIFNOT                        R6 ; [+3]
       49 GETTABLEKS                       R7 R6 K5 ["grantedKeys"]
       51 JUMP                             ; [+2]
       52 NEWTABLE                         R7 0 0
       54 GETTABLEKS                       R9 R0 K10 ["account"]
       56 JUMPIFNOT                        R9 ; [+5]
       57 GETTABLEKS                       R8 R0 K10 ["account"]
       59 GETTABLEKS                       R8 R8 K5 ["grantedKeys"]
       61 JUMP                             ; [+2]
       62 NEWTABLE                         R8 0 0
       64 DUPTABLE                         R9 K17 [{"capabilities", "account", "assets", "accountOther", "default", "universePerms", "independentIds", "supportedPermissions", "allowPermissionRequests"}]
       65 GETUPVAL                         R10 1
       66 MOVE                             R11 R0
       67 MOVE                             R12 R2
       68 CALL                             R10 2 1
       69 SETTABLEKS                       R10 R9 K11 ["capabilities"]
       71 GETUPVAL                         R10 0
       72 GETTABLEKS                       R10 R10 K6 ["valuesOf"]
       74 GETTABLEKS                       R11 R0 K7 ["supportedPermissions"]
       76 GETTABLEKS                       R11 R11 K10 ["account"]
       78 MOVE                             R12 R8
       79 CALL                             R10 2 1
       80 SETTABLEKS                       R10 R9 K10 ["account"]
       82 GETUPVAL                         R10 0
       83 GETTABLEKS                       R10 R10 K6 ["valuesOf"]
       85 GETTABLEKS                       R11 R0 K7 ["supportedPermissions"]
       87 GETTABLEKS                       R11 R11 K12 ["assets"]
       89 MOVE                             R12 R8
       90 CALL                             R10 2 1
       91 SETTABLEKS                       R10 R9 K12 ["assets"]
       93 GETUPVAL                         R10 0
       94 GETTABLEKS                       R10 R10 K6 ["valuesOf"]
       96 GETTABLEKS                       R11 R0 K7 ["supportedPermissions"]
       98 GETTABLEKS                       R11 R11 K13 ["accountOther"]
      100 MOVE                             R12 R8
      101 CALL                             R10 2 1
      102 SETTABLEKS                       R10 R9 K13 ["accountOther"]
      104 GETUPVAL                         R10 0
      105 GETTABLEKS                       R10 R10 K6 ["valuesOf"]
      107 GETTABLEKS                       R11 R0 K7 ["supportedPermissions"]
      109 GETTABLEKS                       R11 R11 K8 ["universe"]
      111 MOVE                             R12 R7
      112 CALL                             R10 2 1
      113 SETTABLEKS                       R10 R9 K9 ["default"]
      115 SETTABLEKS                       R5 R9 K14 ["universePerms"]
      117 SETTABLEKS                       R4 R9 K15 ["independentIds"]
      119 GETTABLEKS                       R10 R0 K7 ["supportedPermissions"]
      121 SETTABLEKS                       R10 R9 K7 ["supportedPermissions"]
      123 GETTABLEKS                       R10 R0 K18 ["permissionRequests"]
      125 GETTABLEKS                       R10 R10 K19 ["allowed"]
      127 SETTABLEKS                       R10 R9 K16 ["allowPermissionRequests"]
      129 RETURN                           R9 1

PROTO_34:
        0 GETTABLEKS                       R3 R0 K0 ["loadedCreator"]
        2 GETTABLEKS                       R4 R0 K1 ["draft"]
        4 GETIMPORT                        R5 K4 [table.clone]
        6 GETTABLEKS                       R6 R0 K5 ["experiencePermsLoaded"]
        8 CALL                             R5 1 1
        9 MOVE                             R6 R1
       10 LOADNIL                          R7
       11 LOADNIL                          R8
       12 FORGPREP                         R6
       13 SETTABLE                         R10 R5 R9
       14 FORGLOOP                         R6 2 ; [-2]
       16 GETUPVAL                         R6 0
       17 MOVE                             R7 R3
       18 MOVE                             R8 R5
       19 MOVE                             R9 R2
       20 CALL                             R6 3 1
       21 GETIMPORT                        R7 K4 [table.clone]
       23 MOVE                             R8 R4
       24 CALL                             R7 1 1
       25 GETIMPORT                        R8 K4 [table.clone]
       27 GETTABLEKS                       R9 R4 K6 ["universePerms"]
       29 CALL                             R8 1 1
       30 SETTABLEKS                       R8 R7 K6 ["universePerms"]
       32 MOVE                             R8 R1
       33 LOADNIL                          R9
       34 LOADNIL                          R10
       35 FORGPREP                         R8
       36 GETTABLEKS                       R13 R12 K7 ["grant"]
       38 JUMPIFNOT                        R13 ; [+11]
       39 GETTABLEKS                       R14 R7 K6 ["universePerms"]
       41 GETTABLE                         R13 R14 R11
       42 JUMPIFNOTEQKNIL                  R13 ; [+7]
       44 GETTABLEKS                       R13 R7 K6 ["universePerms"]
       46 GETTABLEKS                       R15 R6 K6 ["universePerms"]
       48 GETTABLE                         R14 R15 R11
       49 SETTABLE                         R14 R13 R11
       50 FORGLOOP                         R8 2 ; [-15]
       52 GETIMPORT                        R8 K4 [table.clone]
       54 MOVE                             R9 R0
       55 CALL                             R8 1 1
       56 SETTABLEKS                       R5 R8 K5 ["experiencePermsLoaded"]
       58 SETTABLEKS                       R6 R8 K8 ["baseline"]
       60 SETTABLEKS                       R7 R8 K1 ["draft"]
       62 RETURN                           R8 1

PROTO_35:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K3 ["allowed"]
        7 SETTABLEKS                       R2 R1 K4 ["allowPermissionRequests"]
        9 RETURN                           R1 1

PROTO_36:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 GETTABLEKS                       R3 R0 K3 ["loadedCreator"]
        4 CALL                             R2 1 1
        5 SETTABLEKS                       R1 R2 K4 ["permissionRequests"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          VAL R1
        9 GETIMPORT                        R4 K2 [table.clone]
       11 MOVE                             R5 R0
       12 CALL                             R4 1 1
       13 SETTABLEKS                       R2 R4 K3 ["loadedCreator"]
       15 GETTABLEKS                       R6 R0 K5 ["baseline"]
       17 GETIMPORT                        R7 K2 [table.clone]
       19 MOVE                             R8 R6
       20 CALL                             R7 1 1
       21 MOVE                             R5 R7
       22 GETTABLEKS                       R7 R1 K6 ["allowed"]
       24 SETTABLEKS                       R7 R5 K7 ["allowPermissionRequests"]
       26 SETTABLEKS                       R5 R4 K5 ["baseline"]
       28 GETTABLEKS                       R6 R0 K8 ["draft"]
       30 GETIMPORT                        R7 K2 [table.clone]
       32 MOVE                             R8 R6
       33 CALL                             R7 1 1
       34 MOVE                             R5 R7
       35 GETTABLEKS                       R7 R1 K6 ["allowed"]
       37 SETTABLEKS                       R7 R5 K7 ["allowPermissionRequests"]
       39 SETTABLEKS                       R5 R4 K8 ["draft"]
       41 RETURN                           R4 1

PROTO_37:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 GETTABLEKS                       R4 R4 K0 ["valuesOf"]
        4 MOVE                             R5 R0
        5 MOVE                             R6 R2
        6 CALL                             R4 2 1
        7 GETUPVAL                         R5 1
        8 GETTABLEKS                       R5 R5 K0 ["valuesOf"]
       10 MOVE                             R6 R1
       11 MOVE                             R7 R2
       12 CALL                             R5 2 -1
       13 CALL                             R3 -1 -1
       14 RETURN                           R3 -1

PROTO_38:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R0
        2 JUMPIFEQKB                       R3 TRUE ; [+2]
        4 LOADB                            R2 0 +1
        5 LOADB                            R2 1
        6 GETUPVAL                         R5 1
        7 GETTABLEKS                       R5 R5 K0 ["grantedKeys"]
        9 GETTABLE                         R4 R5 R0
       10 JUMPIFEQKB                       R4 TRUE ; [+2]
       12 LOADB                            R3 0 +1
       13 LOADB                            R3 1
       14 JUMPIFNOTEQ                      R2 R3 ; [+2]
       16 LOADB                            R1 0 +1
       17 LOADB                            R1 1
       18 RETURN                           R1 1

PROTO_39:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["preset"]
        3 MOVE                             R4 R2
        4 CALL                             R3 1 1
        5 GETTABLEKS                       R4 R0 K1 ["account"]
        7 JUMPIFNOT                        R3 ; [+7]
        8 JUMPIFNOT                        R4 ; [+6]
        9 GETTABLEKS                       R5 R2 K2 ["capabilities"]
       11 GETTABLEKS                       R6 R1 K2 ["capabilities"]
       13 JUMPIFNOTEQ                      R5 R6 ; [+3]
       15 LOADB                            R5 0
       16 RETURN                           R5 1
       17 GETTABLEKS                       R5 R0 K3 ["supportedPermissions"]
       19 GETTABLEKS                       R7 R5 K4 ["presets"]
       21 GETTABLE                         R6 R7 R3
       22 NEWCLOSURE                       R7 P0
       23 CAPTURE                          VAL R6
       24 CAPTURE                          VAL R4
       25 NEWTABLE                         R8 0 3
       27 GETTABLEKS                       R11 R5 K1 ["account"]
       29 GETTABLEKS                       R12 R5 K5 ["assets"]
       31 GETTABLEKS                       R13 R5 K6 ["accountOther"]
       33 SETLIST                          R8 R11 3 [1]
       35 LOADNIL                          R9
       36 LOADNIL                          R10
       37 FORGPREP                         R8
       38 MOVE                             R13 R12
       39 LOADNIL                          R14
       40 LOADNIL                          R15
       41 FORGPREP                         R13
       42 GETUPVAL                         R18 1
       43 GETTABLEKS                       R18 R18 K7 ["isAvailable"]
       45 MOVE                             R19 R17
       46 GETTABLEKS                       R20 R5 K8 ["available"]
       48 CALL                             R18 2 1
       49 JUMPIFNOT                        R18 ; [+27]
       50 GETUPVAL                         R18 1
       51 GETTABLEKS                       R18 R18 K9 ["rowKeys"]
       53 MOVE                             R19 R17
       54 CALL                             R18 1 3
       55 FORGPREP                         R18
       56 GETTABLE                         R25 R6 R22
       57 JUMPIFEQKB                       R25 TRUE ; [+2]
       59 LOADB                            R24 0 +1
       60 LOADB                            R24 1
       61 GETTABLEKS                       R27 R4 K10 ["grantedKeys"]
       63 GETTABLE                         R26 R27 R22
       64 JUMPIFEQKB                       R26 TRUE ; [+2]
       66 LOADB                            R25 0 +1
       67 LOADB                            R25 1
       68 JUMPIFNOTEQ                      R24 R25 ; [+2]
       70 LOADB                            R23 0 +1
       71 LOADB                            R23 1
       72 JUMPIFNOT                        R23 ; [+2]
       73 LOADB                            R23 1
       74 RETURN                           R23 1
       75 FORGLOOP                         R18 2 ; [-20]
       77 FORGLOOP                         R13 2 ; [-36]
       79 FORGLOOP                         R8 2 ; [-42]
       81 GETTABLEKS                       R8 R5 K11 ["accountLevelKeys"]
       83 LOADNIL                          R9
       84 LOADNIL                          R10
       85 FORGPREP                         R8
       86 GETTABLE                         R15 R6 R11
       87 JUMPIFEQKB                       R15 TRUE ; [+2]
       89 LOADB                            R14 0 +1
       90 LOADB                            R14 1
       91 GETTABLEKS                       R17 R4 K10 ["grantedKeys"]
       93 GETTABLE                         R16 R17 R11
       94 JUMPIFEQKB                       R16 TRUE ; [+2]
       96 LOADB                            R15 0 +1
       97 LOADB                            R15 1
       98 JUMPIFNOTEQ                      R14 R15 ; [+2]
      100 LOADB                            R13 0 +1
      101 LOADB                            R13 1
      102 JUMPIFNOT                        R13 ; [+2]
      103 LOADB                            R13 1
      104 RETURN                           R13 1
      105 FORGLOOP                         R8 1 ; [-20]
      107 LOADB                            R8 0
      108 RETURN                           R8 1

PROTO_40:
        0 GETTABLEKS                       R4 R0 K0 ["isGroup"]
        2 NOT                              R3 R4
        3 JUMPIFNOT                        R3 ; [+65]
        4 GETUPVAL                         R5 0
        5 GETTABLEKS                       R5 R5 K1 ["ACCOUNT"]
        7 GETUPVAL                         R6 1
        8 GETUPVAL                         R7 0
        9 GETTABLEKS                       R7 R7 K2 ["valuesOf"]
       11 MOVE                             R8 R2
       12 MOVE                             R9 R5
       13 CALL                             R7 2 1
       14 GETUPVAL                         R8 0
       15 GETTABLEKS                       R8 R8 K2 ["valuesOf"]
       17 MOVE                             R9 R1
       18 MOVE                             R10 R5
       19 CALL                             R8 2 -1
       20 CALL                             R6 -1 1
       21 MOVE                             R4 R6
       22 NOT                              R3 R4
       23 JUMPIF                           R3 ; [+45]
       24 GETUPVAL                         R5 0
       25 GETTABLEKS                       R5 R5 K3 ["ASSETS"]
       27 GETUPVAL                         R6 1
       28 GETUPVAL                         R7 0
       29 GETTABLEKS                       R7 R7 K2 ["valuesOf"]
       31 MOVE                             R8 R2
       32 MOVE                             R9 R5
       33 CALL                             R7 2 1
       34 GETUPVAL                         R8 0
       35 GETTABLEKS                       R8 R8 K2 ["valuesOf"]
       37 MOVE                             R9 R1
       38 MOVE                             R10 R5
       39 CALL                             R8 2 -1
       40 CALL                             R6 -1 1
       41 MOVE                             R4 R6
       42 NOT                              R3 R4
       43 JUMPIF                           R3 ; [+25]
       44 GETUPVAL                         R5 0
       45 GETTABLEKS                       R5 R5 K4 ["ACCOUNT_OTHER"]
       47 GETUPVAL                         R6 1
       48 GETUPVAL                         R7 0
       49 GETTABLEKS                       R7 R7 K2 ["valuesOf"]
       51 MOVE                             R8 R2
       52 MOVE                             R9 R5
       53 CALL                             R7 2 1
       54 GETUPVAL                         R8 0
       55 GETTABLEKS                       R8 R8 K2 ["valuesOf"]
       57 MOVE                             R9 R1
       58 MOVE                             R10 R5
       59 CALL                             R8 2 -1
       60 CALL                             R6 -1 1
       61 MOVE                             R4 R6
       62 NOT                              R3 R4
       63 JUMPIF                           R3 ; [+5]
       64 GETUPVAL                         R3 2
       65 MOVE                             R4 R0
       66 MOVE                             R5 R1
       67 MOVE                             R6 R2
       68 CALL                             R3 3 1
       69 RETURN                           R3 1

PROTO_41:
        0 GETTABLEKS                       R3 R0 K0 ["isGroup"]
        2 JUMPIFNOT                        R3 ; [+2]
        3 LOADB                            R3 0
        4 RETURN                           R3 1
        5 LOADB                            R3 1
        6 GETTABLEKS                       R4 R2 K1 ["capabilities"]
        8 GETTABLEKS                       R5 R1 K1 ["capabilities"]
       10 JUMPIFNOTEQ                      R4 R5 ; [+20]
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K2 ["DEFAULT"]
       15 GETUPVAL                         R6 1
       16 GETUPVAL                         R7 0
       17 GETTABLEKS                       R7 R7 K3 ["valuesOf"]
       19 MOVE                             R8 R2
       20 MOVE                             R9 R5
       21 CALL                             R7 2 1
       22 GETUPVAL                         R8 0
       23 GETTABLEKS                       R8 R8 K3 ["valuesOf"]
       25 MOVE                             R9 R1
       26 MOVE                             R10 R5
       27 CALL                             R8 2 -1
       28 CALL                             R6 -1 1
       29 MOVE                             R4 R6
       30 NOT                              R3 R4
       31 RETURN                           R3 1

PROTO_42:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+4]
        3 GETTABLEKS                       R2 R1 K0 ["status"]
        5 JUMPIFEQKS                       R2 K1 ["ready"] ; [+14]
        7 GETUPVAL                         R3 1
        8 GETTABLE                         R2 R3 R0
        9 JUMPIF                           R2 ; [+10]
       10 GETUPVAL                         R2 1
       11 LOADB                            R3 1
       12 SETTABLE                         R3 R2 R0
       13 GETUPVAL                         R3 2
       14 FASTCALL2                        TABLE_INSERT R3 R0 ; [+4]
       16 MOVE                             R4 R0
       17 GETIMPORT                        R2 K4 [table.insert]
       19 CALL                             R2 2 0
       20 RETURN                           R0 0

PROTO_43:
        0 NEWTABLE                         R2 0 0
        2 NEWTABLE                         R3 0 0
        4 NEWCLOSURE                       R4 P0
        5 CAPTURE                          VAL R0
        6 CAPTURE                          VAL R3
        7 CAPTURE                          VAL R2
        8 GETTABLEKS                       R5 R1 K0 ["universePerms"]
       10 LOADNIL                          R6
       11 LOADNIL                          R7
       12 FORGPREP                         R5
       13 GETTABLE                         R10 R0 R8
       14 JUMPIFNOT                        R10 ; [+4]
       15 GETTABLEKS                       R11 R10 K1 ["status"]
       17 JUMPIFEQKS                       R11 K2 ["ready"] ; [+12]
       19 GETTABLE                         R11 R3 R8
       20 JUMPIF                           R11 ; [+9]
       21 LOADB                            R11 1
       22 SETTABLE                         R11 R3 R8
       23 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       25 MOVE                             R12 R2
       26 MOVE                             R13 R8
       27 GETIMPORT                        R11 K5 [table.insert]
       29 CALL                             R11 2 0
       30 FORGLOOP                         R5 1 ; [-18]
       32 GETIMPORT                        R5 K7 [table.sort]
       34 MOVE                             R6 R2
       35 CALL                             R5 1 0
       36 RETURN                           R2 1

PROTO_44:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["sameGrant"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 GETUPVAL                         R5 1
        6 GETTABLEKS                       R5 R5 K1 ["available"]
        8 GETUPVAL                         R6 2
        9 CALL                             R2 4 -1
       10 RETURN                           R2 -1

PROTO_45:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["valuesOf"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 -1
        6 RETURN                           R2 -1

PROTO_46:
        0 GETIMPORT                        R3 K2 [table.clone]
        2 MOVE                             R4 R2
        3 CALL                             R3 1 1
        4 GETUPVAL                         R4 0
        5 JUMPIFNOT                        R4 ; [+8]
        6 GETUPVAL                         R4 0
        7 LOADNIL                          R5
        8 LOADNIL                          R6
        9 FORGPREP                         R4
       10 LOADNIL                          R9
       11 SETTABLE                         R9 R3 R7
       12 FORGLOOP                         R4 1 ; [-3]
       14 NEWTABLE                         R4 0 1
       16 DUPTABLE                         R5 K6 [{"items", "values", "baseline"}]
       17 GETUPVAL                         R6 1
       18 GETTABLEKS                       R6 R6 K7 ["universe"]
       20 SETTABLEKS                       R6 R5 K3 ["items"]
       22 SETTABLEKS                       R0 R5 K4 ["values"]
       24 SETTABLEKS                       R1 R5 K5 ["baseline"]
       26 SETLIST                          R4 R5 1 [1]
       28 GETUPVAL                         R5 2
       29 GETTABLEKS                       R5 R5 K8 ["grantKeys"]
       31 MOVE                             R6 R4
       32 MOVE                             R7 R3
       33 GETUPVAL                         R8 1
       34 GETTABLEKS                       R8 R8 K9 ["available"]
       36 GETUPVAL                         R9 3
       37 CALL                             R5 4 -1
       38 RETURN                           R5 -1

PROTO_47:
        0 GETTABLEKS                       R5 R0 K0 ["supportedPermissions"]
        2 GETUPVAL                         R6 0
        3 GETTABLEKS                       R6 R6 K1 ["preset"]
        5 MOVE                             R7 R3
        6 CALL                             R6 1 1
        7 NEWCLOSURE                       R7 P0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          VAL R5
       10 CAPTURE                          VAL R4
       11 DUPCLOSURE                       R8 K2 [PROTO_45]
       12 CAPTURE                          UPVAL U0
       13 GETTABLEKS                       R10 R0 K3 ["isGroup"]
       15 JUMPIFNOT                        R10 ; [+3]
       16 NEWTABLE                         R9 0 0
       18 JUMP                             ; [+91]
       19 NEWTABLE                         R9 0 3
       21 DUPTABLE                         R10 K7 [{"items", "values", "baseline"}]
       22 GETTABLEKS                       R11 R5 K8 ["account"]
       24 SETTABLEKS                       R11 R10 K4 ["items"]
       26 GETUPVAL                         R12 0
       27 GETTABLEKS                       R12 R12 K9 ["ACCOUNT"]
       29 GETUPVAL                         R13 0
       30 GETTABLEKS                       R13 R13 K10 ["valuesOf"]
       32 MOVE                             R14 R3
       33 MOVE                             R15 R12
       34 CALL                             R13 2 1
       35 MOVE                             R11 R13
       36 SETTABLEKS                       R11 R10 K5 ["values"]
       38 GETUPVAL                         R12 0
       39 GETTABLEKS                       R12 R12 K9 ["ACCOUNT"]
       41 GETUPVAL                         R13 0
       42 GETTABLEKS                       R13 R13 K10 ["valuesOf"]
       44 MOVE                             R14 R2
       45 MOVE                             R15 R12
       46 CALL                             R13 2 1
       47 MOVE                             R11 R13
       48 SETTABLEKS                       R11 R10 K6 ["baseline"]
       50 DUPTABLE                         R11 K7 [{"items", "values", "baseline"}]
       51 GETTABLEKS                       R12 R5 K11 ["assets"]
       53 SETTABLEKS                       R12 R11 K4 ["items"]
       55 GETUPVAL                         R13 0
       56 GETTABLEKS                       R13 R13 K12 ["ASSETS"]
       58 GETUPVAL                         R14 0
       59 GETTABLEKS                       R14 R14 K10 ["valuesOf"]
       61 MOVE                             R15 R3
       62 MOVE                             R16 R13
       63 CALL                             R14 2 1
       64 MOVE                             R12 R14
       65 SETTABLEKS                       R12 R11 K5 ["values"]
       67 GETUPVAL                         R13 0
       68 GETTABLEKS                       R13 R13 K12 ["ASSETS"]
       70 GETUPVAL                         R14 0
       71 GETTABLEKS                       R14 R14 K10 ["valuesOf"]
       73 MOVE                             R15 R2
       74 MOVE                             R16 R13
       75 CALL                             R14 2 1
       76 MOVE                             R12 R14
       77 SETTABLEKS                       R12 R11 K6 ["baseline"]
       79 DUPTABLE                         R12 K7 [{"items", "values", "baseline"}]
       80 GETTABLEKS                       R13 R5 K13 ["accountOther"]
       82 SETTABLEKS                       R13 R12 K4 ["items"]
       84 GETUPVAL                         R14 0
       85 GETTABLEKS                       R14 R14 K14 ["ACCOUNT_OTHER"]
       87 GETUPVAL                         R15 0
       88 GETTABLEKS                       R15 R15 K10 ["valuesOf"]
       90 MOVE                             R16 R3
       91 MOVE                             R17 R14
       92 CALL                             R15 2 1
       93 MOVE                             R13 R15
       94 SETTABLEKS                       R13 R12 K5 ["values"]
       96 GETUPVAL                         R14 0
       97 GETTABLEKS                       R14 R14 K14 ["ACCOUNT_OTHER"]
       99 GETUPVAL                         R15 0
      100 GETTABLEKS                       R15 R15 K10 ["valuesOf"]
      102 MOVE                             R16 R2
      103 MOVE                             R17 R14
      104 CALL                             R15 2 1
      105 MOVE                             R13 R15
      106 SETTABLEKS                       R13 R12 K6 ["baseline"]
      108 SETLIST                          R9 R10 3 [1]
      110 GETTABLEKS                       R10 R0 K15 ["default"]
      112 GETTABLEKS                       R11 R0 K8 ["account"]
      114 JUMPIFNOT                        R11 ; [+4]
      115 GETUPVAL                         R12 2
      116 MOVE                             R13 R5
      117 CALL                             R12 1 1
      118 JUMP                             ; [+1]
      119 LOADNIL                          R12
      120 LOADB                            R13 0
      121 JUMPIFEQKNIL                     R10 ; [+32]
      123 GETTABLEKS                       R14 R0 K3 ["isGroup"]
      125 JUMPIFNOT                        R14 ; [+2]
      126 LOADB                            R13 0
      127 JUMP                             ; [+26]
      128 LOADB                            R13 1
      129 GETTABLEKS                       R14 R3 K16 ["capabilities"]
      131 GETTABLEKS                       R15 R2 K16 ["capabilities"]
      133 JUMPIFNOTEQ                      R14 R15 ; [+20]
      135 GETUPVAL                         R15 0
      136 GETTABLEKS                       R15 R15 K17 ["DEFAULT"]
      138 GETUPVAL                         R16 3
      139 GETUPVAL                         R17 0
      140 GETTABLEKS                       R17 R17 K10 ["valuesOf"]
      142 MOVE                             R18 R3
      143 MOVE                             R19 R15
      144 CALL                             R17 2 1
      145 GETUPVAL                         R18 0
      146 GETTABLEKS                       R18 R18 K10 ["valuesOf"]
      148 MOVE                             R19 R2
      149 MOVE                             R20 R15
      150 CALL                             R18 2 -1
      151 CALL                             R16 -1 1
      152 MOVE                             R14 R16
      153 NOT                              R13 R14
      154 LOADNIL                          R14
      155 JUMPIFNOT                        R13 ; [+26]
      156 JUMPIFNOT                        R6 ; [+25]
      157 JUMPIFNOT                        R12 ; [+24]
      158 GETTABLEKS                       R16 R5 K18 ["presets"]
      160 GETTABLE                         R15 R16 R6
      161 NEWTABLE                         R16 0 0
      163 MOVE                             R17 R15
      164 LOADNIL                          R18
      165 LOADNIL                          R19
      166 FORGPREP                         R17
      167 GETTABLE                         R22 R12 R20
      168 JUMPIF                           R22 ; [+2]
      169 LOADB                            R22 1
      170 SETTABLE                         R22 R16 R20
      171 FORGLOOP                         R17 1 ; [-5]
      173 GETUPVAL                         R17 1
      174 GETTABLEKS                       R17 R17 K19 ["presetKeys"]
      176 MOVE                             R18 R16
      177 GETTABLEKS                       R19 R5 K20 ["available"]
      179 MOVE                             R20 R4
      180 CALL                             R17 3 1
      181 MOVE                             R14 R17
      182 NEWCLOSURE                       R15 P2
      183 CAPTURE                          VAL R12
      184 CAPTURE                          VAL R5
      185 CAPTURE                          UPVAL U1
      186 CAPTURE                          VAL R4
      187 DUPTABLE                         R16 K23 [{"writes", "resets"}]
      188 NEWTABLE                         R17 0 0
      190 SETTABLEKS                       R17 R16 K21 ["writes"]
      192 NEWTABLE                         R17 0 0
      194 SETTABLEKS                       R17 R16 K22 ["resets"]
      196 JUMPIFNOT                        R11 ; [+61]
      197 JUMPIFNOT                        R12 ; [+60]
      198 GETUPVAL                         R17 4
      199 MOVE                             R18 R0
      200 MOVE                             R19 R2
      201 MOVE                             R20 R3
      202 CALL                             R17 3 1
      203 JUMPIFNOT                        R17 ; [+54]
      204 LOADNIL                          R17
      205 JUMPIFNOT                        R6 ; [+21]
      206 NEWTABLE                         R18 0 0
      208 GETTABLEKS                       R22 R5 K18 ["presets"]
      210 GETTABLE                         R19 R22 R6
      211 LOADNIL                          R20
      212 LOADNIL                          R21
      213 FORGPREP                         R19
      214 GETTABLE                         R24 R12 R22
      215 JUMPIFNOT                        R24 ; [+2]
      216 LOADB                            R24 1
      217 SETTABLE                         R24 R18 R22
      218 FORGLOOP                         R19 1 ; [-5]
      220 GETUPVAL                         R19 1
      221 GETTABLEKS                       R19 R19 K24 ["sorted"]
      223 MOVE                             R20 R18
      224 CALL                             R19 1 1
      225 MOVE                             R17 R19
      226 JUMP                             ; [+11]
      227 GETUPVAL                         R18 1
      228 GETTABLEKS                       R18 R18 K25 ["grantKeys"]
      230 MOVE                             R19 R9
      231 GETTABLEKS                       R20 R11 K26 ["grantedKeys"]
      233 GETTABLEKS                       R21 R5 K20 ["available"]
      235 LOADB                            R22 0
      236 CALL                             R18 4 1
      237 MOVE                             R17 R18
      238 GETUPVAL                         R18 1
      239 GETTABLEKS                       R18 R18 K27 ["sameGrant"]
      241 MOVE                             R19 R17
      242 GETTABLEKS                       R20 R11 K26 ["grantedKeys"]
      244 GETTABLEKS                       R21 R5 K20 ["available"]
      246 LOADB                            R22 0
      247 CALL                             R18 4 1
      248 JUMPIF                           R18 ; [+9]
      249 DUPTABLE                         R18 K30 [{"keys", "domains"}]
      250 SETTABLEKS                       R17 R18 K28 ["keys"]
      252 NEWTABLE                         R19 0 0
      254 SETTABLEKS                       R19 R18 K29 ["domains"]
      256 SETTABLEKS                       R18 R16 K8 ["account"]
      258 GETUPVAL                         R18 0
      259 GETTABLEKS                       R18 R18 K17 ["DEFAULT"]
      261 GETUPVAL                         R19 0
      262 GETTABLEKS                       R19 R19 K10 ["valuesOf"]
      264 MOVE                             R20 R2
      265 MOVE                             R21 R18
      266 CALL                             R19 2 1
      267 MOVE                             R17 R19
      268 JUMPIFNOT                        R10 ; [+32]
      269 JUMPIFNOT                        R13 ; [+31]
      270 MOVE                             R18 R14
      271 JUMPIF                           R18 ; [+7]
      272 MOVE                             R18 R15
      273 GETTABLEKS                       R19 R3 K15 ["default"]
      275 MOVE                             R20 R17
      276 GETTABLEKS                       R21 R10 K26 ["grantedKeys"]
      278 CALL                             R18 3 1
      279 GETTABLEKS                       R20 R10 K26 ["grantedKeys"]
      281 GETUPVAL                         R21 1
      282 GETTABLEKS                       R21 R21 K27 ["sameGrant"]
      284 MOVE                             R22 R18
      285 MOVE                             R23 R20
      286 GETTABLEKS                       R24 R5 K20 ["available"]
      288 MOVE                             R25 R4
      289 CALL                             R21 4 1
      290 MOVE                             R19 R21
      291 JUMPIF                           R19 ; [+9]
      292 DUPTABLE                         R19 K30 [{"keys", "domains"}]
      293 SETTABLEKS                       R18 R19 K28 ["keys"]
      295 GETTABLEKS                       R20 R10 K29 ["domains"]
      297 SETTABLEKS                       R20 R19 K29 ["domains"]
      299 SETTABLEKS                       R19 R16 K15 ["default"]
      301 GETTABLEKS                       R18 R0 K31 ["experiences"]
      303 LOADNIL                          R19
      304 LOADNIL                          R20
      305 FORGPREP                         R18
      306 GETTABLEKS                       R24 R22 K32 ["id"]
      308 FASTCALL1                        TOSTRING R24 ; [+2]
      309 GETIMPORT                        R23 K34 [tostring]
      311 CALL                             R23 1 1
      312 GETTABLE                         R24 R1 R23
      313 JUMPIFNOT                        R24 ; [+85]
      314 GETTABLEKS                       R25 R24 K35 ["status"]
      316 JUMPIFNOTEQKS                    R25 K36 ["ready"] ; [+82]
      318 GETTABLEKS                       R25 R24 K37 ["canManage"]
      320 JUMPIFNOT                        R25 ; [+78]
      321 GETTABLEKS                       R25 R24 K38 ["grant"]
      323 GETTABLEKS                       R27 R3 K39 ["universePerms"]
      325 GETTABLE                         R26 R27 R23
      326 JUMPIFNOT                        R26 ; [+62]
      327 JUMPIFNOT                        R25 ; [+7]
      328 GETUPVAL                         R27 3
      329 MOVE                             R28 R26
      330 GETTABLEKS                       R30 R2 K39 ["universePerms"]
      332 GETTABLE                         R29 R30 R23
      333 CALL                             R27 2 1
      334 JUMPIF                           R27 ; [+64]
      335 OR                               R27 R25 R10
      336 JUMPIFNOT                        R25 ; [+4]
      337 GETTABLEKS                       R29 R2 K39 ["universePerms"]
      339 GETTABLE                         R28 R29 R23
      340 JUMP                             ; [+1]
      341 MOVE                             R28 R17
      342 MOVE                             R29 R15
      343 MOVE                             R30 R26
      344 MOVE                             R31 R28
      345 JUMPIFNOT                        R27 ; [+3]
      346 GETTABLEKS                       R32 R27 K26 ["grantedKeys"]
      348 JUMP                             ; [+2]
      349 NEWTABLE                         R32 0 0
      351 CALL                             R29 3 1
      352 JUMPIFNOT                        R25 ; [+13]
      353 GETTABLEKS                       R31 R25 K26 ["grantedKeys"]
      355 GETUPVAL                         R32 1
      356 GETTABLEKS                       R32 R32 K27 ["sameGrant"]
      358 MOVE                             R33 R29
      359 MOVE                             R34 R31
      360 GETTABLEKS                       R35 R5 K20 ["available"]
      362 MOVE                             R36 R4
      363 CALL                             R32 4 1
      364 MOVE                             R30 R32
      365 JUMPIF                           R30 ; [+33]
      366 GETTABLEKS                       R31 R16 K21 ["writes"]
      368 DUPTABLE                         R32 K41 [{"universeId", "keys", "domains"}]
      369 GETTABLEKS                       R33 R22 K32 ["id"]
      371 SETTABLEKS                       R33 R32 K40 ["universeId"]
      373 SETTABLEKS                       R29 R32 K28 ["keys"]
      375 JUMPIFNOT                        R27 ; [+3]
      376 GETTABLEKS                       R33 R27 K29 ["domains"]
      378 JUMP                             ; [+2]
      379 NEWTABLE                         R33 0 0
      381 SETTABLEKS                       R33 R32 K29 ["domains"]
      383 FASTCALL2                        TABLE_INSERT R31 R32 ; [+3]
      385 GETIMPORT                        R30 K44 [table.insert]
      387 CALL                             R30 2 0
      388 JUMP                             ; [+10]
      389 JUMPIFNOT                        R25 ; [+9]
      390 GETTABLEKS                       R28 R16 K22 ["resets"]
      392 GETTABLEKS                       R29 R22 K32 ["id"]
      394 FASTCALL2                        TABLE_INSERT R28 R29 ; [+3]
      396 GETIMPORT                        R27 K44 [table.insert]
      398 CALL                             R27 2 0
      399 FORGLOOP                         R18 2 ; [-94]
      401 GETUPVAL                         R18 0
      402 GETTABLEKS                       R18 R18 K45 ["presetValues"]
      404 MOVE                             R19 R5
      405 GETTABLEKS                       R20 R5 K46 ["universe"]
      407 LOADK                            R21 K47 ["none"]
      408 CALL                             R18 3 1
      409 GETTABLEKS                       R19 R0 K48 ["sharedExperiences"]
      411 LOADNIL                          R20
      412 LOADNIL                          R21
      413 FORGPREP                         R19
      414 GETTABLEKS                       R25 R23 K32 ["id"]
      416 FASTCALL1                        TOSTRING R25 ; [+2]
      417 GETIMPORT                        R24 K34 [tostring]
      419 CALL                             R24 1 1
      420 GETTABLE                         R25 R1 R24
      421 JUMPIFNOT                        R25 ; [+74]
      422 GETTABLEKS                       R26 R25 K35 ["status"]
      424 JUMPIFNOTEQKS                    R26 K36 ["ready"] ; [+71]
      426 GETTABLEKS                       R26 R25 K37 ["canManage"]
      428 JUMPIFNOT                        R26 ; [+67]
      429 GETTABLEKS                       R27 R3 K39 ["universePerms"]
      431 GETTABLE                         R26 R27 R24
      432 GETTABLEKS                       R29 R2 K39 ["universePerms"]
      434 GETTABLE                         R28 R29 R24
      435 OR                               R27 R28 R18
      436 JUMPIFNOT                        R26 ; [+59]
      437 GETUPVAL                         R28 3
      438 MOVE                             R29 R26
      439 MOVE                             R30 R27
      440 CALL                             R28 2 1
      441 JUMPIF                           R28 ; [+54]
      442 GETTABLEKS                       R28 R25 K38 ["grant"]
      444 JUMPIFNOT                        R28 ; [+3]
      445 GETTABLEKS                       R29 R28 K26 ["grantedKeys"]
      447 JUMP                             ; [+2]
      448 NEWTABLE                         R29 0 0
      450 MOVE                             R30 R15
      451 MOVE                             R31 R26
      452 MOVE                             R32 R27
      453 MOVE                             R33 R29
      454 CALL                             R30 3 1
      455 JUMPIFNOT                        R28 ; [+11]
      456 GETUPVAL                         R32 1
      457 GETTABLEKS                       R32 R32 K27 ["sameGrant"]
      459 MOVE                             R33 R30
      460 MOVE                             R34 R29
      461 GETTABLEKS                       R35 R5 K20 ["available"]
      463 MOVE                             R36 R4
      464 CALL                             R32 4 1
      465 NOT                              R31 R32
      466 JUMP                             ; [+6]
      467 LENGTH                           R32 R30
      468 LOADN                            R33 0
      469 JUMPIFLT                         R33 R32 ; [+2]
      471 LOADB                            R31 0 +1
      472 LOADB                            R31 1
      473 JUMPIFNOT                        R31 ; [+22]
      474 GETTABLEKS                       R33 R16 K21 ["writes"]
      476 DUPTABLE                         R34 K41 [{"universeId", "keys", "domains"}]
      477 GETTABLEKS                       R35 R23 K32 ["id"]
      479 SETTABLEKS                       R35 R34 K40 ["universeId"]
      481 SETTABLEKS                       R30 R34 K28 ["keys"]
      483 JUMPIFNOT                        R28 ; [+3]
      484 GETTABLEKS                       R35 R28 K29 ["domains"]
      486 JUMP                             ; [+2]
      487 NEWTABLE                         R35 0 0
      489 SETTABLEKS                       R35 R34 K29 ["domains"]
      491 FASTCALL2                        TABLE_INSERT R33 R34 ; [+3]
      493 GETIMPORT                        R32 K44 [table.insert]
      495 CALL                             R32 2 0
      496 FORGLOOP                         R19 2 ; [-83]
      498 GETTABLEKS                       R19 R3 K49 ["allowPermissionRequests"]
      500 GETTABLEKS                       R20 R2 K49 ["allowPermissionRequests"]
      502 JUMPIFEQ                         R19 R20 ; [+5]
      504 GETTABLEKS                       R19 R3 K49 ["allowPermissionRequests"]
      506 SETTABLEKS                       R19 R16 K49 ["allowPermissionRequests"]
      508 RETURN                           R16 1

PROTO_48:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["writes"]
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 GETTABLEKS                       R10 R6 K1 ["universeId"]
        9 FASTCALL1                        TOSTRING R10 ; [+2]
       10 GETIMPORT                        R9 K3 [tostring]
       12 CALL                             R9 1 1
       13 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       15 MOVE                             R8 R1
       16 GETIMPORT                        R7 K6 [table.insert]
       18 CALL                             R7 2 0
       19 FORGLOOP                         R2 2 ; [-13]
       21 GETTABLEKS                       R2 R0 K7 ["resets"]
       23 LOADNIL                          R3
       24 LOADNIL                          R4
       25 FORGPREP                         R2
       26 FASTCALL1                        TOSTRING R6 ; [+3]
       27 MOVE                             R10 R6
       28 GETIMPORT                        R9 K3 [tostring]
       30 CALL                             R9 1 1
       31 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       33 MOVE                             R8 R1
       34 GETIMPORT                        R7 K6 [table.insert]
       36 CALL                             R7 2 0
       37 FORGLOOP                         R2 2 ; [-12]
       39 RETURN                           R1 1

PROTO_49:
        0 JUMPIF                           R0 ; [+6]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["reject"]
        4 LOADK                            R2 K1 ["not persisted"]
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1
        7 LOADNIL                          R1
        8 RETURN                           R1 1

PROTO_50:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["writes"]
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 MOVE                             R7 R0
        9 GETUPVAL                         R8 1
       10 GETTABLEKS                       R8 R8 K1 ["savePermissionsForUniverse"]
       12 GETTABLEKS                       R9 R5 K2 ["universeId"]
       14 GETTABLEKS                       R10 R5 K3 ["keys"]
       16 GETTABLEKS                       R11 R5 K4 ["domains"]
       18 CALL                             R8 3 1
       19 GETUPVAL                         R10 2
       20 NAMECALL                         R8 R8 K5 ["andThen"]
       22 CALL                             R8 2 -1
       23 FASTCALL                         TABLE_INSERT ; [+2]
       24 GETIMPORT                        R6 K8 [table.insert]
       26 CALL                             R6 -1 0
       27 FORGLOOP                         R1 2 ; [-20]
       29 GETUPVAL                         R1 0
       30 GETTABLEKS                       R1 R1 K9 ["resets"]
       32 LOADNIL                          R2
       33 LOADNIL                          R3
       34 FORGPREP                         R1
       35 MOVE                             R7 R0
       36 GETUPVAL                         R8 1
       37 GETTABLEKS                       R8 R8 K10 ["resetPermissionsForUniverse"]
       39 MOVE                             R9 R5
       40 CALL                             R8 1 1
       41 GETUPVAL                         R10 2
       42 NAMECALL                         R8 R8 K5 ["andThen"]
       44 CALL                             R8 2 -1
       45 FASTCALL                         TABLE_INSERT ; [+2]
       46 GETIMPORT                        R6 K8 [table.insert]
       48 CALL                             R6 -1 0
       49 FORGLOOP                         R1 2 ; [-15]
       51 GETUPVAL                         R1 0
       52 GETTABLEKS                       R1 R1 K11 ["allowPermissionRequests"]
       54 JUMPIFEQKNIL                     R1 ; [+17]
       56 MOVE                             R2 R0
       57 GETUPVAL                         R3 1
       58 GETTABLEKS                       R3 R3 K12 ["setAllowPermissionRequests"]
       60 GETUPVAL                         R4 0
       61 GETTABLEKS                       R4 R4 K11 ["allowPermissionRequests"]
       63 CALL                             R3 1 1
       64 GETUPVAL                         R5 2
       65 NAMECALL                         R3 R3 K5 ["andThen"]
       67 CALL                             R3 2 -1
       68 FASTCALL                         TABLE_INSERT ; [+2]
       69 GETIMPORT                        R1 K8 [table.insert]
       71 CALL                             R1 -1 0
       72 GETUPVAL                         R1 3
       73 GETTABLEKS                       R1 R1 K13 ["allSettled"]
       75 MOVE                             R2 R0
       76 CALL                             R1 1 -1
       77 RETURN                           R1 -1

PROTO_51:
        0 GETTABLEKS                       R2 R1 K0 ["account"]
        2 JUMPIFNOT                        R2 ; [+12]
        3 GETTABLEKS                       R3 R0 K1 ["savePermissionsForAccount"]
        5 GETTABLEKS                       R4 R2 K2 ["keys"]
        7 GETTABLEKS                       R5 R2 K3 ["domains"]
        9 CALL                             R3 2 1
       10 GETUPVAL                         R5 0
       11 NAMECALL                         R3 R3 K4 ["andThen"]
       13 CALL                             R3 2 1
       14 JUMP                             ; [+5]
       15 GETUPVAL                         R3 1
       16 GETTABLEKS                       R3 R3 K5 ["resolve"]
       18 LOADNIL                          R4
       19 CALL                             R3 1 1
       20 GETTABLEKS                       R4 R1 K6 ["default"]
       22 JUMPIFNOT                        R4 ; [+12]
       23 GETTABLEKS                       R5 R0 K7 ["savePermissionsForDefault"]
       25 GETTABLEKS                       R6 R4 K2 ["keys"]
       27 GETTABLEKS                       R7 R4 K3 ["domains"]
       29 CALL                             R5 2 1
       30 GETUPVAL                         R7 0
       31 NAMECALL                         R5 R5 K4 ["andThen"]
       33 CALL                             R5 2 1
       34 JUMP                             ; [+5]
       35 GETUPVAL                         R5 1
       36 GETTABLEKS                       R5 R5 K5 ["resolve"]
       38 LOADNIL                          R6
       39 CALL                             R5 1 1
       40 GETUPVAL                         R6 2
       41 GETTABLEKS                       R6 R6 K8 ["allSettled"]
       43 NEWTABLE                         R7 0 2
       45 MOVE                             R8 R3
       46 MOVE                             R9 R5
       47 SETLIST                          R7 R8 2 [1]
       49 CALL                             R6 1 1
       50 NEWCLOSURE                       R8 P0
       51 CAPTURE                          VAL R1
       52 CAPTURE                          VAL R0
       53 CAPTURE                          UPVAL U0
       54 CAPTURE                          UPVAL U2
       55 NAMECALL                         R6 R6 K4 ["andThen"]
       57 CALL                             R6 2 1
       58 RETURN                           R6 1

PROTO_52:
        0 DUPTABLE                         R1 K4 [{"default", "account", "experiencePermsLoaded", "permissionRequests"}]
        1 GETTABLEN                        R2 R0 1
        2 SETTABLEKS                       R2 R1 K0 ["default"]
        4 GETTABLEN                        R2 R0 2
        5 SETTABLEKS                       R2 R1 K1 ["account"]
        7 GETTABLEN                        R2 R0 3
        8 SETTABLEKS                       R2 R1 K2 ["experiencePermsLoaded"]
       10 GETTABLEN                        R2 R0 4
       11 SETTABLEKS                       R2 R1 K3 ["permissionRequests"]
       13 RETURN                           R1 1

PROTO_53:
        0 NEWTABLE                         R5 0 4
        2 GETTABLEKS                       R7 R1 K0 ["isGroup"]
        4 JUMPIFNOT                        R7 ; [+6]
        5 GETUPVAL                         R6 0
        6 GETTABLEKS                       R6 R6 K1 ["resolve"]
        8 LOADNIL                          R7
        9 CALL                             R6 1 1
       10 JUMP                             ; [+15]
       11 GETTABLEKS                       R7 R1 K2 ["supportedPermissions"]
       13 GETUPVAL                         R8 1
       14 MOVE                             R9 R7
       15 MOVE                             R10 R4
       16 GETTABLEKS                       R11 R0 K3 ["getAcceptedPermissionsForDefault"]
       18 GETTABLEKS                       R12 R0 K4 ["getAllowedHttpDomainsForDefault"]
       20 CALL                             R12 0 1
       21 GETTABLEKS                       R13 R0 K5 ["getSelectedPresetForDefault"]
       23 CALL                             R13 0 -1
       24 CALL                             R8 -1 1
       25 MOVE                             R6 R8
       26 GETTABLEKS                       R8 R1 K0 ["isGroup"]
       28 JUMPIFNOT                        R8 ; [+6]
       29 GETUPVAL                         R7 0
       30 GETTABLEKS                       R7 R7 K1 ["resolve"]
       32 LOADNIL                          R8
       33 CALL                             R7 1 1
       34 JUMP                             ; [+5]
       35 GETUPVAL                         R7 2
       36 MOVE                             R8 R0
       37 GETTABLEKS                       R9 R1 K2 ["supportedPermissions"]
       39 CALL                             R7 2 1
       40 GETUPVAL                         R8 3
       41 MOVE                             R9 R0
       42 MOVE                             R10 R2
       43 MOVE                             R11 R1
       44 MOVE                             R12 R4
       45 CALL                             R8 4 1
       46 JUMPIFNOT                        R3 ; [+4]
       47 GETUPVAL                         R9 4
       48 MOVE                             R10 R0
       49 CALL                             R9 1 1
       50 JUMP                             ; [+5]
       51 GETUPVAL                         R9 0
       52 GETTABLEKS                       R9 R9 K1 ["resolve"]
       54 LOADNIL                          R10
       55 CALL                             R9 1 1
       56 SETLIST                          R5 R6 4 [1]
       58 GETUPVAL                         R6 5
       59 GETTABLEKS                       R6 R6 K6 ["all"]
       61 MOVE                             R7 R5
       62 CALL                             R6 1 1
       63 DUPCLOSURE                       R8 K7 [PROTO_52]
       64 NAMECALL                         R6 R6 K8 ["andThen"]
       66 CALL                             R6 2 1
       67 RETURN                           R6 1

PROTO_54:
        0 GETIMPORT                        R4 K2 [table.clone]
        2 GETTABLEKS                       R5 R0 K3 ["loadedCreator"]
        4 CALL                             R4 1 1
        5 GETTABLEKS                       R5 R1 K4 ["default"]
        7 SETTABLEKS                       R5 R4 K4 ["default"]
        9 GETTABLEKS                       R5 R1 K5 ["account"]
       11 SETTABLEKS                       R5 R4 K5 ["account"]
       13 GETTABLEKS                       R5 R1 K6 ["permissionRequests"]
       15 JUMPIFNOT                        R5 ; [+4]
       16 GETTABLEKS                       R5 R1 K6 ["permissionRequests"]
       18 SETTABLEKS                       R5 R4 K6 ["permissionRequests"]
       20 GETIMPORT                        R5 K2 [table.clone]
       22 GETTABLEKS                       R6 R0 K7 ["experiencePermsLoaded"]
       24 CALL                             R5 1 1
       25 GETTABLEKS                       R6 R1 K7 ["experiencePermsLoaded"]
       27 LOADNIL                          R7
       28 LOADNIL                          R8
       29 FORGPREP                         R6
       30 SETTABLE                         R10 R5 R9
       31 FORGLOOP                         R6 2 ; [-2]
       33 GETUPVAL                         R6 0
       34 MOVE                             R7 R4
       35 MOVE                             R8 R5
       36 MOVE                             R9 R3
       37 CALL                             R6 3 1
       38 JUMPIFNOT                        R2 ; [+2]
       39 MOVE                             R7 R6
       40 JUMP                             ; [+2]
       41 GETTABLEKS                       R7 R0 K8 ["draft"]
       43 GETTABLEKS                       R8 R6 K9 ["allowPermissionRequests"]
       45 JUMPIFNOTEQKNIL                  R8 ; [+13]
       47 GETTABLEKS                       R8 R7 K9 ["allowPermissionRequests"]
       49 JUMPIFEQKNIL                     R8 ; [+9]
       51 GETIMPORT                        R8 K2 [table.clone]
       53 MOVE                             R9 R7
       54 CALL                             R8 1 1
       55 MOVE                             R7 R8
       56 LOADNIL                          R8
       57 SETTABLEKS                       R8 R7 K9 ["allowPermissionRequests"]
       59 GETIMPORT                        R8 K2 [table.clone]
       61 MOVE                             R9 R0
       62 CALL                             R8 1 1
       63 SETTABLEKS                       R4 R8 K3 ["loadedCreator"]
       65 SETTABLEKS                       R5 R8 K7 ["experiencePermsLoaded"]
       67 SETTABLEKS                       R6 R8 K10 ["baseline"]
       69 SETTABLEKS                       R7 R8 K8 ["draft"]
       71 LOADB                            R9 0
       72 SETTABLEKS                       R9 R8 K11 ["isSaving"]
       74 NOT                              R9 R2
       75 SETTABLEKS                       R9 R8 K12 ["saveFailed"]
       77 RETURN                           R8 1

PROTO_55:
        0 GETIMPORT                        R3 K2 [table.clone]
        2 MOVE                             R4 R2
        3 CALL                             R3 1 1
        4 MOVE                             R4 R0
        5 LOADNIL                          R5
        6 LOADNIL                          R6
        7 FORGPREP                         R4
        8 GETTABLE                         R9 R1 R7
        9 JUMPIFEQ                         R8 R9 ; [+2]
       11 SETTABLE                         R8 R3 R7
       12 FORGLOOP                         R4 2 ; [-5]
       14 RETURN                           R3 1

PROTO_56:
        0 GETIMPORT                        R3 K2 [table.clone]
        2 GETTABLEKS                       R4 R0 K3 ["loadedCreator"]
        4 CALL                             R3 1 1
        5 GETTABLEKS                       R4 R1 K4 ["hasDefault"]
        7 JUMPIFNOT                        R4 ; [+4]
        8 GETTABLEKS                       R4 R1 K5 ["default"]
       10 SETTABLEKS                       R4 R3 K5 ["default"]
       12 GETTABLEKS                       R4 R1 K6 ["hasAccount"]
       14 JUMPIFNOT                        R4 ; [+4]
       15 GETTABLEKS                       R4 R1 K7 ["account"]
       17 SETTABLEKS                       R4 R3 K7 ["account"]
       19 GETTABLEKS                       R4 R1 K8 ["permissionRequests"]
       21 JUMPIFNOT                        R4 ; [+16]
       22 GETTABLEKS                       R4 R1 K8 ["permissionRequests"]
       24 GETTABLEKS                       R4 R4 K9 ["status"]
       26 JUMPIFNOTEQKS                    R4 K10 ["failed"] ; [+7]
       28 GETTABLEKS                       R4 R3 K8 ["permissionRequests"]
       30 GETTABLEKS                       R4 R4 K9 ["status"]
       32 JUMPIFEQKS                       R4 K11 ["ready"] ; [+5]
       34 GETTABLEKS                       R4 R1 K8 ["permissionRequests"]
       36 SETTABLEKS                       R4 R3 K8 ["permissionRequests"]
       38 GETIMPORT                        R4 K2 [table.clone]
       40 GETTABLEKS                       R5 R0 K12 ["experiencePermsLoaded"]
       42 CALL                             R4 1 1
       43 NEWTABLE                         R5 0 0
       45 GETTABLEKS                       R6 R1 K12 ["experiencePermsLoaded"]
       47 LOADNIL                          R7
       48 LOADNIL                          R8
       49 FORGPREP                         R6
       50 GETTABLE                         R11 R4 R9
       51 GETTABLEKS                       R12 R10 K9 ["status"]
       53 JUMPIFNOTEQKS                    R12 K10 ["failed"] ; [+6]
       55 JUMPIFNOT                        R11 ; [+4]
       56 GETTABLEKS                       R12 R11 K9 ["status"]
       58 JUMPIFEQKS                       R12 K11 ["ready"] ; [+4]
       60 SETTABLE                         R10 R4 R9
       61 LOADB                            R12 1
       62 SETTABLE                         R12 R5 R9
       63 FORGLOOP                         R6 2 ; [-14]
       65 GETTABLEKS                       R6 R0 K13 ["baseline"]
       67 GETTABLEKS                       R7 R0 K14 ["draft"]
       69 GETUPVAL                         R8 0
       70 MOVE                             R9 R3
       71 MOVE                             R10 R4
       72 MOVE                             R11 R2
       73 CALL                             R8 3 1
       74 LOADNIL                          R9
       75 GETUPVAL                         R10 1
       76 GETTABLEKS                       R10 R10 K15 ["equals"]
       78 MOVE                             R11 R7
       79 MOVE                             R12 R6
       80 CALL                             R10 2 1
       81 JUMPIFNOT                        R10 ; [+2]
       82 MOVE                             R9 R8
       83 JUMP                             ; [+306]
       84 GETIMPORT                        R10 K2 [table.clone]
       86 MOVE                             R11 R7
       87 CALL                             R10 1 1
       88 GETUPVAL                         R13 1
       89 GETTABLEKS                       R13 R13 K16 ["ACCOUNT"]
       91 GETUPVAL                         R14 2
       92 GETUPVAL                         R15 1
       93 GETTABLEKS                       R15 R15 K17 ["valuesOf"]
       95 MOVE                             R16 R7
       96 MOVE                             R17 R13
       97 CALL                             R15 2 1
       98 GETUPVAL                         R16 1
       99 GETTABLEKS                       R16 R16 K17 ["valuesOf"]
      101 MOVE                             R17 R6
      102 MOVE                             R18 R13
      103 CALL                             R16 2 -1
      104 CALL                             R14 -1 1
      105 MOVE                             R12 R14
      106 NOT                              R11 R12
      107 JUMPIF                           R11 ; [+59]
      108 GETUPVAL                         R13 1
      109 GETTABLEKS                       R13 R13 K18 ["ASSETS"]
      111 GETUPVAL                         R14 2
      112 GETUPVAL                         R15 1
      113 GETTABLEKS                       R15 R15 K17 ["valuesOf"]
      115 MOVE                             R16 R7
      116 MOVE                             R17 R13
      117 CALL                             R15 2 1
      118 GETUPVAL                         R16 1
      119 GETTABLEKS                       R16 R16 K17 ["valuesOf"]
      121 MOVE                             R17 R6
      122 MOVE                             R18 R13
      123 CALL                             R16 2 -1
      124 CALL                             R14 -1 1
      125 MOVE                             R12 R14
      126 NOT                              R11 R12
      127 JUMPIF                           R11 ; [+39]
      128 GETUPVAL                         R13 1
      129 GETTABLEKS                       R13 R13 K19 ["ACCOUNT_OTHER"]
      131 GETUPVAL                         R14 2
      132 GETUPVAL                         R15 1
      133 GETTABLEKS                       R15 R15 K17 ["valuesOf"]
      135 MOVE                             R16 R7
      136 MOVE                             R17 R13
      137 CALL                             R15 2 1
      138 GETUPVAL                         R16 1
      139 GETTABLEKS                       R16 R16 K17 ["valuesOf"]
      141 MOVE                             R17 R6
      142 MOVE                             R18 R13
      143 CALL                             R16 2 -1
      144 CALL                             R14 -1 1
      145 MOVE                             R12 R14
      146 NOT                              R11 R12
      147 JUMPIF                           R11 ; [+19]
      148 GETUPVAL                         R13 1
      149 GETTABLEKS                       R13 R13 K20 ["DEFAULT"]
      151 GETUPVAL                         R14 2
      152 GETUPVAL                         R15 1
      153 GETTABLEKS                       R15 R15 K17 ["valuesOf"]
      155 MOVE                             R16 R7
      156 MOVE                             R17 R13
      157 CALL                             R15 2 1
      158 GETUPVAL                         R16 1
      159 GETTABLEKS                       R16 R16 K17 ["valuesOf"]
      161 MOVE                             R17 R6
      162 MOVE                             R18 R13
      163 CALL                             R16 2 -1
      164 CALL                             R14 -1 1
      165 MOVE                             R12 R14
      166 NOT                              R11 R12
      167 GETTABLEKS                       R12 R7 K21 ["capabilities"]
      169 GETTABLEKS                       R13 R6 K21 ["capabilities"]
      171 JUMPIFNOTEQ                      R12 R13 ; [+6]
      173 JUMPIF                           R11 ; [+4]
      174 GETTABLEKS                       R12 R8 K21 ["capabilities"]
      176 SETTABLEKS                       R12 R10 K21 ["capabilities"]
      178 GETUPVAL                         R13 1
      179 GETTABLEKS                       R13 R13 K17 ["valuesOf"]
      181 MOVE                             R14 R7
      182 GETUPVAL                         R15 1
      183 GETTABLEKS                       R15 R15 K16 ["ACCOUNT"]
      185 CALL                             R13 2 1
      186 GETUPVAL                         R14 1
      187 GETTABLEKS                       R14 R14 K17 ["valuesOf"]
      189 MOVE                             R15 R6
      190 GETUPVAL                         R16 1
      191 GETTABLEKS                       R16 R16 K16 ["ACCOUNT"]
      193 CALL                             R14 2 1
      194 GETTABLEKS                       R15 R8 K7 ["account"]
      196 GETIMPORT                        R16 K2 [table.clone]
      198 MOVE                             R17 R15
      199 CALL                             R16 1 1
      200 MOVE                             R12 R16
      201 MOVE                             R16 R13
      202 LOADNIL                          R17
      203 LOADNIL                          R18
      204 FORGPREP                         R16
      205 GETTABLE                         R21 R14 R19
      206 JUMPIFEQ                         R20 R21 ; [+2]
      208 SETTABLE                         R20 R12 R19
      209 FORGLOOP                         R16 2 ; [-5]
      211 SETTABLEKS                       R12 R10 K7 ["account"]
      213 GETUPVAL                         R13 1
      214 GETTABLEKS                       R13 R13 K17 ["valuesOf"]
      216 MOVE                             R14 R7
      217 GETUPVAL                         R15 1
      218 GETTABLEKS                       R15 R15 K18 ["ASSETS"]
      220 CALL                             R13 2 1
      221 GETUPVAL                         R14 1
      222 GETTABLEKS                       R14 R14 K17 ["valuesOf"]
      224 MOVE                             R15 R6
      225 GETUPVAL                         R16 1
      226 GETTABLEKS                       R16 R16 K18 ["ASSETS"]
      228 CALL                             R14 2 1
      229 GETTABLEKS                       R15 R8 K22 ["assets"]
      231 GETIMPORT                        R16 K2 [table.clone]
      233 MOVE                             R17 R15
      234 CALL                             R16 1 1
      235 MOVE                             R12 R16
      236 MOVE                             R16 R13
      237 LOADNIL                          R17
      238 LOADNIL                          R18
      239 FORGPREP                         R16
      240 GETTABLE                         R21 R14 R19
      241 JUMPIFEQ                         R20 R21 ; [+2]
      243 SETTABLE                         R20 R12 R19
      244 FORGLOOP                         R16 2 ; [-5]
      246 SETTABLEKS                       R12 R10 K22 ["assets"]
      248 GETUPVAL                         R13 1
      249 GETTABLEKS                       R13 R13 K17 ["valuesOf"]
      251 MOVE                             R14 R7
      252 GETUPVAL                         R15 1
      253 GETTABLEKS                       R15 R15 K19 ["ACCOUNT_OTHER"]
      255 CALL                             R13 2 1
      256 GETUPVAL                         R14 1
      257 GETTABLEKS                       R14 R14 K17 ["valuesOf"]
      259 MOVE                             R15 R6
      260 GETUPVAL                         R16 1
      261 GETTABLEKS                       R16 R16 K19 ["ACCOUNT_OTHER"]
      263 CALL                             R14 2 1
      264 GETTABLEKS                       R15 R8 K23 ["accountOther"]
      266 GETIMPORT                        R16 K2 [table.clone]
      268 MOVE                             R17 R15
      269 CALL                             R16 1 1
      270 MOVE                             R12 R16
      271 MOVE                             R16 R13
      272 LOADNIL                          R17
      273 LOADNIL                          R18
      274 FORGPREP                         R16
      275 GETTABLE                         R21 R14 R19
      276 JUMPIFEQ                         R20 R21 ; [+2]
      278 SETTABLE                         R20 R12 R19
      279 FORGLOOP                         R16 2 ; [-5]
      281 SETTABLEKS                       R12 R10 K23 ["accountOther"]
      283 GETUPVAL                         R13 1
      284 GETTABLEKS                       R13 R13 K17 ["valuesOf"]
      286 MOVE                             R14 R7
      287 GETUPVAL                         R15 1
      288 GETTABLEKS                       R15 R15 K20 ["DEFAULT"]
      290 CALL                             R13 2 1
      291 GETUPVAL                         R14 1
      292 GETTABLEKS                       R14 R14 K17 ["valuesOf"]
      294 MOVE                             R15 R6
      295 GETUPVAL                         R16 1
      296 GETTABLEKS                       R16 R16 K20 ["DEFAULT"]
      298 CALL                             R14 2 1
      299 GETTABLEKS                       R15 R8 K5 ["default"]
      301 GETIMPORT                        R16 K2 [table.clone]
      303 MOVE                             R17 R15
      304 CALL                             R16 1 1
      305 MOVE                             R12 R16
      306 MOVE                             R16 R13
      307 LOADNIL                          R17
      308 LOADNIL                          R18
      309 FORGPREP                         R16
      310 GETTABLE                         R21 R14 R19
      311 JUMPIFEQ                         R20 R21 ; [+2]
      313 SETTABLE                         R20 R12 R19
      314 FORGLOOP                         R16 2 ; [-5]
      316 SETTABLEKS                       R12 R10 K5 ["default"]
      318 GETTABLEKS                       R12 R7 K24 ["allowPermissionRequests"]
      320 GETTABLEKS                       R13 R6 K24 ["allowPermissionRequests"]
      322 JUMPIFEQ                         R12 R13 ; [+5]
      324 GETTABLEKS                       R12 R8 K24 ["allowPermissionRequests"]
      326 JUMPIFNOTEQKNIL                  R12 ; [+5]
      328 GETTABLEKS                       R12 R8 K24 ["allowPermissionRequests"]
      330 SETTABLEKS                       R12 R10 K24 ["allowPermissionRequests"]
      332 GETIMPORT                        R12 K2 [table.clone]
      334 GETTABLEKS                       R13 R7 K25 ["universePerms"]
      336 CALL                             R12 1 1
      337 MOVE                             R13 R5
      338 LOADNIL                          R14
      339 LOADNIL                          R15
      340 FORGPREP                         R13
      341 GETTABLEKS                       R19 R7 K25 ["universePerms"]
      343 GETTABLE                         R18 R19 R16
      344 GETTABLEKS                       R20 R6 K25 ["universePerms"]
      346 GETTABLE                         R19 R20 R16
      347 GETTABLEKS                       R21 R8 K25 ["universePerms"]
      349 GETTABLE                         R20 R21 R16
      350 JUMPIFNOTEQKNIL                  R18 ; [+5]
      352 JUMPIFNOTEQKNIL                  R19 ; [+3]
      354 SETTABLE                         R20 R12 R16
      355 JUMP                             ; [+29]
      356 JUMPIFEQKNIL                     R18 ; [+28]
      358 JUMPIFEQKNIL                     R19 ; [+26]
      360 JUMPIFEQKNIL                     R20 ; [+17]
      362 GETIMPORT                        R21 K2 [table.clone]
      364 MOVE                             R22 R20
      365 CALL                             R21 1 1
      366 MOVE                             R22 R18
      367 LOADNIL                          R23
      368 LOADNIL                          R24
      369 FORGPREP                         R22
      370 GETTABLE                         R27 R19 R25
      371 JUMPIFEQ                         R26 R27 ; [+2]
      373 SETTABLE                         R26 R21 R25
      374 FORGLOOP                         R22 2 ; [-5]
      376 SETTABLE                         R21 R12 R16
      377 JUMP                             ; [+7]
      378 GETUPVAL                         R21 2
      379 MOVE                             R22 R18
      380 MOVE                             R23 R19
      381 CALL                             R21 2 1
      382 JUMPIFNOT                        R21 ; [+2]
      383 LOADNIL                          R21
      384 SETTABLE                         R21 R12 R16
      385 FORGLOOP                         R13 1 ; [-45]
      387 SETTABLEKS                       R12 R10 K25 ["universePerms"]
      389 MOVE                             R9 R10
      390 GETIMPORT                        R10 K2 [table.clone]
      392 MOVE                             R11 R0
      393 CALL                             R10 1 1
      394 SETTABLEKS                       R3 R10 K3 ["loadedCreator"]
      396 SETTABLEKS                       R4 R10 K12 ["experiencePermsLoaded"]
      398 SETTABLEKS                       R8 R10 K13 ["baseline"]
      400 SETTABLEKS                       R9 R10 K14 ["draft"]
      402 RETURN                           R10 1

PROTO_57:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["status"]
        6 JUMPIFNOTEQKS                    R6 K1 ["loading"] ; [+3]
        8 LOADB                            R6 1
        9 RETURN                           R6 1
       10 FORGLOOP                         R1 2 ; [-7]
       12 LOADB                            R1 0
       13 RETURN                           R1 1

PROTO_58:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K1 ["current"]
        3 GETTABLE                         R3 R4 R0
        4 ORK                              R2 R3 K0 [0]
        5 LOADN                            R3 0
        6 JUMPIFLT                         R3 R2 ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 RETURN                           R1 1

PROTO_59:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 LOADNIL                          R1
        4 LOADNIL                          R2
        5 FORGPREP                         R0
        6 MOVE                             R5 R3
        7 CALL                             R5 0 0
        8 FORGLOOP                         R0 1 ; [-3]
       10 GETIMPORT                        R0 K3 [table.clear]
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K0 ["current"]
       15 CALL                             R0 1 0
       16 RETURN                           R0 0

PROTO_60:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_61:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 LOADNIL                          R2
        5 SETTABLE                         R2 R0 R1
        6 GETUPVAL                         R0 2
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_62:
        0 LOADNIL                          R2
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K0 ["delay"]
        4 MOVE                             R4 R0
        5 NEWCLOSURE                       R5 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          REF R2
        8 CAPTURE                          VAL R1
        9 CALL                             R3 2 1
       10 MOVE                             R2 R3
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K1 ["current"]
       14 LOADB                            R4 1
       15 SETTABLE                         R4 R3 R2
       16 CLOSEUPVALS                      R2
       17 RETURN                           R0 0

PROTO_63:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 NEWTABLE                         R3 0 0
        7 GETUPVAL                         R4 2
        8 CALL                             R1 3 1
        9 GETUPVAL                         R2 3
       10 DUPTABLE                         R3 K11 [{[1] = "ready", ["generation"], ["session"], ["loadedCreator"], ["experiencePermsLoaded"], ["baseline"], ["draft"], ["isSaving"] = False, ["saveFailed"] = False}]
       11 GETUPVAL                         R4 4
       12 SETTABLEKS                       R4 R3 K2 ["generation"]
       14 NEWTABLE                         R4 0 0
       16 SETTABLEKS                       R4 R3 K3 ["session"]
       18 SETTABLEKS                       R0 R3 K4 ["loadedCreator"]
       20 NEWTABLE                         R4 0 0
       22 SETTABLEKS                       R4 R3 K5 ["experiencePermsLoaded"]
       24 SETTABLEKS                       R1 R3 K6 ["baseline"]
       26 SETTABLEKS                       R1 R3 K7 ["draft"]
       28 CALL                             R2 1 0
       29 RETURN                           R0 0

PROTO_64:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["Background agents permissions failed to load: %*"]
        3 MOVE                             R4 R0
        4 NAMECALL                         R2 R2 K3 ["format"]
        6 CALL                             R2 2 1
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 0
        9 JUMPIFNOT                        R1 ; [+10]
       10 GETUPVAL                         R1 1
       11 GETUPVAL                         R3 2
       12 DUPTABLE                         R2 K11 [{["status"] = "failed", ["generation"], ["experiencePermsLoaded"], ["isSaving"] = False, ["saveFailed"] = False}]
       13 SETTABLEKS                       R3 R2 K6 ["generation"]
       15 NEWTABLE                         R4 0 0
       17 SETTABLEKS                       R4 R2 K7 ["experiencePermsLoaded"]
       19 CALL                             R1 1 0
       20 RETURN                           R0 0

PROTO_65:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_66:
        0 LOADB                            R0 1
        1 GETUPVAL                         R1 0
        2 GETUPVAL                         R2 1
        3 CALL                             R1 1 0
        4 GETUPVAL                         R1 2
        5 GETUPVAL                         R2 3
        6 GETUPVAL                         R3 4
        7 GETUPVAL                         R4 5
        8 GETUPVAL                         R5 6
        9 CALL                             R1 4 1
       10 NEWCLOSURE                       R3 P0
       11 CAPTURE                          REF R0
       12 CAPTURE                          UPVAL U7
       13 CAPTURE                          UPVAL U6
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          UPVAL U8
       16 NAMECALL                         R1 R1 K0 ["andThen"]
       18 CALL                             R1 2 1
       19 NEWCLOSURE                       R3 P1
       20 CAPTURE                          REF R0
       21 CAPTURE                          UPVAL U0
       22 CAPTURE                          UPVAL U8
       23 NAMECALL                         R1 R1 K1 ["catch"]
       25 CALL                             R1 2 0
       26 NEWCLOSURE                       R1 P2
       27 CAPTURE                          REF R0
       28 CLOSEUPVALS                      R0
       29 RETURN                           R1 1

PROTO_67:
        0 DUPTABLE                         R0 K6 [{[1] = False, ["account"] = False, ["permissionRequests"] = False, ["allLoadedUniverses"] = False, ["universes"]}]
        1 NEWTABLE                         R1 0 0
        3 SETTABLEKS                       R1 R0 K5 ["universes"]
        5 RETURN                           R0 1

PROTO_68:
        0 GETTABLEKS                       R1 R0 K0 ["default"]
        2 JUMPIF                           R1 ; [+18]
        3 GETTABLEKS                       R1 R0 K1 ["account"]
        5 JUMPIF                           R1 ; [+15]
        6 GETTABLEKS                       R1 R0 K2 ["permissionRequests"]
        8 JUMPIF                           R1 ; [+12]
        9 GETTABLEKS                       R1 R0 K3 ["allLoadedUniverses"]
       11 JUMPIF                           R1 ; [+9]
       12 GETIMPORT                        R2 K5 [next]
       14 GETTABLEKS                       R3 R0 K6 ["universes"]
       16 CALL                             R2 1 1
       17 JUMPIFNOTEQKNIL                  R2 ; [+2]
       19 LOADB                            R1 0 +1
       20 LOADB                            R1 1
       21 RETURN                           R1 1

PROTO_69:
        0 GETTABLEKS                       R1 R0 K0 ["session"]
        2 GETUPVAL                         R2 0
        3 JUMPIFNOTEQ                      R1 R2 ; [+10]
        5 GETTABLEKS                       R1 R0 K1 ["isSaving"]
        7 JUMPIF                           R1 ; [+6]
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K2 ["current"]
       11 GETUPVAL                         R2 2
       12 JUMPIFEQ                         R1 R2 ; [+2]
       14 RETURN                           R0 1
       15 GETUPVAL                         R1 3
       16 MOVE                             R2 R0
       17 DUPTABLE                         R3 K9 [{"default", "hasDefault", "account", "hasAccount", "experiencePermsLoaded", "permissionRequests"}]
       18 GETUPVAL                         R5 4
       19 JUMPIFNOT                        R5 ; [+3]
       20 GETUPVAL                         R5 5
       21 GETTABLEN                        R4 R5 1
       22 JUMP                             ; [+1]
       23 LOADNIL                          R4
       24 SETTABLEKS                       R4 R3 K3 ["default"]
       26 GETUPVAL                         R4 4
       27 SETTABLEKS                       R4 R3 K4 ["hasDefault"]
       29 GETUPVAL                         R5 6
       30 JUMPIFNOT                        R5 ; [+3]
       31 GETUPVAL                         R5 5
       32 GETTABLEN                        R4 R5 2
       33 JUMP                             ; [+1]
       34 LOADNIL                          R4
       35 SETTABLEKS                       R4 R3 K5 ["account"]
       37 GETUPVAL                         R4 6
       38 SETTABLEKS                       R4 R3 K6 ["hasAccount"]
       40 GETUPVAL                         R4 7
       41 SETTABLEKS                       R4 R3 K7 ["experiencePermsLoaded"]
       43 GETUPVAL                         R5 8
       44 JUMPIFNOT                        R5 ; [+3]
       45 GETUPVAL                         R5 5
       46 GETTABLEN                        R4 R5 4
       47 JUMP                             ; [+1]
       48 LOADNIL                          R4
       49 SETTABLEKS                       R4 R3 K8 ["permissionRequests"]
       51 GETUPVAL                         R4 9
       52 CALL                             R1 3 1
       53 RETURN                           R1 1

PROTO_70:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+6]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["current"]
        5 GETUPVAL                         R2 2
        6 JUMPIFEQ                         R1 R2 ; [+2]
        8 RETURN                           R0 0
        9 GETUPVAL                         R1 3
       10 JUMPIFNOT                        R1 ; [+8]
       11 GETUPVAL                         R2 4
       12 GETUPVAL                         R3 5
       13 GETTABLEKS                       R3 R3 K1 ["default"]
       15 JUMPIFEQ                         R2 R3 ; [+2]
       17 LOADB                            R1 0 +1
       18 LOADB                            R1 1
       19 GETUPVAL                         R2 6
       20 JUMPIFNOT                        R2 ; [+8]
       21 GETUPVAL                         R3 7
       22 GETUPVAL                         R4 5
       23 GETTABLEKS                       R4 R4 K2 ["account"]
       25 JUMPIFEQ                         R3 R4 ; [+2]
       27 LOADB                            R2 0 +1
       28 LOADB                            R2 1
       29 GETUPVAL                         R3 8
       30 JUMPIFNOT                        R3 ; [+8]
       31 GETUPVAL                         R4 9
       32 GETUPVAL                         R5 5
       33 GETTABLEKS                       R5 R5 K3 ["permissionRequests"]
       35 JUMPIFEQ                         R4 R5 ; [+2]
       37 LOADB                            R3 0 +1
       38 LOADB                            R3 1
       39 NEWTABLE                         R4 0 0
       41 LOADB                            R5 0
       42 GETTABLEN                        R6 R0 3
       43 LOADNIL                          R7
       44 LOADNIL                          R8
       45 FORGPREP                         R6
       46 GETUPVAL                         R12 10
       47 GETTABLE                         R11 R12 R9
       48 GETUPVAL                         R13 5
       49 GETTABLEKS                       R13 R13 K4 ["universes"]
       51 GETTABLE                         R12 R13 R9
       52 JUMPIFNOTEQ                      R11 R12 ; [+3]
       54 SETTABLE                         R10 R4 R9
       55 LOADB                            R5 1
       56 FORGLOOP                         R6 2 ; [-11]
       58 JUMPIF                           R1 ; [+4]
       59 JUMPIF                           R2 ; [+3]
       60 JUMPIF                           R3 ; [+2]
       61 JUMPIF                           R5 ; [+1]
       62 RETURN                           R0 0
       63 GETUPVAL                         R6 11
       64 NEWCLOSURE                       R7 P0
       65 CAPTURE                          UPVAL U12
       66 CAPTURE                          UPVAL U1
       67 CAPTURE                          UPVAL U2
       68 CAPTURE                          UPVAL U13
       69 CAPTURE                          VAL R1
       70 CAPTURE                          VAL R0
       71 CAPTURE                          VAL R2
       72 CAPTURE                          VAL R4
       73 CAPTURE                          VAL R3
       74 CAPTURE                          UPVAL U14
       75 CALL                             R6 1 0
       76 RETURN                           R0 0

PROTO_71:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["Background agents permissions failed to refresh after change: %*"]
        3 MOVE                             R4 R0
        4 NAMECALL                         R2 R2 K3 ["format"]
        6 CALL                             R2 2 1
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_72:
        0 LOADNIL                          R0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 2
        6 GETTABLEKS                       R0 R0 K0 ["current"]
        8 GETTABLEKS                       R1 R0 K1 ["loadedCreator"]
       10 GETTABLEKS                       R2 R0 K2 ["session"]
       12 GETTABLEKS                       R3 R0 K3 ["status"]
       14 JUMPIFNOTEQKS                    R3 K4 ["ready"] ; [+3]
       16 JUMPIFNOT                        R1 ; [+1]
       17 JUMPIF                           R2 ; [+9]
       18 DUPTABLE                         R3 K11 [{["default"] = False, ["account"] = False, ["permissionRequests"] = False, ["allLoadedUniverses"] = False, ["universes"]}]
       19 NEWTABLE                         R4 0 0
       21 SETTABLEKS                       R4 R3 K10 ["universes"]
       23 SETUPVAL                         R3 3
       24 LOADNIL                          R3
       25 SETUPVAL                         R3 4
       26 RETURN                           R0 0
       27 GETUPVAL                         R3 4
       28 JUMPIFEQKNIL                     R3 ; [+13]
       30 GETUPVAL                         R3 4
       31 JUMPIFEQ                         R3 R2 ; [+10]
       33 DUPTABLE                         R3 K11 [{["default"] = False, ["account"] = False, ["permissionRequests"] = False, ["allLoadedUniverses"] = False, ["universes"]}]
       34 NEWTABLE                         R4 0 0
       36 SETTABLEKS                       R4 R3 K10 ["universes"]
       38 SETUPVAL                         R3 3
       39 LOADNIL                          R3
       40 SETUPVAL                         R3 4
       41 RETURN                           R0 0
       42 GETTABLEKS                       R3 R0 K12 ["isSaving"]
       44 JUMPIF                           R3 ; [+16]
       45 GETUPVAL                         R4 5
       46 GETTABLEKS                       R4 R4 K0 ["current"]
       48 GETTABLEKS                       R4 R4 K13 ["key"]
       50 GETUPVAL                         R7 6
       51 GETTABLEKS                       R7 R7 K0 ["current"]
       53 GETTABLE                         R6 R7 R4
       54 ORK                              R5 R6 K14 [0]
       55 LOADN                            R6 0
       56 JUMPIFLT                         R6 R5 ; [+2]
       58 LOADB                            R3 0 +1
       59 LOADB                            R3 1
       60 JUMPIFNOT                        R3 ; [+1]
       61 RETURN                           R0 0
       62 GETUPVAL                         R3 3
       63 DUPTABLE                         R4 K11 [{["default"] = False, ["account"] = False, ["permissionRequests"] = False, ["allLoadedUniverses"] = False, ["universes"]}]
       64 NEWTABLE                         R5 0 0
       66 SETTABLEKS                       R5 R4 K10 ["universes"]
       68 SETUPVAL                         R4 3
       69 NEWTABLE                         R4 0 0
       71 GETTABLEKS                       R5 R3 K9 ["allLoadedUniverses"]
       73 JUMPIFNOT                        R5 ; [+31]
       74 GETTABLEKS                       R5 R0 K15 ["experiencePermsLoaded"]
       76 LOADNIL                          R6
       77 LOADNIL                          R7
       78 FORGPREP                         R5
       79 GETTABLEKS                       R10 R9 K3 ["status"]
       81 JUMPIFEQKS                       R10 K16 ["loading"] ; [+7]
       83 GETUPVAL                         R11 7
       84 GETTABLEKS                       R11 R11 K0 ["current"]
       86 GETTABLE                         R10 R11 R8
       87 JUMPIFNOTEQ                      R10 R2 ; [+7]
       89 GETUPVAL                         R10 3
       90 GETTABLEKS                       R10 R10 K10 ["universes"]
       92 LOADB                            R11 1
       93 SETTABLE                         R11 R10 R8
       94 JUMP                             ; [+7]
       95 FASTCALL2                        TABLE_INSERT R4 R8 ; [+5]
       97 MOVE                             R11 R4
       98 MOVE                             R12 R8
       99 GETIMPORT                        R10 K19 [table.insert]
      101 CALL                             R10 2 0
      102 FORGLOOP                         R5 2 ; [-24]
      104 JUMP                             ; [+40]
      105 GETTABLEKS                       R5 R3 K10 ["universes"]
      107 LOADNIL                          R6
      108 LOADNIL                          R7
      109 FORGPREP                         R5
      110 GETTABLEKS                       R11 R0 K15 ["experiencePermsLoaded"]
      112 GETTABLE                         R10 R11 R8
      113 JUMPIFEQKNIL                     R10 ; [+6]
      115 LOADB                            R11 1
      116 GETTABLEKS                       R12 R10 K3 ["status"]
      118 JUMPIFEQKS                       R12 K16 ["loading"] ; [+9]
      120 GETUPVAL                         R13 7
      121 GETTABLEKS                       R13 R13 K0 ["current"]
      123 GETTABLE                         R12 R13 R8
      124 JUMPIFEQ                         R12 R2 ; [+2]
      126 LOADB                            R11 0 +1
      127 LOADB                            R11 1
      128 JUMPIFNOT                        R11 ; [+6]
      129 GETUPVAL                         R12 3
      130 GETTABLEKS                       R12 R12 K10 ["universes"]
      132 LOADB                            R13 1
      133 SETTABLE                         R13 R12 R8
      134 JUMP                             ; [+8]
      135 JUMPIFNOT                        R10 ; [+7]
      136 FASTCALL2                        TABLE_INSERT R4 R8 ; [+5]
      138 MOVE                             R13 R4
      139 MOVE                             R14 R8
      140 GETIMPORT                        R12 K19 [table.insert]
      142 CALL                             R12 2 0
      143 FORGLOOP                         R5 1 ; [-34]
      145 GETUPVAL                         R6 3
      146 GETTABLEKS                       R5 R6 K5 ["default"]
      148 JUMPIF                           R5 ; [+18]
      149 GETTABLEKS                       R5 R6 K7 ["account"]
      151 JUMPIF                           R5 ; [+15]
      152 GETTABLEKS                       R5 R6 K8 ["permissionRequests"]
      154 JUMPIF                           R5 ; [+12]
      155 GETTABLEKS                       R5 R6 K9 ["allLoadedUniverses"]
      157 JUMPIF                           R5 ; [+9]
      158 GETIMPORT                        R7 K21 [next]
      160 GETTABLEKS                       R8 R6 K10 ["universes"]
      162 CALL                             R7 1 1
      163 JUMPIFNOTEQKNIL                  R7 ; [+2]
      165 LOADB                            R5 0 +1
      166 LOADB                            R5 1
      167 JUMPIF                           R5 ; [+2]
      168 LOADNIL                          R5
      169 SETUPVAL                         R5 4
      170 GETTABLEKS                       R5 R3 K5 ["default"]
      172 JUMPIFNOT                        R5 ; [+3]
      173 GETTABLEKS                       R6 R1 K22 ["isGroup"]
      175 NOT                              R5 R6
      176 GETTABLEKS                       R6 R3 K7 ["account"]
      178 JUMPIFNOT                        R6 ; [+3]
      179 GETTABLEKS                       R7 R1 K22 ["isGroup"]
      181 NOT                              R6 R7
      182 GETTABLEKS                       R7 R3 K8 ["permissionRequests"]
      184 JUMPIF                           R5 ; [+6]
      185 JUMPIF                           R6 ; [+5]
      186 JUMPIF                           R7 ; [+4]
      187 LENGTH                           R8 R4
      188 JUMPIFNOTEQKN                    R8 K14 [0] ; [+2]
      190 RETURN                           R0 0
      191 GETUPVAL                         R8 8
      192 GETTABLEKS                       R8 R8 K0 ["current"]
      194 LOADN                            R9 0
      195 JUMPIFNOT                        R5 ; [+9]
      196 GETUPVAL                         R10 9
      197 GETTABLEKS                       R11 R10 K5 ["default"]
      199 ADDK                             R11 R11 K23 [1]
      200 SETTABLEKS                       R11 R10 K5 ["default"]
      202 GETUPVAL                         R10 9
      203 GETTABLEKS                       R9 R10 K5 ["default"]
      205 LOADN                            R10 0
      206 JUMPIFNOT                        R6 ; [+9]
      207 GETUPVAL                         R11 9
      208 GETTABLEKS                       R12 R11 K7 ["account"]
      210 ADDK                             R12 R12 K23 [1]
      211 SETTABLEKS                       R12 R11 K7 ["account"]
      213 GETUPVAL                         R11 9
      214 GETTABLEKS                       R10 R11 K7 ["account"]
      216 LOADN                            R11 0
      217 JUMPIFNOT                        R7 ; [+9]
      218 GETUPVAL                         R12 9
      219 GETTABLEKS                       R13 R12 K8 ["permissionRequests"]
      221 ADDK                             R13 R13 K23 [1]
      222 SETTABLEKS                       R13 R12 K8 ["permissionRequests"]
      224 GETUPVAL                         R12 9
      225 GETTABLEKS                       R11 R12 K8 ["permissionRequests"]
      227 NEWTABLE                         R12 0 0
      229 MOVE                             R13 R4
      230 LOADNIL                          R14
      231 LOADNIL                          R15
      232 FORGPREP                         R13
      233 GETUPVAL                         R21 9
      234 GETTABLEKS                       R21 R21 K10 ["universes"]
      236 GETTABLE                         R20 R21 R17
      237 ORK                              R19 R20 K14 [0]
      238 ADDK                             R18 R19 K23 [1]
      239 GETUPVAL                         R19 9
      240 GETTABLEKS                       R19 R19 K10 ["universes"]
      242 SETTABLE                         R18 R19 R17
      243 SETTABLE                         R18 R12 R17
      244 FORGLOOP                         R13 2 ; [-12]
      246 NEWTABLE                         R13 0 4
      248 JUMPIFNOT                        R5 ; [+18]
      249 GETUPVAL                         R15 10
      250 GETTABLEKS                       R16 R1 K24 ["supportedPermissions"]
      252 GETUPVAL                         R17 11
      253 GETUPVAL                         R18 12
      254 MOVE                             R19 R16
      255 MOVE                             R20 R17
      256 GETTABLEKS                       R21 R15 K25 ["getAcceptedPermissionsForDefault"]
      258 GETTABLEKS                       R22 R15 K26 ["getAllowedHttpDomainsForDefault"]
      260 CALL                             R22 0 1
      261 GETTABLEKS                       R23 R15 K27 ["getSelectedPresetForDefault"]
      263 CALL                             R23 0 -1
      264 CALL                             R18 -1 1
      265 MOVE                             R14 R18
      266 JUMP                             ; [+5]
      267 GETUPVAL                         R14 13
      268 GETTABLEKS                       R14 R14 K28 ["resolve"]
      270 LOADNIL                          R15
      271 CALL                             R14 1 1
      272 JUMPIFNOT                        R6 ; [+6]
      273 GETUPVAL                         R15 14
      274 GETUPVAL                         R16 10
      275 GETTABLEKS                       R17 R1 K24 ["supportedPermissions"]
      277 CALL                             R15 2 1
      278 JUMP                             ; [+5]
      279 GETUPVAL                         R15 13
      280 GETTABLEKS                       R15 R15 K28 ["resolve"]
      282 LOADNIL                          R16
      283 CALL                             R15 1 1
      284 LENGTH                           R17 R4
      285 LOADN                            R18 0
      286 JUMPIFNOTLT                      R18 R17 ; [+8]
      288 GETUPVAL                         R16 15
      289 GETUPVAL                         R17 10
      290 MOVE                             R18 R4
      291 MOVE                             R19 R1
      292 GETUPVAL                         R20 11
      293 CALL                             R16 4 1
      294 JUMP                             ; [+6]
      295 GETUPVAL                         R16 13
      296 GETTABLEKS                       R16 R16 K28 ["resolve"]
      298 NEWTABLE                         R17 0 0
      300 CALL                             R16 1 1
      301 JUMPIFNOT                        R7 ; [+4]
      302 GETUPVAL                         R17 16
      303 GETUPVAL                         R18 10
      304 CALL                             R17 1 1
      305 JUMP                             ; [+5]
      306 GETUPVAL                         R17 13
      307 GETTABLEKS                       R17 R17 K28 ["resolve"]
      309 LOADNIL                          R18
      310 CALL                             R17 1 1
      311 SETLIST                          R13 R14 4 [1]
      313 GETUPVAL                         R14 17
      314 GETTABLEKS                       R14 R14 K29 ["all"]
      316 MOVE                             R15 R13
      317 CALL                             R14 1 1
      318 NEWCLOSURE                       R16 P0
      319 CAPTURE                          UPVAL U1
      320 CAPTURE                          UPVAL U8
      321 CAPTURE                          VAL R8
      322 CAPTURE                          VAL R5
      323 CAPTURE                          REF R9
      324 CAPTURE                          UPVAL U9
      325 CAPTURE                          VAL R6
      326 CAPTURE                          REF R10
      327 CAPTURE                          VAL R7
      328 CAPTURE                          REF R11
      329 CAPTURE                          VAL R12
      330 CAPTURE                          UPVAL U18
      331 CAPTURE                          VAL R2
      332 CAPTURE                          UPVAL U19
      333 CAPTURE                          UPVAL U11
      334 DUPCLOSURE                       R17 K30 [PROTO_71]
      335 NAMECALL                         R14 R14 K31 ["andThen"]
      337 CALL                             R14 3 0
      338 CLOSEUPVALS                      R9
      339 RETURN                           R0 0

PROTO_73:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+30]
        2 GETUPVAL                         R0 1
        3 JUMPIF                           R0 ; [+28]
        4 GETUPVAL                         R1 2
        5 GETTABLEKS                       R0 R1 K0 ["default"]
        7 JUMPIF                           R0 ; [+18]
        8 GETTABLEKS                       R0 R1 K1 ["account"]
       10 JUMPIF                           R0 ; [+15]
       11 GETTABLEKS                       R0 R1 K2 ["permissionRequests"]
       13 JUMPIF                           R0 ; [+12]
       14 GETTABLEKS                       R0 R1 K3 ["allLoadedUniverses"]
       16 JUMPIF                           R0 ; [+9]
       17 GETIMPORT                        R2 K5 [next]
       19 GETTABLEKS                       R3 R1 K6 ["universes"]
       21 CALL                             R2 1 1
       22 JUMPIFNOTEQKNIL                  R2 ; [+2]
       24 LOADB                            R0 0 +1
       25 LOADB                            R0 1
       26 JUMPIFNOT                        R0 ; [+5]
       27 GETIMPORT                        R0 K9 [task.defer]
       29 GETUPVAL                         R1 3
       30 CALL                             R0 1 1
       31 SETUPVAL                         R0 1
       32 RETURN                           R0 0

PROTO_74:
        0 GETUPVAL                         R2 0
        1 JUMPIF                           R2 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K0 ["current"]
        6 GETTABLEKS                       R3 R2 K1 ["status"]
        8 JUMPIFNOTEQKS                    R3 K2 ["ready"] ; [+4]
       10 GETTABLEKS                       R3 R2 K3 ["session"]
       12 JUMPIF                           R3 ; [+1]
       13 RETURN                           R0 0
       14 GETUPVAL                         R3 2
       15 GETTABLEKS                       R4 R2 K3 ["session"]
       17 JUMPIFEQ                         R3 R4 ; [+10]
       19 DUPTABLE                         R3 K10 [{["default"] = False, ["account"] = False, ["permissionRequests"] = False, ["allLoadedUniverses"] = False, ["universes"]}]
       20 NEWTABLE                         R4 0 0
       22 SETTABLEKS                       R4 R3 K9 ["universes"]
       24 SETUPVAL                         R3 3
       25 GETTABLEKS                       R3 R2 K3 ["session"]
       27 SETUPVAL                         R3 2
       28 JUMPIFNOTEQKS                    R0 K4 ["default"] ; [+6]
       30 GETUPVAL                         R3 3
       31 LOADB                            R4 1
       32 SETTABLEKS                       R4 R3 K4 ["default"]
       34 JUMP                             ; [+53]
       35 JUMPIFNOTEQKS                    R0 K6 ["account"] ; [+6]
       37 GETUPVAL                         R3 3
       38 LOADB                            R4 1
       39 SETTABLEKS                       R4 R3 K6 ["account"]
       41 JUMP                             ; [+46]
       42 JUMPIFNOTEQKS                    R0 K7 ["permissionRequests"] ; [+6]
       44 GETUPVAL                         R3 3
       45 LOADB                            R4 1
       46 SETTABLEKS                       R4 R3 K7 ["permissionRequests"]
       48 JUMP                             ; [+39]
       49 JUMPIFNOTEQKS                    R0 K11 ["universe"] ; [+22]
       51 FASTCALL1                        TYPEOF R1 ; [+3]
       52 MOVE                             R4 R1
       53 GETIMPORT                        R3 K13 [typeof]
       55 CALL                             R3 1 1
       56 JUMPIFNOTEQKS                    R3 K14 ["number"] ; [+15]
       58 LOADN                            R3 0
       59 JUMPIFNOTLT                      R3 R1 ; [+12]
       61 GETUPVAL                         R3 3
       62 GETTABLEKS                       R3 R3 K9 ["universes"]
       64 FASTCALL1                        TOSTRING R1 ; [+3]
       65 MOVE                             R5 R1
       66 GETIMPORT                        R4 K16 [tostring]
       68 CALL                             R4 1 1
       69 LOADB                            R5 1
       70 SETTABLE                         R5 R3 R4
       71 JUMP                             ; [+16]
       72 GETUPVAL                         R3 3
       73 LOADB                            R4 1
       74 SETTABLEKS                       R4 R3 K4 ["default"]
       76 GETUPVAL                         R3 3
       77 LOADB                            R4 1
       78 SETTABLEKS                       R4 R3 K6 ["account"]
       80 GETUPVAL                         R3 3
       81 LOADB                            R4 1
       82 SETTABLEKS                       R4 R3 K7 ["permissionRequests"]
       84 GETUPVAL                         R3 3
       85 LOADB                            R4 1
       86 SETTABLEKS                       R4 R3 K8 ["allLoadedUniverses"]
       88 GETTABLEKS                       R3 R2 K17 ["isSaving"]
       90 JUMPIF                           R3 ; [+48]
       91 GETUPVAL                         R4 4
       92 GETTABLEKS                       R4 R4 K0 ["current"]
       94 GETTABLEKS                       R4 R4 K18 ["key"]
       96 GETUPVAL                         R7 5
       97 GETTABLEKS                       R7 R7 K0 ["current"]
       99 GETTABLE                         R6 R7 R4
      100 ORK                              R5 R6 K19 [0]
      101 LOADN                            R6 0
      102 JUMPIFLT                         R6 R5 ; [+2]
      104 LOADB                            R3 0 +1
      105 LOADB                            R3 1
      106 JUMPIF                           R3 ; [+32]
      107 GETUPVAL                         R3 0
      108 JUMPIFNOT                        R3 ; [+30]
      109 GETUPVAL                         R3 6
      110 JUMPIF                           R3 ; [+28]
      111 GETUPVAL                         R4 3
      112 GETTABLEKS                       R3 R4 K4 ["default"]
      114 JUMPIF                           R3 ; [+18]
      115 GETTABLEKS                       R3 R4 K6 ["account"]
      117 JUMPIF                           R3 ; [+15]
      118 GETTABLEKS                       R3 R4 K7 ["permissionRequests"]
      120 JUMPIF                           R3 ; [+12]
      121 GETTABLEKS                       R3 R4 K8 ["allLoadedUniverses"]
      123 JUMPIF                           R3 ; [+9]
      124 GETIMPORT                        R5 K21 [next]
      126 GETTABLEKS                       R6 R4 K9 ["universes"]
      128 CALL                             R5 1 1
      129 JUMPIFNOTEQKNIL                  R5 ; [+2]
      131 LOADB                            R3 0 +1
      132 LOADB                            R3 1
      133 JUMPIFNOT                        R3 ; [+5]
      134 GETIMPORT                        R3 K24 [task.defer]
      136 GETUPVAL                         R4 7
      137 CALL                             R3 1 1
      138 SETUPVAL                         R3 6
      139 RETURN                           R0 0

PROTO_75:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["current"]
        5 GETUPVAL                         R1 2
        6 JUMPIFNOTEQ                      R0 R1 ; [+5]
        8 GETUPVAL                         R0 1
        9 LOADNIL                          R1
       10 SETTABLEKS                       R1 R0 K0 ["current"]
       12 GETUPVAL                         R0 3
       13 JUMPIFNOT                        R0 ; [+6]
       14 GETIMPORT                        R0 K3 [task.cancel]
       16 GETUPVAL                         R1 3
       17 CALL                             R0 1 0
       18 LOADNIL                          R0
       19 SETUPVAL                         R0 3
       20 GETUPVAL                         R0 4
       21 CALL                             R0 0 0
       22 RETURN                           R0 0

PROTO_76:
        0 DUPCLOSURE                       R0 K0 [PROTO_67]
        1 DUPCLOSURE                       R1 K1 [PROTO_68]
        2 LOADB                            R2 1
        3 DUPTABLE                         R3 K7 [{["default"] = 0, ["account"] = 0, ["permissionRequests"] = 0, ["universes"]}]
        4 NEWTABLE                         R4 0 0
        6 SETTABLEKS                       R4 R3 K6 ["universes"]
        8 LOADNIL                          R4
        9 DUPTABLE                         R5 K10 [{["default"] = False, ["account"] = False, ["permissionRequests"] = False, ["allLoadedUniverses"] = False, ["universes"]}]
       10 NEWTABLE                         R6 0 0
       12 SETTABLEKS                       R6 R5 K6 ["universes"]
       14 LOADNIL                          R6
       15 NEWCLOSURE                       R7 P2
       16 CAPTURE                          REF R4
       17 CAPTURE                          REF R2
       18 CAPTURE                          UPVAL U0
       19 CAPTURE                          REF R5
       20 CAPTURE                          REF R6
       21 CAPTURE                          UPVAL U1
       22 CAPTURE                          UPVAL U2
       23 CAPTURE                          UPVAL U3
       24 CAPTURE                          UPVAL U4
       25 CAPTURE                          VAL R3
       26 CAPTURE                          UPVAL U5
       27 CAPTURE                          UPVAL U6
       28 CAPTURE                          UPVAL U7
       29 CAPTURE                          UPVAL U8
       30 CAPTURE                          UPVAL U9
       31 CAPTURE                          UPVAL U10
       32 CAPTURE                          UPVAL U11
       33 CAPTURE                          UPVAL U12
       34 CAPTURE                          UPVAL U13
       35 CAPTURE                          UPVAL U14
       36 NEWCLOSURE                       R8 P3
       37 CAPTURE                          REF R2
       38 CAPTURE                          REF R4
       39 CAPTURE                          REF R5
       40 CAPTURE                          VAL R7
       41 GETUPVAL                         R9 15
       42 SETTABLEKS                       R8 R9 K11 ["current"]
       44 GETUPVAL                         R9 5
       45 GETTABLEKS                       R9 R9 K12 ["onPermissionsChanged"]
       47 NEWCLOSURE                       R10 P4
       48 CAPTURE                          REF R2
       49 CAPTURE                          UPVAL U0
       50 CAPTURE                          REF R6
       51 CAPTURE                          REF R5
       52 CAPTURE                          UPVAL U1
       53 CAPTURE                          UPVAL U2
       54 CAPTURE                          REF R4
       55 CAPTURE                          VAL R7
       56 CALL                             R9 1 1
       57 NEWCLOSURE                       R10 P5
       58 CAPTURE                          REF R2
       59 CAPTURE                          UPVAL U15
       60 CAPTURE                          VAL R8
       61 CAPTURE                          REF R4
       62 CAPTURE                          VAL R9
       63 CLOSEUPVALS                      R2
       64 RETURN                           R10 1

PROTO_77:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["status"]
        3 JUMPIFNOTEQKS                    R0 K1 ["ready"] ; [+29]
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K2 ["isSaving"]
        8 JUMPIF                           R0 ; [+24]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K3 ["current"]
       12 GETTABLEKS                       R1 R1 K4 ["key"]
       14 GETUPVAL                         R4 2
       15 GETTABLEKS                       R4 R4 K3 ["current"]
       17 GETTABLE                         R3 R4 R1
       18 ORK                              R2 R3 K5 [0]
       19 LOADN                            R3 0
       20 JUMPIFLT                         R3 R2 ; [+2]
       22 LOADB                            R0 0 +1
       23 LOADB                            R0 1
       24 JUMPIF                           R0 ; [+8]
       25 GETUPVAL                         R0 3
       26 GETTABLEKS                       R0 R0 K3 ["current"]
       28 JUMPIFNOT                        R0 ; [+4]
       29 GETUPVAL                         R0 3
       30 GETTABLEKS                       R0 R0 K3 ["current"]
       32 CALL                             R0 0 0
       33 RETURN                           R0 0

PROTO_78:
        0 GETTABLEKS                       R1 R0 K0 ["status"]
        2 JUMPIFNOTEQKS                    R1 K1 ["ready"] ; [+16]
        4 GETTABLEKS                       R1 R0 K2 ["generation"]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K3 ["current"]
        9 GETTABLEKS                       R2 R2 K4 ["count"]
       11 JUMPIFNOTEQ                      R1 R2 ; [+7]
       13 GETTABLEKS                       R1 R0 K5 ["isSaving"]
       15 JUMPIF                           R1 ; [+3]
       16 GETTABLEKS                       R1 R0 K6 ["draft"]
       18 JUMPIF                           R1 ; [+1]
       19 RETURN                           R0 1
       20 GETIMPORT                        R1 K9 [table.clone]
       22 MOVE                             R2 R0
       23 CALL                             R1 1 1
       24 GETUPVAL                         R2 1
       25 GETTABLEKS                       R3 R0 K6 ["draft"]
       27 CALL                             R2 1 1
       28 SETTABLEKS                       R2 R1 K6 ["draft"]
       30 LOADB                            R2 0
       31 SETTABLEKS                       R2 R1 K10 ["saveFailed"]
       33 LOADNIL                          R2
       34 SETTABLEKS                       R2 R1 K11 ["unreadable"]
       36 RETURN                           R1 1

PROTO_79:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 GETTABLEKS                       R2 R2 K1 ["key"]
        5 GETUPVAL                         R5 1
        6 GETTABLEKS                       R5 R5 K0 ["current"]
        8 GETTABLE                         R4 R5 R2
        9 ORK                              R3 R4 K2 [0]
       10 LOADN                            R4 0
       11 JUMPIFLT                         R4 R3 ; [+2]
       13 LOADB                            R1 0 +1
       14 LOADB                            R1 1
       15 JUMPIFNOT                        R1 ; [+1]
       16 RETURN                           R0 0
       17 GETUPVAL                         R1 2
       18 NEWCLOSURE                       R2 P0
       19 CAPTURE                          UPVAL U0
       20 CAPTURE                          VAL R0
       21 CALL                             R1 1 0
       22 RETURN                           R0 0

PROTO_80:
        0 GETTABLEKS                       R1 R0 K0 ["session"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQ                         R1 R2 ; [+2]
        5 RETURN                           R0 1
        6 GETIMPORT                        R1 K3 [table.clone]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 1
       10 GETIMPORT                        R2 K3 [table.clone]
       12 GETTABLEKS                       R3 R0 K4 ["experiencePermsLoaded"]
       14 CALL                             R2 1 1
       15 SETTABLEKS                       R2 R1 K4 ["experiencePermsLoaded"]
       17 GETTABLEKS                       R2 R1 K4 ["experiencePermsLoaded"]
       19 GETUPVAL                         R3 1
       20 DUPTABLE                         R4 K7 [{["status"] = "loading"}]
       21 SETTABLE                         R4 R2 R3
       22 RETURN                           R1 1

PROTO_81:
        0 GETTABLEKS                       R1 R0 K0 ["session"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQ                         R1 R2 ; [+2]
        5 RETURN                           R0 1
        6 GETUPVAL                         R1 1
        7 MOVE                             R2 R0
        8 NEWTABLE                         R3 1 0
       10 GETUPVAL                         R4 2
       11 GETUPVAL                         R5 3
       12 SETTABLE                         R5 R3 R4
       13 GETUPVAL                         R4 4
       14 CALL                             R1 3 1
       15 RETURN                           R1 1

PROTO_82:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 GETUPVAL                         R3 1
        4 GETTABLE                         R1 R2 R3
        5 GETUPVAL                         R2 2
        6 JUMPIFNOTEQ                      R1 R2 ; [+7]
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K0 ["current"]
       11 GETUPVAL                         R2 1
       12 LOADNIL                          R3
       13 SETTABLE                         R3 R1 R2
       14 GETUPVAL                         R1 3
       15 NEWCLOSURE                       R2 P0
       16 CAPTURE                          UPVAL U2
       17 CAPTURE                          UPVAL U4
       18 CAPTURE                          UPVAL U1
       19 CAPTURE                          VAL R0
       20 CAPTURE                          UPVAL U5
       21 CALL                             R1 1 0
       22 RETURN                           R0 0

PROTO_83:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 GETTABLEKS                       R2 R1 K1 ["loadedCreator"]
        5 GETTABLEKS                       R3 R1 K2 ["session"]
        7 GETTABLEKS                       R5 R1 K3 ["experiencePermsLoaded"]
        9 GETTABLE                         R4 R5 R0
       10 GETTABLEKS                       R5 R1 K4 ["status"]
       12 JUMPIFNOTEQKS                    R5 K5 ["ready"] ; [+6]
       14 GETTABLEKS                       R5 R1 K6 ["isSaving"]
       16 JUMPIF                           R5 ; [+2]
       17 JUMPIFNOT                        R2 ; [+1]
       18 JUMPIF                           R3 ; [+1]
       19 RETURN                           R0 0
       20 JUMPIFNOT                        R4 ; [+4]
       21 GETTABLEKS                       R5 R4 K4 ["status"]
       23 JUMPIFNOTEQKS                    R5 K7 ["failed"] ; [+7]
       25 GETUPVAL                         R6 1
       26 GETTABLEKS                       R6 R6 K0 ["current"]
       28 GETTABLE                         R5 R6 R0
       29 JUMPIFNOTEQ                      R5 R3 ; [+2]
       31 RETURN                           R0 0
       32 GETUPVAL                         R5 1
       33 GETTABLEKS                       R5 R5 K0 ["current"]
       35 SETTABLE                         R3 R5 R0
       36 GETUPVAL                         R5 2
       37 NEWCLOSURE                       R6 P0
       38 CAPTURE                          VAL R3
       39 CAPTURE                          VAL R0
       40 CALL                             R5 1 0
       41 GETUPVAL                         R5 3
       42 GETUPVAL                         R6 4
       43 FASTCALL1                        TONUMBER R0 ; [+3]
       44 MOVE                             R8 R0
       45 GETIMPORT                        R7 K9 [tonumber]
       47 CALL                             R7 1 1
       48 MOVE                             R8 R2
       49 GETUPVAL                         R9 5
       50 CALL                             R5 4 1
       51 NEWCLOSURE                       R7 P1
       52 CAPTURE                          UPVAL U1
       53 CAPTURE                          VAL R0
       54 CAPTURE                          VAL R3
       55 CAPTURE                          UPVAL U2
       56 CAPTURE                          UPVAL U6
       57 CAPTURE                          UPVAL U5
       58 NAMECALL                         R5 R5 K10 ["andThen"]
       60 CALL                             R5 2 0
       61 RETURN                           R0 0

PROTO_84:
        0 GETTABLEKS                       R1 R0 K0 ["session"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQ                         R1 R2 ; [+2]
        5 RETURN                           R0 1
        6 GETIMPORT                        R1 K3 [table.clone]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 1
       10 LOADB                            R2 1
       11 SETTABLEKS                       R2 R1 K4 ["isSaving"]
       13 LOADB                            R2 0
       14 SETTABLEKS                       R2 R1 K5 ["saveFailed"]
       16 LOADNIL                          R2
       17 SETTABLEKS                       R2 R1 K6 ["unreadable"]
       19 RETURN                           R1 1

PROTO_85:
        0 ADDK                             R1 R0 K0 [1]
        1 RETURN                           R1 1

PROTO_86:
        0 GETTABLEKS                       R1 R0 K0 ["session"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQ                         R1 R2 ; [+2]
        5 RETURN                           R0 1
        6 GETUPVAL                         R1 1
        7 MOVE                             R2 R0
        8 GETUPVAL                         R3 2
        9 GETUPVAL                         R4 3
       10 GETUPVAL                         R5 4
       11 CALL                             R1 4 1
       12 GETUPVAL                         R3 3
       13 JUMPIF                           R3 ; [+4]
       14 GETUPVAL                         R4 5
       15 LENGTH                           R3 R4
       16 JUMPIFNOTEQKN                    R3 K1 [0] ; [+3]
       18 LOADNIL                          R2
       19 JUMP                             ; [+1]
       20 GETUPVAL                         R2 5
       21 SETTABLEKS                       R2 R1 K2 ["unreadable"]
       23 RETURN                           R1 1

PROTO_87:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U3
        6 CAPTURE                          UPVAL U4
        7 CAPTURE                          UPVAL U5
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_88:
        0 GETTABLEKS                       R2 R0 K0 ["session"]
        2 GETUPVAL                         R3 0
        3 JUMPIFNOTEQ                      R2 R3 ; [+11]
        5 GETTABLEKS                       R2 R0 K1 ["generation"]
        7 DUPTABLE                         R1 K8 [{["status"] = "failed", ["generation"], ["experiencePermsLoaded"], ["isSaving"] = False, ["saveFailed"] = False}]
        8 SETTABLEKS                       R2 R1 K1 ["generation"]
       10 NEWTABLE                         R3 0 0
       12 SETTABLEKS                       R3 R1 K4 ["experiencePermsLoaded"]
       14 RETURN                           R1 1
       15 MOVE                             R1 R0
       16 RETURN                           R1 1

PROTO_89:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["Background agents permissions failed to load: %*"]
        3 MOVE                             R4 R0
        4 NAMECALL                         R2 R2 K3 ["format"]
        6 CALL                             R2 2 1
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 0
        9 NEWCLOSURE                       R2 P0
       10 CAPTURE                          UPVAL U1
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_90:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 GETUPVAL                         R2 1
        4 GETTABLE                         R3 R1 R2
        5 SUBK                             R3 R3 K1 [1]
        6 SETTABLE                         R3 R1 R2
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K0 ["current"]
       10 GETTABLEKS                       R1 R1 K2 ["count"]
       12 GETUPVAL                         R2 3
       13 JUMPIFEQ                         R1 R2 ; [+25]
       15 GETUPVAL                         R1 2
       16 GETTABLEKS                       R1 R1 K0 ["current"]
       18 GETTABLEKS                       R1 R1 K3 ["key"]
       20 GETUPVAL                         R2 1
       21 JUMPIFNOTEQ                      R1 R2 ; [+16]
       23 GETUPVAL                         R2 1
       24 GETUPVAL                         R5 0
       25 GETTABLEKS                       R5 R5 K0 ["current"]
       27 GETTABLE                         R4 R5 R2
       28 ORK                              R3 R4 K4 [0]
       29 LOADN                            R4 0
       30 JUMPIFLT                         R4 R3 ; [+2]
       32 LOADB                            R1 0 +1
       33 LOADB                            R1 1
       34 JUMPIF                           R1 ; [+3]
       35 GETUPVAL                         R1 4
       36 DUPCLOSURE                       R2 K5 [PROTO_85]
       37 CALL                             R1 1 0
       38 RETURN                           R0 0
       39 GETUPVAL                         R1 5
       40 GETUPVAL                         R2 6
       41 GETUPVAL                         R3 7
       42 GETUPVAL                         R4 8
       43 GETUPVAL                         R5 9
       44 GETUPVAL                         R6 10
       45 CALL                             R1 5 1
       46 NEWCLOSURE                       R3 P1
       47 CAPTURE                          UPVAL U11
       48 CAPTURE                          UPVAL U12
       49 CAPTURE                          UPVAL U13
       50 CAPTURE                          VAL R0
       51 CAPTURE                          UPVAL U10
       52 CAPTURE                          UPVAL U14
       53 NEWCLOSURE                       R4 P2
       54 CAPTURE                          UPVAL U11
       55 CAPTURE                          UPVAL U12
       56 NAMECALL                         R1 R1 K6 ["andThen"]
       58 CALL                             R1 3 0
       59 RETURN                           R0 0

PROTO_91:
        0 GETTABLEKS                       R1 R0 K0 ["session"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQ                         R1 R2 ; [+2]
        5 RETURN                           R0 1
        6 GETUPVAL                         R1 1
        7 MOVE                             R2 R0
        8 GETUPVAL                         R3 2
        9 GETUPVAL                         R4 3
       10 CALL                             R1 3 1
       11 RETURN                           R1 1

PROTO_92:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U3
        6 CALL                             R1 1 0
        7 NEWTABLE                         R1 0 2
        9 GETUPVAL                         R4 4
       10 GETTABLEKS                       R4 R4 K0 ["experiences"]
       12 GETUPVAL                         R5 4
       13 GETTABLEKS                       R5 R5 K1 ["sharedExperiences"]
       15 SETLIST                          R1 R4 2 [1]
       17 LOADNIL                          R2
       18 LOADNIL                          R3
       19 FORGPREP                         R1
       20 MOVE                             R6 R5
       21 LOADNIL                          R7
       22 LOADNIL                          R8
       23 FORGPREP                         R6
       24 GETTABLEKS                       R13 R10 K2 ["id"]
       26 FASTCALL1                        TOSTRING R13 ; [+2]
       27 GETIMPORT                        R12 K4 [tostring]
       29 CALL                             R12 1 1
       30 GETTABLE                         R11 R0 R12
       31 JUMPIFNOT                        R11 ; [+12]
       32 GETTABLEKS                       R12 R11 K5 ["status"]
       34 JUMPIFNOTEQKS                    R12 K6 ["failed"] ; [+9]
       36 GETUPVAL                         R13 5
       37 GETTABLEKS                       R14 R10 K7 ["name"]
       39 FASTCALL2                        TABLE_INSERT R13 R14 ; [+3]
       41 GETIMPORT                        R12 K10 [table.insert]
       43 CALL                             R12 2 0
       44 FORGLOOP                         R6 2 ; [-21]
       46 FORGLOOP                         R1 2 ; [-27]
       48 GETUPVAL                         R2 5
       49 LENGTH                           R1 R2
       50 LOADN                            R2 0
       51 JUMPIFNOTLT                      R2 R1 ; [+15]
       53 GETUPVAL                         R1 6
       54 GETTABLEKS                       R1 R1 K11 ["reject"]
       56 LOADK                            R2 K12 ["%* couldn't be read"]
       57 GETIMPORT                        R4 K14 [table.concat]
       59 GETUPVAL                         R5 5
       60 LOADK                            R6 K15 [", "]
       61 CALL                             R4 2 1
       62 NAMECALL                         R2 R2 K16 ["format"]
       64 CALL                             R2 2 1
       65 CALL                             R1 1 -1
       66 RETURN                           R1 -1
       67 GETUPVAL                         R1 2
       68 GETUPVAL                         R2 7
       69 MOVE                             R3 R0
       70 GETUPVAL                         R4 3
       71 CALL                             R1 3 1
       72 GETUPVAL                         R2 8
       73 GETUPVAL                         R3 4
       74 GETTABLEKS                       R4 R1 K17 ["experiencePermsLoaded"]
       76 GETTABLEKS                       R5 R1 K18 ["baseline"]
       78 GETTABLEKS                       R6 R1 K19 ["draft"]
       80 GETUPVAL                         R7 3
       81 CALL                             R2 5 1
       82 GETUPVAL                         R3 10
       83 MOVE                             R4 R2
       84 CALL                             R3 1 1
       85 SETUPVAL                         R3 9
       86 GETTABLEKS                       R4 R2 K20 ["allowPermissionRequests"]
       88 JUMPIFNOTEQKNIL                  R4 ; [+2]
       90 LOADB                            R3 0 +1
       91 LOADB                            R3 1
       92 SETUPVAL                         R3 11
       93 GETUPVAL                         R3 12
       94 GETUPVAL                         R4 13
       95 MOVE                             R5 R2
       96 CALL                             R3 2 1
       97 RETURN                           R3 1

PROTO_93:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_94:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["Background agents permissions failed to save: %*"]
        3 MOVE                             R4 R0
        4 NAMECALL                         R2 R2 K3 ["format"]
        6 CALL                             R2 2 1
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 0
        9 LOADB                            R2 0
       10 CALL                             R1 1 0
       11 RETURN                           R0 0

PROTO_95:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETTABLEKS                       R1 R0 K1 ["loadedCreator"]
        5 GETTABLEKS                       R2 R0 K2 ["baseline"]
        7 GETTABLEKS                       R3 R0 K3 ["draft"]
        9 GETTABLEKS                       R4 R0 K4 ["session"]
       11 GETTABLEKS                       R5 R0 K5 ["status"]
       13 JUMPIFNOTEQKS                    R5 K6 ["ready"] ; [+36]
       15 GETTABLEKS                       R5 R0 K7 ["isSaving"]
       17 JUMPIF                           R5 ; [+32]
       18 JUMPIFNOT                        R1 ; [+31]
       19 JUMPIFNOT                        R2 ; [+30]
       20 JUMPIFNOT                        R3 ; [+29]
       21 JUMPIFNOT                        R4 ; [+28]
       22 GETUPVAL                         R6 1
       23 GETUPVAL                         R9 2
       24 GETTABLEKS                       R9 R9 K0 ["current"]
       26 GETTABLE                         R8 R9 R6
       27 ORK                              R7 R8 K8 [0]
       28 LOADN                            R8 0
       29 JUMPIFLT                         R8 R7 ; [+2]
       31 LOADB                            R5 0 +1
       32 LOADB                            R5 1
       33 JUMPIF                           R5 ; [+16]
       34 GETTABLEKS                       R6 R0 K9 ["experiencePermsLoaded"]
       36 MOVE                             R7 R6
       37 LOADNIL                          R8
       38 LOADNIL                          R9
       39 FORGPREP                         R7
       40 GETTABLEKS                       R12 R11 K5 ["status"]
       42 JUMPIFNOTEQKS                    R12 K10 ["loading"] ; [+3]
       44 LOADB                            R5 1
       45 JUMP                             ; [+3]
       46 FORGLOOP                         R7 2 ; [-7]
       48 LOADB                            R5 0
       49 JUMPIFNOT                        R5 ; [+1]
       50 RETURN                           R0 0
       51 GETTABLEKS                       R5 R0 K11 ["generation"]
       53 GETUPVAL                         R6 3
       54 GETTABLEKS                       R7 R6 K0 ["current"]
       56 ADDK                             R7 R7 K12 [1]
       57 SETTABLEKS                       R7 R6 K0 ["current"]
       59 GETUPVAL                         R6 2
       60 GETTABLEKS                       R6 R6 K0 ["current"]
       62 GETUPVAL                         R7 1
       63 GETUPVAL                         R11 2
       64 GETTABLEKS                       R11 R11 K0 ["current"]
       66 GETUPVAL                         R12 1
       67 GETTABLE                         R10 R11 R12
       68 ORK                              R9 R10 K8 [0]
       69 ADDK                             R8 R9 K12 [1]
       70 SETTABLE                         R8 R6 R7
       71 GETIMPORT                        R6 K15 [table.clone]
       73 MOVE                             R7 R0
       74 CALL                             R6 1 1
       75 LOADB                            R7 1
       76 SETTABLEKS                       R7 R6 K7 ["isSaving"]
       78 LOADB                            R7 0
       79 SETTABLEKS                       R7 R6 K16 ["saveFailed"]
       81 LOADNIL                          R7
       82 SETTABLEKS                       R7 R6 K17 ["unreadable"]
       84 GETUPVAL                         R7 4
       85 NEWCLOSURE                       R8 P0
       86 CAPTURE                          VAL R4
       87 CALL                             R7 1 0
       88 NEWTABLE                         R7 0 0
       90 LOADB                            R8 0
       91 NEWTABLE                         R9 0 0
       93 NEWCLOSURE                       R10 P1
       94 CAPTURE                          UPVAL U2
       95 CAPTURE                          UPVAL U1
       96 CAPTURE                          UPVAL U5
       97 CAPTURE                          VAL R5
       98 CAPTURE                          UPVAL U6
       99 CAPTURE                          UPVAL U7
      100 CAPTURE                          UPVAL U8
      101 CAPTURE                          VAL R1
      102 CAPTURE                          REF R7
      103 CAPTURE                          REF R8
      104 CAPTURE                          UPVAL U9
      105 CAPTURE                          UPVAL U4
      106 CAPTURE                          VAL R4
      107 CAPTURE                          UPVAL U10
      108 CAPTURE                          VAL R9
      109 GETUPVAL                         R11 11
      110 GETTABLEKS                       R12 R0 K9 ["experiencePermsLoaded"]
      112 MOVE                             R13 R3
      113 CALL                             R11 2 1
      114 GETUPVAL                         R13 8
      115 GETUPVAL                         R14 9
      116 GETUPVAL                         R15 12
      117 GETUPVAL                         R16 13
      118 MOVE                             R17 R13
      119 MOVE                             R18 R11
      120 MOVE                             R19 R1
      121 MOVE                             R20 R14
      122 CALL                             R16 4 1
      123 NEWCLOSURE                       R18 P2
      124 CAPTURE                          VAL R11
      125 CAPTURE                          UPVAL U14
      126 CAPTURE                          VAL R15
      127 CAPTURE                          UPVAL U13
      128 CAPTURE                          VAL R13
      129 CAPTURE                          VAL R1
      130 CAPTURE                          VAL R14
      131 NAMECALL                         R16 R16 K18 ["andThen"]
      133 CALL                             R16 2 1
      134 MOVE                             R12 R16
      135 NEWCLOSURE                       R14 P3
      136 CAPTURE                          UPVAL U4
      137 CAPTURE                          VAL R4
      138 CAPTURE                          UPVAL U15
      139 CAPTURE                          UPVAL U9
      140 CAPTURE                          VAL R1
      141 CAPTURE                          VAL R9
      142 CAPTURE                          UPVAL U14
      143 CAPTURE                          VAL R6
      144 CAPTURE                          UPVAL U16
      145 CAPTURE                          REF R7
      146 CAPTURE                          UPVAL U17
      147 CAPTURE                          REF R8
      148 CAPTURE                          UPVAL U18
      149 CAPTURE                          UPVAL U8
      150 NAMECALL                         R12 R12 K18 ["andThen"]
      152 CALL                             R12 2 1
      153 NEWCLOSURE                       R14 P4
      154 CAPTURE                          VAL R10
      155 NEWCLOSURE                       R15 P5
      156 CAPTURE                          VAL R10
      157 NAMECALL                         R12 R12 K18 ["andThen"]
      159 CALL                             R12 3 0
      160 CLOSEUPVALS                      R7
      161 RETURN                           R0 0

PROTO_96:
        0 GETTABLEKS                       R1 R0 K0 ["status"]
        2 JUMPIFNOTEQKS                    R1 K1 ["ready"] ; [+13]
        4 GETTABLEKS                       R1 R0 K2 ["generation"]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K3 ["current"]
        9 GETTABLEKS                       R2 R2 K4 ["count"]
       11 JUMPIFNOTEQ                      R1 R2 ; [+4]
       13 GETTABLEKS                       R1 R0 K5 ["isSaving"]
       15 JUMPIFNOT                        R1 ; [+1]
       16 RETURN                           R0 1
       17 GETIMPORT                        R1 K8 [table.clone]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 1
       21 GETTABLEKS                       R2 R0 K9 ["baseline"]
       23 SETTABLEKS                       R2 R1 K10 ["draft"]
       25 LOADB                            R2 0
       26 SETTABLEKS                       R2 R1 K11 ["saveFailed"]
       28 LOADNIL                          R2
       29 SETTABLEKS                       R2 R1 K12 ["unreadable"]
       31 RETURN                           R1 1

PROTO_97:
        0 GETUPVAL                         R0 0
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U1
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_98:
        0 ADDK                             R1 R0 K0 [1]
        1 RETURN                           R1 1

PROTO_99:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_98]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_100:
        0 GETTABLEKS                       R2 R0 K0 ["session"]
        2 GETUPVAL                         R3 0
        3 JUMPIFNOTEQ                      R2 R3 ; [+6]
        5 GETUPVAL                         R1 1
        6 MOVE                             R2 R0
        7 DUPTABLE                         R3 K3 [{["status"] = "loading"}]
        8 CALL                             R1 2 1
        9 RETURN                           R1 1
       10 MOVE                             R1 R0
       11 RETURN                           R1 1

PROTO_101:
        0 GETTABLEKS                       R2 R0 K0 ["session"]
        2 GETUPVAL                         R3 0
        3 JUMPIFNOTEQ                      R2 R3 ; [+6]
        5 GETUPVAL                         R1 1
        6 MOVE                             R2 R0
        7 GETUPVAL                         R3 2
        8 CALL                             R1 2 1
        9 RETURN                           R1 1
       10 MOVE                             R1 R0
       11 RETURN                           R1 1

PROTO_102:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          VAL R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_103:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETTABLEKS                       R1 R0 K1 ["loadedCreator"]
        5 GETTABLEKS                       R2 R0 K2 ["session"]
        7 GETTABLEKS                       R3 R0 K3 ["status"]
        9 JUMPIFNOTEQKS                    R3 K4 ["ready"] ; [+12]
       11 GETTABLEKS                       R3 R0 K5 ["isSaving"]
       13 JUMPIF                           R3 ; [+8]
       14 JUMPIFNOT                        R2 ; [+7]
       15 JUMPIFNOT                        R1 ; [+6]
       16 GETTABLEKS                       R3 R1 K6 ["permissionRequests"]
       18 GETTABLEKS                       R3 R3 K3 ["status"]
       20 JUMPIFEQKS                       R3 K7 ["failed"] ; [+2]
       22 RETURN                           R0 0
       23 GETUPVAL                         R3 1
       24 NEWCLOSURE                       R4 P0
       25 CAPTURE                          VAL R2
       26 CAPTURE                          UPVAL U2
       27 CALL                             R3 1 0
       28 GETUPVAL                         R3 3
       29 GETUPVAL                         R4 4
       30 CALL                             R3 1 1
       31 NEWCLOSURE                       R5 P1
       32 CAPTURE                          UPVAL U1
       33 CAPTURE                          VAL R2
       34 CAPTURE                          UPVAL U2
       35 NAMECALL                         R3 R3 K8 ["andThen"]
       37 CALL                             R3 2 0
       38 RETURN                           R0 0

PROTO_104:
        0 NEWTABLE                         R0 0 0
        2 NEWTABLE                         R1 0 0
        4 GETUPVAL                         R2 0
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 GETTABLEKS                       R7 R6 K0 ["status"]
       10 SETTABLE                         R7 R0 R5
       11 GETTABLEKS                       R7 R6 K1 ["canManage"]
       13 JUMPIFNOT                        R7 ; [+2]
       14 LOADB                            R7 1
       15 SETTABLE                         R7 R1 R5
       16 FORGLOOP                         R2 2 ; [-9]
       18 DUPTABLE                         R2 K4 [{"experienceStatus", "manageable"}]
       19 SETTABLEKS                       R0 R2 K2 ["experienceStatus"]
       21 SETTABLEKS                       R1 R2 K3 ["manageable"]
       23 RETURN                           R2 1

PROTO_105:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getAssistantPermissionsBridge"]
        3 CALL                             R2 0 1
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["useRef"]
        7 LOADNIL                          R4
        8 CALL                             R3 1 1
        9 GETTABLEKS                       R4 R3 K2 ["current"]
       11 JUMPIF                           R4 ; [+7]
       12 GETUPVAL                         R4 2
       13 GETTABLEKS                       R4 R4 K3 ["new"]
       15 MOVE                             R5 R2
       16 CALL                             R4 1 1
       17 SETTABLEKS                       R4 R3 K2 ["current"]
       19 GETTABLEKS                       R4 R3 K2 ["current"]
       21 GETUPVAL                         R5 1
       22 GETTABLEKS                       R5 R5 K4 ["useState"]
       24 GETUPVAL                         R6 3
       25 CALL                             R5 1 2
       26 GETUPVAL                         R7 1
       27 GETTABLEKS                       R7 R7 K4 ["useState"]
       29 LOADN                            R8 0
       30 CALL                             R7 1 2
       31 GETTABLEKS                       R10 R0 K5 ["creatorType"]
       33 GETIMPORT                        R11 K9 [Enum.CreatorType.Group]
       35 JUMPIFEQ                         R10 R11 ; [+2]
       37 LOADB                            R9 0 +1
       38 LOADB                            R9 1
       39 LOADK                            R10 K10 ["%*:%*"]
       40 GETTABLEKS                       R12 R0 K5 ["creatorType"]
       42 GETTABLEKS                       R13 R0 K11 ["id"]
       44 NAMECALL                         R10 R10 K12 ["format"]
       46 CALL                             R10 3 1
       47 GETUPVAL                         R11 1
       48 GETTABLEKS                       R11 R11 K1 ["useRef"]
       50 DUPTABLE                         R12 K16 [{["key"], ["count"] = 0}]
       51 SETTABLEKS                       R10 R12 K13 ["key"]
       53 CALL                             R11 1 1
       54 GETTABLEKS                       R12 R11 K2 ["current"]
       56 GETTABLEKS                       R12 R12 K13 ["key"]
       58 JUMPIFEQ                         R12 R10 ; [+13]
       60 DUPTABLE                         R12 K17 [{"key", "count"}]
       61 SETTABLEKS                       R10 R12 K13 ["key"]
       63 GETTABLEKS                       R14 R11 K2 ["current"]
       65 GETTABLEKS                       R14 R14 K14 ["count"]
       67 ADDK                             R13 R14 K18 [1]
       68 SETTABLEKS                       R13 R12 K14 ["count"]
       70 SETTABLEKS                       R12 R11 K2 ["current"]
       72 GETTABLEKS                       R12 R11 K2 ["current"]
       74 GETTABLEKS                       R12 R12 K14 ["count"]
       76 GETUPVAL                         R13 1
       77 GETTABLEKS                       R13 R13 K1 ["useRef"]
       79 NEWTABLE                         R14 0 0
       81 CALL                             R13 1 1
       82 GETTABLEKS                       R15 R5 K19 ["status"]
       84 JUMPIFEQKS                       R15 K20 ["loading"] ; [+5]
       86 GETTABLEKS                       R15 R5 K21 ["generation"]
       88 JUMPIFNOTEQ                      R15 R12 ; [+3]
       90 MOVE                             R14 R5
       91 JUMP                             ; [+1]
       92 GETUPVAL                         R14 3
       93 GETUPVAL                         R15 1
       94 GETTABLEKS                       R15 R15 K1 ["useRef"]
       96 MOVE                             R16 R14
       97 CALL                             R15 1 1
       98 SETTABLEKS                       R14 R15 K2 ["current"]
      100 GETUPVAL                         R16 1
      101 GETTABLEKS                       R16 R16 K1 ["useRef"]
      103 NEWTABLE                         R17 0 0
      105 CALL                             R16 1 1
      106 GETUPVAL                         R17 1
      107 GETTABLEKS                       R17 R17 K1 ["useRef"]
      109 LOADN                            R18 0
      110 CALL                             R17 1 1
      111 GETUPVAL                         R18 1
      112 GETTABLEKS                       R18 R18 K1 ["useRef"]
      114 LOADNIL                          R19
      115 CALL                             R18 1 1
      116 NEWCLOSURE                       R19 P0
      117 CAPTURE                          VAL R13
      118 GETUPVAL                         R20 1
      119 GETTABLEKS                       R20 R20 K1 ["useRef"]
      121 NEWTABLE                         R21 0 0
      123 CALL                             R20 1 1
      124 GETUPVAL                         R21 1
      125 GETTABLEKS                       R21 R21 K22 ["useEffect"]
      127 NEWCLOSURE                       R22 P1
      128 CAPTURE                          VAL R20
      129 NEWTABLE                         R23 0 0
      131 CALL                             R21 2 0
      132 NEWCLOSURE                       R21 P2
      133 CAPTURE                          UPVAL U4
      134 CAPTURE                          VAL R20
      135 GETUPVAL                         R22 1
      136 GETTABLEKS                       R22 R22 K22 ["useEffect"]
      138 NEWCLOSURE                       R23 P3
      139 CAPTURE                          VAL R6
      140 CAPTURE                          UPVAL U3
      141 CAPTURE                          UPVAL U5
      142 CAPTURE                          VAL R4
      143 CAPTURE                          VAL R0
      144 CAPTURE                          VAL R9
      145 CAPTURE                          VAL R1
      146 CAPTURE                          UPVAL U6
      147 CAPTURE                          VAL R12
      148 NEWTABLE                         R24 0 4
      150 GETTABLEKS                       R25 R0 K5 ["creatorType"]
      152 GETTABLEKS                       R26 R0 K11 ["id"]
      154 MOVE                             R27 R7
      155 MOVE                             R28 R1
      156 SETLIST                          R24 R25 4 [1]
      158 CALL                             R22 2 0
      159 GETUPVAL                         R22 1
      160 GETTABLEKS                       R22 R22 K22 ["useEffect"]
      162 NEWCLOSURE                       R23 P4
      163 CAPTURE                          VAL R15
      164 CAPTURE                          VAL R11
      165 CAPTURE                          VAL R13
      166 CAPTURE                          VAL R16
      167 CAPTURE                          VAL R17
      168 CAPTURE                          VAL R4
      169 CAPTURE                          VAL R1
      170 CAPTURE                          UPVAL U7
      171 CAPTURE                          UPVAL U8
      172 CAPTURE                          UPVAL U9
      173 CAPTURE                          UPVAL U10
      174 CAPTURE                          UPVAL U11
      175 CAPTURE                          UPVAL U2
      176 CAPTURE                          VAL R6
      177 CAPTURE                          UPVAL U12
      178 CAPTURE                          VAL R18
      179 NEWTABLE                         R24 0 1
      181 MOVE                             R25 R1
      182 SETLIST                          R24 R25 1 [1]
      184 CALL                             R22 2 0
      185 GETUPVAL                         R22 1
      186 GETTABLEKS                       R22 R22 K22 ["useEffect"]
      188 NEWCLOSURE                       R23 P5
      189 CAPTURE                          VAL R14
      190 CAPTURE                          VAL R11
      191 CAPTURE                          VAL R13
      192 CAPTURE                          VAL R18
      193 NEWTABLE                         R24 0 3
      195 GETTABLEKS                       R25 R14 K19 ["status"]
      197 GETTABLEKS                       R26 R14 K23 ["isSaving"]
      199 GETTABLEKS                       R27 R14 K24 ["experiencePermsLoaded"]
      201 SETLIST                          R24 R25 3 [1]
      203 CALL                             R22 2 0
      204 GETUPVAL                         R22 1
      205 GETTABLEKS                       R22 R22 K25 ["useCallback"]
      207 NEWCLOSURE                       R23 P6
      208 CAPTURE                          VAL R11
      209 CAPTURE                          VAL R13
      210 CAPTURE                          VAL R6
      211 NEWTABLE                         R24 0 0
      213 CALL                             R22 2 1
      214 GETUPVAL                         R23 1
      215 GETTABLEKS                       R23 R23 K25 ["useCallback"]
      217 NEWCLOSURE                       R24 P7
      218 CAPTURE                          VAL R15
      219 CAPTURE                          VAL R16
      220 CAPTURE                          VAL R6
      221 CAPTURE                          UPVAL U13
      222 CAPTURE                          VAL R4
      223 CAPTURE                          VAL R1
      224 CAPTURE                          UPVAL U14
      225 NEWTABLE                         R25 0 1
      227 MOVE                             R26 R1
      228 SETLIST                          R25 R26 1 [1]
      230 CALL                             R23 2 1
      231 GETUPVAL                         R24 1
      232 GETTABLEKS                       R24 R24 K25 ["useCallback"]
      234 NEWCLOSURE                       R25 P8
      235 CAPTURE                          VAL R15
      236 CAPTURE                          VAL R10
      237 CAPTURE                          VAL R13
      238 CAPTURE                          VAL R17
      239 CAPTURE                          VAL R6
      240 CAPTURE                          VAL R11
      241 CAPTURE                          VAL R8
      242 CAPTURE                          UPVAL U15
      243 CAPTURE                          VAL R4
      244 CAPTURE                          VAL R1
      245 CAPTURE                          UPVAL U16
      246 CAPTURE                          UPVAL U17
      247 CAPTURE                          VAL R21
      248 CAPTURE                          UPVAL U10
      249 CAPTURE                          UPVAL U8
      250 CAPTURE                          UPVAL U14
      251 CAPTURE                          UPVAL U18
      252 CAPTURE                          UPVAL U19
      253 CAPTURE                          UPVAL U20
      254 NEWTABLE                         R26 0 2
      256 MOVE                             R27 R1
      257 MOVE                             R28 R10
      258 SETLIST                          R26 R27 2 [1]
      260 CALL                             R24 2 1
      261 GETUPVAL                         R25 1
      262 GETTABLEKS                       R25 R25 K25 ["useCallback"]
      264 NEWCLOSURE                       R26 P9
      265 CAPTURE                          VAL R6
      266 CAPTURE                          VAL R11
      267 NEWTABLE                         R27 0 0
      269 CALL                             R25 2 1
      270 GETUPVAL                         R26 1
      271 GETTABLEKS                       R26 R26 K25 ["useCallback"]
      273 NEWCLOSURE                       R27 P10
      274 CAPTURE                          VAL R8
      275 NEWTABLE                         R28 0 0
      277 CALL                             R26 2 1
      278 GETUPVAL                         R27 1
      279 GETTABLEKS                       R27 R27 K25 ["useCallback"]
      281 NEWCLOSURE                       R28 P11
      282 CAPTURE                          VAL R15
      283 CAPTURE                          VAL R6
      284 CAPTURE                          UPVAL U21
      285 CAPTURE                          UPVAL U11
      286 CAPTURE                          VAL R4
      287 NEWTABLE                         R29 0 0
      289 CALL                             R27 2 1
      290 GETTABLEKS                       R28 R14 K24 ["experiencePermsLoaded"]
      292 GETUPVAL                         R29 1
      293 GETTABLEKS                       R29 R29 K26 ["useMemo"]
      295 NEWCLOSURE                       R30 P12
      296 CAPTURE                          VAL R28
      297 NEWTABLE                         R31 0 1
      299 MOVE                             R32 R28
      300 SETLIST                          R31 R32 1 [1]
      302 CALL                             R29 2 1
      303 GETTABLEKS                       R30 R14 K27 ["loadedCreator"]
      305 GETTABLEKS                       R31 R14 K23 ["isSaving"]
      307 JUMPIF                           R31 ; [+9]
      308 GETTABLEKS                       R34 R13 K2 ["current"]
      310 GETTABLE                         R33 R34 R10
      311 ORK                              R32 R33 K15 [0]
      312 LOADN                            R33 0
      313 JUMPIFLT                         R33 R32 ; [+2]
      315 LOADB                            R31 0 +1
      316 LOADB                            R31 1
      317 LOADB                            R32 0
      318 GETTABLEKS                       R33 R14 K28 ["draft"]
      320 JUMPIFEQKNIL                     R33 ; [+15]
      322 LOADB                            R32 0
      323 GETTABLEKS                       R33 R14 K29 ["baseline"]
      325 JUMPIFEQKNIL                     R33 ; [+10]
      327 GETUPVAL                         R33 22
      328 GETTABLEKS                       R33 R33 K30 ["equals"]
      330 GETTABLEKS                       R34 R14 K28 ["draft"]
      332 GETTABLEKS                       R35 R14 K29 ["baseline"]
      334 CALL                             R33 2 1
      335 NOT                              R32 R33
      336 DUPTABLE                         R33 K49 [{"status", "draft", "experiences", "sharedExperiences", "experienceStatus", "manageable", "isGroup", "isSaving", "saveFailed", "unreadableExperiences", "isDirty", "isListTruncated", "isSharedListTruncated", "canSave", "setDraft", "save", "cancel", "retry", "loadExperience", "permissionRequestsStatus", "retryPermissionRequests"}]
      337 GETTABLEKS                       R34 R14 K19 ["status"]
      339 SETTABLEKS                       R34 R33 K19 ["status"]
      341 GETTABLEKS                       R34 R14 K28 ["draft"]
      343 SETTABLEKS                       R34 R33 K28 ["draft"]
      345 JUMPIFNOT                        R30 ; [+3]
      346 GETTABLEKS                       R34 R30 K31 ["experiences"]
      348 JUMP                             ; [+2]
      349 NEWTABLE                         R34 0 0
      351 SETTABLEKS                       R34 R33 K31 ["experiences"]
      353 JUMPIFNOT                        R30 ; [+3]
      354 GETTABLEKS                       R34 R30 K32 ["sharedExperiences"]
      356 JUMP                             ; [+2]
      357 NEWTABLE                         R34 0 0
      359 SETTABLEKS                       R34 R33 K32 ["sharedExperiences"]
      361 GETTABLEKS                       R34 R29 K33 ["experienceStatus"]
      363 SETTABLEKS                       R34 R33 K33 ["experienceStatus"]
      365 GETTABLEKS                       R34 R29 K34 ["manageable"]
      367 SETTABLEKS                       R34 R33 K34 ["manageable"]
      369 SETTABLEKS                       R9 R33 K35 ["isGroup"]
      371 SETTABLEKS                       R31 R33 K23 ["isSaving"]
      373 GETTABLEKS                       R34 R14 K36 ["saveFailed"]
      375 SETTABLEKS                       R34 R33 K36 ["saveFailed"]
      377 GETTABLEKS                       R34 R14 K50 ["unreadable"]
      379 JUMPIF                           R34 ; [+2]
      380 NEWTABLE                         R34 0 0
      382 SETTABLEKS                       R34 R33 K37 ["unreadableExperiences"]
      384 SETTABLEKS                       R32 R33 K38 ["isDirty"]
      386 LOADB                            R34 0
      387 JUMPIFEQKNIL                     R30 ; [+3]
      389 GETTABLEKS                       R34 R30 K51 ["isTruncated"]
      391 SETTABLEKS                       R34 R33 K39 ["isListTruncated"]
      393 LOADB                            R34 0
      394 JUMPIFEQKNIL                     R30 ; [+3]
      396 GETTABLEKS                       R34 R30 K52 ["isSharedTruncated"]
      398 SETTABLEKS                       R34 R33 K40 ["isSharedListTruncated"]
      400 LOADB                            R34 0
      401 GETTABLEKS                       R35 R14 K19 ["status"]
      403 JUMPIFNOTEQKS                    R35 K53 ["ready"] ; [+19]
      405 NOT                              R34 R31
      406 JUMPIFNOT                        R34 ; [+16]
      407 MOVE                             R34 R32
      408 JUMPIFNOT                        R34 ; [+14]
      409 MOVE                             R36 R28
      410 LOADNIL                          R37
      411 LOADNIL                          R38
      412 FORGPREP                         R36
      413 GETTABLEKS                       R41 R40 K19 ["status"]
      415 JUMPIFNOTEQKS                    R41 K20 ["loading"] ; [+3]
      417 LOADB                            R35 1
      418 JUMP                             ; [+3]
      419 FORGLOOP                         R36 2 ; [-7]
      421 LOADB                            R35 0
      422 NOT                              R34 R35
      423 SETTABLEKS                       R34 R33 K41 ["canSave"]
      425 SETTABLEKS                       R22 R33 K42 ["setDraft"]
      427 SETTABLEKS                       R24 R33 K43 ["save"]
      429 SETTABLEKS                       R25 R33 K44 ["cancel"]
      431 SETTABLEKS                       R26 R33 K45 ["retry"]
      433 SETTABLEKS                       R23 R33 K46 ["loadExperience"]
      435 JUMPIFNOT                        R30 ; [+5]
      436 GETTABLEKS                       R34 R30 K54 ["permissionRequests"]
      438 GETTABLEKS                       R34 R34 K19 ["status"]
      440 JUMP                             ; [+1]
      441 LOADNIL                          R34
      442 SETTABLEKS                       R34 R33 K47 ["permissionRequestsStatus"]
      444 SETTABLEKS                       R27 R33 K48 ["retryPermissionRequests"]
      446 RETURN                           R33 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Network"]
       20 GETTABLEKS                       R3 R3 K10 ["ListCreatorExperiences"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K11 ["Util"]
       29 GETTABLEKS                       R4 R4 K12 ["TypedPromise"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Src"]
       36 GETTABLEKS                       R5 R5 K11 ["Util"]
       38 GETTABLEKS                       R5 R5 K13 ["Services"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K8 ["Src"]
       45 GETTABLEKS                       R6 R6 K14 ["Types"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K8 ["Src"]
       52 GETTABLEKS                       R7 R7 K15 ["Foundation"]
       54 GETTABLEKS                       R7 R7 K16 ["Components"]
       56 GETTABLEKS                       R7 R7 K17 ["McpPermissionsPage"]
       58 GETTABLEKS                       R7 R7 K18 ["PermissionCatalog"]
       60 CALL                             R6 1 1
       61 GETIMPORT                        R7 K5 [require]
       63 GETTABLEKS                       R8 R0 K8 ["Src"]
       65 GETTABLEKS                       R8 R8 K15 ["Foundation"]
       67 GETTABLEKS                       R8 R8 K16 ["Components"]
       69 GETTABLEKS                       R8 R8 K17 ["McpPermissionsPage"]
       71 GETTABLEKS                       R8 R8 K19 ["PermissionKeys"]
       73 CALL                             R7 1 1
       74 GETIMPORT                        R8 K5 [require]
       76 GETTABLEKS                       R9 R0 K8 ["Src"]
       78 GETTABLEKS                       R9 R9 K15 ["Foundation"]
       80 GETTABLEKS                       R9 R9 K16 ["Components"]
       82 GETTABLEKS                       R9 R9 K17 ["McpPermissionsPage"]
       84 GETTABLEKS                       R9 R9 K20 ["PermissionsBridge"]
       86 CALL                             R8 1 1
       87 GETIMPORT                        R9 K5 [require]
       89 GETTABLEKS                       R10 R0 K8 ["Src"]
       91 GETTABLEKS                       R10 R10 K15 ["Foundation"]
       93 GETTABLEKS                       R10 R10 K16 ["Components"]
       95 GETTABLEKS                       R10 R10 K17 ["McpPermissionsPage"]
       97 GETTABLEKS                       R10 R10 K21 ["PermissionsDraft"]
       99 CALL                             R9 1 1
      100 GETIMPORT                        R10 K5 [require]
      102 GETTABLEKS                       R11 R0 K8 ["Src"]
      104 GETTABLEKS                       R11 R11 K15 ["Foundation"]
      106 GETTABLEKS                       R11 R11 K16 ["Components"]
      108 GETTABLEKS                       R11 R11 K17 ["McpPermissionsPage"]
      110 GETTABLEKS                       R11 R11 K22 ["RetryTimer"]
      112 CALL                             R10 1 1
      113 GETIMPORT                        R11 K5 [require]
      115 GETTABLEKS                       R12 R0 K8 ["Src"]
      117 GETTABLEKS                       R12 R12 K23 ["SharedFlags"]
      119 GETTABLEKS                       R12 R12 K24 ["getEngineFeatureStudioAssistantPermissionsForFeatures"]
      121 CALL                             R11 1 1
      122 CALL                             R11 0 1
      123 GETTABLEKS                       R12 R9 K25 ["valuesEqual"]
      125 DUPTABLE                         R13 K32 [{["status"] = "loading", ["experiencePermsLoaded"], ["isSaving"] = False, ["saveFailed"] = False}]
      126 NEWTABLE                         R14 0 0
      128 SETTABLEKS                       R14 R13 K28 ["experiencePermsLoaded"]
      130 DUPCLOSURE                       R14 K33 [PROTO_0]
      131 DUPCLOSURE                       R15 K34 [PROTO_2]
      132 CAPTURE                          VAL R6
      133 CAPTURE                          VAL R7
      134 CAPTURE                          VAL R8
      135 NEWTABLE                         R16 0 2
      137 LOADK                            R17 K35 ["open-cloud"]
      138 LOADK                            R18 K36 ["script-capability"]
      139 SETLIST                          R16 R17 2 [1]
      141 JUMPIFNOT                        R11 ; [+7]
      142 FASTCALL2K                       TABLE_INSERT R16 K37 ; [+5]
      144 MOVE                             R18 R16
      145 LOADK                            R19 K37 ["feature-permission"]
      146 GETIMPORT                        R17 K40 [table.insert]
      148 CALL                             R17 2 0
      149 DUPCLOSURE                       R17 K41 [PROTO_3]
      150 CAPTURE                          VAL R7
      151 DUPCLOSURE                       R18 K42 [PROTO_5]
      152 CAPTURE                          VAL R16
      153 CAPTURE                          VAL R8
      154 CAPTURE                          VAL R7
      155 DUPCLOSURE                       R19 K43 [PROTO_6]
      156 CAPTURE                          VAL R18
      157 DUPCLOSURE                       R20 K44 [PROTO_8]
      158 CAPTURE                          VAL R16
      159 CAPTURE                          VAL R8
      160 DUPCLOSURE                       R21 K45 [PROTO_14]
      161 CAPTURE                          VAL R3
      162 CAPTURE                          VAL R18
      163 DUPCLOSURE                       R22 K46 [PROTO_16]
      164 CAPTURE                          VAL R21
      165 CAPTURE                          VAL R8
      166 DUPCLOSURE                       R23 K47 [PROTO_21]
      167 CAPTURE                          VAL R22
      168 CAPTURE                          VAL R3
      169 DUPCLOSURE                       R24 K48 [PROTO_24]
      170 DUPTABLE                         R25 K51 [{["experiences"], ["isTruncated"] = False}]
      171 NEWTABLE                         R26 0 0
      173 SETTABLEKS                       R26 R25 K49 ["experiences"]
      175 DUPCLOSURE                       R26 K52 [PROTO_26]
      176 CAPTURE                          VAL R2
      177 CAPTURE                          VAL R25
      178 DUPCLOSURE                       R27 K53 [PROTO_29]
      179 CAPTURE                          VAL R8
      180 CAPTURE                          VAL R15
      181 CAPTURE                          VAL R2
      182 CAPTURE                          VAL R3
      183 CAPTURE                          VAL R25
      184 CAPTURE                          VAL R24
      185 CAPTURE                          VAL R18
      186 CAPTURE                          VAL R20
      187 DUPCLOSURE                       R28 K54 [PROTO_31]
      188 CAPTURE                          VAL R17
      189 CAPTURE                          VAL R7
      190 CAPTURE                          VAL R6
      191 DUPCLOSURE                       R29 K55 [PROTO_33]
      192 CAPTURE                          VAL R7
      193 CAPTURE                          VAL R28
      194 DUPCLOSURE                       R30 K56 [PROTO_34]
      195 CAPTURE                          VAL R29
      196 DUPCLOSURE                       R31 K57 [PROTO_36]
      197 DUPCLOSURE                       R32 K58 [PROTO_37]
      198 CAPTURE                          VAL R12
      199 CAPTURE                          VAL R9
      200 DUPCLOSURE                       R33 K59 [PROTO_39]
      201 CAPTURE                          VAL R9
      202 CAPTURE                          VAL R7
      203 DUPCLOSURE                       R34 K60 [PROTO_40]
      204 CAPTURE                          VAL R9
      205 CAPTURE                          VAL R12
      206 CAPTURE                          VAL R33
      207 DUPCLOSURE                       R35 K61 [PROTO_41]
      208 CAPTURE                          VAL R9
      209 CAPTURE                          VAL R12
      210 DUPCLOSURE                       R36 K62 [PROTO_43]
      211 DUPCLOSURE                       R37 K63 [PROTO_47]
      212 CAPTURE                          VAL R9
      213 CAPTURE                          VAL R7
      214 CAPTURE                          VAL R17
      215 CAPTURE                          VAL R12
      216 CAPTURE                          VAL R34
      217 DUPCLOSURE                       R38 K64 [PROTO_48]
      218 DUPCLOSURE                       R39 K65 [PROTO_49]
      219 CAPTURE                          VAL R3
      220 DUPCLOSURE                       R40 K66 [PROTO_51]
      221 CAPTURE                          VAL R39
      222 CAPTURE                          VAL R3
      223 CAPTURE                          VAL R8
      224 DUPCLOSURE                       R41 K67 [PROTO_53]
      225 CAPTURE                          VAL R3
      226 CAPTURE                          VAL R18
      227 CAPTURE                          VAL R20
      228 CAPTURE                          VAL R22
      229 CAPTURE                          VAL R24
      230 CAPTURE                          VAL R8
      231 DUPCLOSURE                       R42 K68 [PROTO_54]
      232 CAPTURE                          VAL R29
      233 DUPCLOSURE                       R43 K69 [PROTO_55]
      234 DUPCLOSURE                       R44 K70 [PROTO_56]
      235 CAPTURE                          VAL R29
      236 CAPTURE                          VAL R9
      237 CAPTURE                          VAL R12
      238 DUPCLOSURE                       R45 K71 [PROTO_57]
      239 DUPCLOSURE                       R46 K72 [PROTO_105]
      240 CAPTURE                          VAL R4
      241 CAPTURE                          VAL R1
      242 CAPTURE                          VAL R8
      243 CAPTURE                          VAL R13
      244 CAPTURE                          VAL R10
      245 CAPTURE                          VAL R27
      246 CAPTURE                          VAL R29
      247 CAPTURE                          VAL R18
      248 CAPTURE                          VAL R3
      249 CAPTURE                          VAL R20
      250 CAPTURE                          VAL R22
      251 CAPTURE                          VAL R24
      252 CAPTURE                          VAL R44
      253 CAPTURE                          VAL R21
      254 CAPTURE                          VAL R30
      255 CAPTURE                          VAL R41
      256 CAPTURE                          VAL R42
      257 CAPTURE                          VAL R36
      258 CAPTURE                          VAL R37
      259 CAPTURE                          VAL R38
      260 CAPTURE                          VAL R40
      261 CAPTURE                          VAL R31
      262 CAPTURE                          VAL R9
      263 RETURN                           R46 1
