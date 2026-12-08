PROTO_0:
        0 MOVE                             R2 R0
        1 JUMPIFNOT                        R2 ; [+5]
        2 MOVE                             R2 R1
        3 JUMPIFNOT                        R2 ; [+3]
        4 GETTABLEKS                       R3 R1 K0 ["Name"]
        6 GETTABLE                         R2 R0 R3
        7 MOVE                             R3 R2
        8 JUMPIFNOT                        R3 ; [+2]
        9 GETTABLEKS                       R3 R2 K1 ["allowedFileExtensions"]
       11 MOVE                             R4 R3
       12 JUMPIFNOT                        R4 ; [+6]
       13 LOADB                            R4 0
       14 LENGTH                           R5 R3
       15 LOADN                            R6 0
       16 JUMPIFNOTLT                      R6 R5 ; [+2]
       18 GETTABLEN                        R4 R3 1
       19 JUMPIFNOT                        R4 ; [+7]
       20 GETIMPORT                        R5 K4 [string.gsub]
       22 MOVE                             R6 R4
       23 LOADK                            R7 K5 ["^%."]
       24 LOADK                            R8 K6 [""]
       25 CALL                             R5 3 1
       26 JUMPIF                           R5 ; [+1]
       27 LOADK                            R5 K7 ["rbxm"]
       28 RETURN                           R5 1

PROTO_1:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 JUMPIF                           R2 ; [+2]
        4 NEWTABLE                         R2 0 0
        6 LOADNIL                          R3
        7 LOADNIL                          R4
        8 FORGPREP                         R2
        9 GETUPVAL                         R7 0
       10 CALL                             R7 0 1
       11 JUMPIFNOT                        R7 ; [+7]
       12 GETUPVAL                         R7 1
       13 MOVE                             R9 R6
       14 NAMECALL                         R7 R7 K0 ["CloneAndFixUpForUpload"]
       16 CALL                             R7 2 1
       17 SETTABLE                         R7 R1 R5
       18 JUMP                             ; [+7]
       19 NAMECALL                         R7 R6 K1 ["Clone"]
       21 CALL                             R7 1 1
       22 GETUPVAL                         R8 2
       23 MOVE                             R9 R7
       24 CALL                             R8 1 0
       25 SETTABLE                         R7 R1 R5
       26 FORGLOOP                         R2 2 ; [-18]
       28 RETURN                           R1 1

