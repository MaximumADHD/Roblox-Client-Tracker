PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["util"]
        3 GETTABLEKS                       R0 R0 K1 ["createUGCBodyPartFolders"]
        5 GETUPVAL                         R1 1
        6 GETUPVAL                         R2 2
        7 GETUPVAL                         R3 3
        8 LOADB                            R4 1
        9 CALL                             R0 4 -1
       10 RETURN                           R0 -1

PROTO_1:
        0 NAMECALL                         R5 R0 K0 ["Clone"]
        2 CALL                             R5 1 1
        3 GETUPVAL                         R6 0
        4 MOVE                             R7 R5
        5 CALL                             R6 1 0
        6 NEWCLOSURE                       R7 P0
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          VAL R5
        9 CAPTURE                          VAL R2
       10 CAPTURE                          VAL R1
       11 FASTPCALL                        pcall 1 ; [+2]
       12 GETIMPORT                        R6 K2 [pcall]
       14 CALL                             R6 1 2
       15 JUMPIFNOT                        R6 ; [+54]
       16 JUMPIFNOT                        R7 ; [+53]
       17 GETIMPORT                        R8 K4 [next]
       19 MOVE                             R9 R7
       20 CALL                             R8 1 1
       21 JUMPIFNOT                        R8 ; [+48]
       22 MOVE                             R8 R7
       23 LOADNIL                          R9
       24 LOADNIL                          R10
       25 FORGPREP                         R8
       26 FASTCALL1                        TYPEOF R11 ; [+3]
       27 MOVE                             R15 R11
       28 GETIMPORT                        R14 K6 [typeof]
       30 CALL                             R14 1 1
       31 JUMPIFNOTEQKS                    R14 K7 ["EnumItem"] ; [+4]
       33 GETTABLEKS                       R13 R11 K8 ["Value"]
       35 JUMP                             ; [+1]
       36 LOADN                            R13 10
       37 GETIMPORT                        R14 K11 [Instance.new]
       39 LOADK                            R15 K12 ["Model"]
       40 CALL                             R14 1 1
       41 MOVE                             R15 R12
       42 LOADNIL                          R16
       43 LOADNIL                          R17
       44 FORGPREP                         R15
       45 SETTABLEKS                       R14 R19 K13 ["Parent"]
       47 FORGLOOP                         R15 2 ; [-3]
       49 FASTCALL2                        TABLE_INSERT R3 R14 ; [+5]
       51 MOVE                             R16 R3
       52 MOVE                             R17 R14
       53 GETIMPORT                        R15 K16 [table.insert]
       55 CALL                             R15 2 0
       56 FASTCALL2                        TABLE_INSERT R4 R13 ; [+5]
       58 MOVE                             R16 R4
       59 MOVE                             R17 R13
       60 GETIMPORT                        R15 K16 [table.insert]
       62 CALL                             R15 2 0
       63 FORGLOOP                         R8 2 ; [-38]
       65 NAMECALL                         R8 R5 K17 ["Destroy"]
       67 CALL                             R8 1 0
       68 LOADB                            R8 1
       69 RETURN                           R8 1
       70 NAMECALL                         R8 R5 K17 ["Destroy"]
       72 CALL                             R8 1 0
       73 GETIMPORT                        R8 K19 [warn]
       75 LOADK                            R9 K20 ["[AssetQualityValidation] Failed to split bundle type"]
       76 MOVE                             R10 R1
       77 LOADK                            R11 K21 ["for"]
       78 GETTABLEKS                       R12 R0 K22 ["Name"]
       80 LOADK                            R13 K23 ["- falling back to Model type"]
       81 CALL                             R8 5 0
       82 LOADB                            R8 0
       83 RETURN                           R8 1

PROTO_2:
        0 GETTABLEN                        R3 R1 1
        1 JUMPIFNOT                        R3 ; [+3]
        2 GETTABLEKS                       R4 R3 K0 ["assetTypeId"]
        4 JUMP                             ; [+1]
        5 LOADNIL                          R4
        6 LOADB                            R5 0
        7 FASTCALL1                        TYPEOF R4 ; [+3]
        8 MOVE                             R7 R4
        9 GETIMPORT                        R6 K2 [typeof]
       11 CALL                             R6 1 1
       12 JUMPIFNOTEQKS                    R6 K3 ["string"] ; [+20]
       14 LOADB                            R5 0
       15 GETIMPORT                        R6 K5 [string.find]
       17 MOVE                             R7 R4
       18 LOADK                            R8 K6 ["^bundle:"]
       19 CALL                             R6 2 1
       20 JUMPIFEQKNIL                     R6 ; [+12]
       22 FASTCALL2K                       STRING_SUB R4 K7 ; [+5]
       24 MOVE                             R7 R4
       25 LOADK                            R8 K7 [8]
       26 GETIMPORT                        R6 K9 [string.sub]
       28 CALL                             R6 2 1
       29 JUMPIFEQKS                       R6 K10 ["Body"] ; [+2]
       31 LOADB                            R5 0 +1
       32 LOADB                            R5 1
       33 JUMPIFNOT                        R5 ; [+45]
       34 GETTABLEN                        R6 R0 1
       35 NEWTABLE                         R7 0 0
       37 NEWTABLE                         R8 0 0
       39 GETUPVAL                         R9 0
       40 MOVE                             R10 R6
       41 LOADK                            R11 K10 ["Body"]
       42 MOVE                             R12 R2
       43 MOVE                             R13 R7
       44 MOVE                             R14 R8
       45 CALL                             R9 5 1
       46 JUMPIF                           R9 ; [+28]
       47 GETIMPORT                        R10 K13 [Instance.new]
       49 LOADK                            R11 K14 ["Model"]
       50 CALL                             R10 1 1
       51 GETTABLEKS                       R11 R6 K15 ["Name"]
       53 SETTABLEKS                       R11 R10 K15 ["Name"]
       55 NAMECALL                         R11 R6 K16 ["Clone"]
       57 CALL                             R11 1 1
       58 GETUPVAL                         R12 1
       59 MOVE                             R13 R11
       60 CALL                             R12 1 0
       61 SETTABLEKS                       R10 R11 K17 ["Parent"]
       63 NEWTABLE                         R12 0 1
       65 MOVE                             R13 R10
       66 SETLIST                          R12 R13 1 [1]
       68 NEWTABLE                         R13 0 1
       70 LOADN                            R14 10
       71 SETLIST                          R13 R14 1 [1]
       73 LOADB                            R14 1
       74 RETURN                           R12 3
       75 MOVE                             R10 R7
       76 MOVE                             R11 R8
       77 LOADB                            R12 1
       78 RETURN                           R10 3
       79 NEWTABLE                         R6 0 0
       81 NEWTABLE                         R7 0 0
       83 LOADB                            R8 0
       84 MOVE                             R9 R1
       85 LOADNIL                          R10
       86 LOADNIL                          R11
       87 FORGPREP                         R9
       88 GETTABLEKS                       R14 R13 K0 ["assetTypeId"]
       90 FASTCALL1                        TYPEOF R14 ; [+3]
       91 MOVE                             R16 R14
       92 GETIMPORT                        R15 K2 [typeof]
       94 CALL                             R15 1 1
       95 JUMPIFNOTEQKS                    R15 K3 ["string"] ; [+57]
       97 GETIMPORT                        R15 K5 [string.find]
       99 MOVE                             R16 R14
      100 LOADK                            R17 K6 ["^bundle:"]
      101 CALL                             R15 2 1
      102 JUMPIFNOT                        R15 ; [+50]
      103 FASTCALL2K                       STRING_SUB R14 K7 ; [+5]
      105 MOVE                             R16 R14
      106 LOADK                            R17 K7 [8]
      107 GETIMPORT                        R15 K9 [string.sub]
      109 CALL                             R15 2 1
      110 JUMPIFNOTEQKS                    R15 K10 ["Body"] ; [+2]
      112 LOADB                            R8 1
      113 GETTABLE                         R16 R0 R12
      114 GETUPVAL                         R17 0
      115 MOVE                             R18 R16
      116 MOVE                             R19 R15
      117 MOVE                             R20 R2
      118 MOVE                             R21 R6
      119 MOVE                             R22 R7
      120 CALL                             R17 5 1
      121 JUMPIF                           R17 ; [+76]
      122 GETIMPORT                        R18 K13 [Instance.new]
      124 LOADK                            R19 K14 ["Model"]
      125 CALL                             R18 1 1
      126 GETTABLEKS                       R19 R16 K15 ["Name"]
      128 SETTABLEKS                       R19 R18 K15 ["Name"]
      130 NAMECALL                         R19 R16 K16 ["Clone"]
      132 CALL                             R19 1 1
      133 GETUPVAL                         R20 1
      134 MOVE                             R21 R19
      135 CALL                             R20 1 0
      136 SETTABLEKS                       R18 R19 K17 ["Parent"]
      138 FASTCALL2                        TABLE_INSERT R6 R18 ; [+5]
      140 MOVE                             R21 R6
      141 MOVE                             R22 R18
      142 GETIMPORT                        R20 K20 [table.insert]
      144 CALL                             R20 2 0
      145 FASTCALL2K                       TABLE_INSERT R7 K21 ; [+5]
      147 MOVE                             R21 R7
      148 LOADK                            R22 K21 [10]
      149 GETIMPORT                        R20 K20 [table.insert]
      151 CALL                             R20 2 0
      152 JUMP                             ; [+45]
      153 FASTCALL1                        TYPEOF R14 ; [+3]
      154 MOVE                             R17 R14
      155 GETIMPORT                        R16 K2 [typeof]
      157 CALL                             R16 1 1
      158 JUMPIFNOTEQKS                    R16 K22 ["number"] ; [+6]
      160 LOADN                            R16 0
      161 JUMPIFNOTLT                      R16 R14 ; [+3]
      163 MOVE                             R15 R14
      164 JUMP                             ; [+1]
      165 LOADN                            R15 10
      166 GETIMPORT                        R16 K13 [Instance.new]
      168 LOADK                            R17 K14 ["Model"]
      169 CALL                             R16 1 1
      170 GETTABLE                         R17 R0 R12
      171 GETTABLEKS                       R17 R17 K15 ["Name"]
      173 SETTABLEKS                       R17 R16 K15 ["Name"]
      175 GETTABLE                         R17 R0 R12
      176 NAMECALL                         R17 R17 K16 ["Clone"]
      178 CALL                             R17 1 1
      179 GETUPVAL                         R18 1
      180 MOVE                             R19 R17
      181 CALL                             R18 1 0
      182 SETTABLEKS                       R16 R17 K17 ["Parent"]
      184 FASTCALL2                        TABLE_INSERT R6 R16 ; [+5]
      186 MOVE                             R19 R6
      187 MOVE                             R20 R16
      188 GETIMPORT                        R18 K20 [table.insert]
      190 CALL                             R18 2 0
      191 FASTCALL2                        TABLE_INSERT R7 R15 ; [+5]
      193 MOVE                             R19 R7
      194 MOVE                             R20 R15
      195 GETIMPORT                        R18 K20 [table.insert]
      197 CALL                             R18 2 0
      198 FORGLOOP                         R9 2 ; [-111]
      200 RETURN                           R6 3

