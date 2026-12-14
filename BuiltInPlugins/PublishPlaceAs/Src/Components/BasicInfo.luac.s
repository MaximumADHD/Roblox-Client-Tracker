PROTO_0:
        0 DUPTABLE                         R1 K2 [{"Key", "Text"}]
        1 SETTABLEKS                       R0 R1 K0 ["Key"]
        3 GETUPVAL                         R2 0
        4 LOADK                            R4 K3 ["Genre"]
        5 MOVE                             R5 R0
        6 NAMECALL                         R2 R2 K4 ["getText"]
        8 CALL                             R2 3 1
        9 SETTABLEKS                       R2 R1 K1 ["Text"]
       11 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R1
        2 GETTABLEKS                       R2 R2 K0 ["Key"]
        4 GETUPVAL                         R3 1
        5 MOVE                             R4 R2
        6 CALL                             R3 1 0
        7 GETUPVAL                         R3 2
        8 GETTABLEKS                       R3 R3 K1 ["DispatchSetSelectedGroup"]
       10 MOVE                             R4 R2
       11 CALL                             R3 1 0
       12 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Dictionary"]
        3 GETTABLEKS                       R2 R2 K1 ["join"]
        5 GETUPVAL                         R3 1
        6 NEWTABLE                         R4 1 0
        8 SETTABLE                         R1 R4 R0
        9 CALL                             R2 2 1
       10 GETUPVAL                         R3 2
       11 MOVE                             R4 R2
       12 CALL                             R3 1 0
       13 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["OpenBrowserWindow"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TeamCreateEnabledChanged"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["TeamCreateEnabled"]
        6 NOT                              R1 R2
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 JUMPIFEQ                         R0 R2 ; [+2]
        3 LOADB                            R1 0 +1
        4 LOADB                            R1 1
        5 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["DataSharingEnabledChanged"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["DataSharingEnabled"]
        6 NOT                              R1 R2
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 GETUPVAL                         R1 2
        4 MOVE                             R3 R0
        5 NAMECALL                         R1 R1 K0 ["OpenBrowserWindow"]
        7 CALL                             R1 2 0
        8 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+6]
        2 GETUPVAL                         R1 1
        3 DUPTABLE                         R3 K2 [{[1] = True}]
        4 NAMECALL                         R1 R1 K3 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0
        8 GETUPVAL                         R1 2
        9 GETTABLEKS                       R1 R1 K4 ["Dictionary"]
       11 GETTABLEKS                       R1 R1 K5 ["join"]
       13 GETUPVAL                         R2 3
       14 NEWTABLE                         R3 1 0
       16 GETTABLEKS                       R4 R0 K6 ["Id"]
       18 GETTABLEKS                       R6 R0 K7 ["Selected"]
       20 JUMPIFNOT                        R6 ; [+4]
       21 GETUPVAL                         R5 2
       22 GETTABLEKS                       R5 R5 K8 ["None"]
       24 JUMPIF                           R5 ; [+3]
       25 GETTABLEKS                       R6 R0 K7 ["Selected"]
       27 NOT                              R5 R6
       28 SETTABLE                         R5 R3 R4
       29 CALL                             R1 2 1
       30 NEWTABLE                         R2 2 0
       32 GETUPVAL                         R3 4
       33 GETTABLEKS                       R4 R0 K6 ["Id"]
       35 SETTABLE                         R4 R2 R3
       36 GETUPVAL                         R3 5
       37 GETTABLEKS                       R5 R0 K7 ["Selected"]
       39 NOT                              R4 R5
       40 SETTABLE                         R4 R2 R3
       41 GETUPVAL                         R3 6
       42 GETUPVAL                         R4 7
       43 GETUPVAL                         R5 8
       44 GETUPVAL                         R6 9
       45 MOVE                             R7 R2
       46 CALL                             R3 4 0
       47 GETUPVAL                         R3 10
       48 MOVE                             R4 R1
       49 CALL                             R3 1 0
       50 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K2 [{[1] = False}]
        2 NAMECALL                         R1 R1 K3 ["setState"]
        4 CALL                             R1 2 0
        5 NEWTABLE                         R1 1 0
        7 GETUPVAL                         R2 1
        8 SETTABLE                         R0 R1 R2
        9 GETUPVAL                         R2 2
       10 GETUPVAL                         R3 3
       11 GETUPVAL                         R4 4
       12 GETUPVAL                         R5 5
       13 MOVE                             R6 R1
       14 CALL                             R2 4 0
       15 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["OK"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["Close"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 NEWTABLE                         R0 1 0
        7 GETUPVAL                         R1 1
        8 LOADK                            R2 K4 ["OK"]
        9 SETTABLE                         R2 R0 R1
       10 GETUPVAL                         R1 2
       11 GETUPVAL                         R2 3
       12 GETUPVAL                         R3 4
       13 GETUPVAL                         R4 5
       14 MOVE                             R5 R0
       15 CALL                             R1 4 0
       16 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 NEWTABLE                         R0 1 0
        7 GETUPVAL                         R1 1
        8 LOADK                            R2 K4 ["Close"]
        9 SETTABLE                         R2 R0 R1
       10 GETUPVAL                         R1 2
       11 GETUPVAL                         R2 3
       12 GETUPVAL                         R3 4
       13 GETUPVAL                         R4 5
       14 MOVE                             R5 R0
       15 CALL                             R1 4 0
       16 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["China"]
        2 CALL                             R0 1 1
        3 GETUPVAL                         R1 1
        4 MOVE                             R3 R0
        5 NAMECALL                         R1 R1 K1 ["OpenBrowserWindow"]
        7 CALL                             R1 2 0
        8 RETURN                           R0 0

PROTO_15:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["Description"]
        8 GETTABLEKS                       R5 R1 K4 ["DescriptionChanged"]
       10 GETTABLEKS                       R6 R1 K5 ["DescriptionError"]
       12 GETTABLEKS                       R7 R1 K6 ["Devices"]
       14 GETTABLEKS                       R8 R1 K7 ["DevicesChanged"]
       16 GETTABLEKS                       R9 R1 K8 ["Genre"]
       18 GETTABLEKS                       R10 R1 K9 ["Name"]
       20 GETTABLEKS                       R11 R1 K10 ["NameChanged"]
       22 GETTABLEKS                       R12 R1 K11 ["NameError"]
       24 GETTABLEKS                       R13 R1 K12 ["CreatorId"]
       26 GETTABLEKS                       R14 R1 K13 ["Groups"]
       28 GETTABLEKS                       R15 R1 K14 ["CreatorChanged"]
       30 GETTABLEKS                       R16 R1 K15 ["OptInLocations"]
       32 GETTABLEKS                       R17 R1 K16 ["OptInLocationsChanged"]
       34 GETTABLEKS                       R18 R1 K17 ["PlayerAcceptance"]
       36 GETTABLEKS                       R19 R1 K18 ["SelectedGroup"]
       38 GETTABLEKS                       R20 R1 K19 ["OwnedGroups"]
       40 JUMPIFNOT                        R19 ; [+3]
       41 MOVE                             R21 R15
       42 MOVE                             R22 R19
       43 CALL                             R21 1 0
       44 GETUPVAL                         R21 0
       45 GETTABLEKS                       R21 R21 K20 ["List"]
       47 GETTABLEKS                       R21 R21 K21 ["map"]
       49 GETUPVAL                         R22 1
       50 GETTABLEKS                       R22 R22 K22 ["GENRE_IDS"]
       52 NEWCLOSURE                       R23 P0
       53 CAPTURE                          VAL R3
       54 CALL                             R21 2 1
       55 NEWTABLE                         R22 0 0
       57 GETIMPORT                        R23 K24 [pairs]
       59 MOVE                             R24 R21
       60 CALL                             R23 1 3
       61 FORGPREP_NEXT                    R23
       62 GETTABLEKS                       R30 R27 K25 ["Text"]
       64 FASTCALL2                        TABLE_INSERT R22 R30 ; [+4]
       66 MOVE                             R29 R22
       67 GETIMPORT                        R28 K28 [table.insert]
       69 CALL                             R28 2 0
       70 GETTABLEKS                       R28 R27 K29 ["Key"]
       72 JUMPIFNOTEQ                      R9 R28 ; [+1]
       74 FORGLOOP                         R23 2 ; [-13]
       76 NEWTABLE                         R23 0 1
       78 DUPTABLE                         R24 K32 [{["Key"] = 0, ["Type"], ["Text"]}]
       79 GETUPVAL                         R25 1
       80 GETTABLEKS                       R25 R25 K33 ["SUBJECT_TYPE"]
       82 GETTABLEKS                       R25 R25 K34 ["USER"]
       84 SETTABLEKS                       R25 R24 K31 ["Type"]
       86 LOADK                            R27 K35 ["GroupDropdown"]
       87 LOADK                            R28 K36 ["Me"]
       88 NAMECALL                         R25 R3 K37 ["getText"]
       90 CALL                             R25 3 1
       91 SETTABLEKS                       R25 R24 K25 ["Text"]
       93 SETLIST                          R23 R24 1 [1]
       95 LOADN                            R24 1
       96 NEWCLOSURE                       R25 P1
       97 CAPTURE                          VAL R23
       98 CAPTURE                          VAL R15
       99 CAPTURE                          VAL R1
      100 JUMPIFNOT                        R14 ; [+66]
      101 GETIMPORT                        R26 K39 [next]
      103 MOVE                             R27 R14
      104 CALL                             R26 1 1
      105 JUMPIFEQKNIL                     R26 ; [+61]
      107 GETIMPORT                        R26 K24 [pairs]
      109 MOVE                             R27 R14
      110 CALL                             R26 1 3
      111 FORGPREP_NEXT                    R26
      112 DUPTABLE                         R33 K40 [{"Key", "Type", "Text"}]
      113 GETTABLEKS                       R34 R30 K41 ["groupId"]
      115 SETTABLEKS                       R34 R33 K29 ["Key"]
      117 GETUPVAL                         R34 1
      118 GETTABLEKS                       R34 R34 K33 ["SUBJECT_TYPE"]
      120 GETTABLEKS                       R34 R34 K42 ["GROUP"]
      122 SETTABLEKS                       R34 R33 K31 ["Type"]
      124 GETTABLEKS                       R34 R30 K43 ["name"]
      126 SETTABLEKS                       R34 R33 K25 ["Text"]
      128 FASTCALL2                        TABLE_INSERT R23 R33 ; [+4]
      130 MOVE                             R32 R23
      131 GETIMPORT                        R31 K28 [table.insert]
      133 CALL                             R31 2 0
      134 FORGLOOP                         R26 2 ; [-23]
      136 GETUPVAL                         R26 2
      137 JUMPIF                           R26 ; [+29]
      138 LOADB                            R26 1
      139 SETUPVAL                         R26 2
      140 GETIMPORT                        R26 K45 [ipairs]
      142 MOVE                             R27 R23
      143 CALL                             R26 1 3
      144 FORGPREP_INEXT                   R26
      145 GETIMPORT                        R31 K47 [game]
      147 GETTABLEKS                       R31 R31 K12 ["CreatorId"]
      149 GETTABLEKS                       R32 R30 K29 ["Key"]
      151 JUMPIFNOTEQ                      R31 R32 ; [+13]
      153 GETIMPORT                        R31 K47 [game]
      155 GETTABLEKS                       R31 R31 K48 ["CreatorType"]
      157 GETIMPORT                        R32 K51 [Enum.CreatorType.Group]
      159 JUMPIFNOTEQ                      R31 R32 ; [+5]
      161 MOVE                             R31 R15
      162 GETTABLEKS                       R32 R30 K29 ["Key"]
      164 CALL                             R31 1 0
      165 FORGLOOP                         R26 2 [inext] ; [-21]
      167 NEWTABLE                         R26 0 0
      169 GETIMPORT                        R27 K45 [ipairs]
      171 MOVE                             R28 R23
      172 CALL                             R27 1 3
      173 FORGPREP_INEXT                   R27
      174 GETTABLEKS                       R34 R31 K25 ["Text"]
      176 FASTCALL2                        TABLE_INSERT R26 R34 ; [+4]
      178 MOVE                             R33 R26
      179 GETIMPORT                        R32 K28 [table.insert]
      181 CALL                             R32 2 0
      182 GETTABLEKS                       R32 R31 K29 ["Key"]
      184 JUMPIFNOTEQ                      R13 R32 ; [+2]
      186 MOVE                             R24 R30
      187 FORGLOOP                         R27 2 [inext] ; [-14]
      189 GETIMPORT                        R27 K54 [utf8.len]
      191 MOVE                             R28 R10
      192 CALL                             R27 1 1
      193 GETIMPORT                        R28 K54 [utf8.len]
      195 MOVE                             R29 R4
      196 CALL                             R28 1 1
      197 GETUPVAL                         R29 3
      198 GETTABLEKS                       R29 R29 K55 ["new"]
      200 CALL                             R29 0 1
      201 GETUPVAL                         R30 4
      202 GETUPVAL                         R33 5
      203 LOADK                            R34 K56 ["RequirementsLinkText"]
      204 NAMECALL                         R31 R3 K37 ["getText"]
      206 CALL                             R31 3 1
      207 LOADN                            R32 14
      208 LOADK                            R33 K57 ["SourceSans"]
      209 CALL                             R30 3 1
      210 DUPTABLE                         R31 K64 [{"Header", "Name", "Description", "Separator1", "Creator", "Separator2", "Devices", "Separator3", "EnableTeamCreate"}]
      211 GETUPVAL                         R32 6
      212 GETTABLEKS                       R32 R32 K65 ["createElement"]
      214 GETUPVAL                         R33 7
      215 DUPTABLE                         R34 K68 [{"Title", "LayoutOrder"}]
      216 LOADK                            R37 K69 ["MenuItem"]
      217 LOADK                            R38 K70 ["BasicInfo"]
      218 NAMECALL                         R35 R3 K37 ["getText"]
      220 CALL                             R35 3 1
      221 SETTABLEKS                       R35 R34 K66 ["Title"]
      223 NAMECALL                         R35 R29 K71 ["getNextOrder"]
      225 CALL                             R35 1 1
      226 SETTABLEKS                       R35 R34 K67 ["LayoutOrder"]
      228 CALL                             R32 2 1
      229 SETTABLEKS                       R32 R31 K58 ["Header"]
      231 GETUPVAL                         R32 6
      232 GETTABLEKS                       R32 R32 K65 ["createElement"]
      234 GETUPVAL                         R33 8
      235 DUPTABLE                         R34 K72 [{"LayoutOrder", "Title"}]
      236 NAMECALL                         R35 R29 K71 ["getNextOrder"]
      238 CALL                             R35 1 1
      239 SETTABLEKS                       R35 R34 K67 ["LayoutOrder"]
      241 LOADK                            R37 K73 ["PageTitle"]
      242 LOADK                            R38 K9 ["Name"]
      243 NAMECALL                         R35 R3 K37 ["getText"]
      245 CALL                             R35 3 1
      246 SETTABLEKS                       R35 R34 K66 ["Title"]
      248 DUPTABLE                         R35 K75 [{"TextBox"}]
      249 GETUPVAL                         R36 6
      250 GETTABLEKS                       R36 R36 K65 ["createElement"]
      252 GETUPVAL                         R37 9
      253 DUPTABLE                         R38 K80 [{["ErrorText"], ["MaxLength"] = 50, ["OnTextChanged"], ["Text"]}]
      254 MOVE                             R39 R12
      255 JUMPIFNOT                        R39 ; [+19]
      256 LOADK                            R41 K81 ["Error"]
      257 MOVE                             R42 R12
      258 NEWTABLE                         R43 0 2
      260 FASTCALL1                        TOSTRING R27 ; [+3]
      261 MOVE                             R45 R27
      262 GETIMPORT                        R44 K83 [tostring]
      264 CALL                             R44 1 1
      265 LOADN                            R46 50
      266 FASTCALL1                        TOSTRING R46 ; [+2]
      267 GETIMPORT                        R45 K83 [tostring]
      269 CALL                             R45 1 1
      270 SETLIST                          R43 R44 2 [1]
      272 NAMECALL                         R39 R3 K37 ["getText"]
      274 CALL                             R39 4 1
      275 SETTABLEKS                       R39 R38 K76 ["ErrorText"]
      277 SETTABLEKS                       R11 R38 K79 ["OnTextChanged"]
      279 SETTABLEKS                       R10 R38 K25 ["Text"]
      281 CALL                             R36 2 1
      282 SETTABLEKS                       R36 R35 K74 ["TextBox"]
      284 CALL                             R32 3 1
      285 SETTABLEKS                       R32 R31 K9 ["Name"]
      287 GETUPVAL                         R33 10
      288 CALL                             R33 0 1
      289 NOT                              R32 R33
      290 JUMPIFNOT                        R32 ; [+60]
      291 GETUPVAL                         R32 6
      292 GETTABLEKS                       R32 R32 K65 ["createElement"]
      294 GETUPVAL                         R33 8
      295 DUPTABLE                         R34 K72 [{"LayoutOrder", "Title"}]
      296 NAMECALL                         R35 R29 K71 ["getNextOrder"]
      298 CALL                             R35 1 1
      299 SETTABLEKS                       R35 R34 K67 ["LayoutOrder"]
      301 LOADK                            R37 K73 ["PageTitle"]
      302 LOADK                            R38 K3 ["Description"]
      303 NAMECALL                         R35 R3 K37 ["getText"]
      305 CALL                             R35 3 1
      306 SETTABLEKS                       R35 R34 K66 ["Title"]
      308 DUPTABLE                         R35 K75 [{"TextBox"}]
      309 GETUPVAL                         R36 6
      310 GETTABLEKS                       R36 R36 K65 ["createElement"]
      312 GETUPVAL                         R37 9
      313 DUPTABLE                         R38 K88 [{["ErrorText"], ["Height"], ["MaxLength"] = 1000, ["MultiLine"] = True, ["OnTextChanged"], ["Text"]}]
      314 MOVE                             R39 R6
      315 JUMPIFNOT                        R39 ; [+19]
      316 LOADK                            R41 K81 ["Error"]
      317 MOVE                             R42 R6
      318 NEWTABLE                         R43 0 2
      320 FASTCALL1                        TOSTRING R28 ; [+3]
      321 MOVE                             R45 R28
      322 GETIMPORT                        R44 K83 [tostring]
      324 CALL                             R44 1 1
      325 LOADN                            R46 1000
      326 FASTCALL1                        TOSTRING R46 ; [+2]
      327 GETIMPORT                        R45 K83 [tostring]
      329 CALL                             R45 1 1
      330 SETLIST                          R43 R44 2 [1]
      332 NAMECALL                         R39 R3 K37 ["getText"]
      334 CALL                             R39 4 1
      335 SETTABLEKS                       R39 R38 K76 ["ErrorText"]
      337 GETTABLEKS                       R39 R2 K89 ["descriptionBox"]
      339 GETTABLEKS                       R39 R39 K90 ["textBoxHeight"]
      341 SETTABLEKS                       R39 R38 K84 ["Height"]
      343 SETTABLEKS                       R5 R38 K79 ["OnTextChanged"]
      345 SETTABLEKS                       R4 R38 K25 ["Text"]
      347 CALL                             R36 2 1
      348 SETTABLEKS                       R36 R35 K74 ["TextBox"]
      350 CALL                             R32 3 1
      351 SETTABLEKS                       R32 R31 K3 ["Description"]
      353 GETUPVAL                         R32 6
      354 GETTABLEKS                       R32 R32 K65 ["createElement"]
      356 GETUPVAL                         R33 11
      357 DUPTABLE                         R34 K91 [{"LayoutOrder"}]
      358 NAMECALL                         R35 R29 K71 ["getNextOrder"]
      360 CALL                             R35 1 1
      361 SETTABLEKS                       R35 R34 K67 ["LayoutOrder"]
      363 CALL                             R32 2 1
      364 SETTABLEKS                       R32 R31 K59 ["Separator1"]
      366 GETUPVAL                         R33 12
      367 CALL                             R33 0 1
      368 NOT                              R32 R33
      369 JUMPIFNOT                        R32 ; [+41]
      370 GETUPVAL                         R32 6
      371 GETTABLEKS                       R32 R32 K65 ["createElement"]
      373 GETUPVAL                         R33 8
      374 DUPTABLE                         R34 K72 [{"LayoutOrder", "Title"}]
      375 NAMECALL                         R35 R29 K71 ["getNextOrder"]
      377 CALL                             R35 1 1
      378 SETTABLEKS                       R35 R34 K67 ["LayoutOrder"]
      380 LOADK                            R37 K73 ["PageTitle"]
      381 LOADK                            R38 K60 ["Creator"]
      382 NAMECALL                         R35 R3 K37 ["getText"]
      384 CALL                             R35 3 1
      385 SETTABLEKS                       R35 R34 K66 ["Title"]
      387 DUPTABLE                         R35 K93 [{"Selector"}]
      388 GETUPVAL                         R36 6
      389 GETTABLEKS                       R36 R36 K65 ["createElement"]
      391 GETUPVAL                         R37 13
      392 DUPTABLE                         R38 K98 [{"Items", "SelectedIndex", "OnItemActivated", "Width"}]
      393 SETTABLEKS                       R26 R38 K94 ["Items"]
      395 SETTABLEKS                       R24 R38 K95 ["SelectedIndex"]
      397 SETTABLEKS                       R25 R38 K96 ["OnItemActivated"]
      399 GETTABLEKS                       R39 R2 K99 ["selectInput"]
      401 GETTABLEKS                       R39 R39 K100 ["width"]
      403 GETTABLEKS                       R39 R39 K101 ["creator"]
      405 SETTABLEKS                       R39 R38 K97 ["Width"]
      407 CALL                             R36 2 1
      408 SETTABLEKS                       R36 R35 K92 ["Selector"]
      410 CALL                             R32 3 1
      411 SETTABLEKS                       R32 R31 K60 ["Creator"]
      413 GETUPVAL                         R33 12
      414 CALL                             R33 0 1
      415 NOT                              R32 R33
      416 JUMPIFNOT                        R32 ; [+11]
      417 GETUPVAL                         R32 6
      418 GETTABLEKS                       R32 R32 K65 ["createElement"]
      420 GETUPVAL                         R33 11
      421 DUPTABLE                         R34 K91 [{"LayoutOrder"}]
      422 NAMECALL                         R35 R29 K71 ["getNextOrder"]
      424 CALL                             R35 1 1
      425 SETTABLEKS                       R35 R34 K67 ["LayoutOrder"]
      427 CALL                             R32 2 1
      428 SETTABLEKS                       R32 R31 K61 ["Separator2"]
      430 GETUPVAL                         R33 14
      431 CALL                             R33 0 1
      432 NOT                              R32 R33
      433 JUMPIFNOT                        R32 ; [+19]
      434 GETUPVAL                         R32 6
      435 GETTABLEKS                       R32 R32 K65 ["createElement"]
      437 GETUPVAL                         R33 15
      438 DUPTABLE                         R34 K103 [{"LayoutOrder", "Devices", "DeviceSelected"}]
      439 NAMECALL                         R35 R29 K71 ["getNextOrder"]
      441 CALL                             R35 1 1
      442 SETTABLEKS                       R35 R34 K67 ["LayoutOrder"]
      444 SETTABLEKS                       R7 R34 K6 ["Devices"]
      446 NEWCLOSURE                       R35 P2
      447 CAPTURE                          UPVAL U0
      448 CAPTURE                          VAL R7
      449 CAPTURE                          VAL R8
      450 SETTABLEKS                       R35 R34 K102 ["DeviceSelected"]
      452 CALL                             R32 2 1
      453 SETTABLEKS                       R32 R31 K6 ["Devices"]
      455 GETUPVAL                         R33 14
      456 CALL                             R33 0 1
      457 NOT                              R32 R33
      458 JUMPIFNOT                        R32 ; [+11]
      459 GETUPVAL                         R32 6
      460 GETTABLEKS                       R32 R32 K65 ["createElement"]
      462 GETUPVAL                         R33 11
      463 DUPTABLE                         R34 K91 [{"LayoutOrder"}]
      464 NAMECALL                         R35 R29 K71 ["getNextOrder"]
      466 CALL                             R35 1 1
      467 SETTABLEKS                       R35 R34 K67 ["LayoutOrder"]
      469 CALL                             R32 2 1
      470 SETTABLEKS                       R32 R31 K62 ["Separator3"]
      472 GETUPVAL                         R32 6
      473 GETTABLEKS                       R32 R32 K65 ["createElement"]
      475 GETUPVAL                         R33 16
      476 DUPTABLE                         R34 K109 [{["Title"], ["LayoutOrder"], ["Disabled"] = False, ["Selected"], ["LinkProps"], ["OnClick"]}]
      477 LOADK                            R37 K110 ["TeamCreate"]
      478 LOADK                            R38 K66 ["Title"]
      479 NAMECALL                         R35 R3 K37 ["getText"]
      481 CALL                             R35 3 1
      482 SETTABLEKS                       R35 R34 K66 ["Title"]
      484 NAMECALL                         R35 R29 K71 ["getNextOrder"]
      486 CALL                             R35 1 1
      487 SETTABLEKS                       R35 R34 K67 ["LayoutOrder"]
      489 GETTABLEKS                       R35 R1 K111 ["TeamCreateEnabled"]
      491 SETTABLEKS                       R35 R34 K106 ["Selected"]
      493 DUPTABLE                         R35 K114 [{"Text", "LinkText", "OnLinkClicked"}]
      494 LOADK                            R38 K110 ["TeamCreate"]
      495 LOADK                            R39 K115 ["LinkDescription"]
      496 NAMECALL                         R36 R3 K37 ["getText"]
      498 CALL                             R36 3 1
      499 SETTABLEKS                       R36 R35 K25 ["Text"]
      501 LOADK                            R38 K110 ["TeamCreate"]
      502 LOADK                            R39 K112 ["LinkText"]
      503 NAMECALL                         R36 R3 K37 ["getText"]
      505 CALL                             R36 3 1
      506 SETTABLEKS                       R36 R35 K112 ["LinkText"]
      508 DUPCLOSURE                       R36 K116 [PROTO_3]
      509 CAPTURE                          UPVAL U17
      510 CAPTURE                          UPVAL U18
      511 SETTABLEKS                       R36 R35 K113 ["OnLinkClicked"]
      513 SETTABLEKS                       R35 R34 K107 ["LinkProps"]
      515 NEWCLOSURE                       R35 P4
      516 CAPTURE                          VAL R1
      517 SETTABLEKS                       R35 R34 K108 ["OnClick"]
      519 DUPTABLE                         R35 K118 [{"TeachingCallout"}]
      520 GETUPVAL                         R37 19
      521 JUMPIF                           R37 ; [+7]
      522 GETUPVAL                         R36 6
      523 GETTABLEKS                       R36 R36 K65 ["createElement"]
      525 GETUPVAL                         R37 20
      526 DUPTABLE                         R38 K123 [{["DefinitionId"] = "PublishPlaceAsTeamCreateToggleCallout", ["LocationId"] = "TeamCreateToggle"}]
      527 CALL                             R36 2 1
      528 JUMP                             ; [+1]
      529 LOADNIL                          R36
      530 SETTABLEKS                       R36 R35 K117 ["TeachingCallout"]
      532 CALL                             R32 3 1
      533 SETTABLEKS                       R32 R31 K63 ["EnableTeamCreate"]
      535 GETUPVAL                         R33 21
      536 GETTABLEKS                       R33 R33 K124 ["find"]
      538 MOVE                             R34 R20
      539 NEWCLOSURE                       R35 P5
      540 CAPTURE                          VAL R13
      541 CALL                             R33 2 1
      542 JUMPIFNOTEQKNIL                  R33 ; [+2]
      544 LOADB                            R32 0 +1
      545 LOADB                            R32 1
      546 LOADB                            R33 1
      547 JUMPIFEQKN                       R13 K30 [0] ; [+2]
      549 MOVE                             R33 R32
      550 GETUPVAL                         R34 6
      551 GETTABLEKS                       R34 R34 K65 ["createElement"]
      553 GETUPVAL                         R35 22
      554 DUPTABLE                         R36 K128 [{"DataSharingEnabled", "DataSharingDefault", "LayoutOrder", "isOwningCreator", "OnClick"}]
      555 GETTABLEKS                       R37 R1 K125 ["DataSharingEnabled"]
      557 SETTABLEKS                       R37 R36 K125 ["DataSharingEnabled"]
      559 GETTABLEKS                       R37 R1 K126 ["DataSharingDefault"]
      561 SETTABLEKS                       R37 R36 K126 ["DataSharingDefault"]
      563 NAMECALL                         R37 R29 K71 ["getNextOrder"]
      565 CALL                             R37 1 1
      566 SETTABLEKS                       R37 R36 K67 ["LayoutOrder"]
      568 SETTABLEKS                       R33 R36 K127 ["isOwningCreator"]
      570 NEWCLOSURE                       R37 P6
      571 CAPTURE                          VAL R1
      572 SETTABLEKS                       R37 R36 K108 ["OnClick"]
      574 CALL                             R34 2 1
      575 SETTABLEKS                       R34 R31 K129 ["DataSharing"]
      577 GETTABLEKS                       R34 R1 K130 ["IsPublish"]
      579 JUMPIFNOT                        R34 ; [+543]
      580 GETUPVAL                         R34 23
      581 CALL                             R34 0 1
      582 JUMPIFNOT                        R34 ; [+540]
      583 GETUPVAL                         R34 6
      584 GETTABLEKS                       R34 R34 K65 ["createElement"]
      586 GETUPVAL                         R35 11
      587 DUPTABLE                         R36 K91 [{"LayoutOrder"}]
      588 NAMECALL                         R37 R29 K71 ["getNextOrder"]
      590 CALL                             R37 1 1
      591 SETTABLEKS                       R37 R36 K67 ["LayoutOrder"]
      593 CALL                             R34 2 1
      594 SETTABLEKS                       R34 R31 K131 ["Separator5"]
      596 GETUPVAL                         R34 6
      597 GETTABLEKS                       R34 R34 K65 ["createElement"]
      599 GETUPVAL                         R35 24
      600 DUPTABLE                         R36 K137 [{"Title", "LayoutOrder", "MaxHeight", "Boxes", "Enabled", "EntryClicked", "Tooltip"}]
      601 GETUPVAL                         R39 5
      602 LOADK                            R40 K138 ["TitleOptInLocations"]
      603 NAMECALL                         R37 R3 K37 ["getText"]
      605 CALL                             R37 3 1
      606 SETTABLEKS                       R37 R36 K66 ["Title"]
      608 NAMECALL                         R37 R29 K71 ["getNextOrder"]
      610 CALL                             R37 1 1
      611 SETTABLEKS                       R37 R36 K67 ["LayoutOrder"]
      613 GETTABLEKS                       R37 R2 K139 ["optInLocations"]
      615 GETTABLEKS                       R37 R37 K140 ["height"]
      617 SETTABLEKS                       R37 R36 K132 ["MaxHeight"]
      619 NEWTABLE                         R37 0 1
      621 DUPTABLE                         R38 K143 [{"Id", "Title", "Selected", "LinkTextFrame"}]
      622 GETUPVAL                         R39 25
      623 SETTABLEKS                       R39 R38 K141 ["Id"]
      625 GETUPVAL                         R41 5
      626 GETUPVAL                         R42 25
      627 NAMECALL                         R39 R3 K37 ["getText"]
      629 CALL                             R39 3 1
      630 SETTABLEKS                       R39 R38 K66 ["Title"]
      632 JUMPIFNOT                        R16 ; [+3]
      633 GETTABLEKS                       R39 R16 K144 ["China"]
      635 JUMP                             ; [+1]
      636 LOADB                            R39 0
      637 SETTABLEKS                       R39 R38 K106 ["Selected"]
      639 GETUPVAL                         R39 6
      640 GETTABLEKS                       R39 R39 K65 ["createElement"]
      642 LOADK                            R40 K145 ["Frame"]
      643 DUPTABLE                         R41 K150 [{["BackgroundTransparency"] = 1, ["Size"], ["Position"]}]
      644 GETIMPORT                        R42 K153 [UDim2.fromOffset]
      646 GETTABLEKS                       R43 R2 K154 ["requirementsLink"]
      648 GETTABLEKS                       R43 R43 K155 ["length"]
      650 GETTABLEKS                       R44 R2 K154 ["requirementsLink"]
      652 GETTABLEKS                       R44 R44 K140 ["height"]
      654 CALL                             R42 2 1
      655 SETTABLEKS                       R42 R41 K148 ["Size"]
      657 GETIMPORT                        R42 K153 [UDim2.fromOffset]
      659 LOADN                            R43 0
      660 GETTABLEKS                       R44 R2 K154 ["requirementsLink"]
      662 GETTABLEKS                       R44 R44 K156 ["paddingY"]
      664 CALL                             R42 2 1
      665 SETTABLEKS                       R42 R41 K149 ["Position"]
      667 DUPTABLE                         R42 K158 [{"LinkTextLabel", "LinkText"}]
      668 GETUPVAL                         R43 6
      669 GETTABLEKS                       R43 R43 K65 ["createElement"]
      671 GETUPVAL                         R44 26
      672 DUPTABLE                         R45 K163 [{["Position"], ["Size"], ["Style"] = "Body", ["Text"], ["TextXAlignment"], ["TextYAlignment"]}]
      673 GETIMPORT                        R46 K153 [UDim2.fromOffset]
      675 GETTABLEKS                       R47 R30 K164 ["X"]
      677 LOADN                            R48 0
      678 CALL                             R46 2 1
      679 SETTABLEKS                       R46 R45 K149 ["Position"]
      681 GETIMPORT                        R46 K165 [UDim2.new]
      683 LOADN                            R47 1
      684 GETTABLEKS                       R49 R30 K164 ["X"]
      686 MINUS                            R48 R49
      687 LOADN                            R49 1
      688 LOADN                            R50 0
      689 CALL                             R46 4 1
      690 SETTABLEKS                       R46 R45 K148 ["Size"]
      692 GETUPVAL                         R48 5
      693 LOADK                            R49 K166 ["ChinaRequirements"]
      694 NAMECALL                         R46 R3 K37 ["getText"]
      696 CALL                             R46 3 1
      697 SETTABLEKS                       R46 R45 K25 ["Text"]
      699 GETIMPORT                        R46 K168 [Enum.TextXAlignment.Left]
      701 SETTABLEKS                       R46 R45 K161 ["TextXAlignment"]
      703 GETIMPORT                        R46 K170 [Enum.TextYAlignment.Top]
      705 SETTABLEKS                       R46 R45 K162 ["TextYAlignment"]
      707 CALL                             R43 2 1
      708 SETTABLEKS                       R43 R42 K157 ["LinkTextLabel"]
      710 GETUPVAL                         R43 6
      711 GETTABLEKS                       R43 R43 K65 ["createElement"]
      713 GETUPVAL                         R44 27
      714 DUPTABLE                         R45 K171 [{["OnClick"], ["Size"], ["Style"] = "Body", ["Text"]}]
      715 DUPCLOSURE                       R46 K172 [PROTO_7]
      716 CAPTURE                          UPVAL U28
      717 CAPTURE                          UPVAL U25
      718 CAPTURE                          UPVAL U17
      719 SETTABLEKS                       R46 R45 K108 ["OnClick"]
      721 GETIMPORT                        R46 K153 [UDim2.fromOffset]
      723 GETTABLEKS                       R47 R30 K164 ["X"]
      725 GETTABLEKS                       R48 R30 K173 ["Y"]
      727 CALL                             R46 2 1
      728 SETTABLEKS                       R46 R45 K148 ["Size"]
      730 GETUPVAL                         R48 5
      731 LOADK                            R49 K56 ["RequirementsLinkText"]
      732 NAMECALL                         R46 R3 K37 ["getText"]
      734 CALL                             R46 3 1
      735 SETTABLEKS                       R46 R45 K25 ["Text"]
      737 CALL                             R43 2 1
      738 SETTABLEKS                       R43 R42 K112 ["LinkText"]
      740 CALL                             R39 3 1
      741 SETTABLEKS                       R39 R38 K142 ["LinkTextFrame"]
      743 SETLIST                          R37 R38 1 [1]
      745 SETTABLEKS                       R37 R36 K133 ["Boxes"]
      747 JUMPIFNOTEQKNIL                  R16 ; [+2]
      749 LOADB                            R37 0 +1
      750 LOADB                            R37 1
      751 SETTABLEKS                       R37 R36 K134 ["Enabled"]
      753 NEWCLOSURE                       R37 P8
      754 CAPTURE                          VAL R18
      755 CAPTURE                          VAL R0
      756 CAPTURE                          UPVAL U0
      757 CAPTURE                          VAL R16
      758 CAPTURE                          UPVAL U5
      759 CAPTURE                          UPVAL U29
      760 CAPTURE                          UPVAL U30
      761 CAPTURE                          UPVAL U31
      762 CAPTURE                          UPVAL U32
      763 CAPTURE                          UPVAL U33
      764 CAPTURE                          VAL R17
      765 SETTABLEKS                       R37 R36 K135 ["EntryClicked"]
      767 GETUPVAL                         R37 6
      768 GETTABLEKS                       R37 R37 K65 ["createElement"]
      770 GETUPVAL                         R38 34
      771 DUPTABLE                         R39 K176 [{["Size"], ["Position"], ["Style"] = "TooltipStyle", ["StyleModifier"]}]
      772 GETIMPORT                        R40 K153 [UDim2.fromOffset]
      774 GETTABLEKS                       R41 R2 K177 ["tooltipIcon"]
      776 GETTABLEKS                       R41 R41 K178 ["size"]
      778 GETTABLEKS                       R42 R2 K177 ["tooltipIcon"]
      780 GETTABLEKS                       R42 R42 K178 ["size"]
      782 CALL                             R40 2 1
      783 SETTABLEKS                       R40 R39 K148 ["Size"]
      785 GETIMPORT                        R40 K153 [UDim2.fromOffset]
      787 LOADN                            R41 0
      788 GETTABLEKS                       R42 R2 K177 ["tooltipIcon"]
      790 GETTABLEKS                       R42 R42 K156 ["paddingY"]
      792 CALL                             R40 2 1
      793 SETTABLEKS                       R40 R39 K149 ["Position"]
      795 GETTABLEKS                       R40 R0 K179 ["state"]
      797 GETTABLEKS                       R40 R40 K175 ["StyleModifier"]
      799 SETTABLEKS                       R40 R39 K175 ["StyleModifier"]
      801 NEWTABLE                         R40 0 2
      803 GETUPVAL                         R41 6
      804 GETTABLEKS                       R41 R41 K65 ["createElement"]
      806 GETUPVAL                         R42 35
      807 DUPTABLE                         R43 K180 [{"Text"}]
      808 GETUPVAL                         R46 5
      809 LOADK                            R47 K136 ["Tooltip"]
      810 NAMECALL                         R44 R3 K37 ["getText"]
      812 CALL                             R44 3 1
      813 SETTABLEKS                       R44 R43 K25 ["Text"]
      815 CALL                             R41 2 1
      816 GETUPVAL                         R42 6
      817 GETTABLEKS                       R42 R42 K65 ["createElement"]
      819 GETUPVAL                         R43 36
      820 DUPTABLE                         R44 K185 [{["Cursor"] = "PointingHand", ["MouseEnter"], ["MouseLeave"]}]
      821 GETTABLEKS                       R45 R0 K186 ["onMouseEnter"]
      823 SETTABLEKS                       R45 R44 K183 ["MouseEnter"]
      825 GETTABLEKS                       R45 R0 K187 ["onMouseLeave"]
      827 SETTABLEKS                       R45 R44 K184 ["MouseLeave"]
      829 CALL                             R42 2 -1
      830 SETLIST                          R40 R41 -1 [1]
      832 CALL                             R37 3 1
      833 SETTABLEKS                       R37 R36 K136 ["Tooltip"]
      835 CALL                             R34 2 1
      836 SETTABLEKS                       R34 R31 K15 ["OptInLocations"]
      838 GETUPVAL                         R34 37
      839 JUMPIFNOT                        R34 ; [+95]
      840 NEWCLOSURE                       R34 P9
      841 CAPTURE                          VAL R0
      842 CAPTURE                          UPVAL U38
      843 CAPTURE                          UPVAL U30
      844 CAPTURE                          UPVAL U31
      845 CAPTURE                          UPVAL U32
      846 CAPTURE                          UPVAL U39
      847 GETIMPORT                        R35 K190 [string.gsub]
      849 LOADK                            R38 K191 ["General"]
      850 LOADK                            R39 K192 ["TermsDialogBody"]
      851 NAMECALL                         R36 R3 K37 ["getText"]
      853 CALL                             R36 3 1
      854 LOADK                            R37 K193 ["%s*%[link%]"]
      855 LOADK                            R38 K194 [""]
      856 CALL                             R35 3 1
      857 GETTABLEKS                       R37 R0 K179 ["state"]
      859 GETTABLEKS                       R37 R37 K195 ["showDialog"]
      861 JUMPIFNOT                        R37 ; [+69]
      862 GETUPVAL                         R36 6
      863 GETTABLEKS                       R36 R36 K65 ["createElement"]
      865 GETUPVAL                         R37 40
      866 DUPTABLE                         R38 K205 [{["uri"], ["title"] = , ["windowTitle"], ["description"], ["link"], ["confirmText"], ["width"], ["onConfirm"], ["onClose"]}]
      867 GETUPVAL                         R39 41
      868 GETTABLEKS                       R39 R39 K206 ["join"]
      870 GETTABLEKS                       R40 R1 K207 ["Plugin"]
      872 NAMECALL                         R40 R40 K208 ["get"]
      874 CALL                             R40 1 1
      875 NAMECALL                         R40 R40 K209 ["GetUri"]
      877 CALL                             R40 1 1
      878 DUPTABLE                         R41 K214 [{["Category"] = "Widget", ["ItemId"] = "Dialog/TermsOfUse"}]
      879 CALL                             R39 2 1
      880 SETTABLEKS                       R39 R38 K196 ["uri"]
      882 LOADK                            R41 K191 ["General"]
      883 LOADK                            R42 K215 ["TermsDialogHeader"]
      884 NAMECALL                         R39 R3 K37 ["getText"]
      886 CALL                             R39 3 1
      887 SETTABLEKS                       R39 R38 K199 ["windowTitle"]
      889 SETTABLEKS                       R35 R38 K200 ["description"]
      891 DUPTABLE                         R39 K218 [{"text", "url"}]
      892 LOADK                            R42 K191 ["General"]
      893 LOADK                            R43 K219 ["TermsDialogBodyLink"]
      894 NAMECALL                         R40 R3 K37 ["getText"]
      896 CALL                             R40 3 1
      897 SETTABLEKS                       R40 R39 K216 ["text"]
      899 GETUPVAL                         R40 42
      900 LOADK                            R41 K144 ["China"]
      901 CALL                             R40 1 1
      902 SETTABLEKS                       R40 R39 K217 ["url"]
      904 SETTABLEKS                       R39 R38 K201 ["link"]
      906 LOADK                            R41 K191 ["General"]
      907 LOADK                            R42 K220 ["ReplyOK"]
      908 NAMECALL                         R39 R3 K37 ["getText"]
      910 CALL                             R39 3 1
      911 SETTABLEKS                       R39 R38 K202 ["confirmText"]
      913 GETTABLEKS                       R39 R2 K221 ["dialog"]
      915 GETTABLEKS                       R39 R39 K222 ["minSize"]
      917 GETTABLEKS                       R39 R39 K100 ["width"]
      919 SETTABLEKS                       R39 R38 K100 ["width"]
      921 NEWCLOSURE                       R39 P10
      922 CAPTURE                          VAL R34
      923 SETTABLEKS                       R39 R38 K203 ["onConfirm"]
      925 NEWCLOSURE                       R39 P11
      926 CAPTURE                          VAL R34
      927 SETTABLEKS                       R39 R38 K204 ["onClose"]
      929 CALL                             R36 2 1
      930 JUMP                             ; [+1]
      931 LOADNIL                          R36
      932 SETTABLEKS                       R36 R31 K223 ["Dialog"]
      934 RETURN                           R31 1
      935 GETUPVAL                         R34 6
      936 GETTABLEKS                       R34 R34 K65 ["createElement"]
      938 GETUPVAL                         R35 43
      939 DUPTABLE                         R36 K230 [{["Enabled"], ["Modal"] = True, ["Title"] = "", ["MinContentSize"], ["Buttons"], ["OnButtonPressed"], ["OnClose"], ["ButtonHorizontalAlignment"]}]
      940 GETTABLEKS                       R37 R0 K179 ["state"]
      942 GETTABLEKS                       R37 R37 K195 ["showDialog"]
      944 SETTABLEKS                       R37 R36 K134 ["Enabled"]
      946 GETIMPORT                        R37 K232 [Vector2.new]
      948 GETTABLEKS                       R38 R2 K221 ["dialog"]
      950 GETTABLEKS                       R38 R38 K222 ["minSize"]
      952 GETTABLEKS                       R38 R38 K100 ["width"]
      954 GETTABLEKS                       R39 R2 K221 ["dialog"]
      956 GETTABLEKS                       R39 R39 K222 ["minSize"]
      958 GETTABLEKS                       R39 R39 K140 ["height"]
      960 CALL                             R37 2 1
      961 SETTABLEKS                       R37 R36 K225 ["MinContentSize"]
      963 NEWTABLE                         R37 0 1
      965 DUPTABLE                         R38 K234 [{["Key"] = "OK", ["Text"]}]
      966 LOADK                            R41 K191 ["General"]
      967 LOADK                            R42 K220 ["ReplyOK"]
      968 NAMECALL                         R39 R3 K37 ["getText"]
      970 CALL                             R39 3 1
      971 SETTABLEKS                       R39 R38 K25 ["Text"]
      973 SETLIST                          R37 R38 1 [1]
      975 SETTABLEKS                       R37 R36 K226 ["Buttons"]
      977 NEWCLOSURE                       R37 P12
      978 CAPTURE                          VAL R0
      979 CAPTURE                          UPVAL U38
      980 CAPTURE                          UPVAL U30
      981 CAPTURE                          UPVAL U31
      982 CAPTURE                          UPVAL U32
      983 CAPTURE                          UPVAL U39
      984 SETTABLEKS                       R37 R36 K227 ["OnButtonPressed"]
      986 NEWCLOSURE                       R37 P13
      987 CAPTURE                          VAL R0
      988 CAPTURE                          UPVAL U38
      989 CAPTURE                          UPVAL U30
      990 CAPTURE                          UPVAL U31
      991 CAPTURE                          UPVAL U32
      992 CAPTURE                          UPVAL U39
      993 SETTABLEKS                       R37 R36 K228 ["OnClose"]
      995 GETIMPORT                        R37 K237 [Enum.HorizontalAlignment.Center]
      997 SETTABLEKS                       R37 R36 K229 ["ButtonHorizontalAlignment"]
      999 DUPTABLE                         R37 K239 [{"Layout", "Header", "Body"}]
     1000 GETUPVAL                         R38 6
     1001 GETTABLEKS                       R38 R38 K65 ["createElement"]
     1003 LOADK                            R39 K240 ["UIListLayout"]
     1004 DUPTABLE                         R40 K244 [{"FillDirection", "VerticalAlignment", "HorizontalAlignment", "SortOrder"}]
     1005 GETIMPORT                        R41 K246 [Enum.FillDirection.Vertical]
     1007 SETTABLEKS                       R41 R40 K241 ["FillDirection"]
     1009 GETIMPORT                        R41 K247 [Enum.VerticalAlignment.Center]
     1011 SETTABLEKS                       R41 R40 K242 ["VerticalAlignment"]
     1013 GETIMPORT                        R41 K237 [Enum.HorizontalAlignment.Center]
     1015 SETTABLEKS                       R41 R40 K235 ["HorizontalAlignment"]
     1017 GETIMPORT                        R41 K248 [Enum.SortOrder.LayoutOrder]
     1019 SETTABLEKS                       R41 R40 K243 ["SortOrder"]
     1021 CALL                             R38 2 1
     1022 SETTABLEKS                       R38 R37 K238 ["Layout"]
     1024 GETUPVAL                         R38 6
     1025 GETTABLEKS                       R38 R38 K65 ["createElement"]
     1027 LOADK                            R39 K249 ["TextLabel"]
     1028 GETUPVAL                         R40 0
     1029 GETTABLEKS                       R40 R40 K250 ["Dictionary"]
     1031 GETTABLEKS                       R40 R40 K206 ["join"]
     1033 GETTABLEKS                       R41 R2 K251 ["fontStyle"]
     1035 GETTABLEKS                       R41 R41 K66 ["Title"]
     1037 DUPTABLE                         R42 K254 [{["Position"], ["AnchorPoint"], ["Size"], ["BackgroundTransparency"] = 1, ["Text"], ["TextWrapped"] = True}]
     1038 GETIMPORT                        R43 K165 [UDim2.new]
     1040 LOADK                            R44 K255 [0.5]
     1041 LOADN                            R45 0
     1042 LOADN                            R46 0
     1043 LOADN                            R47 45
     1044 CALL                             R43 4 1
     1045 SETTABLEKS                       R43 R42 K149 ["Position"]
     1047 GETIMPORT                        R43 K232 [Vector2.new]
     1049 LOADK                            R44 K255 [0.5]
     1050 LOADK                            R45 K255 [0.5]
     1051 CALL                             R43 2 1
     1052 SETTABLEKS                       R43 R42 K252 ["AnchorPoint"]
     1054 GETIMPORT                        R43 K165 [UDim2.new]
     1056 LOADN                            R44 1
     1057 LOADN                            R45 0
     1058 LOADN                            R46 0
     1059 LOADN                            R47 60
     1060 CALL                             R43 4 1
     1061 SETTABLEKS                       R43 R42 K148 ["Size"]
     1063 LOADK                            R45 K191 ["General"]
     1064 LOADK                            R46 K215 ["TermsDialogHeader"]
     1065 NAMECALL                         R43 R3 K37 ["getText"]
     1067 CALL                             R43 3 1
     1068 SETTABLEKS                       R43 R42 K25 ["Text"]
     1070 CALL                             R40 2 -1
     1071 CALL                             R38 -1 1
     1072 SETTABLEKS                       R38 R37 K58 ["Header"]
     1074 GETUPVAL                         R38 6
     1075 GETTABLEKS                       R38 R38 K65 ["createElement"]
     1077 GETUPVAL                         R39 44
     1078 DUPTABLE                         R40 K260 [{["OnLinkClicked"], ["Text"], ["LinkText"], ["LinkPlaceholder"] = "[link]", ["MaxWidth"], ["TextProps"]}]
     1079 DUPCLOSURE                       R41 K261 [PROTO_14]
     1080 CAPTURE                          UPVAL U42
     1081 CAPTURE                          UPVAL U17
     1082 SETTABLEKS                       R41 R40 K113 ["OnLinkClicked"]
     1084 LOADK                            R43 K191 ["General"]
     1085 LOADK                            R44 K192 ["TermsDialogBody"]
     1086 NAMECALL                         R41 R3 K37 ["getText"]
     1088 CALL                             R41 3 1
     1089 SETTABLEKS                       R41 R40 K25 ["Text"]
     1091 LOADK                            R43 K191 ["General"]
     1092 LOADK                            R44 K219 ["TermsDialogBodyLink"]
     1093 NAMECALL                         R41 R3 K37 ["getText"]
     1095 CALL                             R41 3 1
     1096 SETTABLEKS                       R41 R40 K112 ["LinkText"]
     1098 GETTABLEKS                       R41 R2 K262 ["textWithInlineLink"]
     1100 GETTABLEKS                       R41 R41 K263 ["maxWidth"]
     1102 SETTABLEKS                       R41 R40 K258 ["MaxWidth"]
     1104 GETUPVAL                         R41 0
     1105 GETTABLEKS                       R41 R41 K250 ["Dictionary"]
     1107 GETTABLEKS                       R41 R41 K206 ["join"]
     1109 GETTABLEKS                       R42 R2 K251 ["fontStyle"]
     1111 GETTABLEKS                       R42 R42 K264 ["Normal"]
     1113 DUPTABLE                         R43 K265 [{["BackgroundTransparency"] = 1}]
     1114 CALL                             R41 2 1
     1115 SETTABLEKS                       R41 R40 K259 ["TextProps"]
     1117 CALL                             R38 2 1
     1118 SETTABLEKS                       R38 R37 K160 ["Body"]
     1120 CALL                             R34 3 1
     1121 SETTABLEKS                       R34 R31 K223 ["Dialog"]
     1123 RETURN                           R31 1

PROTO_16:
        0 GETTABLEKS                       R2 R1 K0 ["NewGameSettings"]
        2 GETTABLEKS                       R2 R2 K1 ["errors"]
        4 GETTABLEKS                       R3 R1 K2 ["GroupsHavePermission"]
        6 GETTABLEKS                       R3 R3 K3 ["groupInfo"]
        8 GETTABLEKS                       R4 R1 K4 ["SelectedGroup"]
       10 GETTABLEKS                       R4 R4 K5 ["selectedGroup"]
       12 MOVE                             R5 R0
       13 LOADK                            R6 K6 ["dataSharingDefault"]
       14 CALL                             R5 1 1
       15 MOVE                             R6 R0
       16 LOADK                            R7 K7 ["dataSharingEnabled"]
       17 CALL                             R6 1 1
       18 GETTABLEKS                       R7 R3 K8 ["ownedGroups"]
       20 DUPTABLE                         R8 K28 [{"NameError", "DescriptionError", "IsCurrentlyActive", "Groups", "SelectedGroup", "OwnedGroups", "Name", "Description", "Genre", "Devices", "RootPlaceId", "IsActive", "IsFriendsOnly", "Audiences", "CreatorId", "OptInLocations", "PlayerAcceptance", "TeamCreateEnabled", "DataSharingDefault", "DataSharingEnabled"}]
       21 GETTABLEKS                       R9 R2 K29 ["name"]
       23 SETTABLEKS                       R9 R8 K9 ["NameError"]
       25 GETTABLEKS                       R9 R2 K30 ["description"]
       27 SETTABLEKS                       R9 R8 K10 ["DescriptionError"]
       29 GETUPVAL                         R10 0
       30 CALL                             R10 0 1
       31 JUMPIFNOT                        R10 ; [+10]
       32 GETUPVAL                         R10 1
       33 GETTABLEKS                       R11 R1 K0 ["NewGameSettings"]
       35 GETTABLEKS                       R11 R11 K31 ["current"]
       37 GETTABLEKS                       R11 R11 K32 ["audiences"]
       39 CALL                             R10 1 1
       40 NOT                              R9 R10
       41 JUMP                             ; [+6]
       42 GETTABLEKS                       R9 R1 K0 ["NewGameSettings"]
       44 GETTABLEKS                       R9 R9 K31 ["current"]
       46 GETTABLEKS                       R9 R9 K33 ["isActive"]
       48 SETTABLEKS                       R9 R8 K11 ["IsCurrentlyActive"]
       50 GETTABLEKS                       R9 R3 K34 ["groups"]
       52 SETTABLEKS                       R9 R8 K12 ["Groups"]
       54 SETTABLEKS                       R4 R8 K4 ["SelectedGroup"]
       56 SETTABLEKS                       R7 R8 K13 ["OwnedGroups"]
       58 MOVE                             R9 R0
       59 LOADK                            R10 K29 ["name"]
       60 CALL                             R9 1 1
       61 SETTABLEKS                       R9 R8 K14 ["Name"]
       63 MOVE                             R9 R0
       64 LOADK                            R10 K30 ["description"]
       65 CALL                             R9 1 1
       66 SETTABLEKS                       R9 R8 K15 ["Description"]
       68 MOVE                             R9 R0
       69 LOADK                            R10 K35 ["genre"]
       70 CALL                             R9 1 1
       71 SETTABLEKS                       R9 R8 K16 ["Genre"]
       73 MOVE                             R9 R0
       74 LOADK                            R10 K36 ["playableDevices"]
       75 CALL                             R9 1 1
       76 JUMPIF                           R9 ; [+2]
       77 NEWTABLE                         R9 0 0
       79 SETTABLEKS                       R9 R8 K17 ["Devices"]
       81 MOVE                             R9 R0
       82 LOADK                            R10 K37 ["rootPlaceId"]
       83 CALL                             R9 1 1
       84 SETTABLEKS                       R9 R8 K18 ["RootPlaceId"]
       86 GETUPVAL                         R10 0
       87 CALL                             R10 0 1
       88 JUMPIFNOT                        R10 ; [+2]
       89 LOADNIL                          R9
       90 JUMP                             ; [+3]
       91 MOVE                             R9 R0
       92 LOADK                            R10 K33 ["isActive"]
       93 CALL                             R9 1 1
       94 SETTABLEKS                       R9 R8 K19 ["IsActive"]
       96 GETUPVAL                         R10 0
       97 CALL                             R10 0 1
       98 JUMPIFNOT                        R10 ; [+2]
       99 LOADNIL                          R9
      100 JUMP                             ; [+3]
      101 MOVE                             R9 R0
      102 LOADK                            R10 K38 ["isFriendsOnly"]
      103 CALL                             R9 1 1
      104 SETTABLEKS                       R9 R8 K20 ["IsFriendsOnly"]
      106 GETUPVAL                         R10 0
      107 CALL                             R10 0 1
      108 JUMPIFNOT                        R10 ; [+4]
      109 MOVE                             R9 R0
      110 LOADK                            R10 K32 ["audiences"]
      111 CALL                             R9 1 1
      112 JUMP                             ; [+1]
      113 LOADNIL                          R9
      114 SETTABLEKS                       R9 R8 K21 ["Audiences"]
      116 MOVE                             R9 R0
      117 LOADK                            R10 K39 ["creatorId"]
      118 CALL                             R9 1 1
      119 SETTABLEKS                       R9 R8 K22 ["CreatorId"]
      121 GETUPVAL                         R10 2
      122 CALL                             R10 0 1
      123 JUMPIFNOT                        R10 ; [+4]
      124 MOVE                             R9 R0
      125 GETUPVAL                         R10 3
      126 CALL                             R9 1 1
      127 JUMPIF                           R9 ; [+2]
      128 NEWTABLE                         R9 0 0
      130 SETTABLEKS                       R9 R8 K23 ["OptInLocations"]
      132 GETTABLEKS                       R9 R1 K40 ["Policy"]
      134 GETTABLEKS                       R9 R9 K24 ["PlayerAcceptance"]
      136 SETTABLEKS                       R9 R8 K24 ["PlayerAcceptance"]
      138 MOVE                             R9 R0
      139 LOADK                            R10 K41 ["teamCreateEnabled"]
      140 CALL                             R9 1 1
      141 SETTABLEKS                       R9 R8 K25 ["TeamCreateEnabled"]
      143 SETTABLEKS                       R5 R8 K26 ["DataSharingDefault"]
      145 SETTABLEKS                       R6 R8 K27 ["DataSharingEnabled"]
      147 RETURN                           R8 1

PROTO_17:
        0 GETIMPORT                        R1 K2 [utf8.len]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 JUMPIFNOTEQKNIL                  R1 ; [+7]
        6 GETUPVAL                         R2 0
        7 GETUPVAL                         R3 1
        8 DUPTABLE                         R4 K5 [{["name"] = "NameInvalidString"}]
        9 CALL                             R3 1 -1
       10 CALL                             R2 -1 0
       11 RETURN                           R0 0
       12 GETUPVAL                         R2 0
       13 GETUPVAL                         R3 2
       14 LOADK                            R4 K3 ["name"]
       15 MOVE                             R5 R0
       16 CALL                             R3 2 -1
       17 CALL                             R2 -1 0
       18 GETIMPORT                        R2 K8 [string.gsub]
       20 MOVE                             R3 R0
       21 LOADK                            R4 K9 [" "]
       22 LOADK                            R5 K10 [""]
       23 CALL                             R2 3 2
       24 JUMPIFEQKN                       R1 K11 [0] ; [+8]
       26 FASTCALL1                        STRING_LEN R2 ; [+3]
       27 MOVE                             R5 R2
       28 GETIMPORT                        R4 K12 [string.len]
       30 CALL                             R4 1 1
       31 JUMPIFNOTEQKN                    R4 K11 [0] ; [+7]
       33 GETUPVAL                         R4 0
       34 GETUPVAL                         R5 1
       35 DUPTABLE                         R6 K14 [{["name"] = "NameEmpty"}]
       36 CALL                             R5 1 -1
       37 CALL                             R4 -1 0
       38 RETURN                           R0 0
       39 LOADN                            R4 50
       40 JUMPIFNOTLT                      R4 R1 ; [+6]
       42 GETUPVAL                         R4 0
       43 GETUPVAL                         R5 1
       44 DUPTABLE                         R6 K16 [{["name"] = "NameTooLong"}]
       45 CALL                             R5 1 -1
       46 CALL                             R4 -1 0
       47 RETURN                           R0 0

PROTO_18:
        0 GETIMPORT                        R1 K2 [utf8.len]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 JUMPIFNOTEQKNIL                  R1 ; [+7]
        6 GETUPVAL                         R2 0
        7 GETUPVAL                         R3 1
        8 DUPTABLE                         R4 K5 [{["description"] = "DescriptionInvalidString"}]
        9 CALL                             R3 1 -1
       10 CALL                             R2 -1 0
       11 RETURN                           R0 0
       12 GETUPVAL                         R2 0
       13 GETUPVAL                         R3 2
       14 LOADK                            R4 K3 ["description"]
       15 MOVE                             R5 R0
       16 CALL                             R3 2 -1
       17 CALL                             R2 -1 0
       18 LOADN                            R2 1000
       19 JUMPIFNOTLT                      R2 R1 ; [+6]
       21 GETUPVAL                         R2 0
       22 GETUPVAL                         R3 1
       23 DUPTABLE                         R4 K7 [{["description"] = "DescriptionTooLong"}]
       24 CALL                             R3 1 -1
       25 CALL                             R2 -1 0
       26 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 LOADK                            R3 K0 ["playableDevices"]
        3 MOVE                             R4 R0
        4 CALL                             R2 2 -1
        5 CALL                             R1 -1 0
        6 GETIMPORT                        R1 K2 [pairs]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 3
       10 FORGPREP_NEXT                    R1
       11 JUMPIFNOT                        R5 ; [+1]
       12 RETURN                           R0 0
       13 FORGLOOP                         R1 2 ; [-3]
       15 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+6]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 GETUPVAL                         R3 3
        6 MOVE                             R4 R0
        7 CALL                             R2 2 -1
        8 CALL                             R1 -1 0
        9 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R1 1
        5 GETUPVAL                         R2 2
        6 MOVE                             R3 R0
        7 CALL                             R2 1 -1
        8 CALL                             R1 -1 0
        9 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 LOADK                            R3 K0 ["teamCreateEnabled"]
        3 MOVE                             R4 R0
        4 CALL                             R2 2 -1
        5 CALL                             R1 -1 0
        6 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 LOADK                            R3 K0 ["dataSharingEnabled"]
        3 MOVE                             R4 R0
        4 CALL                             R2 2 -1
        5 CALL                             R1 -1 0
        6 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_25:
        0 DUPTABLE                         R2 K13 [{"CreatorChanged", "GenreChanged", "NameChanged", "DescriptionChanged", "DevicesChanged", "OptInLocationsChanged", "IsFriendsOnlyChanged", "IsActiveChanged", "AudiencesChanged", "GetPlayerAcceptances", "TeamCreateEnabledChanged", "DataSharingEnabledChanged", "DispatchSetSelectedGroup"}]
        1 MOVE                             R3 R0
        2 LOADK                            R4 K14 ["creatorId"]
        3 CALL                             R3 1 1
        4 SETTABLEKS                       R3 R2 K0 ["CreatorChanged"]
        6 MOVE                             R3 R0
        7 LOADK                            R4 K15 ["genre"]
        8 CALL                             R3 1 1
        9 SETTABLEKS                       R3 R2 K1 ["GenreChanged"]
       11 NEWCLOSURE                       R3 P0
       12 CAPTURE                          VAL R1
       13 CAPTURE                          UPVAL U0
       14 CAPTURE                          UPVAL U1
       15 SETTABLEKS                       R3 R2 K2 ["NameChanged"]
       17 NEWCLOSURE                       R3 P1
       18 CAPTURE                          VAL R1
       19 CAPTURE                          UPVAL U0
       20 CAPTURE                          UPVAL U1
       21 SETTABLEKS                       R3 R2 K3 ["DescriptionChanged"]
       23 NEWCLOSURE                       R3 P2
       24 CAPTURE                          VAL R1
       25 CAPTURE                          UPVAL U1
       26 SETTABLEKS                       R3 R2 K4 ["DevicesChanged"]
       28 NEWCLOSURE                       R3 P3
       29 CAPTURE                          UPVAL U2
       30 CAPTURE                          VAL R1
       31 CAPTURE                          UPVAL U1
       32 CAPTURE                          UPVAL U3
       33 SETTABLEKS                       R3 R2 K5 ["OptInLocationsChanged"]
       35 GETUPVAL                         R4 4
       36 CALL                             R4 0 1
       37 JUMPIFNOT                        R4 ; [+2]
       38 LOADNIL                          R3
       39 JUMP                             ; [+3]
       40 MOVE                             R3 R0
       41 LOADK                            R4 K16 ["isFriendsOnly"]
       42 CALL                             R3 1 1
       43 SETTABLEKS                       R3 R2 K6 ["IsFriendsOnlyChanged"]
       45 GETUPVAL                         R4 4
       46 CALL                             R4 0 1
       47 JUMPIFNOT                        R4 ; [+2]
       48 LOADNIL                          R3
       49 JUMP                             ; [+3]
       50 MOVE                             R3 R0
       51 LOADK                            R4 K17 ["isActive"]
       52 CALL                             R3 1 1
       53 SETTABLEKS                       R3 R2 K7 ["IsActiveChanged"]
       55 GETUPVAL                         R4 4
       56 CALL                             R4 0 1
       57 JUMPIFNOT                        R4 ; [+4]
       58 MOVE                             R3 R0
       59 LOADK                            R4 K18 ["audiences"]
       60 CALL                             R3 1 1
       61 JUMP                             ; [+1]
       62 LOADNIL                          R3
       63 SETTABLEKS                       R3 R2 K8 ["AudiencesChanged"]
       65 NEWCLOSURE                       R3 P4
       66 CAPTURE                          UPVAL U2
       67 CAPTURE                          VAL R1
       68 CAPTURE                          UPVAL U5
       69 SETTABLEKS                       R3 R2 K9 ["GetPlayerAcceptances"]
       71 NEWCLOSURE                       R3 P5
       72 CAPTURE                          VAL R1
       73 CAPTURE                          UPVAL U1
       74 SETTABLEKS                       R3 R2 K10 ["TeamCreateEnabledChanged"]
       76 NEWCLOSURE                       R3 P6
       77 CAPTURE                          VAL R1
       78 CAPTURE                          UPVAL U1
       79 SETTABLEKS                       R3 R2 K11 ["DataSharingEnabledChanged"]
       81 NEWCLOSURE                       R3 P7
       82 CAPTURE                          VAL R1
       83 CAPTURE                          UPVAL U6
       84 SETTABLEKS                       R3 R2 K12 ["DispatchSetSelectedGroup"]
       86 RETURN                           R2 1

PROTO_26:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K5 [{["Content"], ["AddLayout"] = True, ["IsPublish"]}]
        5 GETUPVAL                         R4 2
        6 SETTABLEKS                       R4 R3 K1 ["Content"]
        8 GETTABLEKS                       R4 R0 K4 ["IsPublish"]
       10 SETTABLEKS                       R4 R3 K4 ["IsPublish"]
       12 CALL                             R1 2 -1
       13 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["LuobuDevPublishAnalyticsHundredthsPercentage"]
        4 NAMECALL                         R0 R0 K3 ["GetFastInt"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["TeamCreateLink"]
       10 NAMECALL                         R1 R1 K5 ["GetFastString"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K6 ["COLLAB9041NewTeamCreateDisabled"]
       16 NAMECALL                         R2 R2 K7 ["GetFastFlag"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K9 [script]
       21 GETTABLEKS                       R3 R3 K10 ["Parent"]
       23 GETTABLEKS                       R3 R3 K10 ["Parent"]
       25 GETTABLEKS                       R3 R3 K10 ["Parent"]
       27 GETIMPORT                        R4 K12 [require]
       29 GETTABLEKS                       R5 R3 K13 ["Packages"]
       31 GETTABLEKS                       R5 R5 K14 ["Roact"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K12 [require]
       36 GETTABLEKS                       R6 R3 K13 ["Packages"]
       38 GETTABLEKS                       R6 R6 K15 ["Cryo"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K12 [require]
       43 GETTABLEKS                       R7 R3 K13 ["Packages"]
       45 GETTABLEKS                       R7 R7 K16 ["Framework"]
       47 CALL                             R6 1 1
       48 GETIMPORT                        R7 K12 [require]
       50 GETTABLEKS                       R8 R3 K13 ["Packages"]
       52 GETTABLEKS                       R8 R8 K17 ["StudioFoundation"]
       54 CALL                             R7 1 1
       55 GETTABLEKS                       R8 R6 K18 ["UI"]
       57 GETTABLEKS                       R9 R8 K19 ["HoverArea"]
       59 GETTABLEKS                       R10 R8 K20 ["LinkText"]
       61 GETTABLEKS                       R11 R8 K21 ["SelectInput"]
       63 GETTABLEKS                       R12 R6 K18 ["UI"]
       65 GETTABLEKS                       R12 R12 K22 ["Separator"]
       67 GETTABLEKS                       R13 R8 K23 ["Image"]
       69 GETTABLEKS                       R14 R8 K24 ["StyledDialog"]
       71 GETTABLEKS                       R15 R8 K25 ["TextLabel"]
       73 GETTABLEKS                       R16 R8 K26 ["TextInput"]
       75 GETTABLEKS                       R17 R8 K27 ["TextWithInlineLink"]
       77 GETTABLEKS                       R18 R8 K28 ["Tooltip"]
       79 GETTABLEKS                       R19 R8 K29 ["TitledFrame"]
       81 GETTABLEKS                       R20 R7 K30 ["Components"]
       83 GETTABLEKS                       R20 R20 K31 ["ConfirmDialog"]
       85 GETTABLEKS                       R21 R7 K32 ["Util"]
       87 GETTABLEKS                       R21 R21 K33 ["StudioUri"]
       89 GETTABLEKS                       R22 R6 K34 ["Dash"]
       91 GETIMPORT                        R23 K12 [require]
       93 GETTABLEKS                       R24 R3 K35 ["Src"]
       95 GETTABLEKS                       R24 R24 K30 ["Components"]
       97 GETTABLEKS                       R24 R24 K36 ["TeachingCallout"]
       99 CALL                             R23 1 1
      100 GETIMPORT                        R24 K12 [require]
      102 GETTABLEKS                       R25 R3 K35 ["Src"]
      104 GETTABLEKS                       R25 R25 K30 ["Components"]
      106 GETTABLEKS                       R25 R25 K37 ["Header"]
      108 CALL                             R24 1 1
      109 GETIMPORT                        R25 K12 [require]
      111 GETTABLEKS                       R26 R3 K35 ["Src"]
      113 GETTABLEKS                       R26 R26 K30 ["Components"]
      115 GETTABLEKS                       R26 R26 K38 ["PlatformSelect"]
      117 CALL                             R25 1 1
      118 GETIMPORT                        R26 K12 [require]
      120 GETTABLEKS                       R27 R3 K35 ["Src"]
      122 GETTABLEKS                       R27 R27 K30 ["Components"]
      124 GETTABLEKS                       R27 R27 K39 ["CheckBoxSet"]
      126 CALL                             R26 1 1
      127 GETIMPORT                        R27 K12 [require]
      129 GETTABLEKS                       R28 R3 K35 ["Src"]
      131 GETTABLEKS                       R28 R28 K30 ["Components"]
      133 GETTABLEKS                       R28 R28 K40 ["ToggleButtonWithTitle"]
      135 CALL                             R27 1 1
      136 GETIMPORT                        R28 K12 [require]
      138 GETTABLEKS                       R29 R3 K35 ["Src"]
      140 GETTABLEKS                       R29 R29 K41 ["Thunks"]
      142 GETTABLEKS                       R29 R29 K42 ["GetPlayerAcceptances"]
      144 CALL                             R28 1 1
      145 GETIMPORT                        R29 K12 [require]
      147 GETTABLEKS                       R30 R3 K35 ["Src"]
      149 GETTABLEKS                       R30 R30 K43 ["Actions"]
      151 GETTABLEKS                       R30 R30 K44 ["AddChange"]
      153 CALL                             R29 1 1
      154 GETIMPORT                        R30 K12 [require]
      156 GETTABLEKS                       R31 R3 K35 ["Src"]
      158 GETTABLEKS                       R31 R31 K43 ["Actions"]
      160 GETTABLEKS                       R31 R31 K45 ["AddErrors"]
      162 CALL                             R30 1 1
      163 GETIMPORT                        R31 K12 [require]
      165 GETTABLEKS                       R32 R3 K35 ["Src"]
      167 GETTABLEKS                       R32 R32 K43 ["Actions"]
      169 GETTABLEKS                       R32 R32 K46 ["SetSelectedGroup"]
      171 CALL                             R31 1 1
      172 GETIMPORT                        R32 K12 [require]
      174 GETTABLEKS                       R33 R3 K35 ["Src"]
      176 GETTABLEKS                       R33 R33 K47 ["Resources"]
      178 GETTABLEKS                       R33 R33 K48 ["Constants"]
      180 CALL                             R32 1 1
      181 GETIMPORT                        R33 K12 [require]
      183 GETTABLEKS                       R34 R3 K35 ["Src"]
      185 GETTABLEKS                       R34 R34 K30 ["Components"]
      187 GETTABLEKS                       R34 R34 K49 ["createMenuPage"]
      189 CALL                             R33 1 1
      190 GETIMPORT                        R34 K1 [game]
      192 LOADK                            R36 K50 ["GuiService"]
      193 NAMECALL                         R34 R34 K51 ["GetService"]
      195 CALL                             R34 2 1
      196 GETIMPORT                        R35 K12 [require]
      198 GETTABLEKS                       R36 R3 K35 ["Src"]
      200 GETTABLEKS                       R36 R36 K32 ["Util"]
      202 GETTABLEKS                       R36 R36 K52 ["PublishPlaceAsUtilities"]
      204 CALL                             R35 1 1
      205 GETTABLEKS                       R35 R35 K53 ["shouldShowDevPublishLocations"]
      207 GETIMPORT                        R36 K12 [require]
      209 GETTABLEKS                       R37 R3 K35 ["Src"]
      211 GETTABLEKS                       R37 R37 K32 ["Util"]
      213 GETTABLEKS                       R37 R37 K54 ["AudienceUtils"]
      215 CALL                             R36 1 1
      216 GETTABLEKS                       R36 R36 K55 ["audiencesAreEditorsOnly"]
      218 GETIMPORT                        R37 K12 [require]
      220 GETTABLEKS                       R38 R3 K35 ["Src"]
      222 GETTABLEKS                       R38 R38 K56 ["Flags"]
      224 GETTABLEKS                       R38 R38 K57 ["getFFlagPublishPlaceAsAudiencesReplacement"]
      226 CALL                             R37 1 1
      227 GETIMPORT                        R38 K12 [require]
      229 GETTABLEKS                       R39 R3 K35 ["Src"]
      231 GETTABLEKS                       R39 R39 K56 ["Flags"]
      233 GETTABLEKS                       R39 R39 K58 ["getFFlagPublishPlaceAsMigrateStyledDialog"]
      235 CALL                             R38 1 1
      236 CALL                             R38 0 1
      237 GETIMPORT                        R39 K12 [require]
      239 GETTABLEKS                       R40 R3 K35 ["Src"]
      241 GETTABLEKS                       R40 R40 K56 ["Flags"]
      243 GETTABLEKS                       R40 R40 K59 ["getFFlagPublishPlaceAsRemoveDescription"]
      245 CALL                             R39 1 1
      246 GETIMPORT                        R40 K12 [require]
      248 GETTABLEKS                       R41 R3 K35 ["Src"]
      250 GETTABLEKS                       R41 R41 K56 ["Flags"]
      252 GETTABLEKS                       R41 R41 K60 ["getFFlagPublishPlaceAsRemoveCreator"]
      254 CALL                             R40 1 1
      255 GETIMPORT                        R41 K12 [require]
      257 GETTABLEKS                       R42 R3 K35 ["Src"]
      259 GETTABLEKS                       R42 R42 K56 ["Flags"]
      261 GETTABLEKS                       R42 R42 K61 ["getFFlagPublishPlaceAsRemoveDevices"]
      263 CALL                             R41 1 1
      264 GETIMPORT                        R42 K12 [require]
      266 GETTABLEKS                       R43 R3 K35 ["Src"]
      268 GETTABLEKS                       R43 R43 K32 ["Util"]
      270 GETTABLEKS                       R43 R43 K52 ["PublishPlaceAsUtilities"]
      272 CALL                             R42 1 1
      273 GETTABLEKS                       R42 R42 K62 ["getOptInLocationsRequirementsLink"]
      275 GETIMPORT                        R43 K12 [require]
      277 GETTABLEKS                       R44 R3 K35 ["Src"]
      279 GETTABLEKS                       R44 R44 K32 ["Util"]
      281 GETTABLEKS                       R44 R44 K52 ["PublishPlaceAsUtilities"]
      283 CALL                             R43 1 1
      284 GETTABLEKS                       R43 R43 K63 ["sendAnalyticsToKibana"]
      286 GETIMPORT                        R44 K12 [require]
      288 GETTABLEKS                       R45 R3 K35 ["Src"]
      290 GETTABLEKS                       R45 R45 K32 ["Util"]
      292 GETTABLEKS                       R45 R45 K52 ["PublishPlaceAsUtilities"]
      294 CALL                             R44 1 1
      295 GETTABLEKS                       R44 R44 K64 ["getPlayerAppDownloadLink"]
      297 GETIMPORT                        R45 K12 [require]
      299 GETTABLEKS                       R46 R3 K35 ["Src"]
      301 GETTABLEKS                       R46 R46 K32 ["Util"]
      303 GETTABLEKS                       R46 R46 K52 ["PublishPlaceAsUtilities"]
      305 CALL                             R45 1 1
      306 GETTABLEKS                       R45 R45 K65 ["calculateTextSize"]
      308 GETIMPORT                        R46 K12 [require]
      310 GETTABLEKS                       R47 R3 K35 ["Src"]
      312 GETTABLEKS                       R47 R47 K32 ["Util"]
      314 GETTABLEKS                       R47 R47 K66 ["KeyProvider"]
      316 CALL                             R46 1 1
      317 GETTABLEKS                       R47 R46 K67 ["getOptInLocationsKeyName"]
      319 CALL                             R47 0 1
      320 GETTABLEKS                       R48 R46 K68 ["getChinaKeyName"]
      322 CALL                             R48 0 1
      323 GETTABLEKS                       R49 R46 K69 ["getLuobuStudioDevPublishKeyName"]
      325 CALL                             R49 0 1
      326 GETTABLEKS                       R50 R46 K70 ["getCheckboxToggleKeyName"]
      328 CALL                             R50 0 1
      329 GETTABLEKS                       R51 R46 K71 ["getSelectedKeyName"]
      331 CALL                             R51 0 1
      332 GETTABLEKS                       R52 R46 K72 ["getTermsOfUseDialogKeyName"]
      334 CALL                             R52 0 1
      335 GETTABLEKS                       R53 R46 K73 ["getButtonClickedKeyName"]
      337 CALL                             R53 0 1
      338 GETTABLEKS                       R54 R6 K32 ["Util"]
      340 GETTABLEKS                       R54 R54 K74 ["LayoutOrderIterator"]
      342 GETIMPORT                        R55 K12 [require]
      344 GETTABLEKS                       R56 R3 K35 ["Src"]
      346 GETTABLEKS                       R56 R56 K30 ["Components"]
      348 GETTABLEKS                       R56 R56 K75 ["DataSharingToggle"]
      350 CALL                             R55 1 1
      351 LOADB                            R56 0
      352 NEWCLOSURE                       R57 P0
      353 CAPTURE                          VAL R5
      354 CAPTURE                          VAL R32
      355 CAPTURE                          REF R56
      356 CAPTURE                          VAL R54
      357 CAPTURE                          VAL R45
      358 CAPTURE                          VAL R47
      359 CAPTURE                          VAL R4
      360 CAPTURE                          VAL R24
      361 CAPTURE                          VAL R19
      362 CAPTURE                          VAL R16
      363 CAPTURE                          VAL R39
      364 CAPTURE                          VAL R12
      365 CAPTURE                          VAL R40
      366 CAPTURE                          VAL R11
      367 CAPTURE                          VAL R41
      368 CAPTURE                          VAL R25
      369 CAPTURE                          VAL R27
      370 CAPTURE                          VAL R34
      371 CAPTURE                          VAL R1
      372 CAPTURE                          VAL R2
      373 CAPTURE                          VAL R23
      374 CAPTURE                          VAL R22
      375 CAPTURE                          VAL R55
      376 CAPTURE                          VAL R35
      377 CAPTURE                          VAL R26
      378 CAPTURE                          VAL R48
      379 CAPTURE                          VAL R15
      380 CAPTURE                          VAL R10
      381 CAPTURE                          VAL R42
      382 CAPTURE                          VAL R51
      383 CAPTURE                          VAL R43
      384 CAPTURE                          VAL R49
      385 CAPTURE                          VAL R0
      386 CAPTURE                          VAL R50
      387 CAPTURE                          VAL R13
      388 CAPTURE                          VAL R18
      389 CAPTURE                          VAL R9
      390 CAPTURE                          VAL R38
      391 CAPTURE                          VAL R53
      392 CAPTURE                          VAL R52
      393 CAPTURE                          VAL R20
      394 CAPTURE                          VAL R21
      395 CAPTURE                          VAL R44
      396 CAPTURE                          VAL R14
      397 CAPTURE                          VAL R17
      398 DUPCLOSURE                       R58 K76 [PROTO_16]
      399 CAPTURE                          VAL R37
      400 CAPTURE                          VAL R36
      401 CAPTURE                          VAL R35
      402 CAPTURE                          VAL R47
      403 DUPCLOSURE                       R59 K77 [PROTO_25]
      404 CAPTURE                          VAL R30
      405 CAPTURE                          VAL R29
      406 CAPTURE                          VAL R35
      407 CAPTURE                          VAL R47
      408 CAPTURE                          VAL R37
      409 CAPTURE                          VAL R28
      410 CAPTURE                          VAL R31
      411 MOVE                             R60 R33
      412 MOVE                             R61 R58
      413 MOVE                             R62 R59
      414 CALL                             R60 2 1
      415 DUPCLOSURE                       R61 K78 [PROTO_26]
      416 CAPTURE                          VAL R4
      417 CAPTURE                          VAL R60
      418 CAPTURE                          VAL R57
      419 CLOSEUPVALS                      R56
      420 RETURN                           R61 1
