PROTO_0:
        0 LOADB                            R1 1
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["Model"]
        4 JUMPIFEQ                         R0 R2 ; [+8]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K1 ["MeshPart"]
        9 JUMPIFEQ                         R0 R2 ; [+2]
       11 LOADB                            R1 0 +1
       12 LOADB                            R1 1
       13 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Model"]
        3 JUMPIFEQ                         R0 R2 ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["assetId"]
        2 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["map"]
        3 GETTABLEKS                       R2 R0 K1 ["responseBody"]
        5 GETTABLEKS                       R2 R2 K2 ["results"]
        7 DUPCLOSURE                       R3 K3 [PROTO_2]
        8 CALL                             R1 2 -1
        9 RETURN                           R1 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Failed to fetch asset dependencies for asset %*: %*"]
        2 GETUPVAL                         R4 1
        3 GETUPVAL                         R5 2
        4 GETTABLEKS                       R5 R5 K1 ["pretty"]
        6 MOVE                             R6 R0
        7 CALL                             R5 1 1
        8 NAMECALL                         R2 R2 K2 ["format"]
       10 CALL                             R2 3 1
       11 CALL                             R1 1 0
       12 NEWTABLE                         R1 0 0
       14 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["GetAssetDependenciesRequest"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 NAMECALL                         R1 R1 K1 ["makeRequest"]
        7 CALL                             R1 1 1
        8 DUPCLOSURE                       R3 K2 [PROTO_3]
        9 CAPTURE                          UPVAL U1
       10 NEWCLOSURE                       R4 P1
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U1
       14 NAMECALL                         R1 R1 K3 ["andThen"]
       16 CALL                             R1 3 -1
       17 RETURN                           R1 -1

PROTO_6:
        0 GETTABLEKS                       R2 R0 K0 ["responseBody"]
        2 GETTABLEKS                       R2 R2 K1 ["data"]
        4 GETTABLEN                        R1 R2 1
        5 LOADB                            R2 0
        6 JUMPIFEQKNIL                     R1 ; [+12]
        8 LOADB                            R2 0
        9 GETTABLEKS                       R3 R1 K2 ["assetId"]
       11 JUMPIFEQKNIL                     R3 ; [+7]
       13 GETTABLEKS                       R3 R1 K3 ["assetVersionNumber"]
       15 JUMPIFNOTEQKNIL                  R3 ; [+2]
       17 LOADB                            R2 0 +1
       18 LOADB                            R2 1
       19 RETURN                           R2 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Failed to fetch package metadata for asset %*: %*"]
        2 GETUPVAL                         R4 1
        3 GETUPVAL                         R5 2
        4 GETTABLEKS                       R5 R5 K1 ["pretty"]
        6 MOVE                             R6 R0
        7 CALL                             R5 1 1
        8 NAMECALL                         R2 R2 K2 ["format"]
       10 CALL                             R2 3 1
       11 CALL                             R1 1 0
       12 LOADB                            R1 0
       13 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["PostPackageMetadataGetRequest"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 NAMECALL                         R1 R1 K1 ["makeRequest"]
        7 CALL                             R1 1 1
        8 DUPCLOSURE                       R3 K2 [PROTO_6]
        9 NEWCLOSURE                       R4 P1
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          VAL R0
       12 CAPTURE                          UPVAL U2
       13 NAMECALL                         R1 R1 K3 ["andThen"]
       15 CALL                             R1 3 -1
       16 RETURN                           R1 -1

PROTO_9:
        0 GETUPVAL                         R5 0
        1 CALL                             R5 0 1
        2 NOT                              R4 R5
        3 FASTCALL2K                       ASSERT R4 K0 ; [+4]
        5 LOADK                            R5 K0 ["getCreatorName is replaced by getExplicitCreatorNameAsync when FFlagAmrExplicitCreatorTypes is on"]
        6 GETIMPORT                        R3 K2 [assert]
        8 CALL                             R3 2 0
        9 GETTABLEKS                       R3 R2 K3 ["Id"]
       11 JUMPIFNOTEQ                      R1 R3 ; [+4]
       13 GETTABLEKS                       R3 R2 K4 ["Name"]
       15 RETURN                           R3 1
       16 GETTABLEKS                       R3 R0 K5 ["userId"]
       18 JUMPIFNOT                        R3 ; [+15]
       19 GETUPVAL                         R4 1
       20 GETTABLEKS                       R4 R4 K6 ["GetNameFromUserIdAsync"]
       22 GETUPVAL                         R5 1
       23 MOVE                             R6 R1
       24 FASTPCALL                        pcall 3 ; [+2]
       25 GETIMPORT                        R3 K8 [pcall]
       27 CALL                             R3 3 2
       28 JUMPIFNOT                        R3 ; [+2]
       29 MOVE                             R5 R4
       30 RETURN                           R5 1
       31 GETTABLEKS                       R5 R0 K5 ["userId"]
       33 RETURN                           R5 1
       34 GETUPVAL                         R4 2
       35 GETTABLEKS                       R4 R4 K9 ["GetGroupInfoAsync"]
       37 GETUPVAL                         R5 2
       38 MOVE                             R6 R1
       39 FASTPCALL                        pcall 3 ; [+2]
       40 GETIMPORT                        R3 K8 [pcall]
       42 CALL                             R3 3 2
       43 JUMPIFNOT                        R3 ; [+3]
       44 GETTABLEKS                       R5 R4 K4 ["Name"]
       46 RETURN                           R5 1
       47 GETTABLEKS                       R5 R0 K10 ["groupId"]
       49 RETURN                           R5 1

PROTO_10:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["ScopeType"]
        3 GETTABLEKS                       R4 R4 K1 ["User"]
        5 JUMPIFNOTEQ                      R1 R4 ; [+23]
        7 GETTABLEKS                       R4 R3 K2 ["Id"]
        9 JUMPIFNOTEQ                      R2 R4 ; [+4]
       11 GETTABLEKS                       R4 R3 K3 ["Name"]
       13 RETURN                           R4 1
       14 GETUPVAL                         R5 1
       15 GETTABLEKS                       R5 R5 K4 ["GetNameFromUserIdAsync"]
       17 GETUPVAL                         R6 1
       18 MOVE                             R7 R2
       19 FASTPCALL                        pcall 3 ; [+2]
       20 GETIMPORT                        R4 K6 [pcall]
       22 CALL                             R4 3 2
       23 JUMPIFNOT                        R4 ; [+2]
       24 MOVE                             R6 R5
       25 RETURN                           R6 1
       26 GETTABLEKS                       R6 R0 K7 ["userId"]
       28 RETURN                           R6 1
       29 GETUPVAL                         R4 0
       30 GETTABLEKS                       R4 R4 K0 ["ScopeType"]
       32 GETTABLEKS                       R4 R4 K8 ["Group"]
       34 JUMPIFNOTEQ                      R1 R4 ; [+17]
       36 GETUPVAL                         R5 2
       37 GETTABLEKS                       R5 R5 K9 ["GetGroupInfoAsync"]
       39 GETUPVAL                         R6 2
       40 MOVE                             R7 R2
       41 FASTPCALL                        pcall 3 ; [+2]
       42 GETIMPORT                        R4 K6 [pcall]
       44 CALL                             R4 3 2
       45 JUMPIFNOT                        R4 ; [+3]
       46 GETTABLEKS                       R6 R5 K3 ["Name"]
       48 RETURN                           R6 1
       49 GETTABLEKS                       R6 R0 K10 ["groupId"]
       51 RETURN                           R6 1
       52 GETUPVAL                         R4 3
       53 MOVE                             R5 R2
       54 CALL                             R4 1 1
       55 NAMECALL                         R4 R4 K11 ["await"]
       57 CALL                             R4 1 2
       58 JUMPIFNOT                        R4 ; [+6]
       59 GETTABLEKS                       R7 R5 K12 ["name"]
       61 JUMPIFNOT                        R7 ; [+3]
       62 GETTABLEKS                       R6 R5 K12 ["name"]
       64 RETURN                           R6 1
       65 GETTABLEKS                       R6 R0 K13 ["experienceId"]
       67 RETURN                           R6 1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["IsPackage"]
        3 GETUPVAL                         R1 0
        4 RETURN                           R1 1

PROTO_12:
        0 GETTABLEKS                       R1 R0 K0 ["responseBody"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R3 R1 K1 ["assetType"]
        5 CALL                             R2 1 1
        6 JUMPIF                           R2 ; [+11]
        7 GETUPVAL                         R3 1
        8 LOADK                            R4 K2 ["Skipping asset %* with unsupported asset type %*"]
        9 GETUPVAL                         R6 2
       10 GETTABLEKS                       R7 R1 K1 ["assetType"]
       12 NAMECALL                         R4 R4 K3 ["format"]
       14 CALL                             R4 3 1
       15 CALL                             R3 1 0
       16 LOADNIL                          R3
       17 RETURN                           R3 1
       18 GETTABLEKS                       R3 R1 K4 ["creationContext"]
       20 GETTABLEKS                       R3 R3 K5 ["creator"]
       22 LOADNIL                          R4
       23 LOADNIL                          R5
       24 LOADNIL                          R6
       25 GETUPVAL                         R7 3
       26 CALL                             R7 0 1
       27 JUMPIFNOT                        R7 ; [+48]
       28 GETUPVAL                         R7 4
       29 GETTABLEKS                       R9 R3 K6 ["userId"]
       31 FASTCALL1                        TONUMBER R9 ; [+2]
       32 GETIMPORT                        R8 K8 [tonumber]
       34 CALL                             R8 1 1
       35 GETTABLEKS                       R10 R3 K9 ["groupId"]
       37 FASTCALL1                        TONUMBER R10 ; [+2]
       38 GETIMPORT                        R9 K8 [tonumber]
       40 CALL                             R9 1 1
       41 GETTABLEKS                       R11 R3 K10 ["experienceId"]
       43 FASTCALL1                        TONUMBER R11 ; [+2]
       44 GETIMPORT                        R10 K8 [tonumber]
       46 CALL                             R10 1 1
       47 CALL                             R7 3 1
       48 JUMPIF                           R7 ; [+15]
       49 GETIMPORT                        R8 K12 [warn]
       51 LOADK                            R9 K13 ["Skipping asset %* with unsupported creator %*"]
       52 GETUPVAL                         R11 2
       53 GETUPVAL                         R12 5
       54 GETTABLEKS                       R12 R12 K14 ["pretty"]
       56 MOVE                             R13 R3
       57 CALL                             R12 1 1
       58 NAMECALL                         R9 R9 K3 ["format"]
       60 CALL                             R9 3 1
       61 CALL                             R8 1 0
       62 LOADNIL                          R8
       63 RETURN                           R8 1
       64 GETTABLEKS                       R4 R7 K15 ["Id"]
       66 GETTABLEKS                       R5 R7 K16 ["Type"]
       68 GETUPVAL                         R8 6
       69 MOVE                             R9 R3
       70 MOVE                             R10 R5
       71 MOVE                             R11 R4
       72 GETUPVAL                         R12 7
       73 CALL                             R8 4 1
       74 MOVE                             R6 R8
       75 JUMP                             ; [+30]
       76 GETTABLEKS                       R8 R3 K6 ["userId"]
       78 JUMPIF                           R8 ; [+2]
       79 GETTABLEKS                       R8 R3 K9 ["groupId"]
       81 FASTCALL1                        TONUMBER R8 ; [+2]
       82 GETIMPORT                        R7 K8 [tonumber]
       84 CALL                             R7 1 1
       85 MOVE                             R4 R7
       86 GETTABLEKS                       R7 R3 K6 ["userId"]
       88 JUMPIFNOT                        R7 ; [+6]
       89 GETUPVAL                         R7 8
       90 GETTABLEKS                       R7 R7 K17 ["ScopeType"]
       92 GETTABLEKS                       R5 R7 K18 ["User"]
       94 JUMP                             ; [+5]
       95 GETUPVAL                         R7 8
       96 GETTABLEKS                       R7 R7 K17 ["ScopeType"]
       98 GETTABLEKS                       R5 R7 K19 ["Group"]
      100 GETUPVAL                         R7 9
      101 MOVE                             R8 R3
      102 MOVE                             R9 R4
      103 GETUPVAL                         R10 7
      104 CALL                             R7 3 1
      105 MOVE                             R6 R7
      106 DUPTABLE                         R7 K22 [{"Id", "Name", "Type", "Uid"}]
      107 SETTABLEKS                       R4 R7 K15 ["Id"]
      109 SETTABLEKS                       R6 R7 K20 ["Name"]
      111 SETTABLEKS                       R5 R7 K16 ["Type"]
      113 GETUPVAL                         R8 10
      114 MOVE                             R9 R5
      115 MOVE                             R10 R4
      116 CALL                             R8 2 1
      117 SETTABLEKS                       R8 R7 K21 ["Uid"]
      119 GETUPVAL                         R9 11
      120 CALL                             R9 0 1
      121 JUMPIFNOT                        R9 ; [+16]
      122 GETTABLEKS                       R9 R1 K23 ["isPublished"]
      124 JUMPIFNOTEQKB                    R9 TRUE ; [+7]
      126 GETUPVAL                         R8 8
      127 GETTABLEKS                       R8 R8 K24 ["DraftStatus"]
      129 GETTABLEKS                       R8 R8 K25 ["Published"]
      131 JUMP                             ; [+7]
      132 GETUPVAL                         R8 8
      133 GETTABLEKS                       R8 R8 K24 ["DraftStatus"]
      135 GETTABLEKS                       R8 R8 K26 ["Draft"]
      137 JUMP                             ; [+1]
      138 LOADNIL                          R8
      139 GETUPVAL                         R9 12
      140 GETTABLEKS                       R10 R1 K27 ["revisionCreateTime"]
      142 CALL                             R9 1 1
      143 GETUPVAL                         R10 13
      144 GETTABLEKS                       R10 R10 K28 ["convertScopeTypeToAccountType"]
      146 MOVE                             R11 R5
      147 CALL                             R10 1 1
      148 DUPTABLE                         R11 K42 [{["Path"], ["AssetId"], ["AssetType"], ["DisplayName"], ["VersionNumber"], ["Created"], ["Modified"], ["ModerationStatus"], ["DraftStatus"], ["Creator"], ["Source"], ["Archived"], ["IsPackage"] = }]
      149 LOADK                            R12 K43 ["%*/%*/creator-inventory-items/asset-%*"]
      150 MOVE                             R14 R10
      151 MOVE                             R15 R4
      152 GETUPVAL                         R16 2
      153 NAMECALL                         R12 R12 K3 ["format"]
      155 CALL                             R12 4 1
      156 SETTABLEKS                       R12 R11 K29 ["Path"]
      158 GETUPVAL                         R12 2
      159 SETTABLEKS                       R12 R11 K30 ["AssetId"]
      161 SETTABLEKS                       R2 R11 K31 ["AssetType"]
      163 GETTABLEKS                       R12 R1 K44 ["displayName"]
      165 SETTABLEKS                       R12 R11 K32 ["DisplayName"]
      167 GETTABLEKS                       R13 R1 K45 ["revisionId"]
      169 FASTCALL1                        TONUMBER R13 ; [+2]
      170 GETIMPORT                        R12 K8 [tonumber]
      172 CALL                             R12 1 1
      173 SETTABLEKS                       R12 R11 K33 ["VersionNumber"]
      175 SETTABLEKS                       R9 R11 K34 ["Created"]
      177 SETTABLEKS                       R9 R11 K35 ["Modified"]
      179 GETTABLEKS                       R12 R1 K46 ["moderationResult"]
      181 GETTABLEKS                       R12 R12 K47 ["moderationState"]
      183 SETTABLEKS                       R12 R11 K36 ["ModerationStatus"]
      185 SETTABLEKS                       R8 R11 K24 ["DraftStatus"]
      187 SETTABLEKS                       R7 R11 K37 ["Creator"]
      189 GETUPVAL                         R12 8
      190 GETTABLEKS                       R12 R12 K48 ["ItemSource"]
      192 GETTABLEKS                       R12 R12 K49 ["Uploaded"]
      194 SETTABLEKS                       R12 R11 K38 ["Source"]
      196 GETTABLEKS                       R13 R1 K50 ["state"]
      198 JUMPIFNOTEQKS                    R13 K51 ["Active"] ; [+2]
      200 LOADB                            R12 0 +1
      201 LOADB                            R12 1
      202 SETTABLEKS                       R12 R11 K39 ["Archived"]
      204 GETTABLEKS                       R13 R11 K31 ["AssetType"]
      206 GETUPVAL                         R14 14
      207 GETTABLEKS                       R14 R14 K52 ["Model"]
      209 JUMPIFEQ                         R13 R14 ; [+2]
      211 LOADB                            R12 0 +1
      212 LOADB                            R12 1
      213 JUMPIF                           R12 ; [+1]
      214 RETURN                           R11 1
      215 GETUPVAL                         R12 15
      216 GETUPVAL                         R13 2
      217 CALL                             R12 1 1
      218 NEWCLOSURE                       R14 P0
      219 CAPTURE                          VAL R11
      220 NAMECALL                         R12 R12 K53 ["andThen"]
      222 CALL                             R12 2 -1
      223 RETURN                           R12 -1

PROTO_13:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Failed to fetch asset details for asset %*: %*"]
        2 GETUPVAL                         R4 1
        3 GETUPVAL                         R5 2
        4 GETTABLEKS                       R5 R5 K1 ["pretty"]
        6 MOVE                             R6 R0
        7 CALL                             R5 1 1
        8 NAMECALL                         R2 R2 K2 ["format"]
       10 CALL                             R2 3 1
       11 CALL                             R1 1 0
       12 GETUPVAL                         R1 3
       13 GETTABLEKS                       R1 R1 K3 ["reject"]
       15 MOVE                             R2 R0
       16 CALL                             R1 1 -1
       17 RETURN                           R1 -1

PROTO_14:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["GetFetchAssetDataRequest"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 NAMECALL                         R2 R2 K1 ["makeRequest"]
        7 CALL                             R2 1 1
        8 NEWCLOSURE                       R4 P0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          VAL R0
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          UPVAL U4
       14 CAPTURE                          UPVAL U5
       15 CAPTURE                          UPVAL U6
       16 CAPTURE                          VAL R1
       17 CAPTURE                          UPVAL U7
       18 CAPTURE                          UPVAL U8
       19 CAPTURE                          UPVAL U9
       20 CAPTURE                          UPVAL U10
       21 CAPTURE                          UPVAL U11
       22 CAPTURE                          UPVAL U12
       23 CAPTURE                          UPVAL U13
       24 CAPTURE                          UPVAL U14
       25 NEWCLOSURE                       R5 P1
       26 CAPTURE                          UPVAL U2
       27 CAPTURE                          VAL R0
       28 CAPTURE                          UPVAL U5
       29 CAPTURE                          UPVAL U12
       30 NAMECALL                         R2 R2 K2 ["andThen"]
       32 CALL                             R2 3 -1
       33 RETURN                           R2 -1

PROTO_15:
        0 DUPTABLE                         R0 K2 [{"AssetInfos", "FailedAssetIds"}]
        1 NEWTABLE                         R1 0 0
        3 SETTABLEKS                       R1 R0 K0 ["AssetInfos"]
        5 NEWTABLE                         R1 0 1
        7 GETUPVAL                         R2 0
        8 SETLIST                          R1 R2 1 [1]
       10 SETTABLEKS                       R1 R0 K1 ["FailedAssetIds"]
       12 RETURN                           R0 1

PROTO_16:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADB                            R4 1
        4 CALL                             R1 3 1
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          VAL R0
        7 NAMECALL                         R1 R1 K0 ["catch"]
        9 CALL                             R1 2 -1
       10 RETURN                           R1 -1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["all"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["map"]
        6 MOVE                             R3 R0
        7 NEWCLOSURE                       R4 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U3
       10 CALL                             R2 2 -1
       11 CALL                             R1 -1 -1
       12 RETURN                           R1 -1

PROTO_18:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETUPVAL                         R6 0
        5 GETTABLEKS                       R6 R6 K0 ["append"]
        7 GETUPVAL                         R7 1
        8 GETTABLEKS                       R7 R7 K1 ["AssetInfos"]
       10 GETTABLEKS                       R8 R5 K1 ["AssetInfos"]
       12 CALL                             R6 2 0
       13 GETUPVAL                         R6 0
       14 GETTABLEKS                       R6 R6 K0 ["append"]
       16 GETUPVAL                         R7 1
       17 GETTABLEKS                       R7 R7 K2 ["FailedAssetIds"]
       19 GETTABLEKS                       R8 R5 K2 ["FailedAssetIds"]
       21 CALL                             R6 2 0
       22 FORGLOOP                         R1 2 ; [-19]
       24 GETUPVAL                         R1 1
       25 RETURN                           R1 1

PROTO_19:
        0 DUPTABLE                         R1 K2 [{"AssetInfos", "FailedAssetIds"}]
        1 NEWTABLE                         R2 0 0
        3 SETTABLEKS                       R2 R1 K0 ["AssetInfos"]
        5 NEWTABLE                         R2 0 0
        7 SETTABLEKS                       R2 R1 K1 ["FailedAssetIds"]
        9 JUMPIF                           R0 ; [+1]
       10 RETURN                           R1 1
       11 GETTABLEKS                       R3 R1 K0 ["AssetInfos"]
       13 FASTCALL2                        TABLE_INSERT R3 R0 ; [+4]
       15 MOVE                             R4 R0
       16 GETIMPORT                        R2 K5 [table.insert]
       18 CALL                             R2 2 0
       19 GETUPVAL                         R2 0
       20 JUMPIFNOT                        R2 ; [+16]
       21 GETTABLEKS                       R3 R0 K6 ["AssetType"]
       23 LOADB                            R2 1
       24 GETUPVAL                         R4 1
       25 GETTABLEKS                       R4 R4 K7 ["Model"]
       27 JUMPIFEQ                         R3 R4 ; [+8]
       29 GETUPVAL                         R4 1
       30 GETTABLEKS                       R4 R4 K8 ["MeshPart"]
       32 JUMPIFEQ                         R3 R4 ; [+2]
       34 LOADB                            R2 0 +1
       35 LOADB                            R2 1
       36 JUMPIF                           R2 ; [+1]
       37 RETURN                           R1 1
       38 GETUPVAL                         R2 2
       39 GETUPVAL                         R3 3
       40 CALL                             R2 1 1
       41 NEWCLOSURE                       R4 P0
       42 CAPTURE                          UPVAL U4
       43 CAPTURE                          UPVAL U5
       44 CAPTURE                          UPVAL U6
       45 CAPTURE                          UPVAL U7
       46 NAMECALL                         R2 R2 K9 ["andThen"]
       48 CALL                             R2 2 1
       49 NEWCLOSURE                       R4 P1
       50 CAPTURE                          UPVAL U5
       51 CAPTURE                          VAL R1
       52 NAMECALL                         R2 R2 K9 ["andThen"]
       54 CALL                             R2 2 -1
       55 RETURN                           R2 -1

PROTO_20:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 CALL                             R3 2 1
        4 NEWCLOSURE                       R5 P0
        5 CAPTURE                          VAL R2
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          VAL R0
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 CAPTURE                          VAL R1
       13 NAMECALL                         R3 R3 K0 ["andThen"]
       15 CALL                             R3 2 -1
       16 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManagement"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Dash"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R0 K8 ["Enums"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R0 K9 ["Networking"]
       23 GETTABLEKS                       R5 R5 K10 ["Types"]
       25 CALL                             R4 1 1
       26 GETIMPORT                        R5 K6 [require]
       28 GETTABLEKS                       R6 R1 K11 ["Promise"]
       30 CALL                             R5 1 1
       31 GETIMPORT                        R6 K6 [require]
       33 GETTABLEKS                       R7 R0 K12 ["Services"]
       35 CALL                             R6 1 1
       36 GETIMPORT                        R7 K6 [require]
       38 GETTABLEKS                       R8 R0 K9 ["Networking"]
       40 GETTABLEKS                       R8 R8 K13 ["Shared"]
       42 CALL                             R7 1 1
       43 GETIMPORT                        R8 K6 [require]
       45 GETTABLEKS                       R9 R0 K10 ["Types"]
       47 CALL                             R8 1 1
       48 GETIMPORT                        R9 K6 [require]
       50 GETTABLEKS                       R10 R0 K9 ["Networking"]
       52 GETTABLEKS                       R10 R10 K14 ["Urls"]
       54 CALL                             R9 1 1
       55 GETIMPORT                        R10 K6 [require]
       57 GETTABLEKS                       R11 R0 K15 ["Utils"]
       59 GETTABLEKS                       R11 R11 K16 ["convertAssetTypeStringToEnum"]
       61 CALL                             R10 1 1
       62 GETIMPORT                        R11 K6 [require]
       64 GETTABLEKS                       R12 R0 K15 ["Utils"]
       66 GETTABLEKS                       R12 R12 K17 ["createScopeUid"]
       68 CALL                             R11 1 1
       69 GETIMPORT                        R12 K6 [require]
       71 GETTABLEKS                       R13 R0 K9 ["Networking"]
       73 GETTABLEKS                       R13 R13 K18 ["fetchUniverseInfoAsync"]
       75 CALL                             R12 1 1
       76 GETIMPORT                        R13 K6 [require]
       78 GETTABLEKS                       R14 R0 K19 ["Flags"]
       80 GETTABLEKS                       R14 R14 K20 ["getFFlagAmrEnableDraftStatus"]
       82 CALL                             R13 1 1
       83 GETIMPORT                        R14 K6 [require]
       85 GETTABLEKS                       R15 R0 K19 ["Flags"]
       87 GETTABLEKS                       R15 R15 K21 ["getFFlagAmrExplicitCreatorTypes"]
       89 CALL                             R14 1 1
       90 GETIMPORT                        R15 K6 [require]
       92 GETTABLEKS                       R16 R0 K15 ["Utils"]
       94 GETTABLEKS                       R16 R16 K22 ["logIfDebug"]
       96 CALL                             R15 1 1
       97 GETIMPORT                        R16 K6 [require]
       99 GETTABLEKS                       R17 R0 K15 ["Utils"]
      101 GETTABLEKS                       R17 R17 K23 ["parseIsoToUnixMillis"]
      103 CALL                             R16 1 1
      104 GETIMPORT                        R17 K6 [require]
      106 GETTABLEKS                       R18 R0 K15 ["Utils"]
      108 GETTABLEKS                       R18 R18 K24 ["resolveCreator"]
      110 CALL                             R17 1 1
      111 GETTABLEKS                       R18 R6 K25 ["GetService"]
      113 LOADK                            R19 K26 ["GroupService"]
      114 CALL                             R18 1 1
      115 GETTABLEKS                       R19 R6 K25 ["GetService"]
      117 LOADK                            R20 K27 ["Players"]
      118 CALL                             R19 1 1
      119 GETTABLEKS                       R20 R3 K28 ["CreatorInventoryItemType"]
      121 DUPCLOSURE                       R21 K29 [PROTO_0]
      122 CAPTURE                          VAL R20
      123 DUPCLOSURE                       R22 K30 [PROTO_1]
      124 CAPTURE                          VAL R20
      125 DUPCLOSURE                       R23 K31 [PROTO_5]
      126 CAPTURE                          VAL R9
      127 CAPTURE                          VAL R2
      128 CAPTURE                          VAL R15
      129 DUPCLOSURE                       R24 K32 [PROTO_8]
      130 CAPTURE                          VAL R9
      131 CAPTURE                          VAL R15
      132 CAPTURE                          VAL R2
      133 DUPCLOSURE                       R25 K33 [PROTO_9]
      134 CAPTURE                          VAL R14
      135 CAPTURE                          VAL R19
      136 CAPTURE                          VAL R18
      137 DUPCLOSURE                       R26 K34 [PROTO_10]
      138 CAPTURE                          VAL R3
      139 CAPTURE                          VAL R19
      140 CAPTURE                          VAL R18
      141 CAPTURE                          VAL R12
      142 DUPCLOSURE                       R27 K35 [PROTO_14]
      143 CAPTURE                          VAL R9
      144 CAPTURE                          VAL R10
      145 CAPTURE                          VAL R15
      146 CAPTURE                          VAL R14
      147 CAPTURE                          VAL R17
      148 CAPTURE                          VAL R2
      149 CAPTURE                          VAL R26
      150 CAPTURE                          VAL R3
      151 CAPTURE                          VAL R25
      152 CAPTURE                          VAL R11
      153 CAPTURE                          VAL R13
      154 CAPTURE                          VAL R16
      155 CAPTURE                          VAL R7
      156 CAPTURE                          VAL R20
      157 CAPTURE                          VAL R24
      158 DUPCLOSURE                       R28 K36 [PROTO_20]
      159 CAPTURE                          VAL R27
      160 CAPTURE                          VAL R20
      161 CAPTURE                          VAL R23
      162 CAPTURE                          VAL R5
      163 CAPTURE                          VAL R2
      164 CAPTURE                          VAL R28
      165 RETURN                           R28 1
