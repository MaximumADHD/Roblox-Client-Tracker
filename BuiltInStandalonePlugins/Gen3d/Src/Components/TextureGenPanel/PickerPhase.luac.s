PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["canPick"]
        3 JUMPIF                           R0 ; [+3]
        4 GETUPVAL                         R0 1
        5 LOADNIL                          R1
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["canPick"]
        3 JUMPIFNOT                        R1 ; [+3]
        4 GETUPVAL                         R1 1
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_2:
        0 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onModelChanged"]
        3 JUMPIFNOT                        R1 ; [+5]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K0 ["onModelChanged"]
        7 MOVE                             R2 R0
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_4:
        0 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+10]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+8]
        4 GETUPVAL                         R0 2
        5 LOADNIL                          R1
        6 CALL                             R0 1 0
        7 GETUPVAL                         R0 3
        8 GETTABLEKS                       R0 R0 K0 ["onConfirm"]
       10 GETUPVAL                         R1 1
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["useState"]
       10 LOADNIL                          R3
       11 CALL                             R2 1 2
       12 GETUPVAL                         R4 0
       13 GETTABLEKS                       R4 R4 K3 ["useEffect"]
       15 NEWCLOSURE                       R5 P0
       16 CAPTURE                          VAL R0
       17 CAPTURE                          VAL R3
       18 NEWTABLE                         R6 0 2
       20 GETTABLEKS                       R7 R0 K4 ["canPick"]
       22 MOVE                             R8 R3
       23 SETLIST                          R6 R7 2 [1]
       25 CALL                             R4 2 0
       26 NEWTABLE                         R4 0 0
       28 GETTABLEKS                       R5 R0 K5 ["slots"]
       30 LOADNIL                          R6
       31 LOADNIL                          R7
       32 FORGPREP                         R5
       33 DUPTABLE                         R12 K9 [{"status", "thumbnailContent", "errorMessage"}]
       34 GETTABLEKS                       R14 R9 K6 ["status"]
       36 JUMPIFNOTEQKS                    R14 K10 ["Downloading"] ; [+3]
       38 LOADK                            R13 K11 ["Generating"]
       39 JUMP                             ; [+2]
       40 GETTABLEKS                       R13 R9 K6 ["status"]
       42 SETTABLEKS                       R13 R12 K6 ["status"]
       44 GETTABLEKS                       R13 R9 K12 ["imageId"]
       46 SETTABLEKS                       R13 R12 K7 ["thumbnailContent"]
       48 GETTABLEKS                       R14 R9 K13 ["failureReason"]
       50 GETUPVAL                         R15 2
       51 GETTABLEKS                       R15 R15 K14 ["Gen3dTypes"]
       53 GETTABLEKS                       R15 R15 K15 ["Enums"]
       55 GETTABLEKS                       R15 R15 K16 ["FailureReason"]
       57 GETTABLEKS                       R15 R15 K17 ["GenerationModerated"]
       59 JUMPIFNOTEQ                      R14 R15 ; [+7]
       61 LOADK                            R15 K18 ["Common"]
       62 LOADK                            R16 K17 ["GenerationModerated"]
       63 NAMECALL                         R13 R1 K19 ["getText"]
       65 CALL                             R13 3 1
       66 JUMP                             ; [+2]
       67 GETTABLEKS                       R13 R9 K8 ["errorMessage"]
       69 SETTABLEKS                       R13 R12 K8 ["errorMessage"]
       71 FASTCALL2                        TABLE_INSERT R4 R12 ; [+4]
       73 MOVE                             R11 R4
       74 GETIMPORT                        R10 K22 [table.insert]
       76 CALL                             R10 2 0
       77 FORGLOOP                         R5 2 ; [-45]
       79 JUMPIFNOT                        R2 ; [+4]
       80 GETTABLEKS                       R6 R0 K5 ["slots"]
       82 GETTABLE                         R5 R6 R2
       83 JUMP                             ; [+1]
       84 LOADNIL                          R5
       85 GETTABLEKS                       R7 R0 K4 ["canPick"]
       87 NOT                              R6 R7
       88 JUMPIF                           R6 ; [+9]
       89 LOADB                            R6 1
       90 JUMPIFEQKNIL                     R5 ; [+7]
       92 GETTABLEKS                       R7 R5 K6 ["status"]
       94 JUMPIFNOTEQKS                    R7 K23 ["Ready"] ; [+2]
       96 LOADB                            R6 0 +1
       97 LOADB                            R6 1
       98 GETTABLEKS                       R8 R0 K24 ["onRetry"]
      100 JUMPIFNOT                        R8 ; [+6]
      101 GETUPVAL                         R7 3
      102 GETTABLEKS                       R7 R7 K25 ["getReferenceFailureKey"]
      104 MOVE                             R8 R4
      105 CALL                             R7 1 1
      106 JUMP                             ; [+1]
      107 LOADNIL                          R7
      108 GETUPVAL                         R8 0
      109 GETTABLEKS                       R8 R8 K26 ["createElement"]
      111 GETUPVAL                         R9 4
      112 GETTABLEKS                       R9 R9 K27 ["View"]
      114 DUPTABLE                         R10 K30 [{["tag"] = "col gap-small size-full-0 auto-y"}]
      115 DUPTABLE                         R11 K34 [{"Preview", "Failure", "Actions"}]
      116 GETUPVAL                         R12 0
      117 GETTABLEKS                       R12 R12 K26 ["createElement"]
      119 GETUPVAL                         R13 4
      120 GETTABLEKS                       R13 R13 K27 ["View"]
      122 DUPTABLE                         R14 K38 [{["LayoutOrder"] = 1, ["tag"] = "size-full-0 auto-y"}]
      123 DUPTABLE                         R15 K40 [{"Picker"}]
      124 GETUPVAL                         R16 0
      125 GETTABLEKS                       R16 R16 K26 ["createElement"]
      127 GETUPVAL                         R17 5
      128 DUPTABLE                         R18 K43 [{"slots", "selectedIndex", "onSelect"}]
      129 SETTABLEKS                       R4 R18 K5 ["slots"]
      131 SETTABLEKS                       R2 R18 K41 ["selectedIndex"]
      133 NEWCLOSURE                       R19 P1
      134 CAPTURE                          VAL R0
      135 CAPTURE                          VAL R3
      136 SETTABLEKS                       R19 R18 K42 ["onSelect"]
      138 CALL                             R16 2 1
      139 SETTABLEKS                       R16 R15 K39 ["Picker"]
      141 CALL                             R12 3 1
      142 SETTABLEKS                       R12 R11 K31 ["Preview"]
      144 JUMPIFNOT                        R7 ; [+21]
      145 GETTABLEKS                       R13 R0 K24 ["onRetry"]
      147 JUMPIFNOT                        R13 ; [+18]
      148 GETUPVAL                         R12 0
      149 GETTABLEKS                       R12 R12 K26 ["createElement"]
      151 GETUPVAL                         R13 6
      152 DUPTABLE                         R14 K45 [{["errorMessage"], ["onRetry"], ["LayoutOrder"] = 2}]
      153 LOADK                            R17 K46 ["MeshGenPanel"]
      154 MOVE                             R18 R7
      155 NAMECALL                         R15 R1 K19 ["getText"]
      157 CALL                             R15 3 1
      158 SETTABLEKS                       R15 R14 K8 ["errorMessage"]
      160 GETTABLEKS                       R15 R0 K24 ["onRetry"]
      162 SETTABLEKS                       R15 R14 K24 ["onRetry"]
      164 CALL                             R12 2 1
      165 JUMP                             ; [+1]
      166 LOADNIL                          R12
      167 SETTABLEKS                       R12 R11 K32 ["Failure"]
      169 GETUPVAL                         R12 0
      170 GETTABLEKS                       R12 R12 K26 ["createElement"]
      172 GETUPVAL                         R13 4
      173 GETTABLEKS                       R13 R13 K27 ["View"]
      175 DUPTABLE                         R14 K51 [{["LayoutOrder"] = 3, ["tag"] = "row align-y-center gap-xsmall size-full-0 auto-y", ["testId"] = "TextureGenPickerActions"}]
      176 DUPTABLE                         R15 K57 [{"Back", "Quality", "Spacer", "Cancel", "Generate"}]
      177 GETUPVAL                         R16 0
      178 GETTABLEKS                       R16 R16 K26 ["createElement"]
      180 GETUPVAL                         R17 4
      181 GETTABLEKS                       R17 R17 K58 ["IconButton"]
      183 DUPTABLE                         R18 K65 [{["LayoutOrder"] = 0, ["icon"], ["onActivated"], ["size"], ["variant"], ["testId"] = "TextureGenPickerBack"}]
      184 DUPTABLE                         R19 K67 [{"name"}]
      185 GETUPVAL                         R20 4
      186 GETTABLEKS                       R20 R20 K15 ["Enums"]
      188 GETTABLEKS                       R20 R20 K68 ["IconName"]
      190 GETTABLEKS                       R20 R20 K69 ["ChevronLargeLeft"]
      192 SETTABLEKS                       R20 R19 K66 ["name"]
      194 SETTABLEKS                       R19 R18 K60 ["icon"]
      196 GETTABLEKS                       R19 R0 K70 ["onBack"]
      198 JUMPIF                           R19 ; [+1]
      199 DUPCLOSURE                       R19 K71 [PROTO_2]
      200 SETTABLEKS                       R19 R18 K61 ["onActivated"]
      202 GETUPVAL                         R19 4
      203 GETTABLEKS                       R19 R19 K15 ["Enums"]
      205 GETTABLEKS                       R19 R19 K72 ["InputSize"]
      207 GETTABLEKS                       R19 R19 K73 ["Small"]
      209 SETTABLEKS                       R19 R18 K62 ["size"]
      211 GETUPVAL                         R19 4
      212 GETTABLEKS                       R19 R19 K15 ["Enums"]
      214 GETTABLEKS                       R19 R19 K74 ["ButtonVariant"]
      216 GETTABLEKS                       R19 R19 K75 ["Utility"]
      218 SETTABLEKS                       R19 R18 K63 ["variant"]
      220 CALL                             R16 2 1
      221 SETTABLEKS                       R16 R15 K52 ["Back"]
      223 GETUPVAL                         R16 0
      224 GETTABLEKS                       R16 R16 K26 ["createElement"]
      226 GETUPVAL                         R17 7
      227 DUPTABLE                         R18 K80 [{["LayoutOrder"] = 1, ["model"], ["onModelChanged"], ["disabled"], ["testId"] = "TextureGenPickerQuality"}]
      228 GETTABLEKS                       R19 R0 K76 ["model"]
      230 JUMPIF                           R19 ; [+5]
      231 GETUPVAL                         R19 2
      232 GETTABLEKS                       R19 R19 K81 ["Constants"]
      234 GETTABLEKS                       R19 R19 K82 ["DEFAULT_TEXTURE_GEN_MODEL"]
      236 SETTABLEKS                       R19 R18 K76 ["model"]
      238 NEWCLOSURE                       R19 P3
      239 CAPTURE                          VAL R0
      240 SETTABLEKS                       R19 R18 K77 ["onModelChanged"]
      242 GETTABLEKS                       R20 R0 K77 ["onModelChanged"]
      244 JUMPIFEQKNIL                     R20 ; [+2]
      246 LOADB                            R19 0 +1
      247 LOADB                            R19 1
      248 SETTABLEKS                       R19 R18 K78 ["disabled"]
      250 CALL                             R16 2 1
      251 SETTABLEKS                       R16 R15 K53 ["Quality"]
      253 GETUPVAL                         R16 0
      254 GETTABLEKS                       R16 R16 K26 ["createElement"]
      256 GETUPVAL                         R17 4
      257 GETTABLEKS                       R17 R17 K27 ["View"]
      259 DUPTABLE                         R18 K84 [{["LayoutOrder"] = 3, ["tag"] = "fill"}]
      260 CALL                             R16 2 1
      261 SETTABLEKS                       R16 R15 K54 ["Spacer"]
      263 GETUPVAL                         R16 0
      264 GETTABLEKS                       R16 R16 K26 ["createElement"]
      266 GETUPVAL                         R17 4
      267 GETTABLEKS                       R17 R17 K85 ["Button"]
      269 DUPTABLE                         R18 K89 [{["LayoutOrder"] = 4, ["text"], ["onActivated"], ["size"], ["variant"], ["testId"] = "TextureGenPickerCancel"}]
      270 LOADK                            R21 K18 ["Common"]
      271 LOADK                            R22 K55 ["Cancel"]
      272 NAMECALL                         R19 R1 K19 ["getText"]
      274 CALL                             R19 3 1
      275 SETTABLEKS                       R19 R18 K87 ["text"]
      277 GETTABLEKS                       R19 R0 K90 ["onCancel"]
      279 JUMPIF                           R19 ; [+1]
      280 DUPCLOSURE                       R19 K91 [PROTO_4]
      281 SETTABLEKS                       R19 R18 K61 ["onActivated"]
      283 GETUPVAL                         R19 4
      284 GETTABLEKS                       R19 R19 K15 ["Enums"]
      286 GETTABLEKS                       R19 R19 K72 ["InputSize"]
      288 GETTABLEKS                       R19 R19 K92 ["XSmall"]
      290 SETTABLEKS                       R19 R18 K62 ["size"]
      292 GETUPVAL                         R19 4
      293 GETTABLEKS                       R19 R19 K15 ["Enums"]
      295 GETTABLEKS                       R19 R19 K74 ["ButtonVariant"]
      297 GETTABLEKS                       R19 R19 K93 ["Standard"]
      299 SETTABLEKS                       R19 R18 K63 ["variant"]
      301 CALL                             R16 2 1
      302 SETTABLEKS                       R16 R15 K55 ["Cancel"]
      304 GETUPVAL                         R16 0
      305 GETTABLEKS                       R16 R16 K26 ["createElement"]
      307 GETUPVAL                         R17 4
      308 GETTABLEKS                       R17 R17 K85 ["Button"]
      310 DUPTABLE                         R18 K97 [{["LayoutOrder"] = 6, ["text"], ["onActivated"], ["isDisabled"], ["size"], ["variant"], ["testId"] = "TextureGenPickerConfirm"}]
      311 LOADK                            R21 K98 ["TextureGen"]
      312 LOADK                            R22 K99 ["InputGenerateTexture"]
      313 NAMECALL                         R19 R1 K19 ["getText"]
      315 CALL                             R19 3 1
      316 SETTABLEKS                       R19 R18 K87 ["text"]
      318 NEWCLOSURE                       R19 P5
      319 CAPTURE                          VAL R6
      320 CAPTURE                          VAL R2
      321 CAPTURE                          VAL R3
      322 CAPTURE                          VAL R0
      323 SETTABLEKS                       R19 R18 K61 ["onActivated"]
      325 SETTABLEKS                       R6 R18 K95 ["isDisabled"]
      327 GETUPVAL                         R19 4
      328 GETTABLEKS                       R19 R19 K15 ["Enums"]
      330 GETTABLEKS                       R19 R19 K72 ["InputSize"]
      332 GETTABLEKS                       R19 R19 K92 ["XSmall"]
      334 SETTABLEKS                       R19 R18 K62 ["size"]
      336 GETUPVAL                         R19 4
      337 GETTABLEKS                       R19 R19 K15 ["Enums"]
      339 GETTABLEKS                       R19 R19 K74 ["ButtonVariant"]
      341 GETTABLEKS                       R19 R19 K100 ["Emphasis"]
      343 SETTABLEKS                       R19 R18 K63 ["variant"]
      345 CALL                             R16 2 1
      346 SETTABLEKS                       R16 R15 K56 ["Generate"]
      348 CALL                             R12 3 1
      349 SETTABLEKS                       R12 R11 K33 ["Actions"]
      351 CALL                             R8 3 -1
      352 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R3 R3 K10 ["Contexts"]
       30 GETTABLEKS                       R3 R3 K11 ["Localization"]
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Packages"]
       36 GETTABLEKS                       R5 R5 K12 ["Gen3dCore"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K13 ["Src"]
       43 GETTABLEKS                       R6 R6 K14 ["Types"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETIMPORT                        R7 K1 [script]
       50 GETTABLEKS                       R7 R7 K15 ["Parent"]
       52 GETTABLEKS                       R7 R7 K16 ["ImagePreviewRow"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K5 [require]
       57 GETTABLEKS                       R8 R0 K13 ["Src"]
       59 GETTABLEKS                       R8 R8 K17 ["Components"]
       61 GETTABLEKS                       R8 R8 K18 ["MeshGenPanel"]
       63 GETTABLEKS                       R8 R8 K19 ["MeshGenPanelUtils"]
       65 CALL                             R7 1 1
       66 GETIMPORT                        R8 K5 [require]
       68 GETTABLEKS                       R9 R0 K13 ["Src"]
       70 GETTABLEKS                       R9 R9 K17 ["Components"]
       72 GETTABLEKS                       R9 R9 K20 ["ReferenceFailureContent"]
       74 CALL                             R8 1 1
       75 GETIMPORT                        R9 K5 [require]
       77 GETIMPORT                        R10 K1 [script]
       79 GETTABLEKS                       R10 R10 K15 ["Parent"]
       81 GETTABLEKS                       R10 R10 K21 ["ModelMenu"]
       83 CALL                             R9 1 1
       84 DUPCLOSURE                       R10 K22 [PROTO_6]
       85 CAPTURE                          VAL R1
       86 CAPTURE                          VAL R3
       87 CAPTURE                          VAL R4
       88 CAPTURE                          VAL R7
       89 CAPTURE                          VAL R2
       90 CAPTURE                          VAL R6
       91 CAPTURE                          VAL R8
       92 CAPTURE                          VAL R9
       93 RETURN                           R10 1
