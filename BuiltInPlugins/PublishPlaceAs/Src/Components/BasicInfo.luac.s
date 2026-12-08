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

PROTO_10:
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

PROTO_11:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["China"]
        2 CALL                             R0 1 1
        3 GETUPVAL                         R1 1
        4 MOVE                             R3 R0
        5 NAMECALL                         R1 R1 K1 ["OpenBrowserWindow"]
        7 CALL                             R1 2 0
        8 RETURN                           R0 0

PROTO_12:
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
      579 JUMPIFNOT                        R34 ; [+456]
      580 GETUPVAL                         R34 23
      581 CALL                             R34 0 1
      582 JUMPIFNOT                        R34 ; [+453]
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
      644 GETIMPORT                        R42 K152 [UDim2.new]
      646 LOADN                            R43 0
      647 GETTABLEKS                       R44 R2 K153 ["requirementsLink"]
      649 GETTABLEKS                       R44 R44 K154 ["length"]
      651 LOADN                            R45 0
      652 GETTABLEKS                       R46 R2 K153 ["requirementsLink"]
      654 GETTABLEKS                       R46 R46 K140 ["height"]
      656 CALL                             R42 4 1
      657 SETTABLEKS                       R42 R41 K148 ["Size"]
      659 GETIMPORT                        R42 K152 [UDim2.new]
      661 LOADN                            R43 0
      662 LOADN                            R44 0
      663 LOADN                            R45 0
      664 GETTABLEKS                       R46 R2 K153 ["requirementsLink"]
      666 GETTABLEKS                       R46 R46 K155 ["paddingY"]
      668 CALL                             R42 4 1
      669 SETTABLEKS                       R42 R41 K149 ["Position"]
      671 DUPTABLE                         R42 K157 [{"LinkTextLabel", "LinkText"}]
      672 GETUPVAL                         R43 6
      673 GETTABLEKS                       R43 R43 K65 ["createElement"]
      675 GETUPVAL                         R44 26
      676 DUPTABLE                         R45 K162 [{["Position"], ["Size"], ["Style"] = "Body", ["Text"], ["TextXAlignment"], ["TextYAlignment"]}]
      677 GETIMPORT                        R46 K152 [UDim2.new]
      679 LOADN                            R47 0
      680 GETTABLEKS                       R48 R30 K163 ["X"]
      682 LOADN                            R49 0
      683 LOADN                            R50 0
      684 CALL                             R46 4 1
      685 SETTABLEKS                       R46 R45 K149 ["Position"]
      687 GETIMPORT                        R46 K152 [UDim2.new]
      689 LOADN                            R47 1
      690 GETTABLEKS                       R49 R30 K163 ["X"]
      692 MINUS                            R48 R49
      693 LOADN                            R49 1
      694 LOADN                            R50 0
      695 CALL                             R46 4 1
      696 SETTABLEKS                       R46 R45 K148 ["Size"]
      698 GETUPVAL                         R48 5
      699 LOADK                            R49 K164 ["ChinaRequirements"]
      700 NAMECALL                         R46 R3 K37 ["getText"]
      702 CALL                             R46 3 1
      703 SETTABLEKS                       R46 R45 K25 ["Text"]
      705 GETIMPORT                        R46 K166 [Enum.TextXAlignment.Left]
      707 SETTABLEKS                       R46 R45 K160 ["TextXAlignment"]
      709 GETIMPORT                        R46 K168 [Enum.TextYAlignment.Top]
      711 SETTABLEKS                       R46 R45 K161 ["TextYAlignment"]
      713 CALL                             R43 2 1
      714 SETTABLEKS                       R43 R42 K156 ["LinkTextLabel"]
      716 GETUPVAL                         R43 6
      717 GETTABLEKS                       R43 R43 K65 ["createElement"]
      719 GETUPVAL                         R44 27
      720 DUPTABLE                         R45 K169 [{["OnClick"], ["Size"], ["Style"] = "Body", ["Text"]}]
      721 DUPCLOSURE                       R46 K170 [PROTO_7]
      722 CAPTURE                          UPVAL U28
      723 CAPTURE                          UPVAL U25
      724 CAPTURE                          UPVAL U17
      725 SETTABLEKS                       R46 R45 K108 ["OnClick"]
      727 GETIMPORT                        R46 K152 [UDim2.new]
      729 LOADN                            R47 0
      730 GETTABLEKS                       R48 R30 K163 ["X"]
      732 LOADN                            R49 0
      733 GETTABLEKS                       R50 R30 K171 ["Y"]
      735 CALL                             R46 4 1
      736 SETTABLEKS                       R46 R45 K148 ["Size"]
      738 GETUPVAL                         R48 5
      739 LOADK                            R49 K56 ["RequirementsLinkText"]
      740 NAMECALL                         R46 R3 K37 ["getText"]
      742 CALL                             R46 3 1
      743 SETTABLEKS                       R46 R45 K25 ["Text"]
      745 CALL                             R43 2 1
      746 SETTABLEKS                       R43 R42 K112 ["LinkText"]
      748 CALL                             R39 3 1
      749 SETTABLEKS                       R39 R38 K142 ["LinkTextFrame"]
      751 SETLIST                          R37 R38 1 [1]
      753 SETTABLEKS                       R37 R36 K133 ["Boxes"]
      755 JUMPIFNOTEQKNIL                  R16 ; [+2]
      757 LOADB                            R37 0 +1
      758 LOADB                            R37 1
      759 SETTABLEKS                       R37 R36 K134 ["Enabled"]
      761 NEWCLOSURE                       R37 P8
      762 CAPTURE                          VAL R18
      763 CAPTURE                          VAL R0
      764 CAPTURE                          UPVAL U0
      765 CAPTURE                          VAL R16
      766 CAPTURE                          UPVAL U5
      767 CAPTURE                          UPVAL U29
      768 CAPTURE                          UPVAL U30
      769 CAPTURE                          UPVAL U31
      770 CAPTURE                          UPVAL U32
      771 CAPTURE                          UPVAL U33
      772 CAPTURE                          VAL R17
      773 SETTABLEKS                       R37 R36 K135 ["EntryClicked"]
      775 GETUPVAL                         R37 6
      776 GETTABLEKS                       R37 R37 K65 ["createElement"]
      778 GETUPVAL                         R38 34
      779 DUPTABLE                         R39 K174 [{["Size"], ["Position"], ["Style"] = "TooltipStyle", ["StyleModifier"]}]
      780 GETIMPORT                        R40 K176 [UDim2.fromOffset]
      782 GETTABLEKS                       R41 R2 K177 ["tooltipIcon"]
      784 GETTABLEKS                       R41 R41 K178 ["size"]
      786 GETTABLEKS                       R42 R2 K177 ["tooltipIcon"]
      788 GETTABLEKS                       R42 R42 K178 ["size"]
      790 CALL                             R40 2 1
      791 SETTABLEKS                       R40 R39 K148 ["Size"]
      793 GETIMPORT                        R40 K152 [UDim2.new]
      795 LOADN                            R41 0
      796 LOADN                            R42 0
      797 LOADN                            R43 0
      798 GETTABLEKS                       R44 R2 K177 ["tooltipIcon"]
      800 GETTABLEKS                       R44 R44 K155 ["paddingY"]
      802 CALL                             R40 4 1
      803 SETTABLEKS                       R40 R39 K149 ["Position"]
      805 GETTABLEKS                       R40 R0 K179 ["state"]
      807 GETTABLEKS                       R40 R40 K173 ["StyleModifier"]
      809 SETTABLEKS                       R40 R39 K173 ["StyleModifier"]
      811 NEWTABLE                         R40 0 2
      813 GETUPVAL                         R41 6
      814 GETTABLEKS                       R41 R41 K65 ["createElement"]
      816 GETUPVAL                         R42 35
      817 DUPTABLE                         R43 K180 [{"Text"}]
      818 GETUPVAL                         R46 5
      819 LOADK                            R47 K136 ["Tooltip"]
      820 NAMECALL                         R44 R3 K37 ["getText"]
      822 CALL                             R44 3 1
      823 SETTABLEKS                       R44 R43 K25 ["Text"]
      825 CALL                             R41 2 1
      826 GETUPVAL                         R42 6
      827 GETTABLEKS                       R42 R42 K65 ["createElement"]
      829 GETUPVAL                         R43 36
      830 DUPTABLE                         R44 K185 [{["Cursor"] = "PointingHand", ["MouseEnter"], ["MouseLeave"]}]
      831 GETTABLEKS                       R45 R0 K186 ["onMouseEnter"]
      833 SETTABLEKS                       R45 R44 K183 ["MouseEnter"]
      835 GETTABLEKS                       R45 R0 K187 ["onMouseLeave"]
      837 SETTABLEKS                       R45 R44 K184 ["MouseLeave"]
      839 CALL                             R42 2 -1
      840 SETLIST                          R40 R41 -1 [1]
      842 CALL                             R37 3 1
      843 SETTABLEKS                       R37 R36 K136 ["Tooltip"]
      845 CALL                             R34 2 1
      846 SETTABLEKS                       R34 R31 K15 ["OptInLocations"]
      848 GETUPVAL                         R34 6
      849 GETTABLEKS                       R34 R34 K65 ["createElement"]
      851 GETUPVAL                         R35 37
      852 DUPTABLE                         R36 K195 [{["Enabled"], ["Modal"] = True, ["Title"] = "", ["MinContentSize"], ["Buttons"], ["OnButtonPressed"], ["OnClose"], ["ButtonHorizontalAlignment"]}]
      853 GETTABLEKS                       R37 R0 K179 ["state"]
      855 GETTABLEKS                       R37 R37 K196 ["showDialog"]
      857 SETTABLEKS                       R37 R36 K134 ["Enabled"]
      859 GETIMPORT                        R37 K198 [Vector2.new]
      861 GETTABLEKS                       R38 R2 K199 ["dialog"]
      863 GETTABLEKS                       R38 R38 K200 ["minSize"]
      865 GETTABLEKS                       R38 R38 K100 ["width"]
      867 GETTABLEKS                       R39 R2 K199 ["dialog"]
      869 GETTABLEKS                       R39 R39 K200 ["minSize"]
      871 GETTABLEKS                       R39 R39 K140 ["height"]
      873 CALL                             R37 2 1
      874 SETTABLEKS                       R37 R36 K190 ["MinContentSize"]
      876 NEWTABLE                         R37 0 1
      878 DUPTABLE                         R38 K202 [{["Key"] = "OK", ["Text"]}]
      879 LOADK                            R41 K203 ["General"]
      880 LOADK                            R42 K204 ["ReplyOK"]
      881 NAMECALL                         R39 R3 K37 ["getText"]
      883 CALL                             R39 3 1
      884 SETTABLEKS                       R39 R38 K25 ["Text"]
      886 SETLIST                          R37 R38 1 [1]
      888 SETTABLEKS                       R37 R36 K191 ["Buttons"]
      890 NEWCLOSURE                       R37 P9
      891 CAPTURE                          VAL R0
      892 CAPTURE                          UPVAL U38
      893 CAPTURE                          UPVAL U30
      894 CAPTURE                          UPVAL U31
      895 CAPTURE                          UPVAL U32
      896 CAPTURE                          UPVAL U39
      897 SETTABLEKS                       R37 R36 K192 ["OnButtonPressed"]
      899 NEWCLOSURE                       R37 P10
      900 CAPTURE                          VAL R0
      901 CAPTURE                          UPVAL U38
      902 CAPTURE                          UPVAL U30
      903 CAPTURE                          UPVAL U31
      904 CAPTURE                          UPVAL U32
      905 CAPTURE                          UPVAL U39
      906 SETTABLEKS                       R37 R36 K193 ["OnClose"]
      908 GETIMPORT                        R37 K207 [Enum.HorizontalAlignment.Center]
      910 SETTABLEKS                       R37 R36 K194 ["ButtonHorizontalAlignment"]
      912 DUPTABLE                         R37 K209 [{"Layout", "Header", "Body"}]
      913 GETUPVAL                         R38 6
      914 GETTABLEKS                       R38 R38 K65 ["createElement"]
      916 LOADK                            R39 K210 ["UIListLayout"]
      917 DUPTABLE                         R40 K214 [{"FillDirection", "VerticalAlignment", "HorizontalAlignment", "SortOrder"}]
      918 GETIMPORT                        R41 K216 [Enum.FillDirection.Vertical]
      920 SETTABLEKS                       R41 R40 K211 ["FillDirection"]
      922 GETIMPORT                        R41 K217 [Enum.VerticalAlignment.Center]
      924 SETTABLEKS                       R41 R40 K212 ["VerticalAlignment"]
      926 GETIMPORT                        R41 K207 [Enum.HorizontalAlignment.Center]
      928 SETTABLEKS                       R41 R40 K205 ["HorizontalAlignment"]
      930 GETIMPORT                        R41 K218 [Enum.SortOrder.LayoutOrder]
      932 SETTABLEKS                       R41 R40 K213 ["SortOrder"]
      934 CALL                             R38 2 1
      935 SETTABLEKS                       R38 R37 K208 ["Layout"]
      937 GETUPVAL                         R38 6
      938 GETTABLEKS                       R38 R38 K65 ["createElement"]
      940 LOADK                            R39 K219 ["TextLabel"]
      941 GETUPVAL                         R40 0
      942 GETTABLEKS                       R40 R40 K220 ["Dictionary"]
      944 GETTABLEKS                       R40 R40 K221 ["join"]
      946 GETTABLEKS                       R41 R2 K222 ["fontStyle"]
      948 GETTABLEKS                       R41 R41 K66 ["Title"]
      950 DUPTABLE                         R42 K225 [{["Position"], ["AnchorPoint"], ["Size"], ["BackgroundTransparency"] = 1, ["Text"], ["TextWrapped"] = True}]
      951 GETIMPORT                        R43 K152 [UDim2.new]
      953 LOADK                            R44 K226 [0.5]
      954 LOADN                            R45 0
      955 LOADN                            R46 0
      956 LOADN                            R47 45
      957 CALL                             R43 4 1
      958 SETTABLEKS                       R43 R42 K149 ["Position"]
      960 GETIMPORT                        R43 K198 [Vector2.new]
      962 LOADK                            R44 K226 [0.5]
      963 LOADK                            R45 K226 [0.5]
      964 CALL                             R43 2 1
      965 SETTABLEKS                       R43 R42 K223 ["AnchorPoint"]
      967 GETIMPORT                        R43 K152 [UDim2.new]
      969 LOADN                            R44 1
      970 LOADN                            R45 0
      971 LOADN                            R46 0
      972 LOADN                            R47 60
      973 CALL                             R43 4 1
      974 SETTABLEKS                       R43 R42 K148 ["Size"]
      976 LOADK                            R45 K203 ["General"]
      977 LOADK                            R46 K227 ["TermsDialogHeader"]
      978 NAMECALL                         R43 R3 K37 ["getText"]
      980 CALL                             R43 3 1
      981 SETTABLEKS                       R43 R42 K25 ["Text"]
      983 CALL                             R40 2 -1
      984 CALL                             R38 -1 1
      985 SETTABLEKS                       R38 R37 K58 ["Header"]
      987 GETUPVAL                         R38 6
      988 GETTABLEKS                       R38 R38 K65 ["createElement"]
      990 GETUPVAL                         R39 40
      991 DUPTABLE                         R40 K232 [{["OnLinkClicked"], ["Text"], ["LinkText"], ["LinkPlaceholder"] = "[link]", ["MaxWidth"], ["TextProps"]}]
      992 DUPCLOSURE                       R41 K233 [PROTO_11]
      993 CAPTURE                          UPVAL U41
      994 CAPTURE                          UPVAL U17
      995 SETTABLEKS                       R41 R40 K113 ["OnLinkClicked"]
      997 LOADK                            R43 K203 ["General"]
      998 LOADK                            R44 K234 ["TermsDialogBody"]
      999 NAMECALL                         R41 R3 K37 ["getText"]
     1001 CALL                             R41 3 1
     1002 SETTABLEKS                       R41 R40 K25 ["Text"]
     1004 LOADK                            R43 K203 ["General"]
     1005 LOADK                            R44 K235 ["TermsDialogBodyLink"]
     1006 NAMECALL                         R41 R3 K37 ["getText"]
     1008 CALL                             R41 3 1
     1009 SETTABLEKS                       R41 R40 K112 ["LinkText"]
     1011 GETTABLEKS                       R41 R2 K236 ["textWithInlineLink"]
     1013 GETTABLEKS                       R41 R41 K237 ["maxWidth"]
     1015 SETTABLEKS                       R41 R40 K230 ["MaxWidth"]
     1017 GETUPVAL                         R41 0
     1018 GETTABLEKS                       R41 R41 K220 ["Dictionary"]
     1020 GETTABLEKS                       R41 R41 K221 ["join"]
     1022 GETTABLEKS                       R42 R2 K222 ["fontStyle"]
     1024 GETTABLEKS                       R42 R42 K238 ["Normal"]
     1026 DUPTABLE                         R43 K239 [{["BackgroundTransparency"] = 1}]
     1027 CALL                             R41 2 1
     1028 SETTABLEKS                       R41 R40 K231 ["TextProps"]
     1030 CALL                             R38 2 1
     1031 SETTABLEKS                       R38 R37 K159 ["Body"]
     1033 CALL                             R34 3 1
     1034 SETTABLEKS                       R34 R31 K240 ["Dialog"]
     1036 RETURN                           R31 1

