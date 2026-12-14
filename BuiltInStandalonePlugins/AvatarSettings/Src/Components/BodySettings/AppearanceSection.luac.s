PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIFEQ                         R0 R1 ; [+11]
        3 GETUPVAL                         R1 1
        4 LOADK                            R3 K0 ["AppearanceModeSelected"]
        5 DUPTABLE                         R4 K2 [{"appearanceMode"}]
        6 GETTABLEKS                       R5 R0 K3 ["Name"]
        8 SETTABLEKS                       R5 R4 K1 ["appearanceMode"]
       10 NAMECALL                         R1 R1 K4 ["logCounter"]
       12 CALL                             R1 3 0
       13 GETUPVAL                         R1 2
       14 GETTABLEKS                       R1 R1 K5 ["bodyAppearanceSetting"]
       16 GETTABLEKS                       R1 R1 K6 ["set"]
       18 MOVE                             R2 R0
       19 CALL                             R1 1 0
       20 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 NAMECALL                         R2 R2 K0 ["use"]
        7 CALL                             R2 1 1
        8 GETUPVAL                         R3 2
        9 CALL                             R3 0 1
       10 GETUPVAL                         R4 3
       11 GETTABLEKS                       R4 R4 K1 ["useContext"]
       13 GETUPVAL                         R5 4
       14 CALL                             R4 1 1
       15 GETTABLEKS                       R7 R4 K2 ["settings"]
       17 JUMPIFNOTEQKNIL                  R7 ; [+2]
       19 LOADB                            R6 0 +1
       20 LOADB                            R6 1
       21 FASTCALL2K                       ASSERT R6 K3 ; [+4]
       23 LOADK                            R7 K3 ["Settings must not be nil in AvatarSettingsContext"]
       24 GETIMPORT                        R5 K5 [assert]
       26 CALL                             R5 2 0
       27 NEWTABLE                         R5 0 2
       29 DUPTABLE                         R6 K8 [{"Id", "Label"}]
       30 GETIMPORT                        R7 K12 [Enum.AvatarSettingsAppearanceMode.PlayerChoice]
       32 SETTABLEKS                       R7 R6 K6 ["Id"]
       34 LOADK                            R9 K13 ["BodySettings"]
       35 LOADK                            R10 K14 ["AppearanceSectionPlayerChoiceButtonText"]
       36 NAMECALL                         R7 R1 K15 ["getText"]
       38 CALL                             R7 3 1
       39 SETTABLEKS                       R7 R6 K7 ["Label"]
       41 DUPTABLE                         R7 K8 [{"Id", "Label"}]
       42 GETIMPORT                        R8 K17 [Enum.AvatarSettingsAppearanceMode.CustomParts]
       44 SETTABLEKS                       R8 R7 K6 ["Id"]
       46 LOADK                            R10 K13 ["BodySettings"]
       47 LOADK                            R11 K18 ["AppearanceSectionCustomPartsButtonText"]
       48 NAMECALL                         R8 R1 K15 ["getText"]
       50 CALL                             R8 3 1
       51 SETTABLEKS                       R8 R7 K7 ["Label"]
       53 SETLIST                          R5 R6 2 [1]
       55 GETTABLEKS                       R6 R4 K2 ["settings"]
       57 GETTABLEKS                       R6 R6 K19 ["bodySettings"]
       59 GETTABLEKS                       R7 R4 K2 ["settings"]
       61 GETTABLEKS                       R9 R7 K20 ["navigationBarSettings"]
       63 GETTABLEKS                       R9 R9 K21 ["avatarType"]
       65 GETTABLEKS                       R9 R9 K22 ["value"]
       67 GETIMPORT                        R10 K25 [Enum.GameAvatarType.R6]
       69 JUMPIFEQ                         R9 R10 ; [+2]
       71 LOADB                            R8 0 +1
       72 LOADB                            R8 1
       73 GETTABLEKS                       R9 R6 K26 ["bodyAppearanceSetting"]
       75 GETTABLEKS                       R9 R9 K22 ["value"]
       77 GETIMPORT                        R10 K29 [UDim.new]
       79 LOADN                            R11 0
       80 GETUPVAL                         R12 5
       81 GETTABLEKS                       R12 R12 K30 ["TITLED_FRAME_TEXT_MIN_WIDTH"]
       83 CALL                             R10 2 1
       84 GETIMPORT                        R12 K17 [Enum.AvatarSettingsAppearanceMode.CustomParts]
       86 JUMPIFEQ                         R9 R12 ; [+2]
       88 LOADB                            R11 0 +1
       89 LOADB                            R11 1
       90 GETUPVAL                         R13 6
       91 CALL                             R13 0 1
       92 NOT                              R12 R13
       93 GETUPVAL                         R13 7
       94 GETUPVAL                         R14 8
       95 DUPTABLE                         R15 K33 [{"text", "layoutOrder"}]
       96 LOADK                            R18 K13 ["BodySettings"]
       97 LOADK                            R19 K34 ["AppearanceSection"]
       98 NAMECALL                         R16 R1 K15 ["getText"]
      100 CALL                             R16 3 1
      101 SETTABLEKS                       R16 R15 K31 ["text"]
      103 GETTABLEKS                       R16 R0 K32 ["layoutOrder"]
      105 SETTABLEKS                       R16 R15 K32 ["layoutOrder"]
      107 DUPTABLE                         R16 K45 [{"AppearanceGenericModeSelector", "HeadAssetSelector", "MoodAssetSelector", "EyebrowAssetSelector", "EyelashAssetSelector", "TorsoAssetSelector", "LeftArmAssetSelector", "RightArmAssetSelector", "LeftLegAssetSelector", "RightLegAssetSelector"}]
      108 GETUPVAL                         R17 7
      109 GETUPVAL                         R18 9
      110 DUPTABLE                         R19 K50 [{"layoutOrder", "items", "selected", "onItemActivated", "subText"}]
      111 MOVE                             R20 R3
      112 CALL                             R20 0 1
      113 SETTABLEKS                       R20 R19 K32 ["layoutOrder"]
      115 SETTABLEKS                       R5 R19 K46 ["items"]
      117 SETTABLEKS                       R9 R19 K47 ["selected"]
      119 NEWCLOSURE                       R20 P0
      120 CAPTURE                          VAL R9
      121 CAPTURE                          VAL R2
      122 CAPTURE                          VAL R6
      123 SETTABLEKS                       R20 R19 K48 ["onItemActivated"]
      125 LOADK                            R22 K13 ["BodySettings"]
      126 GETIMPORT                        R24 K12 [Enum.AvatarSettingsAppearanceMode.PlayerChoice]
      128 JUMPIFNOTEQ                      R9 R24 ; [+3]
      130 LOADK                            R23 K51 ["AppearanceSectionPlayerChoiceSubText"]
      131 JUMP                             ; [+1]
      132 LOADK                            R23 K52 ["AppearanceSectionCustomPartsSubText"]
      133 NAMECALL                         R20 R1 K15 ["getText"]
      135 CALL                             R20 3 1
      136 SETTABLEKS                       R20 R19 K49 ["subText"]
      138 CALL                             R17 2 1
      139 SETTABLEKS                       R17 R16 K35 ["AppearanceGenericModeSelector"]
      141 MOVE                             R17 R11
      142 JUMPIFNOT                        R17 ; [+40]
      143 GETUPVAL                         R17 7
      144 GETUPVAL                         R18 10
      145 DUPTABLE                         R19 K56 [{["minTextLabelWidth"], ["textLabelTags"] = "AvatarSettings-LeftTextPrimary", ["text"], ["layoutOrder"]}]
      146 SETTABLEKS                       R10 R19 K53 ["minTextLabelWidth"]
      148 LOADK                            R22 K13 ["BodySettings"]
      149 LOADK                            R23 K57 ["AppearanceSectionHead"]
      150 NAMECALL                         R20 R1 K15 ["getText"]
      152 CALL                             R20 3 1
      153 SETTABLEKS                       R20 R19 K31 ["text"]
      155 MOVE                             R20 R3
      156 CALL                             R20 0 1
      157 SETTABLEKS                       R20 R19 K32 ["layoutOrder"]
      159 DUPTABLE                         R20 K59 [{"Content"}]
      160 GETUPVAL                         R21 7
      161 GETUPVAL                         R22 11
      162 DUPTABLE                         R23 K63 [{"assetIdSetting", "expectedAssetType", "assetCannotBeEmpty"}]
      163 GETTABLEKS                       R24 R6 K64 ["bodyAppearanceCustomPartsHead"]
      165 SETTABLEKS                       R24 R23 K60 ["assetIdSetting"]
      167 NEWTABLE                         R24 0 2
      169 GETIMPORT                        R25 K67 [Enum.AssetType.Head]
      171 GETIMPORT                        R26 K69 [Enum.AssetType.DynamicHead]
      173 SETLIST                          R24 R25 2 [1]
      175 SETTABLEKS                       R24 R23 K61 ["expectedAssetType"]
      177 SETTABLEKS                       R12 R23 K62 ["assetCannotBeEmpty"]
      179 CALL                             R21 2 1
      180 SETTABLEKS                       R21 R20 K58 ["Content"]
      182 CALL                             R17 3 1
      183 SETTABLEKS                       R17 R16 K36 ["HeadAssetSelector"]
      185 MOVE                             R17 R11
      186 JUMPIFNOT                        R17 ; [+34]
      187 NOT                              R17 R8
      188 JUMPIFNOT                        R17 ; [+32]
      189 GETUPVAL                         R17 7
      190 GETUPVAL                         R18 10
      191 DUPTABLE                         R19 K56 [{["minTextLabelWidth"], ["textLabelTags"] = "AvatarSettings-LeftTextPrimary", ["text"], ["layoutOrder"]}]
      192 SETTABLEKS                       R10 R19 K53 ["minTextLabelWidth"]
      194 LOADK                            R22 K13 ["BodySettings"]
      195 LOADK                            R23 K70 ["AppearanceSectionMood"]
      196 NAMECALL                         R20 R1 K15 ["getText"]
      198 CALL                             R20 3 1
      199 SETTABLEKS                       R20 R19 K31 ["text"]
      201 MOVE                             R20 R3
      202 CALL                             R20 0 1
      203 SETTABLEKS                       R20 R19 K32 ["layoutOrder"]
      205 DUPTABLE                         R20 K59 [{"Content"}]
      206 GETUPVAL                         R21 7
      207 GETUPVAL                         R22 11
      208 DUPTABLE                         R23 K72 [{["assetIdSetting"], ["assetCannotBeEmpty"] = True, ["expectedAssetType"]}]
      209 GETTABLEKS                       R24 R6 K73 ["bodyAppearanceCustomPartsMood"]
      211 SETTABLEKS                       R24 R23 K60 ["assetIdSetting"]
      213 GETIMPORT                        R24 K75 [Enum.AssetType.Animation]
      215 SETTABLEKS                       R24 R23 K61 ["expectedAssetType"]
      217 CALL                             R21 2 1
      218 SETTABLEKS                       R21 R20 K58 ["Content"]
      220 CALL                             R17 3 1
      221 SETTABLEKS                       R17 R16 K37 ["MoodAssetSelector"]
      223 GETUPVAL                         R17 12
      224 JUMPIFNOT                        R17 ; [+40]
      225 MOVE                             R17 R11
      226 JUMPIFNOT                        R17 ; [+38]
      227 GETUPVAL                         R18 13
      228 CALL                             R18 0 1
      229 NOT                              R17 R18
      230 JUMPIFNOT                        R17 ; [+34]
      231 NOT                              R17 R8
      232 JUMPIFNOT                        R17 ; [+32]
      233 GETUPVAL                         R17 7
      234 GETUPVAL                         R18 10
      235 DUPTABLE                         R19 K56 [{["minTextLabelWidth"], ["textLabelTags"] = "AvatarSettings-LeftTextPrimary", ["text"], ["layoutOrder"]}]
      236 SETTABLEKS                       R10 R19 K53 ["minTextLabelWidth"]
      238 LOADK                            R22 K13 ["BodySettings"]
      239 LOADK                            R23 K76 ["AppearanceSectionEyebrow"]
      240 NAMECALL                         R20 R1 K15 ["getText"]
      242 CALL                             R20 3 1
      243 SETTABLEKS                       R20 R19 K31 ["text"]
      245 MOVE                             R20 R3
      246 CALL                             R20 0 1
      247 SETTABLEKS                       R20 R19 K32 ["layoutOrder"]
      249 DUPTABLE                         R20 K59 [{"Content"}]
      250 GETUPVAL                         R21 7
      251 GETUPVAL                         R22 11
      252 DUPTABLE                         R23 K72 [{["assetIdSetting"], ["assetCannotBeEmpty"] = True, ["expectedAssetType"]}]
      253 GETTABLEKS                       R24 R6 K77 ["bodyAppearanceCustomPartsEyebrow"]
      255 SETTABLEKS                       R24 R23 K60 ["assetIdSetting"]
      257 GETIMPORT                        R24 K79 [Enum.AssetType.EyebrowAccessory]
      259 SETTABLEKS                       R24 R23 K61 ["expectedAssetType"]
      261 CALL                             R21 2 1
      262 SETTABLEKS                       R21 R20 K58 ["Content"]
      264 CALL                             R17 3 1
      265 SETTABLEKS                       R17 R16 K38 ["EyebrowAssetSelector"]
      267 GETUPVAL                         R17 12
      268 JUMPIFNOT                        R17 ; [+40]
      269 MOVE                             R17 R11
      270 JUMPIFNOT                        R17 ; [+38]
      271 GETUPVAL                         R18 13
      272 CALL                             R18 0 1
      273 NOT                              R17 R18
      274 JUMPIFNOT                        R17 ; [+34]
      275 NOT                              R17 R8
      276 JUMPIFNOT                        R17 ; [+32]
      277 GETUPVAL                         R17 7
      278 GETUPVAL                         R18 10
      279 DUPTABLE                         R19 K56 [{["minTextLabelWidth"], ["textLabelTags"] = "AvatarSettings-LeftTextPrimary", ["text"], ["layoutOrder"]}]
      280 SETTABLEKS                       R10 R19 K53 ["minTextLabelWidth"]
      282 LOADK                            R22 K13 ["BodySettings"]
      283 LOADK                            R23 K80 ["AppearanceSectionEyelash"]
      284 NAMECALL                         R20 R1 K15 ["getText"]
      286 CALL                             R20 3 1
      287 SETTABLEKS                       R20 R19 K31 ["text"]
      289 MOVE                             R20 R3
      290 CALL                             R20 0 1
      291 SETTABLEKS                       R20 R19 K32 ["layoutOrder"]
      293 DUPTABLE                         R20 K59 [{"Content"}]
      294 GETUPVAL                         R21 7
      295 GETUPVAL                         R22 11
      296 DUPTABLE                         R23 K72 [{["assetIdSetting"], ["assetCannotBeEmpty"] = True, ["expectedAssetType"]}]
      297 GETTABLEKS                       R24 R6 K81 ["bodyAppearanceCustomPartsEyelash"]
      299 SETTABLEKS                       R24 R23 K60 ["assetIdSetting"]
      301 GETIMPORT                        R24 K83 [Enum.AssetType.EyelashAccessory]
      303 SETTABLEKS                       R24 R23 K61 ["expectedAssetType"]
      305 CALL                             R21 2 1
      306 SETTABLEKS                       R21 R20 K58 ["Content"]
      308 CALL                             R17 3 1
      309 SETTABLEKS                       R17 R16 K39 ["EyelashAssetSelector"]
      311 MOVE                             R17 R11
      312 JUMPIFNOT                        R17 ; [+40]
      313 GETUPVAL                         R17 7
      314 GETUPVAL                         R18 10
      315 DUPTABLE                         R19 K56 [{["minTextLabelWidth"], ["textLabelTags"] = "AvatarSettings-LeftTextPrimary", ["text"], ["layoutOrder"]}]
      316 SETTABLEKS                       R10 R19 K53 ["minTextLabelWidth"]
      318 LOADK                            R22 K13 ["BodySettings"]
      319 LOADK                            R23 K84 ["AppearanceSectionTorso"]
      320 NAMECALL                         R20 R1 K15 ["getText"]
      322 CALL                             R20 3 1
      323 SETTABLEKS                       R20 R19 K31 ["text"]
      325 MOVE                             R20 R3
      326 CALL                             R20 0 1
      327 SETTABLEKS                       R20 R19 K32 ["layoutOrder"]
      329 DUPTABLE                         R20 K59 [{"Content"}]
      330 GETUPVAL                         R21 7
      331 GETUPVAL                         R22 11
      332 DUPTABLE                         R23 K63 [{"assetIdSetting", "expectedAssetType", "assetCannotBeEmpty"}]
      333 GETTABLEKS                       R24 R6 K85 ["bodyAppearanceCustomPartsTorso"]
      335 SETTABLEKS                       R24 R23 K60 ["assetIdSetting"]
      337 NEWTABLE                         R24 0 2
      339 GETIMPORT                        R25 K87 [Enum.AssetType.Torso]
      341 GETIMPORT                        R26 K89 [Enum.AssetType.Model]
      343 SETLIST                          R24 R25 2 [1]
      345 SETTABLEKS                       R24 R23 K61 ["expectedAssetType"]
      347 SETTABLEKS                       R12 R23 K62 ["assetCannotBeEmpty"]
      349 CALL                             R21 2 1
      350 SETTABLEKS                       R21 R20 K58 ["Content"]
      352 CALL                             R17 3 1
      353 SETTABLEKS                       R17 R16 K40 ["TorsoAssetSelector"]
      355 MOVE                             R17 R11
      356 JUMPIFNOT                        R17 ; [+40]
      357 GETUPVAL                         R17 7
      358 GETUPVAL                         R18 10
      359 DUPTABLE                         R19 K56 [{["minTextLabelWidth"], ["textLabelTags"] = "AvatarSettings-LeftTextPrimary", ["text"], ["layoutOrder"]}]
      360 SETTABLEKS                       R10 R19 K53 ["minTextLabelWidth"]
      362 LOADK                            R22 K13 ["BodySettings"]
      363 LOADK                            R23 K90 ["AppearanceSectionLeftArm"]
      364 NAMECALL                         R20 R1 K15 ["getText"]
      366 CALL                             R20 3 1
      367 SETTABLEKS                       R20 R19 K31 ["text"]
      369 MOVE                             R20 R3
      370 CALL                             R20 0 1
      371 SETTABLEKS                       R20 R19 K32 ["layoutOrder"]
      373 DUPTABLE                         R20 K59 [{"Content"}]
      374 GETUPVAL                         R21 7
      375 GETUPVAL                         R22 11
      376 DUPTABLE                         R23 K63 [{"assetIdSetting", "expectedAssetType", "assetCannotBeEmpty"}]
      377 GETTABLEKS                       R24 R6 K91 ["bodyAppearanceCustomPartsLeftArm"]
      379 SETTABLEKS                       R24 R23 K60 ["assetIdSetting"]
      381 NEWTABLE                         R24 0 2
      383 GETIMPORT                        R25 K93 [Enum.AssetType.LeftArm]
      385 GETIMPORT                        R26 K89 [Enum.AssetType.Model]
      387 SETLIST                          R24 R25 2 [1]
      389 SETTABLEKS                       R24 R23 K61 ["expectedAssetType"]
      391 SETTABLEKS                       R12 R23 K62 ["assetCannotBeEmpty"]
      393 CALL                             R21 2 1
      394 SETTABLEKS                       R21 R20 K58 ["Content"]
      396 CALL                             R17 3 1
      397 SETTABLEKS                       R17 R16 K41 ["LeftArmAssetSelector"]
      399 MOVE                             R17 R11
      400 JUMPIFNOT                        R17 ; [+40]
      401 GETUPVAL                         R17 7
      402 GETUPVAL                         R18 10
      403 DUPTABLE                         R19 K56 [{["minTextLabelWidth"], ["textLabelTags"] = "AvatarSettings-LeftTextPrimary", ["text"], ["layoutOrder"]}]
      404 SETTABLEKS                       R10 R19 K53 ["minTextLabelWidth"]
      406 LOADK                            R22 K13 ["BodySettings"]
      407 LOADK                            R23 K94 ["AppearanceSectionRightArm"]
      408 NAMECALL                         R20 R1 K15 ["getText"]
      410 CALL                             R20 3 1
      411 SETTABLEKS                       R20 R19 K31 ["text"]
      413 MOVE                             R20 R3
      414 CALL                             R20 0 1
      415 SETTABLEKS                       R20 R19 K32 ["layoutOrder"]
      417 DUPTABLE                         R20 K59 [{"Content"}]
      418 GETUPVAL                         R21 7
      419 GETUPVAL                         R22 11
      420 DUPTABLE                         R23 K63 [{"assetIdSetting", "expectedAssetType", "assetCannotBeEmpty"}]
      421 GETTABLEKS                       R24 R6 K95 ["bodyAppearanceCustomPartsRightArm"]
      423 SETTABLEKS                       R24 R23 K60 ["assetIdSetting"]
      425 NEWTABLE                         R24 0 2
      427 GETIMPORT                        R25 K97 [Enum.AssetType.RightArm]
      429 GETIMPORT                        R26 K89 [Enum.AssetType.Model]
      431 SETLIST                          R24 R25 2 [1]
      433 SETTABLEKS                       R24 R23 K61 ["expectedAssetType"]
      435 SETTABLEKS                       R12 R23 K62 ["assetCannotBeEmpty"]
      437 CALL                             R21 2 1
      438 SETTABLEKS                       R21 R20 K58 ["Content"]
      440 CALL                             R17 3 1
      441 SETTABLEKS                       R17 R16 K42 ["RightArmAssetSelector"]
      443 MOVE                             R17 R11
      444 JUMPIFNOT                        R17 ; [+40]
      445 GETUPVAL                         R17 7
      446 GETUPVAL                         R18 10
      447 DUPTABLE                         R19 K56 [{["minTextLabelWidth"], ["textLabelTags"] = "AvatarSettings-LeftTextPrimary", ["text"], ["layoutOrder"]}]
      448 SETTABLEKS                       R10 R19 K53 ["minTextLabelWidth"]
      450 LOADK                            R22 K13 ["BodySettings"]
      451 LOADK                            R23 K98 ["AppearanceSectionLeftLeg"]
      452 NAMECALL                         R20 R1 K15 ["getText"]
      454 CALL                             R20 3 1
      455 SETTABLEKS                       R20 R19 K31 ["text"]
      457 MOVE                             R20 R3
      458 CALL                             R20 0 1
      459 SETTABLEKS                       R20 R19 K32 ["layoutOrder"]
      461 DUPTABLE                         R20 K59 [{"Content"}]
      462 GETUPVAL                         R21 7
      463 GETUPVAL                         R22 11
      464 DUPTABLE                         R23 K63 [{"assetIdSetting", "expectedAssetType", "assetCannotBeEmpty"}]
      465 GETTABLEKS                       R24 R6 K99 ["bodyAppearanceCustomPartsLeftLeg"]
      467 SETTABLEKS                       R24 R23 K60 ["assetIdSetting"]
      469 NEWTABLE                         R24 0 2
      471 GETIMPORT                        R25 K101 [Enum.AssetType.LeftLeg]
      473 GETIMPORT                        R26 K89 [Enum.AssetType.Model]
      475 SETLIST                          R24 R25 2 [1]
      477 SETTABLEKS                       R24 R23 K61 ["expectedAssetType"]
      479 SETTABLEKS                       R12 R23 K62 ["assetCannotBeEmpty"]
      481 CALL                             R21 2 1
      482 SETTABLEKS                       R21 R20 K58 ["Content"]
      484 CALL                             R17 3 1
      485 SETTABLEKS                       R17 R16 K43 ["LeftLegAssetSelector"]
      487 MOVE                             R17 R11
      488 JUMPIFNOT                        R17 ; [+40]
      489 GETUPVAL                         R17 7
      490 GETUPVAL                         R18 10
      491 DUPTABLE                         R19 K56 [{["minTextLabelWidth"], ["textLabelTags"] = "AvatarSettings-LeftTextPrimary", ["text"], ["layoutOrder"]}]
      492 SETTABLEKS                       R10 R19 K53 ["minTextLabelWidth"]
      494 LOADK                            R22 K13 ["BodySettings"]
      495 LOADK                            R23 K102 ["AppearanceSectionRightLeg"]
      496 NAMECALL                         R20 R1 K15 ["getText"]
      498 CALL                             R20 3 1
      499 SETTABLEKS                       R20 R19 K31 ["text"]
      501 MOVE                             R20 R3
      502 CALL                             R20 0 1
      503 SETTABLEKS                       R20 R19 K32 ["layoutOrder"]
      505 DUPTABLE                         R20 K59 [{"Content"}]
      506 GETUPVAL                         R21 7
      507 GETUPVAL                         R22 11
      508 DUPTABLE                         R23 K63 [{"assetIdSetting", "expectedAssetType", "assetCannotBeEmpty"}]
      509 GETTABLEKS                       R24 R6 K103 ["bodyAppearanceCustomPartsRightLeg"]
      511 SETTABLEKS                       R24 R23 K60 ["assetIdSetting"]
      513 NEWTABLE                         R24 0 2
      515 GETIMPORT                        R25 K105 [Enum.AssetType.RightLeg]
      517 GETIMPORT                        R26 K89 [Enum.AssetType.Model]
      519 SETLIST                          R24 R25 2 [1]
      521 SETTABLEKS                       R24 R23 K61 ["expectedAssetType"]
      523 SETTABLEKS                       R12 R23 K62 ["assetCannotBeEmpty"]
      525 CALL                             R21 2 1
      526 SETTABLEKS                       R21 R20 K58 ["Content"]
      528 CALL                             R17 3 1
      529 SETTABLEKS                       R17 R16 K44 ["RightLegAssetSelector"]
      531 CALL                             R13 3 -1
      532 RETURN                           R13 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Components"]
       13 GETTABLEKS                       R2 R2 K8 ["AssetIdSelector"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K7 ["Components"]
       22 GETTABLEKS                       R3 R3 K9 ["Contexts"]
       24 GETTABLEKS                       R3 R3 K10 ["AvatarSettingsContext"]
       26 CALL                             R2 1 1
       27 GETIMPORT                        R3 K5 [require]
       29 GETTABLEKS                       R4 R0 K6 ["Src"]
       31 GETTABLEKS                       R4 R4 K11 ["Util"]
       33 GETTABLEKS                       R4 R4 K12 ["Constants"]
       35 CALL                             R3 1 1
       36 GETIMPORT                        R4 K5 [require]
       38 GETTABLEKS                       R5 R0 K6 ["Src"]
       40 GETTABLEKS                       R5 R5 K7 ["Components"]
       42 GETTABLEKS                       R5 R5 K13 ["ExpandableSection"]
       44 CALL                             R4 1 1
       45 GETIMPORT                        R5 K5 [require]
       47 GETTABLEKS                       R6 R0 K14 ["Packages"]
       49 GETTABLEKS                       R6 R6 K15 ["Framework"]
       51 CALL                             R5 1 1
       52 GETIMPORT                        R6 K5 [require]
       54 GETTABLEKS                       R7 R0 K6 ["Src"]
       56 GETTABLEKS                       R7 R7 K7 ["Components"]
       58 GETTABLEKS                       R7 R7 K16 ["GenericModeSelector"]
       60 CALL                             R6 1 1
       61 GETIMPORT                        R7 K5 [require]
       63 GETTABLEKS                       R8 R0 K14 ["Packages"]
       65 GETTABLEKS                       R8 R8 K17 ["React"]
       67 CALL                             R7 1 1
       68 GETIMPORT                        R8 K5 [require]
       70 GETTABLEKS                       R9 R0 K14 ["Packages"]
       72 GETTABLEKS                       R9 R9 K18 ["ReactUtils"]
       74 CALL                             R8 1 1
       75 GETIMPORT                        R9 K5 [require]
       77 GETTABLEKS                       R10 R0 K6 ["Src"]
       79 GETTABLEKS                       R10 R10 K7 ["Components"]
       81 GETTABLEKS                       R10 R10 K19 ["TitledComponent"]
       83 CALL                             R9 1 1
       84 GETTABLEKS                       R10 R5 K20 ["ContextServices"]
       86 GETTABLEKS                       R11 R10 K21 ["Localization"]
       88 GETIMPORT                        R12 K5 [require]
       90 GETTABLEKS                       R13 R0 K6 ["Src"]
       92 GETTABLEKS                       R13 R13 K11 ["Util"]
       94 GETTABLEKS                       R13 R13 K22 ["Telemetry"]
       96 GETTABLEKS                       R13 R13 K23 ["TelemetryContext"]
       98 CALL                             R12 1 1
       99 GETTABLEKS                       R13 R8 K24 ["createNextOrder"]
      101 GETTABLEKS                       R14 R7 K25 ["createElement"]
      103 GETIMPORT                        R15 K27 [game]
      105 LOADK                            R17 K28 ["AvatarSettingsEyebrowEyelashSelectors"]
      106 LOADB                            R18 0
      107 NAMECALL                         R15 R15 K29 ["DefineFastFlag"]
      109 CALL                             R15 3 1
      110 GETIMPORT                        R16 K5 [require]
      112 GETTABLEKS                       R17 R0 K6 ["Src"]
      114 GETTABLEKS                       R17 R17 K30 ["Flags"]
      116 GETTABLEKS                       R17 R17 K31 ["getFFlagAvatarSettingsAllowEmptyBodyParts"]
      118 CALL                             R16 1 1
      119 GETIMPORT                        R17 K5 [require]
      121 GETTABLEKS                       R18 R0 K6 ["Src"]
      123 GETTABLEKS                       R18 R18 K30 ["Flags"]
      125 GETTABLEKS                       R18 R18 K32 ["getFFlagAvatarSettingsWriteOverrides"]
      127 CALL                             R17 1 1
      128 DUPCLOSURE                       R18 K33 [PROTO_1]
      129 CAPTURE                          VAL R11
      130 CAPTURE                          VAL R12
      131 CAPTURE                          VAL R13
      132 CAPTURE                          VAL R7
      133 CAPTURE                          VAL R2
      134 CAPTURE                          VAL R3
      135 CAPTURE                          VAL R16
      136 CAPTURE                          VAL R14
      137 CAPTURE                          VAL R4
      138 CAPTURE                          VAL R6
      139 CAPTURE                          VAL R9
      140 CAPTURE                          VAL R1
      141 CAPTURE                          VAL R15
      142 CAPTURE                          VAL R17
      143 RETURN                           R18 1
