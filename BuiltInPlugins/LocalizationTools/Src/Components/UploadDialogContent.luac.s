PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K5 [{"AutomaticSize", "Text", "TextColor", "LayoutOrder"}]
        5 GETIMPORT                        R4 K8 [Enum.AutomaticSize.XY]
        7 SETTABLEKS                       R4 R3 K1 ["AutomaticSize"]
        9 GETTABLEKS                       R4 R0 K2 ["Text"]
       11 SETTABLEKS                       R4 R3 K2 ["Text"]
       13 GETTABLEKS                       R4 R0 K9 ["Color"]
       15 SETTABLEKS                       R4 R3 K3 ["TextColor"]
       17 GETTABLEKS                       R4 R0 K4 ["LayoutOrder"]
       19 SETTABLEKS                       R4 R3 K4 ["LayoutOrder"]
       21 CALL                             R1 2 -1
       22 RETURN                           R1 -1

PROTO_1:
        0 LOADB                            R1 1
        1 GETTABLEKS                       R2 R0 K0 ["Content"]
        3 JUMPIFEQKS                       R2 K1 [""] ; [+12]
        5 LOADB                            R1 1
        6 GETTABLEKS                       R2 R0 K0 ["Content"]
        8 JUMPIFEQKNIL                     R2 ; [+7]
       10 GETTABLEKS                       R2 R0 K0 ["Content"]
       12 JUMPIFEQKN                       R2 K2 [0] ; [+2]
       14 LOADB                            R1 0 +1
       15 LOADB                            R1 1
       16 JUMPIFNOT                        R1 ; [+3]
       17 GETTABLEKS                       R2 R0 K3 ["ColorB"]
       19 JUMPIF                           R2 ; [+2]
       20 GETTABLEKS                       R2 R0 K4 ["ColorA"]
       22 GETIMPORT                        R3 K7 [string.format]
       24 LOADK                            R4 K8 ["%s %s"]
       25 GETTABLEKS                       R5 R0 K9 ["PreText"]
       27 JUMPIFNOT                        R1 ; [+2]
       28 LOADK                            R6 K10 ["none"]
       29 JUMP                             ; [+6]
       30 GETTABLEKS                       R7 R0 K0 ["Content"]
       32 FASTCALL1                        TOSTRING R7 ; [+2]
       33 GETIMPORT                        R6 K12 [tostring]
       35 CALL                             R6 1 1
       36 CALL                             R3 3 1
       37 GETUPVAL                         R4 0
       38 GETTABLEKS                       R4 R4 K13 ["createElement"]
       40 GETUPVAL                         R5 1
       41 DUPTABLE                         R6 K17 [{"Text", "Color", "LayoutOrder"}]
       42 SETTABLEKS                       R3 R6 K14 ["Text"]
       44 SETTABLEKS                       R2 R6 K15 ["Color"]
       46 GETTABLEKS                       R7 R0 K16 ["LayoutOrder"]
       48 SETTABLEKS                       R7 R6 K16 ["LayoutOrder"]
       50 CALL                             R4 2 -1
       51 RETURN                           R4 -1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["Content"]
        2 JUMPIFEQKNIL                     R1 ; [+30]
        4 GETTABLEKS                       R1 R0 K0 ["Content"]
        6 JUMPIFEQKS                       R1 K1 [""] ; [+26]
        8 GETIMPORT                        R1 K4 [string.format]
       10 LOADK                            R2 K5 ["%s %s"]
       11 GETTABLEKS                       R3 R0 K6 ["PreText"]
       13 GETTABLEKS                       R4 R0 K0 ["Content"]
       15 CALL                             R1 3 1
       16 GETUPVAL                         R2 0
       17 GETTABLEKS                       R2 R2 K7 ["createElement"]
       19 GETUPVAL                         R3 1
       20 DUPTABLE                         R4 K11 [{"Text", "Color", "LayoutOrder"}]
       21 SETTABLEKS                       R1 R4 K8 ["Text"]
       23 GETTABLEKS                       R5 R0 K9 ["Color"]
       25 SETTABLEKS                       R5 R4 K9 ["Color"]
       27 GETTABLEKS                       R5 R0 K10 ["LayoutOrder"]
       29 SETTABLEKS                       R5 R4 K10 ["LayoutOrder"]
       31 CALL                             R2 2 -1
       32 RETURN                           R2 -1
       33 LOADNIL                          R1
       34 RETURN                           R1 1

