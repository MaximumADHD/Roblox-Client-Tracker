PROTO_0:
        0 GETTABLEKS                       R3 R0 K0 ["username"]
        2 GETTABLEKS                       R4 R1 K0 ["username"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["GroupId"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["Localization"]
        2 NEWTABLE                         R2 0 0
        4 GETTABLEKS                       R3 R0 K1 ["PendingMembers"]
        6 LOADNIL                          R4
        7 LOADNIL                          R5
        8 FORGPREP                         R3
        9 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       11 MOVE                             R9 R2
       12 MOVE                             R10 R7
       13 GETIMPORT                        R8 K4 [table.insert]
       15 CALL                             R8 2 0
       16 FORGLOOP                         R3 2 ; [-8]
       18 GETIMPORT                        R3 K6 [table.sort]
       20 MOVE                             R4 R2
       21 DUPCLOSURE                       R5 K7 [PROTO_0]
       22 CALL                             R3 2 0
       23 GETTABLEKS                       R4 R0 K9 ["PendingRoleName"]
       25 ORK                              R3 R4 K8 ["this role"]
       26 LENGTH                           R5 R2
       27 GETUPVAL                         R6 0
       28 JUMPIFLE                         R6 R5 ; [+2]
       30 LOADB                            R4 0 +1
       31 LOADB                            R4 1
       32 GETTABLEKS                       R6 R0 K10 ["IsAddDisabled"]
       34 JUMPIFNOT                        R6 ; [+2]
       35 LOADNIL                          R5
       36 JUMP                             ; [+2]
       37 GETTABLEKS                       R5 R0 K11 ["OnOpenRolePicker"]
       39 GETTABLEKS                       R6 R0 K12 ["MemberEligibility"]
       41 JUMPIF                           R6 ; [+2]
       42 NEWTABLE                         R6 0 0
       44 NEWTABLE                         R7 0 0
       46 MOVE                             R8 R2
       47 LOADNIL                          R9
       48 LOADNIL                          R10
       49 FORGPREP                         R8
       50 LOADK                            R14 K13 ["Member"]
       51 GETTABLEKS                       R15 R12 K14 ["userId"]
       53 CONCAT                           R13 R14 R15
       54 GETUPVAL                         R14 1
       55 GETTABLEKS                       R14 R14 K15 ["createElement"]
       57 GETUPVAL                         R15 2
       58 DUPTABLE                         R16 K19 [{"LayoutOrder", "Member", "IsIneligible", "Localization", "OnRemoved"}]
       59 SETTABLEKS                       R11 R16 K16 ["LayoutOrder"]
       61 SETTABLEKS                       R12 R16 K13 ["Member"]
       63 GETTABLEKS                       R19 R12 K14 ["userId"]
       65 GETTABLE                         R18 R6 R19
       66 JUMPIFEQKB                       R18 FALSE ; [+2]
       68 LOADB                            R17 0 +1
       69 LOADB                            R17 1
       70 SETTABLEKS                       R17 R16 K17 ["IsIneligible"]
       72 SETTABLEKS                       R1 R16 K0 ["Localization"]
       74 GETTABLEKS                       R17 R0 K20 ["OnRemoveMember"]
       76 SETTABLEKS                       R17 R16 K18 ["OnRemoved"]
       78 CALL                             R14 2 1
       79 SETTABLE                         R14 R7 R13
       80 FORGLOOP                         R8 2 ; [-31]
       82 GETUPVAL                         R8 1
       83 GETTABLEKS                       R8 R8 K15 ["createElement"]
       85 GETUPVAL                         R9 3
       86 DUPTABLE                         R10 K23 [{["LayoutOrder"], ["tag"] = "col gap-medium size-full-0 auto-y"}]
       87 GETTABLEKS                       R11 R0 K16 ["LayoutOrder"]
       89 SETTABLEKS                       R11 R10 K16 ["LayoutOrder"]
       91 DUPTABLE                         R11 K27 [{"Header", "ErrorText", "MemberList"}]
       92 GETUPVAL                         R12 1
       93 GETTABLEKS                       R12 R12 K15 ["createElement"]
       95 GETUPVAL                         R13 3
       96 DUPTABLE                         R14 K30 [{["LayoutOrder"] = 1, ["tag"] = "col gap-medium size-full-0 auto-y padding-top-small"}]
       97 DUPTABLE                         R15 K34 [{"Title", "RoleDropdown", "AddFriendsButton"}]
       98 GETUPVAL                         R16 1
       99 GETTABLEKS                       R16 R16 K15 ["createElement"]
      101 GETUPVAL                         R17 4
      102 DUPTABLE                         R18 K37 [{["LayoutOrder"] = 1, ["tag"] = "auto-xy text-label-large content-emphasis", ["Text"]}]
      103 LOADK                            R21 K38 ["Heading"]
      104 LOADK                            R22 K39 ["ManageRole"]
      105 NAMECALL                         R19 R1 K40 ["getText"]
      107 CALL                             R19 3 1
      108 SETTABLEKS                       R19 R18 K36 ["Text"]
      110 CALL                             R16 2 1
      111 SETTABLEKS                       R16 R15 K31 ["Title"]
      113 GETUPVAL                         R16 1
      114 GETTABLEKS                       R16 R16 K15 ["createElement"]
      116 GETUPVAL                         R17 3
      117 DUPTABLE                         R18 K45 [{["LayoutOrder"] = 2, ["Size"], ["tag"] = "row align-y-center gap-small auto-y padding-medium stroke-standard stroke-emphasis radius-medium", ["onActivated"]}]
      118 GETIMPORT                        R19 K48 [UDim2.fromOffset]
      120 LOADN                            R20 240
      121 LOADN                            R21 0
      122 CALL                             R19 2 1
      123 SETTABLEKS                       R19 R18 K42 ["Size"]
      125 JUMPIFEQKNIL                     R5 ; [+5]
      127 NEWCLOSURE                       R19 P1
      128 CAPTURE                          VAL R5
      129 CAPTURE                          VAL R0
      130 JUMP                             ; [+1]
      131 LOADNIL                          R19
      132 SETTABLEKS                       R19 R18 K44 ["onActivated"]
      134 DUPTABLE                         R19 K51 [{"Icon", "Text", "Chevron"}]
      135 GETUPVAL                         R20 1
      136 GETTABLEKS                       R20 R20 K15 ["createElement"]
      138 GETUPVAL                         R21 5
      139 DUPTABLE                         R22 K55 [{["LayoutOrder"] = 1, ["name"], ["size"], ["style"]}]
      140 GETTABLEKS                       R24 R0 K56 ["PendingRoleIsPrivate"]
      142 JUMPIFNOT                        R24 ; [+4]
      143 GETUPVAL                         R23 6
      144 GETTABLEKS                       R23 R23 K57 ["LockClosed"]
      146 JUMP                             ; [+3]
      147 GETUPVAL                         R23 6
      148 GETTABLEKS                       R23 R23 K58 ["PersonRectangleHorizontalLine"]
      150 SETTABLEKS                       R23 R22 K52 ["name"]
      152 GETUPVAL                         R23 7
      153 GETTABLEKS                       R23 R23 K59 ["Small"]
      155 SETTABLEKS                       R23 R22 K53 ["size"]
      157 DUPTABLE                         R23 K63 [{["Color3"], ["Transparency"] = 0}]
      158 GETIMPORT                        R24 K65 [Color3.fromHex]
      160 GETUPVAL                         R25 8
      161 GETTABLEKS                       R26 R0 K66 ["PendingRoleColor"]
      163 CALL                             R25 1 -1
      164 CALL                             R24 -1 1
      165 SETTABLEKS                       R24 R23 K60 ["Color3"]
      167 SETTABLEKS                       R23 R22 K54 ["style"]
      169 CALL                             R20 2 1
      170 SETTABLEKS                       R20 R19 K49 ["Icon"]
      172 GETUPVAL                         R20 1
      173 GETTABLEKS                       R20 R20 K15 ["createElement"]
      175 GETUPVAL                         R21 4
      176 DUPTABLE                         R22 K68 [{["LayoutOrder"] = 2, ["tag"] = "grow auto-y text-body-medium text-align-x-left text-truncate-split content-default", ["Text"]}]
      177 SETTABLEKS                       R3 R22 K36 ["Text"]
      179 CALL                             R20 2 1
      180 SETTABLEKS                       R20 R19 K36 ["Text"]
      182 JUMPIFEQKNIL                     R5 ; [+18]
      184 GETUPVAL                         R20 1
      185 GETTABLEKS                       R20 R20 K15 ["createElement"]
      187 GETUPVAL                         R21 5
      188 DUPTABLE                         R22 K70 [{["LayoutOrder"] = 3, ["name"], ["size"]}]
      189 GETUPVAL                         R23 6
      190 GETTABLEKS                       R23 R23 K71 ["ChevronLargeDown"]
      192 SETTABLEKS                       R23 R22 K52 ["name"]
      194 GETUPVAL                         R23 7
      195 GETTABLEKS                       R23 R23 K59 ["Small"]
      197 SETTABLEKS                       R23 R22 K53 ["size"]
      199 CALL                             R20 2 1
      200 JUMP                             ; [+1]
      201 LOADNIL                          R20
      202 SETTABLEKS                       R20 R19 K50 ["Chevron"]
      204 CALL                             R16 3 1
      205 SETTABLEKS                       R16 R15 K32 ["RoleDropdown"]
      207 JUMPIFNOT                        R4 ; [+36]
      208 GETUPVAL                         R16 1
      209 GETTABLEKS                       R16 R16 K15 ["createElement"]
      211 GETUPVAL                         R17 9
      212 DUPTABLE                         R18 K75 [{["title"] = "", ["text"], ["LayoutOrder"] = 3}]
      213 LOADK                            R21 K76 ["Error"]
      214 LOADK                            R22 K77 ["EarlyTesterLimit"]
      215 NAMECALL                         R19 R1 K40 ["getText"]
      217 CALL                             R19 3 1
      218 SETTABLEKS                       R19 R18 K74 ["text"]
      220 GETUPVAL                         R19 1
      221 GETTABLEKS                       R19 R19 K15 ["createElement"]
      223 GETUPVAL                         R20 10
      224 DUPTABLE                         R21 K81 [{["text"], ["variant"], ["size"] = "Small", ["isDisabled"] = True, ["onActivated"]}]
      225 LOADK                            R24 K82 ["Button"]
      226 LOADK                            R25 K83 ["AddRoleMembers"]
      227 NAMECALL                         R22 R1 K40 ["getText"]
      229 CALL                             R22 3 1
      230 SETTABLEKS                       R22 R21 K74 ["text"]
      232 GETUPVAL                         R22 11
      233 GETTABLEKS                       R22 R22 K84 ["Standard"]
      235 SETTABLEKS                       R22 R21 K78 ["variant"]
      237 GETTABLEKS                       R22 R0 K85 ["OnOpenAddFriends"]
      239 SETTABLEKS                       R22 R21 K44 ["onActivated"]
      241 CALL                             R19 2 -1
      242 CALL                             R16 -1 1
      243 JUMP                             ; [+26]
      244 GETUPVAL                         R16 1
      245 GETTABLEKS                       R16 R16 K15 ["createElement"]
      247 GETUPVAL                         R17 10
      248 DUPTABLE                         R18 K86 [{["LayoutOrder"] = 3, ["text"], ["variant"], ["size"] = "Small", ["isDisabled"], ["onActivated"]}]
      249 LOADK                            R21 K82 ["Button"]
      250 LOADK                            R22 K83 ["AddRoleMembers"]
      251 NAMECALL                         R19 R1 K40 ["getText"]
      253 CALL                             R19 3 1
      254 SETTABLEKS                       R19 R18 K74 ["text"]
      256 GETUPVAL                         R19 11
      257 GETTABLEKS                       R19 R19 K84 ["Standard"]
      259 SETTABLEKS                       R19 R18 K78 ["variant"]
      261 GETTABLEKS                       R19 R0 K10 ["IsAddDisabled"]
      263 SETTABLEKS                       R19 R18 K79 ["isDisabled"]
      265 GETTABLEKS                       R19 R0 K85 ["OnOpenAddFriends"]
      267 SETTABLEKS                       R19 R18 K44 ["onActivated"]
      269 CALL                             R16 2 1
      270 SETTABLEKS                       R16 R15 K33 ["AddFriendsButton"]
      272 CALL                             R12 3 1
      273 SETTABLEKS                       R12 R11 K24 ["Header"]
      275 GETTABLEKS                       R13 R0 K87 ["SaveError"]
      277 JUMPIFEQKNIL                     R13 ; [+19]
      279 GETUPVAL                         R12 1
      280 GETTABLEKS                       R12 R12 K15 ["createElement"]
      282 GETUPVAL                         R13 4
      283 DUPTABLE                         R14 K89 [{["LayoutOrder"] = 2, ["tag"] = "auto-xy text-body-small text-wrap content-alert", ["Text"]}]
      284 GETTABLEKS                       R17 R0 K87 ["SaveError"]
      286 LOADK                            R19 K90 ["^(.-)%.(.+)$"]
      287 NAMECALL                         R17 R17 K91 ["match"]
      289 CALL                             R17 2 -1
      290 NAMECALL                         R15 R1 K40 ["getText"]
      292 CALL                             R15 -1 1
      293 SETTABLEKS                       R15 R14 K36 ["Text"]
      295 CALL                             R12 2 1
      296 JUMP                             ; [+1]
      297 LOADNIL                          R12
      298 SETTABLEKS                       R12 R11 K25 ["ErrorText"]
      300 LENGTH                           R13 R2
      301 LOADN                            R14 0
      302 JUMPIFNOTLT                      R14 R13 ; [+11]
      304 GETUPVAL                         R12 1
      305 GETTABLEKS                       R12 R12 K15 ["createElement"]
      307 GETUPVAL                         R13 12
      308 GETTABLEKS                       R13 R13 K92 ["Root"]
      310 DUPTABLE                         R14 K93 [{["LayoutOrder"] = 3}]
      311 MOVE                             R15 R7
      312 CALL                             R12 3 1
      313 JUMP                             ; [+68]
      314 GETUPVAL                         R12 1
      315 GETTABLEKS                       R12 R12 K15 ["createElement"]
      317 GETUPVAL                         R13 3
      318 DUPTABLE                         R14 K95 [{["LayoutOrder"] = 3, ["Size"], ["tag"] = "col align-x-center align-y-center gap-medium padding-x-large"}]
      319 GETIMPORT                        R15 K97 [UDim2.new]
      321 LOADN                            R16 1
      322 LOADN                            R17 0
      323 LOADN                            R18 0
      324 LOADN                            R19 260
      325 CALL                             R15 4 1
      326 SETTABLEKS                       R15 R14 K42 ["Size"]
      328 DUPTABLE                         R15 K101 [{"EmptyIcon", "EmptyTitle", "EmptySubtitle"}]
      329 GETUPVAL                         R16 1
      330 GETTABLEKS                       R16 R16 K15 ["createElement"]
      332 GETUPVAL                         R17 5
      333 DUPTABLE                         R18 K102 [{["LayoutOrder"] = 1, ["name"], ["size"]}]
      334 GETUPVAL                         R19 6
      335 GETTABLEKS                       R19 R19 K103 ["Person"]
      337 SETTABLEKS                       R19 R18 K52 ["name"]
      339 GETUPVAL                         R19 7
      340 GETTABLEKS                       R19 R19 K104 ["XXLarge"]
      342 SETTABLEKS                       R19 R18 K53 ["size"]
      344 CALL                             R16 2 1
      345 SETTABLEKS                       R16 R15 K98 ["EmptyIcon"]
      347 GETUPVAL                         R16 1
      348 GETTABLEKS                       R16 R16 K15 ["createElement"]
      350 GETUPVAL                         R17 4
      351 DUPTABLE                         R18 K106 [{["LayoutOrder"] = 2, ["tag"] = "auto-xy text-heading-small text-align-x-center", ["Text"]}]
      352 LOADK                            R21 K107 ["AudienceTabs"]
      353 LOADK                            R22 K108 ["NoEarlyTesters"]
      354 NAMECALL                         R19 R1 K40 ["getText"]
      356 CALL                             R19 3 1
      357 SETTABLEKS                       R19 R18 K36 ["Text"]
      359 CALL                             R16 2 1
      360 SETTABLEKS                       R16 R15 K99 ["EmptyTitle"]
      362 GETUPVAL                         R16 1
      363 GETTABLEKS                       R16 R16 K15 ["createElement"]
      365 GETUPVAL                         R17 4
      366 DUPTABLE                         R18 K110 [{["LayoutOrder"] = 3, ["tag"] = "auto-xy text-body-medium text-align-x-center", ["Text"]}]
      367 LOADK                            R21 K107 ["AudienceTabs"]
      368 LOADK                            R22 K111 ["GroupPlayTesterLimit"]
      369 DUPTABLE                         R23 K113 [{"maxNumPlayTesters"}]
      370 GETUPVAL                         R24 0
      371 SETTABLEKS                       R24 R23 K112 ["maxNumPlayTesters"]
      373 NAMECALL                         R19 R1 K40 ["getText"]
      375 CALL                             R19 4 1
      376 SETTABLEKS                       R19 R18 K36 ["Text"]
      378 CALL                             R16 2 1
      379 SETTABLEKS                       R16 R15 K100 ["EmptySubtitle"]
      381 CALL                             R12 3 1
      382 SETTABLEKS                       R12 R11 K26 ["MemberList"]
      384 CALL                             R8 3 -1
      385 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["React"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Packages"]
       22 GETTABLEKS                       R3 R3 K7 ["Foundation"]
       24 CALL                             R2 1 1
       25 GETTABLEKS                       R3 R2 K8 ["View"]
       27 GETTABLEKS                       R4 R2 K9 ["Text"]
       29 GETTABLEKS                       R5 R2 K10 ["Icon"]
       31 GETTABLEKS                       R6 R2 K11 ["Button"]
       33 GETTABLEKS                       R7 R2 K12 ["List"]
       35 GETTABLEKS                       R8 R2 K13 ["Tooltip"]
       37 GETTABLEKS                       R9 R2 K14 ["Enums"]
       39 GETTABLEKS                       R9 R9 K15 ["ButtonVariant"]
       41 GETTABLEKS                       R10 R2 K14 ["Enums"]
       43 GETTABLEKS                       R10 R10 K16 ["IconName"]
       45 GETTABLEKS                       R11 R2 K14 ["Enums"]
       47 GETTABLEKS                       R11 R11 K17 ["IconSize"]
       49 GETIMPORT                        R12 K4 [require]
       51 GETTABLEKS                       R13 R0 K18 ["Src"]
       53 GETTABLEKS                       R13 R13 K19 ["Components"]
       55 GETTABLEKS                       R13 R13 K20 ["EarlyTesters"]
       57 GETTABLEKS                       R13 R13 K21 ["EarlyTesterMemberRow"]
       59 CALL                             R12 1 1
       60 GETIMPORT                        R13 K4 [require]
       62 GETTABLEKS                       R14 R0 K18 ["Src"]
       64 GETTABLEKS                       R14 R14 K22 ["Controllers"]
       66 GETTABLEKS                       R14 R14 K23 ["EarlyTesterController"]
       68 CALL                             R13 1 1
       69 GETIMPORT                        R14 K4 [require]
       71 GETTABLEKS                       R15 R0 K18 ["Src"]
       73 GETTABLEKS                       R15 R15 K24 ["Types"]
       75 CALL                             R14 1 1
       76 GETIMPORT                        R15 K4 [require]
       78 GETTABLEKS                       R16 R0 K18 ["Src"]
       80 GETTABLEKS                       R16 R16 K25 ["Util"]
       82 GETTABLEKS                       R16 R16 K26 ["GetGroupRoleColor"]
       84 CALL                             R15 1 1
       85 GETTABLEKS                       R16 R13 K27 ["MAX_EARLY_TESTER_MEMBERS"]
       87 DUPCLOSURE                       R17 K28 [PROTO_2]
       88 CAPTURE                          VAL R16
       89 CAPTURE                          VAL R1
       90 CAPTURE                          VAL R12
       91 CAPTURE                          VAL R3
       92 CAPTURE                          VAL R4
       93 CAPTURE                          VAL R5
       94 CAPTURE                          VAL R10
       95 CAPTURE                          VAL R11
       96 CAPTURE                          VAL R15
       97 CAPTURE                          VAL R8
       98 CAPTURE                          VAL R6
       99 CAPTURE                          VAL R9
      100 CAPTURE                          VAL R7
      101 RETURN                           R17 1
