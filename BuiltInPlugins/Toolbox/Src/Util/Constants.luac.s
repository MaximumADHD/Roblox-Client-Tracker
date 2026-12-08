PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["ClassName"]
        2 LOADK                            R4 K1 ["JointInstance"]
        3 NAMECALL                         R2 R0 K2 ["IsA"]
        5 CALL                             R2 2 1
        6 JUMPIFNOT                        R2 ; [+2]
        7 JUMPIFEQKS                       R1 K3 ["ManualWeld"] ; [+3]
        9 JUMPIFNOTEQKS                    R1 K4 ["ManualGlue"] ; [+7]
       11 GETUPVAL                         R2 0
       12 LOADK                            R4 K1 ["JointInstance"]
       13 NAMECALL                         R2 R2 K5 ["GetClassIcon"]
       15 CALL                             R2 2 -1
       16 RETURN                           R2 -1
       17 GETUPVAL                         R2 0
       18 MOVE                             R4 R1
       19 NAMECALL                         R2 R2 K5 ["GetClassIcon"]
       21 CALL                             R2 2 -1
       22 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Src"]
       13 GETTABLEKS                       R2 R2 K6 ["Util"]
       15 GETTABLEKS                       R2 R2 K7 ["SharedFlags"]
       17 GETTABLEKS                       R2 R2 K8 ["getFFlagToolboxEnableAssetRows"]
       19 CALL                             R1 1 1
       20 GETIMPORT                        R2 K4 [require]
       22 GETTABLEKS                       R3 R0 K5 ["Src"]
       24 GETTABLEKS                       R3 R3 K6 ["Util"]
       26 GETTABLEKS                       R3 R3 K7 ["SharedFlags"]
       28 GETTABLEKS                       R3 R3 K9 ["getFFlagToolboxRefactorAudioConstantsForItemRow"]
       30 CALL                             R2 1 1
       31 GETIMPORT                        R3 K4 [require]
       33 GETTABLEKS                       R4 R0 K5 ["Src"]
       35 GETTABLEKS                       R4 R4 K6 ["Util"]
       37 GETTABLEKS                       R4 R4 K10 ["wrapStrictTable"]
       39 CALL                             R3 1 1
       40 GETIMPORT                        R4 K4 [require]
       42 GETTABLEKS                       R5 R0 K5 ["Src"]
       44 GETTABLEKS                       R5 R5 K6 ["Util"]
       46 GETTABLEKS                       R5 R5 K11 ["ToolboxUtilities"]
       48 CALL                             R4 1 1
       49 GETTABLEKS                       R4 R4 K12 ["showRobloxCreatedAssets"]
       51 GETIMPORT                        R5 K4 [require]
       53 GETTABLEKS                       R6 R0 K5 ["Src"]
       55 GETTABLEKS                       R6 R6 K6 ["Util"]
       57 GETTABLEKS                       R6 R6 K11 ["ToolboxUtilities"]
       59 CALL                             R5 1 1
       60 GETTABLEKS                       R5 R5 K13 ["getMaxAudioLength"]
       62 GETIMPORT                        R6 K15 [game]
       64 LOADK                            R8 K16 ["StudioService"]
       65 NAMECALL                         R6 R6 K17 ["GetService"]
       67 CALL                             R6 2 1
       68 GETIMPORT                        R7 K4 [require]
       70 GETTABLEKS                       R8 R0 K5 ["Src"]
       72 GETTABLEKS                       R8 R8 K18 ["Types"]
       74 GETTABLEKS                       R8 R8 K19 ["Category"]
       76 CALL                             R7 1 1
       77 NEWTABLE                         R8 256 0
       79 LOADK                            R9 K20 ["{creatorDashboardLink}"]
       80 SETTABLEKS                       R9 R8 K21 ["CREATOR_DASHBOARD_LINK_PLACEHOLDER"]
       82 LOADK                            R9 K22 [1.3]
       83 SETTABLEKS                       R9 R8 K23 ["TOOLTIP_LINE_HEIGHT"]
       85 LOADN                            R9 3
       86 SETTABLEKS                       R9 R8 K24 ["TOOLTIP_PADDING"]
       88 LOADN                            R9 12
       89 SETTABLEKS                       R9 R8 K25 ["TOOLTIP_TEXT_SIZE"]
       91 GETIMPORT                        R9 K29 [Enum.Font.SourceSans]
       93 SETTABLEKS                       R9 R8 K30 ["FONT"]
       95 GETIMPORT                        R9 K32 [Enum.Font.SourceSansBold]
       97 SETTABLEKS                       R9 R8 K33 ["FONT_BOLD"]
       99 LOADN                            R9 14
      100 SETTABLEKS                       R9 R8 K34 ["FONT_SIZE_SMALL"]
      102 LOADN                            R9 16
      103 SETTABLEKS                       R9 R8 K35 ["FONT_SIZE_MEDIUM"]
      105 LOADN                            R9 18
      106 SETTABLEKS                       R9 R8 K36 ["FONT_SIZE_LARGE"]
      108 LOADN                            R9 22
      109 SETTABLEKS                       R9 R8 K37 ["FONT_SIZE_TITLE"]
      111 LOADN                            R9 20
      112 SETTABLEKS                       R9 R8 K38 ["FONT_SIZE_ASSET_CONFIG_INPUT"]
      114 LOADN                            R9 90
      115 SETTABLEKS                       R9 R8 K39 ["FONT_TILE_HEIGHT"]
      117 DUPTABLE                         R9 K48 [{["HOME"] = "Home", ["SUBCATEGORY"] = "Subcategory", ["ALL_SUBCATEGORIES"] = "All_Subcategories", ["RESULTS"] = "Results"}]
      118 SETTABLEKS                       R9 R8 K49 ["NAVIGATION"]
      120 LOADK                            R9 K19 ["Category"]
      121 SETTABLEKS                       R9 R8 K50 ["HOMEVIEW_SEARCH_CATEGORY"]
      123 DUPCLOSURE                       R9 K51 [PROTO_0]
      124 CAPTURE                          VAL R6
      125 SETTABLEKS                       R9 R8 K52 ["getClassIcon"]
      127 GETIMPORT                        R9 K55 [Rect.new]
      129 LOADN                            R10 3
      130 LOADN                            R11 3
      131 LOADN                            R12 13
      132 LOADN                            R13 13
      133 CALL                             R9 4 1
      134 SETTABLEKS                       R9 R8 K56 ["ROUNDED_FRAME_SLICE"]
      136 LOADN                            R9 8
      137 SETTABLEKS                       R9 R8 K57 ["SCROLLBAR_THICKNESS"]
      139 LOADN                            R9 2
      140 SETTABLEKS                       R9 R8 K58 ["SCROLLBAR_PADDING"]
      142 GETTABLEKS                       R10 R8 K57 ["SCROLLBAR_THICKNESS"]
      144 LOADN                            R12 2
      145 GETTABLEKS                       R13 R8 K58 ["SCROLLBAR_PADDING"]
      147 MUL                              R11 R12 R13
      148 ADD                              R9 R10 R11
      149 SETTABLEKS                       R9 R8 K59 ["SCROLLBAR_BACKGROUND_THICKNESS"]
      151 LOADK                            R9 K60 ["scenesuggestions"]
      152 SETTABLEKS                       R9 R8 K61 ["CONTEXTUAL_RECOMMENDATIONS_HOME_CONFIG_SECTION_NAME"]
      154 LOADN                            R9 15
      155 SETTABLEKS                       R9 R8 K62 ["CONTEXTUAL_RECOMMENDATIONS_POLLING_FREQUENCY_DEFAULT"]
      157 LOADN                            R9 1
      158 SETTABLEKS                       R9 R8 K63 ["THUMB_ICON_PADDING"]
      160 LOADN                            R9 13
      161 SETTABLEKS                       R9 R8 K64 ["SMALL_THUMB_ICON_HEIGHT"]
      163 LOADN                            R9 10
      164 SETTABLEKS                       R9 R8 K65 ["SMALL_THUMB_ICON_WIDTH"]
      166 LOADN                            R9 18
      167 SETTABLEKS                       R9 R8 K66 ["THUMB_ICON_HEIGHT"]
      169 LOADN                            R9 15
      170 SETTABLEKS                       R9 R8 K67 ["THUMB_ICON_WIDTH"]
      172 LOADN                            R9 16
      173 SETTABLEKS                       R9 R8 K68 ["DROP_SHADOW_IMAGE_SIZE"]
      175 LOADN                            R9 8
      176 SETTABLEKS                       R9 R8 K69 ["DROP_SHADOW_IMAGE_SLICE_0"]
      178 GETTABLEKS                       R10 R8 K68 ["DROP_SHADOW_IMAGE_SIZE"]
      180 GETTABLEKS                       R11 R8 K69 ["DROP_SHADOW_IMAGE_SLICE_0"]
      182 SUB                              R9 R10 R11
      183 SETTABLEKS                       R9 R8 K70 ["DROP_SHADOW_IMAGE_SLICE_1"]
      185 GETIMPORT                        R9 K55 [Rect.new]
      187 GETTABLEKS                       R10 R8 K69 ["DROP_SHADOW_IMAGE_SLICE_0"]
      189 GETTABLEKS                       R11 R8 K69 ["DROP_SHADOW_IMAGE_SLICE_0"]
      191 GETTABLEKS                       R12 R8 K70 ["DROP_SHADOW_IMAGE_SLICE_1"]
      193 GETTABLEKS                       R13 R8 K70 ["DROP_SHADOW_IMAGE_SLICE_1"]
      195 CALL                             R9 4 1
      196 SETTABLEKS                       R9 R8 K71 ["DROP_SHADOW_SLICE_CENTER"]
      198 LOADK                            R9 K72 [0.8]
      199 SETTABLEKS                       R9 R8 K73 ["DROP_SHADOW_TRANSPARENCY"]
      201 GETIMPORT                        R9 K76 [Color3.fromRGB]
      203 LOADN                            R10 0
      204 LOADN                            R11 0
      205 LOADN                            R12 0
      206 CALL                             R9 3 1
      207 SETTABLEKS                       R9 R8 K77 ["DROP_SHADOW_COLOR"]
      209 LOADN                            R9 8
      210 SETTABLEKS                       R9 R8 K78 ["DEFAULT_PADDING"]
      212 LOADN                            R9 80
      213 SETTABLEKS                       R9 R8 K79 ["DROPDOWN_WIDTH"]
      215 LOADN                            R9 120
      216 SETTABLEKS                       R9 R8 K80 ["DROPDOWN_ITEM_WIDTH"]
      218 LOADN                            R9 25
      219 SETTABLEKS                       R9 R8 K81 ["DROPDOWN_HEIGHT"]
      221 LOADN                            R9 5
      222 SETTABLEKS                       R9 R8 K82 ["DROPDOWN_SELECTED_BAR"]
      224 LOADN                            R9 3
      225 SETTABLEKS                       R9 R8 K83 ["DROPDOWN_TEXT_INSET"]
      227 LOADN                            R9 12
      228 SETTABLEKS                       R9 R8 K84 ["DROPDOWN_ICON_SIZE"]
      230 LOADN                            R9 4
      231 SETTABLEKS                       R9 R8 K85 ["DROPDOWN_ICON_FROM_RIGHT"]
      233 LOADN                            R9 43
      234 SETTABLEKS                       R9 R8 K86 ["HEADER_HEIGHT"]
      236 GETTABLEKS                       R11 R8 K86 ["HEADER_HEIGHT"]
      238 GETTABLEKS                       R12 R8 K81 ["DROPDOWN_HEIGHT"]
      240 SUB                              R10 R11 R12
      241 DIVK                             R9 R10 K87 [2]
      242 SETTABLEKS                       R9 R8 K88 ["HEADER_OUTER_PADDING"]
      244 LOADN                            R9 7
      245 SETTABLEKS                       R9 R8 K89 ["HEADER_INNER_PADDING"]
      247 GETTABLEKS                       R9 R8 K79 ["DROPDOWN_WIDTH"]
      249 SETTABLEKS                       R9 R8 K90 ["HEADER_DROPDOWN_MIN_WIDTH"]
      251 LOADN                            R9 125
      252 SETTABLEKS                       R9 R8 K91 ["HEADER_DROPDOWN_MAX_WIDTH"]
      254 LOADN                            R9 35
      255 SETTABLEKS                       R9 R8 K92 ["FOOTER_HEIGHT"]
      257 LOADN                            R9 10
      258 SETTABLEKS                       R9 R8 K93 ["BACKGROUND_BUTTON_ICON_SIZE"]
      260 GETTABLEKS                       R9 R8 K34 ["FONT_SIZE_SMALL"]
      262 SETTABLEKS                       R9 R8 K94 ["BACKGROUND_BUTTON_FONT_SIZE"]
      264 LOADN                            R9 10
      265 SETTABLEKS                       R9 R8 K95 ["MAIN_VIEW_PADDING"]
      267 LOADN                            R9 6
      268 SETTABLEKS                       R9 R8 K96 ["SUGGESTIONS_INNER_PADDING"]
      270 LOADN                            R9 6
      271 SETTABLEKS                       R9 R8 K97 ["SUGGESTIONS_OUTER_PADDING"]
      273 GETTABLEKS                       R9 R8 K35 ["FONT_SIZE_MEDIUM"]
      275 SETTABLEKS                       R9 R8 K98 ["SUGGESTIONS_FONT_SIZE"]
      277 GETTABLEKS                       R10 R8 K98 ["SUGGESTIONS_FONT_SIZE"]
      279 ADDK                             R9 R10 K99 [4]
      280 SETTABLEKS                       R9 R8 K100 ["SUGGESTIONS_ROW_HEIGHT"]
      282 LOADN                            R9 2
      283 SETTABLEKS                       R9 R8 K101 ["SUGGESTIONS_ROW_PADDING"]
      285 GETTABLEKS                       R9 R8 K95 ["MAIN_VIEW_PADDING"]
      287 SETTABLEKS                       R9 R8 K102 ["MAIN_VIEW_VERTICAL_PADDING"]
      289 LOADN                            R9 4
      290 SETTABLEKS                       R9 R8 K103 ["MAIN_VIEW_NO_HEADER_HEIGHT"]
      292 LOADK                            R9 K104 [0.3]
      293 SETTABLEKS                       R9 R8 K105 ["TIME_BETWEEN_ASSET_INSERTION"]
      295 LOADN                            R9 75
      296 SETTABLEKS                       R9 R8 K106 ["ASSET_WIDTH_NO_PADDING"]
      298 LOADN                            R9 4
      299 SETTABLEKS                       R9 R8 K107 ["ASSET_INNER_PADDING"]
      301 GETTABLEKS                       R9 R8 K106 ["ASSET_WIDTH_NO_PADDING"]
      303 SETTABLEKS                       R9 R8 K108 ["ASSET_THUMBNAIL_SIZE"]
      305 LOADN                            R9 150
      306 SETTABLEKS                       R9 R8 K109 ["ASSET_THUMBNAIL_REQUESTED_IMAGE_SIZE"]
      308 LOADN                            R9 420
      309 SETTABLEKS                       R9 R8 K110 ["THUMBNAIL_SIZE_LARGE"]
      311 LOADN                            R9 20
      312 SETTABLEKS                       R9 R8 K111 ["ASSET_ENDORSED_BADGE_ICON_SIZE"]
      314 DUPTABLE                         R9 K115 [{["MORE_FROM"] = "MORE_FROM", ["BROWSE"] = "BROWSE", ["ASSET_PREVIEW"] = "ASSET_PREVIEW"}]
      315 SETTABLEKS                       R9 R8 K116 ["ASSET_TILE_LOCATION"]
      317 LOADN                            R9 1000
      318 SETTABLEKS                       R9 R8 K117 ["ASSET_TILE_IMAGE_CAROUSEL_AUTO_ADVANCE_TIMER"]
      320 LOADN                            R9 7500
      321 SETTABLEKS                       R9 R8 K118 ["ASSET_PREVIEW_IMAGE_CAROUSEL_AUTO_ADVANCE_TIMER"]
      323 LOADK                            R9 K119 [0.85]
      324 SETTABLEKS                       R9 R8 K120 ["IMAGE_CAROUSEL_ON_IMAGE_CHANGE_TRANSPARENCY_THRESHOLD"]
      326 DUPTABLE                         R9 K129 [{["ON_HOVER_MORE_FROM"] = "onHoverMoreFrom", ["ON_HOVER_BROWSE"] = "onHoverBrowse", ["IMAGE_PREVIEW_PASSIVE"] = "ImagePreviewPassive", ["IMAGE_PREVIEW_ACTIVE"] = "ImagePreviewActive"}]
      327 SETTABLEKS                       R9 R8 K130 ["ASSET_MEDIA_IMPRESSION_SOURCE"]
      329 LOADN                            R9 28
      330 SETTABLEKS                       R9 R8 K131 ["ASSET_PLAY_AUDIO_ICON_SIZE"]
      332 GETTABLEKS                       R9 R8 K35 ["FONT_SIZE_MEDIUM"]
      334 SETTABLEKS                       R9 R8 K132 ["ASSET_NAME_FONT_SIZE"]
      336 GETTABLEKS                       R9 R8 K132 ["ASSET_NAME_FONT_SIZE"]
      338 SETTABLEKS                       R9 R8 K133 ["ASSET_NAME_ONE_LINE_HEIGHT"]
      340 GETTABLEKS                       R10 R8 K133 ["ASSET_NAME_ONE_LINE_HEIGHT"]
      342 MULK                             R9 R10 K87 [2]
      343 SETTABLEKS                       R9 R8 K134 ["ASSET_NAME_HEIGHT"]
      345 GETTABLEKS                       R9 R8 K34 ["FONT_SIZE_SMALL"]
      347 SETTABLEKS                       R9 R8 K135 ["ASSET_CREATOR_NAME_FONT_SIZE"]
      349 GETTABLEKS                       R9 R8 K135 ["ASSET_CREATOR_NAME_FONT_SIZE"]
      351 SETTABLEKS                       R9 R8 K136 ["ASSET_CREATOR_NAME_HEIGHT"]
      353 GETTABLEKS                       R9 R8 K34 ["FONT_SIZE_SMALL"]
      355 SETTABLEKS                       R9 R8 K137 ["STATUS_NAME_FONT_SIZE"]
      357 GETTABLEKS                       R9 R8 K137 ["STATUS_NAME_FONT_SIZE"]
      359 SETTABLEKS                       R9 R8 K138 ["STATUS_NAME_HEIGHT"]
      361 GETTABLEKS                       R9 R8 K35 ["FONT_SIZE_MEDIUM"]
      363 SETTABLEKS                       R9 R8 K139 ["PRICE_FONT_SIZE"]
      365 GETTABLEKS                       R9 R8 K139 ["PRICE_FONT_SIZE"]
      367 SETTABLEKS                       R9 R8 K140 ["PRICE_HEIGHT"]
      369 GETTABLEKS                       R9 R8 K35 ["FONT_SIZE_MEDIUM"]
      371 SETTABLEKS                       R9 R8 K141 ["AUDIO_LENGTH_HEIGHT"]
      373 LOADN                            R9 5
      374 SETTABLEKS                       R9 R8 K142 ["ASSET_VOTE_BAR_HEIGHT"]
      376 LOADN                            R9 0
      377 SETTABLEKS                       R9 R8 K143 ["ASSET_VOTE_BAR_OUTER_HEIGHT"]
      379 GETTABLEKS                       R9 R8 K34 ["FONT_SIZE_SMALL"]
      381 SETTABLEKS                       R9 R8 K144 ["ASSET_VOTE_COUNT_FONT_SIZE"]
      383 GETTABLEKS                       R10 R8 K144 ["ASSET_VOTE_COUNT_FONT_SIZE"]
      385 GETTABLEKS                       R11 R8 K63 ["THUMB_ICON_PADDING"]
      387 ADD                              R9 R10 R11
      388 SETTABLEKS                       R9 R8 K145 ["ASSET_VOTE_COUNT_HEIGHT"]
      390 GETTABLEKS                       R10 R8 K143 ["ASSET_VOTE_BAR_OUTER_HEIGHT"]
      392 GETTABLEKS                       R11 R8 K145 ["ASSET_VOTE_COUNT_HEIGHT"]
      394 ADD                              R9 R10 R11
      395 SETTABLEKS                       R9 R8 K146 ["ASSET_VOTING_HEIGHT"]
      397 LOADN                            R9 3
      398 SETTABLEKS                       R9 R8 K147 ["ASSET_VOTE_COUNT_HORIZONTAL_PADDING"]
      400 LOADN                            R9 2
      401 SETTABLEKS                       R9 R8 K148 ["ASSET_VOTING_BUTTONS_BACKGROUND_BOX_PADDING"]
      403 LOADN                            R9 3
      404 SETTABLEKS                       R9 R8 K149 ["ASSET_VOTING_BUTTONS_BACKGROUND_BOX_CORNER_RADIUS"]
      406 GETTABLEKS                       R10 R8 K66 ["THUMB_ICON_HEIGHT"]
      408 GETTABLEKS                       R12 R8 K148 ["ASSET_VOTING_BUTTONS_BACKGROUND_BOX_PADDING"]
      410 MULK                             R11 R12 K87 [2]
      411 ADD                              R9 R10 R11
      412 SETTABLEKS                       R9 R8 K150 ["ASSET_VOTING_BUTTONS_HEIGHT"]
      414 LOADN                            R9 4
      415 SETTABLEKS                       R9 R8 K151 ["ASSET_VOTE_BUTTONS_TEXT_PADDING"]
      417 LOADN                            R9 1
      418 SETTABLEKS                       R9 R8 K152 ["ASSET_VOTE_BUTTONS_HORIZONTAL_PADDING"]
      420 LOADN                            R9 3
      421 SETTABLEKS                       R9 R8 K153 ["ASSET_VOTE_BUTTONS_SCRIPT_PADDING"]
      423 GETIMPORT                        R9 K156 [UDim2.fromOffset]
      425 LOADN                            R10 16
      426 LOADN                            R11 16
      427 CALL                             R9 2 1
      428 SETTABLEKS                       R9 R8 K157 ["PACKAGE_BACKGROUND_SIZE"]
      430 GETIMPORT                        R9 K156 [UDim2.fromOffset]
      432 LOADN                            R10 12
      433 LOADN                            R11 12
      434 CALL                             R9 2 1
      435 SETTABLEKS                       R9 R8 K158 ["PACKAGE_DETAIL_SIZE"]
      437 LOADN                            R9 3
      438 SETTABLEKS                       R9 R8 K159 ["PACKAGE_BACKGROUND_CORNER_RADIUS"]
      440 LOADN                            R9 5
      441 SETTABLEKS                       R9 R8 K160 ["ASSET_CORNER_RADIUS"]
      443 GETTABLEKS                       R11 R8 K108 ["ASSET_THUMBNAIL_SIZE"]
      445 GETTABLEKS                       R12 R8 K107 ["ASSET_INNER_PADDING"]
      447 ADD                              R10 R11 R12
      448 GETTABLEKS                       R11 R8 K134 ["ASSET_NAME_HEIGHT"]
      450 ADD                              R9 R10 R11
      451 SETTABLEKS                       R9 R8 K161 ["ASSET_HEIGHT"]
      453 LOADN                            R9 8
      454 SETTABLEKS                       R9 R8 K162 ["ASSET_OUTLINE_PADDING"]
      456 GETTABLEKS                       R11 R8 K136 ["ASSET_CREATOR_NAME_HEIGHT"]
      458 GETTABLEKS                       R12 R8 K107 ["ASSET_INNER_PADDING"]
      460 ADD                              R10 R11 R12
      461 LOADN                            R12 2
      462 GETTABLEKS                       R13 R8 K162 ["ASSET_OUTLINE_PADDING"]
      464 MUL                              R11 R12 R13
      465 ADD                              R9 R10 R11
      466 SETTABLEKS                       R9 R8 K163 ["ASSET_OUTLINE_EXTRA_HEIGHT"]
      468 GETTABLEKS                       R11 R8 K163 ["ASSET_OUTLINE_EXTRA_HEIGHT"]
      470 GETTABLEKS                       R12 R8 K146 ["ASSET_VOTING_HEIGHT"]
      472 ADD                              R10 R11 R12
      473 GETTABLEKS                       R11 R8 K107 ["ASSET_INNER_PADDING"]
      475 ADD                              R9 R10 R11
      476 SETTABLEKS                       R9 R8 K164 ["ASSET_OUTLINE_EXTRA_HEIGHT_WITH_VOTING"]
      478 GETTABLEKS                       R11 R8 K163 ["ASSET_OUTLINE_EXTRA_HEIGHT"]
      480 GETTABLEKS                       R12 R8 K146 ["ASSET_VOTING_HEIGHT"]
      482 ADD                              R10 R11 R12
      483 GETTABLEKS                       R11 R8 K107 ["ASSET_INNER_PADDING"]
      485 ADD                              R9 R10 R11
      486 SETTABLEKS                       R9 R8 K165 ["ASSET_OUTLINE_EXTRA_HEIGHT_WITH_VOTING_COUNT"]
      488 GETTABLEKS                       R11 R8 K163 ["ASSET_OUTLINE_EXTRA_HEIGHT"]
      490 GETTABLEKS                       R12 R8 K150 ["ASSET_VOTING_BUTTONS_HEIGHT"]
      492 ADD                              R10 R11 R12
      493 GETTABLEKS                       R11 R8 K63 ["THUMB_ICON_PADDING"]
      495 ADD                              R9 R10 R11
      496 SETTABLEKS                       R9 R8 K166 ["ASSET_OUTLINE_EXTRA_HEIGHT_WITH_VOTE_BUTTONS_HOVERED"]
      498 LOADN                            R9 8
      499 SETTABLEKS                       R9 R8 K167 ["BETWEEN_ASSETS_HORIZONTAL_PADDING"]
      501 LOADN                            R9 16
      502 SETTABLEKS                       R9 R8 K168 ["BETWEEN_ASSETS_VERTICAL_PADDING"]
      504 LOADN                            R9 3
      505 SETTABLEKS                       R9 R8 K169 ["MIN_ASSETS_PER_ROW"]
      507 GETTABLEKS                       R13 R8 K95 ["MAIN_VIEW_PADDING"]
      509 MULK                             R12 R13 K87 [2]
      510 GETTABLEKS                       R13 R8 K167 ["BETWEEN_ASSETS_HORIZONTAL_PADDING"]
      512 SUB                              R11 R12 R13
      513 GETTABLEKS                       R12 R8 K59 ["SCROLLBAR_BACKGROUND_THICKNESS"]
      515 ADD                              R10 R11 R12
      516 GETTABLEKS                       R11 R8 K58 ["SCROLLBAR_PADDING"]
      518 ADD                              R9 R10 R11
      519 GETTABLEKS                       R11 R8 K106 ["ASSET_WIDTH_NO_PADDING"]
      521 GETTABLEKS                       R12 R8 K167 ["BETWEEN_ASSETS_HORIZONTAL_PADDING"]
      523 ADD                              R10 R11 R12
      524 GETTABLEKS                       R13 R8 K169 ["MIN_ASSETS_PER_ROW"]
      526 MUL                              R12 R10 R13
      527 ADD                              R11 R9 R12
      528 FASTCALL2K                       MATH_MAX R11 K170 ; [+5]
      530 MOVE                             R13 R11
      531 LOADK                            R14 K170 [270]
      532 GETIMPORT                        R12 K173 [math.max]
      534 CALL                             R12 2 1
      535 SETTABLEKS                       R12 R8 K174 ["TOOLBOX_MIN_WIDTH"]
      537 GETTABLEKS                       R13 R8 K174 ["TOOLBOX_MIN_WIDTH"]
      539 GETTABLEKS                       R15 R8 K95 ["MAIN_VIEW_PADDING"]
      541 MULK                             R14 R15 K87 [2]
      542 SUB                              R12 R13 R14
      543 SETTABLEKS                       R12 R8 K175 ["SEARCH_BAR_WIDTH"]
      545 LOADN                            R12 16
      546 SETTABLEKS                       R12 R8 K176 ["TAB_ICON_SIZE"]
      548 LOADN                            R12 3
      549 SETTABLEKS                       R12 R8 K177 ["TAB_INNER_PADDING"]
      551 LOADN                            R12 8
      552 SETTABLEKS                       R12 R8 K178 ["TAB_OUTER_PADDING"]
      554 LOADN                            R12 380
      555 SETTABLEKS                       R12 R8 K179 ["TOOLBOX_MIN_HEIGHT"]
      557 GETTABLEKS                       R13 R8 K161 ["ASSET_HEIGHT"]
      559 MULK                             R12 R13 K180 [1.2]
      560 SETTABLEKS                       R12 R8 K181 ["DIST_FROM_BOTTOM_BEFORE_NEXT_PAGE"]
      562 LOADN                            R12 100
      563 SETTABLEKS                       R12 R8 K182 ["DEFAULT_TOOLTIP_WIDTH"]
      565 LOADN                            R12 16
      566 SETTABLEKS                       R12 R8 K183 ["SCROLLING_FRAME_VIEW_PADDING"]
      568 LOADN                            R12 30
      569 SETTABLEKS                       R12 R8 K184 ["GET_ITEMS_PAGE_SIZE"]
      571 LOADN                            R12 25
      572 SETTABLEKS                       R12 R8 K185 ["GET_ITEMS_DETAILS_PAGE_SIZE_LIMIT"]
      574 LOADN                            R12 30
      575 SETTABLEKS                       R12 R8 K186 ["GET_ITEMS_BY_CREATOR_PAGE_SIZE_LIMIT"]
      577 LOADN                            R12 50
      578 SETTABLEKS                       R12 R8 K187 ["GET_ASSET_CREATIONS_DETAILS_LIMIT"]
      580 GETIMPORT                        R12 K15 [game]
      582 LOADK                            R14 K188 ["ToolboxCreatorInventoryMaxPageSize"]
      583 LOADN                            R15 25
      584 NAMECALL                         R12 R12 K189 ["DefineFastInt"]
      586 CALL                             R12 3 1
      587 SETTABLEKS                       R12 R8 K190 ["CREATOR_INVENTORY_MAX_PAGE_SIZE"]
      589 LOADN                            R12 14
      590 SETTABLEKS                       R12 R8 K191 ["SEARCH_BAR_BUTTON_ICON_SIZE"]
      592 LOADN                            R12 28
      593 SETTABLEKS                       R12 R8 K192 ["SEARCH_BAR_BUTTON_WIDTH"]
      595 LOADN                            R12 2
      596 SETTABLEKS                       R12 R8 K193 ["SEARCH_BAR_BUTTON_INSET"]
      598 LOADN                            R12 12
      599 SETTABLEKS                       R12 R8 K194 ["INFO_BANNER_PADDING"]
      601 DUPTABLE                         R12 K201 [{["ASSET_ICON"] = 1, ["ASSET_NAME"] = 2, ["CREATOR_NAME"] = 3, ["HIGH_QUALITY_BADGE"] = 4}]
      602 SETTABLEKS                       R12 R8 K202 ["TOOLTIP_TYPE"]
      604 LOADN                            R12 72
      605 SETTABLEKS                       R12 R8 K203 ["MESSAGE_BOX_BUTTON_WIDTH"]
      607 LOADN                            R12 16
      608 SETTABLEKS                       R12 R8 K204 ["TREE_ITEM_HEIGHT"]
      610 LOADN                            R12 20
      611 SETTABLEKS                       R12 R8 K205 ["TREE_VIEW_INDENT"]
      613 LOADN                            R12 20
      614 SETTABLEKS                       R12 R8 K206 ["SEARCH_TAG_HEIGHT"]
      616 LOADN                            R12 25
      617 SETTABLEKS                       R12 R8 K207 ["CAPSULE_SLICE"]
      619 GETIMPORT                        R12 K55 [Rect.new]
      621 GETTABLEKS                       R13 R8 K207 ["CAPSULE_SLICE"]
      623 GETTABLEKS                       R14 R8 K207 ["CAPSULE_SLICE"]
      625 GETTABLEKS                       R15 R8 K207 ["CAPSULE_SLICE"]
      627 GETTABLEKS                       R16 R8 K207 ["CAPSULE_SLICE"]
      629 CALL                             R12 4 1
      630 SETTABLEKS                       R12 R8 K208 ["CAPSULE_SLICE_CENTER"]
      632 GETIMPORT                        R12 K76 [Color3.fromRGB]
      634 LOADN                            R13 216
      635 LOADN                            R14 216
      636 LOADN                            R15 216
      637 CALL                             R12 3 1
      638 SETTABLEKS                       R12 R8 K209 ["MODEL_PREVIEW_BG_COLOR"]
      640 LOADN                            R12 16
      641 SETTABLEKS                       R12 R8 K210 ["HEADER_OPTIONSBUTTON_WIDTH"]
      643 LOADN                            R12 25
      644 SETTABLEKS                       R12 R8 K211 ["HEADER_OPTIONSBUTTON_HEIGHT"]
      646 LOADN                            R12 35
      647 SETTABLEKS                       R12 R8 K212 ["SEARCH_ENTRY_HEIGHT"]
      649 LOADN                            R12 50
      650 SETTABLEKS                       R12 R8 K213 ["SEARCH_TERMS_HEIGHT"]
      652 LOADN                            R12 24
      653 SETTABLEKS                       R12 R8 K214 ["FOOTER_BUTTON_HEIGHT"]
      655 LOADN                            R12 640
      656 SETTABLEKS                       R12 R8 K215 ["ASSET_PREVIEW_MAX_WIDTH"]
      658 LOADN                            R12 800
      659 SETTABLEKS                       R12 R8 K216 ["ASSET_PREVIEW_MAX_Height"]
      661 LOADN                            R12 12
      662 SETTABLEKS                       R12 R8 K217 ["ASSET_PREVIEW_PADDING"]
      664 LOADN                            R12 28
      665 SETTABLEKS                       R12 R8 K218 ["ASSET_DESCRIPTION_HEIGHT"]
      667 LOADN                            R12 100
      668 SETTABLEKS                       R12 R8 K219 ["MINIMAL_PREVIEW_WIDTH"]
      670 LOADN                            R12 200
      671 SETTABLEKS                       R12 R8 K220 ["MINIMAL_PREVIEW_HEIGHT"]
      673 LOADN                            R12 28
      674 SETTABLEKS                       R12 R8 K221 ["MAINVIEW_BUTTON_WIDTH"]
      676 LOADN                            R12 28
      677 SETTABLEKS                       R12 R8 K222 ["MAINVIEW_BUTTON_HEIGHT"]
      679 LOADN                            R12 36
      680 SETTABLEKS                       R12 R8 K223 ["TAB_WIDGET_HEIGHT"]
      682 LOADN                            R12 18
      683 SETTABLEKS                       R12 R8 K224 ["PERMISSIONS_TAB_LIST_PADDING"]
      685 LOADN                            R12 24
      686 SETTABLEKS                       R12 R8 K225 ["PERMISSIONS_UI_EDGE_PADDING"]
      688 LOADN                            R12 30
      689 SETTABLEKS                       R12 R8 K226 ["VERSIONS_TITLE_HEIGHT"]
      691 LOADN                            R12 80
      692 SETTABLEKS                       R12 R8 K227 ["VERSIONS_ITEM_HEIGHT"]
      694 LOADN                            R12 60
      695 SETTABLEKS                       R12 R8 K228 ["VERSIONS_ROW_HEIGHT"]
      697 LOADN                            R12 95
      698 SETTABLEKS                       R12 R8 K229 ["VERSIONS_CHARS_PER_LINE"]
      700 LOADN                            R12 20
      701 SETTABLEKS                       R12 R8 K230 ["VERSIONS_LINE_HEIGHT"]
      703 LOADN                            R12 200
      704 SETTABLEKS                       R12 R8 K231 ["VERSIONS_INPUT_ROW_HEIGHT"]
      706 LOADN                            R12 10
      707 SETTABLEKS                       R12 R8 K232 ["VERSIONS_ROWS_PER_PAGE"]
      709 DUPTABLE                         R12 K247 [{["SIZE"], ["BUTTON_SIZE"], ["BUTTON_PADDING"] = 20, ["IMAGE_SIZE"], ["PROMPT_SIZE"], ["HEADER_SIZE"], ["DETAILS_SIZE"], ["DETAILS_POSITION"], ["BALANCE_SIZE"], ["BALANCE_POSITION"], ["BALANCE_PADDING"], ["ROBUX_SIZE"], ["SCRIPT_SIZE"]}]
      710 GETIMPORT                        R13 K249 [Vector2.new]
      712 LOADN                            R14 400
      713 LOADN                            R15 186
      714 CALL                             R13 2 1
      715 SETTABLEKS                       R13 R12 K233 ["SIZE"]
      717 GETIMPORT                        R13 K249 [Vector2.new]
      719 LOADN                            R14 120
      720 LOADN                            R15 32
      721 CALL                             R13 2 1
      722 SETTABLEKS                       R13 R12 K234 ["BUTTON_SIZE"]
      724 GETIMPORT                        R13 K156 [UDim2.fromOffset]
      726 LOADN                            R14 40
      727 LOADN                            R15 40
      728 CALL                             R13 2 1
      729 SETTABLEKS                       R13 R12 K237 ["IMAGE_SIZE"]
      731 GETIMPORT                        R13 K156 [UDim2.fromOffset]
      733 LOADN                            R14 260
      734 LOADN                            R15 40
      735 CALL                             R13 2 1
      736 SETTABLEKS                       R13 R12 K238 ["PROMPT_SIZE"]
      738 GETIMPORT                        R13 K250 [UDim2.new]
      740 LOADN                            R14 1
      741 LOADN                            R15 0
      742 LOADN                            R16 0
      743 LOADN                            R17 18
      744 CALL                             R13 4 1
      745 SETTABLEKS                       R13 R12 K239 ["HEADER_SIZE"]
      747 GETIMPORT                        R13 K250 [UDim2.new]
      749 LOADN                            R14 1
      750 LOADN                            R15 0
      751 LOADN                            R16 0
      752 LOADN                            R17 40
      753 CALL                             R13 4 1
      754 SETTABLEKS                       R13 R12 K240 ["DETAILS_SIZE"]
      756 GETIMPORT                        R13 K156 [UDim2.fromOffset]
      758 LOADN                            R14 0
      759 LOADN                            R15 56
      760 CALL                             R13 2 1
      761 SETTABLEKS                       R13 R12 K241 ["DETAILS_POSITION"]
      763 GETIMPORT                        R13 K156 [UDim2.fromOffset]
      765 LOADN                            R14 260
      766 LOADN                            R15 18
      767 CALL                             R13 2 1
      768 SETTABLEKS                       R13 R12 K242 ["BALANCE_SIZE"]
      770 GETIMPORT                        R13 K250 [UDim2.new]
      772 LOADN                            R14 1
      773 LOADN                            R15 0
      774 LOADN                            R16 0
      775 LOADN                            R17 64
      776 CALL                             R13 4 1
      777 SETTABLEKS                       R13 R12 K243 ["BALANCE_POSITION"]
      779 GETIMPORT                        R13 K252 [UDim.new]
      781 LOADN                            R14 0
      782 LOADN                            R15 3
      783 CALL                             R13 2 1
      784 SETTABLEKS                       R13 R12 K244 ["BALANCE_PADDING"]
      786 GETIMPORT                        R13 K156 [UDim2.fromOffset]
      788 LOADN                            R14 16
      789 LOADN                            R15 16
      790 CALL                             R13 2 1
      791 SETTABLEKS                       R13 R12 K245 ["ROBUX_SIZE"]
      793 GETIMPORT                        R13 K156 [UDim2.fromOffset]
      795 LOADN                            R14 12
      796 LOADN                            R15 12
      797 CALL                             R13 2 1
      798 SETTABLEKS                       R13 R12 K246 ["SCRIPT_SIZE"]
      800 SETTABLEKS                       R12 R8 K253 ["Dialog"]
      802 LOADN                            R12 0
      803 SETTABLEKS                       R12 R8 K254 ["MIN_AUDIO_SEARCH_DURATION"]
      805 LOADN                            R12 420
      806 SETTABLEKS                       R12 R8 K255 ["MAX_AUDIO_SEARCH_DURATION"]
      808 DUPTABLE                         R12 K260 [{["KEYWORD"] = "keyword", ["CATEGORY"] = "category"}]
      809 SETTABLEKS                       R12 R8 K261 ["SEARCH_SOURCE"]
      811 MOVE                             R12 R4
      812 CALL                             R12 0 1
      813 JUMPIFNOT                        R12 ; [+4]
      814 MOVE                             R12 R5
      815 CALL                             R12 0 1
      816 SETTABLEKS                       R12 R8 K255 ["MAX_AUDIO_SEARCH_DURATION"]
      818 LOADN                            R12 30
      819 SETTABLEKS                       R12 R8 K262 ["TOOLBOX_ITEM_SEARCH_LIMIT"]
      821 LOADK                            R12 K263 ["https://www.roblox.com/develop/library?CatalogContext=2&SortAggregation=5&LegendExpanded=true&Category=7"]
      822 SETTABLEKS                       R12 R8 K264 ["PLUGIN_LIBRARY_URL"]
      824 LOADN                            R12 30
      825 SETTABLEKS                       R12 R8 K265 ["AUDIO_TABS_HEIGHT"]
      827 LOADN                            R12 40
      828 SETTABLEKS                       R12 R8 K266 ["AUDIO_CATEGORY_HEIGHT"]
      830 LOADN                            R12 11
      831 SETTABLEKS                       R12 R8 K267 ["LOAD_SCROLL_PADDING"]
      833 LOADK                            R12 K268 ["OpenToolboxMarketplaceView"]
      834 SETTABLEKS                       R12 R8 K269 ["OPEN_MARKETPLACE_VIEW_FOR_ASSET_TYPE"]
      836 DUPTABLE                         R12 K280 [{["COLUMNS"], ["ICON_SIZE"] = 18, ["ROW_HEIGHT"] = 30, ["EXPANDED_ROW_HEIGHT"] = 121, ["LEFT_RIGHT_PADDING"], ["TOP_BUTTON_PADDING"], ["BORDER_SIZE"]}]
      837 DUPTABLE                         R13 K287 [{["ICON"] = 0, ["TITLE"] = 1, ["CREATOR"] = 2, ["TAGS"] = 3, ["LENGTH"] = 4}]
      838 SETTABLEKS                       R13 R12 K270 ["COLUMNS"]
      840 MOVE                             R14 R2
      841 CALL                             R14 0 1
      842 JUMPIFNOT                        R14 ; [+2]
      843 LOADNIL                          R13
      844 JUMP                             ; [+1]
      845 LOADN                            R13 10
      846 SETTABLEKS                       R13 R12 K277 ["LEFT_RIGHT_PADDING"]
      848 MOVE                             R14 R2
      849 CALL                             R14 0 1
      850 JUMPIFNOT                        R14 ; [+2]
      851 LOADNIL                          R13
      852 JUMP                             ; [+1]
      853 LOADN                            R13 6
      854 SETTABLEKS                       R13 R12 K278 ["TOP_BUTTON_PADDING"]
      856 MOVE                             R14 R2
      857 CALL                             R14 0 1
      858 JUMPIFNOT                        R14 ; [+2]
      859 LOADNIL                          R13
      860 JUMP                             ; [+1]
      861 LOADN                            R13 2
      862 SETTABLEKS                       R13 R12 K279 ["BORDER_SIZE"]
      864 SETTABLEKS                       R12 R8 K288 ["AUDIO_ROW"]
      866 MOVE                             R12 R1
      867 CALL                             R12 0 1
      868 JUMPIFNOT                        R12 ; [+6]
      869 DUPTABLE                         R12 K292 [{["ICON_SIZE"] = 14, ["LEFT_MOST_PADDING"] = 5}]
      870 SETTABLEKS                       R12 R8 K293 ["ASSET_ROW"]
      872 DUPTABLE                         R12 K297 [{["ICON"] = "ICON", ["NAME"] = "NAME", ["CREATOR"] = "CREATOR", ["DATE_CREATED"] = "DATE_CREATED", ["DATE_UPDATED"] = "DATE_UPDATED"}]
      873 SETTABLEKS                       R12 R8 K298 ["ASSET_ROW_COLUMNS"]
      875 MOVE                             R12 R1
      876 CALL                             R12 0 1
      877 JUMPIF                           R12 ; [+3]
      878 MOVE                             R12 R2
      879 CALL                             R12 0 1
      880 JUMPIFNOT                        R12 ; [+3]
      881 DUPTABLE                         R12 K301 [{["BORDER_SIZE"] = 2, ["LEFT_RIGHT_PADDING"] = 10, ["TOP_BUTTON_PADDING"] = 6}]
      882 SETTABLEKS                       R12 R8 K302 ["ITEM_ROW"]
      884 DUPTABLE                         R12 K313 [{["ARTIST"] = "artist", ["CATEGORIES"] = "categories", ["GENRE"] = "genre", ["ALBUM"] = "album", ["AUDIO_TYPE"] = "audioType"}]
      885 SETTABLEKS                       R12 R8 K314 ["ADDITIONAL_AUDIO_SEARCH_KEYS"]
      887 DUPTABLE                         R12 K316 [{["RobloxGlobal"] = "RobloxGlobal"}]
      888 SETTABLEKS                       R12 R8 K317 ["DataSharingLicenseTypes"]
      890 LOADK                            R12 K318 ["discoverNewAudio"]
      891 SETTABLEKS                       R12 R8 K319 ["DISCOVER_NEW_AUDIO_SWIMLANE_NAME"]
      893 NEWTABLE                         R12 0 4
      895 LOADK                            R13 K320 ["todays-new-music"]
      896 LOADK                            R14 K321 ["trending-music"]
      897 LOADK                            R15 K322 ["trending-sfx"]
      898 LOADK                            R16 K323 ["distrokid-hits"]
      899 SETLIST                          R12 R13 4 [1]
      901 SETTABLEKS                       R12 R8 K324 ["DISCOVER_NEW_AUDIO_SWIMLANE_TILES"]
      903 DUPTABLE                         R12 K329 [{["Studio"] = "studio", ["WebView"] = "webview"}]
      904 SETTABLEKS                       R12 R8 K330 ["ANALYTICS_TARGET"]
      906 MOVE                             R12 R3
      907 MOVE                             R13 R8
      908 LOADK                            R14 K331 ["Constants"]
      909 CALL                             R12 2 -1
      910 RETURN                           R12 -1