PROTO_13:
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

PROTO_14:
        0 LOADNIL                          R1
        1 GETUPVAL                         R2 0
        2 JUMPIFNOT                        R2 ; [+20]
        3 GETIMPORT                        R2 K2 [utf8.len]
        5 MOVE                             R3 R0
        6 CALL                             R2 1 1
        7 MOVE                             R1 R2
        8 JUMPIFNOTEQKNIL                  R1 ; [+7]
       10 GETUPVAL                         R2 1
       11 GETUPVAL                         R3 2
       12 DUPTABLE                         R4 K5 [{["name"] = "NameInvalidString"}]
       13 CALL                             R3 1 -1
       14 CALL                             R2 -1 0
       15 RETURN                           R0 0
       16 GETUPVAL                         R2 1
       17 GETUPVAL                         R3 3
       18 LOADK                            R4 K3 ["name"]
       19 MOVE                             R5 R0
       20 CALL                             R3 2 -1
       21 CALL                             R2 -1 0
       22 JUMP                             ; [+11]
       23 GETUPVAL                         R2 1
       24 GETUPVAL                         R3 3
       25 LOADK                            R4 K3 ["name"]
       26 MOVE                             R5 R0
       27 CALL                             R3 2 -1
       28 CALL                             R2 -1 0
       29 GETIMPORT                        R2 K2 [utf8.len]
       31 MOVE                             R3 R0
       32 CALL                             R2 1 1
       33 MOVE                             R1 R2
       34 GETIMPORT                        R2 K8 [string.gsub]
       36 MOVE                             R3 R0
       37 LOADK                            R4 K9 [" "]
       38 LOADK                            R5 K10 [""]
       39 CALL                             R2 3 2
       40 JUMPIFEQKN                       R1 K11 [0] ; [+8]
       42 FASTCALL1                        STRING_LEN R2 ; [+3]
       43 MOVE                             R5 R2
       44 GETIMPORT                        R4 K12 [string.len]
       46 CALL                             R4 1 1
       47 JUMPIFNOTEQKN                    R4 K11 [0] ; [+7]
       49 GETUPVAL                         R4 1
       50 GETUPVAL                         R5 2
       51 DUPTABLE                         R6 K14 [{["name"] = "NameEmpty"}]
       52 CALL                             R5 1 -1
       53 CALL                             R4 -1 0
       54 RETURN                           R0 0
       55 LOADN                            R4 50
       56 JUMPIFNOTLT                      R4 R1 ; [+6]
       58 GETUPVAL                         R4 1
       59 GETUPVAL                         R5 2
       60 DUPTABLE                         R6 K16 [{["name"] = "NameTooLong"}]
       61 CALL                             R5 1 -1
       62 CALL                             R4 -1 0
       63 RETURN                           R0 0

