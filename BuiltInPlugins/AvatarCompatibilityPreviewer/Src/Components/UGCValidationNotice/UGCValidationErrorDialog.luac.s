PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 GETTABLEKS                       R2 R2 K1 ["Y"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsolutePosition"]
        3 GETTABLEKS                       R2 R2 K1 ["Y"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_2:
        0 JUMPIFNOTEQKS                    R0 K0 ["ok"] ; [+6]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K1 ["OnClose"]
        5 CALL                             R1 0 0
        6 RETURN                           R0 0
        7 JUMPIFNOTEQKS                    R0 K2 ["rerun"] ; [+14]
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K3 ["ValidationCompleted"]
       12 JUMPIFNOT                        R1 ; [+9]
       13 GETUPVAL                         R1 0
       14 GETTABLEKS                       R1 R1 K4 ["RunValidation"]
       16 CALL                             R1 0 0
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K1 ["OnClose"]
       20 CALL                             R1 0 0
       21 RETURN                           R0 0
       22 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["OpenBrowserWindow"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["OpenBrowserWindow"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["createElement"]
        3 GETUPVAL                         R3 1
        4 DUPTABLE                         R4 K10 [{["key"], ["AutomaticSize"], ["Size"], ["Text"], ["TextXAlignment"], ["TextSize"], ["TextWrapped"] = True, ["LayoutOrder"]}]
        5 LOADK                            R5 K11 ["Error%*"]
        6 MOVE                             R7 R1
        7 NAMECALL                         R5 R5 K12 ["format"]
        9 CALL                             R5 2 1
       10 SETTABLEKS                       R5 R4 K1 ["key"]
       12 GETIMPORT                        R5 K15 [Enum.AutomaticSize.Y]
       14 SETTABLEKS                       R5 R4 K2 ["AutomaticSize"]
       16 GETIMPORT                        R5 K18 [UDim2.fromScale]
       18 LOADN                            R6 1
       19 LOADN                            R7 0
       20 CALL                             R5 2 1
       21 SETTABLEKS                       R5 R4 K3 ["Size"]
       23 GETTABLEKS                       R6 R0 K19 ["error"]
       25 GETTABLEKS                       R6 R6 K20 ["type"]
       27 JUMPIFNOTEQKS                    R6 K21 ["message"] ; [+6]
       29 GETTABLEKS                       R5 R0 K19 ["error"]
       31 GETTABLEKS                       R5 R5 K21 ["message"]
       33 JUMP                             ; [+37]
       34 GETTABLEKS                       R6 R0 K19 ["error"]
       36 GETTABLEKS                       R6 R6 K20 ["type"]
       38 JUMPIFNOTEQKS                    R6 K22 ["notFound"] ; [+26]
       40 GETUPVAL                         R5 2
       41 LOADK                            R7 K23 ["UGCValidation"]
       42 LOADK                            R8 K24 ["AssetNotFound"]
       43 DUPTABLE                         R9 K26 [{"asset"}]
       44 GETUPVAL                         R10 2
       45 LOADK                            R12 K27 ["AssetType"]
       46 GETTABLEKS                       R14 R0 K28 ["assetType"]
       48 FASTCALL2K                       ASSERT R14 K29 ; [+4]
       50 LOADK                            R15 K29 ["notFound sent with no error type"]
       51 GETIMPORT                        R13 K31 [assert]
       53 CALL                             R13 2 1
       54 GETTABLEKS                       R13 R13 K32 ["Name"]
       56 NAMECALL                         R10 R10 K33 ["getText"]
       58 CALL                             R10 3 1
       59 SETTABLEKS                       R10 R9 K25 ["asset"]
       61 NAMECALL                         R5 R5 K33 ["getText"]
       63 CALL                             R5 4 1
       64 JUMP                             ; [+6]
       65 GETUPVAL                         R5 3
       66 GETTABLEKS                       R6 R0 K19 ["error"]
       68 GETTABLEKS                       R6 R6 K20 ["type"]
       70 CALL                             R5 1 1
       71 SETTABLEKS                       R5 R4 K4 ["Text"]
       73 GETIMPORT                        R5 K35 [Enum.TextXAlignment.Left]
       75 SETTABLEKS                       R5 R4 K5 ["TextXAlignment"]
       77 GETUPVAL                         R5 4
       78 GETTABLEKS                       R5 R5 K6 ["TextSize"]
       80 SETTABLEKS                       R5 R4 K6 ["TextSize"]
       82 GETUPVAL                         R5 5
       83 NAMECALL                         R5 R5 K36 ["getNextOrder"]
       85 CALL                             R5 1 1
       86 SETTABLEKS                       R5 R4 K9 ["LayoutOrder"]
       88 CALL                             R2 2 -1
       89 RETURN                           R2 -1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnClose"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["ValidationCompleted"]
        3 JUMPIFNOT                        R0 ; [+9]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["RunValidation"]
        7 CALL                             R0 0 0
        8 GETUPVAL                         R0 0
        9 GETTABLEKS                       R0 R0 K2 ["OnClose"]
       11 CALL                             R0 0 0
       12 RETURN                           R0 0
       13 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 NAMECALL                         R2 R2 K1 ["use"]
        7 CALL                             R2 1 1
        8 GETUPVAL                         R3 2
        9 LOADK                            R5 K2 ["UGCValidationErrorDialog"]
       10 NAMECALL                         R3 R3 K1 ["use"]
       12 CALL                             R3 2 1
       13 GETUPVAL                         R4 3
       14 NAMECALL                         R4 R4 K1 ["use"]
       16 CALL                             R4 1 1
       17 NAMECALL                         R4 R4 K3 ["get"]
       19 CALL                             R4 1 1
       20 GETUPVAL                         R5 4
       21 GETTABLEKS                       R5 R5 K4 ["useState"]
       23 LOADN                            R6 0
       24 CALL                             R5 1 2
       25 GETUPVAL                         R7 4
       26 GETTABLEKS                       R7 R7 K5 ["useCallback"]
       28 NEWCLOSURE                       R8 P0
       29 CAPTURE                          VAL R6
       30 NEWTABLE                         R9 0 0
       32 CALL                             R7 2 1
       33 GETUPVAL                         R8 4
       34 GETTABLEKS                       R8 R8 K4 ["useState"]
       36 LOADN                            R9 0
       37 CALL                             R8 1 2
       38 GETUPVAL                         R10 4
       39 GETTABLEKS                       R10 R10 K5 ["useCallback"]
       41 NEWCLOSURE                       R11 P1
       42 CAPTURE                          VAL R9
       43 NEWTABLE                         R12 0 0
       45 CALL                             R10 2 1
       46 GETUPVAL                         R11 4
       47 GETTABLEKS                       R11 R11 K6 ["useContext"]
       49 GETUPVAL                         R12 5
       50 GETTABLEKS                       R12 R12 K7 ["Context"]
       52 CALL                             R11 1 1
       53 GETTABLEKS                       R13 R11 K8 ["canUploadBundles"]
       55 JUMPIFEQKNIL                     R13 ; [+12]
       57 GETTABLEKS                       R13 R11 K8 ["canUploadBundles"]
       59 GETTABLEKS                       R13 R13 K9 ["type"]
       61 JUMPIFNOTEQKS                    R13 K10 ["notAllowed"] ; [+6]
       63 GETTABLEKS                       R12 R11 K8 ["canUploadBundles"]
       65 GETTABLEKS                       R12 R12 K11 ["denyReason"]
       67 JUMP                             ; [+1]
       68 LOADNIL                          R12
       69 NEWCLOSURE                       R13 P2
       70 CAPTURE                          VAL R0
       71 DUPTABLE                         R14 K22 [{["Style"] = "CancelAccept", ["Title"], ["MinContentSize"], ["Modal"] = True, ["Resizable"] = True, ["Buttons"], ["OnButtonPressed"], ["OnClose"]}]
       72 LOADK                            R17 K23 ["UGCValidation"]
       73 LOADK                            R18 K24 ["AlertTitle"]
       74 NAMECALL                         R15 R2 K25 ["getText"]
       76 CALL                             R15 3 1
       77 SETTABLEKS                       R15 R14 K14 ["Title"]
       79 GETTABLEKS                       R15 R3 K26 ["AlertMinContentSize"]
       81 SETTABLEKS                       R15 R14 K15 ["MinContentSize"]
       83 NEWTABLE                         R15 0 2
       85 DUPTABLE                         R16 K31 [{["Key"] = "rerun", ["Text"], ["StyleModifier"]}]
       86 LOADK                            R19 K23 ["UGCValidation"]
       87 LOADK                            R20 K32 ["RerunValidation"]
       88 NAMECALL                         R17 R2 K25 ["getText"]
       90 CALL                             R17 3 1
       91 SETTABLEKS                       R17 R16 K29 ["Text"]
       93 GETTABLEKS                       R18 R0 K33 ["ValidationCompleted"]
       95 JUMPIFNOT                        R18 ; [+2]
       96 LOADNIL                          R17
       97 JUMP                             ; [+3]
       98 GETUPVAL                         R17 6
       99 GETTABLEKS                       R17 R17 K34 ["Disabled"]
      101 SETTABLEKS                       R17 R16 K30 ["StyleModifier"]
      103 DUPTABLE                         R17 K36 [{["Key"] = "ok", ["Text"]}]
      104 LOADK                            R20 K23 ["UGCValidation"]
      105 LOADK                            R21 K37 ["OK"]
      106 NAMECALL                         R18 R2 K25 ["getText"]
      108 CALL                             R18 3 1
      109 SETTABLEKS                       R18 R17 K29 ["Text"]
      111 SETLIST                          R15 R16 2 [1]
      113 SETTABLEKS                       R15 R14 K19 ["Buttons"]
      115 SETTABLEKS                       R13 R14 K20 ["OnButtonPressed"]
      117 GETTABLEKS                       R15 R0 K21 ["OnClose"]
      119 SETTABLEKS                       R15 R14 K21 ["OnClose"]
      121 DUPTABLE                         R15 K39 [{"Contents"}]
      122 GETUPVAL                         R16 4
      123 GETTABLEKS                       R16 R16 K40 ["createElement"]
      125 GETUPVAL                         R17 7
      126 DUPTABLE                         R18 K44 [{"Layout", "HorizontalAlignment", "VerticalAlignment"}]
      127 GETIMPORT                        R19 K48 [Enum.FillDirection.Horizontal]
      129 SETTABLEKS                       R19 R18 K41 ["Layout"]
      131 GETIMPORT                        R19 K50 [Enum.HorizontalAlignment.Left]
      133 SETTABLEKS                       R19 R18 K42 ["HorizontalAlignment"]
      135 GETIMPORT                        R19 K52 [Enum.VerticalAlignment.Top]
      137 SETTABLEKS                       R19 R18 K43 ["VerticalAlignment"]
      139 DUPTABLE                         R19 K56 [{"LeftColumn", "RightColumn", "Rerun_Disabled"}]
      140 GETUPVAL                         R20 4
      141 GETTABLEKS                       R20 R20 K40 ["createElement"]
      143 GETUPVAL                         R21 7
      144 DUPTABLE                         R22 K59 [{"Size", "LayoutOrder"}]
      145 GETIMPORT                        R23 K62 [UDim2.fromOffset]
      147 GETTABLEKS                       R25 R3 K63 ["TextSize"]
      149 GETTABLEKS                       R26 R3 K64 ["IconTextSpacing"]
      151 ADD                              R24 R25 R26
      152 GETTABLEKS                       R25 R3 K63 ["TextSize"]
      154 CALL                             R23 2 1
      155 SETTABLEKS                       R23 R22 K57 ["Size"]
      157 NAMECALL                         R23 R1 K65 ["getNextOrder"]
      159 CALL                             R23 1 1
      160 SETTABLEKS                       R23 R22 K58 ["LayoutOrder"]
      162 DUPTABLE                         R23 K67 [{"Image"}]
      163 GETUPVAL                         R24 4
      164 GETTABLEKS                       R24 R24 K40 ["createElement"]
      166 GETUPVAL                         R25 8
      167 DUPTABLE                         R26 K69 [{"Image", "ImageColor3", "Size"}]
      168 GETTABLEKS                       R27 R3 K70 ["WarningImage"]
      170 SETTABLEKS                       R27 R26 K66 ["Image"]
      172 GETTABLEKS                       R27 R3 K71 ["WarningColor"]
      174 SETTABLEKS                       R27 R26 K68 ["ImageColor3"]
      176 GETIMPORT                        R27 K62 [UDim2.fromOffset]
      178 GETTABLEKS                       R28 R3 K63 ["TextSize"]
      180 GETTABLEKS                       R29 R3 K63 ["TextSize"]
      182 CALL                             R27 2 1
      183 SETTABLEKS                       R27 R26 K57 ["Size"]
      185 CALL                             R24 2 1
      186 SETTABLEKS                       R24 R23 K66 ["Image"]
      188 CALL                             R20 3 1
      189 SETTABLEKS                       R20 R19 K53 ["LeftColumn"]
      191 GETUPVAL                         R20 4
      192 GETTABLEKS                       R20 R20 K40 ["createElement"]
      194 GETUPVAL                         R21 7
      195 NEWTABLE                         R22 8 0
      197 GETIMPORT                        R23 K72 [UDim2.new]
      199 LOADN                            R24 1
      200 GETTABLEKS                       R26 R3 K63 ["TextSize"]
      202 MINUS                            R25 R26
      203 LOADN                            R26 1
      204 LOADN                            R27 0
      205 CALL                             R23 4 1
      206 SETTABLEKS                       R23 R22 K57 ["Size"]
      208 NAMECALL                         R23 R1 K65 ["getNextOrder"]
      210 CALL                             R23 1 1
      211 SETTABLEKS                       R23 R22 K58 ["LayoutOrder"]
      213 GETIMPORT                        R23 K74 [Enum.FillDirection.Vertical]
      215 SETTABLEKS                       R23 R22 K41 ["Layout"]
      217 GETTABLEKS                       R23 R3 K75 ["TitleDetailsSpacing"]
      219 SETTABLEKS                       R23 R22 K76 ["Spacing"]
      221 GETIMPORT                        R23 K50 [Enum.HorizontalAlignment.Left]
      223 SETTABLEKS                       R23 R22 K42 ["HorizontalAlignment"]
      225 GETIMPORT                        R23 K52 [Enum.VerticalAlignment.Top]
      227 SETTABLEKS                       R23 R22 K43 ["VerticalAlignment"]
      229 GETUPVAL                         R23 4
      230 GETTABLEKS                       R23 R23 K77 ["Change"]
      232 GETTABLEKS                       R23 R23 K78 ["AbsoluteSize"]
      234 SETTABLE                         R7 R22 R23
      235 DUPTABLE                         R23 K81 [{"WarningLabel", "Warnings"}]
      236 GETUPVAL                         R24 4
      237 GETTABLEKS                       R24 R24 K40 ["createElement"]
      239 GETUPVAL                         R25 9
      240 DUPTABLE                         R26 K87 [{["AutomaticSize"], ["Font"], ["Size"], ["Text"], ["TextColor"], ["TextSize"], ["TextXAlignment"], ["TextWrapped"] = True}]
      241 GETIMPORT                        R27 K89 [Enum.AutomaticSize.Y]
      243 SETTABLEKS                       R27 R26 K82 ["AutomaticSize"]
      245 GETTABLEKS                       R27 R3 K90 ["WarningFont"]
      247 SETTABLEKS                       R27 R26 K83 ["Font"]
      249 GETIMPORT                        R27 K92 [UDim2.fromScale]
      251 LOADN                            R28 1
      252 LOADN                            R29 0
      253 CALL                             R27 2 1
      254 SETTABLEKS                       R27 R26 K57 ["Size"]
      256 GETUPVAL                         R27 10
      257 MOVE                             R28 R2
      258 LOADK                            R29 K23 ["UGCValidation"]
      259 LOADK                            R30 K93 ["WarningLongTitle"]
      260 GETTABLEKS                       R33 R0 K94 ["Errors"]
      262 LENGTH                           R32 R33
      263 JUMPIFNOTEQKNIL                  R12 ; [+3]
      265 LOADN                            R33 0
      266 JUMP                             ; [+1]
      267 LOADN                            R33 1
      268 ADD                              R31 R32 R33
      269 CALL                             R27 4 1
      270 SETTABLEKS                       R27 R26 K29 ["Text"]
      272 GETTABLEKS                       R27 R3 K71 ["WarningColor"]
      274 SETTABLEKS                       R27 R26 K84 ["TextColor"]
      276 GETTABLEKS                       R27 R3 K63 ["TextSize"]
      278 SETTABLEKS                       R27 R26 K63 ["TextSize"]
      280 GETIMPORT                        R27 K95 [Enum.TextXAlignment.Left]
      282 SETTABLEKS                       R27 R26 K85 ["TextXAlignment"]
      284 CALL                             R24 2 1
      285 SETTABLEKS                       R24 R23 K79 ["WarningLabel"]
      287 GETUPVAL                         R24 4
      288 GETTABLEKS                       R24 R24 K40 ["createElement"]
      290 GETUPVAL                         R25 11
      291 NEWTABLE                         R26 8 0
      293 GETIMPORT                        R27 K89 [Enum.AutomaticSize.Y]
      295 SETTABLEKS                       R27 R26 K96 ["AutomaticCanvasSize"]
      297 GETIMPORT                        R27 K72 [UDim2.new]
      299 LOADN                            R28 1
      300 LOADN                            R29 0
      301 LOADN                            R30 0
      302 SUB                              R31 R5 R8
      303 CALL                             R27 4 1
      304 SETTABLEKS                       R27 R26 K57 ["Size"]
      306 GETIMPORT                        R27 K74 [Enum.FillDirection.Vertical]
      308 SETTABLEKS                       R27 R26 K41 ["Layout"]
      310 GETIMPORT                        R27 K98 [UDim.new]
      312 LOADN                            R28 0
      313 GETTABLEKS                       R29 R3 K99 ["DetailsSpacing"]
      315 CALL                             R27 2 1
      316 SETTABLEKS                       R27 R26 K76 ["Spacing"]
      318 GETUPVAL                         R27 4
      319 GETTABLEKS                       R27 R27 K77 ["Change"]
      321 GETTABLEKS                       R27 R27 K100 ["AbsolutePosition"]
      323 SETTABLE                         R10 R26 R27
      324 NEWTABLE                         R27 0 2
      326 MOVE                             R28 R12
      327 JUMPIFNOT                        R28 ; [+141]
      328 GETUPVAL                         R28 4
      329 GETTABLEKS                       R28 R28 K40 ["createElement"]
      331 GETUPVAL                         R29 4
      332 GETTABLEKS                       R29 R29 K101 ["Fragment"]
      334 NEWTABLE                         R30 0 0
      336 DUPTABLE                         R31 K104 [{"Header", "ErrorText"}]
      337 GETUPVAL                         R32 4
      338 GETTABLEKS                       R32 R32 K40 ["createElement"]
      340 GETUPVAL                         R33 9
      341 DUPTABLE                         R34 K106 [{["Text"], ["Style"] = "Bold", ["AutomaticSize"], ["Size"], ["TextXAlignment"], ["TextSize"], ["TextWrapped"] = True, ["LayoutOrder"]}]
      342 LOADK                            R37 K23 ["UGCValidation"]
      343 LOADK                            R38 K107 ["PermissionsRequiredHeader"]
      344 NAMECALL                         R35 R2 K25 ["getText"]
      346 CALL                             R35 3 1
      347 SETTABLEKS                       R35 R34 K29 ["Text"]
      349 GETIMPORT                        R35 K89 [Enum.AutomaticSize.Y]
      351 SETTABLEKS                       R35 R34 K82 ["AutomaticSize"]
      353 GETIMPORT                        R35 K92 [UDim2.fromScale]
      355 LOADN                            R36 1
      356 LOADN                            R37 0
      357 CALL                             R35 2 1
      358 SETTABLEKS                       R35 R34 K57 ["Size"]
      360 GETIMPORT                        R35 K95 [Enum.TextXAlignment.Left]
      362 SETTABLEKS                       R35 R34 K85 ["TextXAlignment"]
      364 GETTABLEKS                       R35 R3 K63 ["TextSize"]
      366 SETTABLEKS                       R35 R34 K63 ["TextSize"]
      368 NAMECALL                         R35 R1 K65 ["getNextOrder"]
      370 CALL                             R35 1 1
      371 SETTABLEKS                       R35 R34 K58 ["LayoutOrder"]
      373 CALL                             R32 2 1
      374 SETTABLEKS                       R32 R31 K102 ["Header"]
      376 GETUPVAL                         R32 4
      377 GETTABLEKS                       R32 R32 K40 ["createElement"]
      379 GETUPVAL                         R33 12
      380 DUPTABLE                         R34 K110 [{"LayoutOrder", "Text", "TextProps", "HorizontalAlignment", "LinkMap"}]
      381 NAMECALL                         R35 R1 K65 ["getNextOrder"]
      383 CALL                             R35 1 1
      384 SETTABLEKS                       R35 R34 K58 ["LayoutOrder"]
      386 JUMPIFNOTEQKS                    R12 K111 ["MissingIdVerification"] ; [+7]
      388 LOADK                            R37 K23 ["UGCValidation"]
      389 LOADK                            R38 K112 ["UploadBundleDenied_MissingIdVerification_Text"]
      390 NAMECALL                         R35 R2 K25 ["getText"]
      392 CALL                             R35 3 1
      393 JUMP                             ; [+16]
      394 JUMPIFNOTEQKS                    R12 K113 ["MissingPremiumSubscriptionTier"] ; [+7]
      396 LOADK                            R37 K23 ["UGCValidation"]
      397 LOADK                            R38 K114 ["UploadBundleDenied_MissingPremiumSubscriptionTier_Text"]
      398 NAMECALL                         R35 R2 K25 ["getText"]
      400 CALL                             R35 3 1
      401 JUMP                             ; [+8]
      402 LOADK                            R37 K23 ["UGCValidation"]
      403 LOADK                            R38 K115 ["UploadBundleDenied_UnknownError"]
      404 DUPTABLE                         R39 K117 [{"errorCode"}]
      405 SETTABLEKS                       R12 R39 K116 ["errorCode"]
      407 NAMECALL                         R35 R2 K25 ["getText"]
      409 CALL                             R35 4 1
      410 SETTABLEKS                       R35 R34 K29 ["Text"]
      412 DUPTABLE                         R35 K118 [{"Font", "TextSize", "TextXAlignment"}]
      413 GETIMPORT                        R36 K120 [Enum.Font.SourceSans]
      415 SETTABLEKS                       R36 R35 K83 ["Font"]
      417 GETTABLEKS                       R36 R3 K63 ["TextSize"]
      419 SETTABLEKS                       R36 R35 K63 ["TextSize"]
      421 GETIMPORT                        R36 K95 [Enum.TextXAlignment.Left]
      423 SETTABLEKS                       R36 R35 K85 ["TextXAlignment"]
      425 SETTABLEKS                       R35 R34 K108 ["TextProps"]
      427 GETIMPORT                        R35 K50 [Enum.HorizontalAlignment.Left]
      429 SETTABLEKS                       R35 R34 K42 ["HorizontalAlignment"]
      431 NEWTABLE                         R35 2 0
      433 DUPTABLE                         R36 K123 [{"LinkText", "LinkCallback"}]
      434 LOADK                            R39 K23 ["UGCValidation"]
      435 LOADK                            R40 K124 ["UploadBundleDenied_MissingIdVerification_Link"]
      436 NAMECALL                         R37 R2 K25 ["getText"]
      438 CALL                             R37 3 1
      439 SETTABLEKS                       R37 R36 K121 ["LinkText"]
      441 DUPCLOSURE                       R37 K125 [PROTO_3]
      442 CAPTURE                          UPVAL U13
      443 CAPTURE                          UPVAL U14
      444 SETTABLEKS                       R37 R36 K122 ["LinkCallback"]
      446 SETTABLEKS                       R36 R35 K126 ["[Age_Verified]"]
      448 DUPTABLE                         R36 K123 [{"LinkText", "LinkCallback"}]
      449 LOADK                            R39 K23 ["UGCValidation"]
      450 LOADK                            R40 K127 ["UploadBundleDenied_MissingPremiumSubscriptionTier_Link"]
      451 NAMECALL                         R37 R2 K25 ["getText"]
      453 CALL                             R37 3 1
      454 SETTABLEKS                       R37 R36 K121 ["LinkText"]
      456 DUPCLOSURE                       R37 K128 [PROTO_4]
      457 CAPTURE                          UPVAL U13
      458 CAPTURE                          UPVAL U15
      459 SETTABLEKS                       R37 R36 K122 ["LinkCallback"]
      461 SETTABLEKS                       R36 R35 K129 ["[Premium_1000_Or_2200_Subscription]"]
      463 SETTABLEKS                       R35 R34 K109 ["LinkMap"]
      465 CALL                             R32 2 1
      466 SETTABLEKS                       R32 R31 K103 ["ErrorText"]
      468 CALL                             R28 3 1
      469 LOADB                            R29 0
      470 GETTABLEKS                       R31 R0 K94 ["Errors"]
      472 LENGTH                           R30 R31
      473 LOADN                            R31 0
      474 JUMPIFNOTLT                      R31 R30 ; [+63]
      476 GETUPVAL                         R29 4
      477 GETTABLEKS                       R29 R29 K40 ["createElement"]
      479 GETUPVAL                         R30 4
      480 GETTABLEKS                       R30 R30 K101 ["Fragment"]
      482 NEWTABLE                         R31 0 0
      484 DUPTABLE                         R32 K130 [{"Header"}]
      485 GETUPVAL                         R33 4
      486 GETTABLEKS                       R33 R33 K40 ["createElement"]
      488 GETUPVAL                         R34 9
      489 DUPTABLE                         R35 K106 [{["Text"], ["Style"] = "Bold", ["AutomaticSize"], ["Size"], ["TextXAlignment"], ["TextSize"], ["TextWrapped"] = True, ["LayoutOrder"]}]
      490 LOADK                            R38 K23 ["UGCValidation"]
      491 LOADK                            R39 K131 ["ValidationErrorsHeader"]
      492 NAMECALL                         R36 R2 K25 ["getText"]
      494 CALL                             R36 3 1
      495 SETTABLEKS                       R36 R35 K29 ["Text"]
      497 GETIMPORT                        R36 K89 [Enum.AutomaticSize.Y]
      499 SETTABLEKS                       R36 R35 K82 ["AutomaticSize"]
      501 GETIMPORT                        R36 K92 [UDim2.fromScale]
      503 LOADN                            R37 1
      504 LOADN                            R38 0
      505 CALL                             R36 2 1
      506 SETTABLEKS                       R36 R35 K57 ["Size"]
      508 GETIMPORT                        R36 K95 [Enum.TextXAlignment.Left]
      510 SETTABLEKS                       R36 R35 K85 ["TextXAlignment"]
      512 GETTABLEKS                       R36 R3 K63 ["TextSize"]
      514 SETTABLEKS                       R36 R35 K63 ["TextSize"]
      516 NAMECALL                         R36 R1 K65 ["getNextOrder"]
      518 CALL                             R36 1 1
      519 SETTABLEKS                       R36 R35 K58 ["LayoutOrder"]
      521 CALL                             R33 2 1
      522 SETTABLEKS                       R33 R32 K102 ["Header"]
      524 GETUPVAL                         R33 16
      525 GETTABLEKS                       R33 R33 K132 ["map"]
      527 GETTABLEKS                       R34 R0 K94 ["Errors"]
      529 NEWCLOSURE                       R35 P5
      530 CAPTURE                          UPVAL U4
      531 CAPTURE                          UPVAL U9
      532 CAPTURE                          VAL R2
      533 CAPTURE                          UPVAL U17
      534 CAPTURE                          VAL R3
      535 CAPTURE                          VAL R1
      536 CALL                             R33 2 -1
      537 CALL                             R29 -1 1
      538 SETLIST                          R27 R28 2 [1]
      540 CALL                             R24 3 1
      541 SETTABLEKS                       R24 R23 K80 ["Warnings"]
      543 CALL                             R20 3 1
      544 SETTABLEKS                       R20 R19 K54 ["RightColumn"]
      546 GETTABLEKS                       R21 R0 K33 ["ValidationCompleted"]
      548 NOT                              R20 R21
      549 JUMPIFNOT                        R20 ; [+5]
      550 GETUPVAL                         R20 4
      551 GETTABLEKS                       R20 R20 K40 ["createElement"]
      553 LOADK                            R21 K133 ["Folder"]
      554 CALL                             R20 1 1
      555 SETTABLEKS                       R20 R19 K55 ["Rerun_Disabled"]
      557 CALL                             R16 3 1
      558 SETTABLEKS                       R16 R15 K38 ["Contents"]
      560 GETUPVAL                         R16 18
      561 CALL                             R16 0 1
      562 JUMPIFNOT                        R16 ; [+99]
      563 GETUPVAL                         R16 19
      564 GETTABLEKS                       R16 R16 K134 ["join"]
      566 NAMECALL                         R17 R4 K135 ["GetUri"]
      568 CALL                             R17 1 1
      569 DUPTABLE                         R18 K140 [{["Category"] = "Widget", ["ItemId"] = "Dialog/UGCValidationError"}]
      570 CALL                             R16 2 1
      571 GETUPVAL                         R17 4
      572 GETTABLEKS                       R17 R17 K40 ["createElement"]
      574 GETUPVAL                         R18 20
      575 DUPTABLE                         R19 K153 [{["uri"], ["type"] = "Default", ["title"] = , ["windowTitle"], ["modal"] = True, ["resizable"] = True, ["minSize"], ["width"], ["primaryAction"], ["secondaryAction"], ["escapeAction"]}]
      576 SETTABLEKS                       R16 R19 K141 ["uri"]
      578 GETTABLEKS                       R20 R14 K14 ["Title"]
      580 SETTABLEKS                       R20 R19 K145 ["windowTitle"]
      582 GETUPVAL                         R20 21
      583 GETTABLEKS                       R21 R3 K26 ["AlertMinContentSize"]
      585 CALL                             R20 1 1
      586 SETTABLEKS                       R20 R19 K148 ["minSize"]
      588 GETTABLEKS                       R21 R3 K26 ["AlertMinContentSize"]
      590 GETTABLEKS                       R21 R21 K155 ["X"]
      592 ADDK                             R20 R21 K154 [40]
      593 SETTABLEKS                       R20 R19 K149 ["width"]
      595 DUPTABLE                         R20 K158 [{"uri", "text", "onActivated"}]
      596 GETUPVAL                         R21 19
      597 GETTABLEKS                       R21 R21 K159 ["child"]
      599 MOVE                             R22 R16
      600 LOADK                            R23 K35 ["ok"]
      601 CALL                             R21 2 1
      602 SETTABLEKS                       R21 R20 K141 ["uri"]
      604 LOADK                            R23 K23 ["UGCValidation"]
      605 LOADK                            R24 K37 ["OK"]
      606 NAMECALL                         R21 R2 K25 ["getText"]
      608 CALL                             R21 3 1
      609 SETTABLEKS                       R21 R20 K156 ["text"]
      611 NEWCLOSURE                       R21 P6
      612 CAPTURE                          VAL R0
      613 SETTABLEKS                       R21 R20 K157 ["onActivated"]
      615 SETTABLEKS                       R20 R19 K150 ["primaryAction"]
      617 DUPTABLE                         R20 K161 [{"uri", "text", "disabled", "onActivated"}]
      618 GETUPVAL                         R21 19
      619 GETTABLEKS                       R21 R21 K159 ["child"]
      621 MOVE                             R22 R16
      622 LOADK                            R23 K28 ["rerun"]
      623 CALL                             R21 2 1
      624 SETTABLEKS                       R21 R20 K141 ["uri"]
      626 LOADK                            R23 K23 ["UGCValidation"]
      627 LOADK                            R24 K32 ["RerunValidation"]
      628 NAMECALL                         R21 R2 K25 ["getText"]
      630 CALL                             R21 3 1
      631 SETTABLEKS                       R21 R20 K156 ["text"]
      633 GETTABLEKS                       R22 R0 K33 ["ValidationCompleted"]
      635 NOT                              R21 R22
      636 SETTABLEKS                       R21 R20 K160 ["disabled"]
      638 NEWCLOSURE                       R21 P7
      639 CAPTURE                          VAL R0
      640 SETTABLEKS                       R21 R20 K157 ["onActivated"]
      642 SETTABLEKS                       R20 R19 K151 ["secondaryAction"]
      644 DUPTABLE                         R20 K163 [{"uri", "onClose"}]
      645 GETUPVAL                         R21 19
      646 GETTABLEKS                       R21 R21 K159 ["child"]
      648 MOVE                             R22 R16
      649 LOADK                            R23 K164 ["Escape"]
      650 CALL                             R21 2 1
      651 SETTABLEKS                       R21 R20 K141 ["uri"]
      653 GETTABLEKS                       R21 R0 K21 ["OnClose"]
      655 SETTABLEKS                       R21 R20 K162 ["onClose"]
      657 SETTABLEKS                       R20 R19 K152 ["escapeAction"]
      659 MOVE                             R20 R15
      660 CALL                             R17 3 -1
      661 RETURN                           R17 -1
      662 GETUPVAL                         R16 4
      663 GETTABLEKS                       R16 R16 K40 ["createElement"]
      665 GETUPVAL                         R17 22
      666 MOVE                             R18 R14
      667 MOVE                             R19 R15
      668 CALL                             R16 3 -1
      669 RETURN                           R16 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["BrowserService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AvatarCompatibilityPreviewer"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Dash"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["Framework"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K10 ["Packages"]
       31 GETTABLEKS                       R5 R5 K13 ["React"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R1 K10 ["Packages"]
       38 GETTABLEKS                       R6 R6 K14 ["StudioFoundation"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K9 [require]
       43 GETTABLEKS                       R7 R1 K10 ["Packages"]
       45 GETTABLEKS                       R7 R7 K15 ["UGCValidation"]
       47 CALL                             R6 1 1
       48 GETIMPORT                        R7 K9 [require]
       50 GETTABLEKS                       R8 R1 K16 ["Src"]
       52 GETTABLEKS                       R8 R8 K17 ["Components"]
       54 GETTABLEKS                       R8 R8 K18 ["UGCValidationContext"]
       56 CALL                             R7 1 1
       57 GETIMPORT                        R8 K9 [require]
       59 GETTABLEKS                       R9 R1 K16 ["Src"]
       61 GETTABLEKS                       R9 R9 K19 ["Resources"]
       63 GETTABLEKS                       R9 R9 K20 ["Theme"]
       65 CALL                             R8 1 1
       66 GETIMPORT                        R9 K9 [require]
       68 GETTABLEKS                       R10 R1 K16 ["Src"]
       70 GETTABLEKS                       R10 R10 K21 ["Util"]
       72 GETTABLEKS                       R10 R10 K22 ["exhaustiveMatch"]
       74 CALL                             R9 1 1
       75 GETIMPORT                        R10 K9 [require]
       77 GETTABLEKS                       R11 R1 K16 ["Src"]
       79 GETTABLEKS                       R11 R11 K21 ["Util"]
       81 GETTABLEKS                       R11 R11 K23 ["localizePlural"]
       83 CALL                             R10 1 1
       84 GETIMPORT                        R11 K9 [require]
       86 GETTABLEKS                       R12 R1 K16 ["Src"]
       88 GETTABLEKS                       R12 R12 K24 ["Flags"]
       90 GETTABLEKS                       R12 R12 K25 ["getFFlagAvatarCompatibilityPreviewerMigrateStyledDialog"]
       92 CALL                             R11 1 1
       93 GETIMPORT                        R12 K1 [game]
       95 LOADK                            R14 K26 ["AvatarPreviewerAgeIDVerificationLink"]
       96 LOADK                            R15 K27 ["https://en.help.roblox.com/hc/en-us/articles/4407282410644-Age-ID-Verification"]
       97 NAMECALL                         R12 R12 K28 ["DefineFastString"]
       99 CALL                             R12 3 1
      100 GETIMPORT                        R13 K1 [game]
      102 LOADK                            R15 K29 ["AvatarPreviewerPremiumLink"]
      103 LOADK                            R16 K30 ["https://www.roblox.com/premium/membership"]
      104 NAMECALL                         R13 R13 K28 ["DefineFastString"]
      106 CALL                             R13 3 1
      107 GETTABLEKS                       R14 R3 K31 ["UI"]
      109 GETTABLEKS                       R15 R14 K32 ["Image"]
      111 GETTABLEKS                       R16 R14 K33 ["TextLabel"]
      113 GETTABLEKS                       R17 R14 K34 ["TextWithLinks"]
      115 GETTABLEKS                       R18 R14 K35 ["Pane"]
      117 GETTABLEKS                       R19 R14 K36 ["ScrollingFrame"]
      119 GETTABLEKS                       R20 R14 K37 ["StyledDialog"]
      121 GETTABLEKS                       R21 R5 K17 ["Components"]
      123 GETTABLEKS                       R21 R21 K38 ["Dialog"]
      125 GETTABLEKS                       R22 R5 K17 ["Components"]
      127 GETTABLEKS                       R22 R22 K39 ["getResizableDialogWindowSize"]
      129 GETTABLEKS                       R23 R5 K21 ["Util"]
      131 GETTABLEKS                       R23 R23 K40 ["StudioUri"]
      133 GETTABLEKS                       R24 R3 K21 ["Util"]
      135 GETTABLEKS                       R24 R24 K41 ["LayoutOrderIterator"]
      137 GETTABLEKS                       R25 R3 K21 ["Util"]
      139 GETTABLEKS                       R25 R25 K42 ["StyleModifier"]
      141 GETTABLEKS                       R26 R3 K43 ["ContextServices"]
      143 GETTABLEKS                       R26 R26 K44 ["Localization"]
      145 GETTABLEKS                       R27 R3 K43 ["ContextServices"]
      147 GETTABLEKS                       R27 R27 K45 ["Plugin"]
      149 GETTABLEKS                       R28 R3 K43 ["ContextServices"]
      151 GETTABLEKS                       R28 R28 K46 ["Stylizer"]
      153 DUPCLOSURE                       R29 K47 [PROTO_8]
      154 CAPTURE                          VAL R24
      155 CAPTURE                          VAL R26
      156 CAPTURE                          VAL R28
      157 CAPTURE                          VAL R27
      158 CAPTURE                          VAL R4
      159 CAPTURE                          VAL R7
      160 CAPTURE                          VAL R25
      161 CAPTURE                          VAL R18
      162 CAPTURE                          VAL R15
      163 CAPTURE                          VAL R16
      164 CAPTURE                          VAL R10
      165 CAPTURE                          VAL R19
      166 CAPTURE                          VAL R17
      167 CAPTURE                          VAL R0
      168 CAPTURE                          VAL R12
      169 CAPTURE                          VAL R13
      170 CAPTURE                          VAL R2
      171 CAPTURE                          VAL R9
      172 CAPTURE                          VAL R11
      173 CAPTURE                          VAL R23
      174 CAPTURE                          VAL R21
      175 CAPTURE                          VAL R22
      176 CAPTURE                          VAL R20
      177 RETURN                           R29 1
