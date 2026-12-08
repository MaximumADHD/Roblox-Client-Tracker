PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+9]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["AssetType"]
        6 GETTABLEKS                       R1 R1 K1 ["TextDocument"]
        8 JUMPIFNOTEQ                      R0 R1 ; [+3]
       10 LOADB                            R1 1
       11 RETURN                           R1 1
       12 GETUPVAL                         R1 2
       13 CALL                             R1 0 1
       14 JUMPIF                           R1 ; [+5]
       15 GETUPVAL                         R1 3
       16 CALL                             R1 0 1
       17 JUMPIF                           R1 ; [+2]
       18 GETUPVAL                         R1 4
       19 CALL                             R1 0 1
       20 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ScopeType"]
        3 GETTABLEKS                       R1 R1 K1 ["User"]
        5 JUMPIFNOTEQ                      R0 R1 ; [+3]
        7 LOADK                            R1 K2 ["users"]
        8 RETURN                           R1 1
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K0 ["ScopeType"]
       12 GETTABLEKS                       R1 R1 K3 ["Group"]
       14 JUMPIFNOTEQ                      R0 R1 ; [+3]
       16 LOADK                            R1 K4 ["groups"]
       17 RETURN                           R1 1
       18 GETUPVAL                         R1 0
       19 GETTABLEKS                       R1 R1 K0 ["ScopeType"]
       21 GETTABLEKS                       R1 R1 K5 ["Universe"]
       23 JUMPIFNOTEQ                      R0 R1 ; [+3]
       25 LOADK                            R1 K6 ["universes"]
       26 RETURN                           R1 1
       27 LOADK                            R1 K7 [""]
       28 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADN                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["_fetchTotalAssets"]
        4 LOADN                            R0 0
        5 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R1 K0 ["_fetchTotalAssets"]
        3 ADD                              R2 R2 R0
        4 SETTABLEKS                       R2 R1 K0 ["_fetchTotalAssets"]
        6 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R2 0 1
        3 GETUPVAL                         R3 1
        4 SETLIST                          R2 R3 1 [1]
        6 NAMECALL                         R0 R0 K0 ["GetUserInfosByUserIdsAsync"]
        8 CALL                             R0 2 -1
        9 RETURN                           R0 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["GetUserId"]
        3 CALL                             R1 1 1
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          VAL R1
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R2 K2 [pcall]
       10 CALL                             R2 1 2
       11 JUMPIFNOT                        R2 ; [+7]
       12 MOVE                             R4 R0
       13 GETTABLEN                        R5 R3 1
       14 GETTABLEKS                       R5 R5 K3 ["Username"]
       16 LOADB                            R6 0
       17 CALL                             R4 2 0
       18 RETURN                           R0 0
       19 MOVE                             R4 R0
       20 LOADK                            R5 K4 [""]
       21 LOADB                            R6 1
       22 CALL                             R4 2 0
       23 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["responseBody"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["GetUniverseInfoRequest"]
        3 MOVE                             R4 R0
        4 CALL                             R3 1 1
        5 NAMECALL                         R3 R3 K1 ["makeRequest"]
        7 CALL                             R3 1 1
        8 NEWCLOSURE                       R5 P0
        9 CAPTURE                          VAL R1
       10 NEWCLOSURE                       R6 P1
       11 CAPTURE                          VAL R2
       12 NAMECALL                         R3 R3 K2 ["andThen"]
       14 CALL                             R3 3 0
       15 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["responseBody"]
        2 GETTABLEKS                       R1 R1 K1 ["groups"]
        4 RETURN                           R1 1

PROTO_10:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 DUPTABLE                         R7 K4 [{"Name", "Id", "Type", "Uid"}]
        7 GETTABLEKS                       R8 R6 K5 ["name"]
        9 SETTABLEKS                       R8 R7 K0 ["Name"]
       11 GETTABLEKS                       R8 R6 K6 ["id"]
       13 SETTABLEKS                       R8 R7 K1 ["Id"]
       15 GETUPVAL                         R8 0
       16 GETTABLEKS                       R8 R8 K7 ["ScopeType"]
       18 GETTABLEKS                       R8 R8 K8 ["Group"]
       20 SETTABLEKS                       R8 R7 K2 ["Type"]
       22 GETUPVAL                         R8 1
       23 GETUPVAL                         R9 0
       24 GETTABLEKS                       R9 R9 K7 ["ScopeType"]
       26 GETTABLEKS                       R9 R9 K8 ["Group"]
       28 GETTABLEKS                       R10 R6 K6 ["id"]
       30 CALL                             R8 2 1
       31 SETTABLEKS                       R8 R7 K3 ["Uid"]
       33 GETTABLEKS                       R8 R6 K6 ["id"]
       35 SETTABLE                         R7 R1 R8
       36 FORGLOOP                         R2 2 ; [-31]
       38 GETUPVAL                         R2 2
       39 MOVE                             R3 R1
       40 CALL                             R2 1 0
       41 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["CreateFetchGroupsRequest"]
        3 LOADK                            R3 K1 ["StudioAssetManager"]
        4 CALL                             R2 1 1
        5 NAMECALL                         R2 R2 K2 ["makeRequest"]
        7 CALL                             R2 1 1
        8 DUPCLOSURE                       R4 K3 [PROTO_9]
        9 NAMECALL                         R2 R2 K4 ["andThen"]
       11 CALL                             R2 2 1
       12 NEWCLOSURE                       R5 P1
       13 CAPTURE                          UPVAL U1
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          VAL R0
       16 MOVE                             R6 R1
       17 NAMECALL                         R3 R2 K4 ["andThen"]
       19 CALL                             R3 3 0
       20 RETURN                           R0 0

PROTO_12:
        0 GETIMPORT                        R2 K2 [task.delay]
        2 MOVE                             R3 R0
        3 MOVE                             R4 R1
        4 CALL                             R2 2 0
        5 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R0 2 0
        4 RETURN                           R0 0

PROTO_14:
        0 GETTABLEKS                       R1 R0 K0 ["responseBody"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R3 R1 K1 ["inventoryStatus"]
        5 CALL                             R2 1 1
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K2 ["InventoryFolderStatus"]
        9 GETTABLEKS                       R3 R3 K3 ["FoldersReady"]
       11 JUMPIFNOTEQ                      R2 R3 ; [+9]
       13 GETUPVAL                         R3 2
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R4 R4 K2 ["InventoryFolderStatus"]
       17 GETTABLEKS                       R4 R4 K3 ["FoldersReady"]
       19 CALL                             R3 1 0
       20 RETURN                           R0 0
       21 GETUPVAL                         R3 3
       22 GETUPVAL                         R4 4
       23 GETTABLEKS                       R4 R4 K4 ["FolderReadinessRetryCount"]
       25 JUMPIFNOTLT                      R3 R4 ; [+33]
       27 GETUPVAL                         R4 3
       28 ADDK                             R3 R4 K5 [1]
       29 GETUPVAL                         R4 5
       30 LOADK                            R5 K6 ["Inventory status for %* is %*, retrying %*/%*..."]
       31 GETUPVAL                         R7 6
       32 GETTABLEKS                       R7 R7 K7 ["Uid"]
       34 MOVE                             R8 R2
       35 MOVE                             R9 R3
       36 GETUPVAL                         R10 4
       37 GETTABLEKS                       R10 R10 K4 ["FolderReadinessRetryCount"]
       39 NAMECALL                         R5 R5 K8 ["format"]
       41 CALL                             R5 5 1
       42 CALL                             R4 1 0
       43 GETUPVAL                         R4 7
       44 GETTABLEKS                       R4 R4 K9 ["_delay"]
       46 LOADN                            R6 2
       47 FASTCALL2                        MATH_POW R6 R3 ; [+4]
       49 MOVE                             R7 R3
       50 GETIMPORT                        R5 K12 [math.pow]
       52 CALL                             R5 2 1
       53 NEWCLOSURE                       R6 P0
       54 CAPTURE                          UPVAL U8
       55 CAPTURE                          UPVAL U2
       56 CAPTURE                          VAL R3
       57 CALL                             R4 2 0
       58 RETURN                           R0 0
       59 GETUPVAL                         R3 5
       60 LOADK                            R4 K13 ["Inventory status for %* is %*, not ready after %* retries"]
       61 GETUPVAL                         R6 6
       62 GETTABLEKS                       R6 R6 K7 ["Uid"]
       64 MOVE                             R7 R2
       65 GETUPVAL                         R8 4
       66 GETTABLEKS                       R8 R8 K4 ["FolderReadinessRetryCount"]
       68 NAMECALL                         R4 R4 K8 ["format"]
       70 CALL                             R4 4 1
       71 CALL                             R3 1 0
       72 GETUPVAL                         R3 2
       73 GETUPVAL                         R4 1
       74 GETTABLEKS                       R4 R4 K2 ["InventoryFolderStatus"]
       76 GETTABLEKS                       R4 R4 K14 ["FoldersNotReady"]
       78 CALL                             R3 1 0
       79 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Failed to fetch folder ready for %*: %*"]
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["Uid"]
        5 GETUPVAL                         R5 2
        6 GETTABLEKS                       R5 R5 K2 ["pretty"]
        8 MOVE                             R6 R0
        9 CALL                             R5 1 1
       10 NAMECALL                         R2 R2 K3 ["format"]
       12 CALL                             R2 3 1
       13 LOADK                            R3 K4 ["WARN"]
       14 CALL                             R1 2 0
       15 GETUPVAL                         R1 3
       16 GETUPVAL                         R2 4
       17 GETTABLEKS                       R2 R2 K5 ["InventoryFolderStatus"]
       19 GETTABLEKS                       R2 R2 K6 ["FoldersNotReady"]
       21 CALL                             R1 1 0
       22 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["CreateGetItemsRequest"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["Id"]
        6 GETUPVAL                         R5 1
        7 GETTABLEKS                       R5 R5 K2 ["Type"]
        9 GETUPVAL                         R6 2
       10 GETTABLEKS                       R6 R6 K3 ["ScopeType"]
       12 GETTABLEKS                       R6 R6 K4 ["User"]
       14 JUMPIFNOTEQ                      R5 R6 ; [+3]
       16 LOADK                            R4 K5 ["users"]
       17 JUMP                             ; [+19]
       18 GETUPVAL                         R6 2
       19 GETTABLEKS                       R6 R6 K3 ["ScopeType"]
       21 GETTABLEKS                       R6 R6 K6 ["Group"]
       23 JUMPIFNOTEQ                      R5 R6 ; [+3]
       25 LOADK                            R4 K7 ["groups"]
       26 JUMP                             ; [+10]
       27 GETUPVAL                         R6 2
       28 GETTABLEKS                       R6 R6 K3 ["ScopeType"]
       30 GETTABLEKS                       R6 R6 K8 ["Universe"]
       32 JUMPIFNOTEQ                      R5 R6 ; [+3]
       34 LOADK                            R4 K9 ["universes"]
       35 JUMP                             ; [+1]
       36 LOADK                            R4 K10 [""]
       37 LOADNIL                          R5
       38 GETUPVAL                         R6 3
       39 CALL                             R2 4 1
       40 NAMECALL                         R2 R2 K11 ["makeRequest"]
       42 CALL                             R2 1 1
       43 NEWCLOSURE                       R4 P0
       44 CAPTURE                          UPVAL U4
       45 CAPTURE                          UPVAL U2
       46 CAPTURE                          VAL R0
       47 CAPTURE                          VAL R1
       48 CAPTURE                          UPVAL U5
       49 CAPTURE                          UPVAL U6
       50 CAPTURE                          UPVAL U1
       51 CAPTURE                          UPVAL U7
       52 CAPTURE                          UPVAL U8
       53 NAMECALL                         R2 R2 K12 ["andThen"]
       55 CALL                             R2 2 1
       56 NEWCLOSURE                       R4 P1
       57 CAPTURE                          UPVAL U6
       58 CAPTURE                          UPVAL U1
       59 CAPTURE                          UPVAL U9
       60 CAPTURE                          VAL R0
       61 CAPTURE                          UPVAL U2
       62 NAMECALL                         R2 R2 K13 ["catch"]
       64 CALL                             R2 2 0
       65 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 LOADN                            R4 0
        3 CALL                             R2 2 0
        4 RETURN                           R0 0

PROTO_18:
        0 DUPTABLE                         R1 K2 [{[1] = 1}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          VAL R0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CAPTURE                          UPVAL U5
       10 CAPTURE                          VAL R2
       11 CAPTURE                          UPVAL U6
       12 GETUPVAL                         R3 7
       13 GETTABLEKS                       R3 R3 K3 ["new"]
       15 NEWCLOSURE                       R4 P1
       16 CAPTURE                          VAL R2
       17 CALL                             R3 1 -1
       18 RETURN                           R3 -1

PROTO_19:
        0 NEWTABLE                         R2 0 0
        2 NEWTABLE                         R3 0 0
        4 MOVE                             R4 R0
        5 LOADNIL                          R5
        6 LOADNIL                          R6
        7 FORGPREP                         R4
        8 GETTABLEKS                       R9 R8 K0 ["folderItem"]
       10 JUMPIFNOT                        R9 ; [+23]
       11 GETTABLEKS                       R9 R8 K0 ["folderItem"]
       13 GETUPVAL                         R10 0
       14 MOVE                             R11 R9
       15 MOVE                             R12 R1
       16 GETTABLEKS                       R13 R8 K1 ["path"]
       18 GETUPVAL                         R15 1
       19 GETTABLEKS                       R15 R15 K2 ["_fetchTotalAssets"]
       21 ADD                              R14 R15 R7
       22 CALL                             R10 4 1
       23 FASTCALL2                        TABLE_INSERT R2 R10 ; [+5]
       25 MOVE                             R12 R2
       26 MOVE                             R13 R10
       27 GETIMPORT                        R11 K5 [table.insert]
       29 CALL                             R11 2 0
       30 GETTABLEKS                       R11 R1 K6 ["Name"]
       32 SETTABLE                         R1 R3 R11
       33 JUMP                             ; [+263]
       34 GETUPVAL                         R9 2
       35 MOVE                             R10 R8
       36 CALL                             R9 1 1
       37 JUMPIF                           R9 ; [+12]
       38 GETUPVAL                         R9 3
       39 LOADK                            R10 K7 ["Could not convert asset response for asset %*"]
       40 GETUPVAL                         R12 4
       41 GETTABLEKS                       R12 R12 K8 ["pretty"]
       43 MOVE                             R13 R8
       44 CALL                             R12 1 1
       45 NAMECALL                         R10 R10 K9 ["format"]
       47 CALL                             R10 2 1
       48 CALL                             R9 1 0
       49 JUMP                             ; [+247]
       50 GETTABLEKS                       R9 R8 K10 ["assetItem"]
       52 GETTABLEKS                       R10 R9 K11 ["asset"]
       54 GETTABLEKS                       R12 R9 K12 ["sources"]
       56 JUMPIFNOT                        R12 ; [+4]
       57 GETTABLEKS                       R12 R9 K12 ["sources"]
       59 GETTABLEN                        R11 R12 1
       60 JUMP                             ; [+1]
       61 LOADNIL                          R11
       62 GETTABLEKS                       R12 R9 K11 ["asset"]
       64 GETTABLEKS                       R12 R12 K13 ["creationContext"]
       66 GETTABLEKS                       R12 R12 K14 ["creator"]
       68 GETTABLEKS                       R14 R12 K15 ["userId"]
       70 JUMPIFNOT                        R14 ; [+3]
       71 GETTABLEKS                       R13 R12 K15 ["userId"]
       73 JUMP                             ; [+2]
       74 GETTABLEKS                       R13 R12 K16 ["groupId"]
       76 GETTABLEKS                       R15 R12 K17 ["name"]
       78 JUMPIFNOT                        R15 ; [+3]
       79 GETTABLEKS                       R14 R12 K17 ["name"]
       81 JUMP                             ; [+5]
       82 FASTCALL1                        TOSTRING R13 ; [+3]
       83 MOVE                             R15 R13
       84 GETIMPORT                        R14 K19 [tostring]
       86 CALL                             R14 1 1
       87 GETTABLEKS                       R16 R12 K15 ["userId"]
       89 JUMPIFNOT                        R16 ; [+6]
       90 GETUPVAL                         R15 5
       91 GETTABLEKS                       R15 R15 K20 ["ScopeType"]
       93 GETTABLEKS                       R15 R15 K21 ["User"]
       95 JUMP                             ; [+5]
       96 GETUPVAL                         R15 5
       97 GETTABLEKS                       R15 R15 K20 ["ScopeType"]
       99 GETTABLEKS                       R15 R15 K22 ["Group"]
      101 JUMPIFNOTEQKNIL                  R11 ; [+7]
      103 GETUPVAL                         R16 5
      104 GETTABLEKS                       R16 R16 K23 ["AssetSource"]
      106 GETTABLEKS                       R16 R16 K24 ["Unknown"]
      108 JUMP                             ; [+32]
      109 GETTABLEKS                       R17 R11 K25 ["createdDetails"]
      111 JUMPIFNOT                        R17 ; [+6]
      112 GETUPVAL                         R16 5
      113 GETTABLEKS                       R16 R16 K23 ["AssetSource"]
      115 GETTABLEKS                       R16 R16 K26 ["Uploaded"]
      117 JUMP                             ; [+23]
      118 GETTABLEKS                       R17 R11 K27 ["purchasedDetails"]
      120 JUMPIFNOT                        R17 ; [+6]
      121 GETUPVAL                         R16 5
      122 GETTABLEKS                       R16 R16 K23 ["AssetSource"]
      124 GETTABLEKS                       R16 R16 K28 ["CreatorStore"]
      126 JUMP                             ; [+14]
      127 GETTABLEKS                       R17 R11 K29 ["sharedDetails"]
      129 JUMPIFNOT                        R17 ; [+6]
      130 GETUPVAL                         R16 5
      131 GETTABLEKS                       R16 R16 K23 ["AssetSource"]
      133 GETTABLEKS                       R16 R16 K30 ["SharedWithMe"]
      135 JUMP                             ; [+5]
      136 GETUPVAL                         R16 5
      137 GETTABLEKS                       R16 R16 K23 ["AssetSource"]
      139 GETTABLEKS                       R16 R16 K24 ["Unknown"]
      141 GETUPVAL                         R17 6
      142 GETTABLEKS                       R17 R17 K31 ["Utils"]
      144 GETTABLEKS                       R17 R17 K32 ["parseIsoToUnixMillis"]
      146 GETTABLEKS                       R18 R10 K33 ["createTime"]
      148 CALL                             R17 1 1
      149 GETUPVAL                         R18 6
      150 GETTABLEKS                       R18 R18 K31 ["Utils"]
      152 GETTABLEKS                       R18 R18 K32 ["parseIsoToUnixMillis"]
      154 GETTABLEKS                       R19 R10 K34 ["updateTime"]
      156 CALL                             R18 1 1
      157 GETUPVAL                         R19 7
      158 GETTABLEKS                       R20 R10 K35 ["assetType"]
      160 CALL                             R19 1 1
      161 DUPTABLE                         R20 K50 [{"Path", "AssetId", "AssetType", "DisplayName", "VersionNumber", "Created", "Modified", "ModerationStatus", "DraftStatus", "Creator", "Source", "Archived", "IsPackage", "SearchRank"}]
      162 GETTABLEKS                       R22 R8 K1 ["path"]
      164 JUMPIFNOT                        R22 ; [+7]
      165 GETTABLEKS                       R22 R8 K1 ["path"]
      167 JUMPIFEQKS                       R22 K51 [""] ; [+4]
      169 GETTABLEKS                       R21 R8 K1 ["path"]
      171 JUMP                             ; [+5]
      172 GETUPVAL                         R21 8
      173 MOVE                             R22 R1
      174 GETTABLEKS                       R23 R10 K52 ["assetId"]
      176 CALL                             R21 2 1
      177 SETTABLEKS                       R21 R20 K36 ["Path"]
      179 GETTABLEKS                       R21 R10 K52 ["assetId"]
      181 SETTABLEKS                       R21 R20 K37 ["AssetId"]
      183 SETTABLEKS                       R19 R20 K38 ["AssetType"]
      185 GETTABLEKS                       R21 R10 K53 ["displayName"]
      187 SETTABLEKS                       R21 R20 K39 ["DisplayName"]
      189 GETUPVAL                         R23 9
      190 CALL                             R23 0 1
      191 JUMPIFNOT                        R23 ; [+9]
      192 GETUPVAL                         R23 5
      193 GETTABLEKS                       R23 R23 K38 ["AssetType"]
      195 GETTABLEKS                       R23 R23 K54 ["TextDocument"]
      197 JUMPIFNOTEQ                      R19 R23 ; [+3]
      199 LOADB                            R22 1
      200 JUMP                             ; [+8]
      201 GETUPVAL                         R22 10
      202 CALL                             R22 0 1
      203 JUMPIF                           R22 ; [+5]
      204 GETUPVAL                         R22 11
      205 CALL                             R22 0 1
      206 JUMPIF                           R22 ; [+2]
      207 GETUPVAL                         R22 12
      208 CALL                             R22 0 1
      209 JUMPIFNOT                        R22 ; [+7]
      210 GETTABLEKS                       R22 R10 K55 ["revisionId"]
      212 FASTCALL1                        TONUMBER R22 ; [+2]
      213 GETIMPORT                        R21 K57 [tonumber]
      215 CALL                             R21 1 1
      216 JUMP                             ; [+1]
      217 LOADNIL                          R21
      218 SETTABLEKS                       R21 R20 K40 ["VersionNumber"]
      220 SETTABLEKS                       R17 R20 K41 ["Created"]
      222 SETTABLEKS                       R18 R20 K42 ["Modified"]
      224 GETTABLEKS                       R22 R10 K58 ["moderationResult"]
      226 JUMPIFNOT                        R22 ; [+5]
      227 GETTABLEKS                       R21 R10 K58 ["moderationResult"]
      229 GETTABLEKS                       R21 R21 K59 ["moderationState"]
      231 JUMP                             ; [+5]
      232 GETUPVAL                         R21 5
      233 GETTABLEKS                       R21 R21 K43 ["ModerationStatus"]
      235 GETTABLEKS                       R21 R21 K60 ["Placeholder"]
      237 SETTABLEKS                       R21 R20 K43 ["ModerationStatus"]
      239 GETUPVAL                         R22 13
      240 CALL                             R22 0 1
      241 JUMPIFNOT                        R22 ; [+3]
      242 GETTABLEKS                       R21 R10 K61 ["versionStatus"]
      244 JUMP                             ; [+1]
      245 LOADNIL                          R21
      246 SETTABLEKS                       R21 R20 K44 ["DraftStatus"]
      248 DUPTABLE                         R21 K65 [{"Id", "Name", "Type", "Uid"}]
      249 SETTABLEKS                       R13 R21 K62 ["Id"]
      251 SETTABLEKS                       R14 R21 K6 ["Name"]
      253 SETTABLEKS                       R15 R21 K63 ["Type"]
      255 GETUPVAL                         R22 14
      256 MOVE                             R23 R15
      257 MOVE                             R24 R13
      258 CALL                             R22 2 1
      259 SETTABLEKS                       R22 R21 K64 ["Uid"]
      261 SETTABLEKS                       R21 R20 K45 ["Creator"]
      263 SETTABLEKS                       R16 R20 K46 ["Source"]
      265 GETTABLEKS                       R22 R10 K66 ["state"]
      267 JUMPIFEQKS                       R22 K47 ["Archived"] ; [+2]
      269 LOADB                            R21 0 +1
      270 LOADB                            R21 1
      271 SETTABLEKS                       R21 R20 K47 ["Archived"]
      273 GETTABLEKS                       R21 R9 K67 ["isPackage"]
      275 SETTABLEKS                       R21 R20 K48 ["IsPackage"]
      277 GETUPVAL                         R22 1
      278 GETTABLEKS                       R22 R22 K2 ["_fetchTotalAssets"]
      280 ADD                              R21 R22 R7
      281 SETTABLEKS                       R21 R20 K49 ["SearchRank"]
      283 FASTCALL2                        TABLE_INSERT R2 R20 ; [+5]
      285 MOVE                             R22 R2
      286 MOVE                             R23 R20
      287 GETIMPORT                        R21 K5 [table.insert]
      289 CALL                             R21 2 0
      290 GETTABLEKS                       R21 R20 K45 ["Creator"]
      292 GETTABLEKS                       R21 R21 K6 ["Name"]
      294 GETTABLEKS                       R22 R20 K45 ["Creator"]
      296 SETTABLE                         R22 R3 R21
      297 FORGLOOP                         R4 2 ; [-290]
      299 RETURN                           R2 2

PROTO_20:
        0 JUMPIFEQKN                       R2 K0 [200] ; [+21]
        2 MOVE                             R5 R4
        3 FASTCALL1                        TOSTRING R2 ; [+3]
        4 MOVE                             R7 R2
        5 GETIMPORT                        R6 K2 [tostring]
        7 CALL                             R6 1 1
        8 MOVE                             R7 R2
        9 CALL                             R5 2 0
       10 MOVE                             R5 R3
       11 NEWTABLE                         R6 0 0
       13 NEWTABLE                         R7 0 0
       15 MOVE                             R8 R0
       16 CALL                             R5 3 0
       17 MOVE                             R5 R1
       18 LOADB                            R6 0
       19 CALL                             R5 1 0
       20 LOADB                            R5 0
       21 RETURN                           R5 1
       22 LOADB                            R5 1
       23 RETURN                           R5 1

PROTO_21:
        0 GETTABLEKS                       R1 R0 K0 ["responseBody"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["_checkResponse"]
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K2 ["FetchSessionId"]
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K3 ["Resolve"]
       11 GETTABLEKS                       R5 R0 K4 ["responseCode"]
       13 GETUPVAL                         R6 2
       14 GETUPVAL                         R7 3
       15 CALL                             R2 5 1
       16 JUMPIF                           R2 ; [+1]
       17 RETURN                           R0 0
       18 GETUPVAL                         R4 4
       19 GETTABLEKS                       R4 R4 K5 ["Type"]
       21 GETUPVAL                         R5 5
       22 GETTABLEKS                       R5 R5 K6 ["ScopeType"]
       24 GETTABLEKS                       R5 R5 K7 ["Folder"]
       26 JUMPIFNOTEQ                      R4 R5 ; [+9]
       28 GETUPVAL                         R4 1
       29 GETTABLEKS                       R4 R4 K8 ["RootScope"]
       31 JUMPIFNOT                        R4 ; [+4]
       32 GETUPVAL                         R3 1
       33 GETTABLEKS                       R3 R3 K8 ["RootScope"]
       35 JUMP                             ; [+1]
       36 GETUPVAL                         R3 4
       37 GETUPVAL                         R4 0
       38 GETTABLEKS                       R4 R4 K9 ["_convertResponseToItemsData"]
       40 GETTABLEKS                       R5 R1 K10 ["items"]
       42 MOVE                             R6 R3
       43 CALL                             R4 2 2
       44 LENGTH                           R6 R4
       45 GETUPVAL                         R7 0
       46 GETTABLEKS                       R8 R7 K11 ["_fetchTotalAssets"]
       48 ADD                              R8 R8 R6
       49 SETTABLEKS                       R8 R7 K11 ["_fetchTotalAssets"]
       51 GETTABLEKS                       R6 R1 K12 ["nextPageToken"]
       53 GETUPVAL                         R7 2
       54 MOVE                             R8 R4
       55 MOVE                             R9 R5
       56 GETUPVAL                         R10 1
       57 GETTABLEKS                       R10 R10 K2 ["FetchSessionId"]
       59 LOADNIL                          R11
       60 MOVE                             R12 R6
       61 CALL                             R7 5 1
       62 MOVE                             R2 R7
       63 JUMPIF                           R2 ; [+6]
       64 GETUPVAL                         R7 1
       65 GETTABLEKS                       R7 R7 K3 ["Resolve"]
       67 LOADB                            R8 0
       68 CALL                             R7 1 0
       69 RETURN                           R0 0
       70 GETUPVAL                         R7 1
       71 SETTABLEKS                       R6 R7 K13 ["PageToken"]
       73 GETUPVAL                         R7 0
       74 GETTABLEKS                       R7 R7 K14 ["_fetchAssetsImplAsync"]
       76 GETUPVAL                         R8 1
       77 GETUPVAL                         R9 2
       78 GETUPVAL                         R10 3
       79 GETUPVAL                         R11 6
       80 CALL                             R7 4 0
       81 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["pretty"]
        4 MOVE                             R3 R0
        5 CALL                             R2 1 -1
        6 CALL                             R1 -1 0
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R2 R0 K1 ["responseBody"]
       10 CALL                             R1 1 0
       11 GETUPVAL                         R1 3
       12 NEWTABLE                         R2 0 0
       14 NEWTABLE                         R3 0 0
       16 GETUPVAL                         R4 4
       17 GETTABLEKS                       R4 R4 K2 ["FetchSessionId"]
       19 LOADNIL                          R5
       20 LOADK                            R6 K3 [""]
       21 CALL                             R1 5 0
       22 GETUPVAL                         R1 4
       23 GETTABLEKS                       R1 R1 K4 ["Resolve"]
       25 LOADB                            R2 0
       26 CALL                             R1 1 0
       27 RETURN                           R0 0

PROTO_23:
        0 DUPTABLE                         R4 K2 [{"maxPageSize", "pageToken"}]
        1 GETTABLEKS                       R5 R0 K3 ["MaxPageSize"]
        3 SETTABLEKS                       R5 R4 K0 ["maxPageSize"]
        5 GETTABLEKS                       R5 R0 K4 ["PageToken"]
        7 SETTABLEKS                       R5 R4 K1 ["pageToken"]
        9 GETTABLEKS                       R5 R0 K5 ["ScopeInfo"]
       11 GETTABLEKS                       R7 R5 K6 ["Type"]
       13 GETUPVAL                         R8 0
       14 GETTABLEKS                       R8 R8 K7 ["ScopeType"]
       16 GETTABLEKS                       R8 R8 K8 ["Folder"]
       18 JUMPIFNOTEQ                      R7 R8 ; [+4]
       20 GETTABLEKS                       R6 R5 K9 ["Path"]
       22 JUMP                             ; [+1]
       23 LOADNIL                          R6
       24 GETUPVAL                         R7 1
       25 GETTABLEKS                       R7 R7 K10 ["CreateGetItemsRequest"]
       27 GETTABLEKS                       R8 R5 K11 ["Id"]
       29 GETTABLEKS                       R10 R5 K6 ["Type"]
       31 GETUPVAL                         R11 0
       32 GETTABLEKS                       R11 R11 K7 ["ScopeType"]
       34 GETTABLEKS                       R11 R11 K12 ["User"]
       36 JUMPIFNOTEQ                      R10 R11 ; [+3]
       38 LOADK                            R9 K13 ["users"]
       39 JUMP                             ; [+19]
       40 GETUPVAL                         R11 0
       41 GETTABLEKS                       R11 R11 K7 ["ScopeType"]
       43 GETTABLEKS                       R11 R11 K14 ["Group"]
       45 JUMPIFNOTEQ                      R10 R11 ; [+3]
       47 LOADK                            R9 K15 ["groups"]
       48 JUMP                             ; [+10]
       49 GETUPVAL                         R11 0
       50 GETTABLEKS                       R11 R11 K7 ["ScopeType"]
       52 GETTABLEKS                       R11 R11 K16 ["Universe"]
       54 JUMPIFNOTEQ                      R10 R11 ; [+3]
       56 LOADK                            R9 K17 ["universes"]
       57 JUMP                             ; [+1]
       58 LOADK                            R9 K18 [""]
       59 MOVE                             R10 R6
       60 MOVE                             R11 R4
       61 CALL                             R7 4 1
       62 NAMECALL                         R7 R7 K19 ["makeRequest"]
       64 CALL                             R7 1 1
       65 NEWCLOSURE                       R9 P0
       66 CAPTURE                          UPVAL U2
       67 CAPTURE                          VAL R0
       68 CAPTURE                          VAL R1
       69 CAPTURE                          VAL R2
       70 CAPTURE                          VAL R5
       71 CAPTURE                          UPVAL U0
       72 CAPTURE                          VAL R3
       73 NEWCLOSURE                       R10 P1
       74 CAPTURE                          UPVAL U3
       75 CAPTURE                          UPVAL U4
       76 CAPTURE                          VAL R2
       77 CAPTURE                          VAL R1
       78 CAPTURE                          VAL R0
       79 NAMECALL                         R7 R7 K20 ["andThen"]
       81 CALL                             R7 3 0
       82 RETURN                           R0 0

PROTO_24:
        0 NEWTABLE                         R2 0 0
        2 NEWTABLE                         R3 1 0
        4 GETTABLEKS                       R4 R1 K0 ["Name"]
        6 DUPTABLE                         R5 K4 [{"Id", "Name", "Type", "Uid"}]
        7 GETTABLEKS                       R6 R1 K1 ["Id"]
        9 SETTABLEKS                       R6 R5 K1 ["Id"]
       11 GETTABLEKS                       R6 R1 K0 ["Name"]
       13 SETTABLEKS                       R6 R5 K0 ["Name"]
       15 GETUPVAL                         R6 0
       16 GETTABLEKS                       R6 R6 K5 ["ScopeType"]
       18 GETTABLEKS                       R6 R6 K6 ["Universe"]
       20 SETTABLEKS                       R6 R5 K2 ["Type"]
       22 GETUPVAL                         R6 1
       23 GETUPVAL                         R7 0
       24 GETTABLEKS                       R7 R7 K5 ["ScopeType"]
       26 GETTABLEKS                       R7 R7 K6 ["Universe"]
       28 GETTABLEKS                       R8 R1 K1 ["Id"]
       30 CALL                             R6 2 1
       31 SETTABLEKS                       R6 R5 K3 ["Uid"]
       33 SETTABLE                         R5 R3 R4
       34 LOADNIL                          R4
       35 GETTABLEKS                       R5 R0 K7 ["responseBody"]
       37 GETTABLEKS                       R6 R5 K8 ["data"]
       39 LOADNIL                          R7
       40 LOADNIL                          R8
       41 FORGPREP                         R6
       42 GETUPVAL                         R11 2
       43 GETTABLEKS                       R11 R11 K9 ["Utils"]
       45 GETTABLEKS                       R11 R11 K10 ["parseIsoToUnixMillis"]
       47 GETTABLEKS                       R12 R10 K11 ["created"]
       49 CALL                             R11 1 1
       50 GETUPVAL                         R12 2
       51 GETTABLEKS                       R12 R12 K9 ["Utils"]
       53 GETTABLEKS                       R12 R12 K10 ["parseIsoToUnixMillis"]
       55 GETTABLEKS                       R13 R10 K12 ["updated"]
       57 CALL                             R12 1 1
       58 DUPTABLE                         R13 K25 [{["Path"], ["AssetId"], ["AssetType"], ["DisplayName"], ["Created"], ["Modified"], ["ModerationStatus"], ["Creator"], ["Source"], ["Archived"] = False, ["SearchRank"]}]
       59 GETUPVAL                         R14 3
       60 GETTABLEKS                       R16 R1 K0 ["Name"]
       62 GETTABLE                         R15 R3 R16
       63 GETTABLEKS                       R16 R10 K26 ["id"]
       65 CALL                             R14 2 1
       66 SETTABLEKS                       R14 R13 K13 ["Path"]
       68 GETTABLEKS                       R14 R10 K26 ["id"]
       70 SETTABLEKS                       R14 R13 K14 ["AssetId"]
       72 GETUPVAL                         R14 0
       73 GETTABLEKS                       R14 R14 K15 ["AssetType"]
       75 GETTABLEKS                       R14 R14 K27 ["Place"]
       77 SETTABLEKS                       R14 R13 K15 ["AssetType"]
       79 GETTABLEKS                       R14 R10 K28 ["name"]
       81 SETTABLEKS                       R14 R13 K16 ["DisplayName"]
       83 SETTABLEKS                       R11 R13 K17 ["Created"]
       85 SETTABLEKS                       R12 R13 K18 ["Modified"]
       87 GETUPVAL                         R14 0
       88 GETTABLEKS                       R14 R14 K19 ["ModerationStatus"]
       90 GETTABLEKS                       R14 R14 K29 ["Placeholder"]
       92 SETTABLEKS                       R14 R13 K19 ["ModerationStatus"]
       94 GETTABLEKS                       R15 R1 K0 ["Name"]
       96 GETTABLE                         R14 R3 R15
       97 SETTABLEKS                       R14 R13 K20 ["Creator"]
       99 GETUPVAL                         R14 0
      100 GETTABLEKS                       R14 R14 K30 ["AssetSource"]
      102 GETTABLEKS                       R14 R14 K31 ["Uploaded"]
      104 SETTABLEKS                       R14 R13 K21 ["Source"]
      106 GETUPVAL                         R15 4
      107 GETTABLEKS                       R15 R15 K32 ["_fetchTotalAssets"]
      109 ADD                              R14 R15 R9
      110 SETTABLEKS                       R14 R13 K24 ["SearchRank"]
      112 FASTCALL2                        TABLE_INSERT R2 R13 ; [+5]
      114 MOVE                             R15 R2
      115 MOVE                             R16 R13
      116 GETIMPORT                        R14 K35 [table.insert]
      118 CALL                             R14 2 0
      119 GETTABLEKS                       R14 R10 K36 ["isRootPlace"]
      121 JUMPIFNOT                        R14 ; [+2]
      122 GETTABLEKS                       R4 R10 K26 ["id"]
      124 FORGLOOP                         R6 2 ; [-83]
      126 MOVE                             R6 R2
      127 MOVE                             R7 R3
      128 MOVE                             R8 R4
      129 GETTABLEKS                       R9 R5 K37 ["nextPageCursor"]
      131 RETURN                           R6 4

PROTO_25:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_parseFetchPlacesResponse"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["ScopeInfo"]
        7 CALL                             R1 2 4
        8 LENGTH                           R5 R1
        9 GETUPVAL                         R6 0
       10 GETTABLEKS                       R7 R6 K2 ["_fetchTotalAssets"]
       12 ADD                              R7 R7 R5
       13 SETTABLEKS                       R7 R6 K2 ["_fetchTotalAssets"]
       15 GETUPVAL                         R5 2
       16 MOVE                             R6 R1
       17 MOVE                             R7 R2
       18 GETUPVAL                         R8 1
       19 GETTABLEKS                       R8 R8 K3 ["FetchSessionId"]
       21 MOVE                             R9 R3
       22 MOVE                             R10 R4
       23 CALL                             R5 5 1
       24 JUMPIF                           R5 ; [+6]
       25 GETUPVAL                         R6 1
       26 GETTABLEKS                       R6 R6 K4 ["Resolve"]
       28 LOADB                            R7 0
       29 CALL                             R6 1 0
       30 RETURN                           R0 0
       31 GETUPVAL                         R6 1
       32 GETTABLEKS                       R7 R0 K5 ["responseBody"]
       34 GETTABLEKS                       R7 R7 K6 ["nextPageCursor"]
       36 SETTABLEKS                       R7 R6 K7 ["PageToken"]
       38 GETUPVAL                         R6 0
       39 GETTABLEKS                       R6 R6 K8 ["fetchPlacesAsync"]
       41 GETUPVAL                         R7 1
       42 GETUPVAL                         R8 2
       43 GETUPVAL                         R9 3
       44 CALL                             R6 3 0
       45 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 NEWTABLE                         R2 0 0
        6 NEWTABLE                         R3 0 0
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K0 ["FetchSessionId"]
       11 CALL                             R1 3 0
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R1 R1 K1 ["Resolve"]
       15 LOADB                            R2 0
       16 CALL                             R1 1 0
       17 RETURN                           R0 0

PROTO_27:
        0 GETTABLEKS                       R3 R0 K0 ["ScopeInfo"]
        2 GETTABLEKS                       R3 R3 K1 ["Type"]
        4 GETUPVAL                         R4 0
        5 GETTABLEKS                       R4 R4 K2 ["ScopeType"]
        7 GETTABLEKS                       R4 R4 K3 ["ProjectPlaces"]
        9 JUMPIFEQ                         R3 R4 ; [+6]
       11 GETTABLEKS                       R3 R0 K4 ["Resolve"]
       13 LOADB                            R4 0
       14 CALL                             R3 1 0
       15 RETURN                           R0 0
       16 GETTABLEKS                       R4 R0 K6 ["PageToken"]
       18 ORK                              R3 R4 K5 [""]
       19 GETUPVAL                         R4 1
       20 GETTABLEKS                       R4 R4 K7 ["CreateFetchPlacesRequest"]
       22 GETTABLEKS                       R5 R0 K0 ["ScopeInfo"]
       24 GETTABLEKS                       R5 R5 K8 ["Id"]
       26 MOVE                             R6 R3
       27 LOADN                            R7 100
       28 CALL                             R4 3 1
       29 NAMECALL                         R4 R4 K9 ["makeRequest"]
       31 CALL                             R4 1 1
       32 NEWCLOSURE                       R6 P0
       33 CAPTURE                          UPVAL U2
       34 CAPTURE                          VAL R0
       35 CAPTURE                          VAL R1
       36 CAPTURE                          VAL R2
       37 NEWCLOSURE                       R7 P1
       38 CAPTURE                          VAL R2
       39 CAPTURE                          VAL R1
       40 CAPTURE                          VAL R0
       41 NAMECALL                         R4 R4 K10 ["andThen"]
       43 CALL                             R4 3 0
       44 RETURN                           R0 0

PROTO_28:
        0 GETTABLEKS                       R3 R0 K0 ["ScopeInfo"]
        2 GETTABLEKS                       R3 R3 K1 ["Type"]
        4 GETUPVAL                         R4 0
        5 GETTABLEKS                       R4 R4 K2 ["ScopeType"]
        7 GETTABLEKS                       R4 R4 K3 ["ProjectPlaces"]
        9 JUMPIFNOTEQ                      R3 R4 ; [+2]
       11 RETURN                           R0 0
       12 GETUPVAL                         R3 1
       13 GETTABLEKS                       R3 R3 K4 ["_fetchAssetsImplAsync"]
       15 MOVE                             R4 R0
       16 MOVE                             R5 R1
       17 MOVE                             R6 R2
       18 CALL                             R3 3 0
       19 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_checkResponse"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["FetchSessionId"]
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K2 ["Resolve"]
        9 GETTABLEKS                       R4 R0 K3 ["responseCode"]
       11 GETUPVAL                         R5 2
       12 GETUPVAL                         R6 3
       13 CALL                             R1 5 1
       14 JUMPIF                           R1 ; [+1]
       15 RETURN                           R0 0
       16 GETUPVAL                         R2 0
       17 GETTABLEKS                       R2 R2 K4 ["_convertResponseToItemsData"]
       19 GETTABLEKS                       R3 R0 K5 ["responseBody"]
       21 GETTABLEKS                       R3 R3 K6 ["items"]
       23 GETUPVAL                         R4 1
       24 GETTABLEKS                       R4 R4 K7 ["ScopeInfo"]
       26 CALL                             R2 2 2
       27 LENGTH                           R4 R2
       28 GETUPVAL                         R5 0
       29 GETTABLEKS                       R6 R5 K8 ["_fetchTotalAssets"]
       31 ADD                              R6 R6 R4
       32 SETTABLEKS                       R6 R5 K8 ["_fetchTotalAssets"]
       34 GETUPVAL                         R4 2
       35 MOVE                             R5 R2
       36 MOVE                             R6 R3
       37 GETUPVAL                         R7 1
       38 GETTABLEKS                       R7 R7 K1 ["FetchSessionId"]
       40 LOADNIL                          R8
       41 GETTABLEKS                       R9 R0 K5 ["responseBody"]
       43 GETTABLEKS                       R9 R9 K9 ["nextPageToken"]
       45 CALL                             R4 5 1
       46 MOVE                             R1 R4
       47 JUMPIF                           R1 ; [+6]
       48 GETUPVAL                         R4 1
       49 GETTABLEKS                       R4 R4 K2 ["Resolve"]
       51 LOADB                            R5 0
       52 CALL                             R4 1 0
       53 RETURN                           R0 0
       54 GETUPVAL                         R4 1
       55 GETTABLEKS                       R5 R0 K5 ["responseBody"]
       57 GETTABLEKS                       R5 R5 K9 ["nextPageToken"]
       59 SETTABLEKS                       R5 R4 K10 ["PageToken"]
       61 GETUPVAL                         R4 0
       62 GETTABLEKS                       R4 R4 K11 ["_searchAssetsImplAsync"]
       64 GETUPVAL                         R5 1
       65 GETUPVAL                         R6 2
       66 GETUPVAL                         R7 3
       67 CALL                             R4 3 0
       68 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["pretty"]
        4 MOVE                             R3 R0
        5 CALL                             R2 1 -1
        6 CALL                             R1 -1 0
        7 GETUPVAL                         R1 2
        8 NEWTABLE                         R2 0 0
       10 NEWTABLE                         R3 0 0
       12 GETUPVAL                         R4 3
       13 GETTABLEKS                       R4 R4 K1 ["FetchSessionId"]
       15 CALL                             R1 3 0
       16 GETUPVAL                         R1 3
       17 GETTABLEKS                       R1 R1 K2 ["Resolve"]
       19 LOADB                            R2 0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_31:
        0 DUPTABLE                         R3 K2 [{"Type", "Id"}]
        1 GETTABLEKS                       R4 R0 K3 ["ScopeInfo"]
        3 GETTABLEKS                       R4 R4 K0 ["Type"]
        5 SETTABLEKS                       R4 R3 K0 ["Type"]
        7 GETTABLEKS                       R4 R0 K3 ["ScopeInfo"]
        9 GETTABLEKS                       R4 R4 K1 ["Id"]
       11 SETTABLEKS                       R4 R3 K1 ["Id"]
       13 GETUPVAL                         R4 0
       14 GETTABLEKS                       R4 R4 K4 ["CreateSearchAssetsRequest"]
       16 GETTABLEKS                       R5 R0 K5 ["SearchTerm"]
       18 GETTABLEKS                       R6 R0 K6 ["AssetTypes"]
       20 MOVE                             R7 R3
       21 GETTABLEKS                       R8 R0 K7 ["MaxPageSize"]
       23 GETTABLEKS                       R9 R0 K8 ["PageToken"]
       25 GETTABLEKS                       R10 R0 K9 ["IncludeFolders"]
       27 CALL                             R4 6 1
       28 NAMECALL                         R4 R4 K10 ["makeRequest"]
       30 CALL                             R4 1 1
       31 NEWCLOSURE                       R6 P0
       32 CAPTURE                          UPVAL U1
       33 CAPTURE                          VAL R0
       34 CAPTURE                          VAL R1
       35 CAPTURE                          VAL R2
       36 NEWCLOSURE                       R7 P1
       37 CAPTURE                          VAL R2
       38 CAPTURE                          UPVAL U2
       39 CAPTURE                          VAL R1
       40 CAPTURE                          VAL R0
       41 NAMECALL                         R4 R4 K11 ["andThen"]
       43 CALL                             R4 3 0
       44 RETURN                           R0 0

PROTO_32:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["_searchAssetsImplAsync"]
        3 MOVE                             R4 R0
        4 MOVE                             R5 R1
        5 MOVE                             R6 R2
        6 CALL                             R3 3 0
        7 RETURN                           R0 0

PROTO_33:
        0 GETTABLEKS                       R1 R0 K0 ["responseBody"]
        2 GETTABLEKS                       R2 R0 K1 ["responseCode"]
        4 JUMPIFEQKN                       R2 K2 [200] ; [+15]
        6 GETUPVAL                         R2 0
        7 LOADK                            R3 K3 ["Failed to grant permissions to assets: %*"]
        8 GETTABLEKS                       R5 R0 K1 ["responseCode"]
       10 NAMECALL                         R3 R3 K4 ["format"]
       12 CALL                             R3 2 1
       13 CALL                             R2 1 0
       14 GETUPVAL                         R2 1
       15 LOADB                            R3 0
       16 NEWTABLE                         R4 0 0
       18 CALL                             R2 2 -1
       19 RETURN                           R2 -1
       20 GETTABLEKS                       R2 R1 K5 ["errors"]
       22 JUMPIFNOT                        R2 ; [+23]
       23 GETTABLEKS                       R3 R1 K5 ["errors"]
       25 LENGTH                           R2 R3
       26 JUMPIFEQKN                       R2 K6 [0] ; [+19]
       28 GETUPVAL                         R2 0
       29 LOADK                            R3 K7 ["Failed to grant permissions to assets: %*\")"]
       30 GETUPVAL                         R5 2
       31 GETTABLEKS                       R5 R5 K8 ["pretty"]
       33 GETTABLEKS                       R6 R1 K5 ["errors"]
       35 CALL                             R5 1 1
       36 NAMECALL                         R3 R3 K4 ["format"]
       38 CALL                             R3 2 1
       39 CALL                             R2 1 0
       40 GETUPVAL                         R2 1
       41 LOADB                            R3 0
       42 GETTABLEKS                       R4 R1 K5 ["errors"]
       44 CALL                             R2 2 -1
       45 RETURN                           R2 -1
       46 GETUPVAL                         R2 1
       47 LOADB                            R3 1
       48 NEWTABLE                         R4 0 0
       50 CALL                             R2 2 -1
       51 RETURN                           R2 -1

PROTO_34:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Failed to grant permissions to assets: %* %*"]
        2 GETTABLEKS                       R4 R0 K1 ["responseCode"]
        4 GETTABLEKS                       R5 R0 K2 ["requestErrorMessage"]
        6 NAMECALL                         R2 R2 K3 ["format"]
        8 CALL                             R2 3 1
        9 CALL                             R1 1 0
       10 GETUPVAL                         R1 1
       11 LOADB                            R2 0
       12 NEWTABLE                         R3 0 0
       14 CALL                             R1 2 -1
       15 RETURN                           R1 -1

PROTO_35:
        0 GETUPVAL                         R6 0
        1 MOVE                             R7 R0
        2 MOVE                             R8 R4
        3 CALL                             R6 2 1
        4 GETUPVAL                         R7 1
        5 GETTABLEKS                       R7 R7 K0 ["PatchAssetsPermissionsRequest"]
        7 MOVE                             R8 R6
        8 GETUPVAL                         R10 2
        9 GETTABLE                         R9 R10 R1
       10 MOVE                             R10 R2
       11 GETUPVAL                         R12 3
       12 GETTABLE                         R11 R12 R3
       13 CALL                             R7 4 1
       14 NAMECALL                         R7 R7 K1 ["makeRequest"]
       16 CALL                             R7 1 1
       17 NEWCLOSURE                       R9 P0
       18 CAPTURE                          UPVAL U4
       19 CAPTURE                          VAL R5
       20 CAPTURE                          UPVAL U5
       21 NAMECALL                         R7 R7 K2 ["andThen"]
       23 CALL                             R7 2 1
       24 NEWCLOSURE                       R9 P1
       25 CAPTURE                          UPVAL U4
       26 CAPTURE                          VAL R5
       27 NAMECALL                         R7 R7 K3 ["catch"]
       29 CALL                             R7 2 0
       30 RETURN                           R0 0

PROTO_36:
        0 GETTABLEKS                       R1 R0 K0 ["responseCode"]
        2 JUMPIFEQKN                       R1 K1 [200] ; [+15]
        4 GETUPVAL                         R1 0
        5 LOADK                            R2 K2 ["Failed to check permissions for assets: %*"]
        6 GETTABLEKS                       R4 R0 K0 ["responseCode"]
        8 NAMECALL                         R2 R2 K3 ["format"]
       10 CALL                             R2 2 1
       11 CALL                             R1 1 0
       12 GETUPVAL                         R1 1
       13 LOADB                            R2 0
       14 NEWTABLE                         R3 0 0
       16 CALL                             R1 2 -1
       17 RETURN                           R1 -1
       18 GETTABLEKS                       R1 R0 K4 ["responseBody"]
       20 GETUPVAL                         R2 1
       21 LOADB                            R3 1
       22 GETTABLEKS                       R4 R1 K5 ["results"]
       24 CALL                             R2 2 -1
       25 RETURN                           R2 -1

PROTO_37:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Failed to check permissions for assets: %* %*"]
        2 GETTABLEKS                       R4 R0 K1 ["responseCode"]
        4 GETTABLEKS                       R5 R0 K2 ["requestErrorMessage"]
        6 NAMECALL                         R2 R2 K3 ["format"]
        8 CALL                             R2 3 1
        9 CALL                             R1 1 0
       10 GETUPVAL                         R1 1
       11 LOADB                            R2 0
       12 NEWTABLE                         R3 0 0
       14 CALL                             R1 2 -1
       15 RETURN                           R1 -1

PROTO_38:
        0 GETUPVAL                         R5 0
        1 MOVE                             R6 R1
        2 MOVE                             R7 R2
        3 MOVE                             R8 R3
        4 MOVE                             R9 R0
        5 CALL                             R5 4 1
        6 GETUPVAL                         R6 1
        7 GETTABLEKS                       R6 R6 K0 ["CheckAssetsPermissionsRequest"]
        9 MOVE                             R7 R5
       10 CALL                             R6 1 1
       11 NAMECALL                         R6 R6 K1 ["makeRequest"]
       13 CALL                             R6 1 1
       14 NEWCLOSURE                       R8 P0
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          VAL R4
       17 NAMECALL                         R6 R6 K2 ["andThen"]
       19 CALL                             R6 2 1
       20 NEWCLOSURE                       R8 P1
       21 CAPTURE                          UPVAL U2
       22 CAPTURE                          VAL R4
       23 NAMECALL                         R6 R6 K3 ["catch"]
       25 CALL                             R6 2 0
       26 RETURN                           R0 0

PROTO_39:
        0 GETTABLEKS                       R1 R0 K0 ["Type"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["ScopeType"]
        5 GETTABLEKS                       R2 R2 K2 ["User"]
        7 JUMPIFNOTEQ                      R1 R2 ; [+8]
        9 LOADK                            R1 K3 ["rbxthumb://type=AvatarHeadShot&id=%*&w=150&h=150"]
       10 GETTABLEKS                       R3 R0 K4 ["Id"]
       12 NAMECALL                         R1 R1 K5 ["format"]
       14 CALL                             R1 2 1
       15 RETURN                           R1 1
       16 GETTABLEKS                       R1 R0 K0 ["Type"]
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K1 ["ScopeType"]
       21 GETTABLEKS                       R2 R2 K6 ["Group"]
       23 JUMPIFNOTEQ                      R1 R2 ; [+8]
       25 LOADK                            R1 K7 ["rbxthumb://type=GroupIcon&id=%*&w=150&h=150"]
       26 GETTABLEKS                       R3 R0 K4 ["Id"]
       28 NAMECALL                         R1 R1 K5 ["format"]
       30 CALL                             R1 2 1
       31 RETURN                           R1 1
       32 GETTABLEKS                       R1 R0 K0 ["Type"]
       34 GETUPVAL                         R2 0
       35 GETTABLEKS                       R2 R2 K1 ["ScopeType"]
       37 GETTABLEKS                       R2 R2 K8 ["Universe"]
       39 JUMPIFEQ                         R1 R2 ; [+10]
       41 GETTABLEKS                       R1 R0 K0 ["Type"]
       43 GETUPVAL                         R2 0
       44 GETTABLEKS                       R2 R2 K1 ["ScopeType"]
       46 GETTABLEKS                       R2 R2 K9 ["ProjectPlaces"]
       48 JUMPIFNOTEQ                      R1 R2 ; [+8]
       50 LOADK                            R1 K10 ["rbxthumb://type=GameIcon&id=%*&w=150&h=150"]
       51 GETTABLEKS                       R3 R0 K4 ["Id"]
       53 NAMECALL                         R1 R1 K5 ["format"]
       55 CALL                             R1 2 1
       56 RETURN                           R1 1
       57 GETUPVAL                         R1 1
       58 LOADK                            R2 K11 ["ExplorerRow: Unsupported Scope type for image icon %*"]
       59 GETTABLEKS                       R4 R0 K0 ["Type"]
       61 NAMECALL                         R2 R2 K5 ["format"]
       63 CALL                             R2 2 1
       64 CALL                             R1 1 0
       65 LOADK                            R1 K12 [""]
       66 RETURN                           R1 1

PROTO_40:
        0 GETIMPORT                        R2 K3 [Enum.AssetFetchStatus.Success]
        2 JUMPIFNOTEQ                      R1 R2 ; [+5]
        4 GETUPVAL                         R2 0
        5 GETUPVAL                         R3 1
        6 CALL                             R2 1 0
        7 RETURN                           R0 0
        8 GETUPVAL                         R2 2
        9 LOADK                            R3 K4 ["Failed to fetch thumbnail for scope %*"]
       10 GETUPVAL                         R5 3
       11 NAMECALL                         R3 R3 K5 ["format"]
       13 CALL                             R3 2 1
       14 CALL                             R2 1 0
       15 GETUPVAL                         R2 0
       16 LOADK                            R3 K6 [""]
       17 CALL                             R2 1 0
       18 RETURN                           R0 0

PROTO_41:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getThumbnailUriForScope"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 GETUPVAL                         R3 1
        6 NEWTABLE                         R5 0 1
        8 MOVE                             R6 R2
        9 SETLIST                          R5 R6 1 [1]
       11 NEWCLOSURE                       R6 P0
       12 CAPTURE                          VAL R1
       13 CAPTURE                          VAL R2
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          VAL R0
       16 NAMECALL                         R3 R3 K1 ["PreloadAsync"]
       18 CALL                             R3 3 0
       19 RETURN                           R0 0

PROTO_42:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["AssetType"]
        3 GETTABLEKS                       R2 R2 K1 ["Place"]
        5 JUMPIFNOTEQ                      R1 R2 ; [+7]
        7 LOADK                            R2 K2 ["rbxthumb://type=AutoGeneratedAsset&id=%*&w=150&h=150"]
        8 MOVE                             R4 R0
        9 NAMECALL                         R2 R2 K3 ["format"]
       11 CALL                             R2 2 1
       12 RETURN                           R2 1
       13 LOADK                            R2 K4 ["rbxthumb://type=CreatorContextAsset&id=%*&w=150&h=150"]
       14 MOVE                             R4 R0
       15 NAMECALL                         R2 R2 K3 ["format"]
       17 CALL                             R2 2 1
       18 RETURN                           R2 1

PROTO_43:
        0 LOADK                            R1 K0 ["rbxthumb://type=FontFamily&id=%*&w=1200&h=80"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_44:
        0 GETIMPORT                        R2 K3 [Enum.AssetFetchStatus.Success]
        2 JUMPIFNOTEQ                      R1 R2 ; [+6]
        4 GETUPVAL                         R2 0
        5 GETUPVAL                         R3 1
        6 MOVE                             R4 R1
        7 CALL                             R2 2 0
        8 RETURN                           R0 0
        9 GETUPVAL                         R2 2
       10 LOADK                            R3 K4 ["Failed to fetch thumbnail for item %*"]
       11 GETUPVAL                         R5 3
       12 NAMECALL                         R3 R3 K5 ["format"]
       14 CALL                             R3 2 1
       15 CALL                             R2 1 0
       16 GETUPVAL                         R2 0
       17 LOADK                            R3 K6 [""]
       18 MOVE                             R4 R1
       19 CALL                             R2 2 0
       20 RETURN                           R0 0

PROTO_45:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R2 0 1
        3 GETUPVAL                         R3 1
        4 SETLIST                          R2 R3 1 [1]
        6 NEWCLOSURE                       R3 P0
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U4
       11 NAMECALL                         R0 R0 K0 ["PreloadAsync"]
       13 CALL                             R0 3 0
       14 RETURN                           R0 0

PROTO_46:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["getThumbnailForItem"]
        3 MOVE                             R4 R0
        4 MOVE                             R5 R1
        5 CALL                             R3 2 1
        6 GETIMPORT                        R4 K3 [task.spawn]
        8 NEWCLOSURE                       R5 P0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          VAL R3
       11 CAPTURE                          VAL R2
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          VAL R0
       14 CALL                             R4 1 0
       15 RETURN                           R0 0

PROTO_47:
        0 GETTABLEKS                       R1 R0 K0 ["responseBody"]
        2 GETTABLEKS                       R1 R1 K1 ["data"]
        4 GETUPVAL                         R2 0
        5 GETTABLEN                        R3 R1 1
        6 CALL                             R2 1 0
        7 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_49:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["GetPluginInfoRequest"]
        3 NEWTABLE                         R4 0 1
        5 MOVE                             R5 R0
        6 SETLIST                          R4 R5 1 [1]
        8 CALL                             R3 1 1
        9 NAMECALL                         R3 R3 K1 ["makeRequest"]
       11 CALL                             R3 1 1
       12 NEWCLOSURE                       R5 P0
       13 CAPTURE                          VAL R1
       14 NEWCLOSURE                       R6 P1
       15 CAPTURE                          VAL R2
       16 NAMECALL                         R3 R3 K2 ["andThen"]
       18 CALL                             R3 3 0
       19 RETURN                           R0 0

PROTO_50:
        0 GETTABLEKS                       R1 R0 K0 ["responseBody"]
        2 GETTABLEKS                       R1 R1 K1 ["results"]
        4 NEWTABLE                         R2 0 0
        6 MOVE                             R3 R1
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 GETTABLEKS                       R10 R7 K2 ["assetId"]
       12 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       14 MOVE                             R9 R2
       15 GETIMPORT                        R8 K5 [table.insert]
       17 CALL                             R8 2 0
       18 FORGLOOP                         R3 2 ; [-9]
       20 GETUPVAL                         R3 0
       21 MOVE                             R4 R2
       22 CALL                             R3 1 0
       23 RETURN                           R0 0

PROTO_51:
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
       12 GETUPVAL                         R1 3
       13 NEWTABLE                         R2 0 0
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_52:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["GetAssetDependenciesRequest"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 NAMECALL                         R2 R2 K1 ["makeRequest"]
        7 CALL                             R2 1 1
        8 NEWCLOSURE                       R4 P0
        9 CAPTURE                          VAL R1
       10 NEWCLOSURE                       R5 P1
       11 CAPTURE                          UPVAL U1
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          VAL R1
       15 NAMECALL                         R2 R2 K2 ["andThen"]
       17 CALL                             R2 3 0
       18 RETURN                           R0 0

PROTO_53:
        0 GETTABLEKS                       R2 R0 K0 ["responseBody"]
        2 GETTABLEKS                       R2 R2 K1 ["data"]
        4 GETTABLEN                        R1 R2 1
        5 JUMPIFNOT                        R1 ; [+10]
        6 GETTABLEKS                       R2 R1 K2 ["assetId"]
        8 JUMPIFNOT                        R2 ; [+7]
        9 GETTABLEKS                       R2 R1 K3 ["assetVersionNumber"]
       11 JUMPIFNOT                        R2 ; [+4]
       12 GETUPVAL                         R2 0
       13 LOADB                            R3 1
       14 CALL                             R2 1 0
       15 RETURN                           R0 0
       16 GETUPVAL                         R2 0
       17 LOADB                            R3 0
       18 CALL                             R2 1 0
       19 RETURN                           R0 0

PROTO_54:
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
       12 GETUPVAL                         R1 3
       13 LOADB                            R2 0
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_55:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["PostPackageMetadataGetRequest"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 NAMECALL                         R2 R2 K1 ["makeRequest"]
        7 CALL                             R2 1 1
        8 NEWCLOSURE                       R4 P0
        9 CAPTURE                          VAL R1
       10 NEWCLOSURE                       R5 P1
       11 CAPTURE                          UPVAL U1
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          VAL R1
       15 NAMECALL                         R2 R2 K2 ["andThen"]
       17 CALL                             R2 3 0
       18 RETURN                           R0 0

PROTO_56:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETUPVAL                         R6 0
        5 GETTABLEKS                       R6 R6 K0 ["fetchAssetInfoAsync"]
        7 MOVE                             R7 R5
        8 GETUPVAL                         R8 1
        9 LOADB                            R9 1
       10 GETUPVAL                         R10 2
       11 GETUPVAL                         R11 3
       12 CALL                             R6 5 0
       13 FORGLOOP                         R1 2 ; [-10]
       15 RETURN                           R0 0

PROTO_57:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["IsPackage"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_58:
        0 GETTABLEKS                       R1 R0 K0 ["responseBody"]
        2 GETTABLEKS                       R2 R1 K1 ["creationContext"]
        4 GETTABLEKS                       R2 R2 K2 ["creator"]
        6 GETTABLEKS                       R4 R2 K3 ["userId"]
        8 JUMPIF                           R4 ; [+2]
        9 GETTABLEKS                       R4 R2 K4 ["groupId"]
       11 FASTCALL1                        TONUMBER R4 ; [+2]
       12 GETIMPORT                        R3 K6 [tonumber]
       14 CALL                             R3 1 1
       15 LOADK                            R4 K7 [""]
       16 GETUPVAL                         R5 0
       17 GETTABLEKS                       R5 R5 K8 ["Id"]
       19 JUMPIFNOTEQ                      R3 R5 ; [+5]
       21 GETUPVAL                         R5 0
       22 GETTABLEKS                       R4 R5 K9 ["Name"]
       24 JUMP                             ; [+33]
       25 GETTABLEKS                       R5 R2 K3 ["userId"]
       27 JUMPIFNOT                        R5 ; [+15]
       28 GETUPVAL                         R6 1
       29 GETTABLEKS                       R6 R6 K10 ["GetNameFromUserIdAsync"]
       31 GETUPVAL                         R7 1
       32 MOVE                             R8 R3
       33 FASTPCALL                        pcall 3 ; [+2]
       34 GETIMPORT                        R5 K12 [pcall]
       36 CALL                             R5 3 2
       37 JUMPIFNOT                        R5 ; [+2]
       38 MOVE                             R4 R6
       39 JUMP                             ; [+18]
       40 GETTABLEKS                       R4 R2 K3 ["userId"]
       42 JUMP                             ; [+15]
       43 GETUPVAL                         R6 2
       44 GETTABLEKS                       R6 R6 K13 ["GetGroupInfoAsync"]
       46 GETUPVAL                         R7 2
       47 MOVE                             R8 R3
       48 FASTPCALL                        pcall 3 ; [+2]
       49 GETIMPORT                        R5 K12 [pcall]
       51 CALL                             R5 3 2
       52 JUMPIFNOT                        R5 ; [+3]
       53 GETTABLEKS                       R4 R6 K9 ["Name"]
       55 JUMP                             ; [+2]
       56 GETTABLEKS                       R4 R2 K4 ["groupId"]
       58 GETUPVAL                         R5 3
       59 GETTABLEKS                       R6 R1 K14 ["assetType"]
       61 CALL                             R5 1 1
       62 JUMPIF                           R5 ; [+1]
       63 RETURN                           R0 0
       64 GETTABLEKS                       R7 R1 K1 ["creationContext"]
       66 GETTABLEKS                       R7 R7 K2 ["creator"]
       68 GETTABLEKS                       R7 R7 K3 ["userId"]
       70 JUMPIFNOT                        R7 ; [+6]
       71 GETUPVAL                         R6 4
       72 GETTABLEKS                       R6 R6 K15 ["ScopeType"]
       74 GETTABLEKS                       R6 R6 K16 ["User"]
       76 JUMP                             ; [+5]
       77 GETUPVAL                         R6 4
       78 GETTABLEKS                       R6 R6 K15 ["ScopeType"]
       80 GETTABLEKS                       R6 R6 K17 ["Group"]
       82 DUPTABLE                         R7 K20 [{"Id", "Name", "Type", "Uid"}]
       83 SETTABLEKS                       R3 R7 K8 ["Id"]
       85 SETTABLEKS                       R4 R7 K9 ["Name"]
       87 SETTABLEKS                       R6 R7 K18 ["Type"]
       89 GETUPVAL                         R8 5
       90 MOVE                             R9 R6
       91 MOVE                             R10 R3
       92 CALL                             R8 2 1
       93 SETTABLEKS                       R8 R7 K19 ["Uid"]
       95 GETUPVAL                         R10 6
       96 CALL                             R10 0 1
       97 JUMPIFNOT                        R10 ; [+9]
       98 GETUPVAL                         R10 4
       99 GETTABLEKS                       R10 R10 K21 ["AssetType"]
      101 GETTABLEKS                       R10 R10 K22 ["TextDocument"]
      103 JUMPIFNOTEQ                      R5 R10 ; [+3]
      105 LOADB                            R9 1
      106 JUMP                             ; [+8]
      107 GETUPVAL                         R9 7
      108 CALL                             R9 0 1
      109 JUMPIF                           R9 ; [+5]
      110 GETUPVAL                         R9 8
      111 CALL                             R9 0 1
      112 JUMPIF                           R9 ; [+2]
      113 GETUPVAL                         R9 9
      114 CALL                             R9 0 1
      115 JUMPIFNOT                        R9 ; [+7]
      116 GETTABLEKS                       R9 R1 K23 ["revisionId"]
      118 FASTCALL1                        TONUMBER R9 ; [+2]
      119 GETIMPORT                        R8 K6 [tonumber]
      121 CALL                             R8 1 1
      122 JUMP                             ; [+1]
      123 LOADNIL                          R8
      124 GETUPVAL                         R10 10
      125 CALL                             R10 0 1
      126 JUMPIFNOT                        R10 ; [+16]
      127 GETTABLEKS                       R10 R1 K24 ["isPublished"]
      129 JUMPIFNOTEQKB                    R10 TRUE ; [+7]
      131 GETUPVAL                         R9 4
      132 GETTABLEKS                       R9 R9 K25 ["DraftStatus"]
      134 GETTABLEKS                       R9 R9 K26 ["Published"]
      136 JUMP                             ; [+7]
      137 GETUPVAL                         R9 4
      138 GETTABLEKS                       R9 R9 K25 ["DraftStatus"]
      140 GETTABLEKS                       R9 R9 K27 ["Draft"]
      142 JUMP                             ; [+1]
      143 LOADNIL                          R9
      144 GETUPVAL                         R10 11
      145 GETTABLEKS                       R10 R10 K28 ["Utils"]
      147 GETTABLEKS                       R10 R10 K29 ["parseIsoToUnixMillis"]
      149 GETTABLEKS                       R11 R1 K30 ["revisionCreateTime"]
      151 CALL                             R10 1 1
      152 GETUPVAL                         R11 11
      153 GETTABLEKS                       R11 R11 K28 ["Utils"]
      155 GETTABLEKS                       R11 R11 K29 ["parseIsoToUnixMillis"]
      157 GETTABLEKS                       R12 R1 K30 ["revisionCreateTime"]
      159 CALL                             R11 1 1
      160 DUPTABLE                         R12 K43 [{["Path"], ["AssetId"], ["AssetType"], ["DisplayName"], ["VersionNumber"], ["Created"], ["Modified"], ["ModerationStatus"], ["DraftStatus"], ["Creator"], ["Source"], ["Archived"], ["IsPackage"] = }]
      161 GETUPVAL                         R13 12
      162 MOVE                             R14 R7
      163 GETUPVAL                         R15 13
      164 CALL                             R13 2 1
      165 SETTABLEKS                       R13 R12 K31 ["Path"]
      167 GETUPVAL                         R13 13
      168 SETTABLEKS                       R13 R12 K32 ["AssetId"]
      170 SETTABLEKS                       R5 R12 K21 ["AssetType"]
      172 GETTABLEKS                       R13 R1 K44 ["displayName"]
      174 SETTABLEKS                       R13 R12 K33 ["DisplayName"]
      176 SETTABLEKS                       R8 R12 K34 ["VersionNumber"]
      178 SETTABLEKS                       R10 R12 K35 ["Created"]
      180 SETTABLEKS                       R11 R12 K36 ["Modified"]
      182 GETTABLEKS                       R13 R1 K45 ["moderationResult"]
      184 GETTABLEKS                       R13 R13 K46 ["moderationState"]
      186 SETTABLEKS                       R13 R12 K37 ["ModerationStatus"]
      188 SETTABLEKS                       R9 R12 K25 ["DraftStatus"]
      190 SETTABLEKS                       R7 R12 K38 ["Creator"]
      192 GETUPVAL                         R13 4
      193 GETTABLEKS                       R13 R13 K47 ["AssetSource"]
      195 GETTABLEKS                       R13 R13 K48 ["Uploaded"]
      197 SETTABLEKS                       R13 R12 K39 ["Source"]
      199 GETTABLEKS                       R14 R1 K49 ["state"]
      201 JUMPIFNOTEQKS                    R14 K50 ["Active"] ; [+2]
      203 LOADB                            R13 0 +1
      204 LOADB                            R13 1
      205 SETTABLEKS                       R13 R12 K40 ["Archived"]
      207 GETUPVAL                         R13 14
      208 JUMPIFNOT                        R13 ; [+15]
      209 GETUPVAL                         R13 15
      210 GETTABLEKS                       R14 R12 K21 ["AssetType"]
      212 CALL                             R13 1 1
      213 JUMPIFNOT                        R13 ; [+10]
      214 GETUPVAL                         R13 16
      215 GETTABLEKS                       R13 R13 K51 ["_fetchAssetDependenciesAsync"]
      217 GETUPVAL                         R14 13
      218 NEWCLOSURE                       R15 P0
      219 CAPTURE                          UPVAL U16
      220 CAPTURE                          UPVAL U0
      221 CAPTURE                          UPVAL U17
      222 CAPTURE                          UPVAL U18
      223 CALL                             R13 2 0
      224 GETUPVAL                         R13 19
      225 GETTABLEKS                       R14 R12 K21 ["AssetType"]
      227 CALL                             R13 1 1
      228 JUMPIFNOT                        R13 ; [+9]
      229 GETUPVAL                         R13 16
      230 GETTABLEKS                       R13 R13 K52 ["_fetchIsPackageAsync"]
      232 GETUPVAL                         R14 13
      233 NEWCLOSURE                       R15 P1
      234 CAPTURE                          VAL R12
      235 CAPTURE                          UPVAL U17
      236 CALL                             R13 2 0
      237 RETURN                           R0 0
      238 GETUPVAL                         R13 17
      239 MOVE                             R14 R12
      240 CALL                             R13 1 0
      241 RETURN                           R0 0

PROTO_59:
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
       13 MOVE                             R2 R0
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_60:
        0 GETUPVAL                         R5 0
        1 GETTABLEKS                       R5 R5 K0 ["GetFetchAssetDataRequest"]
        3 MOVE                             R6 R0
        4 CALL                             R5 1 1
        5 NAMECALL                         R5 R5 K1 ["makeRequest"]
        7 CALL                             R5 1 1
        8 NEWCLOSURE                       R7 P0
        9 CAPTURE                          VAL R1
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          UPVAL U4
       14 CAPTURE                          UPVAL U5
       15 CAPTURE                          UPVAL U6
       16 CAPTURE                          UPVAL U7
       17 CAPTURE                          UPVAL U8
       18 CAPTURE                          UPVAL U9
       19 CAPTURE                          UPVAL U10
       20 CAPTURE                          UPVAL U11
       21 CAPTURE                          UPVAL U12
       22 CAPTURE                          VAL R0
       23 CAPTURE                          VAL R2
       24 CAPTURE                          UPVAL U13
       25 CAPTURE                          UPVAL U14
       26 CAPTURE                          VAL R3
       27 CAPTURE                          VAL R4
       28 CAPTURE                          UPVAL U15
       29 NEWCLOSURE                       R8 P1
       30 CAPTURE                          UPVAL U16
       31 CAPTURE                          VAL R0
       32 CAPTURE                          UPVAL U17
       33 CAPTURE                          VAL R4
       34 NAMECALL                         R5 R5 K2 ["andThen"]
       36 CALL                             R5 3 0
       37 RETURN                           R0 0

PROTO_61:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Uid"]
        3 GETTABLEKS                       R2 R0 K1 ["responseCode"]
        5 GETTABLEKS                       R3 R0 K2 ["responseBody"]
        7 GETTABLEKS                       R5 R3 K3 ["items"]
        9 LENGTH                           R4 R5
       10 JUMPIFEQKN                       R2 K4 [200] ; [+10]
       12 GETUPVAL                         R5 1
       13 FASTCALL1                        TOSTRING R2 ; [+3]
       14 MOVE                             R7 R2
       15 GETIMPORT                        R6 K6 [tostring]
       17 CALL                             R6 1 1
       18 MOVE                             R7 R2
       19 CALL                             R5 2 0
       20 RETURN                           R0 0
       21 JUMPIFNOTEQKN                    R4 K7 [0] ; [+6]
       23 GETUPVAL                         R5 2
       24 NEWTABLE                         R6 0 0
       26 CALL                             R5 1 0
       27 RETURN                           R0 0
       28 GETUPVAL                         R5 3
       29 GETTABLEKS                       R5 R5 K8 ["_convertResponseToItemsData"]
       31 GETTABLEKS                       R6 R3 K3 ["items"]
       33 GETUPVAL                         R7 4
       34 CALL                             R5 2 2
       35 NEWTABLE                         R7 0 0
       37 MOVE                             R8 R5
       38 LOADNIL                          R9
       39 LOADNIL                          R10
       40 FORGPREP                         R8
       41 GETTABLEKS                       R13 R12 K9 ["AssetType"]
       43 GETUPVAL                         R14 5
       44 GETTABLEKS                       R14 R14 K9 ["AssetType"]
       46 GETTABLEKS                       R14 R14 K10 ["Folder"]
       48 JUMPIFNOTEQ                      R13 R14 ; [+8]
       50 FASTCALL2                        TABLE_INSERT R7 R12 ; [+5]
       52 MOVE                             R14 R7
       53 MOVE                             R15 R12
       54 GETIMPORT                        R13 K13 [table.insert]
       56 CALL                             R13 2 0
       57 FORGLOOP                         R8 2 ; [-17]
       59 GETUPVAL                         R8 2
       60 NEWTABLE                         R9 1 0
       62 SETTABLE                         R7 R9 R1
       63 CALL                             R8 1 0
       64 RETURN                           R0 0

PROTO_62:
        0 DUPTABLE                         R3 K1 [{"maxPageSize"}]
        1 GETTABLEKS                       R4 R0 K2 ["MaxPageSize"]
        3 SETTABLEKS                       R4 R3 K0 ["maxPageSize"]
        5 GETTABLEKS                       R4 R0 K3 ["Scope"]
        7 GETTABLEKS                       R5 R0 K4 ["Root"]
        9 GETTABLEKS                       R7 R5 K5 ["Type"]
       11 GETUPVAL                         R8 0
       12 GETTABLEKS                       R8 R8 K6 ["ScopeType"]
       14 GETTABLEKS                       R8 R8 K7 ["User"]
       16 JUMPIFNOTEQ                      R7 R8 ; [+3]
       18 LOADK                            R6 K8 ["users"]
       19 JUMP                             ; [+19]
       20 GETUPVAL                         R8 0
       21 GETTABLEKS                       R8 R8 K6 ["ScopeType"]
       23 GETTABLEKS                       R8 R8 K9 ["Group"]
       25 JUMPIFNOTEQ                      R7 R8 ; [+3]
       27 LOADK                            R6 K10 ["groups"]
       28 JUMP                             ; [+10]
       29 GETUPVAL                         R8 0
       30 GETTABLEKS                       R8 R8 K6 ["ScopeType"]
       32 GETTABLEKS                       R8 R8 K11 ["Universe"]
       34 JUMPIFNOTEQ                      R7 R8 ; [+3]
       36 LOADK                            R6 K12 ["universes"]
       37 JUMP                             ; [+1]
       38 LOADK                            R6 K13 [""]
       39 GETTABLEKS                       R8 R4 K5 ["Type"]
       41 GETUPVAL                         R9 0
       42 GETTABLEKS                       R9 R9 K6 ["ScopeType"]
       44 GETTABLEKS                       R9 R9 K14 ["Folder"]
       46 JUMPIFNOTEQ                      R8 R9 ; [+4]
       48 GETTABLEKS                       R7 R4 K15 ["Path"]
       50 JUMP                             ; [+1]
       51 LOADNIL                          R7
       52 GETUPVAL                         R8 1
       53 GETTABLEKS                       R8 R8 K16 ["CreateGetItemsRequest"]
       55 GETTABLEKS                       R9 R5 K17 ["Id"]
       57 MOVE                             R10 R6
       58 MOVE                             R11 R7
       59 MOVE                             R12 R3
       60 CALL                             R8 4 1
       61 NAMECALL                         R8 R8 K18 ["makeRequest"]
       63 CALL                             R8 1 1
       64 NEWCLOSURE                       R10 P0
       65 CAPTURE                          VAL R4
       66 CAPTURE                          VAL R2
       67 CAPTURE                          VAL R1
       68 CAPTURE                          UPVAL U2
       69 CAPTURE                          VAL R5
       70 CAPTURE                          UPVAL U0
       71 NAMECALL                         R8 R8 K19 ["andThen"]
       73 CALL                             R8 2 1
       74 MOVE                             R10 R2
       75 NAMECALL                         R8 R8 K20 ["catch"]
       77 CALL                             R8 2 0
       78 RETURN                           R0 0

PROTO_63:
        0 GETTABLEKS                       R1 R0 K0 ["responseBody"]
        2 GETTABLEKS                       R2 R1 K1 ["folderItem"]
        4 GETUPVAL                         R3 0
        5 MOVE                             R4 R2
        6 GETUPVAL                         R5 1
        7 GETTABLEKS                       R6 R1 K2 ["path"]
        9 CALL                             R3 3 1
       10 GETUPVAL                         R4 2
       11 MOVE                             R5 R3
       12 CALL                             R4 1 0
       13 RETURN                           R0 0

PROTO_64:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Failed to create folder: %*"]
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["pretty"]
        5 MOVE                             R5 R0
        6 CALL                             R4 1 1
        7 NAMECALL                         R2 R2 K2 ["format"]
        9 CALL                             R2 2 1
       10 LOADK                            R3 K3 ["WARN"]
       11 CALL                             R1 2 0
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R2 R0 K4 ["responseBody"]
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_65:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["CreateCreateFolderRequest"]
        3 GETUPVAL                         R3 1
        4 GETUPVAL                         R4 2
        5 GETUPVAL                         R5 3
        6 GETUPVAL                         R6 4
        7 CALL                             R2 4 1
        8 NAMECALL                         R2 R2 K1 ["makeRequest"]
       10 CALL                             R2 1 1
       11 NEWCLOSURE                       R4 P0
       12 CAPTURE                          UPVAL U5
       13 CAPTURE                          UPVAL U6
       14 CAPTURE                          VAL R0
       15 NAMECALL                         R2 R2 K2 ["andThen"]
       17 CALL                             R2 2 1
       18 NEWCLOSURE                       R4 P1
       19 CAPTURE                          UPVAL U7
       20 CAPTURE                          UPVAL U8
       21 CAPTURE                          VAL R1
       22 NAMECALL                         R2 R2 K3 ["catch"]
       24 CALL                             R2 2 0
       25 RETURN                           R0 0

PROTO_66:
        0 LOADNIL                          R1
        1 GETTABLEKS                       R2 R0 K0 ["ParentScope"]
        3 GETTABLEKS                       R2 R2 K1 ["Id"]
        5 GETTABLEKS                       R4 R0 K0 ["ParentScope"]
        7 GETTABLEKS                       R4 R4 K2 ["Type"]
        9 GETUPVAL                         R5 0
       10 GETTABLEKS                       R5 R5 K3 ["ScopeType"]
       12 GETTABLEKS                       R5 R5 K4 ["User"]
       14 JUMPIFNOTEQ                      R4 R5 ; [+3]
       16 LOADK                            R3 K5 ["users"]
       17 JUMP                             ; [+19]
       18 GETUPVAL                         R5 0
       19 GETTABLEKS                       R5 R5 K3 ["ScopeType"]
       21 GETTABLEKS                       R5 R5 K6 ["Group"]
       23 JUMPIFNOTEQ                      R4 R5 ; [+3]
       25 LOADK                            R3 K7 ["groups"]
       26 JUMP                             ; [+10]
       27 GETUPVAL                         R5 0
       28 GETTABLEKS                       R5 R5 K3 ["ScopeType"]
       30 GETTABLEKS                       R5 R5 K8 ["Universe"]
       32 JUMPIFNOTEQ                      R4 R5 ; [+3]
       34 LOADK                            R3 K9 ["universes"]
       35 JUMP                             ; [+1]
       36 LOADK                            R3 K10 [""]
       37 GETTABLEKS                       R4 R0 K11 ["RootScope"]
       39 GETTABLEKS                       R5 R0 K0 ["ParentScope"]
       41 GETTABLEKS                       R5 R5 K2 ["Type"]
       43 GETUPVAL                         R6 0
       44 GETTABLEKS                       R6 R6 K3 ["ScopeType"]
       46 GETTABLEKS                       R6 R6 K12 ["Folder"]
       48 JUMPIFNOTEQ                      R5 R6 ; [+37]
       50 GETTABLEKS                       R5 R0 K0 ["ParentScope"]
       52 GETTABLEKS                       R1 R5 K1 ["Id"]
       54 GETTABLEKS                       R2 R4 K1 ["Id"]
       56 GETTABLEKS                       R5 R4 K2 ["Type"]
       58 GETUPVAL                         R6 0
       59 GETTABLEKS                       R6 R6 K3 ["ScopeType"]
       61 GETTABLEKS                       R6 R6 K4 ["User"]
       63 JUMPIFNOTEQ                      R5 R6 ; [+3]
       65 LOADK                            R3 K5 ["users"]
       66 JUMP                             ; [+19]
       67 GETUPVAL                         R6 0
       68 GETTABLEKS                       R6 R6 K3 ["ScopeType"]
       70 GETTABLEKS                       R6 R6 K6 ["Group"]
       72 JUMPIFNOTEQ                      R5 R6 ; [+3]
       74 LOADK                            R3 K7 ["groups"]
       75 JUMP                             ; [+10]
       76 GETUPVAL                         R6 0
       77 GETTABLEKS                       R6 R6 K3 ["ScopeType"]
       79 GETTABLEKS                       R6 R6 K8 ["Universe"]
       81 JUMPIFNOTEQ                      R5 R6 ; [+3]
       83 LOADK                            R3 K9 ["universes"]
       84 JUMP                             ; [+1]
       85 LOADK                            R3 K10 [""]
       86 NEWTABLE                         R5 1 0
       88 GETTABLEKS                       R6 R0 K13 ["PluginSessionId"]
       90 SETTABLEKS                       R6 R5 K14 ["rbx-inventory-session-id"]
       92 DUPTABLE                         R6 K16 [{"folderItem"}]
       93 DUPTABLE                         R7 K18 [{"folder"}]
       94 DUPTABLE                         R8 K21 [{"displayName", "parentFolderId"}]
       95 GETTABLEKS                       R9 R0 K22 ["FolderName"]
       97 SETTABLEKS                       R9 R8 K19 ["displayName"]
       99 SETTABLEKS                       R1 R8 K20 ["parentFolderId"]
      101 SETTABLEKS                       R8 R7 K17 ["folder"]
      103 SETTABLEKS                       R7 R6 K15 ["folderItem"]
      105 GETUPVAL                         R7 1
      106 GETTABLEKS                       R7 R7 K23 ["new"]
      108 NEWCLOSURE                       R8 P0
      109 CAPTURE                          UPVAL U2
      110 CAPTURE                          REF R2
      111 CAPTURE                          REF R3
      112 CAPTURE                          VAL R6
      113 CAPTURE                          VAL R5
      114 CAPTURE                          UPVAL U3
      115 CAPTURE                          VAL R4
      116 CAPTURE                          UPVAL U4
      117 CAPTURE                          UPVAL U5
      118 CALL                             R7 1 -1
      119 CLOSEUPVALS                      R2
      120 RETURN                           R7 -1

PROTO_67:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 0
        2 RETURN                           R0 0

PROTO_68:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Failed to delete folder: %*"]
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["pretty"]
        5 MOVE                             R5 R0
        6 CALL                             R4 1 1
        7 NAMECALL                         R2 R2 K2 ["format"]
        9 CALL                             R2 2 1
       10 LOADK                            R3 K3 ["WARN"]
       11 CALL                             R1 2 0
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R2 R0 K4 ["responseBody"]
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_69:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["CreateDeleteFolderRequest"]
        3 GETUPVAL                         R3 1
        4 GETUPVAL                         R4 2
        5 CALL                             R2 2 1
        6 NAMECALL                         R2 R2 K1 ["makeRequest"]
        8 CALL                             R2 1 1
        9 NEWCLOSURE                       R4 P0
       10 CAPTURE                          VAL R0
       11 NAMECALL                         R2 R2 K2 ["andThen"]
       13 CALL                             R2 2 1
       14 NEWCLOSURE                       R4 P1
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          UPVAL U4
       17 CAPTURE                          VAL R1
       18 NAMECALL                         R2 R2 K3 ["catch"]
       20 CALL                             R2 2 0
       21 RETURN                           R0 0

PROTO_70:
        0 NEWTABLE                         R2 1 0
        2 SETTABLEKS                       R1 R2 K0 ["rbx-inventory-session-id"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K1 ["new"]
        7 NEWCLOSURE                       R4 P0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          VAL R0
       10 CAPTURE                          VAL R2
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          UPVAL U3
       13 CALL                             R3 1 -1
       14 RETURN                           R3 -1

PROTO_71:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["responseBody"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_72:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Failed to update folder metadata: %*"]
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["pretty"]
        5 MOVE                             R5 R0
        6 CALL                             R4 1 1
        7 NAMECALL                         R2 R2 K2 ["format"]
        9 CALL                             R2 2 1
       10 LOADK                            R3 K3 ["WARN"]
       11 CALL                             R1 2 0
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R2 R0 K4 ["responseBody"]
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_73:
        0 DUPTABLE                         R2 K1 [{"folderItem"}]
        1 DUPTABLE                         R3 K3 [{"folder"}]
        2 DUPTABLE                         R4 K5 [{"displayName"}]
        3 GETUPVAL                         R5 0
        4 SETTABLEKS                       R5 R4 K4 ["displayName"]
        6 SETTABLEKS                       R4 R3 K2 ["folder"]
        8 SETTABLEKS                       R3 R2 K0 ["folderItem"]
       10 GETUPVAL                         R3 1
       11 GETTABLEKS                       R3 R3 K6 ["CreateFolderMetadataRequest"]
       13 GETUPVAL                         R4 2
       14 MOVE                             R5 R2
       15 GETUPVAL                         R6 3
       16 CALL                             R3 3 1
       17 NAMECALL                         R3 R3 K7 ["makeRequest"]
       19 CALL                             R3 1 1
       20 NEWCLOSURE                       R5 P0
       21 CAPTURE                          VAL R0
       22 NAMECALL                         R3 R3 K8 ["andThen"]
       24 CALL                             R3 2 1
       25 NEWCLOSURE                       R5 P1
       26 CAPTURE                          UPVAL U4
       27 CAPTURE                          UPVAL U5
       28 CAPTURE                          VAL R1
       29 NAMECALL                         R3 R3 K9 ["catch"]
       31 CALL                             R3 2 0
       32 RETURN                           R0 0

PROTO_74:
        0 NEWTABLE                         R3 1 0
        2 SETTABLEKS                       R2 R3 K0 ["rbx-inventory-session-id"]
        4 GETUPVAL                         R4 0
        5 GETTABLEKS                       R4 R4 K1 ["new"]
        7 NEWCLOSURE                       R5 P0
        8 CAPTURE                          VAL R1
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          VAL R0
       11 CAPTURE                          VAL R3
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          UPVAL U3
       14 CALL                             R4 1 -1
       15 RETURN                           R4 -1

PROTO_75:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["responseBody"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_76:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Failed to get folder metadata: %*"]
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["pretty"]
        5 MOVE                             R5 R0
        6 CALL                             R4 1 1
        7 NAMECALL                         R2 R2 K2 ["format"]
        9 CALL                             R2 2 1
       10 LOADK                            R3 K3 ["WARN"]
       11 CALL                             R1 2 0
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R2 R0 K4 ["responseBody"]
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_77:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["CreateFolderMetadataRequest"]
        3 GETUPVAL                         R3 1
        4 CALL                             R2 1 1
        5 NAMECALL                         R2 R2 K1 ["makeRequest"]
        7 CALL                             R2 1 1
        8 NEWCLOSURE                       R4 P0
        9 CAPTURE                          VAL R0
       10 NAMECALL                         R2 R2 K2 ["andThen"]
       12 CALL                             R2 2 1
       13 NEWCLOSURE                       R4 P1
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          VAL R1
       17 NAMECALL                         R2 R2 K3 ["catch"]
       19 CALL                             R2 2 0
       20 RETURN                           R0 0

PROTO_78:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CALL                             R1 1 -1
        9 RETURN                           R1 -1

PROTO_79:
        0 GETTABLEKS                       R1 R0 K0 ["responseBody"]
        2 GETUPVAL                         R2 0
        3 JUMPIFNOT                        R1 ; [+3]
        4 GETTABLEKS                       R3 R1 K1 ["placeId"]
        6 JUMP                             ; [+1]
        7 LOADNIL                          R3
        8 CALL                             R2 1 0
        9 RETURN                           R0 0

PROTO_80:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Failed to create place: %*"]
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["pretty"]
        5 MOVE                             R5 R0
        6 CALL                             R4 1 1
        7 NAMECALL                         R2 R2 K2 ["format"]
        9 CALL                             R2 2 1
       10 LOADK                            R3 K3 ["WARN"]
       11 CALL                             R1 2 0
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R2 R0 K4 ["responseBody"]
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_81:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["CreatePlaceRequest"]
        3 GETUPVAL                         R3 1
        4 GETUPVAL                         R4 2
        5 CALL                             R2 2 1
        6 NAMECALL                         R2 R2 K1 ["makeRequest"]
        8 CALL                             R2 1 1
        9 NEWCLOSURE                       R4 P0
       10 CAPTURE                          VAL R0
       11 NAMECALL                         R2 R2 K2 ["andThen"]
       13 CALL                             R2 2 1
       14 NEWCLOSURE                       R4 P1
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          UPVAL U4
       17 CAPTURE                          VAL R1
       18 NAMECALL                         R2 R2 K3 ["catch"]
       20 CALL                             R2 2 0
       21 RETURN                           R0 0

PROTO_82:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 -1
        2 FASTCALL                         TONUMBER ; [+2]
        3 GETIMPORT                        R2 K2 [tonumber]
        5 CALL                             R2 -1 1
        6 ORK                              R1 R2 K0 [0]
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K3 ["new"]
       10 NEWCLOSURE                       R3 P0
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          VAL R0
       13 CAPTURE                          VAL R1
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 CALL                             R2 1 -1
       17 RETURN                           R2 -1

PROTO_83:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 0
        2 RETURN                           R0 0

PROTO_84:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Failed to remove place: %*"]
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["pretty"]
        5 MOVE                             R5 R0
        6 CALL                             R4 1 1
        7 NAMECALL                         R2 R2 K2 ["format"]
        9 CALL                             R2 2 1
       10 LOADK                            R3 K3 ["WARN"]
       11 CALL                             R1 2 0
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R2 R0 K4 ["responseBody"]
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_85:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["RemovePlaceRequest"]
        3 GETUPVAL                         R3 1
        4 GETUPVAL                         R4 2
        5 CALL                             R2 2 1
        6 NAMECALL                         R2 R2 K1 ["makeRequest"]
        8 CALL                             R2 1 1
        9 NEWCLOSURE                       R4 P0
       10 CAPTURE                          VAL R0
       11 NAMECALL                         R2 R2 K2 ["andThen"]
       13 CALL                             R2 2 1
       14 NEWCLOSURE                       R4 P1
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          UPVAL U4
       17 CAPTURE                          VAL R1
       18 NAMECALL                         R2 R2 K3 ["catch"]
       20 CALL                             R2 2 0
       21 RETURN                           R0 0

PROTO_86:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["new"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          VAL R1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CALL                             R2 1 -1
       10 RETURN                           R2 -1

PROTO_87:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["responseBody"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_88:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Failed to rename place: %*"]
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["pretty"]
        5 MOVE                             R5 R0
        6 CALL                             R4 1 1
        7 NAMECALL                         R2 R2 K2 ["format"]
        9 CALL                             R2 2 1
       10 LOADK                            R3 K3 ["WARN"]
       11 CALL                             R1 2 0
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R2 R0 K4 ["responseBody"]
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_89:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["RenamePlaceRequest"]
        3 GETUPVAL                         R3 1
        4 DUPTABLE                         R4 K2 [{"name"}]
        5 GETUPVAL                         R5 2
        6 SETTABLEKS                       R5 R4 K1 ["name"]
        8 CALL                             R2 2 1
        9 NAMECALL                         R2 R2 K3 ["makeRequest"]
       11 CALL                             R2 1 1
       12 NEWCLOSURE                       R4 P0
       13 CAPTURE                          VAL R0
       14 NAMECALL                         R2 R2 K4 ["andThen"]
       16 CALL                             R2 2 1
       17 NEWCLOSURE                       R4 P1
       18 CAPTURE                          UPVAL U3
       19 CAPTURE                          UPVAL U4
       20 CAPTURE                          VAL R1
       21 NAMECALL                         R2 R2 K5 ["catch"]
       23 CALL                             R2 2 0
       24 RETURN                           R0 0

PROTO_90:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["new"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          VAL R1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CALL                             R2 1 -1
       10 RETURN                           R2 -1

PROTO_91:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R3 R0 K0 ["responseBody"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_92:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Failed to get item parents: %*"]
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["pretty"]
        5 MOVE                             R5 R0
        6 CALL                             R4 1 1
        7 NAMECALL                         R2 R2 K2 ["format"]
        9 CALL                             R2 2 1
       10 LOADK                            R3 K3 ["WARN"]
       11 CALL                             R1 2 0
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R2 R0 K4 ["responseBody"]
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_93:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["CreateGetItemParentsRequest"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["Id"]
        6 GETUPVAL                         R5 1
        7 GETTABLEKS                       R5 R5 K2 ["Type"]
        9 GETUPVAL                         R6 2
       10 GETTABLEKS                       R6 R6 K3 ["ScopeType"]
       12 GETTABLEKS                       R6 R6 K4 ["User"]
       14 JUMPIFNOTEQ                      R5 R6 ; [+3]
       16 LOADK                            R4 K5 ["users"]
       17 JUMP                             ; [+19]
       18 GETUPVAL                         R6 2
       19 GETTABLEKS                       R6 R6 K3 ["ScopeType"]
       21 GETTABLEKS                       R6 R6 K6 ["Group"]
       23 JUMPIFNOTEQ                      R5 R6 ; [+3]
       25 LOADK                            R4 K7 ["groups"]
       26 JUMP                             ; [+10]
       27 GETUPVAL                         R6 2
       28 GETTABLEKS                       R6 R6 K3 ["ScopeType"]
       30 GETTABLEKS                       R6 R6 K8 ["Universe"]
       32 JUMPIFNOTEQ                      R5 R6 ; [+3]
       34 LOADK                            R4 K9 ["universes"]
       35 JUMP                             ; [+1]
       36 LOADK                            R4 K10 [""]
       37 GETUPVAL                         R5 3
       38 CALL                             R2 3 1
       39 NAMECALL                         R2 R2 K11 ["makeRequest"]
       41 CALL                             R2 1 1
       42 NEWCLOSURE                       R4 P0
       43 CAPTURE                          VAL R0
       44 CAPTURE                          UPVAL U4
       45 NAMECALL                         R2 R2 K12 ["andThen"]
       47 CALL                             R2 2 1
       48 NEWCLOSURE                       R4 P1
       49 CAPTURE                          UPVAL U5
       50 CAPTURE                          UPVAL U6
       51 CAPTURE                          VAL R1
       52 NAMECALL                         R2 R2 K13 ["catch"]
       54 CALL                             R2 2 0
       55 RETURN                           R0 0

PROTO_94:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R1
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 DUPTABLE                         R10 K1 [{"path"}]
        7 SETTABLEKS                       R7 R10 K0 ["path"]
        9 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       11 MOVE                             R9 R2
       12 GETIMPORT                        R8 K4 [table.insert]
       14 CALL                             R8 2 0
       15 FORGLOOP                         R3 2 ; [-10]
       17 DUPTABLE                         R3 K6 [{"items"}]
       18 SETTABLEKS                       R2 R3 K5 ["items"]
       20 GETUPVAL                         R4 0
       21 GETTABLEKS                       R4 R4 K7 ["new"]
       23 NEWCLOSURE                       R5 P0
       24 CAPTURE                          UPVAL U1
       25 CAPTURE                          VAL R0
       26 CAPTURE                          UPVAL U2
       27 CAPTURE                          VAL R3
       28 CAPTURE                          VAL R2
       29 CAPTURE                          UPVAL U3
       30 CAPTURE                          UPVAL U4
       31 CALL                             R4 1 -1
       32 RETURN                           R4 -1

PROTO_95:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["responseBody"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_96:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Failed to move items: %*"]
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["pretty"]
        5 MOVE                             R5 R0
        6 CALL                             R4 1 1
        7 NAMECALL                         R2 R2 K2 ["format"]
        9 CALL                             R2 2 1
       10 LOADK                            R3 K3 ["WARN"]
       11 CALL                             R1 2 0
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R2 R0 K4 ["responseBody"]
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_97:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["CreateMoveItemsRequest"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["Account"]
        6 GETTABLEKS                       R3 R3 K2 ["Id"]
        8 GETUPVAL                         R4 2
        9 GETUPVAL                         R5 3
       10 GETUPVAL                         R6 4
       11 CALL                             R2 4 1
       12 NAMECALL                         R2 R2 K3 ["makeRequest"]
       14 CALL                             R2 1 1
       15 NEWCLOSURE                       R4 P0
       16 CAPTURE                          VAL R0
       17 NAMECALL                         R2 R2 K4 ["andThen"]
       19 CALL                             R2 2 1
       20 NEWCLOSURE                       R4 P1
       21 CAPTURE                          UPVAL U5
       22 CAPTURE                          UPVAL U6
       23 CAPTURE                          VAL R1
       24 NAMECALL                         R2 R2 K5 ["catch"]
       26 CALL                             R2 2 0
       27 RETURN                           R0 0

PROTO_98:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["Paths"]
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 DUPTABLE                         R9 K2 [{"path"}]
        8 SETTABLEKS                       R6 R9 K1 ["path"]
       10 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       12 MOVE                             R8 R1
       13 GETIMPORT                        R7 K5 [table.insert]
       15 CALL                             R7 2 0
       16 FORGLOOP                         R2 2 ; [-10]
       18 DUPTABLE                         R2 K9 [{"originFolderId", "destinationFolderId", "items"}]
       19 GETTABLEKS                       R3 R0 K10 ["Origin"]
       21 SETTABLEKS                       R3 R2 K6 ["originFolderId"]
       23 GETTABLEKS                       R3 R0 K11 ["Destination"]
       25 SETTABLEKS                       R3 R2 K7 ["destinationFolderId"]
       27 SETTABLEKS                       R1 R2 K8 ["items"]
       29 NEWTABLE                         R3 1 0
       31 GETTABLEKS                       R4 R0 K12 ["PluginSessionId"]
       33 SETTABLEKS                       R4 R3 K13 ["rbx-inventory-session-id"]
       35 GETTABLEKS                       R5 R0 K14 ["Account"]
       37 GETTABLEKS                       R5 R5 K15 ["Type"]
       39 GETUPVAL                         R6 0
       40 GETTABLEKS                       R6 R6 K16 ["ScopeType"]
       42 GETTABLEKS                       R6 R6 K17 ["User"]
       44 JUMPIFNOTEQ                      R5 R6 ; [+3]
       46 LOADK                            R4 K18 ["users"]
       47 JUMP                             ; [+19]
       48 GETUPVAL                         R6 0
       49 GETTABLEKS                       R6 R6 K16 ["ScopeType"]
       51 GETTABLEKS                       R6 R6 K19 ["Group"]
       53 JUMPIFNOTEQ                      R5 R6 ; [+3]
       55 LOADK                            R4 K20 ["groups"]
       56 JUMP                             ; [+10]
       57 GETUPVAL                         R6 0
       58 GETTABLEKS                       R6 R6 K16 ["ScopeType"]
       60 GETTABLEKS                       R6 R6 K21 ["Universe"]
       62 JUMPIFNOTEQ                      R5 R6 ; [+3]
       64 LOADK                            R4 K22 ["universes"]
       65 JUMP                             ; [+1]
       66 LOADK                            R4 K23 [""]
       67 GETUPVAL                         R5 1
       68 GETTABLEKS                       R5 R5 K24 ["new"]
       70 NEWCLOSURE                       R6 P0
       71 CAPTURE                          UPVAL U2
       72 CAPTURE                          VAL R0
       73 CAPTURE                          VAL R4
       74 CAPTURE                          VAL R2
       75 CAPTURE                          VAL R3
       76 CAPTURE                          UPVAL U3
       77 CAPTURE                          UPVAL U4
       78 CALL                             R5 1 -1
       79 RETURN                           R5 -1

PROTO_99:
        0 GETTABLEKS                       R1 R0 K0 ["objectMeshSummary"]
        2 GETTABLEKS                       R2 R0 K1 ["instanceCounts"]
        4 GETTABLEKS                       R5 R0 K2 ["description"]
        6 FASTCALL1                        TYPE R5 ; [+2]
        7 GETIMPORT                        R4 K4 [type]
        9 CALL                             R4 1 1
       10 JUMPIFNOTEQKS                    R4 K5 ["string"] ; [+8]
       12 GETTABLEKS                       R4 R0 K2 ["description"]
       14 JUMPIFEQKS                       R4 K6 [""] ; [+4]
       16 GETTABLEKS                       R3 R0 K2 ["description"]
       18 JUMP                             ; [+1]
       19 LOADNIL                          R3
       20 DUPTABLE                         R4 K15 [{"TriangleCount", "VertexCount", "ScriptCount", "MeshPartCount", "AnimationCount", "AudioCount", "DecalCount", "ToolCount"}]
       21 MOVE                             R5 R1
       22 JUMPIFNOT                        R5 ; [+2]
       23 GETTABLEKS                       R5 R1 K16 ["triangles"]
       25 SETTABLEKS                       R5 R4 K7 ["TriangleCount"]
       27 MOVE                             R5 R1
       28 JUMPIFNOT                        R5 ; [+2]
       29 GETTABLEKS                       R5 R1 K17 ["vertices"]
       31 SETTABLEKS                       R5 R4 K8 ["VertexCount"]
       33 MOVE                             R5 R2
       34 JUMPIFNOT                        R5 ; [+2]
       35 GETTABLEKS                       R5 R2 K18 ["script"]
       37 SETTABLEKS                       R5 R4 K9 ["ScriptCount"]
       39 MOVE                             R5 R2
       40 JUMPIFNOT                        R5 ; [+2]
       41 GETTABLEKS                       R5 R2 K19 ["meshPart"]
       43 SETTABLEKS                       R5 R4 K10 ["MeshPartCount"]
       45 MOVE                             R5 R2
       46 JUMPIFNOT                        R5 ; [+2]
       47 GETTABLEKS                       R5 R2 K20 ["animation"]
       49 SETTABLEKS                       R5 R4 K11 ["AnimationCount"]
       51 MOVE                             R5 R2
       52 JUMPIFNOT                        R5 ; [+2]
       53 GETTABLEKS                       R5 R2 K21 ["audio"]
       55 SETTABLEKS                       R5 R4 K12 ["AudioCount"]
       57 MOVE                             R5 R2
       58 JUMPIFNOT                        R5 ; [+2]
       59 GETTABLEKS                       R5 R2 K22 ["decal"]
       61 SETTABLEKS                       R5 R4 K13 ["DecalCount"]
       63 MOVE                             R5 R2
       64 JUMPIFNOT                        R5 ; [+2]
       65 GETTABLEKS                       R5 R2 K23 ["tool"]
       67 SETTABLEKS                       R5 R4 K14 ["ToolCount"]
       69 DUPTABLE                         R5 K28 [{"Description", "HasScripts", "Duration", "Counts"}]
       70 SETTABLEKS                       R3 R5 K24 ["Description"]
       72 GETTABLEKS                       R6 R0 K29 ["hasScripts"]
       74 SETTABLEKS                       R6 R5 K25 ["HasScripts"]
       76 GETTABLEKS                       R6 R0 K30 ["durationSeconds"]
       78 SETTABLEKS                       R6 R5 K26 ["Duration"]
       80 SETTABLEKS                       R4 R5 K27 ["Counts"]
       82 RETURN                           R5 1

PROTO_100:
        0 GETTABLEKS                       R1 R0 K0 ["responseBody"]
        2 JUMPIFNOT                        R1 ; [+3]
        3 GETTABLEKS                       R2 R1 K1 ["asset"]
        5 JUMP                             ; [+1]
        6 LOADNIL                          R2
        7 JUMPIF                           R2 ; [+5]
        8 GETUPVAL                         R3 0
        9 NEWTABLE                         R4 0 0
       11 CALL                             R3 1 0
       12 RETURN                           R0 0
       13 GETUPVAL                         R3 0
       14 GETUPVAL                         R4 1
       15 MOVE                             R5 R2
       16 CALL                             R4 1 1
       17 CALL                             R3 1 0
       18 RETURN                           R0 0

PROTO_101:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["fetchToolboxTechnicalDetailsAsync failed: %*"]
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["pretty"]
        5 MOVE                             R5 R0
        6 CALL                             R4 1 1
        7 NAMECALL                         R2 R2 K2 ["format"]
        9 CALL                             R2 2 1
       10 LOADK                            R3 K3 ["WARN"]
       11 CALL                             R1 2 0
       12 GETUPVAL                         R1 2
       13 MOVE                             R2 R0
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_102:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["GetToolboxAssetRequest"]
        3 GETUPVAL                         R3 1
        4 CALL                             R2 1 1
        5 NAMECALL                         R2 R2 K1 ["makeRequest"]
        7 CALL                             R2 1 1
        8 NEWCLOSURE                       R4 P0
        9 CAPTURE                          VAL R0
       10 CAPTURE                          UPVAL U2
       11 NAMECALL                         R2 R2 K2 ["andThen"]
       13 CALL                             R2 2 1
       14 NEWCLOSURE                       R4 P1
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          UPVAL U4
       17 CAPTURE                          VAL R1
       18 NAMECALL                         R2 R2 K3 ["catch"]
       20 CALL                             R2 2 0
       21 RETURN                           R0 0

PROTO_103:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CALL                             R1 1 -1
       10 RETURN                           R1 -1

PROTO_104:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["name"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_105:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_106:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Type"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ScopeType"]
        6 GETTABLEKS                       R2 R2 K2 ["User"]
        8 JUMPIFNOTEQ                      R1 R2 ; [+19]
       10 GETUPVAL                         R2 2
       11 GETTABLEKS                       R2 R2 K3 ["GetNameFromUserIdAsync"]
       13 GETUPVAL                         R3 2
       14 GETUPVAL                         R4 0
       15 GETTABLEKS                       R4 R4 K4 ["Id"]
       17 FASTPCALL                        pcall 3 ; [+2]
       18 GETIMPORT                        R1 K6 [pcall]
       20 CALL                             R1 3 2
       21 MOVE                             R3 R0
       22 JUMPIFNOT                        R1 ; [+2]
       23 MOVE                             R4 R2
       24 JUMP                             ; [+1]
       25 LOADNIL                          R4
       26 CALL                             R3 1 0
       27 RETURN                           R0 0
       28 GETUPVAL                         R1 0
       29 GETTABLEKS                       R1 R1 K0 ["Type"]
       31 GETUPVAL                         R2 1
       32 GETTABLEKS                       R2 R2 K1 ["ScopeType"]
       34 GETTABLEKS                       R2 R2 K7 ["Group"]
       36 JUMPIFNOTEQ                      R1 R2 ; [+20]
       38 GETUPVAL                         R2 3
       39 GETTABLEKS                       R2 R2 K8 ["GetGroupInfoAsync"]
       41 GETUPVAL                         R3 3
       42 GETUPVAL                         R4 0
       43 GETTABLEKS                       R4 R4 K4 ["Id"]
       45 FASTPCALL                        pcall 3 ; [+2]
       46 GETIMPORT                        R1 K6 [pcall]
       48 CALL                             R1 3 2
       49 MOVE                             R3 R0
       50 JUMPIFNOT                        R1 ; [+3]
       51 GETTABLEKS                       R4 R2 K9 ["Name"]
       53 JUMP                             ; [+1]
       54 LOADNIL                          R4
       55 CALL                             R3 1 0
       56 RETURN                           R0 0
       57 GETUPVAL                         R1 0
       58 GETTABLEKS                       R1 R1 K0 ["Type"]
       60 GETUPVAL                         R2 1
       61 GETTABLEKS                       R2 R2 K1 ["ScopeType"]
       63 GETTABLEKS                       R2 R2 K10 ["Universe"]
       65 JUMPIFNOTEQ                      R1 R2 ; [+13]
       67 GETUPVAL                         R1 4
       68 GETTABLEKS                       R1 R1 K11 ["fetchUniverseInfoAsync"]
       70 GETUPVAL                         R2 0
       71 GETTABLEKS                       R2 R2 K4 ["Id"]
       73 NEWCLOSURE                       R3 P0
       74 CAPTURE                          VAL R0
       75 NEWCLOSURE                       R4 P1
       76 CAPTURE                          VAL R0
       77 CALL                             R1 3 0
       78 RETURN                           R0 0
       79 MOVE                             R1 R0
       80 LOADNIL                          R2
       81 CALL                             R1 1 0
       82 RETURN                           R0 0

PROTO_107:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CALL                             R1 1 -1
       10 RETURN                           R1 -1

PROTO_108:
        0 LOADB                            R2 0
        1 NEWTABLE                         R3 0 0
        3 NEWTABLE                         R4 0 0
        5 MOVE                             R5 R0
        6 LOADNIL                          R6
        7 LOADNIL                          R7
        8 FORGPREP                         R5
        9 GETTABLEKS                       R10 R9 K0 ["action"]
       11 GETTABLEKS                       R11 R9 K1 ["subjectType"]
       13 GETUPVAL                         R12 0
       14 GETTABLEKS                       R12 R12 K2 ["All"]
       16 JUMPIFNOTEQ                      R11 R12 ; [+8]
       18 GETUPVAL                         R11 1
       19 GETTABLEKS                       R11 R11 K3 ["Use"]
       21 JUMPIFNOTEQ                      R10 R11 ; [+3]
       23 LOADB                            R2 1
       24 JUMP                             ; [+61]
       25 GETUPVAL                         R12 2
       26 GETTABLEKS                       R13 R9 K1 ["subjectType"]
       28 GETTABLE                         R11 R12 R13
       29 GETTABLEKS                       R13 R9 K4 ["subjectId"]
       31 FASTCALL1                        TONUMBER R13 ; [+2]
       32 GETIMPORT                        R12 K6 [tonumber]
       34 CALL                             R12 1 1
       35 JUMPIFNOT                        R11 ; [+50]
       36 JUMPIFNOT                        R12 ; [+49]
       37 JUMPIFNOT                        R10 ; [+48]
       38 GETUPVAL                         R14 3
       39 GETTABLE                         R13 R14 R10
       40 JUMPIFNOT                        R13 ; [+45]
       41 GETUPVAL                         R13 4
       42 MOVE                             R14 R11
       43 MOVE                             R15 R12
       44 CALL                             R13 2 1
       45 GETTABLEKS                       R14 R1 K7 ["Uid"]
       47 JUMPIFEQ                         R13 R14 ; [+38]
       49 GETTABLE                         R14 R4 R13
       50 JUMPIFNOT                        R14 ; [+8]
       51 GETUPVAL                         R15 1
       52 GETTABLEKS                       R15 R15 K8 ["Edit"]
       54 JUMPIFNOTEQ                      R10 R15 ; [+31]
       56 SETTABLEKS                       R10 R14 K9 ["Action"]
       58 JUMP                             ; [+27]
       59 DUPTABLE                         R15 K11 [{"Scope", "Action"}]
       60 DUPTABLE                         R16 K15 [{"Id", "Name", "Type", "Uid"}]
       61 SETTABLEKS                       R12 R16 K12 ["Id"]
       63 FASTCALL1                        TOSTRING R12 ; [+3]
       64 MOVE                             R18 R12
       65 GETIMPORT                        R17 K17 [tostring]
       67 CALL                             R17 1 1
       68 SETTABLEKS                       R17 R16 K13 ["Name"]
       70 SETTABLEKS                       R11 R16 K14 ["Type"]
       72 SETTABLEKS                       R13 R16 K7 ["Uid"]
       74 SETTABLEKS                       R16 R15 K10 ["Scope"]
       76 SETTABLEKS                       R10 R15 K9 ["Action"]
       78 SETTABLE                         R15 R4 R13
       79 FASTCALL2                        TABLE_INSERT R3 R15 ; [+5]
       81 MOVE                             R17 R3
       82 MOVE                             R18 R15
       83 GETIMPORT                        R16 K20 [table.insert]
       85 CALL                             R16 2 0
       86 FORGLOOP                         R5 2 ; [-78]
       88 JUMPIFNOT                        R2 ; [+4]
       89 GETUPVAL                         R5 5
       90 GETTABLEKS                       R5 R5 K21 ["OpenUse"]
       92 JUMP                             ; [+11]
       93 LENGTH                           R6 R3
       94 LOADN                            R7 0
       95 JUMPIFNOTLT                      R7 R6 ; [+5]
       97 GETUPVAL                         R5 5
       98 GETTABLEKS                       R5 R5 K22 ["Shared"]
      100 JUMP                             ; [+3]
      101 GETUPVAL                         R5 5
      102 GETTABLEKS                       R5 R5 K23 ["Restricted"]
      104 DUPTABLE                         R6 K26 [{"Privacy", "SharedWith"}]
      105 SETTABLEKS                       R5 R6 K24 ["Privacy"]
      107 SETTABLEKS                       R3 R6 K25 ["SharedWith"]
      109 RETURN                           R6 1

PROTO_109:
        0 GETTABLEKS                       R1 R0 K0 ["Scope"]
        2 RETURN                           R1 1

PROTO_110:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLE                         R6 R0 R4
        5 JUMPIF                           R6 ; [+2]
        6 GETTABLEKS                       R6 R5 K0 ["Name"]
        8 SETTABLEKS                       R6 R5 K0 ["Name"]
       10 FORGLOOP                         R1 2 ; [-7]
       12 GETUPVAL                         R1 1
       13 GETUPVAL                         R2 2
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_111:
        0 GETTABLEKS                       R1 R0 K0 ["responseBody"]
        2 GETUPVAL                         R2 0
        3 JUMPIFNOT                        R1 ; [+3]
        4 GETTABLEKS                       R3 R1 K1 ["results"]
        6 JUMPIF                           R3 ; [+2]
        7 NEWTABLE                         R3 0 0
        9 GETUPVAL                         R4 1
       10 CALL                             R2 2 1
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K2 ["map"]
       14 GETTABLEKS                       R4 R2 K3 ["SharedWith"]
       16 DUPCLOSURE                       R5 K4 [PROTO_109]
       17 CALL                             R3 2 1
       18 GETUPVAL                         R4 3
       19 GETTABLEKS                       R4 R4 K5 ["all"]
       21 GETUPVAL                         R5 2
       22 GETTABLEKS                       R5 R5 K2 ["map"]
       24 MOVE                             R6 R3
       25 GETUPVAL                         R7 4
       26 CALL                             R5 2 -1
       27 CALL                             R4 -1 1
       28 NEWCLOSURE                       R6 P1
       29 CAPTURE                          VAL R3
       30 CAPTURE                          UPVAL U5
       31 CAPTURE                          VAL R2
       32 NAMECALL                         R4 R4 K6 ["andThen"]
       34 CALL                             R4 2 -1
       35 RETURN                           R4 -1

PROTO_112:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["fetchAssetPermissionsAsync failed: %*"]
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["pretty"]
        5 MOVE                             R5 R0
        6 CALL                             R4 1 1
        7 NAMECALL                         R2 R2 K2 ["format"]
        9 CALL                             R2 2 1
       10 LOADK                            R3 K3 ["WARN"]
       11 CALL                             R1 2 0
       12 GETUPVAL                         R1 2
       13 MOVE                             R2 R0
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_113:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["GetAssetPermissionsRequest"]
        3 NEWTABLE                         R3 0 1
        5 GETUPVAL                         R4 1
        6 SETLIST                          R3 R4 1 [1]
        8 CALL                             R2 1 1
        9 NAMECALL                         R2 R2 K1 ["makeRequest"]
       11 CALL                             R2 1 1
       12 NEWCLOSURE                       R4 P0
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 CAPTURE                          UPVAL U5
       17 CAPTURE                          UPVAL U6
       18 CAPTURE                          VAL R0
       19 NAMECALL                         R2 R2 K2 ["andThen"]
       21 CALL                             R2 2 1
       22 NEWCLOSURE                       R4 P1
       23 CAPTURE                          UPVAL U7
       24 CAPTURE                          UPVAL U4
       25 CAPTURE                          VAL R1
       26 NAMECALL                         R2 R2 K3 ["catch"]
       28 CALL                             R2 2 0
       29 RETURN                           R0 0

PROTO_114:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["new"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          VAL R1
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U0
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 CALL                             R2 1 -1
       13 RETURN                           R2 -1

PROTO_115:
        0 PREPVARARGS                      1
        1 LOADB                            R1 0
        2 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["AssetManagement"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Types"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Resources"]
       27 GETTABLEKS                       R4 R4 K11 ["Constants"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K6 ["Packages"]
       34 GETTABLEKS                       R5 R5 K12 ["Promise"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K6 ["Packages"]
       41 GETTABLEKS                       R6 R6 K13 ["Dash"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETIMPORT                        R7 K1 [script]
       48 GETTABLEKS                       R7 R7 K14 ["Parent"]
       50 GETTABLEKS                       R7 R7 K15 ["Urls"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K8 ["Src"]
       57 GETTABLEKS                       R8 R8 K16 ["Util"]
       59 GETTABLEKS                       R8 R8 K17 ["Services"]
       61 CALL                             R7 1 1
       62 GETTABLEKS                       R8 R7 K18 ["GetService"]
       64 LOADK                            R9 K19 ["ContentProvider"]
       65 CALL                             R8 1 1
       66 GETTABLEKS                       R9 R7 K18 ["GetService"]
       68 LOADK                            R10 K20 ["GroupService"]
       69 CALL                             R9 1 1
       70 GETTABLEKS                       R10 R7 K18 ["GetService"]
       72 LOADK                            R11 K21 ["Players"]
       73 CALL                             R10 1 1
       74 GETTABLEKS                       R11 R7 K18 ["GetService"]
       76 LOADK                            R12 K22 ["StudioService"]
       77 CALL                             R11 1 1
       78 GETTABLEKS                       R12 R7 K18 ["GetService"]
       80 LOADK                            R13 K23 ["UserService"]
       81 CALL                             R12 1 1
       82 GETIMPORT                        R13 K5 [require]
       84 GETTABLEKS                       R14 R0 K8 ["Src"]
       86 GETTABLEKS                       R14 R14 K16 ["Util"]
       88 GETTABLEKS                       R14 R14 K24 ["constructItemPath"]
       90 CALL                             R13 1 1
       91 GETIMPORT                        R14 K5 [require]
       93 GETTABLEKS                       R15 R0 K8 ["Src"]
       95 GETTABLEKS                       R15 R15 K16 ["Util"]
       97 GETTABLEKS                       R15 R15 K25 ["convertAssetTypeStringToEnum"]
       99 CALL                             R14 1 1
      100 GETIMPORT                        R15 K5 [require]
      102 GETTABLEKS                       R16 R0 K8 ["Src"]
      104 GETTABLEKS                       R16 R16 K16 ["Util"]
      106 GETTABLEKS                       R16 R16 K26 ["convertFolderResponseToItem"]
      108 CALL                             R15 1 1
      109 GETIMPORT                        R16 K5 [require]
      111 GETTABLEKS                       R17 R0 K8 ["Src"]
      113 GETTABLEKS                       R17 R17 K16 ["Util"]
      115 GETTABLEKS                       R17 R17 K27 ["convertInventoryFolderStatusStringToEnum"]
      117 CALL                             R16 1 1
      118 GETIMPORT                        R17 K5 [require]
      120 GETTABLEKS                       R18 R0 K8 ["Src"]
      122 GETTABLEKS                       R18 R18 K16 ["Util"]
      124 GETTABLEKS                       R18 R18 K28 ["createAssetGrantRequests"]
      126 CALL                             R17 1 1
      127 GETIMPORT                        R18 K5 [require]
      129 GETTABLEKS                       R19 R0 K8 ["Src"]
      131 GETTABLEKS                       R19 R19 K16 ["Util"]
      133 GETTABLEKS                       R19 R19 K29 ["createCheckAssetPermissionRequests"]
      135 CALL                             R18 1 1
      136 GETTABLEKS                       R19 R1 K30 ["Utils"]
      138 GETTABLEKS                       R19 R19 K31 ["createScopeUid"]
      140 GETIMPORT                        R20 K5 [require]
      142 GETTABLEKS                       R21 R0 K8 ["Src"]
      144 GETTABLEKS                       R21 R21 K16 ["Util"]
      146 GETTABLEKS                       R21 R21 K32 ["isAssetTypeComposite"]
      148 CALL                             R20 1 1
      149 GETIMPORT                        R21 K5 [require]
      151 GETTABLEKS                       R22 R0 K8 ["Src"]
      153 GETTABLEKS                       R22 R22 K16 ["Util"]
      155 GETTABLEKS                       R22 R22 K33 ["isAssetTypePackageCompat"]
      157 CALL                             R21 1 1
      158 GETIMPORT                        R22 K5 [require]
      160 GETTABLEKS                       R23 R0 K8 ["Src"]
      162 GETTABLEKS                       R23 R23 K34 ["Networking"]
      164 GETTABLEKS                       R23 R23 K35 ["isAssetOk"]
      166 CALL                             R22 1 1
      167 GETIMPORT                        R23 K5 [require]
      169 GETTABLEKS                       R24 R0 K8 ["Src"]
      171 GETTABLEKS                       R24 R24 K16 ["Util"]
      173 GETTABLEKS                       R24 R24 K36 ["logIfDebug"]
      175 CALL                             R23 1 1
      176 GETIMPORT                        R24 K5 [require]
      178 GETTABLEKS                       R25 R0 K8 ["Src"]
      180 GETTABLEKS                       R25 R25 K37 ["Flags"]
      182 GETTABLEKS                       R25 R25 K38 ["getFFlagAmrEnableTextDocuments"]
      184 CALL                             R24 1 1
      185 GETIMPORT                        R25 K5 [require]
      187 GETTABLEKS                       R26 R0 K8 ["Src"]
      189 GETTABLEKS                       R26 R26 K37 ["Flags"]
      191 GETTABLEKS                       R26 R26 K39 ["getFFlagAmrEnableVersioning"]
      193 CALL                             R25 1 1
      194 GETIMPORT                        R26 K5 [require]
      196 GETTABLEKS                       R27 R0 K8 ["Src"]
      198 GETTABLEKS                       R27 R27 K37 ["Flags"]
      200 GETTABLEKS                       R27 R27 K40 ["getFStringStudioDefaultNewTemplatePlaceId"]
      202 CALL                             R26 1 1
      203 GETTABLEKS                       R27 R1 K41 ["Enums"]
      205 GETTABLEKS                       R27 R27 K42 ["PermissionsAction"]
      207 GETTABLEKS                       R28 R1 K41 ["Enums"]
      209 GETTABLEKS                       R28 R28 K43 ["PermissionsSubject"]
      211 GETTABLEKS                       R29 R1 K41 ["Enums"]
      213 GETTABLEKS                       R29 R29 K44 ["AssetPrivacy"]
      215 GETIMPORT                        R30 K5 [require]
      217 GETTABLEKS                       R31 R0 K8 ["Src"]
      219 GETTABLEKS                       R31 R31 K37 ["Flags"]
      221 GETTABLEKS                       R31 R31 K45 ["getFFlagAmrEnableDraftStatus"]
      223 CALL                             R30 1 1
      224 GETIMPORT                        R31 K5 [require]
      226 GETTABLEKS                       R32 R0 K8 ["Src"]
      228 GETTABLEKS                       R32 R32 K37 ["Flags"]
      230 GETTABLEKS                       R32 R32 K46 ["getFFlagAmrEnablePublishOption"]
      232 CALL                             R31 1 1
      233 GETIMPORT                        R32 K5 [require]
      235 GETTABLEKS                       R33 R0 K8 ["Src"]
      237 GETTABLEKS                       R33 R33 K37 ["Flags"]
      239 GETTABLEKS                       R33 R33 K47 ["getFFlagAmrPublishDraftsOnShare"]
      241 CALL                             R32 1 1
      242 DUPCLOSURE                       R33 K48 [PROTO_0]
      243 CAPTURE                          VAL R24
      244 CAPTURE                          VAL R2
      245 CAPTURE                          VAL R25
      246 CAPTURE                          VAL R31
      247 CAPTURE                          VAL R32
      248 NEWTABLE                         R34 4 0
      250 GETTABLEKS                       R35 R28 K49 ["User"]
      252 GETTABLEKS                       R36 R2 K50 ["ScopeType"]
      254 GETTABLEKS                       R36 R36 K49 ["User"]
      256 SETTABLE                         R36 R34 R35
      257 GETTABLEKS                       R35 R28 K51 ["Group"]
      259 GETTABLEKS                       R36 R2 K50 ["ScopeType"]
      261 GETTABLEKS                       R36 R36 K51 ["Group"]
      263 SETTABLE                         R36 R34 R35
      264 GETTABLEKS                       R35 R28 K52 ["Universe"]
      266 GETTABLEKS                       R36 R2 K50 ["ScopeType"]
      268 GETTABLEKS                       R36 R36 K52 ["Universe"]
      270 SETTABLE                         R36 R34 R35
      271 NEWTABLE                         R35 2 0
      273 GETTABLEKS                       R36 R27 K53 ["Use"]
      275 LOADB                            R37 1
      276 SETTABLE                         R37 R35 R36
      277 GETTABLEKS                       R36 R27 K54 ["Edit"]
      279 LOADB                            R37 1
      280 SETTABLE                         R37 R35 R36
      281 NEWTABLE                         R36 64 0
      283 LOADN                            R37 0
      284 SETTABLEKS                       R37 R36 K55 ["_fetchTotalAssets"]
      286 DUPCLOSURE                       R37 K56 [PROTO_1]
      287 CAPTURE                          VAL R2
      288 DUPCLOSURE                       R38 K57 [PROTO_2]
      289 CAPTURE                          VAL R36
      290 SETTABLEKS                       R38 R36 K58 ["setupNewFetchSession"]
      292 DUPCLOSURE                       R38 K59 [PROTO_3]
      293 CAPTURE                          VAL R36
      294 DUPCLOSURE                       R39 K60 [PROTO_5]
      295 CAPTURE                          VAL R11
      296 CAPTURE                          VAL R12
      297 SETTABLEKS                       R39 R36 K61 ["fetchUsername"]
      299 DUPCLOSURE                       R39 K62 [PROTO_8]
      300 CAPTURE                          VAL R6
      301 SETTABLEKS                       R39 R36 K63 ["fetchUniverseInfoAsync"]
      303 DUPCLOSURE                       R39 K64 [PROTO_11]
      304 CAPTURE                          VAL R6
      305 CAPTURE                          VAL R2
      306 CAPTURE                          VAL R19
      307 SETTABLEKS                       R39 R36 K65 ["fetchGroupsAsync"]
      309 DUPCLOSURE                       R39 K66 [PROTO_12]
      310 SETTABLEKS                       R39 R36 K67 ["_delay"]
      312 DUPCLOSURE                       R39 K68 [PROTO_18]
      313 CAPTURE                          VAL R6
      314 CAPTURE                          VAL R2
      315 CAPTURE                          VAL R16
      316 CAPTURE                          VAL R3
      317 CAPTURE                          VAL R23
      318 CAPTURE                          VAL R36
      319 CAPTURE                          VAL R5
      320 CAPTURE                          VAL R4
      321 SETTABLEKS                       R39 R36 K69 ["fetchInventoryFolderReadyAsync"]
      323 DUPCLOSURE                       R39 K70 [PROTO_19]
      324 CAPTURE                          VAL R15
      325 CAPTURE                          VAL R36
      326 CAPTURE                          VAL R22
      327 CAPTURE                          VAL R23
      328 CAPTURE                          VAL R5
      329 CAPTURE                          VAL R2
      330 CAPTURE                          VAL R1
      331 CAPTURE                          VAL R14
      332 CAPTURE                          VAL R13
      333 CAPTURE                          VAL R24
      334 CAPTURE                          VAL R25
      335 CAPTURE                          VAL R31
      336 CAPTURE                          VAL R32
      337 CAPTURE                          VAL R30
      338 CAPTURE                          VAL R19
      339 SETTABLEKS                       R39 R36 K71 ["_convertResponseToItemsData"]
      341 DUPCLOSURE                       R39 K72 [PROTO_20]
      342 SETTABLEKS                       R39 R36 K73 ["_checkResponse"]
      344 DUPCLOSURE                       R39 K74 [PROTO_23]
      345 CAPTURE                          VAL R2
      346 CAPTURE                          VAL R6
      347 CAPTURE                          VAL R36
      348 CAPTURE                          VAL R23
      349 CAPTURE                          VAL R5
      350 SETTABLEKS                       R39 R36 K75 ["_fetchAssetsImplAsync"]
      352 DUPCLOSURE                       R39 K76 [PROTO_24]
      353 CAPTURE                          VAL R2
      354 CAPTURE                          VAL R19
      355 CAPTURE                          VAL R1
      356 CAPTURE                          VAL R13
      357 CAPTURE                          VAL R36
      358 SETTABLEKS                       R39 R36 K77 ["_parseFetchPlacesResponse"]
      360 DUPCLOSURE                       R39 K78 [PROTO_27]
      361 CAPTURE                          VAL R2
      362 CAPTURE                          VAL R6
      363 CAPTURE                          VAL R36
      364 SETTABLEKS                       R39 R36 K79 ["fetchPlacesAsync"]
      366 DUPCLOSURE                       R39 K80 [PROTO_28]
      367 CAPTURE                          VAL R2
      368 CAPTURE                          VAL R36
      369 SETTABLEKS                       R39 R36 K81 ["fetchAssetsAsync"]
      371 DUPCLOSURE                       R39 K82 [PROTO_31]
      372 CAPTURE                          VAL R6
      373 CAPTURE                          VAL R36
      374 CAPTURE                          VAL R5
      375 SETTABLEKS                       R39 R36 K83 ["_searchAssetsImplAsync"]
      377 DUPCLOSURE                       R39 K84 [PROTO_32]
      378 CAPTURE                          VAL R36
      379 SETTABLEKS                       R39 R36 K85 ["searchAssetsAsync"]
      381 DUPCLOSURE                       R39 K86 [PROTO_35]
      382 CAPTURE                          VAL R17
      383 CAPTURE                          VAL R6
      384 CAPTURE                          VAL R28
      385 CAPTURE                          VAL R27
      386 CAPTURE                          VAL R23
      387 CAPTURE                          VAL R5
      388 SETTABLEKS                       R39 R36 K87 ["grantAssetsPermissionsAsync"]
      390 DUPCLOSURE                       R39 K88 [PROTO_38]
      391 CAPTURE                          VAL R18
      392 CAPTURE                          VAL R6
      393 CAPTURE                          VAL R23
      394 SETTABLEKS                       R39 R36 K89 ["checkAssetsPermissionsAsync"]
      396 DUPCLOSURE                       R39 K90 [PROTO_39]
      397 CAPTURE                          VAL R2
      398 CAPTURE                          VAL R23
      399 SETTABLEKS                       R39 R36 K91 ["getThumbnailUriForScope"]
      401 DUPCLOSURE                       R39 K92 [PROTO_41]
      402 CAPTURE                          VAL R36
      403 CAPTURE                          VAL R8
      404 CAPTURE                          VAL R23
      405 SETTABLEKS                       R39 R36 K93 ["getThumbnailForScopeAsync"]
      407 DUPCLOSURE                       R39 K94 [PROTO_42]
      408 CAPTURE                          VAL R2
      409 SETTABLEKS                       R39 R36 K95 ["getThumbnailForItem"]
      411 DUPCLOSURE                       R39 K96 [PROTO_43]
      412 SETTABLEKS                       R39 R36 K97 ["getFontFamilyThumbnail"]
      414 DUPCLOSURE                       R39 K98 [PROTO_46]
      415 CAPTURE                          VAL R36
      416 CAPTURE                          VAL R8
      417 CAPTURE                          VAL R23
      418 SETTABLEKS                       R39 R36 K99 ["getThumbnailForItemAsync"]
      420 DUPCLOSURE                       R39 K100 [PROTO_49]
      421 CAPTURE                          VAL R6
      422 SETTABLEKS                       R39 R36 K101 ["fetchPluginInfoAsync"]
      424 DUPCLOSURE                       R39 K102 [PROTO_52]
      425 CAPTURE                          VAL R6
      426 CAPTURE                          VAL R23
      427 CAPTURE                          VAL R5
      428 SETTABLEKS                       R39 R36 K103 ["_fetchAssetDependenciesAsync"]
      430 DUPCLOSURE                       R39 K104 [PROTO_55]
      431 CAPTURE                          VAL R6
      432 CAPTURE                          VAL R23
      433 CAPTURE                          VAL R5
      434 SETTABLEKS                       R39 R36 K105 ["_fetchIsPackageAsync"]
      436 DUPCLOSURE                       R39 K106 [PROTO_60]
      437 CAPTURE                          VAL R6
      438 CAPTURE                          VAL R10
      439 CAPTURE                          VAL R9
      440 CAPTURE                          VAL R14
      441 CAPTURE                          VAL R2
      442 CAPTURE                          VAL R19
      443 CAPTURE                          VAL R24
      444 CAPTURE                          VAL R25
      445 CAPTURE                          VAL R31
      446 CAPTURE                          VAL R32
      447 CAPTURE                          VAL R30
      448 CAPTURE                          VAL R1
      449 CAPTURE                          VAL R13
      450 CAPTURE                          VAL R20
      451 CAPTURE                          VAL R36
      452 CAPTURE                          VAL R21
      453 CAPTURE                          VAL R23
      454 CAPTURE                          VAL R5
      455 SETTABLEKS                       R39 R36 K107 ["fetchAssetInfoAsync"]
      457 DUPCLOSURE                       R39 K108 [PROTO_62]
      458 CAPTURE                          VAL R2
      459 CAPTURE                          VAL R6
      460 CAPTURE                          VAL R36
      461 SETTABLEKS                       R39 R36 K109 ["fetchFoldersAsync"]
      463 DUPCLOSURE                       R39 K110 [PROTO_66]
      464 CAPTURE                          VAL R2
      465 CAPTURE                          VAL R4
      466 CAPTURE                          VAL R6
      467 CAPTURE                          VAL R15
      468 CAPTURE                          VAL R23
      469 CAPTURE                          VAL R5
      470 SETTABLEKS                       R39 R36 K111 ["createFolderAsync"]
      472 DUPCLOSURE                       R39 K112 [PROTO_70]
      473 CAPTURE                          VAL R4
      474 CAPTURE                          VAL R6
      475 CAPTURE                          VAL R23
      476 CAPTURE                          VAL R5
      477 SETTABLEKS                       R39 R36 K113 ["deleteFolderAsync"]
      479 DUPCLOSURE                       R39 K114 [PROTO_74]
      480 CAPTURE                          VAL R4
      481 CAPTURE                          VAL R6
      482 CAPTURE                          VAL R23
      483 CAPTURE                          VAL R5
      484 SETTABLEKS                       R39 R36 K115 ["updateFolderMetadataAsync"]
      486 DUPCLOSURE                       R39 K116 [PROTO_78]
      487 CAPTURE                          VAL R4
      488 CAPTURE                          VAL R6
      489 CAPTURE                          VAL R23
      490 CAPTURE                          VAL R5
      491 SETTABLEKS                       R39 R36 K117 ["getFolderMetadataAsync"]
      493 DUPCLOSURE                       R39 K118 [PROTO_82]
      494 CAPTURE                          VAL R26
      495 CAPTURE                          VAL R4
      496 CAPTURE                          VAL R6
      497 CAPTURE                          VAL R23
      498 CAPTURE                          VAL R5
      499 SETTABLEKS                       R39 R36 K119 ["createPlaceAsync"]
      501 DUPCLOSURE                       R39 K120 [PROTO_86]
      502 CAPTURE                          VAL R4
      503 CAPTURE                          VAL R6
      504 CAPTURE                          VAL R23
      505 CAPTURE                          VAL R5
      506 SETTABLEKS                       R39 R36 K121 ["removePlaceAsync"]
      508 DUPCLOSURE                       R39 K122 [PROTO_90]
      509 CAPTURE                          VAL R4
      510 CAPTURE                          VAL R6
      511 CAPTURE                          VAL R23
      512 CAPTURE                          VAL R5
      513 SETTABLEKS                       R39 R36 K123 ["renamePlaceAsync"]
      515 DUPCLOSURE                       R39 K124 [PROTO_94]
      516 CAPTURE                          VAL R4
      517 CAPTURE                          VAL R6
      518 CAPTURE                          VAL R2
      519 CAPTURE                          VAL R23
      520 CAPTURE                          VAL R5
      521 SETTABLEKS                       R39 R36 K125 ["getItemParentsAsync"]
      523 DUPCLOSURE                       R39 K126 [PROTO_98]
      524 CAPTURE                          VAL R2
      525 CAPTURE                          VAL R4
      526 CAPTURE                          VAL R6
      527 CAPTURE                          VAL R23
      528 CAPTURE                          VAL R5
      529 SETTABLEKS                       R39 R36 K127 ["moveItemsAsync"]
      531 DUPCLOSURE                       R39 K128 [PROTO_99]
      532 DUPCLOSURE                       R40 K129 [PROTO_103]
      533 CAPTURE                          VAL R4
      534 CAPTURE                          VAL R6
      535 CAPTURE                          VAL R39
      536 CAPTURE                          VAL R23
      537 CAPTURE                          VAL R5
      538 SETTABLEKS                       R40 R36 K130 ["fetchToolboxTechnicalDetailsAsync"]
      540 DUPCLOSURE                       R40 K131 [PROTO_107]
      541 CAPTURE                          VAL R4
      542 CAPTURE                          VAL R2
      543 CAPTURE                          VAL R10
      544 CAPTURE                          VAL R9
      545 CAPTURE                          VAL R36
      546 DUPCLOSURE                       R41 K132 [PROTO_108]
      547 CAPTURE                          VAL R28
      548 CAPTURE                          VAL R27
      549 CAPTURE                          VAL R34
      550 CAPTURE                          VAL R35
      551 CAPTURE                          VAL R19
      552 CAPTURE                          VAL R29
      553 DUPCLOSURE                       R42 K133 [PROTO_114]
      554 CAPTURE                          VAL R4
      555 CAPTURE                          VAL R6
      556 CAPTURE                          VAL R41
      557 CAPTURE                          VAL R5
      558 CAPTURE                          VAL R40
      559 CAPTURE                          VAL R23
      560 SETTABLEKS                       R42 R36 K134 ["fetchAssetPermissionsAsync"]
      562 DUPCLOSURE                       R42 K135 [PROTO_115]
      563 SETTABLEKS                       R42 R36 K136 ["resume"]
      565 RETURN                           R36 1