PROTO_15:
        0 LOADNIL                          R1
        1 GETUPVAL                         R2 0
        2 JUMPIFNOT                        R2 ; [+20]
        3 GETIMPORT                        R2 K2 [utf8.len]
        5 MOVE                             R3 R0
        6 CALL                             R2 1 1
        7 MOVE                             R1 R2
        8 JUMPIFNOTEQKNIL                  R1 ; [+7]
       10 GETUPVAL                         R2 1
       11 GETUPVAL                         R3 2
       12 DUPTABLE                         R4 K5 [{["description"] = "DescriptionInvalidString"}]
       13 CALL                             R3 1 -1
       14 CALL                             R2 -1 0
       15 RETURN                           R0 0
       16 GETUPVAL                         R2 1
       17 GETUPVAL                         R3 3
       18 LOADK                            R4 K3 ["description"]
       19 MOVE                             R5 R0
       20 CALL                             R3 2 -1
       21 CALL                             R2 -1 0
       22 JUMP                             ; [+11]
       23 GETUPVAL                         R2 1
       24 GETUPVAL                         R3 3
       25 LOADK                            R4 K3 ["description"]
       26 MOVE                             R5 R0
       27 CALL                             R3 2 -1
       28 CALL                             R2 -1 0
       29 GETIMPORT                        R2 K2 [utf8.len]
       31 MOVE                             R3 R0
       32 CALL                             R2 1 1
       33 MOVE                             R1 R2
       34 LOADN                            R2 1000
       35 JUMPIFNOTLT                      R2 R1 ; [+6]
       37 GETUPVAL                         R2 1
       38 GETUPVAL                         R3 2
       39 DUPTABLE                         R4 K7 [{["description"] = "DescriptionTooLong"}]
       40 CALL                             R3 1 -1
       41 CALL                             R2 -1 0
       42 RETURN                           R0 0

