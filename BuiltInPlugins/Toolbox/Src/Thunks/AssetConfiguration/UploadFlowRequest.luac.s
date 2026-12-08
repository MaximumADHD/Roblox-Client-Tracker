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
      119 JUMPIFNOT                        R14 ; [+63]
      120 GETUPVAL                         R14 5
      121 GETTABLEKS                       R14 R14 K26 ["isTextDocumentAsset"]
      123 MOVE                             R15 R2
      124 CALL                             R14 1 1
      125 JUMPIFNOT                        R14 ; [+57]
      126 MOVE                             R14 R4
      127 JUMPIFNOT                        R14 ; [+1]
      128 GETTABLEN                        R14 R4 1
      129 LOADB                            R16 0
      130 JUMPIFEQKNIL                     R14 ; [+5]
      132 LOADK                            R18 K27 ["TextDocument"]
      133 NAMECALL                         R16 R14 K28 ["IsA"]
      135 CALL                             R16 2 1
      136 FASTCALL2K                       ASSERT R16 K29 ; [+4]
      138 LOADK                            R17 K29 ["TextDocument upload requires a TextDocument"]
      139 GETIMPORT                        R15 K31 [assert]
      141 CALL                             R15 2 0
      142 GETUPVAL                         R17 11
      143 DUPTABLE                         R18 K37 [{"name", "description", "groupId", "instance", "overrideAssetId"}]
      144 GETUPVAL                         R19 0
      145 GETTABLEKS                       R19 R19 K32 ["name"]
      147 SETTABLEKS                       R19 R18 K32 ["name"]
      149 GETUPVAL                         R20 0
      150 GETTABLEKS                       R20 R20 K33 ["description"]
      152 ORK                              R19 R20 K38 [""]
      153 SETTABLEKS                       R19 R18 K33 ["description"]
      155 GETUPVAL                         R19 0
      156 GETTABLEKS                       R19 R19 K34 ["groupId"]
      158 SETTABLEKS                       R19 R18 K34 ["groupId"]
      160 SETTABLEKS                       R14 R18 K35 ["instance"]
      162 GETUPVAL                         R20 8
      163 MOVE                             R22 R3
      164 NAMECALL                         R20 R20 K21 ["isOverride"]
      166 CALL                             R20 2 1
      167 JUMPIFNOT                        R20 ; [+4]
      168 GETUPVAL                         R19 0
      169 GETTABLEKS                       R19 R19 K36 ["overrideAssetId"]
      171 JUMP                             ; [+1]
      172 LOADNIL                          R19
      173 SETTABLEKS                       R19 R18 K36 ["overrideAssetId"]
      175 GETUPVAL                         R19 0
      176 GETTABLEKS                       R19 R19 K39 ["localization"]
      178 CALL                             R17 2 -1
      179 NAMECALL                         R15 R0 K25 ["dispatch"]
      181 CALL                             R15 -1 0
      182 RETURN                           R0 0
      183 GETIMPORT                        R14 K43 [Enum.AssetType.Animation]
      185 JUMPIFEQ                         R2 R14 ; [+5]
      187 GETIMPORT                        R14 K45 [Enum.AssetType.EmoteAnimation]
      189 JUMPIFNOTEQ                      R2 R14 ; [+63]
      191 GETUPVAL                         R14 8
      192 MOVE                             R16 R3
      193 NAMECALL                         R14 R14 K21 ["isOverride"]
      195 CALL                             R14 2 1
      196 JUMPIFNOT                        R14 ; [+13]
      197 GETUPVAL                         R16 12
      198 GETUPVAL                         R17 0
      199 GETTABLEKS                       R17 R17 K46 ["networkInterface"]
      201 GETUPVAL                         R18 0
      202 GETTABLEKS                       R18 R18 K36 ["overrideAssetId"]
      204 MOVE                             R19 R4
      205 CALL                             R16 3 -1
      206 NAMECALL                         R14 R0 K25 ["dispatch"]
      208 CALL                             R14 -1 0
      209 RETURN                           R0 0
      210 GETUPVAL                         R16 13
      211 DUPTABLE                         R17 K51 [{["networkInterface"], ["assetId"] = 0, ["name"], ["description"], ["userId"], ["groupId"], ["assetTypeEnum"], ["expectedPrice"], ["instance"], ["publishService"]}]
      212 GETUPVAL                         R18 0
      213 GETTABLEKS                       R18 R18 K46 ["networkInterface"]
      215 SETTABLEKS                       R18 R17 K46 ["networkInterface"]
      217 GETUPVAL                         R18 0
      218 GETTABLEKS                       R18 R18 K32 ["name"]
      220 SETTABLEKS                       R18 R17 K32 ["name"]
      222 GETUPVAL                         R19 0
      223 GETTABLEKS                       R19 R19 K33 ["description"]
      225 ORK                              R18 R19 K38 [""]
      226 SETTABLEKS                       R18 R17 K33 ["description"]
      228 GETUPVAL                         R18 14
      229 CALL                             R18 0 1
      230 SETTABLEKS                       R18 R17 K48 ["userId"]
      232 GETUPVAL                         R18 0
      233 GETTABLEKS                       R18 R18 K34 ["groupId"]
      235 SETTABLEKS                       R18 R17 K34 ["groupId"]
      237 SETTABLEKS                       R2 R17 K1 ["assetTypeEnum"]
      239 SETTABLEKS                       R6 R17 K49 ["expectedPrice"]
      241 SETTABLEKS                       R4 R17 K35 ["instance"]
      243 GETUPVAL                         R18 0
      244 GETTABLEKS                       R18 R18 K50 ["publishService"]
      246 SETTABLEKS                       R18 R17 K50 ["publishService"]
      248 CALL                             R16 1 -1
      249 NAMECALL                         R14 R0 K25 ["dispatch"]
      251 CALL                             R14 -1 0
      252 RETURN                           R0 0
      253 GETUPVAL                         R14 5
      254 GETTABLEKS                       R14 R14 K52 ["isCatalogAsset"]
      256 MOVE                             R15 R2
      257 CALL                             R14 1 1
      258 JUMPIFNOT                        R14 ; [+138]
      259 GETUPVAL                         R14 15
      260 CALL                             R14 0 1
      261 JUMPIFNOT                        R14 ; [+68]
      262 GETUPVAL                         R14 5
      263 GETTABLEKS                       R14 R14 K53 ["isAvatarItemUpdateSupported"]
      265 MOVE                             R15 R2
      266 CALL                             R14 1 1
      267 JUMPIFNOT                        R14 ; [+62]
      268 GETUPVAL                         R14 8
      269 MOVE                             R16 R3
      270 NAMECALL                         R14 R14 K21 ["isOverride"]
      272 CALL                             R14 2 1
      273 JUMPIFNOT                        R14 ; [+56]
      274 GETUPVAL                         R14 0
      275 GETTABLEKS                       R14 R14 K36 ["overrideAssetId"]
      277 JUMPIFNOT                        R14 ; [+52]
      278 GETUPVAL                         R14 16
      279 MOVE                             R15 R4
      280 CALL                             R14 1 1
      281 GETUPVAL                         R17 17
      282 DUPTABLE                         R18 K56 [{"networkInterface", "name", "description", "assetTypeEnum", "instances", "groupId", "originalAssetId", "dataSharingLicenseTypes", "localization", "uploadFee"}]
      283 GETUPVAL                         R19 0
      284 GETTABLEKS                       R19 R19 K46 ["networkInterface"]
      286 SETTABLEKS                       R19 R18 K46 ["networkInterface"]
      288 GETUPVAL                         R19 0
      289 GETTABLEKS                       R19 R19 K32 ["name"]
      291 SETTABLEKS                       R19 R18 K32 ["name"]
      293 GETUPVAL                         R20 0
      294 GETTABLEKS                       R20 R20 K33 ["description"]
      296 ORK                              R19 R20 K38 [""]
      297 SETTABLEKS                       R19 R18 K33 ["description"]
      299 SETTABLEKS                       R2 R18 K1 ["assetTypeEnum"]
      301 SETTABLEKS                       R14 R18 K3 ["instances"]
      303 GETUPVAL                         R19 0
      304 GETTABLEKS                       R19 R19 K34 ["groupId"]
      306 SETTABLEKS                       R19 R18 K34 ["groupId"]
      308 GETUPVAL                         R19 0
      309 GETTABLEKS                       R19 R19 K36 ["overrideAssetId"]
      311 SETTABLEKS                       R19 R18 K54 ["originalAssetId"]
      313 GETUPVAL                         R19 0
      314 GETTABLEKS                       R19 R19 K55 ["dataSharingLicenseTypes"]
      316 SETTABLEKS                       R19 R18 K55 ["dataSharingLicenseTypes"]
      318 GETUPVAL                         R19 0
      319 GETTABLEKS                       R19 R19 K39 ["localization"]
      321 SETTABLEKS                       R19 R18 K39 ["localization"]
      323 SETTABLEKS                       R6 R18 K5 ["uploadFee"]
      325 CALL                             R17 1 -1
      326 NAMECALL                         R15 R0 K25 ["dispatch"]
      328 CALL                             R15 -1 0
      329 RETURN                           R0 0
      330 JUMPIFNOT                        R5 ; [+34]
      331 GETUPVAL                         R14 16
      332 MOVE                             R15 R4
      333 CALL                             R14 1 1
      334 GETUPVAL                         R17 18
      335 GETUPVAL                         R18 0
      336 GETTABLEKS                       R18 R18 K46 ["networkInterface"]
      338 GETUPVAL                         R19 0
      339 GETTABLEKS                       R19 R19 K32 ["name"]
      341 GETUPVAL                         R21 0
      342 GETTABLEKS                       R21 R21 K33 ["description"]
      344 ORK                              R20 R21 K38 [""]
      345 MOVE                             R21 R2
      346 MOVE                             R22 R14
      347 GETUPVAL                         R23 0
      348 GETTABLEKS                       R23 R23 K34 ["groupId"]
      350 GETUPVAL                         R24 0
      351 GETTABLEKS                       R24 R24 K55 ["dataSharingLicenseTypes"]
      353 GETUPVAL                         R25 0
      354 GETTABLEKS                       R25 R25 K39 ["localization"]
      356 MOVE                             R26 R6
      357 GETUPVAL                         R27 0
      358 GETTABLEKS                       R27 R27 K57 ["publishOnApprovalCreationContext"]
      360 CALL                             R17 10 -1
      361 NAMECALL                         R15 R0 K25 ["dispatch"]
      363 CALL                             R15 -1 0
      364 RETURN                           R0 0
      365 GETUPVAL                         R14 19
      366 CALL                             R14 0 1
      367 JUMPIF                           R14 ; [+205]
      368 GETUPVAL                         R14 20
      369 MOVE                             R15 R7
      370 MOVE                             R16 R2
      371 CALL                             R14 2 1
      372 GETUPVAL                         R17 21
      373 GETUPVAL                         R18 0
      374 GETTABLEKS                       R18 R18 K46 ["networkInterface"]
      376 GETUPVAL                         R19 0
      377 GETTABLEKS                       R19 R19 K32 ["name"]
      379 MOVE                             R20 R14
      380 GETUPVAL                         R22 0
      381 GETTABLEKS                       R22 R22 K33 ["description"]
      383 ORK                              R21 R22 K38 [""]
      384 MOVE                             R22 R2
      385 MOVE                             R23 R4
      386 GETUPVAL                         R24 0
      387 GETTABLEKS                       R24 R24 K55 ["dataSharingLicenseTypes"]
      389 GETUPVAL                         R25 0
      390 GETTABLEKS                       R25 R25 K39 ["localization"]
      392 CALL                             R17 8 -1
      393 NAMECALL                         R15 R0 K25 ["dispatch"]
      395 CALL                             R15 -1 0
      396 RETURN                           R0 0
      397 GETUPVAL                         R14 5
      398 GETTABLEKS                       R14 R14 K58 ["isUGCBundleType"]
      400 MOVE                             R15 R2
      401 CALL                             R14 1 1
      402 JUMPIFNOT                        R14 ; [+63]
      403 LOADNIL                          R14
      404 GETUPVAL                         R15 0
      405 GETTABLEKS                       R15 R15 K59 ["dataSharingEnabled"]
      407 JUMPIFNOT                        R15 ; [+17]
      408 GETUPVAL                         R15 0
      409 GETTABLEKS                       R15 R15 K60 ["dataSharingToggled"]
      411 JUMPIFNOT                        R15 ; [+11]
      412 NEWTABLE                         R15 0 1
      414 GETUPVAL                         R16 22
      415 GETTABLEKS                       R16 R16 K61 ["DataSharingLicenseTypes"]
      417 GETTABLEKS                       R16 R16 K62 ["RobloxGlobal"]
      419 SETLIST                          R15 R16 1 [1]
      421 MOVE                             R14 R15
      422 JUMP                             ; [+2]
      423 NEWTABLE                         R14 0 0
      425 GETUPVAL                         R15 23
      426 GETTABLEKS                       R15 R15 K63 ["isEmissiveFromAttributes"]
      428 MOVE                             R16 R10
      429 CALL                             R15 1 1
      430 GETUPVAL                         R18 24
      431 GETUPVAL                         R19 0
      432 GETTABLEKS                       R19 R19 K46 ["networkInterface"]
      434 MOVE                             R20 R4
      435 JUMPIFNOT                        R20 ; [+1]
      436 GETTABLEN                        R20 R4 1
      437 MOVE                             R21 R2
      438 GETUPVAL                         R22 0
      439 GETTABLEKS                       R22 R22 K32 ["name"]
      441 GETUPVAL                         R24 0
      442 GETTABLEKS                       R24 R24 K33 ["description"]
      444 ORK                              R23 R24 K38 [""]
      445 MOVE                             R24 R8
      446 GETUPVAL                         R25 0
      447 GETTABLEKS                       R25 R25 K39 ["localization"]
      449 MOVE                             R26 R6
      450 MOVE                             R27 R14
      451 GETUPVAL                         R28 0
      452 GETTABLEKS                       R28 R28 K50 ["publishService"]
      454 JUMPIFNOT                        R9 ; [+4]
      455 GETUPVAL                         R29 0
      456 GETTABLEKS                       R29 R29 K34 ["groupId"]
      458 JUMP                             ; [+1]
      459 LOADNIL                          R29
      460 MOVE                             R30 R15
      461 CALL                             R18 12 -1
      462 NAMECALL                         R16 R0 K25 ["dispatch"]
      464 CALL                             R16 -1 0
      465 RETURN                           R0 0
      466 GETUPVAL                         R14 5
      467 GETTABLEKS                       R14 R14 K64 ["isMarketplaceAsset"]
      469 MOVE                             R15 R2
      470 CALL                             R14 1 1
      471 JUMPIFNOT                        R14 ; [+24]
      472 GETUPVAL                         R14 8
      473 MOVE                             R16 R3
      474 NAMECALL                         R14 R14 K21 ["isOverride"]
      476 CALL                             R14 2 1
      477 JUMPIFNOT                        R14 ; [+18]
      478 GETUPVAL                         R16 25
      479 GETUPVAL                         R17 0
      480 GETTABLEKS                       R17 R17 K46 ["networkInterface"]
      482 GETUPVAL                         R18 0
      483 GETTABLEKS                       R18 R18 K36 ["overrideAssetId"]
      485 GETTABLEKS                       R19 R2 K65 ["Name"]
      487 MOVE                             R20 R4
      488 GETUPVAL                         R21 0
      489 GETTABLEKS                       R21 R21 K39 ["localization"]
      491 CALL                             R16 5 -1
      492 NAMECALL                         R14 R0 K25 ["dispatch"]
      494 CALL                             R14 -1 0
      495 RETURN                           R0 0
      496 GETUPVAL                         R16 26
      497 DUPTABLE                         R17 K74 [{["networkInterface"], ["assetId"] = 0, ["assetTypeEnum"], ["name"], ["description"], ["copyOn"], ["commentOn"], ["groupId"], ["instances"], ["isMarketplaceModelsAsPackagesEnabled"], ["saleStatus"], ["price"], ["iconFile"], ["assetMediaUpdateData"], ["basePrice"]}]
      498 GETUPVAL                         R18 0
      499 GETTABLEKS                       R18 R18 K46 ["networkInterface"]
      501 SETTABLEKS                       R18 R17 K46 ["networkInterface"]
      503 SETTABLEKS                       R2 R17 K1 ["assetTypeEnum"]
      505 GETUPVAL                         R18 0
      506 GETTABLEKS                       R18 R18 K32 ["name"]
      508 SETTABLEKS                       R18 R17 K32 ["name"]
      510 GETUPVAL                         R19 0
      511 GETTABLEKS                       R19 R19 K33 ["description"]
      513 ORK                              R18 R19 K38 [""]
      514 SETTABLEKS                       R18 R17 K33 ["description"]
      516 GETUPVAL                         R18 0
      517 GETTABLEKS                       R18 R18 K66 ["copyOn"]
      519 SETTABLEKS                       R18 R17 K66 ["copyOn"]
      521 GETUPVAL                         R18 0
      522 GETTABLEKS                       R18 R18 K67 ["commentOn"]
      524 SETTABLEKS                       R18 R17 K67 ["commentOn"]
      526 GETUPVAL                         R18 0
      527 GETTABLEKS                       R18 R18 K34 ["groupId"]
      529 SETTABLEKS                       R18 R17 K34 ["groupId"]
      531 SETTABLEKS                       R4 R17 K3 ["instances"]
      533 JUMPIFNOT                        R13 ; [+2]
      534 LOADB                            R18 1
      535 JUMP                             ; [+1]
      536 LOADNIL                          R18
      537 SETTABLEKS                       R18 R17 K68 ["isMarketplaceModelsAsPackagesEnabled"]
      539 GETUPVAL                         R18 0
      540 GETTABLEKS                       R18 R18 K75 ["status"]
      542 SETTABLEKS                       R18 R17 K69 ["saleStatus"]
      544 GETUPVAL                         R18 0
      545 GETTABLEKS                       R18 R18 K70 ["price"]
      547 SETTABLEKS                       R18 R17 K70 ["price"]
      549 GETUPVAL                         R18 0
      550 GETTABLEKS                       R18 R18 K71 ["iconFile"]
      552 SETTABLEKS                       R18 R17 K71 ["iconFile"]
      554 GETUPVAL                         R18 0
      555 GETTABLEKS                       R18 R18 K72 ["assetMediaUpdateData"]
      557 SETTABLEKS                       R18 R17 K72 ["assetMediaUpdateData"]
      559 JUMPIFNOT                        R12 ; [+3]
      560 GETTABLEKS                       R18 R12 K73 ["basePrice"]
      562 JUMP                             ; [+1]
      563 LOADNIL                          R18
      564 SETTABLEKS                       R18 R17 K73 ["basePrice"]
      566 GETUPVAL                         R18 0
      567 GETTABLEKS                       R18 R18 K39 ["localization"]
      569 CALL                             R16 2 -1
      570 NAMECALL                         R14 R0 K25 ["dispatch"]
      572 CALL                             R14 -1 0
      573 RETURN                           R0 0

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
       28 RETURN                           R1 1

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
       59 GETTABLEKS                       R7 R0 K10 ["Src"]
       61 GETTABLEKS                       R7 R7 K16 ["Util"]
       63 GETIMPORT                        R8 K9 [require]
       65 GETTABLEKS                       R9 R7 K17 ["AssetConfigUtil"]
       67 CALL                             R8 1 1
       68 GETIMPORT                        R9 K9 [require]
       70 GETTABLEKS                       R10 R7 K18 ["ThumbnailCameraPresets"]
       72 CALL                             R9 1 1
       73 GETIMPORT                        R10 K9 [require]
       75 GETTABLEKS                       R11 R7 K19 ["Constants"]
       77 CALL                             R10 1 1
       78 GETIMPORT                        R11 K9 [require]
       80 GETTABLEKS                       R12 R7 K20 ["MetadataType"]
       82 CALL                             R11 1 1
       83 GETIMPORT                        R12 K9 [require]
       85 GETTABLEKS                       R13 R7 K21 ["FiatUtil"]
       87 CALL                             R12 1 1
       88 GETIMPORT                        R13 K9 [require]
       90 GETTABLEKS                       R14 R7 K22 ["getUserId"]
       92 CALL                             R13 1 1
       93 GETIMPORT                        R14 K9 [require]
       95 GETTABLEKS                       R15 R7 K23 ["fixUpPreValidation"]
       97 CALL                             R14 1 1
       98 GETIMPORT                        R15 K9 [require]
      100 GETTABLEKS                       R16 R0 K10 ["Src"]
      102 GETTABLEKS                       R16 R16 K11 ["Flags"]
      104 GETTABLEKS                       R16 R16 K24 ["getEngineFeatureUGCValidationConsumerEntrypoint"]
      106 CALL                             R15 1 1
      107 GETIMPORT                        R16 K9 [require]
      109 GETTABLEKS                       R17 R7 K25 ["Services"]
      111 CALL                             R16 1 1
      112 GETTABLEKS                       R16 R16 K26 ["GetService"]
      114 LOADK                            R17 K27 ["AssetQualityService"]
      115 CALL                             R16 1 1
      116 LOADNIL                          R17
      117 JUMPIFNOT                        R2 ; [+6]
      118 GETIMPORT                        R18 K9 [require]
      120 GETTABLEKS                       R19 R7 K28 ["getIsIXPVariableEnabled"]
      122 CALL                             R18 1 1
      123 MOVE                             R17 R18
      124 GETIMPORT                        R18 K9 [require]
      126 GETTABLEKS                       R19 R0 K10 ["Src"]
      128 GETTABLEKS                       R19 R19 K29 ["Types"]
      130 GETTABLEKS                       R19 R19 K30 ["ConfigTypes"]
      132 CALL                             R18 1 1
      133 GETIMPORT                        R19 K9 [require]
      135 GETTABLEKS                       R20 R0 K10 ["Src"]
      137 GETTABLEKS                       R20 R20 K31 ["Actions"]
      139 GETTABLEKS                       R20 R20 K32 ["UpdateAssetConfigStore"]
      141 CALL                             R19 1 1
      142 GETTABLEKS                       R20 R0 K10 ["Src"]
      144 GETTABLEKS                       R20 R20 K33 ["Networking"]
      146 GETTABLEKS                       R20 R20 K34 ["Requests"]
      148 LOADNIL                          R21
      149 MOVE                             R22 R4
      150 CALL                             R22 0 1
      151 JUMPIF                           R22 ; [+6]
      152 GETIMPORT                        R22 K9 [require]
      154 GETTABLEKS                       R23 R20 K35 ["UploadCatalogItemRequest"]
      156 CALL                             R22 1 1
      157 MOVE                             R21 R22
      158 GETIMPORT                        R22 K9 [require]
      160 GETTABLEKS                       R23 R20 K36 ["PostUploadAssetRequest"]
      162 CALL                             R22 1 1
      163 GETIMPORT                        R23 K9 [require]
      165 GETTABLEKS                       R24 R20 K37 ["PostUploadTextDocumentRequest"]
      167 CALL                             R23 1 1
      168 GETIMPORT                        R24 K9 [require]
      170 GETTABLEKS                       R25 R20 K38 ["PostOverrideAssetRequest"]
      172 CALL                             R24 1 1
      173 GETIMPORT                        R25 K9 [require]
      175 GETTABLEKS                       R26 R20 K39 ["PostUploadAnimationRequest"]
      177 CALL                             R25 1 1
      178 GETIMPORT                        R26 K9 [require]
      180 GETTABLEKS                       R27 R20 K40 ["PostOverrideAnimationRequest"]
      182 CALL                             R26 1 1
      183 GETIMPORT                        R27 K9 [require]
      185 GETTABLEKS                       R28 R20 K41 ["UGCBundleUploadRequest"]
      187 CALL                             R27 1 1
      188 GETIMPORT                        R28 K9 [require]
      190 GETTABLEKS                       R29 R20 K42 ["UGCAccessoryUploadRequest"]
      192 CALL                             R28 1 1
      193 GETIMPORT                        R29 K9 [require]
      195 GETTABLEKS                       R30 R20 K43 ["AvatarItemUpdateUploadRequest"]
      197 CALL                             R29 1 1
      198 LOADNIL                          R30
      199 MOVE                             R31 R4
      200 CALL                             R31 0 1
      201 JUMPIF                           R31 ; [+1]
      202 DUPCLOSURE                       R30 K44 [PROTO_0]
      203 DUPCLOSURE                       R31 K45 [PROTO_1]
      204 CAPTURE                          VAL R15
      205 CAPTURE                          VAL R16
      206 CAPTURE                          VAL R14
      207 NEWCLOSURE                       R32 P2
      208 CAPTURE                          VAL R12
      209 CAPTURE                          VAL R1
      210 CAPTURE                          VAL R2
      211 CAPTURE                          REF R17
      212 CAPTURE                          VAL R8
      213 CAPTURE                          VAL R6
      214 CAPTURE                          VAL R9
      215 CAPTURE                          VAL R18
      216 CAPTURE                          VAL R19
      217 CAPTURE                          VAL R5
      218 CAPTURE                          VAL R23
      219 CAPTURE                          VAL R26
      220 CAPTURE                          VAL R25
      221 CAPTURE                          VAL R13
      222 CAPTURE                          VAL R3
      223 CAPTURE                          VAL R31
      224 CAPTURE                          VAL R29
      225 CAPTURE                          VAL R28
      226 CAPTURE                          VAL R4
      227 CAPTURE                          REF R30
      228 CAPTURE                          REF R21
      229 CAPTURE                          VAL R10
      230 CAPTURE                          VAL R11
      231 CAPTURE                          VAL R27
      232 CAPTURE                          VAL R24
      233 CAPTURE                          VAL R22
      234 CLOSEUPVALS                      R17
      235 RETURN                           R32 1
