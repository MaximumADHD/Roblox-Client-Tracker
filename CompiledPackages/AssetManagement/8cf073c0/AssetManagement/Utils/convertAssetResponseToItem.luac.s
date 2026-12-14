PROTO_0:
        0 GETTABLEKS                       R3 R0 K0 ["assetItem"]
        2 JUMPIF                           R3 ; [+2]
        3 LOADNIL                          R4
        4 RETURN                           R4 1
        5 GETTABLEKS                       R4 R3 K1 ["asset"]
        7 JUMPIFNOT                        R4 ; [+14]
        8 GETTABLEKS                       R5 R4 K2 ["creationContext"]
       10 JUMPIFNOT                        R5 ; [+11]
       11 GETTABLEKS                       R5 R4 K2 ["creationContext"]
       13 GETTABLEKS                       R5 R5 K3 ["creator"]
       15 JUMPIFNOT                        R5 ; [+6]
       16 GETTABLEKS                       R5 R4 K4 ["createTime"]
       18 JUMPIFNOT                        R5 ; [+3]
       19 GETTABLEKS                       R5 R4 K5 ["updateTime"]
       21 JUMPIF                           R5 ; [+2]
       22 LOADNIL                          R5
       23 RETURN                           R5 1
       24 GETUPVAL                         R5 0
       25 GETTABLEKS                       R6 R4 K6 ["assetType"]
       27 CALL                             R5 1 1
       28 JUMPIF                           R5 ; [+2]
       29 LOADNIL                          R6
       30 RETURN                           R6 1
       31 GETTABLEKS                       R6 R4 K2 ["creationContext"]
       33 GETTABLEKS                       R6 R6 K3 ["creator"]
       35 GETTABLEKS                       R7 R6 K7 ["userId"]
       37 JUMPIF                           R7 ; [+2]
       38 GETTABLEKS                       R7 R6 K8 ["groupId"]
       40 JUMPIF                           R7 ; [+2]
       41 LOADNIL                          R8
       42 RETURN                           R8 1
       43 GETTABLEKS                       R9 R6 K7 ["userId"]
       45 JUMPIFNOT                        R9 ; [+6]
       46 GETUPVAL                         R8 1
       47 GETTABLEKS                       R8 R8 K9 ["ScopeType"]
       49 GETTABLEKS                       R8 R8 K10 ["User"]
       51 JUMP                             ; [+5]
       52 GETUPVAL                         R8 1
       53 GETTABLEKS                       R8 R8 K9 ["ScopeType"]
       55 GETTABLEKS                       R8 R8 K11 ["Group"]
       57 GETTABLEKS                       R9 R3 K12 ["sources"]
       59 JUMPIFNOT                        R9 ; [+3]
       60 GETTABLEKS                       R10 R3 K12 ["sources"]
       62 GETTABLEN                        R9 R10 1
       63 GETUPVAL                         R10 2
       64 GETTABLEKS                       R10 R10 K13 ["convertScopeTypeToAccountType"]
       66 GETTABLEKS                       R11 R1 K14 ["Type"]
       68 CALL                             R10 1 1
       69 DUPTABLE                         R11 K29 [{"Path", "AssetId", "AssetType", "DisplayName", "VersionNumber", "Created", "Modified", "ModerationStatus", "DraftStatus", "Creator", "Source", "Archived", "IsPackage", "SearchRank"}]
       70 GETTABLEKS                       R13 R0 K30 ["path"]
       72 JUMPIFNOT                        R13 ; [+7]
       73 GETTABLEKS                       R13 R0 K30 ["path"]
       75 JUMPIFEQKS                       R13 K31 [""] ; [+4]
       77 GETTABLEKS                       R12 R0 K30 ["path"]
       79 JUMP                             ; [+9]
       80 LOADK                            R12 K32 ["%*/%*/creator-inventory-items/asset-%*"]
       81 MOVE                             R14 R10
       82 GETTABLEKS                       R15 R1 K33 ["Id"]
       84 GETTABLEKS                       R16 R4 K34 ["assetId"]
       86 NAMECALL                         R12 R12 K35 ["format"]
       88 CALL                             R12 4 1
       89 SETTABLEKS                       R12 R11 K15 ["Path"]
       91 GETTABLEKS                       R12 R4 K34 ["assetId"]
       93 SETTABLEKS                       R12 R11 K16 ["AssetId"]
       95 SETTABLEKS                       R5 R11 K17 ["AssetType"]
       97 GETTABLEKS                       R12 R4 K36 ["displayName"]
       99 SETTABLEKS                       R12 R11 K18 ["DisplayName"]
      101 GETTABLEKS                       R13 R4 K37 ["revisionId"]
      103 FASTCALL1                        TONUMBER R13 ; [+2]
      104 GETIMPORT                        R12 K39 [tonumber]
      106 CALL                             R12 1 1
      107 SETTABLEKS                       R12 R11 K19 ["VersionNumber"]
      109 GETUPVAL                         R12 3
      110 GETTABLEKS                       R13 R4 K4 ["createTime"]
      112 CALL                             R12 1 1
      113 SETTABLEKS                       R12 R11 K20 ["Created"]
      115 GETUPVAL                         R12 3
      116 GETTABLEKS                       R13 R4 K5 ["updateTime"]
      118 CALL                             R12 1 1
      119 SETTABLEKS                       R12 R11 K21 ["Modified"]
      121 GETTABLEKS                       R13 R4 K40 ["moderationResult"]
      123 JUMPIFNOT                        R13 ; [+5]
      124 GETTABLEKS                       R12 R4 K40 ["moderationResult"]
      126 GETTABLEKS                       R12 R12 K41 ["moderationState"]
      128 JUMP                             ; [+5]
      129 GETUPVAL                         R12 1
      130 GETTABLEKS                       R12 R12 K22 ["ModerationStatus"]
      132 GETTABLEKS                       R12 R12 K42 ["Placeholder"]
      134 SETTABLEKS                       R12 R11 K22 ["ModerationStatus"]
      136 GETUPVAL                         R13 4
      137 CALL                             R13 0 1
      138 JUMPIFNOT                        R13 ; [+3]
      139 GETTABLEKS                       R12 R4 K43 ["versionStatus"]
      141 JUMP                             ; [+1]
      142 LOADNIL                          R12
      143 SETTABLEKS                       R12 R11 K23 ["DraftStatus"]
      145 DUPTABLE                         R12 K46 [{"Id", "Name", "Type", "Uid"}]
      146 SETTABLEKS                       R7 R12 K33 ["Id"]
      148 GETTABLEKS                       R13 R6 K47 ["name"]
      150 JUMPIF                           R13 ; [+5]
      151 FASTCALL1                        TOSTRING R7 ; [+3]
      152 MOVE                             R14 R7
      153 GETIMPORT                        R13 K49 [tostring]
      155 CALL                             R13 1 1
      156 SETTABLEKS                       R13 R12 K44 ["Name"]
      158 SETTABLEKS                       R8 R12 K14 ["Type"]
      160 GETUPVAL                         R13 5
      161 MOVE                             R14 R8
      162 MOVE                             R15 R7
      163 CALL                             R13 2 1
      164 SETTABLEKS                       R13 R12 K45 ["Uid"]
      166 SETTABLEKS                       R12 R11 K24 ["Creator"]
      168 JUMPIF                           R9 ; [+6]
      169 GETUPVAL                         R12 1
      170 GETTABLEKS                       R12 R12 K50 ["ItemSource"]
      172 GETTABLEKS                       R12 R12 K51 ["Unknown"]
      174 JUMP                             ; [+32]
      175 GETTABLEKS                       R13 R9 K52 ["createdDetails"]
      177 JUMPIFNOT                        R13 ; [+6]
      178 GETUPVAL                         R12 1
      179 GETTABLEKS                       R12 R12 K50 ["ItemSource"]
      181 GETTABLEKS                       R12 R12 K53 ["Uploaded"]
      183 JUMP                             ; [+23]
      184 GETTABLEKS                       R13 R9 K54 ["purchasedDetails"]
      186 JUMPIFNOT                        R13 ; [+6]
      187 GETUPVAL                         R12 1
      188 GETTABLEKS                       R12 R12 K50 ["ItemSource"]
      190 GETTABLEKS                       R12 R12 K55 ["CreatorStore"]
      192 JUMP                             ; [+14]
      193 GETTABLEKS                       R13 R9 K56 ["sharedDetails"]
      195 JUMPIFNOT                        R13 ; [+6]
      196 GETUPVAL                         R12 1
      197 GETTABLEKS                       R12 R12 K50 ["ItemSource"]
      199 GETTABLEKS                       R12 R12 K57 ["SharedWithMe"]
      201 JUMP                             ; [+5]
      202 GETUPVAL                         R12 1
      203 GETTABLEKS                       R12 R12 K50 ["ItemSource"]
      205 GETTABLEKS                       R12 R12 K51 ["Unknown"]
      207 SETTABLEKS                       R12 R11 K25 ["Source"]
      209 GETTABLEKS                       R13 R4 K58 ["state"]
      211 JUMPIFEQKS                       R13 K26 ["Archived"] ; [+2]
      213 LOADB                            R12 0 +1
      214 LOADB                            R12 1
      215 SETTABLEKS                       R12 R11 K26 ["Archived"]
      217 GETTABLEKS                       R12 R3 K59 ["isPackage"]
      219 SETTABLEKS                       R12 R11 K27 ["IsPackage"]
      221 SETTABLEKS                       R2 R11 K28 ["SearchRank"]
      223 RETURN                           R11 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManagement"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Enums"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["Networking"]
       16 GETTABLEKS                       R3 R3 K8 ["Types"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K7 ["Networking"]
       23 GETTABLEKS                       R4 R4 K9 ["Shared"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K8 ["Types"]
       30 CALL                             R4 1 1
       31 GETIMPORT                        R5 K5 [require]
       33 GETTABLEKS                       R6 R0 K10 ["Utils"]
       35 GETTABLEKS                       R6 R6 K11 ["convertAssetTypeStringToEnum"]
       37 CALL                             R5 1 1
       38 GETIMPORT                        R6 K5 [require]
       40 GETTABLEKS                       R7 R0 K10 ["Utils"]
       42 GETTABLEKS                       R7 R7 K12 ["createScopeUid"]
       44 CALL                             R6 1 1
       45 GETIMPORT                        R7 K5 [require]
       47 GETTABLEKS                       R8 R0 K10 ["Utils"]
       49 GETTABLEKS                       R8 R8 K13 ["parseIsoToUnixMillis"]
       51 CALL                             R7 1 1
       52 GETIMPORT                        R8 K5 [require]
       54 GETTABLEKS                       R9 R0 K14 ["Flags"]
       56 GETTABLEKS                       R9 R9 K15 ["getFFlagAmrEnableDraftStatus"]
       58 CALL                             R8 1 1
       59 DUPCLOSURE                       R9 K16 [PROTO_0]
       60 CAPTURE                          VAL R5
       61 CAPTURE                          VAL R1
       62 CAPTURE                          VAL R3
       63 CAPTURE                          VAL R7
       64 CAPTURE                          VAL R8
       65 CAPTURE                          VAL R6
       66 RETURN                           R9 1
