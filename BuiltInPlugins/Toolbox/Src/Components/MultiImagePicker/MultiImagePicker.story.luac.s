PROTO_0:
        0 NEWTABLE                         R0 0 3
        2 LOADK                            R1 K0 ["jpg"]
        3 LOADK                            R2 K1 ["jpeg"]
        4 LOADK                            R3 K2 ["png"]
        5 SETLIST                          R0 R1 3 [1]
        7 GETUPVAL                         R1 0
        8 MOVE                             R3 R0
        9 NAMECALL                         R1 R1 K3 ["PromptImportFiles"]
       11 CALL                             R1 2 1
       12 NEWTABLE                         R2 0 0
       14 NEWTABLE                         R3 0 0
       16 JUMPIFNOT                        R1 ; [+43]
       17 LENGTH                           R4 R1
       18 LOADN                            R5 0
       19 JUMPIFNOTLT                      R5 R4 ; [+40]
       21 GETIMPORT                        R4 K5 [ipairs]
       23 MOVE                             R5 R1
       24 CALL                             R4 1 3
       25 FORGPREP_INEXT                   R4
       26 GETTABLEKS                       R9 R8 K6 ["Size"]
       28 GETUPVAL                         R10 1
       29 JUMPIFNOTLT                      R10 R9 ; [+10]
       31 GETTABLEKS                       R11 R8 K7 ["Name"]
       33 FASTCALL2                        TABLE_INSERT R2 R11 ; [+4]
       35 MOVE                             R10 R2
       36 GETIMPORT                        R9 K10 [table.insert]
       38 CALL                             R9 2 0
       39 JUMP                             ; [+7]
       40 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       42 MOVE                             R10 R3
       43 MOVE                             R11 R8
       44 GETIMPORT                        R9 K10 [table.insert]
       46 CALL                             R9 2 0
       47 FORGLOOP                         R4 2 [inext] ; [-22]
       49 GETIMPORT                        R4 K12 [next]
       51 MOVE                             R5 R2
       52 CALL                             R4 1 1
       53 JUMPIFEQKNIL                     R4 ; [+5]
       55 GETIMPORT                        R4 K14 [print]
       57 LOADK                            R5 K15 ["thumbnail rejected"]
       58 CALL                             R4 1 0
       59 RETURN                           R3 1
       60 LOADNIL                          R4
       61 RETURN                           R4 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+40]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 NEWTABLE                         R3 0 0
        7 CALL                             R1 2 1
        8 GETUPVAL                         R2 3
        9 GETUPVAL                         R3 4
       10 NEWTABLE                         R4 0 0
       12 CALL                             R2 2 1
       13 GETIMPORT                        R3 K1 [pairs]
       15 MOVE                             R4 R0
       16 CALL                             R3 1 3
       17 FORGPREP_NEXT                    R3
       18 NAMECALL                         R8 R7 K2 ["GetTemporaryId"]
       20 CALL                             R8 1 1
       21 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       23 MOVE                             R10 R2
       24 MOVE                             R11 R8
       25 GETIMPORT                        R9 K5 [table.insert]
       27 CALL                             R9 2 0
       28 DUPTABLE                         R9 K8 [{"asset", "tempId"}]
       29 SETTABLEKS                       R7 R9 K6 ["asset"]
       31 SETTABLEKS                       R8 R9 K7 ["tempId"]
       33 SETTABLE                         R9 R1 R8
       34 FORGLOOP                         R3 2 ; [-17]
       36 SETUPVAL                         R1 2
       37 SETUPVAL                         R2 4
       38 GETIMPORT                        R3 K10 [print]
       40 LOADK                            R4 K11 ["thumbnail state now is:"]
       41 GETUPVAL                         R5 2
       42 CALL                             R3 2 0
       43 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R0 K1 [print]
        2 LOADK                            R1 K2 ["thumbnails changed"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R0 K1 [print]
        2 LOADK                            R1 K2 ["thumbnail order changed"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_4:
        0 JUMPIFEQKNIL                     R4 ; [+3]
        2 MOVE                             R7 R4
        3 JUMP                             ; [+1]
        4 LOADB                            R7 0
        5 DUPTABLE                         R8 K7 [{"id", "altText", "approved", "imageId", "isModerated", "videoHash", "videoTitle"}]
        6 SETTABLEKS                       R0 R8 K0 ["id"]
        8 JUMPIFEQKNIL                     R1 ; [+3]
       10 MOVE                             R9 R1
       11 JUMP                             ; [+1]
       12 LOADNIL                          R9
       13 SETTABLEKS                       R9 R8 K1 ["altText"]
       15 JUMPIFEQKNIL                     R2 ; [+3]
       17 MOVE                             R9 R2
       18 JUMP                             ; [+1]
       19 LOADB                            R9 1
       20 SETTABLEKS                       R9 R8 K2 ["approved"]
       22 JUMPIFEQKNIL                     R3 ; [+3]
       24 MOVE                             R9 R3
       25 JUMP                             ; [+1]
       26 MOVE                             R9 R0
       27 SETTABLEKS                       R9 R8 K3 ["imageId"]
       29 SETTABLEKS                       R7 R8 K4 ["isModerated"]
       31 JUMPIFEQKNIL                     R5 ; [+3]
       33 MOVE                             R9 R5
       34 JUMP                             ; [+1]
       35 LOADNIL                          R9
       36 SETTABLEKS                       R9 R8 K5 ["videoHash"]
       38 JUMPIFEQKNIL                     R6 ; [+3]
       40 MOVE                             R9 R6
       41 JUMP                             ; [+1]
       42 LOADNIL                          R9
       43 SETTABLEKS                       R9 R8 K6 ["videoTitle"]
       45 RETURN                           R8 1

PROTO_5:
        0 DUPTABLE                         R1 K2 [{"name", "story"}]
        1 GETTABLEKS                       R2 R0 K0 ["name"]
        3 SETTABLEKS                       R2 R1 K0 ["name"]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K3 ["createElement"]
        8 GETUPVAL                         R3 1
        9 NEWTABLE                         R4 0 0
       11 DUPTABLE                         R5 K5 [{"MultiImagePicker"}]
       12 GETTABLEKS                       R6 R0 K1 ["story"]
       14 SETTABLEKS                       R6 R5 K4 ["MultiImagePicker"]
       16 CALL                             R2 3 1
       17 SETTABLEKS                       R2 R1 K1 ["story"]
       19 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Framework"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Roact"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R4 R2 K9 ["Util"]
       21 GETTABLEKS                       R4 R4 K10 ["LayoutOrderIterator"]
       23 GETIMPORT                        R5 K6 [require]
       25 GETTABLEKS                       R6 R0 K11 ["Src"]
       27 GETTABLEKS                       R6 R6 K9 ["Util"]
       29 GETTABLEKS                       R6 R6 K12 ["getFileMaxSizeBytesOrDefault"]
       31 CALL                             R5 1 1
       32 GETIMPORT                        R6 K6 [require]
       34 GETTABLEKS                       R7 R1 K13 ["Dash"]
       36 CALL                             R6 1 1
       37 GETTABLEKS                       R7 R6 K14 ["append"]
       39 GETTABLEKS                       R8 R6 K15 ["join"]
       41 GETTABLEKS                       R9 R6 K16 ["keys"]
       43 GETTABLEKS                       R10 R6 K17 ["map"]
       45 GETIMPORT                        R11 K19 [game]
       47 LOADK                            R13 K20 ["StudioService"]
       48 NAMECALL                         R11 R11 K21 ["GetService"]
       50 CALL                             R11 2 1
       51 MOVE                             R12 R5
       52 CALL                             R12 0 1
       53 GETIMPORT                        R13 K6 [require]
       55 GETTABLEKS                       R14 R0 K22 ["Stories"]
       57 GETTABLEKS                       R14 R14 K23 ["ToolboxStoryWrapper"]
       59 CALL                             R13 1 1
       60 GETIMPORT                        R14 K6 [require]
       62 GETIMPORT                        R15 K1 [script]
       64 GETTABLEKS                       R15 R15 K24 ["Parent"]
       66 CALL                             R14 1 1
       67 DUPCLOSURE                       R15 K25 [PROTO_0]
       68 CAPTURE                          VAL R11
       69 CAPTURE                          VAL R12
       70 NEWTABLE                         R16 0 0
       72 NEWTABLE                         R17 0 0
       74 NEWCLOSURE                       R18 P1
       75 CAPTURE                          VAL R15
       76 CAPTURE                          VAL R8
       77 CAPTURE                          REF R16
       78 CAPTURE                          VAL R7
       79 CAPTURE                          REF R17
       80 DUPCLOSURE                       R19 K26 [PROTO_2]
       81 DUPCLOSURE                       R20 K27 [PROTO_3]
       82 DUPCLOSURE                       R21 K28 [PROTO_4]
       83 NEWTABLE                         R22 0 5
       85 DUPTABLE                         R23 K40 [{["id"] = 11457774193, ["altText"] = , ["approved"] = True, ["imageId"] = 11457774193, ["isModerated"] = False, ["videoHash"] = , ["videoTitle"] = }]
       86 DUPTABLE                         R24 K42 [{["id"] = 10979850405, ["altText"] = , ["approved"] = True, ["imageId"] = 10979850405, ["isModerated"] = False, ["videoHash"] = , ["videoTitle"] = }]
       87 DUPTABLE                         R25 K44 [{["id"] = 11114178824, ["altText"] = , ["approved"] = True, ["imageId"] = 11114178824, ["isModerated"] = False, ["videoHash"] = , ["videoTitle"] = }]
       88 DUPTABLE                         R26 K46 [{["id"] = 11187570100, ["altText"] = , ["approved"] = True, ["imageId"] = 11187570100, ["isModerated"] = False, ["videoHash"] = , ["videoTitle"] = }]
       89 DUPTABLE                         R27 K48 [{["id"] = 11260544390, ["altText"] = , ["approved"] = True, ["imageId"] = 11260544390, ["isModerated"] = False, ["videoHash"] = , ["videoTitle"] = }]
       90 SETLIST                          R22 R23 5 [1]
       92 MOVE                             R23 R9
       93 MOVE                             R24 R22
       94 CALL                             R23 1 1
       95 NEWTABLE                         R24 0 2
       97 DUPTABLE                         R25 K52 [{["id"] = 1, ["altText"] = , ["approved"] = True, ["imageId"] = 1, ["isModerated"] = False, ["videoHash"] = "wBYjsROAy5w", ["videoTitle"] = "RDC 2022 Intro"}]
       98 DUPTABLE                         R26 K56 [{["id"] = 2, ["altText"] = , ["approved"] = False, ["imageId"] = 2, ["isModerated"] = False, ["videoHash"] = "_EPelwsaF9E", ["videoTitle"] = "Roblox 2021 Cinematic"}]
       99 SETLIST                          R24 R25 2 [1]
      101 MOVE                             R25 R9
      102 MOVE                             R26 R24
      103 CALL                             R25 1 1
      104 NEWTABLE                         R26 0 4
      106 DUPTABLE                         R27 K57 [{["id"] = 11457774193, ["altText"] = , ["approved"] = True, ["imageId"] = 11457774193, ["isModerated"] = True, ["videoHash"] = , ["videoTitle"] = }]
      107 DUPTABLE                         R28 K44 [{["id"] = 11114178824, ["altText"] = , ["approved"] = True, ["imageId"] = 11114178824, ["isModerated"] = False, ["videoHash"] = , ["videoTitle"] = }]
      108 DUPTABLE                         R29 K58 [{["id"] = 11260544390, ["altText"] = , ["approved"] = False, ["imageId"] = 11260544390, ["isModerated"] = True, ["videoHash"] = , ["videoTitle"] = }]
      109 DUPTABLE                         R30 K60 [{["id"] = 11647696560, ["altText"] = , ["approved"] = False, ["imageId"] = 11647696560, ["isModerated"] = False, ["videoHash"] = , ["videoTitle"] = }]
      110 SETLIST                          R26 R27 4 [1]
      112 MOVE                             R27 R9
      113 MOVE                             R28 R26
      114 CALL                             R27 1 1
      115 GETTABLEKS                       R28 R4 K61 ["new"]
      117 CALL                             R28 0 1
      118 NEWTABLE                         R29 0 8
      120 DUPTABLE                         R30 K65 [{["name"] = "Empty MultiImagePicker", ["story"]}]
      121 GETTABLEKS                       R31 R3 K66 ["createElement"]
      123 MOVE                             R32 R14
      124 DUPTABLE                         R33 K78 [{["AddThumbnail"], ["AltTextError"], ["Enabled"] = True, ["ErrorMessage"] = , ["IsVideoAllowed"] = True, ["LayoutOrder"], ["Notes"] = , ["Order"], ["Thumbnails"], ["ThumbnailsChanged"], ["ThumbnailOrderChanged"]}]
      125 SETTABLEKS                       R18 R33 K67 ["AddThumbnail"]
      127 DUPTABLE                         R34 K80 [{["ErrorMessage"] = "Alt text error"}]
      128 SETTABLEKS                       R34 R33 K68 ["AltTextError"]
      130 NAMECALL                         R34 R28 K81 ["getNextOrder"]
      132 CALL                             R34 1 1
      133 SETTABLEKS                       R34 R33 K72 ["LayoutOrder"]
      135 SETTABLEKS                       R17 R33 K74 ["Order"]
      137 SETTABLEKS                       R16 R33 K75 ["Thumbnails"]
      139 SETTABLEKS                       R19 R33 K76 ["ThumbnailsChanged"]
      141 SETTABLEKS                       R20 R33 K77 ["ThumbnailOrderChanged"]
      143 CALL                             R31 2 1
      144 SETTABLEKS                       R31 R30 K64 ["story"]
      146 DUPTABLE                         R31 K83 [{["name"] = "MultiImagePicker with title hidden", ["story"]}]
      147 GETTABLEKS                       R32 R3 K66 ["createElement"]
      149 MOVE                             R33 R14
      150 DUPTABLE                         R34 K85 [{["AddThumbnail"], ["AltTextError"], ["Enabled"] = True, ["ErrorMessage"] = , ["IsVideoAllowed"] = True, ["LayoutOrder"], ["Notes"] = , ["Order"], ["ShowTitle"] = False, ["Thumbnails"], ["ThumbnailsChanged"], ["ThumbnailOrderChanged"]}]
      151 SETTABLEKS                       R18 R34 K67 ["AddThumbnail"]
      153 DUPTABLE                         R35 K80 [{["ErrorMessage"] = "Alt text error"}]
      154 SETTABLEKS                       R35 R34 K68 ["AltTextError"]
      156 NAMECALL                         R35 R28 K81 ["getNextOrder"]
      158 CALL                             R35 1 1
      159 SETTABLEKS                       R35 R34 K72 ["LayoutOrder"]
      161 SETTABLEKS                       R17 R34 K74 ["Order"]
      163 SETTABLEKS                       R16 R34 K75 ["Thumbnails"]
      165 SETTABLEKS                       R19 R34 K76 ["ThumbnailsChanged"]
      167 SETTABLEKS                       R20 R34 K77 ["ThumbnailOrderChanged"]
      169 CALL                             R32 2 1
      170 SETTABLEKS                       R32 R31 K64 ["story"]
      172 DUPTABLE                         R32 K87 [{["name"] = "MultiImagePicker with smaller thumbnails", ["story"]}]
      173 GETTABLEKS                       R33 R3 K66 ["createElement"]
      175 MOVE                             R34 R14
      176 DUPTABLE                         R35 K89 [{["AddThumbnail"], ["AltTextError"], ["Enabled"] = True, ["ErrorMessage"] = , ["IsVideoAllowed"] = True, ["LayoutOrder"], ["Notes"] = , ["Order"], ["ThumbnailSize"], ["Thumbnails"], ["ThumbnailsChanged"], ["ThumbnailOrderChanged"]}]
      177 SETTABLEKS                       R18 R35 K67 ["AddThumbnail"]
      179 DUPTABLE                         R36 K80 [{["ErrorMessage"] = "Alt text error"}]
      180 SETTABLEKS                       R36 R35 K68 ["AltTextError"]
      182 NAMECALL                         R36 R28 K81 ["getNextOrder"]
      184 CALL                             R36 1 1
      185 SETTABLEKS                       R36 R35 K72 ["LayoutOrder"]
      187 SETTABLEKS                       R17 R35 K74 ["Order"]
      189 GETIMPORT                        R36 K91 [UDim2.new]
      191 LOADN                            R37 0
      192 LOADN                            R38 185
      193 LOADN                            R39 0
      194 LOADN                            R40 104
      195 CALL                             R36 4 1
      196 SETTABLEKS                       R36 R35 K88 ["ThumbnailSize"]
      198 SETTABLEKS                       R16 R35 K75 ["Thumbnails"]
      200 SETTABLEKS                       R19 R35 K76 ["ThumbnailsChanged"]
      202 SETTABLEKS                       R20 R35 K77 ["ThumbnailOrderChanged"]
      204 CALL                             R33 2 1
      205 SETTABLEKS                       R33 R32 K64 ["story"]
      207 DUPTABLE                         R33 K93 [{["name"] = "Five Thumbnails in MultiImagePicker (Nonupdateable)", ["story"]}]
      208 GETTABLEKS                       R34 R3 K66 ["createElement"]
      210 MOVE                             R35 R14
      211 DUPTABLE                         R36 K78 [{["AddThumbnail"], ["AltTextError"], ["Enabled"] = True, ["ErrorMessage"] = , ["IsVideoAllowed"] = True, ["LayoutOrder"], ["Notes"] = , ["Order"], ["Thumbnails"], ["ThumbnailsChanged"], ["ThumbnailOrderChanged"]}]
      212 SETTABLEKS                       R18 R36 K67 ["AddThumbnail"]
      214 DUPTABLE                         R37 K95 [{["ThumbnailId"] = , ["ErrorMessage"] = "Alt text error"}]
      215 SETTABLEKS                       R37 R36 K68 ["AltTextError"]
      217 NAMECALL                         R37 R28 K81 ["getNextOrder"]
      219 CALL                             R37 1 1
      220 SETTABLEKS                       R37 R36 K72 ["LayoutOrder"]
      222 SETTABLEKS                       R23 R36 K74 ["Order"]
      224 SETTABLEKS                       R22 R36 K75 ["Thumbnails"]
      226 SETTABLEKS                       R19 R36 K76 ["ThumbnailsChanged"]
      228 SETTABLEKS                       R20 R36 K77 ["ThumbnailOrderChanged"]
      230 CALL                             R34 2 1
      231 SETTABLEKS                       R34 R33 K64 ["story"]
      233 DUPTABLE                         R34 K97 [{["name"] = "Thumbnails with alt text hidden in MultiImagePicker (Nonupdateable)", ["story"]}]
      234 GETTABLEKS                       R35 R3 K66 ["createElement"]
      236 MOVE                             R36 R14
      237 DUPTABLE                         R37 K99 [{["AddThumbnail"], ["AltTextError"], ["Enabled"] = True, ["ErrorMessage"] = , ["IsVideoAllowed"] = True, ["LayoutOrder"], ["Notes"] = , ["Order"], ["ShowAltText"] = False, ["Thumbnails"], ["ThumbnailsChanged"], ["ThumbnailOrderChanged"]}]
      238 SETTABLEKS                       R18 R37 K67 ["AddThumbnail"]
      240 DUPTABLE                         R38 K95 [{["ThumbnailId"] = , ["ErrorMessage"] = "Alt text error"}]
      241 SETTABLEKS                       R38 R37 K68 ["AltTextError"]
      243 NAMECALL                         R38 R28 K81 ["getNextOrder"]
      245 CALL                             R38 1 1
      246 SETTABLEKS                       R38 R37 K72 ["LayoutOrder"]
      248 SETTABLEKS                       R23 R37 K74 ["Order"]
      250 SETTABLEKS                       R22 R37 K75 ["Thumbnails"]
      252 SETTABLEKS                       R19 R37 K76 ["ThumbnailsChanged"]
      254 SETTABLEKS                       R20 R37 K77 ["ThumbnailOrderChanged"]
      256 CALL                             R35 2 1
      257 SETTABLEKS                       R35 R34 K64 ["story"]
      259 DUPTABLE                         R35 K101 [{["name"] = "Video thumbnails in MultiImagePicker (Nonupdateable) with IsVideoAllowed = false", ["story"]}]
      260 GETTABLEKS                       R36 R3 K66 ["createElement"]
      262 MOVE                             R37 R14
      263 DUPTABLE                         R38 K102 [{["AddThumbnail"], ["AltTextError"], ["Enabled"] = True, ["ErrorMessage"] = , ["IsVideoAllowed"] = False, ["LayoutOrder"], ["Notes"] = , ["Order"], ["Thumbnails"], ["ThumbnailsChanged"], ["ThumbnailOrderChanged"]}]
      264 SETTABLEKS                       R18 R38 K67 ["AddThumbnail"]
      266 DUPTABLE                         R39 K95 [{["ThumbnailId"] = , ["ErrorMessage"] = "Alt text error"}]
      267 SETTABLEKS                       R39 R38 K68 ["AltTextError"]
      269 NAMECALL                         R39 R28 K81 ["getNextOrder"]
      271 CALL                             R39 1 1
      272 SETTABLEKS                       R39 R38 K72 ["LayoutOrder"]
      274 SETTABLEKS                       R25 R38 K74 ["Order"]
      276 SETTABLEKS                       R24 R38 K75 ["Thumbnails"]
      278 SETTABLEKS                       R19 R38 K76 ["ThumbnailsChanged"]
      280 SETTABLEKS                       R20 R38 K77 ["ThumbnailOrderChanged"]
      282 CALL                             R36 2 1
      283 SETTABLEKS                       R36 R35 K64 ["story"]
      285 DUPTABLE                         R36 K104 [{["name"] = "Video thumbnails in MultiImagePicker (Nonupdateable) with IsVideoAllowed = true", ["story"]}]
      286 GETTABLEKS                       R37 R3 K66 ["createElement"]
      288 MOVE                             R38 R14
      289 DUPTABLE                         R39 K78 [{["AddThumbnail"], ["AltTextError"], ["Enabled"] = True, ["ErrorMessage"] = , ["IsVideoAllowed"] = True, ["LayoutOrder"], ["Notes"] = , ["Order"], ["Thumbnails"], ["ThumbnailsChanged"], ["ThumbnailOrderChanged"]}]
      290 SETTABLEKS                       R18 R39 K67 ["AddThumbnail"]
      292 DUPTABLE                         R40 K95 [{["ThumbnailId"] = , ["ErrorMessage"] = "Alt text error"}]
      293 SETTABLEKS                       R40 R39 K68 ["AltTextError"]
      295 NAMECALL                         R40 R28 K81 ["getNextOrder"]
      297 CALL                             R40 1 1
      298 SETTABLEKS                       R40 R39 K72 ["LayoutOrder"]
      300 SETTABLEKS                       R25 R39 K74 ["Order"]
      302 SETTABLEKS                       R24 R39 K75 ["Thumbnails"]
      304 SETTABLEKS                       R19 R39 K76 ["ThumbnailsChanged"]
      306 SETTABLEKS                       R20 R39 K77 ["ThumbnailOrderChanged"]
      308 CALL                             R37 2 1
      309 SETTABLEKS                       R37 R36 K64 ["story"]
      311 DUPTABLE                         R37 K106 [{["name"] = "Some moderated thumbnails in MultiImagePicker", ["story"]}]
      312 GETTABLEKS                       R38 R3 K66 ["createElement"]
      314 MOVE                             R39 R14
      315 DUPTABLE                         R40 K78 [{["AddThumbnail"], ["AltTextError"], ["Enabled"] = True, ["ErrorMessage"] = , ["IsVideoAllowed"] = True, ["LayoutOrder"], ["Notes"] = , ["Order"], ["Thumbnails"], ["ThumbnailsChanged"], ["ThumbnailOrderChanged"]}]
      316 SETTABLEKS                       R18 R40 K67 ["AddThumbnail"]
      318 DUPTABLE                         R41 K95 [{["ThumbnailId"] = , ["ErrorMessage"] = "Alt text error"}]
      319 SETTABLEKS                       R41 R40 K68 ["AltTextError"]
      321 NAMECALL                         R41 R28 K81 ["getNextOrder"]
      323 CALL                             R41 1 1
      324 SETTABLEKS                       R41 R40 K72 ["LayoutOrder"]
      326 SETTABLEKS                       R27 R40 K74 ["Order"]
      328 SETTABLEKS                       R26 R40 K75 ["Thumbnails"]
      330 SETTABLEKS                       R19 R40 K76 ["ThumbnailsChanged"]
      332 SETTABLEKS                       R20 R40 K77 ["ThumbnailOrderChanged"]
      334 CALL                             R38 2 1
      335 SETTABLEKS                       R38 R37 K64 ["story"]
      337 SETLIST                          R29 R30 8 [1]
      339 DUPTABLE                         R30 K108 [{"stories"}]
      340 MOVE                             R31 R10
      341 MOVE                             R32 R29
      342 DUPCLOSURE                       R33 K109 [PROTO_5]
      343 CAPTURE                          VAL R3
      344 CAPTURE                          VAL R13
      345 CALL                             R31 2 1
      346 SETTABLEKS                       R31 R30 K107 ["stories"]
      348 CLOSEUPVALS                      R16
      349 RETURN                           R30 1