PROTO_3:
        0 LOADB                            R1 0
        1 GETTABLEN                        R2 R0 1
        2 JUMPIFEQKNIL                     R2 ; [+8]
        4 GETTABLEN                        R2 R0 1
        5 GETTABLEKS                       R2 R2 K0 ["assetTypeId"]
        7 JUMPIFEQKS                       R2 K1 ["bundle:Body"] ; [+2]
        9 LOADB                            R1 0 +1
       10 LOADB                            R1 1
       11 RETURN                           R1 1

PROTO_4:
        0 GETTABLEN                        R2 R0 1
        1 JUMPIFNOT                        R2 ; [+4]
        2 GETTABLEN                        R1 R0 1
        3 GETTABLEKS                       R1 R1 K0 ["assetTypeId"]
        5 JUMP                             ; [+1]
        6 LOADNIL                          R1
        7 LOADB                            R2 1
        8 JUMPIFEQKS                       R1 K1 ["bundle:DynamicHead"] ; [+9]
       10 GETIMPORT                        R3 K5 [Enum.AssetType.DynamicHead]
       12 GETTABLEKS                       R3 R3 K6 ["Value"]
       14 JUMPIFEQ                         R1 R3 ; [+2]
       16 LOADB                            R2 0 +1
       17 LOADB                            R2 1
       18 RETURN                           R2 1

PROTO_5:
        0 GETTABLEN                        R2 R0 1
        1 LENGTH                           R3 R0
        2 LOADN                            R4 1
        3 JUMPIFNOTLT                      R4 R3 ; [+10]
        5 GETIMPORT                        R3 K1 [warn]
        7 LOADK                            R4 K2 ["[AssetQualityValidation] Validating only \"%*\"; multiple selections are not supported yet"]
        8 GETTABLEKS                       R6 R2 K3 ["Name"]
       10 NAMECALL                         R4 R4 K4 ["format"]
       12 CALL                             R4 2 1
       13 CALL                             R3 1 0
       14 GETTABLEN                        R3 R1 1
       15 GETTABLEKS                       R3 R3 K5 ["assetTypeId"]
       17 NEWTABLE                         R4 0 0
       19 LOADN                            R5 0
       20 FASTCALL1                        TYPEOF R3 ; [+3]
       21 MOVE                             R7 R3
       22 GETIMPORT                        R6 K7 [typeof]
       24 CALL                             R6 1 1
       25 JUMPIFNOTEQKS                    R6 K8 ["string"] ; [+29]
       27 GETIMPORT                        R6 K10 [string.find]
       29 MOVE                             R7 R3
       30 LOADK                            R8 K11 ["^bundle:"]
       31 CALL                             R6 2 1
       32 JUMPIFNOT                        R6 ; [+22]
       33 FASTCALL2K                       STRING_SUB R3 K12 ; [+5]
       35 MOVE                             R7 R3
       36 LOADK                            R8 K12 [8]
       37 GETIMPORT                        R6 K14 [string.sub]
       39 CALL                             R6 2 1
       40 GETUPVAL                         R8 0
       41 GETTABLE                         R7 R8 R6
       42 JUMPIF                           R7 ; [+9]
       43 DUPTABLE                         R8 K16 [{"error"}]
       44 LOADK                            R9 K17 ["Unsupported bundle type %*"]
       45 MOVE                             R11 R6
       46 NAMECALL                         R9 R9 K4 ["format"]
       48 CALL                             R9 2 1
       49 SETTABLEKS                       R9 R8 K15 ["error"]
       51 RETURN                           R8 1
       52 GETTABLEKS                       R5 R7 K18 ["Value"]
       54 JUMP                             ; [+18]
       55 NEWTABLE                         R6 0 1
       57 FASTCALL1                        TYPEOF R3 ; [+3]
       58 MOVE                             R9 R3
       59 GETIMPORT                        R8 K7 [typeof]
       61 CALL                             R8 1 1
       62 JUMPIFNOTEQKS                    R8 K19 ["number"] ; [+6]
       64 LOADN                            R8 0
       65 JUMPIFNOTLT                      R8 R3 ; [+3]
       67 MOVE                             R7 R3
       68 JUMP                             ; [+1]
       69 LOADN                            R7 10
       70 SETLIST                          R6 R7 1 [1]
       72 MOVE                             R4 R6
       73 GETUPVAL                         R6 1
       74 GETTABLEKS                       R6 R6 K20 ["AssetQualityService"]
       76 NEWTABLE                         R8 0 1
       78 MOVE                             R9 R2
       79 SETLIST                          R8 R9 1 [1]
       81 MOVE                             R9 R4
       82 MOVE                             R10 R5
       83 LOADK                            R11 K21 ["AssetQualityValidation"]
       84 NAMECALL                         R6 R6 K22 ["ValidateForUploadAsync"]
       86 CALL                             R6 5 1
       87 GETTABLEKS                       R7 R6 K15 ["error"]
       89 JUMPIFEQKNIL                     R7 ; [+2]
       91 RETURN                           R6 1
       92 DUPTABLE                         R7 K26 [{"assetResults", "measurements", "referenceMeshes"}]
       93 NEWTABLE                         R8 0 0
       95 SETTABLEKS                       R8 R7 K23 ["assetResults"]
       97 NEWTABLE                         R8 0 0
       99 SETTABLEKS                       R8 R7 K24 ["measurements"]
      101 NEWTABLE                         R8 0 0
      103 SETTABLEKS                       R8 R7 K25 ["referenceMeshes"]
      105 GETTABLEKS                       R8 R6 K27 ["jobResults"]
      107 LOADNIL                          R9
      108 LOADNIL                          R10
      109 FORGPREP                         R8
      110 GETTABLEKS                       R13 R12 K23 ["assetResults"]
      112 JUMPIF                           R13 ; [+2]
      113 NEWTABLE                         R13 0 0
      115 LOADNIL                          R14
      116 LOADNIL                          R15
      117 FORGPREP                         R13
      118 GETTABLEKS                       R19 R7 K23 ["assetResults"]
      120 FASTCALL2                        TABLE_INSERT R19 R17 ; [+4]
      122 MOVE                             R20 R17
      123 GETIMPORT                        R18 K30 [table.insert]
      125 CALL                             R18 2 0
      126 FORGLOOP                         R13 2 ; [-9]
      128 GETTABLEKS                       R13 R12 K24 ["measurements"]
      130 JUMPIF                           R13 ; [+2]
      131 NEWTABLE                         R13 0 0
      133 LOADNIL                          R14
      134 LOADNIL                          R15
      135 FORGPREP                         R13
      136 GETTABLEKS                       R18 R7 K24 ["measurements"]
      138 GETTABLEKS                       R20 R7 K24 ["measurements"]
      140 GETTABLE                         R19 R20 R16
      141 JUMPIF                           R19 ; [+2]
      142 NEWTABLE                         R19 0 0
      144 SETTABLE                         R19 R18 R16
      145 MOVE                             R18 R17
      146 LOADNIL                          R19
      147 LOADNIL                          R20
      148 FORGPREP                         R18
      149 GETTABLEKS                       R24 R7 K24 ["measurements"]
      151 GETTABLE                         R23 R24 R16
      152 SETTABLE                         R22 R23 R21
      153 FORGLOOP                         R18 2 ; [-5]
      155 FORGLOOP                         R13 2 ; [-20]
      157 GETTABLEKS                       R13 R12 K25 ["referenceMeshes"]
      159 JUMPIF                           R13 ; [+2]
      160 NEWTABLE                         R13 0 0
      162 LOADNIL                          R14
      163 LOADNIL                          R15
      164 FORGPREP                         R13
      165 GETTABLEKS                       R18 R7 K25 ["referenceMeshes"]
      167 SETTABLE                         R17 R18 R16
      168 FORGLOOP                         R13 2 ; [-4]
      170 FORGLOOP                         R8 2 ; [-61]
      172 RETURN                           R7 1

PROTO_6:
        0 NEWTABLE                         R1 0 0
        2 JUMPIFNOT                        R0 ; [+12]
        3 LOADK                            R2 K0 ["Internal"]
        4 SETTABLEKS                       R2 R1 K1 ["ConsumerName"]
        6 LOADK                            R2 K2 ["true"]
        7 SETTABLEKS                       R2 R1 K3 ["ValidateSingleAssetsInBundle"]
        9 LOADK                            R2 K4 ["1"]
       10 SETTABLEKS                       R2 R1 K5 ["IntendedBundleTypeId"]
       12 LOADK                            R2 K6 ["{\"HumanoidScaleValues\": {\"height\": 1},\"BodyColors\": {\"head\": \"#FF0000\"}}"]
       13 SETTABLEKS                       R2 R1 K7 ["FullBundleData"]
       15 DUPTABLE                         R2 K11 [{"mode", "postQualitySteps", "options"}]
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K12 ["getFStringAssetQualityValidationMode"]
       19 CALL                             R3 0 1
       20 SETTABLEKS                       R3 R2 K8 ["mode"]
       22 NEWTABLE                         R3 0 1
       24 LOADK                            R4 K13 ["validation"]
       25 SETLIST                          R3 R4 1 [1]
       27 SETTABLEKS                       R3 R2 K9 ["postQualitySteps"]
       29 SETTABLEKS                       R1 R2 K10 ["options"]
       31 RETURN                           R2 1

