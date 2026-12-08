PROTO_0:
        0 GETIMPORT                        R2 K1 [game]
        2 GETTABLEKS                       R2 R2 K2 ["GetFastInt"]
        4 GETIMPORT                        R3 K1 [game]
        6 MOVE                             R4 R0
        7 FASTPCALL                        pcall 3 ; [+2]
        8 GETIMPORT                        R1 K4 [pcall]
       10 CALL                             R1 3 2
       11 JUMPIFNOT                        R1 ; [+12]
       12 FASTCALL1                        TYPE R2 ; [+3]
       13 MOVE                             R5 R2
       14 GETIMPORT                        R4 K6 [type]
       16 CALL                             R4 1 1
       17 JUMPIFNOTEQKS                    R4 K7 ["number"] ; [+6]
       19 LOADN                            R4 1
       20 JUMPIFNOTLE                      R4 R2 ; [+3]
       22 MOVE                             R3 R2
       23 RETURN                           R3 1
       24 LOADN                            R3 50
       25 RETURN                           R3 1

PROTO_1:
        0 LOADB                            R1 0
        1 FASTCALL1                        TYPE R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [type]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+12]
        8 GETIMPORT                        R2 K4 [string.find]
       10 MOVE                             R3 R0
       11 LOADK                            R4 K5 ["not available for this component"]
       12 LOADN                            R5 1
       13 LOADB                            R6 1
       14 CALL                             R2 4 1
       15 JUMPIFNOTEQKNIL                  R2 ; [+2]
       17 LOADB                            R1 0 +1
       18 LOADB                            R1 1
       19 RETURN                           R1 1

PROTO_2:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["EnumItem"] ; [+4]
        7 GETTABLEKS                       R1 R0 K3 ["Name"]
        9 RETURN                           R1 1
       10 FASTCALL1                        TYPE R0 ; [+3]
       11 MOVE                             R2 R0
       12 GETIMPORT                        R1 K5 [type]
       14 CALL                             R1 1 1
       15 JUMPIFNOTEQKS                    R1 K6 ["string"] ; [+2]
       17 RETURN                           R0 1
       18 LOADNIL                          R1
       19 RETURN                           R1 1

PROTO_3:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K1 [type]
        4 CALL                             R3 1 1
        5 JUMPIFEQKS                       R3 K2 ["table"] ; [+3]
        7 LOADK                            R3 K3 ["Unknown"]
        8 RETURN                           R3 1
        9 GETTABLEKS                       R3 R0 K4 ["Id"]
       11 FASTCALL1                        TYPE R3 ; [+3]
       12 MOVE                             R5 R3
       13 GETIMPORT                        R4 K1 [type]
       15 CALL                             R4 1 1
       16 JUMPIFNOTEQKS                    R4 K5 ["number"] ; [+3]
       18 JUMPIFNOTEQKN                    R3 K6 [0] ; [+3]
       20 LOADK                            R4 K3 ["Unknown"]
       21 RETURN                           R4 1
       22 FASTCALL1                        TYPE R2 ; [+3]
       23 MOVE                             R5 R2
       24 GETIMPORT                        R4 K1 [type]
       26 CALL                             R4 1 1
       27 JUMPIFNOTEQKS                    R4 K5 ["number"] ; [+3]
       29 JUMPIFNOTEQKN                    R2 K6 [0] ; [+3]
       31 LOADK                            R4 K3 ["Unknown"]
       32 RETURN                           R4 1
       33 GETTABLEKS                       R5 R0 K7 ["Type"]
       35 FASTCALL1                        TYPEOF R5 ; [+3]
       36 MOVE                             R7 R5
       37 GETIMPORT                        R6 K9 [typeof]
       39 CALL                             R6 1 1
       40 JUMPIFNOTEQKS                    R6 K10 ["EnumItem"] ; [+4]
       42 GETTABLEKS                       R4 R5 K11 ["Name"]
       44 JUMP                             ; [+10]
       45 FASTCALL1                        TYPE R5 ; [+3]
       46 MOVE                             R7 R5
       47 GETIMPORT                        R6 K1 [type]
       49 CALL                             R6 1 1
       50 JUMPIFNOTEQKS                    R6 K12 ["string"] ; [+3]
       52 MOVE                             R4 R5
       53 JUMP                             ; [+1]
       54 LOADNIL                          R4
       55 FASTCALL1                        TYPEOF R1 ; [+3]
       56 MOVE                             R7 R1
       57 GETIMPORT                        R6 K9 [typeof]
       59 CALL                             R6 1 1
       60 JUMPIFNOTEQKS                    R6 K10 ["EnumItem"] ; [+4]
       62 GETTABLEKS                       R5 R1 K11 ["Name"]
       64 JUMP                             ; [+10]
       65 FASTCALL1                        TYPE R1 ; [+3]
       66 MOVE                             R7 R1
       67 GETIMPORT                        R6 K1 [type]
       69 CALL                             R6 1 1
       70 JUMPIFNOTEQKS                    R6 K12 ["string"] ; [+3]
       72 MOVE                             R5 R1
       73 JUMP                             ; [+1]
       74 LOADNIL                          R5
       75 JUMPIFEQKNIL                     R4 ; [+3]
       77 JUMPIFNOTEQKNIL                  R5 ; [+3]
       79 LOADK                            R6 K3 ["Unknown"]
       80 RETURN                           R6 1
       81 GETUPVAL                         R7 0
       82 GETTABLE                         R6 R7 R4
       83 JUMPIFNOT                        R6 ; [+3]
       84 GETUPVAL                         R7 0
       85 GETTABLE                         R6 R7 R5
       86 JUMPIF                           R6 ; [+2]
       87 LOADK                            R6 K3 ["Unknown"]
       88 RETURN                           R6 1
       89 JUMPIFNOTEQ                      R4 R5 ; [+5]
       91 JUMPIFNOTEQ                      R3 R2 ; [+3]
       93 LOADK                            R6 K13 ["SameAccount"]
       94 RETURN                           R6 1
       95 LOADK                            R6 K14 ["OtherAccount"]
       96 RETURN                           R6 1

