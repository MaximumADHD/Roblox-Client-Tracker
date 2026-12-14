PROTO_0:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETIMPORT                        R7 K2 [string.lower]
        6 MOVE                             R8 R6
        7 CALL                             R7 1 1
        8 GETIMPORT                        R8 K2 [string.lower]
       10 MOVE                             R9 R1
       11 CALL                             R8 1 1
       12 JUMPIFNOTEQ                      R7 R8 ; [+3]
       14 LOADB                            R7 1
       15 RETURN                           R7 1
       16 FORGLOOP                         R2 2 ; [-13]
       18 LOADB                            R2 0
       19 RETURN                           R2 1

PROTO_1:
        0 GETIMPORT                        R1 K3 [string.match]
        2 GETUPVAL                         R2 0
        3 LOADK                            R3 K4 ["^%s*(.-)%s*$"]
        4 CALL                             R1 2 1
        5 ORK                              R0 R1 K0 [""]
        6 GETUPVAL                         R1 1
        7 LOADK                            R2 K0 [""]
        8 CALL                             R1 1 0
        9 JUMPIFEQKS                       R0 K0 [""] ; [+15]
       11 GETUPVAL                         R1 2
       12 GETUPVAL                         R2 3
       13 MOVE                             R3 R0
       14 CALL                             R1 2 1
       15 JUMPIF                           R1 ; [+9]
       16 GETUPVAL                         R2 3
       17 LENGTH                           R1 R2
       18 GETUPVAL                         R2 4
       19 GETTABLEKS                       R2 R2 K5 ["MeshGenConstants"]
       21 GETTABLEKS                       R2 R2 K6 ["MAX_PARTS"]
       23 JUMPIFNOTLE                      R2 R1 ; [+2]
       25 RETURN                           R0 0
       26 GETIMPORT                        R1 K9 [table.clone]
       28 GETUPVAL                         R2 3
       29 CALL                             R1 1 1
       30 FASTCALL2                        TABLE_INSERT R1 R0 ; [+5]
       32 MOVE                             R3 R1
       33 MOVE                             R4 R0
       34 GETIMPORT                        R2 K11 [table.insert]
       36 CALL                             R2 2 0
       37 GETUPVAL                         R2 5
       38 MOVE                             R3 R1
       39 CALL                             R2 1 0
       40 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R0 K2 [table.clone]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 1
        4 GETIMPORT                        R1 K4 [table.remove]
        6 MOVE                             R2 R0
        7 GETUPVAL                         R3 1
        8 CALL                             R1 2 0
        9 GETUPVAL                         R1 2
       10 MOVE                             R2 R0
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["createNextOrder"]
       10 CALL                             R2 0 1
       11 GETTABLEKS                       R3 R0 K3 ["names"]
       13 LOADB                            R4 0
       14 GETTABLEKS                       R5 R0 K4 ["partSuggestion"]
       16 JUMPIFEQKNIL                     R5 ; [+9]
       18 GETTABLEKS                       R5 R0 K4 ["partSuggestion"]
       20 GETTABLEKS                       R5 R5 K5 ["status"]
       22 JUMPIFEQKS                       R5 K6 ["Suggesting"] ; [+2]
       24 LOADB                            R4 0 +1
       25 LOADB                            R4 1
       26 GETTABLEKS                       R6 R0 K4 ["partSuggestion"]
       28 JUMPIFNOT                        R6 ; [+11]
       29 GETTABLEKS                       R6 R0 K4 ["partSuggestion"]
       31 GETTABLEKS                       R6 R6 K5 ["status"]
       33 JUMPIFNOTEQKS                    R6 K7 ["Failed"] ; [+6]
       35 GETTABLEKS                       R5 R0 K4 ["partSuggestion"]
       37 GETTABLEKS                       R5 R5 K8 ["errorMessage"]
       39 JUMP                             ; [+1]
       40 LOADNIL                          R5
       41 GETUPVAL                         R6 0
       42 GETTABLEKS                       R6 R6 K9 ["useState"]
       44 LOADK                            R7 K10 [""]
       45 CALL                             R6 1 2
       46 GETTABLEKS                       R8 R0 K11 ["onNamesChanged"]
       48 GETUPVAL                         R9 2
       49 GETTABLEKS                       R9 R9 K12 ["useEventCallback"]
       51 NEWCLOSURE                       R10 P0
       52 CAPTURE                          VAL R6
       53 CAPTURE                          VAL R7
       54 CAPTURE                          UPVAL U3
       55 CAPTURE                          VAL R3
       56 CAPTURE                          UPVAL U4
       57 CAPTURE                          VAL R8
       58 CALL                             R9 1 1
       59 NEWTABLE                         R10 2 0
       61 JUMPIFNOT                        R4 ; [+47]
       62 GETUPVAL                         R11 0
       63 GETTABLEKS                       R11 R11 K13 ["createElement"]
       65 GETUPVAL                         R12 5
       66 GETTABLEKS                       R12 R12 K14 ["View"]
       68 DUPTABLE                         R13 K19 [{["tag"] = "row align-y-center gap-xsmall auto-xy", ["LayoutOrder"] = 0}]
       69 DUPTABLE                         R14 K22 [{"Loading", "Text"}]
       70 GETUPVAL                         R15 0
       71 GETTABLEKS                       R15 R15 K13 ["createElement"]
       73 GETUPVAL                         R16 5
       74 GETTABLEKS                       R16 R16 K20 ["Loading"]
       76 DUPTABLE                         R17 K25 [{["size"], ["LayoutOrder"] = 1}]
       77 GETUPVAL                         R18 5
       78 GETTABLEKS                       R18 R18 K26 ["Enums"]
       80 GETTABLEKS                       R18 R18 K27 ["IconSize"]
       82 GETTABLEKS                       R18 R18 K28 ["Small"]
       84 SETTABLEKS                       R18 R17 K23 ["size"]
       86 CALL                             R15 2 1
       87 SETTABLEKS                       R15 R14 K20 ["Loading"]
       89 GETUPVAL                         R15 0
       90 GETTABLEKS                       R15 R15 K13 ["createElement"]
       92 GETUPVAL                         R16 5
       93 GETTABLEKS                       R16 R16 K21 ["Text"]
       95 DUPTABLE                         R17 K33 [{["Text"], ["tag"] = "auto-xy text-body-medium content-muted", ["LayoutOrder"] = 2, ["testId"] = "MeshGenChoosingParts"}]
       96 LOADK                            R20 K34 ["MeshGenPanel"]
       97 LOADK                            R21 K35 ["ChoosingParts"]
       98 NAMECALL                         R18 R1 K36 ["getText"]
      100 CALL                             R18 3 1
      101 SETTABLEKS                       R18 R17 K21 ["Text"]
      103 CALL                             R15 2 1
      104 SETTABLEKS                       R15 R14 K21 ["Text"]
      106 CALL                             R11 3 1
      107 SETTABLEKS                       R11 R10 K6 ["Suggesting"]
      109 MOVE                             R11 R3
      110 LOADNIL                          R12
      111 LOADNIL                          R13
      112 FORGPREP                         R11
      113 LOADK                            R16 K37 ["Part%*"]
      114 MOVE                             R18 R14
      115 NAMECALL                         R16 R16 K38 ["format"]
      117 CALL                             R16 2 1
      118 GETUPVAL                         R17 0
      119 GETTABLEKS                       R17 R17 K13 ["createElement"]
      121 GETUPVAL                         R18 5
      122 GETTABLEKS                       R18 R18 K39 ["InputChip"]
      124 DUPTABLE                         R19 K43 [{"text", "onClose", "isDisabled", "size", "LayoutOrder", "testId"}]
      125 SETTABLEKS                       R15 R19 K40 ["text"]
      127 NEWCLOSURE                       R20 P1
      128 CAPTURE                          VAL R3
      129 CAPTURE                          VAL R14
      130 CAPTURE                          VAL R8
      131 SETTABLEKS                       R20 R19 K41 ["onClose"]
      133 SETTABLEKS                       R4 R19 K42 ["isDisabled"]
      135 GETUPVAL                         R20 5
      136 GETTABLEKS                       R20 R20 K26 ["Enums"]
      138 GETTABLEKS                       R20 R20 K44 ["InputSize"]
      140 GETTABLEKS                       R20 R20 K45 ["XSmall"]
      142 SETTABLEKS                       R20 R19 K23 ["size"]
      144 SETTABLEKS                       R14 R19 K17 ["LayoutOrder"]
      146 LOADK                            R20 K46 ["MeshGenPart%*"]
      147 MOVE                             R22 R14
      148 NAMECALL                         R20 R20 K38 ["format"]
      150 CALL                             R20 2 1
      151 SETTABLEKS                       R20 R19 K31 ["testId"]
      153 CALL                             R17 2 1
      154 SETTABLE                         R17 R10 R16
      155 FORGLOOP                         R11 2 ; [-43]
      157 GETUPVAL                         R11 0
      158 GETTABLEKS                       R11 R11 K13 ["createElement"]
      160 GETUPVAL                         R12 5
      161 GETTABLEKS                       R12 R12 K47 ["TextInput"]
      163 DUPTABLE                         R13 K55 [{["text"], ["label"] = "", ["placeholder"], ["onChanged"], ["onReturnPressed"], ["isDisabled"], ["size"], ["variant"], ["width"], ["LayoutOrder"], ["testId"] = "MeshGenAddPart"}]
      164 SETTABLEKS                       R6 R13 K40 ["text"]
      166 LENGTH                           R15 R3
      167 JUMPIFNOTEQKN                    R15 K18 [0] ; [+8]
      169 JUMPIF                           R4 ; [+6]
      170 LOADK                            R16 K34 ["MeshGenPanel"]
      171 LOADK                            R17 K56 ["AddPartPlaceholder"]
      172 NAMECALL                         R14 R1 K36 ["getText"]
      174 CALL                             R14 3 1
      175 JUMP                             ; [+1]
      176 LOADNIL                          R14
      177 SETTABLEKS                       R14 R13 K49 ["placeholder"]
      179 SETTABLEKS                       R7 R13 K50 ["onChanged"]
      181 SETTABLEKS                       R9 R13 K51 ["onReturnPressed"]
      183 MOVE                             R14 R4
      184 JUMPIF                           R14 ; [+10]
      185 LENGTH                           R15 R3
      186 GETUPVAL                         R16 4
      187 GETTABLEKS                       R16 R16 K57 ["MeshGenConstants"]
      189 GETTABLEKS                       R16 R16 K58 ["MAX_PARTS"]
      191 JUMPIFLE                         R16 R15 ; [+2]
      193 LOADB                            R14 0 +1
      194 LOADB                            R14 1
      195 SETTABLEKS                       R14 R13 K42 ["isDisabled"]
      197 GETUPVAL                         R14 5
      198 GETTABLEKS                       R14 R14 K26 ["Enums"]
      200 GETTABLEKS                       R14 R14 K44 ["InputSize"]
      202 GETTABLEKS                       R14 R14 K45 ["XSmall"]
      204 SETTABLEKS                       R14 R13 K23 ["size"]
      206 GETUPVAL                         R14 5
      207 GETTABLEKS                       R14 R14 K26 ["Enums"]
      209 GETTABLEKS                       R14 R14 K59 ["InputVariant"]
      211 GETTABLEKS                       R14 R14 K60 ["Utility"]
      213 SETTABLEKS                       R14 R13 K52 ["variant"]
      215 GETIMPORT                        R14 K63 [UDim.new]
      217 LOADN                            R15 0
      218 LOADN                            R16 120
      219 CALL                             R14 2 1
      220 SETTABLEKS                       R14 R13 K53 ["width"]
      222 LENGTH                           R15 R3
      223 ADDK                             R14 R15 K24 [1]
      224 SETTABLEKS                       R14 R13 K17 ["LayoutOrder"]
      226 CALL                             R11 2 1
      227 SETTABLEKS                       R11 R10 K64 ["Add"]
      229 GETUPVAL                         R11 0
      230 GETTABLEKS                       R11 R11 K13 ["createElement"]
      232 GETUPVAL                         R12 5
      233 GETTABLEKS                       R12 R12 K14 ["View"]
      235 DUPTABLE                         R13 K66 [{["tag"] = "row gap-medium size-full-0 auto-y", ["LayoutOrder"]}]
      236 GETTABLEKS                       R14 R0 K17 ["LayoutOrder"]
      238 SETTABLEKS                       R14 R13 K17 ["LayoutOrder"]
      240 DUPTABLE                         R14 K69 [{"Reference", "Parts"}]
      241 GETUPVAL                         R15 0
      242 GETTABLEKS                       R15 R15 K13 ["createElement"]
      244 GETUPVAL                         R16 5
      245 GETTABLEKS                       R16 R16 K70 ["Image"]
      247 DUPTABLE                         R17 K75 [{["Image"], ["ScaleType"], ["Size"], ["tag"] = "radius-medium bg-surface-200", ["LayoutOrder"], ["testId"] = "MeshGenPartsReference"}]
      248 GETTABLEKS                       R18 R0 K76 ["referenceImage"]
      250 SETTABLEKS                       R18 R17 K70 ["Image"]
      252 GETIMPORT                        R18 K79 [Enum.ScaleType.Fit]
      254 SETTABLEKS                       R18 R17 K71 ["ScaleType"]
      256 GETUPVAL                         R18 6
      257 SETTABLEKS                       R18 R17 K72 ["Size"]
      259 MOVE                             R18 R2
      260 CALL                             R18 0 1
      261 SETTABLEKS                       R18 R17 K17 ["LayoutOrder"]
      263 CALL                             R15 2 1
      264 SETTABLEKS                       R15 R14 K67 ["Reference"]
      266 GETUPVAL                         R15 0
      267 GETTABLEKS                       R15 R15 K13 ["createElement"]
      269 GETUPVAL                         R16 5
      270 GETTABLEKS                       R16 R16 K14 ["View"]
      272 DUPTABLE                         R17 K81 [{["tag"] = "col fill gap-small auto-y", ["LayoutOrder"]}]
      273 MOVE                             R18 R2
      274 CALL                             R18 0 1
      275 SETTABLEKS                       R18 R17 K17 ["LayoutOrder"]
      277 DUPTABLE                         R18 K86 [{"Title", "Names", "Failure", "Suggest"}]
      278 GETUPVAL                         R19 0
      279 GETTABLEKS                       R19 R19 K13 ["createElement"]
      281 GETUPVAL                         R20 5
      282 GETTABLEKS                       R20 R20 K21 ["Text"]
      284 DUPTABLE                         R21 K88 [{["Text"], ["tag"] = "size-full-0 auto-y text-title-small text-align-x-left content-default", ["LayoutOrder"] = 1}]
      285 LOADK                            R24 K34 ["MeshGenPanel"]
      286 LOADK                            R25 K89 ["PartNames"]
      287 NAMECALL                         R22 R1 K36 ["getText"]
      289 CALL                             R22 3 1
      290 SETTABLEKS                       R22 R21 K21 ["Text"]
      292 CALL                             R19 2 1
      293 SETTABLEKS                       R19 R18 K82 ["Title"]
      295 GETUPVAL                         R19 0
      296 GETTABLEKS                       R19 R19 K13 ["createElement"]
      298 GETUPVAL                         R20 5
      299 GETTABLEKS                       R20 R20 K14 ["View"]
      301 DUPTABLE                         R21 K92 [{["tag"] = "row wrap align-y-center gap-xsmall size-full-0 auto-y padding-xsmall radius-small bg-surface-200", ["LayoutOrder"] = 2, ["testId"] = "MeshGenPartNames"}]
      302 MOVE                             R22 R10
      303 CALL                             R19 3 1
      304 SETTABLEKS                       R19 R18 K83 ["Names"]
      306 JUMPIFNOT                        R5 ; [+11]
      307 GETUPVAL                         R19 0
      308 GETTABLEKS                       R19 R19 K13 ["createElement"]
      310 GETUPVAL                         R20 5
      311 GETTABLEKS                       R20 R20 K21 ["Text"]
      313 DUPTABLE                         R21 K96 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-alert", ["LayoutOrder"] = 3, ["testId"] = "MeshGenPartsFailure"}]
      314 SETTABLEKS                       R5 R21 K21 ["Text"]
      316 CALL                             R19 2 1
      317 JUMP                             ; [+1]
      318 LOADNIL                          R19
      319 SETTABLEKS                       R19 R18 K84 ["Failure"]
      321 GETUPVAL                         R19 0
      322 GETTABLEKS                       R19 R19 K13 ["createElement"]
      324 GETUPVAL                         R20 5
      325 GETTABLEKS                       R20 R20 K14 ["View"]
      327 DUPTABLE                         R21 K99 [{["tag"] = "row align-y-center gap-small auto-xy", ["LayoutOrder"] = 4}]
      328 DUPTABLE                         R22 K102 [{"Checkbox", "SuggestAgain"}]
      329 GETUPVAL                         R23 0
      330 GETTABLEKS                       R23 R23 K13 ["createElement"]
      332 GETUPVAL                         R24 5
      333 GETTABLEKS                       R24 R24 K100 ["Checkbox"]
      335 DUPTABLE                         R25 K106 [{["label"], ["isChecked"], ["onActivated"], ["size"], ["LayoutOrder"] = 1, ["testId"] = "MeshGenSuggestParts"}]
      336 LOADK                            R28 K34 ["MeshGenPanel"]
      337 LOADK                            R29 K107 ["SuggestParts"]
      338 NAMECALL                         R26 R1 K36 ["getText"]
      340 CALL                             R26 3 1
      341 SETTABLEKS                       R26 R25 K48 ["label"]
      343 GETTABLEKS                       R26 R0 K108 ["suggestsParts"]
      345 SETTABLEKS                       R26 R25 K103 ["isChecked"]
      347 GETTABLEKS                       R26 R0 K109 ["onSuggestsPartsChanged"]
      349 SETTABLEKS                       R26 R25 K104 ["onActivated"]
      351 GETUPVAL                         R26 5
      352 GETTABLEKS                       R26 R26 K26 ["Enums"]
      354 GETTABLEKS                       R26 R26 K44 ["InputSize"]
      356 GETTABLEKS                       R26 R26 K28 ["Small"]
      358 SETTABLEKS                       R26 R25 K23 ["size"]
      360 CALL                             R23 2 1
      361 SETTABLEKS                       R23 R22 K100 ["Checkbox"]
      363 GETUPVAL                         R23 0
      364 GETTABLEKS                       R23 R23 K13 ["createElement"]
      366 GETUPVAL                         R24 5
      367 GETTABLEKS                       R24 R24 K110 ["IconButton"]
      369 DUPTABLE                         R25 K113 [{["icon"], ["onActivated"], ["isDisabled"], ["size"], ["variant"], ["LayoutOrder"] = 2, ["testId"] = "MeshGenSuggestPartsAgain"}]
      370 DUPTABLE                         R26 K115 [{"name"}]
      371 GETUPVAL                         R27 5
      372 GETTABLEKS                       R27 R27 K26 ["Enums"]
      374 GETTABLEKS                       R27 R27 K116 ["IconName"]
      376 GETTABLEKS                       R27 R27 K117 ["ArrowRotateRight"]
      378 SETTABLEKS                       R27 R26 K114 ["name"]
      380 SETTABLEKS                       R26 R25 K111 ["icon"]
      382 GETTABLEKS                       R26 R0 K118 ["onSuggestAgain"]
      384 SETTABLEKS                       R26 R25 K104 ["onActivated"]
      386 GETTABLEKS                       R27 R0 K108 ["suggestsParts"]
      388 NOT                              R26 R27
      389 SETTABLEKS                       R26 R25 K42 ["isDisabled"]
      391 GETUPVAL                         R26 5
      392 GETTABLEKS                       R26 R26 K26 ["Enums"]
      394 GETTABLEKS                       R26 R26 K44 ["InputSize"]
      396 GETTABLEKS                       R26 R26 K45 ["XSmall"]
      398 SETTABLEKS                       R26 R25 K23 ["size"]
      400 GETUPVAL                         R26 5
      401 GETTABLEKS                       R26 R26 K26 ["Enums"]
      403 GETTABLEKS                       R26 R26 K119 ["ButtonVariant"]
      405 GETTABLEKS                       R26 R26 K60 ["Utility"]
      407 SETTABLEKS                       R26 R25 K52 ["variant"]
      409 CALL                             R23 2 1
      410 SETTABLEKS                       R23 R22 K101 ["SuggestAgain"]
      412 CALL                             R19 3 1
      413 SETTABLEKS                       R19 R18 K85 ["Suggest"]
      415 CALL                             R15 3 1
      416 SETTABLEKS                       R15 R14 K68 ["Parts"]
      418 CALL                             R11 3 -1
      419 RETURN                           R11 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Gen3dCore"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["ReactUtils"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Packages"]
       39 GETTABLEKS                       R6 R6 K11 ["StudioFoundation"]
       41 CALL                             R5 1 1
       42 GETTABLEKS                       R5 R5 K12 ["Contexts"]
       44 GETTABLEKS                       R5 R5 K13 ["Localization"]
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K14 ["Src"]
       50 GETTABLEKS                       R7 R7 K15 ["Util"]
       52 GETTABLEKS                       R7 R7 K16 ["MeshGenViewModel"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K19 [UDim2.fromOffset]
       57 LOADN                            R8 160
       58 LOADN                            R9 112
       59 CALL                             R7 2 1
       60 DUPCLOSURE                       R8 K20 [PROTO_0]
       61 DUPCLOSURE                       R9 K21 [PROTO_3]
       62 CAPTURE                          VAL R3
       63 CAPTURE                          VAL R5
       64 CAPTURE                          VAL R4
       65 CAPTURE                          VAL R8
       66 CAPTURE                          VAL R2
       67 CAPTURE                          VAL R1
       68 CAPTURE                          VAL R7
       69 RETURN                           R9 1