PROTO_7:
        0 NEWTABLE                         R2 0 0
        2 NEWTABLE                         R3 0 0
        4 JUMPIFNOT                        R0 ; [+124]
        5 GETTABLEKS                       R4 R0 K0 ["assetResults"]
        7 JUMPIFNOT                        R4 ; [+121]
        8 GETTABLEKS                       R4 R0 K0 ["assetResults"]
       10 LOADNIL                          R5
       11 LOADNIL                          R6
       12 FORGPREP                         R4
       13 GETTABLEKS                       R9 R8 K1 ["entries"]
       15 JUMPIF                           R9 ; [+2]
       16 NEWTABLE                         R9 0 0
       18 LOADNIL                          R10
       19 LOADNIL                          R11
       20 FORGPREP                         R9
       21 GETTABLEKS                       R14 R13 K2 ["stateName"]
       23 JUMPIFNOTEQKNIL                  R14 ; [+12]
       25 GETIMPORT                        R15 K4 [warn]
       27 LOADK                            R16 K5 ["[AssetQualityValidation] dropping entry with nil stateName, message:"]
       28 GETTABLEKS                       R18 R13 K6 ["message"]
       30 FASTCALL1                        TOSTRING R18 ; [+2]
       31 GETIMPORT                        R17 K8 [tostring]
       33 CALL                             R17 1 1
       34 CALL                             R15 2 0
       35 JUMP                             ; [+89]
       36 LENGTH                           R16 R2
       37 ADDK                             R15 R16 K9 [1]
       38 DUPTABLE                         R18 K14 [{"entryIndex", "groupKey", "validationEnum", "severity"}]
       39 SETTABLEKS                       R15 R18 K10 ["entryIndex"]
       41 SETTABLEKS                       R14 R18 K11 ["groupKey"]
       43 GETTABLEKS                       R19 R13 K6 ["message"]
       45 SETTABLEKS                       R19 R18 K12 ["validationEnum"]
       47 GETTABLEKS                       R20 R13 K13 ["severity"]
       49 JUMPIFNOTEQKS                    R20 K15 ["failure"] ; [+3]
       51 LOADK                            R19 K16 ["Error"]
       52 JUMP                             ; [+1]
       53 LOADK                            R19 K17 ["Warning"]
       54 SETTABLEKS                       R19 R18 K13 ["severity"]
       56 FASTCALL2                        TABLE_INSERT R2 R18 ; [+4]
       58 MOVE                             R17 R2
       59 GETIMPORT                        R16 K20 [table.insert]
       61 CALL                             R16 2 0
       62 LOADNIL                          R16
       63 GETTABLEKS                       R18 R1 K21 ["measureNameToMeshNames"]
       65 GETTABLE                         R17 R18 R14
       66 JUMPIFNOT                        R17 ; [+31]
       67 GETTABLEKS                       R19 R13 K6 ["message"]
       69 ORK                              R18 R19 K22 [""]
       70 MOVE                             R19 R17
       71 LOADNIL                          R20
       72 LOADNIL                          R21
       73 FORGPREP                         R19
       74 GETIMPORT                        R24 K25 [string.find]
       76 MOVE                             R25 R18
       77 MOVE                             R26 R23
       78 LOADN                            R27 1
       79 LOADB                            R28 1
       80 CALL                             R24 4 1
       81 JUMPIFNOT                        R24 ; [+6]
       82 JUMPIFNOT                        R16 ; [+4]
       83 LENGTH                           R24 R23
       84 LENGTH                           R25 R16
       85 JUMPIFNOTLT                      R25 R24 ; [+2]
       87 MOVE                             R16 R23
       88 FORGLOOP                         R19 2 ; [-15]
       90 MOVE                             R19 R17
       91 LOADNIL                          R20
       92 LOADNIL                          R21
       93 FORGPREP                         R19
       94 LOADB                            R24 1
       95 SETTABLE                         R24 R3 R23
       96 FORGLOOP                         R19 2 ; [-3]
       98 GETTABLEKS                       R18 R1 K26 ["entriesByIndex"]
      100 DUPTABLE                         R19 K29 [{"measureName", "meshName"}]
      101 SETTABLEKS                       R14 R19 K27 ["measureName"]
      103 SETTABLEKS                       R16 R19 K28 ["meshName"]
      105 SETTABLE                         R19 R18 R15
      106 GETTABLEKS                       R18 R13 K30 ["instance3DMesh"]
      108 JUMPIFNOT                        R18 ; [+16]
      109 GETTABLEKS                       R18 R13 K31 ["instanceVisualizationType"]
      111 JUMPIFNOTEQKS                    R18 K32 ["Vertex"] ; [+13]
      113 GETTABLEKS                       R18 R13 K2 ["stateName"]
      115 JUMPIFNOTEQKS                    R18 K33 ["Measure_Cage_Distance_Head"] ; [+9]
      117 GETTABLEKS                       R18 R1 K34 ["buildVertexVisualizationMeshPart"]
      119 MOVE                             R19 R13
      120 CALL                             R18 1 1
      121 JUMPIFNOT                        R18 ; [+3]
      122 GETTABLEKS                       R19 R1 K35 ["entryVisualMeshParts"]
      124 SETTABLE                         R18 R19 R15
      125 FORGLOOP                         R9 2 ; [-105]
      127 FORGLOOP                         R4 2 ; [-115]
      129 RETURN                           R2 2

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getEngineFeatureAssetQualityVisualizationShapes"]
        3 CALL                             R2 0 1
        4 JUMPIFNOT                        R2 ; [+2]
        5 MOVE                             R1 R0
        6 RETURN                           R1 1
        7 LOADNIL                          R1
        8 RETURN                           R1 1

PROTO_9:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["SphereHandleAdornment"]
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 0
        5 SETTABLEKS                       R1 R0 K4 ["Adornee"]
        7 GETIMPORT                        R1 K6 [CFrame.new]
        9 GETUPVAL                         R3 1
       10 GETUPVAL                         R4 2
       11 MUL                              R2 R3 R4
       12 CALL                             R1 1 1
       13 SETTABLEKS                       R1 R0 K5 ["CFrame"]
       15 GETUPVAL                         R1 3
       16 SETTABLEKS                       R1 R0 K7 ["Radius"]
       18 GETUPVAL                         R1 4
       19 SETTABLEKS                       R1 R0 K8 ["Color3"]
       21 LOADB                            R1 1
       22 SETTABLEKS                       R1 R0 K9 ["AlwaysOnTop"]
       24 LOADN                            R1 2
       25 SETTABLEKS                       R1 R0 K10 ["ZIndex"]
       27 LOADB                            R1 0
       28 SETTABLEKS                       R1 R0 K11 ["Archivable"]
       30 GETUPVAL                         R1 0
       31 SETTABLEKS                       R1 R0 K12 ["Parent"]
       33 RETURN                           R0 0

PROTO_10:
        0 ORK                              R5 R4 K0 [{1, 1, 1}]
        1 MOVE                             R6 R1
        2 LOADNIL                          R7
        3 LOADNIL                          R8
        4 FORGPREP                         R6
        5 LOADNIL                          R11
        6 FASTCALL1                        TYPEOF R10 ; [+3]
        7 MOVE                             R13 R10
        8 GETIMPORT                        R12 K2 [typeof]
       10 CALL                             R12 1 1
       11 JUMPIFNOTEQKS                    R12 K3 ["Vector3"] ; [+3]
       13 MOVE                             R11 R10
       14 JUMP                             ; [+39]
       15 FASTCALL1                        TYPEOF R10 ; [+3]
       16 MOVE                             R13 R10
       17 GETIMPORT                        R12 K2 [typeof]
       19 CALL                             R12 1 1
       20 JUMPIFNOTEQKS                    R12 K4 ["table"] ; [+33]
       22 GETTABLEN                        R13 R10 1
       23 JUMPIF                           R13 ; [+7]
       24 GETTABLEKS                       R13 R10 K5 ["x"]
       26 JUMPIF                           R13 ; [+4]
       27 GETTABLEKS                       R13 R10 K6 ["X"]
       29 JUMPIF                           R13 ; [+1]
       30 LOADN                            R13 0
       31 GETTABLEN                        R14 R10 2
       32 JUMPIF                           R14 ; [+7]
       33 GETTABLEKS                       R14 R10 K7 ["y"]
       35 JUMPIF                           R14 ; [+4]
       36 GETTABLEKS                       R14 R10 K8 ["Y"]
       38 JUMPIF                           R14 ; [+1]
       39 LOADN                            R14 0
       40 GETTABLEN                        R15 R10 3
       41 JUMPIF                           R15 ; [+7]
       42 GETTABLEKS                       R15 R10 K9 ["z"]
       44 JUMPIF                           R15 ; [+4]
       45 GETTABLEKS                       R15 R10 K10 ["Z"]
       47 JUMPIF                           R15 ; [+1]
       48 LOADN                            R15 0
       49 FASTCALL                         VECTOR ; [+2]
       50 GETIMPORT                        R12 K12 [Vector3.new]
       52 CALL                             R12 3 1
       53 MOVE                             R11 R12
       54 JUMPIF                           R11 ; [+2]
       55 CLOSEUPVALS                      R11
       56 JUMP                             ; [+11]
       57 NEWCLOSURE                       R13 P0
       58 CAPTURE                          VAL R0
       59 CAPTURE                          REF R11
       60 CAPTURE                          VAL R5
       61 CAPTURE                          VAL R3
       62 CAPTURE                          VAL R2
       63 FASTPCALL                        pcall 1 ; [+2]
       64 GETIMPORT                        R12 K14 [pcall]
       66 CALL                             R12 1 0
       67 CLOSEUPVALS                      R11
       68 FORGLOOP                         R6 2 ; [-64]
       70 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R1
        2 JUMPIFNOTEQKNIL                  R3 ; [+3]
        4 LOADNIL                          R4
        5 RETURN                           R4 1
        6 MOVE                             R5 R0
        7 LOADK                            R6 K0 ["_"]
        8 MOVE                             R7 R3
        9 JUMPIFNOT                        R2 ; [+2]
       10 LOADK                            R8 K1 ["_Colored"]
       11 JUMP                             ; [+1]
       12 LOADK                            R8 K2 ["_Gray"]
       13 CONCAT                           R4 R5 R8
       14 RETURN                           R4 1