PROTO_2:
        0 NAMECALL                         R1 R0 K0 ["getState"]
        2 CALL                             R1 1 1
        3 JUMPIF                           R1 ; [+2]
        4 NEWTABLE                         R1 0 0
        6 GETTABLEKS                       R2 R1 K1 ["assetTypeEnum"]
        8 GETTABLEKS                       R3 R1 K2 ["currentTab"]
       10 GETTABLEKS                       R4 R1 K3 ["instances"]
       12 GETTABLEKS                       R5 R1 K4 ["isUploadFeeEnabled"]
       14 GETTABLEKS                       R6 R1 K5 ["uploadFee"]
       16 GETTABLEKS                       R7 R1 K6 ["allowedAssetTypesForUpload"]
       18 GETTABLEKS                       R8 R1 K7 ["allowedBundleTypeSettings"]
       20 GETTABLEKS                       R9 R1 K8 ["groupBundlesUploadEnabledForUser"]
       22 GETTABLEKS                       R10 R1 K9 ["specialAttributes"]
       24 GETTABLEKS                       R11 R1 K10 ["idToFiatProductMap"]
       26 JUMPIF                           R11 ; [+2]
       27 NEWTABLE                         R11 0 0
       29 GETUPVAL                         R14 0
       30 GETTABLEKS                       R14 R14 K11 ["assetId"]
       32 GETTABLE                         R13 R11 R14
       33 JUMPIFNOT                        R13 ; [+5]
       34 GETUPVAL                         R13 0
       35 GETTABLEKS                       R13 R13 K11 ["assetId"]
       37 GETTABLE                         R12 R11 R13
       38 JUMP                             ; [+4]
       39 GETUPVAL                         R12 1
       40 GETTABLEKS                       R12 R12 K12 ["getDefaultFiatProduct"]
       42 CALL                             R12 0 1
       43 GETUPVAL                         R13 2
       44 JUMPIF                           R13 ; [+9]
       45 GETUPVAL                         R13 3
       46 JUMPIFNOT                        R13 ; [+7]
       47 GETUPVAL                         R13 4
       48 GETUPVAL                         R14 0
       49 GETTABLEKS                       R14 R14 K13 ["ixp"]
       51 LOADK                            R15 K14 ["MarketplaceModelsAsPackages"]
       52 LOADK                            R16 K15 ["MarketplaceModelsAsPackagesEnabled"]
       53 CALL                             R13 3 1
       54 GETUPVAL                         R14 5
       55 GETTABLEKS                       R14 R14 K16 ["isMakeupAsset"]
       57 MOVE                             R15 R2
       58 CALL                             R14 1 1
       59 JUMPIFNOT                        R14 ; [+15]
       60 GETUPVAL                         R14 0
       61 GETTABLEKS                       R14 R14 K17 ["selectedColor"]
       63 JUMPIFNOT                        R14 ; [+11]
       64 JUMPIFNOT                        R4 ; [+10]
       65 GETTABLEN                        R14 R4 1
       66 JUMPIFNOT                        R14 ; [+8]
       67 GETUPVAL                         R14 5
       68 GETTABLEKS                       R14 R14 K18 ["addMakeupThumbnailConfiguration"]
       70 GETTABLEN                        R15 R4 1
       71 GETUPVAL                         R16 0
       72 GETTABLEKS                       R16 R16 K17 ["selectedColor"]
       74 CALL                             R14 2 0
       75 GETUPVAL                         R14 6
       76 CALL                             R14 0 1
       77 JUMPIFNOT                        R14 ; [+39]
       78 GETUPVAL                         R14 7
       79 GETTABLEKS                       R14 R14 K19 ["getDefaultIndex"]
       81 CALL                             R14 0 1
       82 GETUPVAL                         R15 0
       83 GETTABLEKS                       R15 R15 K20 ["thumbnailCameraPreset"]
       85 JUMPIFNOT                        R15 ; [+23]
       86 GETUPVAL                         R15 8
       87 MOVE                             R17 R3
       88 NAMECALL                         R15 R15 K21 ["isOverride"]
       90 CALL                             R15 2 1
       91 JUMPIF                           R15 ; [+17]
       92 GETUPVAL                         R15 7
       93 GETTABLEKS                       R15 R15 K22 ["canApply"]
       95 MOVE                             R16 R2
       96 MOVE                             R17 R4
       97 CALL                             R15 2 1
       98 JUMPIFNOT                        R15 ; [+10]
       99 GETUPVAL                         R15 0
      100 GETTABLEKS                       R14 R15 K20 ["thumbnailCameraPreset"]
      102 GETUPVAL                         R15 7
      103 GETTABLEKS                       R15 R15 K23 ["prepareInstancesForUpload"]
      105 MOVE                             R16 R4
      106 MOVE                             R17 R14
      107 CALL                             R15 2 1
      108 MOVE                             R4 R15
      109 GETUPVAL                         R17 9
      110 DUPTABLE                         R18 K24 [{"thumbnailCameraPreset"}]
      111 SETTABLEKS                       R14 R18 K20 ["thumbnailCameraPreset"]
      113 CALL                             R17 1 -1
      114 NAMECALL                         R15 R0 K25 ["dispatch"]
      116 CALL                             R15 -1 0
      117 GETUPVAL                         R14 10
      118 CALL                             R14 0 1
      119 JUMPIFNOT                        R14 ; [+42]
      120 LOADNIL                          R14
      121 GETUPVAL                         R15 0
      122 GETTABLEKS                       R15 R15 K26 ["thumbnailSkinColor"]
      124 JUMPIFNOT                        R15 ; [+23]
      125 GETUPVAL                         R15 8
      126 MOVE                             R17 R3
      127 NAMECALL                         R15 R15 K21 ["isOverride"]
      129 CALL                             R15 2 1
      130 JUMPIF                           R15 ; [+17]
      131 GETUPVAL                         R15 11
      132 GETTABLEKS                       R15 R15 K22 ["canApply"]
      134 MOVE                             R16 R2
      135 MOVE                             R17 R4
      136 CALL                             R15 2 1
      137 JUMPIFNOT                        R15 ; [+10]
      138 GETUPVAL                         R15 0
      139 GETTABLEKS                       R14 R15 K26 ["thumbnailSkinColor"]
      141 GETUPVAL                         R15 11
      142 GETTABLEKS                       R15 R15 K23 ["prepareInstancesForUpload"]
      144 MOVE                             R16 R4
      145 MOVE                             R17 R14
      146 CALL                             R15 2 1
      147 MOVE                             R4 R15
      148 GETUPVAL                         R17 9
      149 DUPTABLE                         R18 K27 [{"thumbnailSkinColor"}]
      150 JUMPIFNOT                        R14 ; [+2]
      151 MOVE                             R19 R14
      152 JUMP                             ; [+3]
      153 GETUPVAL                         R19 12
      154 GETTABLEKS                       R19 R19 K28 ["None"]
      156 SETTABLEKS                       R19 R18 K26 ["thumbnailSkinColor"]
      158 CALL                             R17 1 -1
      159 NAMECALL                         R15 R0 K25 ["dispatch"]
      161 CALL                             R15 -1 0
      162 GETUPVAL                         R14 13
      163 CALL                             R14 0 1
      164 JUMPIFNOT                        R14 ; [+63]
      165 GETUPVAL                         R14 5
      166 GETTABLEKS                       R14 R14 K29 ["isTextDocumentAsset"]
      168 MOVE                             R15 R2
      169 CALL                             R14 1 1
      170 JUMPIFNOT                        R14 ; [+57]
      171 MOVE                             R14 R4
      172 JUMPIFNOT                        R14 ; [+1]
      173 GETTABLEN                        R14 R4 1
      174 LOADB                            R16 0
      175 JUMPIFEQKNIL                     R14 ; [+5]
      177 LOADK                            R18 K30 ["TextDocument"]
      178 NAMECALL                         R16 R14 K31 ["IsA"]
      180 CALL                             R16 2 1
      181 FASTCALL2K                       ASSERT R16 K32 ; [+4]
      183 LOADK                            R17 K32 ["TextDocument upload requires a TextDocument"]
      184 GETIMPORT                        R15 K34 [assert]
      186 CALL                             R15 2 0
      187 GETUPVAL                         R17 14
      188 DUPTABLE                         R18 K40 [{"name", "description", "groupId", "instance", "overrideAssetId"}]
      189 GETUPVAL                         R19 0
      190 GETTABLEKS                       R19 R19 K35 ["name"]
      192 SETTABLEKS                       R19 R18 K35 ["name"]
      194 GETUPVAL                         R20 0
      195 GETTABLEKS                       R20 R20 K36 ["description"]
      197 ORK                              R19 R20 K41 [""]
      198 SETTABLEKS                       R19 R18 K36 ["description"]
      200 GETUPVAL                         R19 0
      201 GETTABLEKS                       R19 R19 K37 ["groupId"]
      203 SETTABLEKS                       R19 R18 K37 ["groupId"]
      205 SETTABLEKS                       R14 R18 K38 ["instance"]
      207 GETUPVAL                         R20 8
      208 MOVE                             R22 R3
      209 NAMECALL                         R20 R20 K21 ["isOverride"]
      211 CALL                             R20 2 1
      212 JUMPIFNOT                        R20 ; [+4]
      213 GETUPVAL                         R19 0
      214 GETTABLEKS                       R19 R19 K39 ["overrideAssetId"]
      216 JUMP                             ; [+1]
      217 LOADNIL                          R19
      218 SETTABLEKS                       R19 R18 K39 ["overrideAssetId"]
      220 GETUPVAL                         R19 0
      221 GETTABLEKS                       R19 R19 K42 ["localization"]
      223 CALL                             R17 2 -1
      224 NAMECALL                         R15 R0 K25 ["dispatch"]
      226 CALL                             R15 -1 0
      227 RETURN                           R0 0
      228 GETIMPORT                        R14 K46 [Enum.AssetType.Animation]
      230 JUMPIFEQ                         R2 R14 ; [+5]
      232 GETIMPORT                        R14 K48 [Enum.AssetType.EmoteAnimation]
      234 JUMPIFNOTEQ                      R2 R14 ; [+63]
      236 GETUPVAL                         R14 8
      237 MOVE                             R16 R3
      238 NAMECALL                         R14 R14 K21 ["isOverride"]
      240 CALL                             R14 2 1
      241 JUMPIFNOT                        R14 ; [+13]
      242 GETUPVAL                         R16 15
      243 GETUPVAL                         R17 0
      244 GETTABLEKS                       R17 R17 K49 ["networkInterface"]
      246 GETUPVAL                         R18 0
      247 GETTABLEKS                       R18 R18 K39 ["overrideAssetId"]
      249 MOVE                             R19 R4
      250 CALL                             R16 3 -1
      251 NAMECALL                         R14 R0 K25 ["dispatch"]
      253 CALL                             R14 -1 0
      254 RETURN                           R0 0
      255 GETUPVAL                         R16 16
      256 DUPTABLE                         R17 K54 [{["networkInterface"], ["assetId"] = 0, ["name"], ["description"], ["userId"], ["groupId"], ["assetTypeEnum"], ["expectedPrice"], ["instance"], ["publishService"]}]
      257 GETUPVAL                         R18 0
      258 GETTABLEKS                       R18 R18 K49 ["networkInterface"]
      260 SETTABLEKS                       R18 R17 K49 ["networkInterface"]
      262 GETUPVAL                         R18 0
      263 GETTABLEKS                       R18 R18 K35 ["name"]
      265 SETTABLEKS                       R18 R17 K35 ["name"]
      267 GETUPVAL                         R19 0
      268 GETTABLEKS                       R19 R19 K36 ["description"]
      270 ORK                              R18 R19 K41 [""]
      271 SETTABLEKS                       R18 R17 K36 ["description"]
      273 GETUPVAL                         R18 17
      274 CALL                             R18 0 1
      275 SETTABLEKS                       R18 R17 K51 ["userId"]
      277 GETUPVAL                         R18 0
      278 GETTABLEKS                       R18 R18 K37 ["groupId"]
      280 SETTABLEKS                       R18 R17 K37 ["groupId"]
      282 SETTABLEKS                       R2 R17 K1 ["assetTypeEnum"]
      284 SETTABLEKS                       R6 R17 K52 ["expectedPrice"]
      286 SETTABLEKS                       R4 R17 K38 ["instance"]
      288 GETUPVAL                         R18 0
      289 GETTABLEKS                       R18 R18 K53 ["publishService"]
      291 SETTABLEKS                       R18 R17 K53 ["publishService"]
      293 CALL                             R16 1 -1
      294 NAMECALL                         R14 R0 K25 ["dispatch"]
      296 CALL                             R14 -1 0
      297 RETURN                           R0 0
      298 GETUPVAL                         R14 5
      299 GETTABLEKS                       R14 R14 K55 ["isCatalogAsset"]
      301 MOVE                             R15 R2
      302 CALL                             R14 1 1
      303 JUMPIFNOT                        R14 ; [+138]
      304 GETUPVAL                         R14 18
      305 CALL                             R14 0 1
      306 JUMPIFNOT                        R14 ; [+68]
      307 GETUPVAL                         R14 5
      308 GETTABLEKS                       R14 R14 K56 ["isAvatarItemUpdateSupported"]
      310 MOVE                             R15 R2
      311 CALL                             R14 1 1
      312 JUMPIFNOT                        R14 ; [+62]
      313 GETUPVAL                         R14 8
      314 MOVE                             R16 R3
      315 NAMECALL                         R14 R14 K21 ["isOverride"]
      317 CALL                             R14 2 1
      318 JUMPIFNOT                        R14 ; [+56]
      319 GETUPVAL                         R14 0
      320 GETTABLEKS                       R14 R14 K39 ["overrideAssetId"]
      322 JUMPIFNOT                        R14 ; [+52]
      323 GETUPVAL                         R14 19
      324 MOVE                             R15 R4
      325 CALL                             R14 1 1
      326 GETUPVAL                         R17 20
      327 DUPTABLE                         R18 K59 [{"networkInterface", "name", "description", "assetTypeEnum", "instances", "groupId", "originalAssetId", "dataSharingLicenseTypes", "localization", "uploadFee"}]
      328 GETUPVAL                         R19 0
      329 GETTABLEKS                       R19 R19 K49 ["networkInterface"]
      331 SETTABLEKS                       R19 R18 K49 ["networkInterface"]
      333 GETUPVAL                         R19 0
      334 GETTABLEKS                       R19 R19 K35 ["name"]
      336 SETTABLEKS                       R19 R18 K35 ["name"]
      338 GETUPVAL                         R20 0
      339 GETTABLEKS                       R20 R20 K36 ["description"]
      341 ORK                              R19 R20 K41 [""]
      342 SETTABLEKS                       R19 R18 K36 ["description"]
      344 SETTABLEKS                       R2 R18 K1 ["assetTypeEnum"]
      346 SETTABLEKS                       R14 R18 K3 ["instances"]
      348 GETUPVAL                         R19 0
      349 GETTABLEKS                       R19 R19 K37 ["groupId"]
      351 SETTABLEKS                       R19 R18 K37 ["groupId"]
      353 GETUPVAL                         R19 0
      354 GETTABLEKS                       R19 R19 K39 ["overrideAssetId"]
      356 SETTABLEKS                       R19 R18 K57 ["originalAssetId"]
      358 GETUPVAL                         R19 0
      359 GETTABLEKS                       R19 R19 K58 ["dataSharingLicenseTypes"]
      361 SETTABLEKS                       R19 R18 K58 ["dataSharingLicenseTypes"]
      363 GETUPVAL                         R19 0
      364 GETTABLEKS                       R19 R19 K42 ["localization"]
      366 SETTABLEKS                       R19 R18 K42 ["localization"]
      368 SETTABLEKS                       R6 R18 K5 ["uploadFee"]
      370 CALL                             R17 1 -1
      371 NAMECALL                         R15 R0 K25 ["dispatch"]
      373 CALL                             R15 -1 0
      374 RETURN                           R0 0
      375 JUMPIFNOT                        R5 ; [+34]
      376 GETUPVAL                         R14 19
      377 MOVE                             R15 R4
      378 CALL                             R14 1 1
      379 GETUPVAL                         R17 21
      380 GETUPVAL                         R18 0
      381 GETTABLEKS                       R18 R18 K49 ["networkInterface"]
      383 GETUPVAL                         R19 0
      384 GETTABLEKS                       R19 R19 K35 ["name"]
      386 GETUPVAL                         R21 0
      387 GETTABLEKS                       R21 R21 K36 ["description"]
      389 ORK                              R20 R21 K41 [""]
      390 MOVE                             R21 R2
      391 MOVE                             R22 R14
      392 GETUPVAL                         R23 0
      393 GETTABLEKS                       R23 R23 K37 ["groupId"]
      395 GETUPVAL                         R24 0
      396 GETTABLEKS                       R24 R24 K58 ["dataSharingLicenseTypes"]
      398 GETUPVAL                         R25 0
      399 GETTABLEKS                       R25 R25 K42 ["localization"]
      401 MOVE                             R26 R6
      402 GETUPVAL                         R27 0
      403 GETTABLEKS                       R27 R27 K60 ["publishOnApprovalCreationContext"]
      405 CALL                             R17 10 -1
      406 NAMECALL                         R15 R0 K25 ["dispatch"]
      408 CALL                             R15 -1 0
      409 RETURN                           R0 0
      410 GETUPVAL                         R14 22
      411 CALL                             R14 0 1
      412 JUMPIF                           R14 ; [+205]
      413 GETUPVAL                         R14 23
      414 MOVE                             R15 R7
      415 MOVE                             R16 R2
      416 CALL                             R14 2 1
      417 GETUPVAL                         R17 24
      418 GETUPVAL                         R18 0
      419 GETTABLEKS                       R18 R18 K49 ["networkInterface"]
      421 GETUPVAL                         R19 0
      422 GETTABLEKS                       R19 R19 K35 ["name"]
      424 MOVE                             R20 R14
      425 GETUPVAL                         R22 0
      426 GETTABLEKS                       R22 R22 K36 ["description"]
      428 ORK                              R21 R22 K41 [""]
      429 MOVE                             R22 R2
      430 MOVE                             R23 R4
      431 GETUPVAL                         R24 0
      432 GETTABLEKS                       R24 R24 K58 ["dataSharingLicenseTypes"]
      434 GETUPVAL                         R25 0
      435 GETTABLEKS                       R25 R25 K42 ["localization"]
      437 CALL                             R17 8 -1
      438 NAMECALL                         R15 R0 K25 ["dispatch"]
      440 CALL                             R15 -1 0
      441 RETURN                           R0 0
      442 GETUPVAL                         R14 5
      443 GETTABLEKS                       R14 R14 K61 ["isUGCBundleType"]
      445 MOVE                             R15 R2
      446 CALL                             R14 1 1
      447 JUMPIFNOT                        R14 ; [+63]
      448 LOADNIL                          R14
      449 GETUPVAL                         R15 0
      450 GETTABLEKS                       R15 R15 K62 ["dataSharingEnabled"]
      452 JUMPIFNOT                        R15 ; [+17]
      453 GETUPVAL                         R15 0
      454 GETTABLEKS                       R15 R15 K63 ["dataSharingToggled"]
      456 JUMPIFNOT                        R15 ; [+11]
      457 NEWTABLE                         R15 0 1
      459 GETUPVAL                         R16 25
      460 GETTABLEKS                       R16 R16 K64 ["DataSharingLicenseTypes"]
      462 GETTABLEKS                       R16 R16 K65 ["RobloxGlobal"]
      464 SETLIST                          R15 R16 1 [1]
      466 MOVE                             R14 R15
      467 JUMP                             ; [+2]
      468 NEWTABLE                         R14 0 0
      470 GETUPVAL                         R15 26
      471 GETTABLEKS                       R15 R15 K66 ["isEmissiveFromAttributes"]
      473 MOVE                             R16 R10
      474 CALL                             R15 1 1
      475 GETUPVAL                         R18 27
      476 GETUPVAL                         R19 0
      477 GETTABLEKS                       R19 R19 K49 ["networkInterface"]
      479 MOVE                             R20 R4
      480 JUMPIFNOT                        R20 ; [+1]
      481 GETTABLEN                        R20 R4 1
      482 MOVE                             R21 R2
      483 GETUPVAL                         R22 0
      484 GETTABLEKS                       R22 R22 K35 ["name"]
      486 GETUPVAL                         R24 0
      487 GETTABLEKS                       R24 R24 K36 ["description"]
      489 ORK                              R23 R24 K41 [""]
      490 MOVE                             R24 R8
      491 GETUPVAL                         R25 0
      492 GETTABLEKS                       R25 R25 K42 ["localization"]
      494 MOVE                             R26 R6
      495 MOVE                             R27 R14
      496 GETUPVAL                         R28 0
      497 GETTABLEKS                       R28 R28 K53 ["publishService"]
      499 JUMPIFNOT                        R9 ; [+4]
      500 GETUPVAL                         R29 0
      501 GETTABLEKS                       R29 R29 K37 ["groupId"]
      503 JUMP                             ; [+1]
      504 LOADNIL                          R29
      505 MOVE                             R30 R15
      506 CALL                             R18 12 -1
      507 NAMECALL                         R16 R0 K25 ["dispatch"]
      509 CALL                             R16 -1 0
      510 RETURN                           R0 0
      511 GETUPVAL                         R14 5
      512 GETTABLEKS                       R14 R14 K67 ["isMarketplaceAsset"]
      514 MOVE                             R15 R2
      515 CALL                             R14 1 1
      516 JUMPIFNOT                        R14 ; [+24]
      517 GETUPVAL                         R14 8
      518 MOVE                             R16 R3
      519 NAMECALL                         R14 R14 K21 ["isOverride"]
      521 CALL                             R14 2 1
      522 JUMPIFNOT                        R14 ; [+18]
      523 GETUPVAL                         R16 28
      524 GETUPVAL                         R17 0
      525 GETTABLEKS                       R17 R17 K49 ["networkInterface"]
      527 GETUPVAL                         R18 0
      528 GETTABLEKS                       R18 R18 K39 ["overrideAssetId"]
      530 GETTABLEKS                       R19 R2 K68 ["Name"]
      532 MOVE                             R20 R4
      533 GETUPVAL                         R21 0
      534 GETTABLEKS                       R21 R21 K42 ["localization"]
      536 CALL                             R16 5 -1
      537 NAMECALL                         R14 R0 K25 ["dispatch"]
      539 CALL                             R14 -1 0
      540 RETURN                           R0 0
      541 GETUPVAL                         R16 29
      542 DUPTABLE                         R17 K77 [{["networkInterface"], ["assetId"] = 0, ["assetTypeEnum"], ["name"], ["description"], ["copyOn"], ["commentOn"], ["groupId"], ["instances"], ["isMarketplaceModelsAsPackagesEnabled"], ["saleStatus"], ["price"], ["iconFile"], ["assetMediaUpdateData"], ["basePrice"]}]
      543 GETUPVAL                         R18 0
      544 GETTABLEKS                       R18 R18 K49 ["networkInterface"]
      546 SETTABLEKS                       R18 R17 K49 ["networkInterface"]
      548 SETTABLEKS                       R2 R17 K1 ["assetTypeEnum"]
      550 GETUPVAL                         R18 0
      551 GETTABLEKS                       R18 R18 K35 ["name"]
      553 SETTABLEKS                       R18 R17 K35 ["name"]
      555 GETUPVAL                         R19 0
      556 GETTABLEKS                       R19 R19 K36 ["description"]
      558 ORK                              R18 R19 K41 [""]
      559 SETTABLEKS                       R18 R17 K36 ["description"]
      561 GETUPVAL                         R18 0
      562 GETTABLEKS                       R18 R18 K69 ["copyOn"]
      564 SETTABLEKS                       R18 R17 K69 ["copyOn"]
      566 GETUPVAL                         R18 0
      567 GETTABLEKS                       R18 R18 K70 ["commentOn"]
      569 SETTABLEKS                       R18 R17 K70 ["commentOn"]
      571 GETUPVAL                         R18 0
      572 GETTABLEKS                       R18 R18 K37 ["groupId"]
      574 SETTABLEKS                       R18 R17 K37 ["groupId"]
      576 SETTABLEKS                       R4 R17 K3 ["instances"]
      578 JUMPIFNOT                        R13 ; [+2]
      579 LOADB                            R18 1
      580 JUMP                             ; [+1]
      581 LOADNIL                          R18
      582 SETTABLEKS                       R18 R17 K71 ["isMarketplaceModelsAsPackagesEnabled"]
      584 GETUPVAL                         R18 0
      585 GETTABLEKS                       R18 R18 K78 ["status"]
      587 SETTABLEKS                       R18 R17 K72 ["saleStatus"]
      589 GETUPVAL                         R18 0
      590 GETTABLEKS                       R18 R18 K73 ["price"]
      592 SETTABLEKS                       R18 R17 K73 ["price"]
      594 GETUPVAL                         R18 0
      595 GETTABLEKS                       R18 R18 K74 ["iconFile"]
      597 SETTABLEKS                       R18 R17 K74 ["iconFile"]
      599 GETUPVAL                         R18 0
      600 GETTABLEKS                       R18 R18 K75 ["assetMediaUpdateData"]
      602 SETTABLEKS                       R18 R17 K75 ["assetMediaUpdateData"]
      604 JUMPIFNOT                        R12 ; [+3]
      605 GETTABLEKS                       R18 R12 K76 ["basePrice"]
      607 JUMP                             ; [+1]
      608 LOADNIL                          R18
      609 SETTABLEKS                       R18 R17 K76 ["basePrice"]
      611 GETUPVAL                         R18 0
      612 GETTABLEKS                       R18 R18 K42 ["localization"]
      614 CALL                             R16 2 -1
      615 NAMECALL                         R14 R0 K25 ["dispatch"]
      617 CALL                             R14 -1 0
      618 RETURN                           R0 0