PROTO_4:
        0 LOADB                            R1 0
        1 FASTCALL1                        TYPE R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [type]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K2 ["number"] ; [+14]
        8 LOADB                            R1 0
        9 LOADN                            R2 1
       10 JUMPIFNOTLE                      R2 R0 ; [+10]
       12 FASTCALL1                        MATH_FLOOR R0 ; [+3]
       13 MOVE                             R3 R0
       14 GETIMPORT                        R2 K5 [math.floor]
       16 CALL                             R2 1 1
       17 JUMPIFEQ                         R2 R0 ; [+2]
       19 LOADB                            R1 0 +1
       20 LOADB                            R1 1
       21 RETURN                           R1 1

PROTO_5:
        0 MOVE                             R2 R1
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 FASTCALL1                        TYPE R6 ; [+3]
        5 MOVE                             R8 R6
        6 GETIMPORT                        R7 K1 [type]
        8 CALL                             R7 1 1
        9 JUMPIFNOTEQKS                    R7 K2 ["number"] ; [+3]
       11 LOADB                            R7 1
       12 SETTABLE                         R7 R0 R6
       13 FORGLOOP                         R2 2 ; [-10]
       15 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["PublishAssetVersionsAndWaitAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["PublishLatestDraftsAndWaitAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_8:
        0 NEWTABLE                         R5 0 0
        2 GETUPVAL                         R6 0
        3 LOADK                            R8 K0 ["publish: gate entered for %* asset(s) using inventory state, destination is "]
        4 LENGTH                           R10 R1
        5 NAMECALL                         R8 R8 K1 ["format"]
        7 CALL                             R8 2 1
        8 LOADK                            R9 K2 ["%*:%*"]
        9 FASTCALL1                        TYPEOF R2 ; [+3]
       10 MOVE                             R14 R2
       11 GETIMPORT                        R13 K5 [typeof]
       13 CALL                             R13 1 1
       14 JUMPIFNOTEQKS                    R13 K6 ["EnumItem"] ; [+4]
       16 GETTABLEKS                       R12 R2 K7 ["Name"]
       18 JUMP                             ; [+10]
       19 FASTCALL1                        TYPE R2 ; [+3]
       20 MOVE                             R14 R2
       21 GETIMPORT                        R13 K9 [type]
       23 CALL                             R13 1 1
       24 JUMPIFNOTEQKS                    R13 K10 ["string"] ; [+3]
       26 MOVE                             R12 R2
       27 JUMP                             ; [+1]
       28 LOADNIL                          R12
       29 ORK                              R11 R12 K3 ["unknown"]
       30 MOVE                             R12 R3
       31 NAMECALL                         R9 R9 K1 ["format"]
       33 CALL                             R9 3 1
       34 CONCAT                           R7 R8 R9
       35 CALL                             R6 1 0
       36 JUMPIFNOT                        R0 ; [+3]
       37 LENGTH                           R6 R1
       38 JUMPIFNOTEQKN                    R6 K11 [0] ; [+5]
       40 GETUPVAL                         R6 0
       41 LOADK                            R7 K12 ["publish: skipped, no AssetAccessController or no asset ids"]
       42 CALL                             R6 1 0
       43 RETURN                           R5 1
       44 NEWTABLE                         R6 0 0
       46 NEWTABLE                         R7 0 0
       48 LOADN                            R8 0
       49 MOVE                             R9 R1
       50 LOADNIL                          R10
       51 LOADNIL                          R11
       52 FORGPREP                         R9
       53 JUMPIFEQKNIL                     R4 ; [+3]
       55 GETTABLE                         R14 R4 R12
       56 JUMP                             ; [+1]
       57 LOADNIL                          R14
       58 JUMPIFEQKNIL                     R14 ; [+4]
       60 GETTABLEKS                       R15 R14 K13 ["Creator"]
       62 JUMP                             ; [+1]
       63 LOADNIL                          R15
       64 GETUPVAL                         R16 1
       65 MOVE                             R17 R15
       66 MOVE                             R18 R2
       67 MOVE                             R19 R3
       68 CALL                             R16 3 1
       69 JUMPIFNOTEQKS                    R16 K14 ["SameAccount"] ; [+3]
       71 ADDK                             R8 R8 K15 [1]
       72 JUMP                             ; [+92]
       73 JUMPIFNOTEQKS                    R16 K16 ["Unknown"] ; [+9]
       75 FASTCALL2                        TABLE_INSERT R7 R13 ; [+5]
       77 MOVE                             R18 R7
       78 MOVE                             R19 R13
       79 GETIMPORT                        R17 K19 [table.insert]
       81 CALL                             R17 2 0
       82 JUMP                             ; [+82]
       83 JUMPIFEQKNIL                     R14 ; [+4]
       85 GETTABLEKS                       R17 R14 K20 ["DraftStatus"]
       87 JUMP                             ; [+1]
       88 LOADNIL                          R17
       89 JUMPIFEQKNIL                     R14 ; [+4]
       91 GETTABLEKS                       R18 R14 K21 ["VersionNumber"]
       93 JUMP                             ; [+1]
       94 LOADNIL                          R18
       95 JUMPIFEQKNIL                     R14 ; [+4]
       97 GETTABLEKS                       R19 R14 K22 ["ModerationStatus"]
       99 JUMP                             ; [+1]
      100 LOADNIL                          R19
      101 GETUPVAL                         R20 2
      102 GETTABLEKS                       R20 R20 K20 ["DraftStatus"]
      104 GETTABLEKS                       R20 R20 K23 ["Published"]
      106 JUMPIFNOTEQ                      R17 R20 ; [+3]
      108 ADDK                             R8 R8 K15 [1]
      109 JUMP                             ; [+55]
      110 GETUPVAL                         R20 2
      111 GETTABLEKS                       R20 R20 K20 ["DraftStatus"]
      113 GETTABLEKS                       R20 R20 K24 ["Draft"]
      115 JUMPIFNOTEQ                      R17 R20 ; [+42]
      117 GETUPVAL                         R20 2
      118 GETTABLEKS                       R20 R20 K22 ["ModerationStatus"]
      120 GETTABLEKS                       R20 R20 K25 ["Approved"]
      122 JUMPIFNOTEQ                      R19 R20 ; [+35]
      124 LOADB                            R20 0
      125 FASTCALL1                        TYPE R18 ; [+3]
      126 MOVE                             R22 R18
      127 GETIMPORT                        R21 K9 [type]
      129 CALL                             R21 1 1
      130 JUMPIFNOTEQKS                    R21 K26 ["number"] ; [+14]
      132 LOADB                            R20 0
      133 LOADN                            R21 1
      134 JUMPIFNOTLE                      R21 R18 ; [+10]
      136 FASTCALL1                        MATH_FLOOR R18 ; [+3]
      137 MOVE                             R22 R18
      138 GETIMPORT                        R21 K29 [math.floor]
      140 CALL                             R21 1 1
      141 JUMPIFEQ                         R21 R18 ; [+2]
      143 LOADB                            R20 0 +1
      144 LOADB                            R20 1
      145 JUMPIFNOT                        R20 ; [+12]
      146 DUPTABLE                         R22 K31 [{"AssetId", "VersionNumber"}]
      147 SETTABLEKS                       R13 R22 K30 ["AssetId"]
      149 SETTABLEKS                       R18 R22 K21 ["VersionNumber"]
      151 FASTCALL2                        TABLE_INSERT R6 R22 ; [+4]
      153 MOVE                             R21 R6
      154 GETIMPORT                        R20 K19 [table.insert]
      156 CALL                             R20 2 0
      157 JUMP                             ; [+7]
      158 FASTCALL2                        TABLE_INSERT R7 R13 ; [+5]
      160 MOVE                             R21 R7
      161 MOVE                             R22 R13
      162 GETIMPORT                        R20 K19 [table.insert]
      164 CALL                             R20 2 0
      165 FORGLOOP                         R9 2 ; [-113]
      167 GETUPVAL                         R9 0
      168 LOADK                            R11 K32 ["publish: %* asset(s) to publish by version, %* need publish state, "]
      169 LENGTH                           R13 R6
      170 LENGTH                           R14 R7
      171 NAMECALL                         R11 R11 K1 ["format"]
      173 CALL                             R11 3 1
      174 LOADK                            R12 K33 ["%* need no publish"]
      175 MOVE                             R14 R8
      176 NAMECALL                         R12 R12 K1 ["format"]
      178 CALL                             R12 2 1
      179 CONCAT                           R10 R11 R12
      180 CALL                             R9 1 0
      181 GETIMPORT                        R11 K35 [game]
      183 GETTABLEKS                       R11 R11 K36 ["GetFastInt"]
      185 GETIMPORT                        R12 K35 [game]
      187 LOADK                            R13 K37 ["AssetAccessControllerRequestAssetPublishMaxRequests"]
      188 FASTPCALL                        pcall 3 ; [+2]
      189 GETIMPORT                        R10 K39 [pcall]
      191 CALL                             R10 3 2
      192 JUMPIFNOT                        R10 ; [+12]
      193 FASTCALL1                        TYPE R11 ; [+3]
      194 MOVE                             R13 R11
      195 GETIMPORT                        R12 K9 [type]
      197 CALL                             R12 1 1
      198 JUMPIFNOTEQKS                    R12 K26 ["number"] ; [+6]
      200 LOADN                            R12 1
      201 JUMPIFNOTLE                      R12 R11 ; [+3]
      203 MOVE                             R9 R11
      204 JUMP                             ; [+1]
      205 LOADN                            R9 50
      206 LOADN                            R12 1
      207 LENGTH                           R10 R6
      208 MOVE                             R11 R9
      209 FORNPREP                         R10
      210 ADD                              R15 R12 R9
      211 SUBK                             R14 R15 K15 [1]
      212 LENGTH                           R15 R6
      213 FASTCALL2                        MATH_MIN R14 R15 ; [+3]
      215 GETIMPORT                        R13 K41 [math.min]
      217 CALL                             R13 2 1
      218 GETIMPORT                        R14 K43 [table.move]
      220 MOVE                             R15 R6
      221 MOVE                             R16 R12
      222 MOVE                             R17 R13
      223 LOADN                            R18 1
      224 NEWTABLE                         R19 0 0
      226 CALL                             R14 5 1
      227 GETUPVAL                         R15 0
      228 LOADK                            R16 K44 ["publish: publishing %* asset version(s), waiting for each to settle"]
      229 LENGTH                           R18 R14
      230 NAMECALL                         R16 R16 K1 ["format"]
      232 CALL                             R16 2 1
      233 CALL                             R15 1 0
      234 NEWCLOSURE                       R16 P0
      235 CAPTURE                          VAL R0
      236 CAPTURE                          VAL R14
      237 FASTPCALL                        pcall 1 ; [+2]
      238 GETIMPORT                        R15 K39 [pcall]
      240 CALL                             R15 1 2
      241 JUMPIFNOT                        R15 ; [+7]
      242 FASTCALL1                        TYPE R16 ; [+3]
      243 MOVE                             R18 R16
      244 GETIMPORT                        R17 K9 [type]
      246 CALL                             R17 1 1
      247 JUMPIFEQKS                       R17 K17 ["table"] ; [+34]
      249 LOADB                            R17 0
      250 FASTCALL1                        TYPE R16 ; [+3]
      251 MOVE                             R19 R16
      252 GETIMPORT                        R18 K9 [type]
      254 CALL                             R18 1 1
      255 JUMPIFNOTEQKS                    R18 K10 ["string"] ; [+12]
      257 GETIMPORT                        R18 K46 [string.find]
      259 MOVE                             R19 R16
      260 LOADK                            R20 K47 ["not available for this component"]
      261 LOADN                            R21 1
      262 LOADB                            R22 1
      263 CALL                             R18 4 1
      264 JUMPIFNOTEQKNIL                  R18 ; [+2]
      266 LOADB                            R17 0 +1
      267 LOADB                            R17 1
      268 JUMPIFNOT                        R17 ; [+4]
      269 GETUPVAL                         R17 0
      270 LOADK                            R18 K48 ["publish: skipped, PublishAssetVersionsAndWaitAsync is not registered on this Studio"]
      271 CALL                             R17 1 0
      272 RETURN                           R5 1
      273 GETIMPORT                        R17 K50 [warn]
      275 LOADK                            R18 K51 ["Could not publish draft assets, continuing without publishing them: %*"]
      276 MOVE                             R20 R16
      277 NAMECALL                         R18 R18 K1 ["format"]
      279 CALL                             R18 2 1
      280 CALL                             R17 1 0
      281 JUMP                             ; [+15]
      282 MOVE                             R17 R16
      283 LOADNIL                          R18
      284 LOADNIL                          R19
      285 FORGPREP                         R17
      286 FASTCALL1                        TYPE R21 ; [+3]
      287 MOVE                             R23 R21
      288 GETIMPORT                        R22 K9 [type]
      290 CALL                             R22 1 1
      291 JUMPIFNOTEQKS                    R22 K26 ["number"] ; [+3]
      293 LOADB                            R22 1
      294 SETTABLE                         R22 R5 R21
      295 FORGLOOP                         R17 2 ; [-10]
      297 FORNLOOP                         R10
      298 GETIMPORT                        R12 K35 [game]
      300 GETTABLEKS                       R12 R12 K36 ["GetFastInt"]
      302 GETIMPORT                        R13 K35 [game]
      304 LOADK                            R14 K52 ["AssetAccessControllerGetAssetPublishStatesMaxIds"]
      305 FASTPCALL                        pcall 3 ; [+2]
      306 GETIMPORT                        R11 K39 [pcall]
      308 CALL                             R11 3 2
      309 JUMPIFNOT                        R11 ; [+12]
      310 FASTCALL1                        TYPE R12 ; [+3]
      311 MOVE                             R14 R12
      312 GETIMPORT                        R13 K9 [type]
      314 CALL                             R13 1 1
      315 JUMPIFNOTEQKS                    R13 K26 ["number"] ; [+6]
      317 LOADN                            R13 1
      318 JUMPIFNOTLE                      R13 R12 ; [+3]
      320 MOVE                             R10 R12
      321 JUMP                             ; [+1]
      322 LOADN                            R10 50
      323 LOADN                            R13 1
      324 LENGTH                           R11 R7
      325 MOVE                             R12 R10
      326 FORNPREP                         R11
      327 GETIMPORT                        R14 K43 [table.move]
      329 MOVE                             R15 R7
      330 MOVE                             R16 R13
      331 ADD                              R19 R13 R10
      332 SUBK                             R18 R19 K15 [1]
      333 LENGTH                           R19 R7
      334 FASTCALL2                        MATH_MIN R18 R19 ; [+3]
      336 GETIMPORT                        R17 K41 [math.min]
      338 CALL                             R17 2 1
      339 LOADN                            R18 1
      340 NEWTABLE                         R19 0 0
      342 CALL                             R14 5 1
      343 GETUPVAL                         R15 0
      344 LOADK                            R16 K53 ["publish: publishing drafts among %* asset(s), waiting for each to settle"]
      345 LENGTH                           R18 R14
      346 NAMECALL                         R16 R16 K1 ["format"]
      348 CALL                             R16 2 1
      349 CALL                             R15 1 0
      350 NEWCLOSURE                       R16 P1
      351 CAPTURE                          VAL R0
      352 CAPTURE                          VAL R14
      353 FASTPCALL                        pcall 1 ; [+2]
      354 GETIMPORT                        R15 K39 [pcall]
      356 CALL                             R15 1 2
      357 JUMPIFNOT                        R15 ; [+7]
      358 FASTCALL1                        TYPE R16 ; [+3]
      359 MOVE                             R18 R16
      360 GETIMPORT                        R17 K9 [type]
      362 CALL                             R17 1 1
      363 JUMPIFEQKS                       R17 K17 ["table"] ; [+34]
      365 LOADB                            R17 0
      366 FASTCALL1                        TYPE R16 ; [+3]
      367 MOVE                             R19 R16
      368 GETIMPORT                        R18 K9 [type]
      370 CALL                             R18 1 1
      371 JUMPIFNOTEQKS                    R18 K10 ["string"] ; [+12]
      373 GETIMPORT                        R18 K46 [string.find]
      375 MOVE                             R19 R16
      376 LOADK                            R20 K47 ["not available for this component"]
      377 LOADN                            R21 1
      378 LOADB                            R22 1
      379 CALL                             R18 4 1
      380 JUMPIFNOTEQKNIL                  R18 ; [+2]
      382 LOADB                            R17 0 +1
      383 LOADB                            R17 1
      384 JUMPIFNOT                        R17 ; [+4]
      385 GETUPVAL                         R17 0
      386 LOADK                            R18 K54 ["publish: skipped, PublishLatestDraftsAndWaitAsync is not registered on this Studio"]
      387 CALL                             R17 1 0
      388 JUMP                             ; [+25]
      389 GETIMPORT                        R17 K50 [warn]
      391 LOADK                            R18 K51 ["Could not publish draft assets, continuing without publishing them: %*"]
      392 MOVE                             R20 R16
      393 NAMECALL                         R18 R18 K1 ["format"]
      395 CALL                             R18 2 1
      396 CALL                             R17 1 0
      397 JUMP                             ; [+15]
      398 MOVE                             R17 R16
      399 LOADNIL                          R18
      400 LOADNIL                          R19
      401 FORGPREP                         R17
      402 FASTCALL1                        TYPE R21 ; [+3]
      403 MOVE                             R23 R21
      404 GETIMPORT                        R22 K9 [type]
      406 CALL                             R22 1 1
      407 JUMPIFNOTEQKS                    R22 K26 ["number"] ; [+3]
      409 LOADB                            R22 1
      410 SETTABLE                         R22 R5 R21
      411 FORGLOOP                         R17 2 ; [-10]
      413 FORNLOOP                         R11
      414 LOADN                            R11 0
      415 MOVE                             R12 R5
      416 LOADNIL                          R13
      417 LOADNIL                          R14
      418 FORGPREP                         R12
      419 ADDK                             R11 R11 K15 [1]
      420 FORGLOOP                         R12 1 ; [-2]
      422 JUMPIFNOTEQKN                    R11 K11 [0] ; [+5]
      424 GETUPVAL                         R12 0
      425 LOADK                            R13 K55 ["publish: every asset is publishable and servable, proceeding to the grant"]
      426 CALL                             R12 1 0
      427 RETURN                           R5 1
      428 GETIMPORT                        R12 K50 [warn]
      430 LOADK                            R13 K56 ["%* asset(s) could not be published and will be left out"]
      431 MOVE                             R15 R11
      432 NAMECALL                         R13 R13 K1 ["format"]
      434 CALL                             R13 2 1
      435 CALL                             R12 1 0
      436 RETURN                           R5 1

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
       14 GETTABLEKS                       R3 R0 K7 ["Utils"]
       16 GETTABLEKS                       R3 R3 K8 ["logIfDebug"]
       18 CALL                             R2 1 1
       19 DUPTABLE                         R3 K12 [{["User"] = True, ["Group"] = True}]
       20 DUPCLOSURE                       R4 K13 [PROTO_0]
       21 DUPCLOSURE                       R5 K14 [PROTO_1]
       22 DUPCLOSURE                       R6 K15 [PROTO_2]
       23 DUPCLOSURE                       R7 K16 [PROTO_3]
       24 CAPTURE                          VAL R3
       25 DUPCLOSURE                       R8 K17 [PROTO_4]
       26 DUPCLOSURE                       R9 K18 [PROTO_5]
       27 DUPCLOSURE                       R10 K19 [PROTO_8]
       28 CAPTURE                          VAL R2
       29 CAPTURE                          VAL R7
       30 CAPTURE                          VAL R1
       31 RETURN                           R10 1