PROTO_12:
        0 MOVE                             R5 R1
        1 LOADNIL                          R6
        2 LOADNIL                          R7
        3 FORGPREP                         R5
        4 FASTCALL1                        TYPEOF R9 ; [+3]
        5 MOVE                             R11 R9
        6 GETIMPORT                        R10 K1 [typeof]
        8 CALL                             R10 1 1
        9 JUMPIFNOTEQKS                    R10 K2 ["table"] ; [+93]
       11 MOVE                             R10 R3
       12 MOVE                             R11 R8
       13 CALL                             R10 1 3
       14 GETUPVAL                         R14 0
       15 GETTABLEKS                       R14 R14 K3 ["getEngineFeatureAssetQualityVisualizationShapes"]
       17 CALL                             R14 0 1
       18 JUMPIFNOT                        R14 ; [+2]
       19 MOVE                             R13 R12
       20 JUMP                             ; [+1]
       21 LOADNIL                          R13
       22 GETUPVAL                         R15 1
       23 GETTABLEKS                       R15 R15 K4 ["getDynamicHeadLandmarkPartName"]
       25 MOVE                             R16 R8
       26 MOVE                             R17 R0
       27 LOADB                            R18 1
       28 CALL                             R15 3 -1
       29 FASTCALL                         ASSERT ; [+2]
       30 GETIMPORT                        R14 K6 [assert]
       32 CALL                             R14 -1 1
       33 GETUPVAL                         R16 1
       34 GETTABLEKS                       R16 R16 K4 ["getDynamicHeadLandmarkPartName"]
       36 MOVE                             R17 R8
       37 MOVE                             R18 R0
       38 LOADB                            R19 0
       39 CALL                             R16 3 -1
       40 FASTCALL                         ASSERT ; [+2]
       41 GETIMPORT                        R15 K6 [assert]
       43 CALL                             R15 -1 1
       44 MOVE                             R16 R4
       45 MOVE                             R17 R14
       46 MOVE                             R18 R10
       47 MOVE                             R19 R11
       48 CALL                             R16 3 1
       49 MOVE                             R17 R4
       50 MOVE                             R18 R15
       51 MOVE                             R19 R10
       52 MOVE                             R20 R11
       53 CALL                             R17 3 1
       54 MOVE                             R18 R9
       55 LOADNIL                          R19
       56 LOADNIL                          R20
       57 FORGPREP                         R18
       58 FASTCALL1                        TYPEOF R22 ; [+3]
       59 MOVE                             R24 R22
       60 GETIMPORT                        R23 K1 [typeof]
       62 CALL                             R23 1 1
       63 JUMPIFNOTEQKS                    R23 K2 ["table"] ; [+37]
       65 GETTABLEKS                       R23 R22 K7 ["type"]
       67 JUMPIFNOTEQKS                    R23 K8 ["points"] ; [+33]
       69 GETTABLEKS                       R23 R22 K9 ["values"]
       71 JUMPIFNOT                        R23 ; [+29]
       72 GETUPVAL                         R24 2
       73 GETTABLE                         R23 R24 R21
       74 JUMPIF                           R23 ; [+6]
       75 GETIMPORT                        R23 K12 [Color3.fromRGB]
       77 LOADN                            R24 255
       78 LOADN                            R25 64
       79 LOADN                            R26 64
       80 CALL                             R23 3 1
       81 GETUPVAL                         R24 3
       82 MOVE                             R25 R16
       83 GETTABLEKS                       R26 R22 K9 ["values"]
       85 MOVE                             R27 R23
       86 GETUPVAL                         R28 4
       87 GETTABLEKS                       R28 R28 K13 ["SPHERE_RADIUS"]
       89 MOVE                             R29 R13
       90 CALL                             R24 5 0
       91 GETUPVAL                         R24 3
       92 MOVE                             R25 R17
       93 GETTABLEKS                       R26 R22 K9 ["values"]
       95 MOVE                             R27 R23
       96 GETUPVAL                         R28 4
       97 GETTABLEKS                       R28 R28 K14 ["SPHERE_RADIUS_SMALL"]
       99 MOVE                             R29 R13
      100 CALL                             R24 5 0
      101 FORGLOOP                         R18 2 ; [-44]
      103 FORGLOOP                         R5 2 ; [-100]
      105 RETURN                           R0 0

PROTO_13:
        0 JUMPIF                           R1 ; [+1]
        1 RETURN                           R0 0
        2 MOVE                             R5 R0
        3 LOADNIL                          R6
        4 LOADNIL                          R7
        5 FORGPREP                         R5
        6 FASTCALL1                        TYPEOF R9 ; [+3]
        7 MOVE                             R11 R9
        8 GETIMPORT                        R10 K1 [typeof]
       10 CALL                             R10 1 1
       11 JUMPIFNOTEQKS                    R10 K2 ["table"] ; [+103]
       13 GETTABLE                         R10 R1 R8
       14 JUMPIFNOT                        R10 ; [+100]
       15 GETTABLEKS                       R11 R10 K3 ["editableMesh"]
       17 JUMPIFNOT                        R11 ; [+97]
       18 NEWTABLE                         R11 0 0
       20 MOVE                             R12 R9
       21 LOADNIL                          R13
       22 LOADNIL                          R14
       23 FORGPREP                         R12
       24 FASTCALL1                        TYPEOF R16 ; [+3]
       25 MOVE                             R18 R16
       26 GETIMPORT                        R17 K1 [typeof]
       28 CALL                             R17 1 1
       29 JUMPIFNOTEQKS                    R17 K2 ["table"] ; [+22]
       31 GETTABLEKS                       R17 R16 K4 ["type"]
       33 JUMPIFNOTEQKS                    R17 K5 ["vertices"] ; [+18]
       35 GETTABLEKS                       R17 R16 K6 ["indices"]
       37 JUMPIFNOT                        R17 ; [+14]
       38 GETTABLEKS                       R17 R16 K6 ["indices"]
       40 LOADNIL                          R18
       41 LOADNIL                          R19
       42 FORGPREP                         R17
       43 FASTCALL2                        TABLE_INSERT R11 R21 ; [+5]
       45 MOVE                             R23 R11
       46 MOVE                             R24 R21
       47 GETIMPORT                        R22 K8 [table.insert]
       49 CALL                             R22 2 0
       50 FORGLOOP                         R17 2 ; [-8]
       52 FORGLOOP                         R12 2 ; [-29]
       54 LENGTH                           R12 R11
       55 JUMPIFEQKN                       R12 K9 [0] ; [+59]
       57 MOVE                             R12 R2
       58 MOVE                             R13 R8
       59 CALL                             R12 1 3
       60 MOVE                             R15 R3
       61 MOVE                             R17 R8
       62 MOVE                             R18 R4
       63 CONCAT                           R16 R17 R18
       64 MOVE                             R17 R12
       65 MOVE                             R18 R13
       66 CALL                             R15 3 1
       67 GETUPVAL                         R17 0
       68 GETTABLEKS                       R17 R17 K10 ["build"]
       70 DUPTABLE                         R18 K16 [{["editableMesh"], ["vertexIds"], ["faceIds"], ["indices"], ["adornee"], ["scale"], ["dataType"] = "vertices"}]
       71 GETTABLEKS                       R19 R10 K3 ["editableMesh"]
       73 SETTABLEKS                       R19 R18 K3 ["editableMesh"]
       75 GETTABLEKS                       R19 R10 K11 ["vertexIds"]
       77 SETTABLEKS                       R19 R18 K11 ["vertexIds"]
       79 GETTABLEKS                       R19 R10 K12 ["faceIds"]
       81 SETTABLEKS                       R19 R18 K12 ["faceIds"]
       83 SETTABLEKS                       R11 R18 K6 ["indices"]
       85 SETTABLEKS                       R15 R18 K13 ["adornee"]
       87 SETTABLEKS                       R14 R18 K14 ["scale"]
       89 FASTPCALL                        pcall 2 ; [+2]
       90 GETIMPORT                        R16 K18 [pcall]
       92 CALL                             R16 2 0
       93 GETUPVAL                         R17 1
       94 GETTABLEKS                       R17 R17 K10 ["build"]
       96 DUPTABLE                         R18 K19 [{"editableMesh", "vertexIds", "indices", "adornee", "scale"}]
       97 GETTABLEKS                       R19 R10 K3 ["editableMesh"]
       99 SETTABLEKS                       R19 R18 K3 ["editableMesh"]
      101 GETTABLEKS                       R19 R10 K11 ["vertexIds"]
      103 SETTABLEKS                       R19 R18 K11 ["vertexIds"]
      105 SETTABLEKS                       R11 R18 K6 ["indices"]
      107 SETTABLEKS                       R15 R18 K13 ["adornee"]
      109 SETTABLEKS                       R14 R18 K14 ["scale"]
      111 FASTPCALL                        pcall 2 ; [+2]
      112 GETIMPORT                        R16 K18 [pcall]
      114 CALL                             R16 2 0
      115 FORGLOOP                         R5 2 ; [-110]
      117 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R5 0
        1 MOVE                             R6 R1
        2 MOVE                             R7 R2
        3 MOVE                             R8 R3
        4 MOVE                             R9 R4
        5 LOADK                            R10 K0 ["_VertexSim"]
        6 CALL                             R5 5 0
        7 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R5 0
        1 MOVE                             R6 R1
        2 MOVE                             R7 R2
        3 MOVE                             R8 R3
        4 MOVE                             R9 R4
        5 LOADK                            R10 K0 ["_Manifold"]
        6 CALL                             R5 5 0
        7 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R5 0
        1 MOVE                             R6 R1
        2 MOVE                             R7 R2
        3 MOVE                             R8 R3
        4 MOVE                             R9 R4
        5 LOADK                            R10 K0 ["_OutsideCage"]
        6 CALL                             R5 5 0
        7 RETURN                           R0 0