PROTO_3:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          UPVAL U3
        6 CAPTURE                          UPVAL U4
        7 CAPTURE                          UPVAL U5
        8 CAPTURE                          UPVAL U6
        9 CAPTURE                          UPVAL U7
       10 CAPTURE                          UPVAL U8
       11 CAPTURE                          UPVAL U9
       12 CAPTURE                          UPVAL U10
       13 CAPTURE                          UPVAL U11
       14 CAPTURE                          UPVAL U12
       15 CAPTURE                          UPVAL U13
       16 CAPTURE                          UPVAL U14
       17 CAPTURE                          UPVAL U15
       18 CAPTURE                          UPVAL U16
       19 CAPTURE                          UPVAL U17
       20 CAPTURE                          UPVAL U18
       21 CAPTURE                          UPVAL U19
       22 CAPTURE                          UPVAL U20
       23 CAPTURE                          UPVAL U21
       24 CAPTURE                          UPVAL U22
       25 CAPTURE                          UPVAL U23
       26 CAPTURE                          UPVAL U24
       27 CAPTURE                          UPVAL U25
       28 CAPTURE                          UPVAL U26
       29 CAPTURE                          UPVAL U27
       30 CAPTURE                          UPVAL U28
       31 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [game]
       13 LOADK                            R3 K5 ["ToolboxSetMarketplaceModelsAsPackagesForAll"]
       14 NAMECALL                         R1 R1 K6 ["GetFastFlag"]
       16 CALL                             R1 2 1
       17 GETIMPORT                        R2 K4 [game]
       19 LOADK                            R4 K7 ["ToolboxSetMarketplaceModelsAsPackagesForIXP3"]
       20 NAMECALL                         R2 R2 K6 ["GetFastFlag"]
       22 CALL                             R2 2 1
       23 GETIMPORT                        R3 K9 [require]
       25 GETTABLEKS                       R4 R0 K10 ["Src"]
       27 GETTABLEKS                       R4 R4 K11 ["Flags"]
       29 GETTABLEKS                       R4 R4 K12 ["getFFlagEnableUpdateAvatarItem"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K9 [require]
       34 GETTABLEKS                       R5 R0 K10 ["Src"]
       36 GETTABLEKS                       R5 R5 K11 ["Flags"]
       38 GETTABLEKS                       R5 R5 K13 ["getFFlagToolboxRemoveLegacyCatalogUpload"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K9 [require]
       43 GETTABLEKS                       R6 R0 K10 ["Src"]
       45 GETTABLEKS                       R6 R6 K11 ["Flags"]
       47 GETTABLEKS                       R6 R6 K14 ["getEngineFeatureStudioTextDocumentUploadAsset"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K9 [require]
       52 GETTABLEKS                       R7 R0 K10 ["Src"]
       54 GETTABLEKS                       R7 R7 K11 ["Flags"]
       56 GETTABLEKS                       R7 R7 K15 ["getFFlagToolboxThumbnailCameraPresets"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K9 [require]
       61 GETTABLEKS                       R8 R0 K10 ["Src"]
       63 GETTABLEKS                       R8 R8 K11 ["Flags"]
       65 GETTABLEKS                       R8 R8 K16 ["getFFlagToolboxThumbnailSkinColor"]
       67 CALL                             R7 1 1
       68 GETTABLEKS                       R8 R0 K10 ["Src"]
       70 GETTABLEKS                       R8 R8 K17 ["Util"]
       72 GETIMPORT                        R9 K9 [require]
       74 GETTABLEKS                       R10 R8 K18 ["AssetConfigUtil"]
       76 CALL                             R9 1 1
       77 GETIMPORT                        R10 K9 [require]
       79 GETTABLEKS                       R11 R8 K19 ["ThumbnailCameraPresets"]
       81 CALL                             R10 1 1
       82 GETIMPORT                        R11 K9 [require]
       84 GETTABLEKS                       R12 R8 K20 ["ThumbnailSkinColor"]
       86 CALL                             R11 1 1
       87 GETIMPORT                        R12 K9 [require]
       89 GETTABLEKS                       R13 R8 K21 ["Constants"]
       91 CALL                             R12 1 1
       92 GETIMPORT                        R13 K9 [require]
       94 GETTABLEKS                       R14 R8 K22 ["MetadataType"]
       96 CALL                             R13 1 1
       97 GETIMPORT                        R14 K9 [require]
       99 GETTABLEKS                       R15 R8 K23 ["FiatUtil"]
      101 CALL                             R14 1 1
      102 GETIMPORT                        R15 K9 [require]
      104 GETTABLEKS                       R16 R8 K24 ["getUserId"]
      106 CALL                             R15 1 1
      107 GETIMPORT                        R16 K9 [require]
      109 GETTABLEKS                       R17 R8 K25 ["fixUpPreValidation"]
      111 CALL                             R16 1 1
      112 GETIMPORT                        R17 K9 [require]
      114 GETTABLEKS                       R18 R0 K10 ["Src"]
      116 GETTABLEKS                       R18 R18 K11 ["Flags"]
      118 GETTABLEKS                       R18 R18 K26 ["getEngineFeatureUGCValidationConsumerEntrypoint"]
      120 CALL                             R17 1 1
      121 GETIMPORT                        R18 K9 [require]
      123 GETTABLEKS                       R19 R8 K27 ["Services"]
      125 CALL                             R18 1 1
      126 GETTABLEKS                       R18 R18 K28 ["GetService"]
      128 LOADK                            R19 K29 ["AssetQualityService"]
      129 CALL                             R18 1 1
      130 LOADNIL                          R19
      131 JUMPIFNOT                        R2 ; [+6]
      132 GETIMPORT                        R20 K9 [require]
      134 GETTABLEKS                       R21 R8 K30 ["getIsIXPVariableEnabled"]
      136 CALL                             R20 1 1
      137 MOVE                             R19 R20
      138 GETIMPORT                        R20 K9 [require]
      140 GETTABLEKS                       R21 R0 K31 ["Packages"]
      142 GETTABLEKS                       R21 R21 K32 ["Cryo"]
      144 CALL                             R20 1 1
      145 GETIMPORT                        R21 K9 [require]
      147 GETTABLEKS                       R22 R0 K10 ["Src"]
      149 GETTABLEKS                       R22 R22 K33 ["Types"]
      151 GETTABLEKS                       R22 R22 K34 ["ConfigTypes"]
      153 CALL                             R21 1 1
      154 GETIMPORT                        R22 K9 [require]
      156 GETTABLEKS                       R23 R0 K10 ["Src"]
      158 GETTABLEKS                       R23 R23 K35 ["Actions"]
      160 GETTABLEKS                       R23 R23 K36 ["UpdateAssetConfigStore"]
      162 CALL                             R22 1 1
      163 GETTABLEKS                       R23 R0 K10 ["Src"]
      165 GETTABLEKS                       R23 R23 K37 ["Networking"]
      167 GETTABLEKS                       R23 R23 K38 ["Requests"]
      169 LOADNIL                          R24
      170 MOVE                             R25 R4
      171 CALL                             R25 0 1
      172 JUMPIF                           R25 ; [+6]
      173 GETIMPORT                        R25 K9 [require]
      175 GETTABLEKS                       R26 R23 K39 ["UploadCatalogItemRequest"]
      177 CALL                             R25 1 1
      178 MOVE                             R24 R25
      179 GETIMPORT                        R25 K9 [require]
      181 GETTABLEKS                       R26 R23 K40 ["PostUploadAssetRequest"]
      183 CALL                             R25 1 1
      184 GETIMPORT                        R26 K9 [require]
      186 GETTABLEKS                       R27 R23 K41 ["PostUploadTextDocumentRequest"]
      188 CALL                             R26 1 1
      189 GETIMPORT                        R27 K9 [require]
      191 GETTABLEKS                       R28 R23 K42 ["PostOverrideAssetRequest"]
      193 CALL                             R27 1 1
      194 GETIMPORT                        R28 K9 [require]
      196 GETTABLEKS                       R29 R23 K43 ["PostUploadAnimationRequest"]
      198 CALL                             R28 1 1
      199 GETIMPORT                        R29 K9 [require]
      201 GETTABLEKS                       R30 R23 K44 ["PostOverrideAnimationRequest"]
      203 CALL                             R29 1 1
      204 GETIMPORT                        R30 K9 [require]
      206 GETTABLEKS                       R31 R23 K45 ["UGCBundleUploadRequest"]
      208 CALL                             R30 1 1
      209 GETIMPORT                        R31 K9 [require]
      211 GETTABLEKS                       R32 R23 K46 ["UGCAccessoryUploadRequest"]
      213 CALL                             R31 1 1
      214 GETIMPORT                        R32 K9 [require]
      216 GETTABLEKS                       R33 R23 K47 ["AvatarItemUpdateUploadRequest"]
      218 CALL                             R32 1 1
      219 LOADNIL                          R33
      220 MOVE                             R34 R4
      221 CALL                             R34 0 1
      222 JUMPIF                           R34 ; [+1]
      223 DUPCLOSURE                       R33 K48 [PROTO_0]
      224 DUPCLOSURE                       R34 K49 [PROTO_1]
      225 CAPTURE                          VAL R17
      226 CAPTURE                          VAL R18
      227 CAPTURE                          VAL R16
      228 NEWCLOSURE                       R35 P2
      229 CAPTURE                          VAL R14
      230 CAPTURE                          VAL R1
      231 CAPTURE                          VAL R2
      232 CAPTURE                          REF R19
      233 CAPTURE                          VAL R9
      234 CAPTURE                          VAL R6
      235 CAPTURE                          VAL R10
      236 CAPTURE                          VAL R21
      237 CAPTURE                          VAL R22
      238 CAPTURE                          VAL R7
      239 CAPTURE                          VAL R11
      240 CAPTURE                          VAL R20
      241 CAPTURE                          VAL R5
      242 CAPTURE                          VAL R26
      243 CAPTURE                          VAL R29
      244 CAPTURE                          VAL R28
      245 CAPTURE                          VAL R15
      246 CAPTURE                          VAL R3
      247 CAPTURE                          VAL R34
      248 CAPTURE                          VAL R32
      249 CAPTURE                          VAL R31
      250 CAPTURE                          VAL R4
      251 CAPTURE                          REF R33
      252 CAPTURE                          REF R24
      253 CAPTURE                          VAL R12
      254 CAPTURE                          VAL R13
      255 CAPTURE                          VAL R30
      256 CAPTURE                          VAL R27
      257 CAPTURE                          VAL R25
      258 CLOSEUPVALS                      R19
      259 RETURN                           R35 1
