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
       25 JUMPIFNOT                        R5 ; [+88]
       26 GETTABLEKS                       R5 R1 K5 ["UploadedAssets"]
       28 JUMPIFEQKNIL                     R5 ; [+85]
       30 GETTABLEKS                       R5 R1 K5 ["UploadedAssets"]
       32 LOADNIL                          R6
       33 LOADNIL                          R7
       34 FORGPREP                         R5
       35 GETTABLEKS                       R10 R9 K6 ["AssetId"]
       37 FASTCALL1                        TYPE R10 ; [+3]
       38 MOVE                             R12 R10
       39 GETIMPORT                        R11 K8 [type]
       41 CALL                             R11 1 1
       42 JUMPIFNOTEQKS                    R11 K9 ["number"] ; [+68]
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
       70 JUMPIFNOTEQKB                    R13 TRUE ; [+9]
       72 GETUPVAL                         R12 1
       73 GETTABLEKS                       R12 R12 K17 ["Types"]
       75 GETTABLEKS                       R12 R12 K18 ["DraftStatus"]
       77 GETTABLEKS                       R12 R12 K19 ["Published"]
       79 JUMP                             ; [+13]
       80 GETTABLEKS                       R13 R9 K16 ["IsPublished"]
       82 JUMPIFNOTEQKB                    R13 FALSE ; [+9]
       84 GETUPVAL                         R12 1
       85 GETTABLEKS                       R12 R12 K17 ["Types"]
       87 GETTABLEKS                       R12 R12 K18 ["DraftStatus"]
       89 GETTABLEKS                       R12 R12 K20 ["Draft"]
       91 JUMP                             ; [+1]
       92 LOADNIL                          R12
       93 FASTCALL2                        TABLE_INSERT R2 R10 ; [+5]
       95 MOVE                             R14 R2
       96 MOVE                             R15 R10
       97 GETIMPORT                        R13 K23 [table.insert]
       99 CALL                             R13 2 0
      100 LENGTH                           R13 R2
      101 DUPTABLE                         R14 K26 [{"Creator", "DraftStatus", "VersionNumber"}]
      102 SETTABLEKS                       R11 R14 K24 ["Creator"]
      104 SETTABLEKS                       R12 R14 K18 ["DraftStatus"]
      106 GETTABLEKS                       R15 R9 K25 ["VersionNumber"]
      108 SETTABLEKS                       R15 R14 K25 ["VersionNumber"]
      110 SETTABLE                         R14 R3 R13
      111 FORGLOOP                         R5 2 ; [-77]
      113 JUMP                             ; [+97]
      114 GETTABLEKS                       R5 R1 K27 ["AssetIds"]
      116 JUMPIF                           R5 ; [+2]
      117 NEWTABLE                         R5 0 0
      119 LOADNIL                          R6
      120 LOADNIL                          R7
      121 FORGPREP                         R5
      122 FASTCALL1                        TYPE R9 ; [+3]
      123 MOVE                             R11 R9
      124 GETIMPORT                        R10 K8 [type]
      126 CALL                             R10 1 1
      127 JUMPIFNOTEQKS                    R10 K9 ["number"] ; [+81]
      129 GETTABLE                         R10 R4 R9
      130 JUMPIF                           R10 ; [+78]
      131 LOADB                            R10 1
      132 SETTABLE                         R10 R4 R9
      133 FASTCALL2                        TABLE_INSERT R2 R9 ; [+5]
      135 MOVE                             R11 R2
      136 MOVE                             R12 R9
      137 GETIMPORT                        R10 K23 [table.insert]
      139 CALL                             R10 2 0
      140 GETTABLEKS                       R11 R1 K28 ["AssetCreatorTypes"]
      142 JUMPIFNOT                        R11 ; [+4]
      143 GETTABLEKS                       R11 R1 K28 ["AssetCreatorTypes"]
      145 GETTABLE                         R10 R11 R8
      146 JUMP                             ; [+1]
      147 LOADNIL                          R10
      148 GETTABLEKS                       R12 R1 K29 ["AssetCreatorIds"]
      150 JUMPIFNOT                        R12 ; [+4]
      151 GETTABLEKS                       R12 R1 K29 ["AssetCreatorIds"]
      153 GETTABLE                         R11 R12 R8
      154 JUMP                             ; [+1]
      155 LOADNIL                          R11
      156 GETTABLEKS                       R13 R1 K30 ["AssetPublishedStates"]
      158 JUMPIFNOT                        R13 ; [+4]
      159 GETTABLEKS                       R13 R1 K30 ["AssetPublishedStates"]
      161 GETTABLE                         R12 R13 R8
      162 JUMP                             ; [+1]
      163 LOADNIL                          R12
      164 LENGTH                           R13 R2
      165 DUPTABLE                         R14 K31 [{"Creator", "DraftStatus"}]
      166 JUMPIFNOT                        R10 ; [+15]
      167 FASTCALL1                        TYPE R11 ; [+3]
      168 MOVE                             R17 R11
      169 GETIMPORT                        R16 K8 [type]
      171 CALL                             R16 1 1
      172 JUMPIFNOTEQKS                    R16 K9 ["number"] ; [+9]
      174 DUPTABLE                         R15 K14 [{"Type", "Id"}]
      175 GETTABLEKS                       R16 R10 K15 ["Name"]
      177 SETTABLEKS                       R16 R15 K12 ["Type"]
      179 SETTABLEKS                       R11 R15 K13 ["Id"]
      181 JUMP                             ; [+1]
      182 LOADNIL                          R15
      183 SETTABLEKS                       R15 R14 K24 ["Creator"]
      185 JUMPIFNOTEQKB                    R12 TRUE ; [+9]
      187 GETUPVAL                         R15 1
      188 GETTABLEKS                       R15 R15 K17 ["Types"]
      190 GETTABLEKS                       R15 R15 K18 ["DraftStatus"]
      192 GETTABLEKS                       R15 R15 K19 ["Published"]
      194 JUMP                             ; [+11]
      195 JUMPIFNOTEQKB                    R12 FALSE ; [+9]
      197 GETUPVAL                         R15 1
      198 GETTABLEKS                       R15 R15 K17 ["Types"]
      200 GETTABLEKS                       R15 R15 K18 ["DraftStatus"]
      202 GETTABLEKS                       R15 R15 K20 ["Draft"]
      204 JUMP                             ; [+1]
      205 LOADNIL                          R15
      206 SETTABLEKS                       R15 R14 K18 ["DraftStatus"]
      208 SETTABLE                         R14 R3 R13
      209 FORGLOOP                         R5 2 ; [-88]
      211 LENGTH                           R5 R2
      212 JUMPIFNOTEQKN                    R5 K4 [0] ; [+3]
      214 LOADB                            R5 1
      215 RETURN                           R5 1
      216 NEWCLOSURE                       R6 P0
      217 CAPTURE                          VAL R0
      218 FASTPCALL                        pcall 1 ; [+2]
      219 GETIMPORT                        R5 K33 [pcall]
      221 CALL                             R5 1 2
      222 JUMPIFNOT                        R5 ; [+2]
      223 JUMPIFNOTEQKNIL                  R6 ; [+3]
      225 LOADB                            R7 1
      226 RETURN                           R7 1
      227 GETUPVAL                         R7 1
      228 GETTABLEKS                       R7 R7 K34 ["Utils"]
      230 GETTABLEKS                       R7 R7 K35 ["publishInventoryDraftAssetsForInsert"]
      232 MOVE                             R8 R6
      233 MOVE                             R9 R2
      234 GETIMPORT                        R10 K3 [game]
      236 GETTABLEKS                       R10 R10 K10 ["CreatorType"]
      238 GETIMPORT                        R11 K3 [game]
      240 GETTABLEKS                       R11 R11 K11 ["CreatorId"]
      242 MOVE                             R12 R3
      243 CALL                             R7 5 1
      244 GETIMPORT                        R8 K37 [next]
      246 MOVE                             R9 R7
      247 CALL                             R8 1 1
      248 JUMPIFEQKNIL                     R8 ; [+7]
      250 GETIMPORT                        R8 K39 [warn]
      252 LOADK                            R9 K40 ["Some imported assets could not be published and will not be inserted"]
      253 CALL                             R8 1 0
      254 LOADB                            R8 0
      255 RETURN                           R8 1
      256 NEWCLOSURE                       R9 P1
      257 CAPTURE                          VAL R6
      258 CAPTURE                          VAL R2
      259 FASTPCALL                        pcall 1 ; [+2]
      260 GETIMPORT                        R8 K33 [pcall]
      262 CALL                             R8 1 2
      263 JUMPIFNOT                        R8 ; [+7]
      264 FASTCALL1                        TYPE R9 ; [+3]
      265 MOVE                             R11 R9
      266 GETIMPORT                        R10 K8 [type]
      268 CALL                             R10 1 1
      269 JUMPIFEQKS                       R10 K21 ["table"] ; [+11]
      271 GETIMPORT                        R10 K39 [warn]
      273 LOADK                            R11 K41 ["Failed to grant experience access to imported assets: %*"]
      274 MOVE                             R13 R9
      275 NAMECALL                         R11 R11 K42 ["format"]
      277 CALL                             R11 2 1
      278 CALL                             R10 1 0
      279 LOADB                            R10 0
      280 RETURN                           R10 1
      281 GETIMPORT                        R10 K37 [next]
      283 MOVE                             R11 R9
      284 CALL                             R10 1 1
      285 JUMPIFEQKNIL                     R10 ; [+7]
      287 GETIMPORT                        R10 K39 [warn]
      289 LOADK                            R11 K43 ["Some imported assets could not be granted to the experience and will not be inserted"]
      290 CALL                             R10 1 0
      291 LOADB                            R10 0
      292 RETURN                           R10 1
      293 LOADB                            R10 1
      294 RETURN                           R10 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["AssetInsertFramework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Flags"]
       20 GETTABLEKS                       R3 R3 K10 ["getEFAimReportUploadedAssets"]
       22 CALL                             R2 1 1
       23 DUPCLOSURE                       R3 K11 [PROTO_2]
       24 CAPTURE                          VAL R2
       25 CAPTURE                          VAL R1
       26 RETURN                           R3 1