PROTO_17:
        0 JUMPIF                           R1 ; [+1]
        1 RETURN                           R0 0
        2 MOVE                             R6 R0
        3 LOADNIL                          R7
        4 LOADNIL                          R8
        5 FORGPREP                         R6
        6 FASTCALL1                        TYPEOF R10 ; [+3]
        7 MOVE                             R12 R10
        8 GETIMPORT                        R11 K1 [typeof]
       10 CALL                             R11 1 1
       11 JUMPIFNOTEQKS                    R11 K2 ["table"] ; [+95]
       13 GETTABLE                         R11 R1 R9
       14 JUMPIFNOT                        R11 ; [+92]
       15 GETTABLEKS                       R12 R11 K3 ["editableMesh"]
       17 JUMPIFNOT                        R12 ; [+89]
       18 NEWTABLE                         R12 0 0
       20 MOVE                             R13 R10
       21 LOADNIL                          R14
       22 LOADNIL                          R15
       23 FORGPREP                         R13
       24 FASTCALL1                        TYPEOF R17 ; [+3]
       25 MOVE                             R19 R17
       26 GETIMPORT                        R18 K1 [typeof]
       28 CALL                             R18 1 1
       29 JUMPIFNOTEQKS                    R18 K2 ["table"] ; [+22]
       31 GETTABLEKS                       R18 R17 K4 ["type"]
       33 JUMPIFNOTEQKS                    R18 K5 ["faces"] ; [+18]
       35 GETTABLEKS                       R18 R17 K6 ["indices"]
       37 JUMPIFNOT                        R18 ; [+14]
       38 GETTABLEKS                       R18 R17 K6 ["indices"]
       40 LOADNIL                          R19
       41 LOADNIL                          R20
       42 FORGPREP                         R18
       43 FASTCALL2                        TABLE_INSERT R12 R22 ; [+5]
       45 MOVE                             R24 R12
       46 MOVE                             R25 R22
       47 GETIMPORT                        R23 K8 [table.insert]
       49 CALL                             R23 2 0
       50 FORGLOOP                         R18 2 ; [-8]
       52 FORGLOOP                         R13 2 ; [-29]
       54 LOADB                            R13 1
       55 LENGTH                           R14 R12
       56 LOADN                            R15 0
       57 JUMPIFLT                         R15 R14 ; [+5]
       59 MOVE                             R13 R5
       60 JUMPIFNOT                        R13 ; [+2]
       61 GETTABLEKS                       R13 R5 K9 ["alwaysBuild"]
       63 JUMPIFNOT                        R13 ; [+43]
       64 MOVE                             R14 R2
       65 MOVE                             R15 R9
       66 CALL                             R14 1 3
       67 MOVE                             R17 R3
       68 MOVE                             R19 R9
       69 MOVE                             R20 R4
       70 CONCAT                           R18 R19 R20
       71 MOVE                             R19 R14
       72 MOVE                             R20 R15
       73 CALL                             R17 3 1
       74 GETUPVAL                         R19 0
       75 GETTABLEKS                       R19 R19 K10 ["build"]
       77 DUPTABLE                         R20 K16 [{["editableMesh"], ["vertexIds"], ["faceIds"], ["indices"], ["adornee"], ["scale"], ["dataType"] = "faces"}]
       78 GETTABLEKS                       R21 R11 K3 ["editableMesh"]
       80 SETTABLEKS                       R21 R20 K3 ["editableMesh"]
       82 GETTABLEKS                       R21 R11 K11 ["vertexIds"]
       84 SETTABLEKS                       R21 R20 K11 ["vertexIds"]
       86 GETTABLEKS                       R21 R11 K12 ["faceIds"]
       88 SETTABLEKS                       R21 R20 K12 ["faceIds"]
       90 LENGTH                           R22 R12
       91 LOADN                            R23 0
       92 JUMPIFNOTLT                      R23 R22 ; [+3]
       94 MOVE                             R21 R12
       95 JUMP                             ; [+1]
       96 LOADNIL                          R21
       97 SETTABLEKS                       R21 R20 K6 ["indices"]
       99 SETTABLEKS                       R17 R20 K13 ["adornee"]
      101 SETTABLEKS                       R16 R20 K14 ["scale"]
      103 FASTPCALL                        pcall 2 ; [+2]
      104 GETIMPORT                        R18 K18 [pcall]
      106 CALL                             R18 2 0
      107 FORGLOOP                         R6 2 ; [-102]
      109 RETURN                           R0 0

PROTO_18:
        0 MOVE                             R4 R0
        1 LOADNIL                          R5
        2 LOADNIL                          R6
        3 FORGPREP                         R4
        4 FASTCALL1                        TYPEOF R8 ; [+3]
        5 MOVE                             R10 R8
        6 GETIMPORT                        R9 K1 [typeof]
        8 CALL                             R9 1 1
        9 JUMPIFNOTEQKS                    R9 K2 ["table"] ; [+72]
       11 NEWTABLE                         R9 0 0
       13 MOVE                             R10 R8
       14 LOADNIL                          R11
       15 LOADNIL                          R12
       16 FORGPREP                         R10
       17 FASTCALL1                        TYPEOF R14 ; [+3]
       18 MOVE                             R16 R14
       19 GETIMPORT                        R15 K1 [typeof]
       21 CALL                             R15 1 1
       22 JUMPIFNOTEQKS                    R15 K2 ["table"] ; [+27]
       24 GETTABLEKS                       R15 R14 K3 ["type"]
       26 JUMPIFNOTEQKS                    R15 K4 ["points"] ; [+23]
       28 GETTABLEKS                       R16 R14 K5 ["values"]
       30 FASTCALL1                        TYPEOF R16 ; [+2]
       31 GETIMPORT                        R15 K1 [typeof]
       33 CALL                             R15 1 1
       34 JUMPIFNOTEQKS                    R15 K2 ["table"] ; [+15]
       36 GETTABLEKS                       R16 R14 K5 ["values"]
       38 LENGTH                           R15 R16
       39 LOADN                            R16 0
       40 JUMPIFNOTLT                      R16 R15 ; [+9]
       42 GETTABLEKS                       R17 R14 K5 ["values"]
       44 FASTCALL2                        TABLE_INSERT R9 R17 ; [+4]
       46 MOVE                             R16 R9
       47 GETIMPORT                        R15 K7 [table.insert]
       49 CALL                             R15 2 0
       50 FORGLOOP                         R10 2 ; [-34]
       52 LENGTH                           R10 R9
       53 JUMPIFEQKN                       R10 K8 [0] ; [+28]
       55 MOVE                             R10 R1
       56 MOVE                             R11 R7
       57 CALL                             R10 1 3
       58 MOVE                             R13 R2
       59 MOVE                             R15 R7
       60 MOVE                             R16 R3
       61 CONCAT                           R14 R15 R16
       62 MOVE                             R15 R10
       63 MOVE                             R16 R11
       64 CALL                             R13 3 1
       65 MOVE                             R14 R9
       66 LOADNIL                          R15
       67 LOADNIL                          R16
       68 FORGPREP                         R14
       69 GETUPVAL                         R19 0
       70 MOVE                             R20 R13
       71 MOVE                             R21 R18
       72 GETUPVAL                         R22 1
       73 GETTABLEKS                       R22 R22 K9 ["COLOR_BAD"]
       75 GETUPVAL                         R23 1
       76 GETTABLEKS                       R23 R23 K10 ["SPHERE_RADIUS_SMALL"]
       78 MOVE                             R24 R12
       79 CALL                             R19 5 0
       80 FORGLOOP                         R14 2 ; [-12]
       82 FORGLOOP                         R4 2 ; [-79]
       84 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R5 0
        1 MOVE                             R6 R1
        2 MOVE                             R7 R2
        3 MOVE                             R8 R3
        4 MOVE                             R9 R4
        5 LOADK                            R10 K0 ["_DegenTriangles"]
        6 CALL                             R5 5 0
        7 GETUPVAL                         R5 1
        8 MOVE                             R6 R1
        9 MOVE                             R7 R3
       10 MOVE                             R8 R4
       11 LOADK                            R9 K0 ["_DegenTriangles"]
       12 CALL                             R5 4 0
       13 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R5 0
        1 MOVE                             R6 R1
        2 MOVE                             R7 R2
        3 MOVE                             R8 R3
        4 MOVE                             R9 R4
        5 LOADK                            R10 K0 ["_TriIntersection"]
        6 CALL                             R5 5 0
        7 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R5 0
        1 MOVE                             R6 R1
        2 MOVE                             R7 R2
        3 MOVE                             R8 R3
        4 MOVE                             R9 R4
        5 LOADK                            R10 K0 ["_CageDist"]
        6 CALL                             R5 5 0
        7 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R5 0
        1 MOVE                             R6 R1
        2 MOVE                             R7 R2
        3 MOVE                             R8 R3
        4 MOVE                             R9 R4
        5 LOADK                            R10 K0 ["_CageRelevancy"]
        6 DUPTABLE                         R11 K3 [{["alwaysBuild"] = True}]
        7 CALL                             R5 6 0
        8 RETURN                           R0 0