PROTO_16:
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

PROTO_17:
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

PROTO_18:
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

PROTO_19:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 LOADK                            R3 K0 ["teamCreateEnabled"]
        3 MOVE                             R4 R0
        4 CALL                             R2 2 -1
        5 CALL                             R1 -1 0
        6 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 LOADK                            R3 K0 ["dataSharingEnabled"]
        3 MOVE                             R4 R0
        4 CALL                             R2 2 -1
        5 CALL                             R1 -1 0
        6 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_22:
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
       12 CAPTURE                          UPVAL U0
       13 CAPTURE                          VAL R1
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          UPVAL U2
       16 SETTABLEKS                       R3 R2 K2 ["NameChanged"]
       18 NEWCLOSURE                       R3 P1
       19 CAPTURE                          UPVAL U0
       20 CAPTURE                          VAL R1
       21 CAPTURE                          UPVAL U1
       22 CAPTURE                          UPVAL U2
       23 SETTABLEKS                       R3 R2 K3 ["DescriptionChanged"]
       25 NEWCLOSURE                       R3 P2
       26 CAPTURE                          VAL R1
       27 CAPTURE                          UPVAL U2
       28 SETTABLEKS                       R3 R2 K4 ["DevicesChanged"]
       30 NEWCLOSURE                       R3 P3
       31 CAPTURE                          UPVAL U3
       32 CAPTURE                          VAL R1
       33 CAPTURE                          UPVAL U2
       34 CAPTURE                          UPVAL U4
       35 SETTABLEKS                       R3 R2 K5 ["OptInLocationsChanged"]
       37 GETUPVAL                         R4 5
       38 CALL                             R4 0 1
       39 JUMPIFNOT                        R4 ; [+2]
       40 LOADNIL                          R3
       41 JUMP                             ; [+3]
       42 MOVE                             R3 R0
       43 LOADK                            R4 K16 ["isFriendsOnly"]
       44 CALL                             R3 1 1
       45 SETTABLEKS                       R3 R2 K6 ["IsFriendsOnlyChanged"]
       47 GETUPVAL                         R4 5
       48 CALL                             R4 0 1
       49 JUMPIFNOT                        R4 ; [+2]
       50 LOADNIL                          R3
       51 JUMP                             ; [+3]
       52 MOVE                             R3 R0
       53 LOADK                            R4 K17 ["isActive"]
       54 CALL                             R3 1 1
       55 SETTABLEKS                       R3 R2 K7 ["IsActiveChanged"]
       57 GETUPVAL                         R4 5
       58 CALL                             R4 0 1
       59 JUMPIFNOT                        R4 ; [+4]
       60 MOVE                             R3 R0
       61 LOADK                            R4 K18 ["audiences"]
       62 CALL                             R3 1 1
       63 JUMP                             ; [+1]
       64 LOADNIL                          R3
       65 SETTABLEKS                       R3 R2 K8 ["AudiencesChanged"]
       67 NEWCLOSURE                       R3 P4
       68 CAPTURE                          UPVAL U3
       69 CAPTURE                          VAL R1
       70 CAPTURE                          UPVAL U6
       71 SETTABLEKS                       R3 R2 K9 ["GetPlayerAcceptances"]
       73 NEWCLOSURE                       R3 P5
       74 CAPTURE                          VAL R1
       75 CAPTURE                          UPVAL U2
       76 SETTABLEKS                       R3 R2 K10 ["TeamCreateEnabledChanged"]
       78 NEWCLOSURE                       R3 P6
       79 CAPTURE                          VAL R1
       80 CAPTURE                          UPVAL U2
       81 SETTABLEKS                       R3 R2 K11 ["DataSharingEnabledChanged"]
       83 NEWCLOSURE                       R3 P7
       84 CAPTURE                          VAL R1
       85 CAPTURE                          UPVAL U7
       86 SETTABLEKS                       R3 R2 K12 ["DispatchSetSelectedGroup"]
       88 RETURN                           R2 1

