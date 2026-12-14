PROTO_0:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["StageSelector"]
        2 NAMECALL                         R1 R1 K1 ["use"]
        4 CALL                             R1 2 1
        5 GETUPVAL                         R2 1
        6 NAMECALL                         R2 R2 K1 ["use"]
        8 CALL                             R2 1 1
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K2 ["new"]
       12 CALL                             R3 0 1
       13 GETUPVAL                         R4 3
       14 GETTABLEKS                       R4 R4 K3 ["useContext"]
       16 GETUPVAL                         R5 4
       17 GETTABLEKS                       R5 R5 K4 ["Context"]
       19 CALL                             R4 1 1
       20 GETUPVAL                         R5 5
       21 LOADB                            R6 0
       22 CALL                             R5 1 1
       23 GETUPVAL                         R6 3
       24 GETTABLEKS                       R6 R6 K5 ["createElement"]
       26 GETUPVAL                         R7 6
       27 DUPTABLE                         R8 K13 [{["BackgroundColor"], ["BorderColor3"], ["BorderSizePixel"] = 1, ["Size"], ["ZIndex"] = 3}]
       28 GETTABLEKS                       R9 R1 K6 ["BackgroundColor"]
       30 SETTABLEKS                       R9 R8 K6 ["BackgroundColor"]
       32 GETTABLEKS                       R9 R1 K14 ["BorderColor"]
       34 SETTABLEKS                       R9 R8 K7 ["BorderColor3"]
       36 GETIMPORT                        R9 K16 [UDim2.new]
       38 LOADN                            R10 0
       39 GETTABLEKS                       R11 R1 K17 ["Width"]
       41 LOADN                            R12 1
       42 LOADN                            R13 0
       43 CALL                             R9 4 1
       44 SETTABLEKS                       R9 R8 K10 ["Size"]
       46 DUPTABLE                         R9 K21 [{"Contents", "SettingsButton", "SettingsMenu"}]
       47 GETUPVAL                         R10 3
       48 GETTABLEKS                       R10 R10 K5 ["createElement"]
       50 GETUPVAL                         R11 6
       51 DUPTABLE                         R12 K24 [{"Layout", "VerticalAlignment"}]
       52 GETIMPORT                        R13 K28 [Enum.FillDirection.Vertical]
       54 SETTABLEKS                       R13 R12 K22 ["Layout"]
       56 GETIMPORT                        R13 K30 [Enum.VerticalAlignment.Top]
       58 SETTABLEKS                       R13 R12 K23 ["VerticalAlignment"]
       60 DUPTABLE                         R13 K36 [{"Back", "CheckBody", "CheckFace", "Test", "Publish"}]
       61 GETUPVAL                         R15 7
       62 CALL                             R15 0 1
       63 JUMPIFNOT                        R15 ; [+25]
       64 GETUPVAL                         R14 3
       65 GETTABLEKS                       R14 R14 K5 ["createElement"]
       67 GETUPVAL                         R15 8
       68 DUPTABLE                         R16 K43 [{["LayoutOrder"], ["Icon"], ["IsSelected"] = False, ["StageText"] = "Back", ["OnClick"]}]
       69 NAMECALL                         R17 R3 K44 ["getNextOrder"]
       71 CALL                             R17 1 1
       72 SETTABLEKS                       R17 R16 K37 ["LayoutOrder"]
       74 GETUPVAL                         R17 9
       75 GETTABLEKS                       R17 R17 K45 ["Enums"]
       77 GETTABLEKS                       R17 R17 K46 ["IconName"]
       79 GETTABLEKS                       R17 R17 K47 ["ArrowCurlToLeft"]
       81 SETTABLEKS                       R17 R16 K38 ["Icon"]
       83 GETTABLEKS                       R17 R0 K48 ["onBack"]
       85 SETTABLEKS                       R17 R16 K42 ["OnClick"]
       87 CALL                             R14 2 1
       88 JUMP                             ; [+1]
       89 LOADNIL                          R14
       90 SETTABLEKS                       R14 R13 K31 ["Back"]
       92 GETUPVAL                         R14 3
       93 GETTABLEKS                       R14 R14 K5 ["createElement"]
       95 GETUPVAL                         R15 8
       96 DUPTABLE                         R16 K51 [{["LayoutOrder"], ["Icon"] = "rbxasset://studio_svg_textures/Lua/AvatarCompatibilityPreviewer/Dark/Large/check_body.png", ["IsSelected"] = False, ["StageText"] = "CheckBody", ["Enabled"] = False}]
       97 NAMECALL                         R17 R3 K44 ["getNextOrder"]
       99 CALL                             R17 1 1
      100 SETTABLEKS                       R17 R16 K37 ["LayoutOrder"]
      102 CALL                             R14 2 1
      103 SETTABLEKS                       R14 R13 K32 ["CheckBody"]
      105 GETUPVAL                         R14 3
      106 GETTABLEKS                       R14 R14 K5 ["createElement"]
      108 GETUPVAL                         R15 8
      109 DUPTABLE                         R16 K53 [{["LayoutOrder"], ["Icon"] = "rbxasset://studio_svg_textures/Lua/AvatarCompatibilityPreviewer/Dark/Large/check_face.png", ["IsSelected"] = False, ["StageText"] = "CheckFace", ["Enabled"] = False}]
      110 NAMECALL                         R17 R3 K44 ["getNextOrder"]
      112 CALL                             R17 1 1
      113 SETTABLEKS                       R17 R16 K37 ["LayoutOrder"]
      115 CALL                             R14 2 1
      116 SETTABLEKS                       R14 R13 K33 ["CheckFace"]
      118 GETUPVAL                         R14 3
      119 GETTABLEKS                       R14 R14 K5 ["createElement"]
      121 GETUPVAL                         R15 8
      122 DUPTABLE                         R16 K55 [{["LayoutOrder"], ["Icon"] = "rbxasset://studio_svg_textures/Lua/AvatarCompatibilityPreviewer/Dark/Large/test.png", ["IsSelected"] = False, ["StageText"] = "Test", ["Enabled"] = False}]
      123 NAMECALL                         R17 R3 K44 ["getNextOrder"]
      125 CALL                             R17 1 1
      126 SETTABLEKS                       R17 R16 K37 ["LayoutOrder"]
      128 CALL                             R14 2 1
      129 SETTABLEKS                       R14 R13 K34 ["Test"]
      131 GETUPVAL                         R14 3
      132 GETTABLEKS                       R14 R14 K5 ["createElement"]
      134 GETUPVAL                         R15 8
      135 DUPTABLE                         R16 K58 [{["LayoutOrder"], ["Icon"] = "rbxasset://studio_svg_textures/Lua/AvatarCompatibilityPreviewer/Dark/Large/publish.png", ["IsSelected"] = False, ["StageText"] = "Publish", ["Tooltip"], ["Enabled"] = False}]
      136 NAMECALL                         R17 R3 K44 ["getNextOrder"]
      138 CALL                             R17 1 1
      139 SETTABLEKS                       R17 R16 K37 ["LayoutOrder"]
      141 GETTABLEKS                       R18 R4 K59 ["canUploadBundles"]
      143 JUMPIFEQKNIL                     R18 ; [+32]
      145 GETTABLEKS                       R18 R4 K59 ["canUploadBundles"]
      147 GETTABLEKS                       R18 R18 K60 ["type"]
      149 JUMPIFNOTEQKS                    R18 K61 ["notAllowed"] ; [+26]
      151 GETTABLEKS                       R18 R4 K59 ["canUploadBundles"]
      153 GETTABLEKS                       R18 R18 K62 ["denyReason"]
      155 JUMPIFEQKS                       R18 K63 ["MissingPremiumSubscriptionTier"] ; [+7]
      157 GETTABLEKS                       R18 R4 K59 ["canUploadBundles"]
      159 GETTABLEKS                       R18 R18 K62 ["denyReason"]
      161 JUMPIFNOTEQKS                    R18 K64 ["MissingIdVerification"] ; [+14]
      163 LOADK                            R19 K0 ["StageSelector"]
      164 LOADK                            R20 K65 ["Publish_Deny_%*"]
      165 GETTABLEKS                       R22 R4 K59 ["canUploadBundles"]
      167 GETTABLEKS                       R22 R22 K62 ["denyReason"]
      169 NAMECALL                         R20 R20 K66 ["format"]
      171 CALL                             R20 2 1
      172 NAMECALL                         R17 R2 K67 ["getText"]
      174 CALL                             R17 3 1
      175 JUMP                             ; [+1]
      176 LOADNIL                          R17
      177 SETTABLEKS                       R17 R16 K57 ["Tooltip"]
      179 CALL                             R14 2 1
      180 SETTABLEKS                       R14 R13 K35 ["Publish"]
      182 CALL                             R10 3 1
      183 SETTABLEKS                       R10 R9 K18 ["Contents"]
      185 GETUPVAL                         R10 3
      186 GETTABLEKS                       R10 R10 K5 ["createElement"]
      188 GETUPVAL                         R11 8
      189 DUPTABLE                         R12 K72 [{["Icon"] = "rbxassetid://6663675885", ["IsSelected"] = False, ["StageText"] = "Settings", ["AnchorPoint"], ["Position"], ["OnClick"]}]
      190 GETIMPORT                        R13 K74 [Vector2.new]
      192 LOADN                            R14 0
      193 LOADN                            R15 1
      194 CALL                             R13 2 1
      195 SETTABLEKS                       R13 R12 K70 ["AnchorPoint"]
      197 GETIMPORT                        R13 K76 [UDim2.fromScale]
      199 LOADN                            R14 0
      200 LOADN                            R15 1
      201 CALL                             R13 2 1
      202 SETTABLEKS                       R13 R12 K71 ["Position"]
      204 GETTABLEKS                       R13 R5 K77 ["enable"]
      206 SETTABLEKS                       R13 R12 K42 ["OnClick"]
      208 CALL                             R10 2 1
      209 SETTABLEKS                       R10 R9 K19 ["SettingsButton"]
      211 GETTABLEKS                       R10 R5 K78 ["enabled"]
      213 JUMPIFNOT                        R10 ; [+28]
      214 GETUPVAL                         R11 10
      215 CALL                             R11 0 1
      216 JUMPIFNOT                        R11 ; [+15]
      217 GETUPVAL                         R10 3
      218 GETTABLEKS                       R10 R10 K5 ["createElement"]
      220 GETUPVAL                         R11 11
      221 DUPTABLE                         R12 K81 [{"close", "model"}]
      222 GETTABLEKS                       R13 R5 K82 ["disable"]
      224 SETTABLEKS                       R13 R12 K79 ["close"]
      226 GETTABLEKS                       R13 R0 K80 ["model"]
      228 SETTABLEKS                       R13 R12 K80 ["model"]
      230 CALL                             R10 2 1
      231 JUMP                             ; [+10]
      232 GETUPVAL                         R10 3
      233 GETTABLEKS                       R10 R10 K5 ["createElement"]
      235 GETUPVAL                         R11 12
      236 DUPTABLE                         R12 K84 [{["type"] = "autoSetup", ["close"]}]
      237 GETTABLEKS                       R13 R5 K82 ["disable"]
      239 SETTABLEKS                       R13 R12 K79 ["close"]
      241 CALL                             R10 2 1
      242 SETTABLEKS                       R10 R9 K20 ["SettingsMenu"]
      244 CALL                             R6 3 -1
      245 RETURN                           R6 -1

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
       41 GETTABLEKS                       R6 R6 K13 ["Flags"]
       43 GETTABLEKS                       R6 R6 K14 ["getFFlagAvatarPreviewerAvatarScreenBack"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K10 ["Src"]
       50 GETTABLEKS                       R7 R7 K13 ["Flags"]
       52 GETTABLEKS                       R7 R7 K15 ["getFFlagAvatarPreviewerModularAutoSetup"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K5 [require]
       57 GETTABLEKS                       R8 R0 K10 ["Src"]
       59 GETTABLEKS                       R8 R8 K16 ["Hooks"]
       61 GETTABLEKS                       R8 R8 K17 ["useToggleState"]
       63 CALL                             R7 1 1
       64 GETIMPORT                        R8 K5 [require]
       66 GETTABLEKS                       R9 R0 K10 ["Src"]
       68 GETTABLEKS                       R9 R9 K18 ["Components"]
       70 GETTABLEKS                       R9 R9 K19 ["AutoSetupSettings"]
       72 CALL                             R8 1 1
       73 GETIMPORT                        R9 K5 [require]
       75 GETTABLEKS                       R10 R0 K10 ["Src"]
       77 GETTABLEKS                       R10 R10 K18 ["Components"]
       79 GETTABLEKS                       R10 R10 K20 ["AvatarSettings"]
       81 CALL                             R9 1 1
       82 GETIMPORT                        R10 K5 [require]
       84 GETTABLEKS                       R11 R0 K10 ["Src"]
       86 GETTABLEKS                       R11 R11 K18 ["Components"]
       88 GETTABLEKS                       R11 R11 K21 ["UGCValidationContext"]
       90 CALL                             R10 1 1
       91 GETIMPORT                        R11 K5 [require]
       93 GETTABLEKS                       R12 R0 K10 ["Src"]
       95 GETTABLEKS                       R12 R12 K18 ["Components"]
       97 GETTABLEKS                       R12 R12 K22 ["StageSelector"]
       99 GETTABLEKS                       R12 R12 K23 ["StageSelectorButton"]
      101 CALL                             R11 1 1
      102 GETTABLEKS                       R12 R1 K24 ["UI"]
      104 GETTABLEKS                       R13 R12 K25 ["Pane"]
      106 GETTABLEKS                       R14 R1 K26 ["Util"]
      108 GETTABLEKS                       R14 R14 K27 ["LayoutOrderIterator"]
      110 GETTABLEKS                       R15 R1 K28 ["ContextServices"]
      112 GETTABLEKS                       R15 R15 K29 ["Localization"]
      114 GETTABLEKS                       R16 R1 K28 ["ContextServices"]
      116 GETTABLEKS                       R16 R16 K30 ["Stylizer"]
      118 DUPCLOSURE                       R17 K31 [PROTO_0]
      119 CAPTURE                          VAL R16
      120 CAPTURE                          VAL R15
      121 CAPTURE                          VAL R14
      122 CAPTURE                          VAL R3
      123 CAPTURE                          VAL R10
      124 CAPTURE                          VAL R7
      125 CAPTURE                          VAL R13
      126 CAPTURE                          VAL R5
      127 CAPTURE                          VAL R11
      128 CAPTURE                          VAL R2
      129 CAPTURE                          VAL R6
      130 CAPTURE                          VAL R8
      131 CAPTURE                          VAL R9
      132 RETURN                           R17 1