PROTO_3:
        0 GETTABLEKS                       R2 R0 K0 ["Count"]
        2 LOADN                            R3 0
        3 JUMPIFLT                         R3 R2 ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 JUMPIFNOT                        R1 ; [+3]
        8 GETTABLEKS                       R2 R0 K1 ["EnabledColor"]
       10 JUMPIF                           R2 ; [+2]
       11 GETTABLEKS                       R2 R0 K2 ["DisabledColor"]
       13 GETIMPORT                        R3 K5 [string.format]
       15 LOADK                            R4 K6 ["%s %d"]
       16 GETTABLEKS                       R5 R0 K7 ["PreText"]
       18 GETTABLEKS                       R6 R0 K0 ["Count"]
       20 CALL                             R3 3 1
       21 GETUPVAL                         R4 0
       22 GETTABLEKS                       R4 R4 K8 ["createElement"]
       24 GETUPVAL                         R5 1
       25 DUPTABLE                         R6 K12 [{"Text", "Color", "LayoutOrder"}]
       26 SETTABLEKS                       R3 R6 K9 ["Text"]
       28 SETTABLEKS                       R2 R6 K10 ["Color"]
       30 GETTABLEKS                       R7 R0 K11 ["LayoutOrder"]
       32 SETTABLEKS                       R7 R6 K11 ["LayoutOrder"]
       34 CALL                             R4 2 -1
       35 RETURN                           R4 -1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["CancelCallback"]
        8 GETTABLEKS                       R5 R1 K4 ["OkCallback"]
       10 GETTABLEKS                       R6 R1 K5 ["PatchInfo"]
       12 GETTABLEKS                       R6 R6 K6 ["totalRows"]
       14 GETTABLEKS                       R7 R1 K5 ["PatchInfo"]
       16 GETTABLEKS                       R7 R7 K7 ["totalTranslations"]
       18 GETTABLEKS                       R8 R1 K5 ["PatchInfo"]
       20 GETTABLEKS                       R8 R8 K8 ["supportedLocales"]
       22 GETTABLEKS                       R9 R1 K5 ["PatchInfo"]
       24 GETTABLEKS                       R9 R9 K9 ["unsupportedLocales"]
       26 GETTABLEKS                       R10 R1 K5 ["PatchInfo"]
       28 GETTABLEKS                       R10 R10 K10 ["numAddedEntries"]
       30 GETTABLEKS                       R11 R1 K5 ["PatchInfo"]
       32 GETTABLEKS                       R11 R11 K11 ["numAddedTranslations"]
       34 GETTABLEKS                       R12 R1 K5 ["PatchInfo"]
       36 GETTABLEKS                       R12 R12 K12 ["numChangedTranslations"]
       38 GETTABLEKS                       R13 R1 K5 ["PatchInfo"]
       40 GETTABLEKS                       R13 R13 K13 ["includeDeletes"]
       42 GETTABLEKS                       R14 R1 K5 ["PatchInfo"]
       44 GETTABLEKS                       R14 R14 K14 ["numRemovedEntries"]
       46 GETTABLEKS                       R15 R1 K5 ["PatchInfo"]
       48 GETTABLEKS                       R15 R15 K15 ["numRemovedTranslations"]
       50 GETTABLEKS                       R16 R1 K5 ["PatchInfo"]
       52 GETTABLEKS                       R16 R16 K16 ["newLanguages"]
       54 LOADNIL                          R17
       55 ADD                              R21 R11 R12
       56 ADD                              R20 R21 R15
       57 ADD                              R19 R20 R10
       58 ADD                              R18 R19 R14
       59 JUMPIFNOTEQKN                    R18 K17 [0] ; [+8]
       61 LOADK                            R20 K18 ["UploadDialogContent"]
       62 LOADK                            R21 K19 ["PatchEmptyMessage"]
       63 NAMECALL                         R18 R3 K20 ["getText"]
       65 CALL                             R18 3 1
       66 MOVE                             R17 R18
       67 JUMP                             ; [+6]
       68 LOADK                            R20 K18 ["UploadDialogContent"]
       69 LOADK                            R21 K21 ["UploadPatchMessage"]
       70 NAMECALL                         R18 R3 K20 ["getText"]
       72 CALL                             R18 3 1
       73 MOVE                             R17 R18
       74 GETUPVAL                         R18 0
       75 GETTABLEKS                       R18 R18 K22 ["createElement"]
       77 LOADK                            R19 K23 ["Frame"]
       78 DUPTABLE                         R20 K27 [{["BackgroundTransparency"] = 0, ["BackgroundColor3"], ["Size"]}]
       79 GETTABLEKS                       R21 R2 K28 ["MainBackground"]
       81 SETTABLEKS                       R21 R20 K25 ["BackgroundColor3"]
       83 GETIMPORT                        R21 K31 [UDim2.fromScale]
       85 LOADN                            R22 1
       86 LOADN                            R23 1
       87 CALL                             R21 2 1
       88 SETTABLEKS                       R21 R20 K26 ["Size"]
       90 DUPTABLE                         R21 K36 [{"Padding", "Layout", "InfoFrame", "ButtonFrame"}]
       91 GETUPVAL                         R22 0
       92 GETTABLEKS                       R22 R22 K22 ["createElement"]
       94 LOADK                            R23 K37 ["UIPadding"]
       95 DUPTABLE                         R24 K41 [{"PaddingLeft", "PaddingRight", "PaddingTop"}]
       96 GETIMPORT                        R25 K44 [UDim.new]
       98 LOADN                            R26 0
       99 GETTABLEKS                       R27 R2 K32 ["Padding"]
      101 CALL                             R25 2 1
      102 SETTABLEKS                       R25 R24 K38 ["PaddingLeft"]
      104 GETIMPORT                        R25 K44 [UDim.new]
      106 LOADN                            R26 0
      107 GETTABLEKS                       R27 R2 K32 ["Padding"]
      109 CALL                             R25 2 1
      110 SETTABLEKS                       R25 R24 K39 ["PaddingRight"]
      112 GETIMPORT                        R25 K44 [UDim.new]
      114 LOADN                            R26 0
      115 GETTABLEKS                       R27 R2 K32 ["Padding"]
      117 CALL                             R25 2 1
      118 SETTABLEKS                       R25 R24 K40 ["PaddingTop"]
      120 CALL                             R22 2 1
      121 SETTABLEKS                       R22 R21 K32 ["Padding"]
      123 GETUPVAL                         R22 0
      124 GETTABLEKS                       R22 R22 K22 ["createElement"]
      126 LOADK                            R23 K45 ["UIListLayout"]
      127 DUPTABLE                         R24 K47 [{"SortOrder"}]
      128 GETIMPORT                        R25 K50 [Enum.SortOrder.LayoutOrder]
      130 SETTABLEKS                       R25 R24 K46 ["SortOrder"]
      132 CALL                             R22 2 1
      133 SETTABLEKS                       R22 R21 K33 ["Layout"]
      135 GETUPVAL                         R22 0
      136 GETTABLEKS                       R22 R22 K22 ["createElement"]
      138 LOADK                            R23 K23 ["Frame"]
      139 DUPTABLE                         R24 K52 [{["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1, ["Size"]}]
      140 GETIMPORT                        R25 K53 [UDim2.new]
      142 LOADN                            R26 1
      143 LOADN                            R27 0
      144 LOADN                            R28 0
      145 GETTABLEKS                       R29 R2 K54 ["PatchInfoFrameHeight"]
      147 CALL                             R25 4 1
      148 SETTABLEKS                       R25 R24 K26 ["Size"]
      150 DUPTABLE                         R25 K60 [{"Layout", "TableContentTitle", "TableContentFrame", "ThisPatchWillTitle", "ThisPatchWillFrame", "Message"}]
      151 GETUPVAL                         R26 0
      152 GETTABLEKS                       R26 R26 K22 ["createElement"]
      154 LOADK                            R27 K45 ["UIListLayout"]
      155 DUPTABLE                         R28 K47 [{"SortOrder"}]
      156 GETIMPORT                        R29 K50 [Enum.SortOrder.LayoutOrder]
      158 SETTABLEKS                       R29 R28 K46 ["SortOrder"]
      160 CALL                             R26 2 1
      161 SETTABLEKS                       R26 R25 K33 ["Layout"]
      163 GETUPVAL                         R26 0
      164 GETTABLEKS                       R26 R26 K22 ["createElement"]
      166 GETUPVAL                         R27 1
      167 DUPTABLE                         R28 K63 [{["Color"], ["LayoutOrder"] = 1, ["Text"]}]
      168 GETTABLEKS                       R29 R2 K64 ["BrightText"]
      170 SETTABLEKS                       R29 R28 K61 ["Color"]
      172 LOADK                            R31 K18 ["UploadDialogContent"]
      173 LOADK                            R32 K65 ["PatchContainsLabel"]
      174 NAMECALL                         R29 R3 K20 ["getText"]
      176 CALL                             R29 3 1
      177 SETTABLEKS                       R29 R28 K62 ["Text"]
      179 CALL                             R26 2 1
      180 SETTABLEKS                       R26 R25 K55 ["TableContentTitle"]
      182 GETUPVAL                         R26 0
      183 GETTABLEKS                       R26 R26 K22 ["createElement"]
      185 LOADK                            R27 K23 ["Frame"]
      186 DUPTABLE                         R28 K67 [{["BackgroundTransparency"] = 1, ["LayoutOrder"] = 2, ["Size"]}]
      187 GETIMPORT                        R29 K53 [UDim2.new]
      189 LOADN                            R30 1
      190 LOADN                            R31 0
      191 LOADN                            R32 0
      192 GETTABLEKS                       R33 R2 K68 ["TableContentsFrameHeight"]
      194 CALL                             R29 4 1
      195 SETTABLEKS                       R29 R28 K26 ["Size"]
      197 DUPTABLE                         R29 K73 [{"Layout", "Padding", "TotalRowsLine", "TranslationsLine", "SupportedLocales", "UnsupportedLocales"}]
      198 GETUPVAL                         R30 0
      199 GETTABLEKS                       R30 R30 K22 ["createElement"]
      201 LOADK                            R31 K45 ["UIListLayout"]
      202 DUPTABLE                         R32 K47 [{"SortOrder"}]
      203 GETIMPORT                        R33 K50 [Enum.SortOrder.LayoutOrder]
      205 SETTABLEKS                       R33 R32 K46 ["SortOrder"]
      207 CALL                             R30 2 1
      208 SETTABLEKS                       R30 R29 K33 ["Layout"]
      210 GETUPVAL                         R30 0
      211 GETTABLEKS                       R30 R30 K22 ["createElement"]
      213 LOADK                            R31 K37 ["UIPadding"]
      214 DUPTABLE                         R32 K74 [{"PaddingLeft", "PaddingTop"}]
      215 GETIMPORT                        R33 K44 [UDim.new]
      217 LOADN                            R34 0
      218 GETTABLEKS                       R35 R2 K75 ["TableContentPaddingLeft"]
      220 CALL                             R33 2 1
      221 SETTABLEKS                       R33 R32 K38 ["PaddingLeft"]
      223 GETIMPORT                        R33 K44 [UDim.new]
      225 LOADN                            R34 0
      226 GETTABLEKS                       R35 R2 K76 ["TableContentPaddingTop"]
      228 CALL                             R33 2 1
      229 SETTABLEKS                       R33 R32 K40 ["PaddingTop"]
      231 CALL                             R30 2 1
      232 SETTABLEKS                       R30 R29 K32 ["Padding"]
      234 GETUPVAL                         R30 0
      235 GETTABLEKS                       R30 R30 K22 ["createElement"]
      237 GETUPVAL                         R31 2
      238 DUPTABLE                         R32 K81 [{["PreText"], ["Content"], ["ColorA"], ["ColorB"], ["LayoutOrder"] = 1}]
      239 LOADK                            R35 K18 ["UploadDialogContent"]
      240 LOADK                            R36 K82 ["PatchTotalRowsLabel"]
      241 NAMECALL                         R33 R3 K20 ["getText"]
      243 CALL                             R33 3 1
      244 SETTABLEKS                       R33 R32 K77 ["PreText"]
      246 SETTABLEKS                       R6 R32 K78 ["Content"]
      248 GETTABLEKS                       R33 R2 K64 ["BrightText"]
      250 SETTABLEKS                       R33 R32 K79 ["ColorA"]
      252 GETTABLEKS                       R33 R2 K83 ["ErrorText"]
      254 SETTABLEKS                       R33 R32 K80 ["ColorB"]
      256 CALL                             R30 2 1
      257 SETTABLEKS                       R30 R29 K69 ["TotalRowsLine"]
      259 GETUPVAL                         R30 0
      260 GETTABLEKS                       R30 R30 K22 ["createElement"]
      262 GETUPVAL                         R31 2
      263 DUPTABLE                         R32 K84 [{["PreText"], ["Content"], ["ColorA"], ["ColorB"], ["LayoutOrder"] = 2}]
      264 LOADK                            R35 K18 ["UploadDialogContent"]
      265 LOADK                            R36 K85 ["PatchTotalTranslationsLabel"]
      266 NAMECALL                         R33 R3 K20 ["getText"]
      268 CALL                             R33 3 1
      269 SETTABLEKS                       R33 R32 K77 ["PreText"]
      271 SETTABLEKS                       R7 R32 K78 ["Content"]
      273 GETTABLEKS                       R33 R2 K64 ["BrightText"]
      275 SETTABLEKS                       R33 R32 K79 ["ColorA"]
      277 GETTABLEKS                       R33 R2 K83 ["ErrorText"]
      279 SETTABLEKS                       R33 R32 K80 ["ColorB"]
      281 CALL                             R30 2 1
      282 SETTABLEKS                       R30 R29 K70 ["TranslationsLine"]
      284 GETUPVAL                         R30 0
      285 GETTABLEKS                       R30 R30 K22 ["createElement"]
      287 GETUPVAL                         R31 2
      288 DUPTABLE                         R32 K87 [{["PreText"], ["Content"], ["ColorA"], ["ColorB"], ["LayoutOrder"] = 3}]
      289 LOADK                            R35 K18 ["UploadDialogContent"]
      290 LOADK                            R36 K88 ["PatchLanguagesLabel"]
      291 NAMECALL                         R33 R3 K20 ["getText"]
      293 CALL                             R33 3 1
      294 SETTABLEKS                       R33 R32 K77 ["PreText"]
      296 SETTABLEKS                       R8 R32 K78 ["Content"]
      298 GETTABLEKS                       R33 R2 K64 ["BrightText"]
      300 SETTABLEKS                       R33 R32 K79 ["ColorA"]
      302 GETTABLEKS                       R33 R2 K89 ["DimmedText"]
      304 SETTABLEKS                       R33 R32 K80 ["ColorB"]
      306 CALL                             R30 2 1
      307 SETTABLEKS                       R30 R29 K71 ["SupportedLocales"]
      309 GETUPVAL                         R30 0
      310 GETTABLEKS                       R30 R30 K22 ["createElement"]
      312 GETUPVAL                         R31 3
      313 DUPTABLE                         R32 K91 [{["PreText"], ["Content"], ["Color"], ["LayoutOrder"] = 4}]
      314 LOADK                            R35 K18 ["UploadDialogContent"]
      315 LOADK                            R36 K92 ["PatchInvalidLanguagesLabel"]
      316 NAMECALL                         R33 R3 K20 ["getText"]
      318 CALL                             R33 3 1
      319 SETTABLEKS                       R33 R32 K77 ["PreText"]
      321 SETTABLEKS                       R9 R32 K78 ["Content"]
      323 GETTABLEKS                       R33 R2 K93 ["WarningText"]
      325 SETTABLEKS                       R33 R32 K61 ["Color"]
      327 CALL                             R30 2 1
      328 SETTABLEKS                       R30 R29 K72 ["UnsupportedLocales"]
      330 CALL                             R26 3 1
      331 SETTABLEKS                       R26 R25 K56 ["TableContentFrame"]
      333 GETUPVAL                         R26 0
      334 GETTABLEKS                       R26 R26 K22 ["createElement"]
      336 GETUPVAL                         R27 1
      337 DUPTABLE                         R28 K94 [{["Text"], ["Color"], ["LayoutOrder"] = 3}]
      338 LOADK                            R31 K18 ["UploadDialogContent"]
      339 LOADK                            R32 K95 ["PatchWillLabel"]
      340 NAMECALL                         R29 R3 K20 ["getText"]
      342 CALL                             R29 3 1
      343 SETTABLEKS                       R29 R28 K62 ["Text"]
      345 GETTABLEKS                       R29 R2 K64 ["BrightText"]
      347 SETTABLEKS                       R29 R28 K61 ["Color"]
      349 CALL                             R26 2 1
      350 SETTABLEKS                       R26 R25 K57 ["ThisPatchWillTitle"]
      352 GETUPVAL                         R26 0
      353 GETTABLEKS                       R26 R26 K22 ["createElement"]
      355 LOADK                            R27 K23 ["Frame"]
      356 DUPTABLE                         R28 K96 [{["BackgroundTransparency"] = 1, ["LayoutOrder"] = 4, ["Size"]}]
      357 GETIMPORT                        R29 K53 [UDim2.new]
      359 LOADN                            R30 1
      360 LOADN                            R31 0
      361 LOADN                            R32 0
      362 GETTABLEKS                       R33 R2 K97 ["ThisPatchWIllFrameHeight"]
      364 CALL                             R29 4 1
      365 SETTABLEKS                       R29 R28 K26 ["Size"]
      367 DUPTABLE                         R29 K104 [{"Layout", "Padding", "AddEntriesLine", "AddTranslationsLine", "ChangeLine", "DeleteEntriesLine", "DeleteTranslationsLine", "AddLanguagesLine"}]
      368 GETUPVAL                         R30 0
      369 GETTABLEKS                       R30 R30 K22 ["createElement"]
      371 LOADK                            R31 K45 ["UIListLayout"]
      372 DUPTABLE                         R32 K47 [{"SortOrder"}]
      373 GETIMPORT                        R33 K50 [Enum.SortOrder.LayoutOrder]
      375 SETTABLEKS                       R33 R32 K46 ["SortOrder"]
      377 CALL                             R30 2 1
      378 SETTABLEKS                       R30 R29 K33 ["Layout"]
      380 GETUPVAL                         R30 0
      381 GETTABLEKS                       R30 R30 K22 ["createElement"]
      383 LOADK                            R31 K37 ["UIPadding"]
      384 DUPTABLE                         R32 K74 [{"PaddingLeft", "PaddingTop"}]
      385 GETIMPORT                        R33 K44 [UDim.new]
      387 LOADN                            R34 0
      388 GETTABLEKS                       R35 R2 K75 ["TableContentPaddingLeft"]
      390 CALL                             R33 2 1
      391 SETTABLEKS                       R33 R32 K38 ["PaddingLeft"]
      393 GETIMPORT                        R33 K44 [UDim.new]
      395 LOADN                            R34 0
      396 GETTABLEKS                       R35 R2 K76 ["TableContentPaddingTop"]
      398 CALL                             R33 2 1
      399 SETTABLEKS                       R33 R32 K40 ["PaddingTop"]
      401 CALL                             R30 2 1
      402 SETTABLEKS                       R30 R29 K32 ["Padding"]
      404 GETUPVAL                         R30 0
      405 GETTABLEKS                       R30 R30 K22 ["createElement"]
      407 GETUPVAL                         R31 4
      408 DUPTABLE                         R32 K108 [{["PreText"], ["Count"], ["EnabledColor"], ["DisabledColor"], ["LayoutOrder"] = 1}]
      409 LOADK                            R35 K18 ["UploadDialogContent"]
      410 LOADK                            R36 K109 ["AddEntriesPreText"]
      411 NAMECALL                         R33 R3 K20 ["getText"]
      413 CALL                             R33 3 1
      414 SETTABLEKS                       R33 R32 K77 ["PreText"]
      416 SETTABLEKS                       R10 R32 K105 ["Count"]
      418 GETTABLEKS                       R33 R2 K64 ["BrightText"]
      420 SETTABLEKS                       R33 R32 K106 ["EnabledColor"]
      422 GETTABLEKS                       R33 R2 K89 ["DimmedText"]
      424 SETTABLEKS                       R33 R32 K107 ["DisabledColor"]
      426 CALL                             R30 2 1
      427 SETTABLEKS                       R30 R29 K98 ["AddEntriesLine"]
      429 GETUPVAL                         R30 0
      430 GETTABLEKS                       R30 R30 K22 ["createElement"]
      432 GETUPVAL                         R31 4
      433 DUPTABLE                         R32 K110 [{["PreText"], ["Count"], ["EnabledColor"], ["DisabledColor"], ["LayoutOrder"] = 2}]
      434 LOADK                            R35 K18 ["UploadDialogContent"]
      435 LOADK                            R36 K111 ["AddTranslationsPretext"]
      436 NAMECALL                         R33 R3 K20 ["getText"]
      438 CALL                             R33 3 1
      439 SETTABLEKS                       R33 R32 K77 ["PreText"]
      441 SETTABLEKS                       R11 R32 K105 ["Count"]
      443 GETTABLEKS                       R33 R2 K64 ["BrightText"]
      445 SETTABLEKS                       R33 R32 K106 ["EnabledColor"]
      447 GETTABLEKS                       R33 R2 K89 ["DimmedText"]
      449 SETTABLEKS                       R33 R32 K107 ["DisabledColor"]
      451 CALL                             R30 2 1
      452 SETTABLEKS                       R30 R29 K99 ["AddTranslationsLine"]
      454 GETUPVAL                         R30 0
      455 GETTABLEKS                       R30 R30 K22 ["createElement"]
      457 GETUPVAL                         R31 4
      458 DUPTABLE                         R32 K112 [{["PreText"], ["Count"], ["EnabledColor"], ["DisabledColor"], ["LayoutOrder"] = 3}]
      459 LOADK                            R35 K18 ["UploadDialogContent"]
      460 LOADK                            R36 K113 ["ChangeTranslationsPretext"]
      461 NAMECALL                         R33 R3 K20 ["getText"]
      463 CALL                             R33 3 1
      464 SETTABLEKS                       R33 R32 K77 ["PreText"]
      466 SETTABLEKS                       R12 R32 K105 ["Count"]
      468 GETTABLEKS                       R33 R2 K64 ["BrightText"]
      470 SETTABLEKS                       R33 R32 K106 ["EnabledColor"]
      472 GETTABLEKS                       R33 R2 K89 ["DimmedText"]
      474 SETTABLEKS                       R33 R32 K107 ["DisabledColor"]
      476 CALL                             R30 2 1
      477 SETTABLEKS                       R30 R29 K100 ["ChangeLine"]
      479 MOVE                             R30 R13
      480 JUMPIFNOT                        R30 ; [+23]
      481 GETUPVAL                         R30 0
      482 GETTABLEKS                       R30 R30 K22 ["createElement"]
      484 GETUPVAL                         R31 4
      485 DUPTABLE                         R32 K114 [{["PreText"], ["Count"], ["EnabledColor"], ["DisabledColor"], ["LayoutOrder"] = 4}]
      486 LOADK                            R35 K18 ["UploadDialogContent"]
      487 LOADK                            R36 K115 ["DeleteEntriesPretext"]
      488 NAMECALL                         R33 R3 K20 ["getText"]
      490 CALL                             R33 3 1
      491 SETTABLEKS                       R33 R32 K77 ["PreText"]
      493 SETTABLEKS                       R14 R32 K105 ["Count"]
      495 GETTABLEKS                       R33 R2 K64 ["BrightText"]
      497 SETTABLEKS                       R33 R32 K106 ["EnabledColor"]
      499 GETTABLEKS                       R33 R2 K89 ["DimmedText"]
      501 SETTABLEKS                       R33 R32 K107 ["DisabledColor"]
      503 CALL                             R30 2 1
      504 SETTABLEKS                       R30 R29 K101 ["DeleteEntriesLine"]
      506 MOVE                             R30 R13
      507 JUMPIFNOT                        R30 ; [+23]
      508 GETUPVAL                         R30 0
      509 GETTABLEKS                       R30 R30 K22 ["createElement"]
      511 GETUPVAL                         R31 4
      512 DUPTABLE                         R32 K117 [{["PreText"], ["Count"], ["EnabledColor"], ["DisabledColor"], ["LayoutOrder"] = 5}]
      513 LOADK                            R35 K18 ["UploadDialogContent"]
      514 LOADK                            R36 K118 ["DeleteTranslationsPretext"]
      515 NAMECALL                         R33 R3 K20 ["getText"]
      517 CALL                             R33 3 1
      518 SETTABLEKS                       R33 R32 K77 ["PreText"]
      520 SETTABLEKS                       R15 R32 K105 ["Count"]
      522 GETTABLEKS                       R33 R2 K64 ["BrightText"]
      524 SETTABLEKS                       R33 R32 K106 ["EnabledColor"]
      526 GETTABLEKS                       R33 R2 K89 ["DimmedText"]
      528 SETTABLEKS                       R33 R32 K107 ["DisabledColor"]
      530 CALL                             R30 2 1
      531 SETTABLEKS                       R30 R29 K102 ["DeleteTranslationsLine"]
      533 LOADB                            R30 0
      534 JUMPIFEQKNIL                     R16 ; [+26]
      536 LOADB                            R30 0
      537 JUMPIFEQKS                       R16 K119 [""] ; [+23]
      539 GETUPVAL                         R30 0
      540 GETTABLEKS                       R30 R30 K22 ["createElement"]
      542 GETUPVAL                         R31 1
      543 DUPTABLE                         R32 K121 [{["Text"], ["Color"], ["LayoutOrder"] = 6}]
      544 GETIMPORT                        R33 K124 [string.format]
      546 LOADK                            R34 K125 ["%s %s"]
      547 LOADK                            R37 K18 ["UploadDialogContent"]
      548 LOADK                            R38 K126 ["AddLanguagesPretext"]
      549 NAMECALL                         R35 R3 K20 ["getText"]
      551 CALL                             R35 3 1
      552 MOVE                             R36 R16
      553 CALL                             R33 3 1
      554 SETTABLEKS                       R33 R32 K62 ["Text"]
      556 GETTABLEKS                       R33 R2 K64 ["BrightText"]
      558 SETTABLEKS                       R33 R32 K61 ["Color"]
      560 CALL                             R30 2 1
      561 SETTABLEKS                       R30 R29 K103 ["AddLanguagesLine"]
      563 CALL                             R26 3 1
      564 SETTABLEKS                       R26 R25 K58 ["ThisPatchWillFrame"]
      566 GETUPVAL                         R26 0
      567 GETTABLEKS                       R26 R26 K22 ["createElement"]
      569 GETUPVAL                         R27 1
      570 DUPTABLE                         R28 K127 [{["Color"], ["LayoutOrder"] = 5, ["Text"]}]
      571 GETTABLEKS                       R29 R2 K64 ["BrightText"]
      573 SETTABLEKS                       R29 R28 K61 ["Color"]
      575 SETTABLEKS                       R17 R28 K62 ["Text"]
      577 CALL                             R26 2 1
      578 SETTABLEKS                       R26 R25 K59 ["Message"]
      580 CALL                             R22 3 1
      581 SETTABLEKS                       R22 R21 K34 ["InfoFrame"]
      583 GETUPVAL                         R22 0
      584 GETTABLEKS                       R22 R22 K22 ["createElement"]
      586 LOADK                            R23 K23 ["Frame"]
      587 DUPTABLE                         R24 K67 [{["BackgroundTransparency"] = 1, ["LayoutOrder"] = 2, ["Size"]}]
      588 GETIMPORT                        R25 K53 [UDim2.new]
      590 LOADN                            R26 1
      591 LOADN                            R27 0
      592 LOADN                            R28 0
      593 GETTABLEKS                       R29 R2 K128 ["ButtonFrameHeight"]
      595 CALL                             R25 4 1
      596 SETTABLEKS                       R25 R24 K26 ["Size"]
      598 DUPTABLE                         R25 K131 [{"Cancel", "Confirm"}]
      599 GETUPVAL                         R26 0
      600 GETTABLEKS                       R26 R26 K22 ["createElement"]
      602 GETUPVAL                         R27 5
      603 DUPTABLE                         R28 K136 [{["LayoutOrder"] = 1, ["OnClick"], ["Position"], ["Size"], ["Style"] = "TextButton", ["Text"]}]
      604 SETTABLEKS                       R4 R28 K132 ["OnClick"]
      606 GETIMPORT                        R29 K53 [UDim2.new]
      608 LOADK                            R30 K137 [0.5]
      609 GETTABLEKS                       R33 R2 K138 ["ButtonWidth"]
      611 MINUS                            R32 R33
      612 GETTABLEKS                       R33 R2 K32 ["Padding"]
      614 SUB                              R31 R32 R33
      615 LOADN                            R32 0
      616 LOADN                            R33 0
      617 CALL                             R29 4 1
      618 SETTABLEKS                       R29 R28 K133 ["Position"]
      620 GETIMPORT                        R29 K140 [UDim2.fromOffset]
      622 GETTABLEKS                       R30 R2 K138 ["ButtonWidth"]
      624 GETTABLEKS                       R31 R2 K141 ["ButtonHeight"]
      626 CALL                             R29 2 1
      627 SETTABLEKS                       R29 R28 K26 ["Size"]
      629 LOADK                            R31 K18 ["UploadDialogContent"]
      630 LOADK                            R32 K142 ["CancelButton"]
      631 NAMECALL                         R29 R3 K20 ["getText"]
      633 CALL                             R29 3 1
      634 SETTABLEKS                       R29 R28 K62 ["Text"]
      636 NEWTABLE                         R29 0 1
      638 GETUPVAL                         R30 0
      639 GETTABLEKS                       R30 R30 K22 ["createElement"]
      641 GETUPVAL                         R31 6
      642 DUPTABLE                         R32 K145 [{["Cursor"] = "PointingHand"}]
      643 CALL                             R30 2 -1
      644 SETLIST                          R29 R30 -1 [1]
      646 CALL                             R26 3 1
      647 SETTABLEKS                       R26 R25 K129 ["Cancel"]
      649 GETUPVAL                         R26 0
      650 GETTABLEKS                       R26 R26 K22 ["createElement"]
      652 GETUPVAL                         R27 5
      653 DUPTABLE                         R28 K147 [{["LayoutOrder"] = 2, ["OnClick"], ["Position"], ["Size"], ["Style"] = "PrimeTextButton", ["Text"]}]
      654 SETTABLEKS                       R5 R28 K132 ["OnClick"]
      656 GETIMPORT                        R29 K53 [UDim2.new]
      658 LOADK                            R30 K137 [0.5]
      659 GETTABLEKS                       R31 R2 K32 ["Padding"]
      661 LOADN                            R32 0
      662 LOADN                            R33 0
      663 CALL                             R29 4 1
      664 SETTABLEKS                       R29 R28 K133 ["Position"]
      666 GETIMPORT                        R29 K140 [UDim2.fromOffset]
      668 GETTABLEKS                       R30 R2 K138 ["ButtonWidth"]
      670 GETTABLEKS                       R31 R2 K141 ["ButtonHeight"]
      672 CALL                             R29 2 1
      673 SETTABLEKS                       R29 R28 K26 ["Size"]
      675 LOADK                            R31 K18 ["UploadDialogContent"]
      676 LOADK                            R32 K148 ["ConfirmButton"]
      677 NAMECALL                         R29 R3 K20 ["getText"]
      679 CALL                             R29 3 1
      680 SETTABLEKS                       R29 R28 K62 ["Text"]
      682 NEWTABLE                         R29 0 1
      684 GETUPVAL                         R30 0
      685 GETTABLEKS                       R30 R30 K22 ["createElement"]
      687 GETUPVAL                         R31 6
      688 DUPTABLE                         R32 K145 [{["Cursor"] = "PointingHand"}]
      689 CALL                             R30 2 -1
      690 SETLIST                          R29 R30 -1 [1]
      692 CALL                             R26 3 1
      693 SETTABLEKS                       R26 R25 K130 ["Confirm"]
      695 CALL                             R22 3 1
      696 SETTABLEKS                       R22 R21 K35 ["ButtonFrame"]
      698 CALL                             R18 3 -1
      699 RETURN                           R18 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Framework"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K8 ["ContextServices"]
       25 GETTABLEKS                       R4 R3 K9 ["withContext"]
       27 GETTABLEKS                       R5 R2 K10 ["UI"]
       29 GETTABLEKS                       R6 R5 K11 ["Button"]
       31 GETTABLEKS                       R7 R5 K12 ["HoverArea"]
       33 GETTABLEKS                       R8 R5 K13 ["TextLabel"]
       35 GETTABLEKS                       R9 R1 K14 ["PureComponent"]
       37 LOADK                            R11 K15 ["UploadDialogContent"]
       38 NAMECALL                         R9 R9 K16 ["extend"]
       40 CALL                             R9 2 1
       41 DUPCLOSURE                       R10 K17 [PROTO_0]
       42 CAPTURE                          VAL R1
       43 CAPTURE                          VAL R8
       44 DUPCLOSURE                       R11 K18 [PROTO_1]
       45 CAPTURE                          VAL R1
       46 CAPTURE                          VAL R10
       47 DUPCLOSURE                       R12 K19 [PROTO_2]
       48 CAPTURE                          VAL R1
       49 CAPTURE                          VAL R10
       50 DUPCLOSURE                       R13 K20 [PROTO_3]
       51 CAPTURE                          VAL R1
       52 CAPTURE                          VAL R10
       53 DUPCLOSURE                       R14 K21 [PROTO_4]
       54 CAPTURE                          VAL R1
       55 CAPTURE                          VAL R10
       56 CAPTURE                          VAL R11
       57 CAPTURE                          VAL R12
       58 CAPTURE                          VAL R13
       59 CAPTURE                          VAL R6
       60 CAPTURE                          VAL R7
       61 SETTABLEKS                       R14 R9 K22 ["render"]
       63 MOVE                             R14 R4
       64 DUPTABLE                         R15 K25 [{"Stylizer", "Localization"}]
       65 GETTABLEKS                       R16 R3 K23 ["Stylizer"]
       67 SETTABLEKS                       R16 R15 K23 ["Stylizer"]
       69 GETTABLEKS                       R16 R3 K24 ["Localization"]
       71 SETTABLEKS                       R16 R15 K24 ["Localization"]
       73 CALL                             R14 1 1
       74 MOVE                             R15 R9
       75 CALL                             R14 1 1
       76 MOVE                             R9 R14
       77 RETURN                           R9 1