PROTO_23:
        0 JUMPIFNOT                        R0 ; [+3]
        1 GETTABLEKS                       R5 R0 K0 ["measurements"]
        3 JUMPIF                           R5 ; [+1]
        4 RETURN                           R0 0
        5 GETTABLEKS                       R5 R0 K1 ["referenceMeshes"]
        7 NEWTABLE                         R6 0 0
        9 GETTABLEKS                       R7 R0 K0 ["measurements"]
       11 LOADNIL                          R8
       12 LOADNIL                          R9
       13 FORGPREP                         R7
       14 FASTCALL1                        TYPEOF R11 ; [+3]
       15 MOVE                             R13 R11
       16 GETIMPORT                        R12 K3 [typeof]
       18 CALL                             R12 1 1
       19 JUMPIFNOTEQKS                    R12 K4 ["table"] ; [+39]
       21 GETUPVAL                         R13 0
       22 GETTABLE                         R12 R13 R10
       23 JUMPIFNOT                        R12 ; [+35]
       24 LOADB                            R13 0
       25 MOVE                             R14 R11
       26 LOADNIL                          R15
       27 LOADNIL                          R16
       28 FORGPREP                         R14
       29 GETTABLE                         R19 R1 R17
       30 JUMPIFNOT                        R19 ; [+2]
       31 LOADB                            R13 1
       32 JUMP                             ; [+2]
       33 FORGLOOP                         R14 1 ; [-5]
       35 JUMPIFNOT                        R13 ; [+23]
       36 GETIMPORT                        R14 K6 [pcall]
       38 MOVE                             R15 R12
       39 MOVE                             R16 R10
       40 MOVE                             R17 R11
       41 MOVE                             R18 R5
       42 MOVE                             R19 R2
       43 MOVE                             R20 R3
       44 CALL                             R14 6 2
       45 JUMPIF                           R14 ; [+11]
       46 GETIMPORT                        R16 K8 [warn]
       48 LOADK                            R17 K9 ["[AssetQualityValidation] measure-specific handler failed for"]
       49 MOVE                             R18 R10
       50 LOADK                            R19 K10 [":"]
       51 FASTCALL1                        TOSTRING R15 ; [+3]
       52 MOVE                             R21 R15
       53 GETIMPORT                        R20 K12 [tostring]
       55 CALL                             R20 1 1
       56 CALL                             R16 4 0
       57 LOADB                            R16 1
       58 SETTABLE                         R16 R6 R10
       59 FORGLOOP                         R7 2 ; [-46]
       61 GETTABLEKS                       R7 R0 K13 ["assetResults"]
       63 JUMPIFNOT                        R7 ; [+83]
       64 JUMPIFNOT                        R5 ; [+82]
       65 GETTABLEKS                       R7 R0 K13 ["assetResults"]
       67 LOADNIL                          R8
       68 LOADNIL                          R9
       69 FORGPREP                         R7
       70 GETTABLEKS                       R12 R11 K14 ["entries"]
       72 JUMPIF                           R12 ; [+2]
       73 NEWTABLE                         R12 0 0
       75 LOADNIL                          R13
       76 LOADNIL                          R14
       77 FORGPREP                         R12
       78 GETTABLEKS                       R17 R16 K15 ["stateName"]
       80 JUMPIFNOT                        R17 ; [+62]
       81 GETTABLE                         R18 R6 R17
       82 JUMPIF                           R18 ; [+60]
       83 GETUPVAL                         R19 0
       84 GETTABLE                         R18 R19 R17
       85 JUMPIFNOT                        R18 ; [+57]
       86 NEWTABLE                         R19 0 0
       88 MOVE                             R20 R5
       89 LOADNIL                          R21
       90 LOADNIL                          R22
       91 FORGPREP                         R20
       92 NEWTABLE                         R25 0 0
       94 SETTABLE                         R25 R19 R23
       95 FORGLOOP                         R20 1 ; [-4]
       97 GETIMPORT                        R20 K6 [pcall]
       99 MOVE                             R21 R18
      100 MOVE                             R22 R17
      101 MOVE                             R23 R19
      102 MOVE                             R24 R5
      103 MOVE                             R25 R2
      104 MOVE                             R26 R3
      105 CALL                             R20 6 2
      106 JUMPIF                           R20 ; [+11]
      107 GETIMPORT                        R22 K8 [warn]
      109 LOADK                            R23 K16 ["[AssetQualityValidation] entry-based handler failed for"]
      110 MOVE                             R24 R17
      111 LOADK                            R25 K10 [":"]
      112 FASTCALL1                        TOSTRING R21 ; [+3]
      113 MOVE                             R27 R21
      114 GETIMPORT                        R26 K12 [tostring]
      116 CALL                             R26 1 1
      117 CALL                             R22 4 0
      118 JUMPIFNOT                        R4 ; [+22]
      119 GETTABLE                         R22 R4 R17
      120 JUMPIF                           R22 ; [+20]
      121 NEWTABLE                         R22 0 0
      123 MOVE                             R23 R5
      124 LOADNIL                          R24
      125 LOADNIL                          R25
      126 FORGPREP                         R23
      127 FASTCALL2                        TABLE_INSERT R22 R26 ; [+5]
      129 MOVE                             R29 R22
      130 MOVE                             R30 R26
      131 GETIMPORT                        R28 K18 [table.insert]
      133 CALL                             R28 2 0
      134 FORGLOOP                         R23 1 ; [-8]
      136 LENGTH                           R23 R22
      137 LOADN                            R24 0
      138 JUMPIFNOTLT                      R24 R23 ; [+2]
      140 SETTABLE                         R22 R4 R17
      141 LOADB                            R22 1
      142 SETTABLE                         R22 R6 R17
      143 FORGLOOP                         R12 2 ; [-66]
      145 FORGLOOP                         R7 2 ; [-76]
      147 GETTABLEKS                       R7 R0 K0 ["measurements"]
      149 LOADNIL                          R8
      150 LOADNIL                          R9
      151 FORGPREP                         R7
      152 GETTABLE                         R12 R6 R10
      153 JUMPIF                           R12 ; [+227]
      154 FASTCALL1                        TYPEOF R11 ; [+3]
      155 MOVE                             R13 R11
      156 GETIMPORT                        R12 K3 [typeof]
      158 CALL                             R12 1 1
      159 JUMPIFNOTEQKS                    R12 K4 ["table"] ; [+221]
      161 MOVE                             R12 R11
      162 LOADNIL                          R13
      163 LOADNIL                          R14
      164 FORGPREP                         R12
      165 GETTABLE                         R17 R1 R15
      166 JUMPIFNOT                        R17 ; [+212]
      167 FASTCALL1                        TYPEOF R16 ; [+3]
      168 MOVE                             R18 R16
      169 GETIMPORT                        R17 K3 [typeof]
      171 CALL                             R17 1 1
      172 JUMPIFNOTEQKS                    R17 K4 ["table"] ; [+206]
      174 LOADN                            R17 0
      175 LOADB                            R18 0
      176 MOVE                             R19 R16
      177 LOADNIL                          R20
      178 LOADNIL                          R21
      179 FORGPREP                         R19
      180 FASTCALL1                        TYPEOF R23 ; [+3]
      181 MOVE                             R25 R23
      182 GETIMPORT                        R24 K3 [typeof]
      184 CALL                             R24 1 1
      185 JUMPIFNOTEQKS                    R24 K4 ["table"] ; [+191]
      187 GETTABLEKS                       R24 R23 K19 ["type"]
      189 JUMPIFNOTEQKS                    R24 K20 ["vertices"] ; [+73]
      191 JUMPIF                           R18 ; [+185]
      192 LOADB                            R18 1
      193 MOVE                             R24 R5
      194 JUMPIFNOT                        R24 ; [+1]
      195 GETTABLE                         R24 R5 R15
      196 JUMPIFNOT                        R24 ; [+180]
      197 GETTABLEKS                       R25 R24 K21 ["editableMesh"]
      199 JUMPIFNOT                        R25 ; [+177]
      200 MOVE                             R25 R2
      201 MOVE                             R26 R15
      202 CALL                             R25 1 3
      203 MOVE                             R28 R3
      204 MOVE                             R30 R15
      205 LOADK                            R31 K22 ["_Vertices"]
      206 CONCAT                           R29 R30 R31
      207 MOVE                             R30 R25
      208 MOVE                             R31 R26
      209 CALL                             R28 3 1
      210 GETUPVAL                         R30 1
      211 GETTABLEKS                       R30 R30 K23 ["build"]
      213 DUPTABLE                         R31 K30 [{["editableMesh"], ["vertexIds"], ["faceIds"], ["indices"], ["adornee"], ["scale"], ["dataType"] = "vertices"}]
      214 GETTABLEKS                       R32 R24 K21 ["editableMesh"]
      216 SETTABLEKS                       R32 R31 K21 ["editableMesh"]
      218 GETTABLEKS                       R32 R24 K24 ["vertexIds"]
      220 SETTABLEKS                       R32 R31 K24 ["vertexIds"]
      222 GETTABLEKS                       R32 R24 K25 ["faceIds"]
      224 SETTABLEKS                       R32 R31 K25 ["faceIds"]
      226 GETTABLEKS                       R32 R23 K26 ["indices"]
      228 SETTABLEKS                       R32 R31 K26 ["indices"]
      230 SETTABLEKS                       R28 R31 K27 ["adornee"]
      232 SETTABLEKS                       R27 R31 K28 ["scale"]
      234 FASTPCALL                        pcall 2 ; [+2]
      235 GETIMPORT                        R29 K6 [pcall]
      237 CALL                             R29 2 0
      238 GETUPVAL                         R30 2
      239 GETTABLEKS                       R30 R30 K23 ["build"]
      241 DUPTABLE                         R31 K31 [{"editableMesh", "vertexIds", "indices", "adornee", "scale"}]
      242 GETTABLEKS                       R32 R24 K21 ["editableMesh"]
      244 SETTABLEKS                       R32 R31 K21 ["editableMesh"]
      246 GETTABLEKS                       R32 R24 K24 ["vertexIds"]
      248 SETTABLEKS                       R32 R31 K24 ["vertexIds"]
      250 GETTABLEKS                       R32 R23 K26 ["indices"]
      252 SETTABLEKS                       R32 R31 K26 ["indices"]
      254 SETTABLEKS                       R28 R31 K27 ["adornee"]
      256 SETTABLEKS                       R27 R31 K28 ["scale"]
      258 FASTPCALL                        pcall 2 ; [+2]
      259 GETIMPORT                        R29 K6 [pcall]
      261 CALL                             R29 2 0
      262 JUMP                             ; [+114]
      263 GETTABLEKS                       R24 R23 K19 ["type"]
      265 JUMPIFNOTEQKS                    R24 K32 ["points"] ; [+38]
      267 GETTABLEKS                       R24 R23 K33 ["values"]
      269 JUMPIFNOT                        R24 ; [+34]
      270 ADDK                             R17 R17 K34 [1]
      271 GETUPVAL                         R25 3
      272 SUBK                             R28 R17 K34 [1]
      273 GETUPVAL                         R30 3
      274 LENGTH                           R29 R30
      275 MOD                              R27 R28 R29
      276 ADDK                             R26 R27 K34 [1]
      277 GETTABLE                         R24 R25 R26
      278 MOVE                             R25 R2
      279 MOVE                             R26 R15
      280 CALL                             R25 1 3
      281 MOVE                             R28 R3
      282 MOVE                             R29 R15
      283 MOVE                             R30 R25
      284 MOVE                             R31 R26
      285 CALL                             R28 3 1
      286 GETUPVAL                         R29 4
      287 MOVE                             R30 R28
      288 GETTABLEKS                       R31 R23 K33 ["values"]
      290 MOVE                             R32 R24
      291 GETUPVAL                         R33 5
      292 GETTABLEKS                       R33 R33 K35 ["SPHERE_RADIUS"]
      294 GETUPVAL                         R35 6
      295 GETTABLEKS                       R35 R35 K36 ["getEngineFeatureAssetQualityVisualizationShapes"]
      297 CALL                             R35 0 1
      298 JUMPIFNOT                        R35 ; [+2]
      299 MOVE                             R34 R27
      300 JUMP                             ; [+1]
      301 LOADNIL                          R34
      302 CALL                             R29 5 0
      303 JUMP                             ; [+73]
      304 GETUPVAL                         R24 6
      305 GETTABLEKS                       R24 R24 K36 ["getEngineFeatureAssetQualityVisualizationShapes"]
      307 CALL                             R24 0 1
      308 JUMPIFNOT                        R24 ; [+68]
      309 GETUPVAL                         R25 7
      310 GETTABLEKS                       R25 R25 K37 ["SHAPE_TYPES"]
      312 GETTABLEKS                       R26 R23 K19 ["type"]
      314 GETTABLE                         R24 R25 R26
      315 JUMPIFNOT                        R24 ; [+61]
      316 GETTABLEKS                       R24 R23 K33 ["values"]
      318 JUMPIFNOT                        R24 ; [+58]
      319 ADDK                             R17 R17 K34 [1]
      320 GETUPVAL                         R25 3
      321 SUBK                             R28 R17 K34 [1]
      322 GETUPVAL                         R30 3
      323 LENGTH                           R29 R30
      324 MOD                              R27 R28 R29
      325 ADDK                             R26 R27 K34 [1]
      326 GETTABLE                         R24 R25 R26
      327 MOVE                             R25 R2
      328 MOVE                             R26 R15
      329 CALL                             R25 1 3
      330 MOVE                             R28 R3
      331 GETUPVAL                         R29 8
      332 GETTABLEKS                       R29 R29 K38 ["getShapeVolumesPartName"]
      334 MOVE                             R30 R15
      335 MOVE                             R31 R10
      336 CALL                             R29 2 1
      337 MOVE                             R30 R25
      338 MOVE                             R31 R26
      339 CALL                             R28 3 1
      340 GETIMPORT                        R29 K6 [pcall]
      342 GETUPVAL                         R30 7
      343 GETTABLEKS                       R30 R30 K23 ["build"]
      345 DUPTABLE                         R31 K41 [{"shapeType", "values", "adornee", "scale", "color"}]
      346 GETTABLEKS                       R32 R23 K19 ["type"]
      348 SETTABLEKS                       R32 R31 K39 ["shapeType"]
      350 GETTABLEKS                       R32 R23 K33 ["values"]
      352 SETTABLEKS                       R32 R31 K33 ["values"]
      354 SETTABLEKS                       R28 R31 K27 ["adornee"]
      356 SETTABLEKS                       R27 R31 K28 ["scale"]
      358 SETTABLEKS                       R24 R31 K40 ["color"]
      360 CALL                             R29 2 2
      361 JUMPIF                           R29 ; [+15]
      362 GETIMPORT                        R31 K8 [warn]
      364 LOADK                            R32 K42 ["[AssetQualityValidation] failed to build"]
      365 GETTABLEKS                       R33 R23 K19 ["type"]
      367 LOADK                            R34 K43 ["for"]
      368 MOVE                             R35 R10
      369 MOVE                             R36 R15
      370 LOADK                            R37 K10 [":"]
      371 FASTCALL1                        TOSTRING R30 ; [+3]
      372 MOVE                             R39 R30
      373 GETIMPORT                        R38 K12 [tostring]
      375 CALL                             R38 1 1
      376 CALL                             R31 7 0
      377 FORGLOOP                         R19 2 ; [-198]
      379 FORGLOOP                         R12 2 ; [-215]
      381 FORGLOOP                         R7 2 ; [-230]
      383 RETURN                           R0 0