PROTO_23:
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
       15 LOADK                            R4 K6 ["COLLAB6850FixTextInputCrash"]
       16 NAMECALL                         R2 R2 K7 ["GetFastFlag"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K1 [game]
       21 LOADK                            R5 K8 ["COLLAB9041NewTeamCreateDisabled"]
       22 NAMECALL                         R3 R3 K7 ["GetFastFlag"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K10 [script]
       27 GETTABLEKS                       R4 R4 K11 ["Parent"]
       29 GETTABLEKS                       R4 R4 K11 ["Parent"]
       31 GETTABLEKS                       R4 R4 K11 ["Parent"]
       33 GETIMPORT                        R5 K13 [require]
       35 GETTABLEKS                       R6 R4 K14 ["Packages"]
       37 GETTABLEKS                       R6 R6 K15 ["Roact"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K13 [require]
       42 GETTABLEKS                       R7 R4 K14 ["Packages"]
       44 GETTABLEKS                       R7 R7 K16 ["Cryo"]
       46 CALL                             R6 1 1
       47 GETIMPORT                        R7 K13 [require]
       49 GETTABLEKS                       R8 R4 K14 ["Packages"]
       51 GETTABLEKS                       R8 R8 K17 ["Framework"]
       53 CALL                             R7 1 1
       54 GETTABLEKS                       R8 R7 K18 ["UI"]
       56 GETTABLEKS                       R9 R8 K19 ["HoverArea"]
       58 GETTABLEKS                       R10 R8 K20 ["LinkText"]
       60 GETTABLEKS                       R11 R8 K21 ["SelectInput"]
       62 GETTABLEKS                       R12 R7 K18 ["UI"]
       64 GETTABLEKS                       R12 R12 K22 ["Separator"]
       66 GETTABLEKS                       R13 R8 K23 ["Image"]
       68 GETTABLEKS                       R14 R8 K24 ["StyledDialog"]
       70 GETTABLEKS                       R15 R8 K25 ["TextLabel"]
       72 GETTABLEKS                       R16 R8 K26 ["TextInput"]
       74 GETTABLEKS                       R17 R8 K27 ["TextWithInlineLink"]
       76 GETTABLEKS                       R18 R8 K28 ["Tooltip"]
       78 GETTABLEKS                       R19 R8 K29 ["TitledFrame"]
       80 GETTABLEKS                       R20 R7 K30 ["Dash"]
       82 GETIMPORT                        R21 K13 [require]
       84 GETTABLEKS                       R22 R4 K31 ["Src"]
       86 GETTABLEKS                       R22 R22 K32 ["Components"]
       88 GETTABLEKS                       R22 R22 K33 ["TeachingCallout"]
       90 CALL                             R21 1 1
       91 GETIMPORT                        R22 K13 [require]
       93 GETTABLEKS                       R23 R4 K31 ["Src"]
       95 GETTABLEKS                       R23 R23 K32 ["Components"]
       97 GETTABLEKS                       R23 R23 K34 ["Header"]
       99 CALL                             R22 1 1
      100 GETIMPORT                        R23 K13 [require]
      102 GETTABLEKS                       R24 R4 K31 ["Src"]
      104 GETTABLEKS                       R24 R24 K32 ["Components"]
      106 GETTABLEKS                       R24 R24 K35 ["PlatformSelect"]
      108 CALL                             R23 1 1
      109 GETIMPORT                        R24 K13 [require]
      111 GETTABLEKS                       R25 R4 K31 ["Src"]
      113 GETTABLEKS                       R25 R25 K32 ["Components"]
      115 GETTABLEKS                       R25 R25 K36 ["CheckBoxSet"]
      117 CALL                             R24 1 1
      118 GETIMPORT                        R25 K13 [require]
      120 GETTABLEKS                       R26 R4 K31 ["Src"]
      122 GETTABLEKS                       R26 R26 K32 ["Components"]
      124 GETTABLEKS                       R26 R26 K37 ["ToggleButtonWithTitle"]
      126 CALL                             R25 1 1
      127 GETIMPORT                        R26 K13 [require]
      129 GETTABLEKS                       R27 R4 K31 ["Src"]
      131 GETTABLEKS                       R27 R27 K38 ["Thunks"]
      133 GETTABLEKS                       R27 R27 K39 ["GetPlayerAcceptances"]
      135 CALL                             R26 1 1
      136 GETIMPORT                        R27 K13 [require]
      138 GETTABLEKS                       R28 R4 K31 ["Src"]
      140 GETTABLEKS                       R28 R28 K40 ["Actions"]
      142 GETTABLEKS                       R28 R28 K41 ["AddChange"]
      144 CALL                             R27 1 1
      145 GETIMPORT                        R28 K13 [require]
      147 GETTABLEKS                       R29 R4 K31 ["Src"]
      149 GETTABLEKS                       R29 R29 K40 ["Actions"]
      151 GETTABLEKS                       R29 R29 K42 ["AddErrors"]
      153 CALL                             R28 1 1
      154 GETIMPORT                        R29 K13 [require]
      156 GETTABLEKS                       R30 R4 K31 ["Src"]
      158 GETTABLEKS                       R30 R30 K40 ["Actions"]
      160 GETTABLEKS                       R30 R30 K43 ["SetSelectedGroup"]
      162 CALL                             R29 1 1
      163 GETIMPORT                        R30 K13 [require]
      165 GETTABLEKS                       R31 R4 K31 ["Src"]
      167 GETTABLEKS                       R31 R31 K44 ["Resources"]
      169 GETTABLEKS                       R31 R31 K45 ["Constants"]
      171 CALL                             R30 1 1
      172 GETIMPORT                        R31 K13 [require]
      174 GETTABLEKS                       R32 R4 K31 ["Src"]
      176 GETTABLEKS                       R32 R32 K32 ["Components"]
      178 GETTABLEKS                       R32 R32 K46 ["createMenuPage"]
      180 CALL                             R31 1 1
      181 GETIMPORT                        R32 K1 [game]
      183 LOADK                            R34 K47 ["GuiService"]
      184 NAMECALL                         R32 R32 K48 ["GetService"]
      186 CALL                             R32 2 1
      187 GETIMPORT                        R33 K13 [require]
      189 GETTABLEKS                       R34 R4 K31 ["Src"]
      191 GETTABLEKS                       R34 R34 K49 ["Util"]
      193 GETTABLEKS                       R34 R34 K50 ["PublishPlaceAsUtilities"]
      195 CALL                             R33 1 1
      196 GETTABLEKS                       R33 R33 K51 ["shouldShowDevPublishLocations"]
      198 GETIMPORT                        R34 K13 [require]
      200 GETTABLEKS                       R35 R4 K31 ["Src"]
      202 GETTABLEKS                       R35 R35 K49 ["Util"]
      204 GETTABLEKS                       R35 R35 K52 ["AudienceUtils"]
      206 CALL                             R34 1 1
      207 GETTABLEKS                       R34 R34 K53 ["audiencesAreEditorsOnly"]
      209 GETIMPORT                        R35 K13 [require]
      211 GETTABLEKS                       R36 R4 K31 ["Src"]
      213 GETTABLEKS                       R36 R36 K54 ["Flags"]
      215 GETTABLEKS                       R36 R36 K55 ["getFFlagPublishPlaceAsAudiencesReplacement"]
      217 CALL                             R35 1 1
      218 GETIMPORT                        R36 K13 [require]
      220 GETTABLEKS                       R37 R4 K31 ["Src"]
      222 GETTABLEKS                       R37 R37 K54 ["Flags"]
      224 GETTABLEKS                       R37 R37 K56 ["getFFlagPublishPlaceAsRemoveDescription"]
      226 CALL                             R36 1 1
      227 GETIMPORT                        R37 K13 [require]
      229 GETTABLEKS                       R38 R4 K31 ["Src"]
      231 GETTABLEKS                       R38 R38 K54 ["Flags"]
      233 GETTABLEKS                       R38 R38 K57 ["getFFlagPublishPlaceAsRemoveCreator"]
      235 CALL                             R37 1 1
      236 GETIMPORT                        R38 K13 [require]
      238 GETTABLEKS                       R39 R4 K31 ["Src"]
      240 GETTABLEKS                       R39 R39 K54 ["Flags"]
      242 GETTABLEKS                       R39 R39 K58 ["getFFlagPublishPlaceAsRemoveDevices"]
      244 CALL                             R38 1 1
      245 GETIMPORT                        R39 K13 [require]
      247 GETTABLEKS                       R40 R4 K31 ["Src"]
      249 GETTABLEKS                       R40 R40 K49 ["Util"]
      251 GETTABLEKS                       R40 R40 K50 ["PublishPlaceAsUtilities"]
      253 CALL                             R39 1 1
      254 GETTABLEKS                       R39 R39 K59 ["getOptInLocationsRequirementsLink"]
      256 GETIMPORT                        R40 K13 [require]
      258 GETTABLEKS                       R41 R4 K31 ["Src"]
      260 GETTABLEKS                       R41 R41 K49 ["Util"]
      262 GETTABLEKS                       R41 R41 K50 ["PublishPlaceAsUtilities"]
      264 CALL                             R40 1 1
      265 GETTABLEKS                       R40 R40 K60 ["sendAnalyticsToKibana"]
      267 GETIMPORT                        R41 K13 [require]
      269 GETTABLEKS                       R42 R4 K31 ["Src"]
      271 GETTABLEKS                       R42 R42 K49 ["Util"]
      273 GETTABLEKS                       R42 R42 K50 ["PublishPlaceAsUtilities"]
      275 CALL                             R41 1 1
      276 GETTABLEKS                       R41 R41 K61 ["getPlayerAppDownloadLink"]
      278 GETIMPORT                        R42 K13 [require]
      280 GETTABLEKS                       R43 R4 K31 ["Src"]
      282 GETTABLEKS                       R43 R43 K49 ["Util"]
      284 GETTABLEKS                       R43 R43 K50 ["PublishPlaceAsUtilities"]
      286 CALL                             R42 1 1
      287 GETTABLEKS                       R42 R42 K62 ["calculateTextSize"]
      289 GETIMPORT                        R43 K13 [require]
      291 GETTABLEKS                       R44 R4 K31 ["Src"]
      293 GETTABLEKS                       R44 R44 K49 ["Util"]
      295 GETTABLEKS                       R44 R44 K63 ["KeyProvider"]
      297 CALL                             R43 1 1
      298 GETTABLEKS                       R44 R43 K64 ["getOptInLocationsKeyName"]
      300 CALL                             R44 0 1
      301 GETTABLEKS                       R45 R43 K65 ["getChinaKeyName"]
      303 CALL                             R45 0 1
      304 GETTABLEKS                       R46 R43 K66 ["getLuobuStudioDevPublishKeyName"]
      306 CALL                             R46 0 1
      307 GETTABLEKS                       R47 R43 K67 ["getCheckboxToggleKeyName"]
      309 CALL                             R47 0 1
      310 GETTABLEKS                       R48 R43 K68 ["getSelectedKeyName"]
      312 CALL                             R48 0 1
      313 GETTABLEKS                       R49 R43 K69 ["getTermsOfUseDialogKeyName"]
      315 CALL                             R49 0 1
      316 GETTABLEKS                       R50 R43 K70 ["getButtonClickedKeyName"]
      318 CALL                             R50 0 1
      319 GETTABLEKS                       R51 R7 K49 ["Util"]
      321 GETTABLEKS                       R51 R51 K71 ["LayoutOrderIterator"]
      323 GETIMPORT                        R52 K13 [require]
      325 GETTABLEKS                       R53 R4 K31 ["Src"]
      327 GETTABLEKS                       R53 R53 K32 ["Components"]
      329 GETTABLEKS                       R53 R53 K72 ["DataSharingToggle"]
      331 CALL                             R52 1 1
      332 LOADB                            R53 0
      333 NEWCLOSURE                       R54 P0
      334 CAPTURE                          VAL R6
      335 CAPTURE                          VAL R30
      336 CAPTURE                          REF R53
      337 CAPTURE                          VAL R51
      338 CAPTURE                          VAL R42
      339 CAPTURE                          VAL R44
      340 CAPTURE                          VAL R5
      341 CAPTURE                          VAL R22
      342 CAPTURE                          VAL R19
      343 CAPTURE                          VAL R16
      344 CAPTURE                          VAL R36
      345 CAPTURE                          VAL R12
      346 CAPTURE                          VAL R37
      347 CAPTURE                          VAL R11
      348 CAPTURE                          VAL R38
      349 CAPTURE                          VAL R23
      350 CAPTURE                          VAL R25
      351 CAPTURE                          VAL R32
      352 CAPTURE                          VAL R1
      353 CAPTURE                          VAL R3
      354 CAPTURE                          VAL R21
      355 CAPTURE                          VAL R20
      356 CAPTURE                          VAL R52
      357 CAPTURE                          VAL R33
      358 CAPTURE                          VAL R24
      359 CAPTURE                          VAL R45
      360 CAPTURE                          VAL R15
      361 CAPTURE                          VAL R10
      362 CAPTURE                          VAL R39
      363 CAPTURE                          VAL R48
      364 CAPTURE                          VAL R40
      365 CAPTURE                          VAL R46
      366 CAPTURE                          VAL R0
      367 CAPTURE                          VAL R47
      368 CAPTURE                          VAL R13
      369 CAPTURE                          VAL R18
      370 CAPTURE                          VAL R9
      371 CAPTURE                          VAL R14
      372 CAPTURE                          VAL R50
      373 CAPTURE                          VAL R49
      374 CAPTURE                          VAL R17
      375 CAPTURE                          VAL R41
      376 DUPCLOSURE                       R55 K73 [PROTO_13]
      377 CAPTURE                          VAL R35
      378 CAPTURE                          VAL R34
      379 CAPTURE                          VAL R33
      380 CAPTURE                          VAL R44
      381 DUPCLOSURE                       R56 K74 [PROTO_22]
      382 CAPTURE                          VAL R2
      383 CAPTURE                          VAL R28
      384 CAPTURE                          VAL R27
      385 CAPTURE                          VAL R33
      386 CAPTURE                          VAL R44
      387 CAPTURE                          VAL R35
      388 CAPTURE                          VAL R26
      389 CAPTURE                          VAL R29
      390 MOVE                             R57 R31
      391 MOVE                             R58 R55
      392 MOVE                             R59 R56
      393 CALL                             R57 2 1
      394 DUPCLOSURE                       R58 K75 [PROTO_23]
      395 CAPTURE                          VAL R5
      396 CAPTURE                          VAL R57
      397 CAPTURE                          VAL R54
      398 CLOSEUPVALS                      R53
      399 RETURN                           R58 1
