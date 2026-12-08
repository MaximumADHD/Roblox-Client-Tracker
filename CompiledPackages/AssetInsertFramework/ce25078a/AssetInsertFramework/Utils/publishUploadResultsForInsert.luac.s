PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["AssetAccessController"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["ShareAccessToAssetsAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_2:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADB                            R2 1
        3 RETURN                           R2 1
        4 LOADK                            R4 K0 ["GameId"]
        5 NAMECALL                         R2 R0 K1 ["GetItem"]
        7 CALL                             R2 2 1
        8 JUMPIF                           R2 ; [+4]
        9 GETIMPORT                        R2 K3 [game]
       11 GETTABLEKS                       R2 R2 K0 ["GameId"]
       13 JUMPIFNOTEQKN                    R2 K4 [0] ; [+3]
       15 LOADB                            R2 1
       16 RETURN                           R2 1
       17 NEWTABLE                         R2 0 0
       19 NEWTABLE                         R3 0 0
       21 NEWTABLE                         R4 0 0
       23 GETUPVAL                         R5 0
       24 CALL                             R5 0 1
       25 JUMPIFNOT                        R5 ; [+84]
       26 GETTABLEKS                       R5 R1 K5 ["UploadedAssets"]
       28 JUMPIFEQKNIL                     R5 ; [+81]
       30 GETTABLEKS                       R5 R1 K5 ["UploadedAssets"]
       32 LOADNIL                          R6
       33 LOADNIL                          R7
       34 FORGPREP                         R5
       35 GETTABLEKS                       R10 R9 K6 ["AssetId"]
       37 FASTCALL1                        TYPE R10 ; [+3]
       38 MOVE                             R12 R10
       39 GETIMPORT                        R11 K8 [type]
       41 CALL                             R11 1 1
       42 JUMPIFNOTEQKS                    R11 K9 ["number"] ; [+64]
       44 GETTABLEKS                       R12 R9 K10 ["CreatorType"]
       46 JUMPIFNOT                        R12 ; [+20]
       47 GETTABLEKS                       R13 R9 K11 ["CreatorId"]
       49 FASTCALL1                        TYPE R13 ; [+2]
       50 GETIMPORT                        R12 K8 [type]
       52 CALL                             R12 1 1
       53 JUMPIFNOTEQKS                    R12 K9 ["number"] ; [+13]
       55 DUPTABLE                         R11 K14 [{"Type", "Id"}]
       56 GETTABLEKS                       R12 R9 K10 ["CreatorType"]
       58 GETTABLEKS                       R12 R12 K15 ["Name"]
       60 SETTABLEKS                       R12 R11 K12 ["Type"]
       62 GETTABLEKS                       R12 R9 K11 ["CreatorId"]
       64 SETTABLEKS                       R12 R11 K13 ["Id"]
       66 JUMP                             ; [+1]
       67 LOADNIL                          R11
       68 GETTABLEKS                       R13 R9 K16 ["IsPublished"]
       70 JUMPIFNOTEQKB                    R13 TRUE ; [+7]
       72 GETUPVAL                         R12 1
       73 GETTABLEKS                       R12 R12 K17 ["DraftStatus"]
       75 GETTABLEKS                       R12 R12 K18 ["Published"]
       77 JUMP                             ; [+11]
       78 GETTABLEKS                       R13 R9 K16 ["IsPublished"]
       80 JUMPIFNOTEQKB                    R13 FALSE ; [+7]
       82 GETUPVAL                         R12 1
       83 GETTABLEKS                       R12 R12 K17 ["DraftStatus"]
       85 GETTABLEKS                       R12 R12 K19 ["Draft"]
       87 JUMP                             ; [+1]
       88 LOADNIL                          R12
       89 FASTCALL2                        TABLE_INSERT R2 R10 ; [+5]
       91 MOVE                             R14 R2
       92 MOVE                             R15 R10
       93 GETIMPORT                        R13 K22 [table.insert]
       95 CALL                             R13 2 0
       96 LENGTH                           R13 R2
       97 DUPTABLE                         R14 K25 [{"Creator", "DraftStatus", "VersionNumber"}]
       98 SETTABLEKS                       R11 R14 K23 ["Creator"]
      100 SETTABLEKS                       R12 R14 K17 ["DraftStatus"]
      102 GETTABLEKS                       R15 R9 K24 ["VersionNumber"]
      104 SETTABLEKS                       R15 R14 K24 ["VersionNumber"]
      106 SETTABLE                         R14 R3 R13
      107 FORGLOOP                         R5 2 ; [-73]
      109 JUMP                             ; [+93]
      110 GETTABLEKS                       R5 R1 K26 ["AssetIds"]
      112 JUMPIF                           R5 ; [+2]
      113 NEWTABLE                         R5 0 0
      115 LOADNIL                          R6
      116 LOADNIL                          R7
      117 FORGPREP                         R5
      118 FASTCALL1                        TYPE R9 ; [+3]
      119 MOVE                             R11 R9
      120 GETIMPORT                        R10 K8 [type]
      122 CALL                             R10 1 1
      123 JUMPIFNOTEQKS                    R10 K9 ["number"] ; [+77]
      125 GETTABLE                         R10 R4 R9
      126 JUMPIF                           R10 ; [+74]
      127 LOADB                            R10 1
      128 SETTABLE                         R10 R4 R9
      129 FASTCALL2                        TABLE_INSERT R2 R9 ; [+5]
      131 MOVE                             R11 R2
      132 MOVE                             R12 R9
      133 GETIMPORT                        R10 K22 [table.insert]
      135 CALL                             R10 2 0
      136 GETTABLEKS                       R11 R1 K27 ["AssetCreatorTypes"]
      138 JUMPIFNOT                        R11 ; [+4]
      139 GETTABLEKS                       R11 R1 K27 ["AssetCreatorTypes"]
      141 GETTABLE                         R10 R11 R8
      142 JUMP                             ; [+1]
      143 LOADNIL                          R10
      144 GETTABLEKS                       R12 R1 K28 ["AssetCreatorIds"]
      146 JUMPIFNOT                        R12 ; [+4]
      147 GETTABLEKS                       R12 R1 K28 ["AssetCreatorIds"]
      149 GETTABLE                         R11 R12 R8
      150 JUMP                             ; [+1]
      151 LOADNIL                          R11
      152 GETTABLEKS                       R13 R1 K29 ["AssetPublishedStates"]
      154 JUMPIFNOT                        R13 ; [+4]
      155 GETTABLEKS                       R13 R1 K29 ["AssetPublishedStates"]
      157 GETTABLE                         R12 R13 R8
      158 JUMP                             ; [+1]
      159 LOADNIL                          R12
      160 LENGTH                           R13 R2
      161 DUPTABLE                         R14 K30 [{"Creator", "DraftStatus"}]
      162 JUMPIFNOT                        R10 ; [+15]
      163 FASTCALL1                        TYPE R11 ; [+3]
      164 MOVE                             R17 R11
      165 GETIMPORT                        R16 K8 [type]
      167 CALL                             R16 1 1
      168 JUMPIFNOTEQKS                    R16 K9 ["number"] ; [+9]
      170 DUPTABLE                         R15 K14 [{"Type", "Id"}]
      171 GETTABLEKS                       R16 R10 K15 ["Name"]
      173 SETTABLEKS                       R16 R15 K12 ["Type"]
      175 SETTABLEKS                       R11 R15 K13 ["Id"]
      177 JUMP                             ; [+1]
      178 LOADNIL                          R15
      179 SETTABLEKS                       R15 R14 K23 ["Creator"]
      181 JUMPIFNOTEQKB                    R12 TRUE ; [+7]
      183 GETUPVAL                         R15 1
      184 GETTABLEKS                       R15 R15 K17 ["DraftStatus"]
      186 GETTABLEKS                       R15 R15 K18 ["Published"]
      188 JUMP                             ; [+9]
      189 JUMPIFNOTEQKB                    R12 FALSE ; [+7]
      191 GETUPVAL                         R15 1
      192 GETTABLEKS                       R15 R15 K17 ["DraftStatus"]
      194 GETTABLEKS                       R15 R15 K19 ["Draft"]
      196 JUMP                             ; [+1]
      197 LOADNIL                          R15
      198 SETTABLEKS                       R15 R14 K17 ["DraftStatus"]
      200 SETTABLE                         R14 R3 R13
      201 FORGLOOP                         R5 2 ; [-84]
      203 LENGTH                           R5 R2
      204 JUMPIFNOTEQKN                    R5 K4 [0] ; [+3]
      206 LOADB                            R5 1
      207 RETURN                           R5 1
      208 NEWCLOSURE                       R6 P0
      209 CAPTURE                          VAL R0
      210 FASTPCALL                        pcall 1 ; [+2]
      211 GETIMPORT                        R5 K32 [pcall]
      213 CALL                             R5 1 2
      214 JUMPIFNOT                        R5 ; [+2]
      215 JUMPIFNOTEQKNIL                  R6 ; [+3]
      217 LOADB                            R7 1
      218 RETURN                           R7 1
      219 GETUPVAL                         R7 2
      220 MOVE                             R8 R6
      221 MOVE                             R9 R2
      222 GETIMPORT                        R10 K3 [game]
      224 GETTABLEKS                       R10 R10 K10 ["CreatorType"]
      226 GETIMPORT                        R11 K3 [game]
      228 GETTABLEKS                       R11 R11 K11 ["CreatorId"]
      230 MOVE                             R12 R3
      231 CALL                             R7 5 1
      232 GETIMPORT                        R8 K34 [next]
      234 MOVE                             R9 R7
      235 CALL                             R8 1 1
      236 JUMPIFEQKNIL                     R8 ; [+7]
      238 GETIMPORT                        R8 K36 [warn]
      240 LOADK                            R9 K37 ["Some imported assets could not be published and will not be inserted"]
      241 CALL                             R8 1 0
      242 LOADB                            R8 0
      243 RETURN                           R8 1
      244 NEWCLOSURE                       R9 P1
      245 CAPTURE                          VAL R6
      246 CAPTURE                          VAL R2
      247 FASTPCALL                        pcall 1 ; [+2]
      248 GETIMPORT                        R8 K32 [pcall]
      250 CALL                             R8 1 2
      251 JUMPIFNOT                        R8 ; [+7]
      252 FASTCALL1                        TYPE R9 ; [+3]
      253 MOVE                             R11 R9
      254 GETIMPORT                        R10 K8 [type]
      256 CALL                             R10 1 1
      257 JUMPIFEQKS                       R10 K20 ["table"] ; [+11]
      259 GETIMPORT                        R10 K36 [warn]
      261 LOADK                            R11 K38 ["Failed to grant experience access to imported assets: %*"]
      262 MOVE                             R13 R9
      263 NAMECALL                         R11 R11 K39 ["format"]
      265 CALL                             R11 2 1
      266 CALL                             R10 1 0
      267 LOADB                            R10 0
      268 RETURN                           R10 1
      269 GETIMPORT                        R10 K34 [next]
      271 MOVE                             R11 R9
      272 CALL                             R10 1 1
      273 JUMPIFEQKNIL                     R10 ; [+7]
      275 GETIMPORT                        R10 K36 [warn]
      277 LOADK                            R11 K40 ["Some imported assets could not be granted to the experience and will not be inserted"]
      278 CALL                             R10 1 0
      279 LOADB                            R10 0
      280 RETURN                           R10 1
      281 LOADB                            R10 1
      282 RETURN                           R10 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetInsertFramework"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Types"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["Flags"]
       16 GETTABLEKS                       R3 R3 K8 ["getEFAimReportUploadedAssets"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K9 ["Utils"]
       23 GETTABLEKS                       R4 R4 K10 ["publishInventoryDraftAssetsForInsert"]
       25 CALL                             R3 1 1
       26 DUPCLOSURE                       R4 K11 [PROTO_2]
       27 CAPTURE                          VAL R2
       28 CAPTURE                          VAL R1
       29 CAPTURE                          VAL R3
       30 RETURN                           R4 1
