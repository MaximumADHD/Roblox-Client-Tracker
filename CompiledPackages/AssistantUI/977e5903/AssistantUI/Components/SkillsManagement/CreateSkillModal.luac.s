PROTO_0:
        0 LOADK                            R3 K0 ["[\r\n]+"]
        1 LOADK                            R4 K1 [" "]
        2 NAMECALL                         R1 R0 K2 ["gsub"]
        4 CALL                             R1 3 1
        5 LOADK                            R5 K4 ["^%s*(.-)%s*$"]
        6 NAMECALL                         R3 R1 K5 ["match"]
        8 CALL                             R3 2 1
        9 ORK                              R2 R3 K3 [""]
       10 RETURN                           R2 1

PROTO_1:
        0 DUPTABLE                         R0 K9 [{"Title", "NameLabel", "NamePlaceholder", "DescriptionLabel", "DescriptionPlaceholder", "Create", "Cancel", "NameInvalid", "NameTaken"}]
        1 GETUPVAL                         R1 0
        2 LOADK                            R3 K10 ["Skills"]
        3 LOADK                            R4 K11 ["CreateModalTitle"]
        4 NAMECALL                         R1 R1 K12 ["getText"]
        6 CALL                             R1 3 1
        7 SETTABLEKS                       R1 R0 K0 ["Title"]
        9 GETUPVAL                         R1 0
       10 LOADK                            R3 K10 ["Skills"]
       11 LOADK                            R4 K13 ["CreateModalNameLabel"]
       12 NAMECALL                         R1 R1 K12 ["getText"]
       14 CALL                             R1 3 1
       15 SETTABLEKS                       R1 R0 K1 ["NameLabel"]
       17 GETUPVAL                         R1 0
       18 LOADK                            R3 K10 ["Skills"]
       19 LOADK                            R4 K14 ["CreateModalNamePlaceholder"]
       20 NAMECALL                         R1 R1 K12 ["getText"]
       22 CALL                             R1 3 1
       23 SETTABLEKS                       R1 R0 K2 ["NamePlaceholder"]
       25 GETUPVAL                         R1 0
       26 LOADK                            R3 K10 ["Skills"]
       27 LOADK                            R4 K15 ["CreateModalDescriptionLabel"]
       28 NAMECALL                         R1 R1 K12 ["getText"]
       30 CALL                             R1 3 1
       31 SETTABLEKS                       R1 R0 K3 ["DescriptionLabel"]
       33 GETUPVAL                         R1 0
       34 LOADK                            R3 K10 ["Skills"]
       35 LOADK                            R4 K16 ["CreateModalDescriptionPlaceholder"]
       36 NAMECALL                         R1 R1 K12 ["getText"]
       38 CALL                             R1 3 1
       39 SETTABLEKS                       R1 R0 K4 ["DescriptionPlaceholder"]
       41 GETUPVAL                         R1 0
       42 LOADK                            R3 K10 ["Skills"]
       43 LOADK                            R4 K17 ["CreateModalCreate"]
       44 NAMECALL                         R1 R1 K12 ["getText"]
       46 CALL                             R1 3 1
       47 SETTABLEKS                       R1 R0 K5 ["Create"]
       49 GETUPVAL                         R1 0
       50 LOADK                            R3 K10 ["Skills"]
       51 LOADK                            R4 K18 ["CreateModalCancel"]
       52 NAMECALL                         R1 R1 K12 ["getText"]
       54 CALL                             R1 3 1
       55 SETTABLEKS                       R1 R0 K6 ["Cancel"]
       57 GETUPVAL                         R1 0
       58 LOADK                            R3 K10 ["Skills"]
       59 LOADK                            R4 K19 ["CreateNameInvalid"]
       60 NAMECALL                         R1 R1 K12 ["getText"]
       62 CALL                             R1 3 1
       63 SETTABLEKS                       R1 R0 K7 ["NameInvalid"]
       65 GETUPVAL                         R1 0
       66 LOADK                            R3 K10 ["Skills"]
       67 LOADK                            R4 K20 ["CreateNameTaken"]
       68 NAMECALL                         R1 R1 K12 ["getText"]
       70 CALL                             R1 3 1
       71 SETTABLEKS                       R1 R0 K8 ["NameTaken"]
       73 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["onCreate"]
        6 GETUPVAL                         R1 2
        7 GETUPVAL                         R2 3
        8 CALL                             R0 2 0
        9 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useMemo"]
        3 DUPCLOSURE                       R2 K1 [PROTO_1]
        4 CAPTURE                          UPVAL U1
        5 NEWTABLE                         R3 0 1
        7 GETUPVAL                         R4 1
        8 GETTABLEKS                       R4 R4 K2 ["locale"]
       10 SETLIST                          R3 R4 1 [1]
       12 CALL                             R1 2 1
       13 GETUPVAL                         R2 0
       14 GETTABLEKS                       R2 R2 K3 ["useState"]
       16 LOADK                            R3 K4 [""]
       17 CALL                             R2 1 2
       18 GETUPVAL                         R4 0
       19 GETTABLEKS                       R4 R4 K3 ["useState"]
       21 LOADK                            R5 K4 [""]
       22 CALL                             R4 1 2
       23 LOADNIL                          R6
       24 JUMPIFEQKS                       R2 K4 [""] ; [+23]
       26 LOADK                            R9 K5 ["^[%w_%-]+$"]
       27 NAMECALL                         R7 R2 K6 ["match"]
       29 CALL                             R7 2 1
       30 JUMPIFNOT                        R7 ; [+7]
       31 LOADN                            R9 1
       32 LOADN                            R10 4
       33 NAMECALL                         R7 R2 K7 ["sub"]
       35 CALL                             R7 3 1
       36 JUMPIFNOTEQKS                    R7 K8 ["rbx-"] ; [+4]
       38 GETTABLEKS                       R6 R1 K9 ["NameInvalid"]
       40 JUMP                             ; [+7]
       41 GETTABLEKS                       R8 R0 K10 ["existingUserSkills"]
       43 GETTABLE                         R7 R8 R2
       44 JUMPIFEQKNIL                     R7 ; [+3]
       46 GETTABLEKS                       R6 R1 K11 ["NameTaken"]
       48 GETUPVAL                         R8 2
       49 GETTABLEKS                       R8 R8 K12 ["FFlagAssistantCreateSkillTextArea"]
       51 JUMPIFNOT                        R8 ; [+11]
       52 LOADK                            R10 K13 ["[\r\n]+"]
       53 LOADK                            R11 K14 [" "]
       54 NAMECALL                         R8 R4 K15 ["gsub"]
       56 CALL                             R8 3 1
       57 LOADK                            R11 K16 ["^%s*(.-)%s*$"]
       58 NAMECALL                         R9 R8 K6 ["match"]
       60 CALL                             R9 2 1
       61 ORK                              R7 R9 K4 [""]
       62 JUMP                             ; [+1]
       63 MOVE                             R7 R4
       64 LOADB                            R8 0
       65 JUMPIFEQKS                       R2 K4 [""] ; [+8]
       67 LOADB                            R8 0
       68 JUMPIFNOTEQKNIL                  R6 ; [+5]
       70 JUMPIFNOTEQKS                    R7 K4 [""] ; [+2]
       72 LOADB                            R8 0 +1
       73 LOADB                            R8 1
       74 NEWCLOSURE                       R9 P1
       75 CAPTURE                          VAL R8
       76 CAPTURE                          VAL R0
       77 CAPTURE                          VAL R2
       78 CAPTURE                          VAL R7
       79 GETUPVAL                         R10 3
       80 CALL                             R10 0 1
       81 GETUPVAL                         R11 4
       82 GETUPVAL                         R12 5
       83 GETTABLEKS                       R12 R12 K17 ["Root"]
       85 DUPTABLE                         R13 K24 [{["testId"], ["isOpen"] = True, ["size"], ["preferCenterSheet"] = True, ["onClose"]}]
       86 GETUPVAL                         R14 6
       87 GETTABLEKS                       R14 R14 K25 ["Skills"]
       89 GETTABLEKS                       R14 R14 K26 ["CreateModal"]
       91 GETTABLEKS                       R14 R14 K27 ["Container"]
       93 SETTABLEKS                       R14 R13 K18 ["testId"]
       95 GETUPVAL                         R14 7
       96 GETTABLEKS                       R14 R14 K28 ["Small"]
       98 SETTABLEKS                       R14 R13 K21 ["size"]
      100 GETTABLEKS                       R14 R0 K23 ["onClose"]
      102 SETTABLEKS                       R14 R13 K23 ["onClose"]
      104 DUPTABLE                         R14 K32 [{"Header", "Content", "Actions"}]
      105 GETUPVAL                         R15 4
      106 GETUPVAL                         R16 5
      107 GETTABLEKS                       R16 R16 K29 ["Header"]
      109 DUPTABLE                         R17 K35 [{["hasCloseAffordance"] = False}]
      110 DUPTABLE                         R18 K37 [{"Title"}]
      111 GETUPVAL                         R19 4
      112 GETUPVAL                         R20 8
      113 DUPTABLE                         R21 K41 [{["tag"] = "auto-xy text-title-medium", ["Text"]}]
      114 GETTABLEKS                       R22 R1 K36 ["Title"]
      116 SETTABLEKS                       R22 R21 K40 ["Text"]
      118 CALL                             R19 2 1
      119 SETTABLEKS                       R19 R18 K36 ["Title"]
      121 CALL                             R15 3 1
      122 SETTABLEKS                       R15 R14 K29 ["Header"]
      124 GETUPVAL                         R15 4
      125 GETUPVAL                         R16 5
      126 GETTABLEKS                       R16 R16 K30 ["Content"]
      128 DUPTABLE                         R17 K43 [{"LayoutOrder"}]
      129 MOVE                             R18 R10
      130 CALL                             R18 0 1
      131 SETTABLEKS                       R18 R17 K42 ["LayoutOrder"]
      133 DUPTABLE                         R18 K45 [{"Inputs"}]
      134 GETUPVAL                         R19 4
      135 GETUPVAL                         R20 9
      136 DUPTABLE                         R21 K47 [{["tag"] = "col gap-small size-full-0 auto-y padding-y-large"}]
      137 DUPTABLE                         R22 K50 [{"NameInput", "DescriptionInput"}]
      138 GETUPVAL                         R23 4
      139 GETUPVAL                         R24 10
      140 DUPTABLE                         R25 K58 [{"LayoutOrder", "placeholder", "label", "onChanged", "text", "size", "width", "hasError", "hint", "testId"}]
      141 MOVE                             R26 R10
      142 CALL                             R26 0 1
      143 SETTABLEKS                       R26 R25 K42 ["LayoutOrder"]
      145 GETTABLEKS                       R26 R1 K59 ["NamePlaceholder"]
      147 SETTABLEKS                       R26 R25 K51 ["placeholder"]
      149 GETTABLEKS                       R26 R1 K60 ["NameLabel"]
      151 SETTABLEKS                       R26 R25 K52 ["label"]
      153 SETTABLEKS                       R3 R25 K53 ["onChanged"]
      155 SETTABLEKS                       R2 R25 K54 ["text"]
      157 GETUPVAL                         R26 11
      158 GETTABLEKS                       R26 R26 K61 ["XSmall"]
      160 SETTABLEKS                       R26 R25 K21 ["size"]
      162 GETUPVAL                         R26 12
      163 SETTABLEKS                       R26 R25 K55 ["width"]
      165 JUMPIFNOTEQKNIL                  R6 ; [+2]
      167 LOADB                            R26 0 +1
      168 LOADB                            R26 1
      169 SETTABLEKS                       R26 R25 K56 ["hasError"]
      171 SETTABLEKS                       R6 R25 K57 ["hint"]
      173 GETUPVAL                         R26 6
      174 GETTABLEKS                       R26 R26 K25 ["Skills"]
      176 GETTABLEKS                       R26 R26 K26 ["CreateModal"]
      178 GETTABLEKS                       R26 R26 K48 ["NameInput"]
      180 SETTABLEKS                       R26 R25 K18 ["testId"]
      182 CALL                             R23 2 1
      183 SETTABLEKS                       R23 R22 K48 ["NameInput"]
      185 GETUPVAL                         R24 2
      186 GETTABLEKS                       R24 R24 K12 ["FFlagAssistantCreateSkillTextArea"]
      188 JUMPIFNOT                        R24 ; [+38]
      189 GETUPVAL                         R23 4
      190 GETUPVAL                         R24 13
      191 DUPTABLE                         R25 K64 [{["LayoutOrder"], ["placeholder"], ["label"], ["onChanged"], ["text"], ["size"], ["numLines"] = 3, ["width"], ["testId"]}]
      192 MOVE                             R26 R10
      193 CALL                             R26 0 1
      194 SETTABLEKS                       R26 R25 K42 ["LayoutOrder"]
      196 GETTABLEKS                       R26 R1 K65 ["DescriptionPlaceholder"]
      198 SETTABLEKS                       R26 R25 K51 ["placeholder"]
      200 GETTABLEKS                       R26 R1 K66 ["DescriptionLabel"]
      202 SETTABLEKS                       R26 R25 K52 ["label"]
      204 SETTABLEKS                       R5 R25 K53 ["onChanged"]
      206 SETTABLEKS                       R4 R25 K54 ["text"]
      208 GETUPVAL                         R26 11
      209 GETTABLEKS                       R26 R26 K61 ["XSmall"]
      211 SETTABLEKS                       R26 R25 K21 ["size"]
      213 GETUPVAL                         R26 12
      214 SETTABLEKS                       R26 R25 K55 ["width"]
      216 GETUPVAL                         R26 6
      217 GETTABLEKS                       R26 R26 K25 ["Skills"]
      219 GETTABLEKS                       R26 R26 K26 ["CreateModal"]
      221 GETTABLEKS                       R26 R26 K49 ["DescriptionInput"]
      223 SETTABLEKS                       R26 R25 K18 ["testId"]
      225 CALL                             R23 2 1
      226 JUMP                             ; [+37]
      227 GETUPVAL                         R23 4
      228 GETUPVAL                         R24 10
      229 DUPTABLE                         R25 K67 [{"LayoutOrder", "placeholder", "label", "onChanged", "text", "size", "width", "testId"}]
      230 MOVE                             R26 R10
      231 CALL                             R26 0 1
      232 SETTABLEKS                       R26 R25 K42 ["LayoutOrder"]
      234 GETTABLEKS                       R26 R1 K65 ["DescriptionPlaceholder"]
      236 SETTABLEKS                       R26 R25 K51 ["placeholder"]
      238 GETTABLEKS                       R26 R1 K66 ["DescriptionLabel"]
      240 SETTABLEKS                       R26 R25 K52 ["label"]
      242 SETTABLEKS                       R5 R25 K53 ["onChanged"]
      244 SETTABLEKS                       R4 R25 K54 ["text"]
      246 GETUPVAL                         R26 11
      247 GETTABLEKS                       R26 R26 K61 ["XSmall"]
      249 SETTABLEKS                       R26 R25 K21 ["size"]
      251 GETUPVAL                         R26 12
      252 SETTABLEKS                       R26 R25 K55 ["width"]
      254 GETUPVAL                         R26 6
      255 GETTABLEKS                       R26 R26 K25 ["Skills"]
      257 GETTABLEKS                       R26 R26 K26 ["CreateModal"]
      259 GETTABLEKS                       R26 R26 K49 ["DescriptionInput"]
      261 SETTABLEKS                       R26 R25 K18 ["testId"]
      263 CALL                             R23 2 1
      264 SETTABLEKS                       R23 R22 K49 ["DescriptionInput"]
      266 CALL                             R19 3 1
      267 SETTABLEKS                       R19 R18 K44 ["Inputs"]
      269 CALL                             R15 3 1
      270 SETTABLEKS                       R15 R14 K30 ["Content"]
      272 GETUPVAL                         R15 4
      273 GETUPVAL                         R16 5
      274 GETTABLEKS                       R16 R16 K31 ["Actions"]
      276 DUPTABLE                         R17 K43 [{"LayoutOrder"}]
      277 MOVE                             R18 R10
      278 CALL                             R18 0 1
      279 SETTABLEKS                       R18 R17 K42 ["LayoutOrder"]
      281 DUPTABLE                         R18 K71 [{"Spacer", "CreateButton", "CancelButton"}]
      282 GETUPVAL                         R20 2
      283 GETTABLEKS                       R20 R20 K12 ["FFlagAssistantCreateSkillTextArea"]
      285 JUMPIFNOT                        R20 ; [+9]
      286 GETUPVAL                         R19 4
      287 GETUPVAL                         R20 9
      288 DUPTABLE                         R21 K73 [{["tag"] = "fill", ["LayoutOrder"]}]
      289 MOVE                             R22 R10
      290 CALL                             R22 0 1
      291 SETTABLEKS                       R22 R21 K42 ["LayoutOrder"]
      293 CALL                             R19 2 1
      294 JUMP                             ; [+1]
      295 LOADNIL                          R19
      296 SETTABLEKS                       R19 R18 K68 ["Spacer"]
      298 GETUPVAL                         R19 4
      299 GETUPVAL                         R20 14
      300 DUPTABLE                         R21 K77 [{"text", "variant", "onActivated", "isDisabled", "size", "testId", "LayoutOrder"}]
      301 GETTABLEKS                       R22 R1 K78 ["Create"]
      303 SETTABLEKS                       R22 R21 K54 ["text"]
      305 GETUPVAL                         R22 15
      306 GETTABLEKS                       R22 R22 K79 ["Emphasis"]
      308 SETTABLEKS                       R22 R21 K74 ["variant"]
      310 SETTABLEKS                       R9 R21 K75 ["onActivated"]
      312 NOT                              R22 R8
      313 SETTABLEKS                       R22 R21 K76 ["isDisabled"]
      315 GETUPVAL                         R22 16
      316 GETTABLEKS                       R22 R22 K61 ["XSmall"]
      318 SETTABLEKS                       R22 R21 K21 ["size"]
      320 GETUPVAL                         R22 6
      321 GETTABLEKS                       R22 R22 K25 ["Skills"]
      323 GETTABLEKS                       R22 R22 K26 ["CreateModal"]
      325 GETTABLEKS                       R22 R22 K69 ["CreateButton"]
      327 SETTABLEKS                       R22 R21 K18 ["testId"]
      329 MOVE                             R22 R10
      330 CALL                             R22 0 1
      331 SETTABLEKS                       R22 R21 K42 ["LayoutOrder"]
      333 CALL                             R19 2 1
      334 SETTABLEKS                       R19 R18 K69 ["CreateButton"]
      336 GETUPVAL                         R19 4
      337 GETUPVAL                         R20 14
      338 DUPTABLE                         R21 K80 [{"text", "variant", "onActivated", "size", "testId", "LayoutOrder"}]
      339 GETTABLEKS                       R22 R1 K81 ["Cancel"]
      341 SETTABLEKS                       R22 R21 K54 ["text"]
      343 GETUPVAL                         R22 15
      344 GETTABLEKS                       R22 R22 K82 ["Standard"]
      346 SETTABLEKS                       R22 R21 K74 ["variant"]
      348 GETTABLEKS                       R22 R0 K23 ["onClose"]
      350 SETTABLEKS                       R22 R21 K75 ["onActivated"]
      352 GETUPVAL                         R22 16
      353 GETTABLEKS                       R22 R22 K61 ["XSmall"]
      355 SETTABLEKS                       R22 R21 K21 ["size"]
      357 GETUPVAL                         R22 6
      358 GETTABLEKS                       R22 R22 K25 ["Skills"]
      360 GETTABLEKS                       R22 R22 K26 ["CreateModal"]
      362 GETTABLEKS                       R22 R22 K70 ["CancelButton"]
      364 SETTABLEKS                       R22 R21 K18 ["testId"]
      366 MOVE                             R22 R10
      367 CALL                             R22 0 1
      368 SETTABLEKS                       R22 R21 K42 ["LayoutOrder"]
      370 CALL                             R19 2 1
      371 SETTABLEKS                       R19 R18 K70 ["CancelButton"]
      373 CALL                             R15 3 1
      374 SETTABLEKS                       R15 R14 K31 ["Actions"]
      376 CALL                             R11 3 -1
      377 RETURN                           R11 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Flags"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["Parent"]
       16 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K7 ["Parent"]
       23 GETTABLEKS                       R4 R4 K9 ["React"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K7 ["Parent"]
       30 GETTABLEKS                       R5 R5 K10 ["ReactUtils"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K5 [require]
       35 GETTABLEKS                       R6 R0 K11 ["Skills"]
       37 GETTABLEKS                       R6 R6 K12 ["SkillDefinition"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K5 [require]
       42 GETTABLEKS                       R7 R0 K13 ["Util"]
       44 GETTABLEKS                       R7 R7 K14 ["TestIds"]
       46 CALL                             R6 1 1
       47 GETIMPORT                        R7 K5 [require]
       49 GETTABLEKS                       R8 R0 K15 ["Resources"]
       51 GETTABLEKS                       R8 R8 K16 ["Localization"]
       53 GETTABLEKS                       R8 R8 K17 ["Translator"]
       55 CALL                             R7 1 1
       56 GETTABLEKS                       R8 R2 K18 ["Button"]
       58 GETTABLEKS                       R9 R2 K19 ["Sheet"]
       60 GETTABLEKS                       R10 R2 K20 ["Text"]
       62 GETTABLEKS                       R11 R2 K21 ["TextArea"]
       64 GETTABLEKS                       R12 R2 K22 ["TextInput"]
       66 GETTABLEKS                       R13 R2 K23 ["View"]
       68 GETTABLEKS                       R14 R2 K24 ["Enums"]
       70 GETTABLEKS                       R14 R14 K25 ["ButtonVariant"]
       72 GETTABLEKS                       R15 R2 K24 ["Enums"]
       74 GETTABLEKS                       R15 R15 K26 ["ButtonSize"]
       76 GETTABLEKS                       R16 R2 K24 ["Enums"]
       78 GETTABLEKS                       R16 R16 K27 ["DialogSize"]
       80 GETTABLEKS                       R17 R2 K24 ["Enums"]
       82 GETTABLEKS                       R17 R17 K28 ["InputSize"]
       84 GETTABLEKS                       R18 R4 K29 ["createNextOrder"]
       86 GETTABLEKS                       R19 R3 K30 ["createElement"]
       88 GETIMPORT                        R20 K33 [UDim.new]
       90 LOADN                            R21 1
       91 LOADN                            R22 0
       92 CALL                             R20 2 1
       93 DUPCLOSURE                       R21 K34 [PROTO_0]
       94 DUPCLOSURE                       R22 K35 [PROTO_3]
       95 CAPTURE                          VAL R3
       96 CAPTURE                          VAL R7
       97 CAPTURE                          VAL R1
       98 CAPTURE                          VAL R18
       99 CAPTURE                          VAL R19
      100 CAPTURE                          VAL R9
      101 CAPTURE                          VAL R6
      102 CAPTURE                          VAL R16
      103 CAPTURE                          VAL R10
      104 CAPTURE                          VAL R13
      105 CAPTURE                          VAL R12
      106 CAPTURE                          VAL R17
      107 CAPTURE                          VAL R20
      108 CAPTURE                          VAL R11
      109 CAPTURE                          VAL R8
      110 CAPTURE                          VAL R14
      111 CAPTURE                          VAL R15
      112 RETURN                           R22 1
