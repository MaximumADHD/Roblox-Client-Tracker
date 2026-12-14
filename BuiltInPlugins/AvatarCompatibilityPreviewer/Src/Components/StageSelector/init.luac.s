PROTO_0:
        0 MOVE                             R4 R1
        1 NAMECALL                         R2 R0 K0 ["FindFirstChild"]
        3 CALL                             R2 2 1
        4 JUMPIFNOT                        R2 ; [+8]
        5 LOADK                            R5 K1 ["NumberValue"]
        6 NAMECALL                         R3 R2 K2 ["IsA"]
        8 CALL                             R3 2 1
        9 JUMPIFNOT                        R3 ; [+3]
       10 GETTABLEKS                       R3 R2 K3 ["Value"]
       12 RETURN                           R3 1
       13 LOADN                            R3 1
       14 RETURN                           R3 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setFoundationMenuOpen"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["enabled"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["setStage"]
        2 LOADK                            R3 K1 ["CheckBody"]
        3 NAMECALL                         R0 R0 K2 ["report"]
        5 CALL                             R0 3 0
        6 GETUPVAL                         R0 1
        7 GETTABLEKS                       R0 R0 K3 ["SetStage"]
        9 LOADK                            R1 K1 ["CheckBody"]
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["setStage"]
        2 LOADK                            R3 K1 ["CheckFace"]
        3 NAMECALL                         R0 R0 K2 ["report"]
        5 CALL                             R0 3 0
        6 GETUPVAL                         R0 1
        7 GETTABLEKS                       R0 R0 K3 ["SetStage"]
        9 LOADK                            R1 K1 ["CheckFace"]
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["testInExperience"]
        2 NAMECALL                         R0 R0 K1 ["report"]
        4 CALL                             R0 2 0
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K2 ["test"]
        8 GETUPVAL                         R1 2
        9 GETUPVAL                         R2 3
       10 GETTABLEKS                       R2 R2 K3 ["PreviewDummy"]
       12 GETUPVAL                         R3 3
       13 GETTABLEKS                       R3 R3 K4 ["Avatar"]
       15 CALL                             R0 3 0
       16 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["enable"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["AvatarLook"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["MakeupLook"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["toggle"]
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["publish"]
        2 GETUPVAL                         R3 1
        3 NAMECALL                         R0 R0 K1 ["report"]
        5 CALL                             R0 3 0
        6 GETUPVAL                         R0 2
        7 GETTABLEKS                       R0 R0 K2 ["enable"]
        9 CALL                             R0 0 0
       10 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["Closed"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_11:
        0 GETTABLEKS                       R1 R0 K0 ["type"]
        2 JUMPIFNOTEQKS                    R1 K1 ["autosetup"] ; [+16]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K2 ["createElement"]
        7 GETUPVAL                         R2 1
        8 DUPTABLE                         R3 K5 [{"onBack", "model"}]
        9 GETTABLEKS                       R4 R0 K3 ["onBack"]
       11 SETTABLEKS                       R4 R3 K3 ["onBack"]
       13 GETTABLEKS                       R4 R0 K4 ["model"]
       15 SETTABLEKS                       R4 R3 K4 ["model"]
       17 CALL                             R1 2 -1
       18 RETURN                           R1 -1
       19 GETUPVAL                         R1 2
       20 LOADK                            R3 K6 ["StageSelector"]
       21 NAMECALL                         R1 R1 K7 ["use"]
       23 CALL                             R1 2 1
       24 GETUPVAL                         R2 3
       25 NAMECALL                         R2 R2 K7 ["use"]
       27 CALL                             R2 1 1
       28 GETUPVAL                         R3 4
       29 GETTABLEKS                       R3 R3 K8 ["new"]
       31 CALL                             R3 0 1
       32 GETUPVAL                         R4 5
       33 NAMECALL                         R4 R4 K7 ["use"]
       35 CALL                             R4 1 1
       36 GETUPVAL                         R5 0
       37 GETTABLEKS                       R5 R5 K9 ["useContext"]
       39 GETUPVAL                         R6 6
       40 CALL                             R5 1 1
       41 GETUPVAL                         R6 0
       42 GETTABLEKS                       R6 R6 K9 ["useContext"]
       44 GETUPVAL                         R7 7
       45 CALL                             R6 1 1
       46 GETUPVAL                         R7 0
       47 GETTABLEKS                       R7 R7 K9 ["useContext"]
       49 GETUPVAL                         R8 8
       50 GETTABLEKS                       R8 R8 K10 ["Context"]
       52 CALL                             R7 1 1
       53 GETUPVAL                         R9 9
       54 CALL                             R9 0 1
       55 JUMPIFNOT                        R9 ; [+8]
       56 GETUPVAL                         R8 0
       57 GETTABLEKS                       R8 R8 K9 ["useContext"]
       59 GETUPVAL                         R9 10
       60 GETTABLEKS                       R9 R9 K10 ["Context"]
       62 CALL                             R8 1 1
       63 JUMP                             ; [+1]
       64 LOADNIL                          R8
       65 GETUPVAL                         R9 11
       66 LOADB                            R10 0
       67 CALL                             R9 1 1
       68 GETUPVAL                         R10 11
       69 LOADB                            R11 0
       70 CALL                             R10 1 1
       71 GETUPVAL                         R11 9
       72 CALL                             R11 0 1
       73 JUMPIFNOT                        R11 ; [+13]
       74 GETUPVAL                         R11 0
       75 GETTABLEKS                       R11 R11 K11 ["useEffect"]
       77 NEWCLOSURE                       R12 P0
       78 CAPTURE                          VAL R8
       79 CAPTURE                          VAL R10
       80 NEWTABLE                         R13 0 1
       82 GETTABLEKS                       R14 R10 K12 ["enabled"]
       84 SETLIST                          R13 R14 1 [1]
       86 CALL                             R11 2 0
       87 GETUPVAL                         R11 11
       88 LOADB                            R12 0
       89 CALL                             R11 1 1
       90 MOVE                             R12 R0
       91 JUMPIFNOT                        R12 ; [+9]
       92 GETTABLEKS                       R12 R0 K13 ["Avatar"]
       94 JUMPIFNOT                        R12 ; [+6]
       95 GETUPVAL                         R12 12
       96 GETTABLEKS                       R13 R0 K13 ["Avatar"]
       98 GETTABLEKS                       R13 R13 K14 ["WorldModel"]
      100 CALL                             R12 1 1
      101 GETUPVAL                         R14 13
      102 CALL                             R14 0 1
      103 JUMPIFNOT                        R14 ; [+8]
      104 GETUPVAL                         R13 0
      105 GETTABLEKS                       R13 R13 K9 ["useContext"]
      107 GETUPVAL                         R14 14
      108 GETTABLEKS                       R14 R14 K10 ["Context"]
      110 CALL                             R13 1 1
      111 JUMP                             ; [+1]
      112 LOADNIL                          R13
      113 GETUPVAL                         R15 13
      114 CALL                             R15 0 1
      115 JUMPIF                           R15 ; [+8]
      116 GETUPVAL                         R14 0
      117 GETTABLEKS                       R14 R14 K9 ["useContext"]
      119 GETUPVAL                         R15 15
      120 GETTABLEKS                       R15 R15 K10 ["Context"]
      122 CALL                             R14 1 1
      123 JUMP                             ; [+1]
      124 LOADNIL                          R14
      125 GETUPVAL                         R16 13
      126 CALL                             R16 0 1
      127 JUMPIFNOT                        R16 ; [+3]
      128 GETTABLEKS                       R15 R13 K15 ["showLookSaveMenu"]
      130 JUMP                             ; [+2]
      131 GETTABLEKS                       R15 R14 K16 ["canCreateLook"]
      133 LOADB                            R16 1
      134 GETTABLEKS                       R17 R7 K17 ["canUploadBundles"]
      136 JUMPIFEQKNIL                     R17 ; [+9]
      138 GETTABLEKS                       R17 R7 K17 ["canUploadBundles"]
      140 GETTABLEKS                       R17 R17 K0 ["type"]
      142 JUMPIFNOTEQKS                    R17 K18 ["notAllowed"] ; [+2]
      144 LOADB                            R16 0 +1
      145 LOADB                            R16 1
      146 LOADNIL                          R17
      147 LOADNIL                          R18
      148 LOADNIL                          R19
      149 GETUPVAL                         R20 0
      150 GETTABLEKS                       R20 R20 K19 ["useState"]
      152 LOADK                            R21 K20 ["Closed"]
      153 CALL                             R20 1 2
      154 MOVE                             R17 R20
      155 MOVE                             R18 R21
      156 LOADB                            R20 1
      157 JUMPIFEQKS                       R17 K21 ["AvatarLook"] ; [+5]
      159 JUMPIFEQKS                       R17 K22 ["MakeupLook"] ; [+2]
      161 LOADB                            R20 0 +1
      162 LOADB                            R20 1
      163 MOVE                             R19 R20
      164 GETUPVAL                         R20 0
      165 GETTABLEKS                       R20 R20 K2 ["createElement"]
      167 GETUPVAL                         R21 16
      168 DUPTABLE                         R22 K27 [{["BackgroundColor"], ["Size"], ["ZIndex"] = 2}]
      169 GETTABLEKS                       R23 R1 K23 ["BackgroundColor"]
      171 SETTABLEKS                       R23 R22 K23 ["BackgroundColor"]
      173 GETIMPORT                        R23 K29 [UDim2.new]
      175 LOADN                            R24 0
      176 GETTABLEKS                       R25 R1 K30 ["Width"]
      178 LOADN                            R26 1
      179 LOADN                            R27 0
      180 CALL                             R23 4 1
      181 SETTABLEKS                       R23 R22 K24 ["Size"]
      183 DUPTABLE                         R23 K36 [{"Contents", "SettingsButton", "SettingsMenu", "SubmitDialog", "LookComposerDialog"}]
      184 GETUPVAL                         R24 0
      185 GETTABLEKS                       R24 R24 K2 ["createElement"]
      187 GETUPVAL                         R25 16
      188 DUPTABLE                         R26 K39 [{"Layout", "VerticalAlignment"}]
      189 GETIMPORT                        R27 K43 [Enum.FillDirection.Vertical]
      191 SETTABLEKS                       R27 R26 K37 ["Layout"]
      193 GETIMPORT                        R27 K45 [Enum.VerticalAlignment.Top]
      195 SETTABLEKS                       R27 R26 K38 ["VerticalAlignment"]
      197 DUPTABLE                         R27 K52 [{"Back", "CheckBody", "CheckFace", "Test", "LookSaveMenu", "Publish"}]
      198 GETUPVAL                         R29 17
      199 CALL                             R29 0 1
      200 JUMPIFNOT                        R29 ; [+25]
      201 GETUPVAL                         R28 0
      202 GETTABLEKS                       R28 R28 K2 ["createElement"]
      204 GETUPVAL                         R29 18
      205 DUPTABLE                         R30 K59 [{["LayoutOrder"], ["Icon"], ["IsSelected"] = False, ["StageText"] = "Back", ["OnClick"]}]
      206 NAMECALL                         R31 R3 K60 ["getNextOrder"]
      208 CALL                             R31 1 1
      209 SETTABLEKS                       R31 R30 K53 ["LayoutOrder"]
      211 GETUPVAL                         R31 19
      212 GETTABLEKS                       R31 R31 K61 ["Enums"]
      214 GETTABLEKS                       R31 R31 K62 ["IconName"]
      216 GETTABLEKS                       R31 R31 K63 ["ArrowCurlToLeft"]
      218 SETTABLEKS                       R31 R30 K54 ["Icon"]
      220 GETTABLEKS                       R31 R0 K3 ["onBack"]
      222 SETTABLEKS                       R31 R30 K58 ["OnClick"]
      224 CALL                             R28 2 1
      225 JUMP                             ; [+1]
      226 LOADNIL                          R28
      227 SETTABLEKS                       R28 R27 K46 ["Back"]
      229 GETUPVAL                         R28 0
      230 GETTABLEKS                       R28 R28 K2 ["createElement"]
      232 GETUPVAL                         R29 18
      233 DUPTABLE                         R30 K65 [{["LayoutOrder"], ["Icon"] = "rbxasset://studio_svg_textures/Lua/AvatarCompatibilityPreviewer/Dark/Large/check_body.png", ["IsSelected"], ["StageText"] = "CheckBody", ["OnClick"]}]
      234 NAMECALL                         R31 R3 K60 ["getNextOrder"]
      236 CALL                             R31 1 1
      237 SETTABLEKS                       R31 R30 K53 ["LayoutOrder"]
      239 GETTABLEKS                       R32 R0 K66 ["SelectedStage"]
      241 JUMPIFEQKS                       R32 K47 ["CheckBody"] ; [+2]
      243 LOADB                            R31 0 +1
      244 LOADB                            R31 1
      245 SETTABLEKS                       R31 R30 K55 ["IsSelected"]
      247 NEWCLOSURE                       R31 P1
      248 CAPTURE                          VAL R4
      249 CAPTURE                          VAL R0
      250 SETTABLEKS                       R31 R30 K58 ["OnClick"]
      252 CALL                             R28 2 1
      253 SETTABLEKS                       R28 R27 K47 ["CheckBody"]
      255 GETUPVAL                         R28 0
      256 GETTABLEKS                       R28 R28 K2 ["createElement"]
      258 GETUPVAL                         R29 18
      259 DUPTABLE                         R30 K68 [{["LayoutOrder"], ["Icon"] = "rbxasset://studio_svg_textures/Lua/AvatarCompatibilityPreviewer/Dark/Large/check_face.png", ["IsSelected"], ["StageText"] = "CheckFace", ["OnClick"]}]
      260 NAMECALL                         R31 R3 K60 ["getNextOrder"]
      262 CALL                             R31 1 1
      263 SETTABLEKS                       R31 R30 K53 ["LayoutOrder"]
      265 GETTABLEKS                       R32 R0 K66 ["SelectedStage"]
      267 JUMPIFEQKS                       R32 K48 ["CheckFace"] ; [+2]
      269 LOADB                            R31 0 +1
      270 LOADB                            R31 1
      271 SETTABLEKS                       R31 R30 K55 ["IsSelected"]
      273 NEWCLOSURE                       R31 P2
      274 CAPTURE                          VAL R4
      275 CAPTURE                          VAL R0
      276 SETTABLEKS                       R31 R30 K58 ["OnClick"]
      278 CALL                             R28 2 1
      279 SETTABLEKS                       R28 R27 K48 ["CheckFace"]
      281 GETUPVAL                         R28 0
      282 GETTABLEKS                       R28 R28 K2 ["createElement"]
      284 GETUPVAL                         R29 18
      285 DUPTABLE                         R30 K70 [{["LayoutOrder"], ["Icon"] = "rbxasset://studio_svg_textures/Lua/AvatarCompatibilityPreviewer/Dark/Large/test.png", ["IsSelected"] = False, ["StageText"] = "Test", ["OnClick"]}]
      286 NAMECALL                         R31 R3 K60 ["getNextOrder"]
      288 CALL                             R31 1 1
      289 SETTABLEKS                       R31 R30 K53 ["LayoutOrder"]
      291 NEWCLOSURE                       R31 P3
      292 CAPTURE                          VAL R4
      293 CAPTURE                          UPVAL U20
      294 CAPTURE                          VAL R6
      295 CAPTURE                          VAL R0
      296 SETTABLEKS                       R31 R30 K58 ["OnClick"]
      298 CALL                             R28 2 1
      299 SETTABLEKS                       R28 R27 K49 ["Test"]
      301 JUMPIFNOT                        R15 ; [+108]
      302 JUMPIFEQKNIL                     R10 ; [+107]
      304 GETUPVAL                         R28 0
      305 GETTABLEKS                       R28 R28 K2 ["createElement"]
      307 GETUPVAL                         R29 21
      308 DUPTABLE                         R30 K78 [{"LayoutOrder", "isOpen", "onClose", "onToggle", "onSaveToRoblox", "openAvatarLookComposer", "openMakeupLookComposer", "anchor"}]
      309 NAMECALL                         R31 R3 K60 ["getNextOrder"]
      311 CALL                             R31 1 1
      312 SETTABLEKS                       R31 R30 K53 ["LayoutOrder"]
      314 GETTABLEKS                       R31 R10 K12 ["enabled"]
      316 SETTABLEKS                       R31 R30 K71 ["isOpen"]
      318 GETTABLEKS                       R31 R10 K79 ["disable"]
      320 SETTABLEKS                       R31 R30 K72 ["onClose"]
      322 GETTABLEKS                       R31 R10 K80 ["toggle"]
      324 SETTABLEKS                       R31 R30 K73 ["onToggle"]
      326 NEWCLOSURE                       R31 P4
      327 CAPTURE                          VAL R11
      328 SETTABLEKS                       R31 R30 K74 ["onSaveToRoblox"]
      330 GETUPVAL                         R32 13
      331 CALL                             R32 0 1
      332 JUMPIFNOT                        R32 ; [+3]
      333 NEWCLOSURE                       R31 P5
      334 CAPTURE                          REF R18
      335 JUMP                             ; [+1]
      336 LOADNIL                          R31
      337 SETTABLEKS                       R31 R30 K75 ["openAvatarLookComposer"]
      339 NEWCLOSURE                       R31 P6
      340 CAPTURE                          REF R18
      341 SETTABLEKS                       R31 R30 K76 ["openMakeupLookComposer"]
      343 GETUPVAL                         R31 0
      344 GETTABLEKS                       R31 R31 K2 ["createElement"]
      346 GETUPVAL                         R32 18
      347 DUPTABLE                         R33 K86 [{["Icon"] = "rbxasset://studio_svg_textures/Lua/AvatarCompatibilityPreviewer/Dark/Large/publish.png", ["IsSelected"], ["ShowMenuIndicator"] = True, ["StageText"] = "Publish", ["Tooltip"], ["Enabled"], ["OnClick"]}]
      348 GETTABLEKS                       R34 R10 K12 ["enabled"]
      350 SETTABLEKS                       R34 R33 K55 ["IsSelected"]
      352 GETTABLEKS                       R35 R7 K17 ["canUploadBundles"]
      354 JUMPIFEQKNIL                     R35 ; [+32]
      356 GETTABLEKS                       R35 R7 K17 ["canUploadBundles"]
      358 GETTABLEKS                       R35 R35 K0 ["type"]
      360 JUMPIFNOTEQKS                    R35 K18 ["notAllowed"] ; [+26]
      362 GETTABLEKS                       R35 R7 K17 ["canUploadBundles"]
      364 GETTABLEKS                       R35 R35 K87 ["denyReason"]
      366 JUMPIFEQKS                       R35 K88 ["MissingPremiumSubscriptionTier"] ; [+7]
      368 GETTABLEKS                       R35 R7 K17 ["canUploadBundles"]
      370 GETTABLEKS                       R35 R35 K87 ["denyReason"]
      372 JUMPIFNOTEQKS                    R35 K89 ["MissingIdVerification"] ; [+14]
      374 LOADK                            R36 K6 ["StageSelector"]
      375 LOADK                            R37 K90 ["Publish_Deny_%*"]
      376 GETTABLEKS                       R39 R7 K17 ["canUploadBundles"]
      378 GETTABLEKS                       R39 R39 K87 ["denyReason"]
      380 NAMECALL                         R37 R37 K91 ["format"]
      382 CALL                             R37 2 1
      383 NAMECALL                         R34 R2 K92 ["getText"]
      385 CALL                             R34 3 1
      386 JUMP                             ; [+5]
      387 LOADK                            R36 K50 ["LookSaveMenu"]
      388 LOADK                            R37 K93 ["Save"]
      389 NAMECALL                         R34 R2 K92 ["getText"]
      391 CALL                             R34 3 1
      392 SETTABLEKS                       R34 R33 K84 ["Tooltip"]
      394 JUMPIF                           R16 ; [+2]
      395 LOADB                            R34 0
      396 JUMP                             ; [+1]
      397 LOADNIL                          R34
      398 SETTABLEKS                       R34 R33 K85 ["Enabled"]
      400 NEWCLOSURE                       R34 P7
      401 CAPTURE                          VAL R16
      402 CAPTURE                          VAL R10
      403 SETTABLEKS                       R34 R33 K58 ["OnClick"]
      405 CALL                             R31 2 1
      406 SETTABLEKS                       R31 R30 K77 ["anchor"]
      408 CALL                             R28 2 1
      409 JUMP                             ; [+1]
      410 LOADNIL                          R28
      411 SETTABLEKS                       R28 R27 K50 ["LookSaveMenu"]
      413 JUMPIF                           R15 ; [+62]
      414 GETUPVAL                         R28 0
      415 GETTABLEKS                       R28 R28 K2 ["createElement"]
      417 GETUPVAL                         R29 18
      418 DUPTABLE                         R30 K94 [{["LayoutOrder"], ["Icon"] = "rbxasset://studio_svg_textures/Lua/AvatarCompatibilityPreviewer/Dark/Large/publish.png", ["IsSelected"] = False, ["StageText"] = "Publish", ["Tooltip"], ["Enabled"], ["OnClick"]}]
      419 NAMECALL                         R31 R3 K60 ["getNextOrder"]
      421 CALL                             R31 1 1
      422 SETTABLEKS                       R31 R30 K53 ["LayoutOrder"]
      424 GETTABLEKS                       R32 R7 K17 ["canUploadBundles"]
      426 JUMPIFEQKNIL                     R32 ; [+32]
      428 GETTABLEKS                       R32 R7 K17 ["canUploadBundles"]
      430 GETTABLEKS                       R32 R32 K0 ["type"]
      432 JUMPIFNOTEQKS                    R32 K18 ["notAllowed"] ; [+26]
      434 GETTABLEKS                       R32 R7 K17 ["canUploadBundles"]
      436 GETTABLEKS                       R32 R32 K87 ["denyReason"]
      438 JUMPIFEQKS                       R32 K88 ["MissingPremiumSubscriptionTier"] ; [+7]
      440 GETTABLEKS                       R32 R7 K17 ["canUploadBundles"]
      442 GETTABLEKS                       R32 R32 K87 ["denyReason"]
      444 JUMPIFNOTEQKS                    R32 K89 ["MissingIdVerification"] ; [+14]
      446 LOADK                            R33 K6 ["StageSelector"]
      447 LOADK                            R34 K90 ["Publish_Deny_%*"]
      448 GETTABLEKS                       R36 R7 K17 ["canUploadBundles"]
      450 GETTABLEKS                       R36 R36 K87 ["denyReason"]
      452 NAMECALL                         R34 R34 K91 ["format"]
      454 CALL                             R34 2 1
      455 NAMECALL                         R31 R2 K92 ["getText"]
      457 CALL                             R31 3 1
      458 JUMP                             ; [+1]
      459 LOADNIL                          R31
      460 SETTABLEKS                       R31 R30 K84 ["Tooltip"]
      462 JUMPIF                           R16 ; [+2]
      463 LOADB                            R31 0
      464 JUMP                             ; [+1]
      465 LOADNIL                          R31
      466 SETTABLEKS                       R31 R30 K85 ["Enabled"]
      468 NEWCLOSURE                       R31 P8
      469 CAPTURE                          VAL R4
      470 CAPTURE                          VAL R12
      471 CAPTURE                          VAL R11
      472 SETTABLEKS                       R31 R30 K58 ["OnClick"]
      474 CALL                             R28 2 1
      475 JUMP                             ; [+1]
      476 LOADNIL                          R28
      477 SETTABLEKS                       R28 R27 K51 ["Publish"]
      479 CALL                             R24 3 1
      480 SETTABLEKS                       R24 R23 K31 ["Contents"]
      482 GETUPVAL                         R24 0
      483 GETTABLEKS                       R24 R24 K2 ["createElement"]
      485 GETUPVAL                         R25 18
      486 DUPTABLE                         R26 K99 [{["Icon"] = "rbxassetid://6663675885", ["IsSelected"] = False, ["StageText"] = "Settings", ["AnchorPoint"], ["Position"], ["OnClick"]}]
      487 GETIMPORT                        R27 K101 [Vector2.new]
      489 LOADN                            R28 0
      490 LOADN                            R29 1
      491 CALL                             R27 2 1
      492 SETTABLEKS                       R27 R26 K97 ["AnchorPoint"]
      494 GETIMPORT                        R27 K103 [UDim2.fromScale]
      496 LOADN                            R28 0
      497 LOADN                            R29 1
      498 CALL                             R27 2 1
      499 SETTABLEKS                       R27 R26 K98 ["Position"]
      501 GETTABLEKS                       R27 R9 K104 ["enable"]
      503 SETTABLEKS                       R27 R26 K58 ["OnClick"]
      505 CALL                             R24 2 1
      506 SETTABLEKS                       R24 R23 K32 ["SettingsButton"]
      508 GETTABLEKS                       R24 R9 K12 ["enabled"]
      510 JUMPIFNOT                        R24 ; [+14]
      511 GETUPVAL                         R24 0
      512 GETTABLEKS                       R24 R24 K2 ["createElement"]
      514 GETUPVAL                         R25 22
      515 DUPTABLE                         R26 K107 [{[1] = "avatar", ["avatar"], ["close"]}]
      516 GETTABLEKS                       R27 R0 K13 ["Avatar"]
      518 SETTABLEKS                       R27 R26 K105 ["avatar"]
      520 GETTABLEKS                       R27 R9 K79 ["disable"]
      522 SETTABLEKS                       R27 R26 K106 ["close"]
      524 CALL                             R24 2 1
      525 SETTABLEKS                       R24 R23 K33 ["SettingsMenu"]
      527 GETTABLEKS                       R24 R11 K12 ["enabled"]
      529 JUMPIFNOT                        R24 ; [+14]
      530 GETUPVAL                         R24 0
      531 GETTABLEKS                       R24 R24 K2 ["createElement"]
      533 GETUPVAL                         R25 23
      534 DUPTABLE                         R26 K108 [{"close", "avatar"}]
      535 GETTABLEKS                       R27 R11 K79 ["disable"]
      537 SETTABLEKS                       R27 R26 K106 ["close"]
      539 GETTABLEKS                       R27 R0 K13 ["Avatar"]
      541 SETTABLEKS                       R27 R26 K105 ["avatar"]
      543 CALL                             R24 2 1
      544 SETTABLEKS                       R24 R23 K34 ["SubmitDialog"]
      546 MOVE                             R24 R19
      547 JUMPIFNOT                        R24 ; [+158]
      548 GETUPVAL                         R24 0
      549 GETTABLEKS                       R24 R24 K2 ["createElement"]
      551 GETUPVAL                         R25 24
      552 DUPTABLE                         R26 K112 [{"dialogLookType", "equippedItems", "bodyScale", "onClose"}]
      553 SETTABLEKS                       R17 R26 K109 ["dialogLookType"]
      555 GETTABLEKS                       R27 R5 K110 ["equippedItems"]
      557 SETTABLEKS                       R27 R26 K110 ["equippedItems"]
      559 GETUPVAL                         R28 13
      560 CALL                             R28 0 1
      561 JUMPIFNOT                        R28 ; [+136]
      562 JUMPIFNOTEQKS                    R17 K21 ["AvatarLook"] ; [+135]
      564 DUPTABLE                         R27 K119 [{"bodyType", "depth", "head", "height", "proportion", "width"}]
      565 GETTABLEKS                       R29 R0 K13 ["Avatar"]
      567 GETTABLEKS                       R29 R29 K14 ["WorldModel"]
      569 GETTABLEKS                       R29 R29 K120 ["Humanoid"]
      571 LOADK                            R32 K121 ["BodyTypeScale"]
      572 NAMECALL                         R30 R29 K122 ["FindFirstChild"]
      574 CALL                             R30 2 1
      575 JUMPIFNOT                        R30 ; [+8]
      576 LOADK                            R33 K123 ["NumberValue"]
      577 NAMECALL                         R31 R30 K124 ["IsA"]
      579 CALL                             R31 2 1
      580 JUMPIFNOT                        R31 ; [+3]
      581 GETTABLEKS                       R28 R30 K125 ["Value"]
      583 JUMP                             ; [+1]
      584 LOADN                            R28 1
      585 SETTABLEKS                       R28 R27 K113 ["bodyType"]
      587 GETTABLEKS                       R29 R0 K13 ["Avatar"]
      589 GETTABLEKS                       R29 R29 K14 ["WorldModel"]
      591 GETTABLEKS                       R29 R29 K120 ["Humanoid"]
      593 LOADK                            R32 K126 ["BodyDepthScale"]
      594 NAMECALL                         R30 R29 K122 ["FindFirstChild"]
      596 CALL                             R30 2 1
      597 JUMPIFNOT                        R30 ; [+8]
      598 LOADK                            R33 K123 ["NumberValue"]
      599 NAMECALL                         R31 R30 K124 ["IsA"]
      601 CALL                             R31 2 1
      602 JUMPIFNOT                        R31 ; [+3]
      603 GETTABLEKS                       R28 R30 K125 ["Value"]
      605 JUMP                             ; [+1]
      606 LOADN                            R28 1
      607 SETTABLEKS                       R28 R27 K114 ["depth"]
      609 GETTABLEKS                       R29 R0 K13 ["Avatar"]
      611 GETTABLEKS                       R29 R29 K14 ["WorldModel"]
      613 GETTABLEKS                       R29 R29 K120 ["Humanoid"]
      615 LOADK                            R32 K127 ["HeadScale"]
      616 NAMECALL                         R30 R29 K122 ["FindFirstChild"]
      618 CALL                             R30 2 1
      619 JUMPIFNOT                        R30 ; [+8]
      620 LOADK                            R33 K123 ["NumberValue"]
      621 NAMECALL                         R31 R30 K124 ["IsA"]
      623 CALL                             R31 2 1
      624 JUMPIFNOT                        R31 ; [+3]
      625 GETTABLEKS                       R28 R30 K125 ["Value"]
      627 JUMP                             ; [+1]
      628 LOADN                            R28 1
      629 SETTABLEKS                       R28 R27 K115 ["head"]
      631 GETTABLEKS                       R29 R0 K13 ["Avatar"]
      633 GETTABLEKS                       R29 R29 K14 ["WorldModel"]
      635 GETTABLEKS                       R29 R29 K120 ["Humanoid"]
      637 LOADK                            R32 K128 ["BodyHeightScale"]
      638 NAMECALL                         R30 R29 K122 ["FindFirstChild"]
      640 CALL                             R30 2 1
      641 JUMPIFNOT                        R30 ; [+8]
      642 LOADK                            R33 K123 ["NumberValue"]
      643 NAMECALL                         R31 R30 K124 ["IsA"]
      645 CALL                             R31 2 1
      646 JUMPIFNOT                        R31 ; [+3]
      647 GETTABLEKS                       R28 R30 K125 ["Value"]
      649 JUMP                             ; [+1]
      650 LOADN                            R28 1
      651 SETTABLEKS                       R28 R27 K116 ["height"]
      653 GETTABLEKS                       R29 R0 K13 ["Avatar"]
      655 GETTABLEKS                       R29 R29 K14 ["WorldModel"]
      657 GETTABLEKS                       R29 R29 K120 ["Humanoid"]
      659 LOADK                            R32 K129 ["BodyProportionScale"]
      660 NAMECALL                         R30 R29 K122 ["FindFirstChild"]
      662 CALL                             R30 2 1
      663 JUMPIFNOT                        R30 ; [+8]
      664 LOADK                            R33 K123 ["NumberValue"]
      665 NAMECALL                         R31 R30 K124 ["IsA"]
      667 CALL                             R31 2 1
      668 JUMPIFNOT                        R31 ; [+3]
      669 GETTABLEKS                       R28 R30 K125 ["Value"]
      671 JUMP                             ; [+1]
      672 LOADN                            R28 1
      673 SETTABLEKS                       R28 R27 K117 ["proportion"]
      675 GETTABLEKS                       R29 R0 K13 ["Avatar"]
      677 GETTABLEKS                       R29 R29 K14 ["WorldModel"]
      679 GETTABLEKS                       R29 R29 K120 ["Humanoid"]
      681 LOADK                            R32 K130 ["BodyWidthScale"]
      682 NAMECALL                         R30 R29 K122 ["FindFirstChild"]
      684 CALL                             R30 2 1
      685 JUMPIFNOT                        R30 ; [+8]
      686 LOADK                            R33 K123 ["NumberValue"]
      687 NAMECALL                         R31 R30 K124 ["IsA"]
      689 CALL                             R31 2 1
      690 JUMPIFNOT                        R31 ; [+3]
      691 GETTABLEKS                       R28 R30 K125 ["Value"]
      693 JUMP                             ; [+1]
      694 LOADN                            R28 1
      695 SETTABLEKS                       R28 R27 K118 ["width"]
      697 JUMP                             ; [+1]
      698 LOADNIL                          R27
      699 SETTABLEKS                       R27 R26 K111 ["bodyScale"]
      701 NEWCLOSURE                       R27 P9
      702 CAPTURE                          REF R18
      703 SETTABLEKS                       R27 R26 K72 ["onClose"]
      705 CALL                             R24 2 1
      706 SETTABLEKS                       R24 R23 K35 ["LookComposerDialog"]
      708 CALL                             R20 3 -1
      709 CLOSEUPVALS                      R18
      710 RETURN                           R20 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Resources"]
       34 GETTABLEKS                       R5 R5 K12 ["Theme"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K10 ["Src"]
       41 GETTABLEKS                       R6 R6 K13 ["Types"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K10 ["Src"]
       48 GETTABLEKS                       R7 R7 K14 ["Util"]
       50 GETTABLEKS                       R7 R7 K15 ["TestInExperienceUtil"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K10 ["Src"]
       57 GETTABLEKS                       R8 R8 K16 ["Hooks"]
       59 GETTABLEKS                       R8 R8 K17 ["useCreatedByAutoSetup"]
       61 CALL                             R7 1 1
       62 GETIMPORT                        R8 K5 [require]
       64 GETTABLEKS                       R9 R0 K10 ["Src"]
       66 GETTABLEKS                       R9 R9 K16 ["Hooks"]
       68 GETTABLEKS                       R9 R9 K18 ["useToggleState"]
       70 CALL                             R8 1 1
       71 GETIMPORT                        R9 K5 [require]
       73 GETTABLEKS                       R10 R0 K10 ["Src"]
       75 GETTABLEKS                       R10 R10 K19 ["Components"]
       77 GETTABLEKS                       R10 R10 K20 ["AvatarScreenContext"]
       79 CALL                             R9 1 1
       80 GETIMPORT                        R10 K5 [require]
       82 GETTABLEKS                       R11 R0 K10 ["Src"]
       84 GETTABLEKS                       R11 R11 K19 ["Components"]
       86 GETTABLEKS                       R11 R11 K21 ["AvatarSettings"]
       88 CALL                             R10 1 1
       89 GETIMPORT                        R11 K5 [require]
       91 GETTABLEKS                       R12 R0 K10 ["Src"]
       93 GETTABLEKS                       R12 R12 K19 ["Components"]
       95 GETTABLEKS                       R12 R12 K22 ["StageSelector"]
       97 GETTABLEKS                       R12 R12 K23 ["AutoSetupStageSelector"]
       99 CALL                             R11 1 1
      100 GETIMPORT                        R12 K5 [require]
      102 GETTABLEKS                       R13 R0 K10 ["Src"]
      104 GETTABLEKS                       R13 R13 K19 ["Components"]
      106 GETTABLEKS                       R13 R13 K24 ["DEPRECATED_LookContext"]
      108 CALL                             R12 1 1
      109 GETIMPORT                        R13 K5 [require]
      111 GETTABLEKS                       R14 R0 K10 ["Src"]
      113 GETTABLEKS                       R14 R14 K14 ["Util"]
      115 GETTABLEKS                       R14 R14 K25 ["EquipmentStateContext"]
      117 CALL                             R13 1 1
      118 GETIMPORT                        R14 K5 [require]
      120 GETTABLEKS                       R15 R0 K10 ["Src"]
      122 GETTABLEKS                       R15 R15 K19 ["Components"]
      124 GETTABLEKS                       R15 R15 K26 ["LookContext"]
      126 CALL                             R14 1 1
      127 GETIMPORT                        R15 K5 [require]
      129 GETTABLEKS                       R16 R0 K10 ["Src"]
      131 GETTABLEKS                       R16 R16 K19 ["Components"]
      133 GETTABLEKS                       R16 R16 K27 ["PlacesServiceContext"]
      135 CALL                             R15 1 1
      136 GETIMPORT                        R16 K5 [require]
      138 GETTABLEKS                       R17 R0 K10 ["Src"]
      140 GETTABLEKS                       R17 R17 K19 ["Components"]
      142 GETTABLEKS                       R17 R17 K28 ["LookSaveMenu"]
      144 CALL                             R16 1 1
      145 GETIMPORT                        R17 K5 [require]
      147 GETTABLEKS                       R18 R0 K10 ["Src"]
      149 GETTABLEKS                       R18 R18 K19 ["Components"]
      151 GETTABLEKS                       R18 R18 K22 ["StageSelector"]
      153 GETTABLEKS                       R18 R18 K29 ["StageSelectorButton"]
      155 CALL                             R17 1 1
      156 GETIMPORT                        R18 K5 [require]
      158 GETTABLEKS                       R19 R0 K10 ["Src"]
      160 GETTABLEKS                       R19 R19 K19 ["Components"]
      162 GETTABLEKS                       R19 R19 K30 ["SubmitDialog"]
      164 CALL                             R18 1 1
      165 GETIMPORT                        R19 K5 [require]
      167 GETTABLEKS                       R20 R0 K10 ["Src"]
      169 GETTABLEKS                       R20 R20 K19 ["Components"]
      171 GETTABLEKS                       R20 R20 K31 ["UGCValidationContext"]
      173 CALL                             R19 1 1
      174 GETIMPORT                        R20 K5 [require]
      176 GETTABLEKS                       R21 R0 K10 ["Src"]
      178 GETTABLEKS                       R21 R21 K19 ["Components"]
      180 GETTABLEKS                       R21 R21 K32 ["LookComposerDialog"]
      182 CALL                             R20 1 1
      183 GETIMPORT                        R21 K5 [require]
      185 GETTABLEKS                       R22 R0 K10 ["Src"]
      187 GETTABLEKS                       R22 R22 K33 ["Flags"]
      189 GETTABLEKS                       R22 R22 K34 ["getFFlagAvatarPreviewerAvatarScreenBack"]
      191 CALL                             R21 1 1
      192 GETIMPORT                        R22 K5 [require]
      194 GETTABLEKS                       R23 R0 K10 ["Src"]
      196 GETTABLEKS                       R23 R23 K33 ["Flags"]
      198 GETTABLEKS                       R23 R23 K35 ["getFFlagAvatarPreviewerAvatarLooksEnabled"]
      200 CALL                             R22 1 1
      201 GETIMPORT                        R23 K5 [require]
      203 GETTABLEKS                       R24 R0 K10 ["Src"]
      205 GETTABLEKS                       R24 R24 K33 ["Flags"]
      207 GETTABLEKS                       R24 R24 K36 ["getFFlagAvatarPreviewerCatalogButtonUpdatedUi"]
      209 CALL                             R23 1 1
      210 GETTABLEKS                       R24 R1 K37 ["UI"]
      212 GETTABLEKS                       R25 R24 K38 ["Pane"]
      214 GETTABLEKS                       R26 R1 K14 ["Util"]
      216 GETTABLEKS                       R26 R26 K39 ["LayoutOrderIterator"]
      218 GETTABLEKS                       R27 R1 K40 ["ContextServices"]
      220 GETTABLEKS                       R27 R27 K41 ["Analytics"]
      222 GETTABLEKS                       R28 R1 K40 ["ContextServices"]
      224 GETTABLEKS                       R28 R28 K42 ["Localization"]
      226 GETTABLEKS                       R29 R1 K40 ["ContextServices"]
      228 GETTABLEKS                       R29 R29 K43 ["Stylizer"]
      230 DUPCLOSURE                       R30 K44 [PROTO_0]
      231 DUPCLOSURE                       R31 K45 [PROTO_11]
      232 CAPTURE                          VAL R3
      233 CAPTURE                          VAL R11
      234 CAPTURE                          VAL R29
      235 CAPTURE                          VAL R28
      236 CAPTURE                          VAL R26
      237 CAPTURE                          VAL R27
      238 CAPTURE                          VAL R13
      239 CAPTURE                          VAL R15
      240 CAPTURE                          VAL R19
      241 CAPTURE                          VAL R23
      242 CAPTURE                          VAL R9
      243 CAPTURE                          VAL R8
      244 CAPTURE                          VAL R7
      245 CAPTURE                          VAL R22
      246 CAPTURE                          VAL R14
      247 CAPTURE                          VAL R12
      248 CAPTURE                          VAL R25
      249 CAPTURE                          VAL R21
      250 CAPTURE                          VAL R17
      251 CAPTURE                          VAL R2
      252 CAPTURE                          VAL R6
      253 CAPTURE                          VAL R16
      254 CAPTURE                          VAL R10
      255 CAPTURE                          VAL R18
      256 CAPTURE                          VAL R20
      257 RETURN                           R31 1