PROTO_24:
        0 MOVE                             R3 R0
        1 LOADK                            R4 K0 ["_"]
        2 LOADK                            R5 K1 ["ShapeVolumes_"]
        3 MOVE                             R6 R1
        4 CONCAT                           R2 R3 R6
        5 RETURN                           R2 1

PROTO_25:
        0 GETIMPORT                        R2 K2 [string.find]
        2 MOVE                             R3 R0
        3 LOADK                            R4 K3 ["ShapeVolumes_"]
        4 LOADN                            R5 1
        5 LOADB                            R6 1
        6 CALL                             R2 4 2
        7 LOADB                            R4 0
        8 JUMPIFEQKNIL                     R3 ; [+12]
       10 ADDK                             R7 R3 K4 [1]
       11 FASTCALL2                        STRING_SUB R0 R7 ; [+4]
       13 MOVE                             R6 R0
       14 GETIMPORT                        R5 K6 [string.sub]
       16 CALL                             R5 2 1
       17 JUMPIFNOTEQ                      R5 R1 ; [+2]
       19 LOADB                            R4 0 +1
       20 LOADB                            R4 1
       21 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetQualityValidation"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Bin"]
       11 GETTABLEKS                       R2 R2 K7 ["Common"]
       13 GETTABLEKS                       R2 R2 K8 ["defineLuaFlags"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Packages"]
       20 GETTABLEKS                       R3 R3 K10 ["UGCValidation"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETIMPORT                        R4 K1 [script]
       27 GETTABLEKS                       R4 R4 K11 ["Parent"]
       29 GETTABLEKS                       R4 R4 K12 ["fixUpPreValidation"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETIMPORT                        R5 K1 [script]
       36 GETTABLEKS                       R5 R5 K11 ["Parent"]
       38 GETTABLEKS                       R5 R5 K13 ["Visualization"]
       40 GETTABLEKS                       R5 R5 K14 ["FaceWireframe"]
       42 GETTABLEKS                       R5 R5 K14 ["FaceWireframe"]
       44 CALL                             R4 1 1
       45 GETIMPORT                        R5 K5 [require]
       47 GETIMPORT                        R6 K1 [script]
       49 GETTABLEKS                       R6 R6 K11 ["Parent"]
       51 GETTABLEKS                       R6 R6 K13 ["Visualization"]
       53 GETTABLEKS                       R6 R6 K15 ["VertexSphereMarkers"]
       55 GETTABLEKS                       R6 R6 K15 ["VertexSphereMarkers"]
       57 CALL                             R5 1 1
       58 GETIMPORT                        R6 K5 [require]
       60 GETIMPORT                        R7 K1 [script]
       62 GETTABLEKS                       R7 R7 K11 ["Parent"]
       64 GETTABLEKS                       R7 R7 K13 ["Visualization"]
       66 GETTABLEKS                       R7 R7 K16 ["ShapeVolumes"]
       68 GETTABLEKS                       R7 R7 K16 ["ShapeVolumes"]
       70 CALL                             R6 1 1
       71 GETIMPORT                        R7 K5 [require]
       73 GETIMPORT                        R8 K1 [script]
       75 GETTABLEKS                       R8 R8 K11 ["Parent"]
       77 GETTABLEKS                       R8 R8 K13 ["Visualization"]
       79 GETTABLEKS                       R8 R8 K17 ["Constants"]
       81 CALL                             R7 1 1
       82 GETTABLEKS                       R8 R7 K18 ["POINT_COLORS"]
       84 NEWTABLE                         R9 16 0
       86 GETIMPORT                        R10 K20 [game]
       88 LOADK                            R12 K21 ["AssetQualityService"]
       89 NAMECALL                         R10 R10 K22 ["GetService"]
       91 CALL                             R10 2 1
       92 SETTABLEKS                       R10 R9 K21 ["AssetQualityService"]
       94 DUPCLOSURE                       R10 K23 [PROTO_1]
       95 CAPTURE                          VAL R3
       96 CAPTURE                          VAL R2
       97 DUPCLOSURE                       R11 K24 [PROTO_2]
       98 CAPTURE                          VAL R10
       99 CAPTURE                          VAL R3
      100 SETTABLEKS                       R11 R9 K25 ["buildValidationInputs"]
      102 DUPTABLE                         R11 K28 [{"Body", "DynamicHead"}]
      103 GETIMPORT                        R12 K32 [Enum.BundleType.BodyParts]
      105 SETTABLEKS                       R12 R11 K26 ["Body"]
      107 GETIMPORT                        R12 K33 [Enum.BundleType.DynamicHead]
      109 SETTABLEKS                       R12 R11 K27 ["DynamicHead"]
      111 DUPCLOSURE                       R12 K34 [PROTO_3]
      112 SETTABLEKS                       R12 R9 K35 ["isBodyBundleSelected"]
      114 DUPCLOSURE                       R12 K36 [PROTO_4]
      115 SETTABLEKS                       R12 R9 K37 ["isDynamicHeadSelected"]
      117 DUPCLOSURE                       R12 K38 [PROTO_5]
      118 CAPTURE                          VAL R11
      119 CAPTURE                          VAL R9
      120 SETTABLEKS                       R12 R9 K39 ["validateViaUploadUtil"]
      122 DUPCLOSURE                       R12 K40 [PROTO_6]
      123 CAPTURE                          VAL R1
      124 SETTABLEKS                       R12 R9 K41 ["buildValidationSettings"]
      126 DUPCLOSURE                       R12 K42 [PROTO_7]
      127 SETTABLEKS                       R12 R9 K43 ["processValidationEntries"]
      129 NEWTABLE                         R12 0 6
      131 LOADK                            R13 K14 ["FaceWireframe"]
      132 LOADK                            R14 K44 ["VertexIncidentEdges"]
      133 LOADK                            R15 K15 ["VertexSphereMarkers"]
      134 LOADK                            R16 K45 ["FaceColorHeatmap"]
      135 LOADK                            R17 K46 ["DualMeshOverlay"]
      136 LOADK                            R18 K16 ["ShapeVolumes"]
      137 SETLIST                          R12 R13 6 [1]
      139 NEWTABLE                         R13 8 0
      141 NEWTABLE                         R14 1 0
      143 LOADB                            R15 1
      144 SETTABLEKS                       R15 R14 K15 ["VertexSphereMarkers"]
      146 SETTABLEKS                       R14 R13 K47 ["Measure_Dynamic_Head"]
      148 NEWTABLE                         R14 1 0
      150 LOADB                            R15 1
      151 SETTABLEKS                       R15 R14 K15 ["VertexSphereMarkers"]
      153 SETTABLEKS                       R14 R13 K48 ["Measure_Dynamic_Head_ML_Hybrid"]
      155 LOADNIL                          R14
      156 SETTABLEKS                       R14 R13 K49 ["Measure_Cage_Distance_Head"]
      158 NEWTABLE                         R14 1 0
      160 LOADB                            R15 1
      161 SETTABLEKS                       R15 R14 K15 ["VertexSphereMarkers"]
      163 SETTABLEKS                       R14 R13 K50 ["Measure_Vertex_Similarity"]
      165 NEWTABLE                         R14 1 0
      167 LOADB                            R15 1
      168 SETTABLEKS                       R15 R14 K15 ["VertexSphereMarkers"]
      170 SETTABLEKS                       R14 R13 K51 ["Measure_Mesh_Manifold"]
      172 NEWTABLE                         R14 1 0
      174 LOADB                            R15 1
      175 SETTABLEKS                       R15 R14 K46 ["DualMeshOverlay"]
      177 SETTABLEKS                       R14 R13 K52 ["Measure_Triangle_Intersection"]
      179 NEWTABLE                         R14 1 0
      181 LOADB                            R15 1
      182 SETTABLEKS                       R15 R14 K46 ["DualMeshOverlay"]
      184 SETTABLEKS                       R14 R13 K53 ["Measure_Degen_Triangles"]
      186 LOADNIL                          R14
      187 SETTABLEKS                       R14 R13 K54 ["Measure_Mesh_Outside_OuterCage"]
      189 NEWTABLE                         R14 0 0
      191 MOVE                             R15 R13
      192 LOADNIL                          R16
      193 LOADNIL                          R17
      194 FORGPREP                         R15
      195 NEWTABLE                         R20 0 0
      197 MOVE                             R21 R12
      198 LOADNIL                          R22
      199 LOADNIL                          R23
      200 FORGPREP                         R21
      201 JUMPIFNOT                        R19 ; [+2]
      202 GETTABLE                         R26 R19 R25
      203 JUMPIF                           R26 ; [+2]
      204 LOADB                            R26 1
      205 SETTABLE                         R26 R20 R25
      206 FORGLOOP                         R21 2 ; [-6]
      208 SETTABLE                         R20 R14 R18
      209 FORGLOOP                         R15 2 ; [-15]
      211 DUPTABLE                         R15 K57 [{["Measure_Dynamic_Head"] = "DynHead", ["Measure_Dynamic_Head_ML_Hybrid"] = "MLHybrid"}]
      212 NEWTABLE                         R16 8 0
      214 LOADK                            R17 K58 ["CageDist"]
      215 SETTABLEKS                       R17 R16 K59 ["Measure_Cage_Mesh_Distance"]
      217 LOADK                            R17 K60 ["CageRelevancy"]
      218 SETTABLEKS                       R17 R16 K61 ["Measure_Cage_Relevancy"]
      220 LOADK                            R17 K62 ["DegenTriangles"]
      221 SETTABLEKS                       R17 R16 K53 ["Measure_Degen_Triangles"]
      223 LOADK                            R17 K63 ["TriIntersection"]
      224 SETTABLEKS                       R17 R16 K52 ["Measure_Triangle_Intersection"]
      226 LOADK                            R17 K64 ["OutsideCage"]
      227 SETTABLEKS                       R17 R16 K54 ["Measure_Mesh_Outside_OuterCage"]
      229 LOADK                            R17 K65 ["VertexSim"]
      230 SETTABLEKS                       R17 R16 K50 ["Measure_Vertex_Similarity"]
      232 LOADK                            R17 K66 ["Manifold"]
      233 SETTABLEKS                       R17 R16 K51 ["Measure_Mesh_Manifold"]
      235 MOVE                             R17 R15
      236 LOADNIL                          R18
      237 LOADNIL                          R19
      238 FORGPREP                         R17
      239 SETTABLE                         R21 R16 R20
      240 FORGLOOP                         R17 2 ; [-2]
      242 NEWTABLE                         R17 0 0
      244 DUPCLOSURE                       R18 K67 [PROTO_8]
      245 CAPTURE                          VAL R1
      246 DUPCLOSURE                       R19 K68 [PROTO_10]
      247 DUPCLOSURE                       R20 K69 [PROTO_11]
      248 CAPTURE                          VAL R15
      249 SETTABLEKS                       R20 R9 K70 ["getDynamicHeadLandmarkPartName"]
      251 DUPTABLE                         R20 K74 [{"left_eye_landmark_positions", "right_eye_landmark_positions", "mouth_landmark_positions"}]
      252 GETIMPORT                        R21 K77 [Color3.fromRGB]
      254 LOADN                            R22 255
      255 LOADN                            R23 64
      256 LOADN                            R24 64
      257 CALL                             R21 3 1
      258 SETTABLEKS                       R21 R20 K71 ["left_eye_landmark_positions"]
      260 GETIMPORT                        R21 K77 [Color3.fromRGB]
      262 LOADN                            R22 64
      263 LOADN                            R23 160
      264 LOADN                            R24 255
      265 CALL                             R21 3 1
      266 SETTABLEKS                       R21 R20 K72 ["right_eye_landmark_positions"]
      268 GETIMPORT                        R21 K77 [Color3.fromRGB]
      270 LOADN                            R22 64
      271 LOADN                            R23 200
      272 LOADN                            R24 64
      273 CALL                             R21 3 1
      274 SETTABLEKS                       R21 R20 K73 ["mouth_landmark_positions"]
      276 DUPCLOSURE                       R21 K78 [PROTO_12]
      277 CAPTURE                          VAL R1
      278 CAPTURE                          VAL R9
      279 CAPTURE                          VAL R20
      280 CAPTURE                          VAL R19
      281 CAPTURE                          VAL R7
      282 MOVE                             R22 R15
      283 LOADNIL                          R23
      284 LOADNIL                          R24
      285 FORGPREP                         R22
      286 SETTABLE                         R21 R17 R25
      287 FORGLOOP                         R22 1 ; [-2]
      289 DUPCLOSURE                       R22 K79 [PROTO_13]
      290 CAPTURE                          VAL R4
      291 CAPTURE                          VAL R5
      292 DUPCLOSURE                       R23 K80 [PROTO_14]
      293 CAPTURE                          VAL R22
      294 SETTABLEKS                       R23 R17 K50 ["Measure_Vertex_Similarity"]
      296 DUPCLOSURE                       R23 K81 [PROTO_15]
      297 CAPTURE                          VAL R22
      298 SETTABLEKS                       R23 R17 K51 ["Measure_Mesh_Manifold"]
      300 DUPCLOSURE                       R23 K82 [PROTO_16]
      301 CAPTURE                          VAL R22
      302 SETTABLEKS                       R23 R17 K54 ["Measure_Mesh_Outside_OuterCage"]
      304 DUPCLOSURE                       R23 K83 [PROTO_17]
      305 CAPTURE                          VAL R4
      306 DUPCLOSURE                       R24 K84 [PROTO_18]
      307 CAPTURE                          VAL R19
      308 CAPTURE                          VAL R7
      309 DUPCLOSURE                       R25 K85 [PROTO_19]
      310 CAPTURE                          VAL R23
      311 CAPTURE                          VAL R24
      312 SETTABLEKS                       R25 R17 K53 ["Measure_Degen_Triangles"]
      314 DUPCLOSURE                       R25 K86 [PROTO_20]
      315 CAPTURE                          VAL R23
      316 SETTABLEKS                       R25 R17 K52 ["Measure_Triangle_Intersection"]
      318 DUPCLOSURE                       R25 K87 [PROTO_21]
      319 CAPTURE                          VAL R22
      320 SETTABLEKS                       R25 R17 K59 ["Measure_Cage_Mesh_Distance"]
      322 DUPCLOSURE                       R25 K88 [PROTO_22]
      323 CAPTURE                          VAL R23
      324 SETTABLEKS                       R25 R17 K61 ["Measure_Cage_Relevancy"]
      326 DUPCLOSURE                       R25 K89 [PROTO_23]
      327 CAPTURE                          VAL R17
      328 CAPTURE                          VAL R4
      329 CAPTURE                          VAL R5
      330 CAPTURE                          VAL R8
      331 CAPTURE                          VAL R19
      332 CAPTURE                          VAL R7
      333 CAPTURE                          VAL R1
      334 CAPTURE                          VAL R6
      335 CAPTURE                          VAL R9
      336 SETTABLEKS                       R25 R9 K90 ["buildMeasurementVisualization"]
      338 SETTABLEKS                       R14 R9 K91 ["MEASURE_VIS_EXCLUSIONS"]
      340 SETTABLEKS                       R16 R9 K92 ["MEASURE_VIS_FILTER"]
      342 DUPCLOSURE                       R25 K93 [PROTO_24]
      343 SETTABLEKS                       R25 R9 K94 ["getShapeVolumesPartName"]
      345 DUPCLOSURE                       R25 K95 [PROTO_25]
      346 SETTABLEKS                       R25 R9 K96 ["isShapeVolumesPartForOtherMeasure"]
      348 RETURN                           R9 1
