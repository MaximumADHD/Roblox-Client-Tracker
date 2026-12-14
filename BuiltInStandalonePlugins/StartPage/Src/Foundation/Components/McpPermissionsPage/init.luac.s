PROTO_0:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["Plugin"]
        2 LOADK                            R5 K1 ["McpPermissions.%*"]
        3 MOVE                             R7 R0
        4 NAMECALL                         R5 R5 K2 ["format"]
        6 CALL                             R5 2 1
        7 MOVE                             R6 R1
        8 NAMECALL                         R2 R2 K3 ["getText"]
       10 CALL                             R2 4 -1
       11 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+3]
        2 NEWTABLE                         R0 0 0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 LOADK                            R2 K0 ["Plugin"]
        7 LOADK                            R3 K1 ["McpServer.TabMcp"]
        8 NAMECALL                         R0 R0 K2 ["getText"]
       10 CALL                             R0 3 1
       11 GETUPVAL                         R1 1
       12 LOADK                            R3 K0 ["Plugin"]
       13 LOADK                            R4 K3 ["McpServer.TabPermissions"]
       14 NAMECALL                         R1 R1 K2 ["getText"]
       16 CALL                             R1 3 1
       17 NEWTABLE                         R2 0 2
       19 DUPTABLE                         R3 K7 [{["Key"] = "Mcp", ["Title"]}]
       20 SETTABLEKS                       R0 R3 K6 ["Title"]
       22 DUPTABLE                         R4 K9 [{["Key"] = "Permissions", ["Title"]}]
       23 SETTABLEKS                       R1 R4 K6 ["Title"]
       25 SETLIST                          R2 R3 2 [1]
       27 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 GETTABLE                         R2 R3 R0
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["useContext"]
        7 GETUPVAL                         R3 2
        8 CALL                             R2 1 1
        9 JUMPIFNOT                        R2 ; [+3]
       10 GETTABLEKS                       R3 R2 K2 ["selectedCreator"]
       12 JUMP                             ; [+13]
       13 DUPTABLE                         R3 K7 [{["creatorType"], ["id"], ["name"] = ""}]
       14 GETIMPORT                        R4 K11 [Enum.CreatorType.User]
       16 SETTABLEKS                       R4 R3 K3 ["creatorType"]
       18 GETUPVAL                         R4 3
       19 GETTABLEKS                       R4 R4 K12 ["StudioService"]
       21 NAMECALL                         R4 R4 K13 ["GetUserId"]
       23 CALL                             R4 1 1
       24 SETTABLEKS                       R4 R3 K4 ["id"]
       26 GETUPVAL                         R4 4
       27 MOVE                             R5 R3
       28 GETUPVAL                         R6 5
       29 CALL                             R4 2 1
       30 NEWCLOSURE                       R5 P0
       31 CAPTURE                          VAL R1
       32 LOADB                            R6 0
       33 GETTABLEKS                       R7 R4 K14 ["status"]
       35 JUMPIFNOTEQKS                    R7 K15 ["ready"] ; [+4]
       37 GETTABLEKS                       R7 R4 K16 ["isSaving"]
       39 NOT                              R6 R7
       40 LOADK                            R7 K6 [""]
       41 GETTABLEKS                       R8 R4 K17 ["saveFailed"]
       43 JUMPIFNOT                        R8 ; [+59]
       44 GETTABLEKS                       R8 R4 K18 ["unreadableExperiences"]
       46 GETIMPORT                        R9 K21 [table.concat]
       48 MOVE                             R10 R8
       49 LOADK                            R11 K22 [", "]
       50 LOADN                            R12 1
       51 LENGTH                           R14 R8
       52 FASTCALL2K                       MATH_MIN R14 K23 ; [+4]
       54 LOADK                            R15 K23 [3]
       55 GETIMPORT                        R13 K26 [math.min]
       57 CALL                             R13 2 1
       58 CALL                             R9 4 1
       59 LENGTH                           R10 R8
       60 JUMPIFNOTEQKN                    R10 K27 [0] ; [+9]
       62 LOADK                            R12 K28 ["Plugin"]
       63 LOADK                            R13 K29 ["McpPermissions.SaveFailed"]
       64 LOADNIL                          R14
       65 NAMECALL                         R10 R1 K30 ["getText"]
       67 CALL                             R10 4 1
       68 MOVE                             R7 R10
       69 JUMP                             ; [+33]
       70 LENGTH                           R10 R8
       71 LOADN                            R11 3
       72 JUMPIFNOTLT                      R11 R10 ; [+20]
       74 DUPTABLE                         R10 K33 [{"names", "count"}]
       75 SETTABLEKS                       R9 R10 K31 ["names"]
       77 LENGTH                           R13 R8
       78 SUBK                             R12 R13 K23 [3]
       79 FASTCALL1                        TOSTRING R12 ; [+2]
       80 GETIMPORT                        R11 K35 [tostring]
       82 CALL                             R11 1 1
       83 SETTABLEKS                       R11 R10 K32 ["count"]
       85 LOADK                            R13 K28 ["Plugin"]
       86 LOADK                            R14 K36 ["McpPermissions.SaveFailedUnreadableMore"]
       87 MOVE                             R15 R10
       88 NAMECALL                         R11 R1 K30 ["getText"]
       90 CALL                             R11 4 1
       91 MOVE                             R7 R11
       92 JUMP                             ; [+10]
       93 DUPTABLE                         R10 K37 [{"names"}]
       94 SETTABLEKS                       R9 R10 K31 ["names"]
       96 LOADK                            R13 K28 ["Plugin"]
       97 LOADK                            R14 K38 ["McpPermissions.SaveFailedUnreadable"]
       98 MOVE                             R15 R10
       99 NAMECALL                         R11 R1 K30 ["getText"]
      101 CALL                             R11 4 1
      102 MOVE                             R7 R11
      103 GETUPVAL                         R8 6
      104 CALL                             R8 0 1
      105 GETUPVAL                         R9 1
      106 GETTABLEKS                       R9 R9 K39 ["useState"]
      108 LOADK                            R10 K40 ["Mcp"]
      109 CALL                             R9 1 2
      110 NOT                              R11 R8
      111 JUMPIF                           R11 ; [+4]
      112 JUMPIFEQKS                       R9 K41 ["Permissions"] ; [+2]
      114 LOADB                            R11 0 +1
      115 LOADB                            R11 1
      116 JUMPIFNOT                        R8 ; [+2]
      117 LOADN                            R12 3
      118 JUMP                             ; [+1]
      119 LOADN                            R12 2
      120 GETUPVAL                         R13 1
      121 GETTABLEKS                       R13 R13 K42 ["useMemo"]
      123 NEWCLOSURE                       R14 P1
      124 CAPTURE                          VAL R8
      125 CAPTURE                          VAL R1
      126 NEWTABLE                         R15 0 2
      128 MOVE                             R16 R1
      129 MOVE                             R17 R8
      130 SETLIST                          R15 R16 2 [1]
      132 CALL                             R13 2 1
      133 GETUPVAL                         R14 1
      134 GETTABLEKS                       R14 R14 K43 ["useCallback"]
      136 NEWCLOSURE                       R15 P2
      137 CAPTURE                          VAL R10
      138 CAPTURE                          UPVAL U7
      139 NEWTABLE                         R16 0 0
      141 CALL                             R14 2 1
      142 GETUPVAL                         R15 8
      143 GETUPVAL                         R16 9
      144 DUPTABLE                         R17 K47 [{["tag"] = "col gap-medium size-full padding-x-xxlarge padding-top-small", ["testId"]}]
      145 GETUPVAL                         R18 10
      146 GETTABLEKS                       R18 R18 K48 ["Page"]
      148 SETTABLEKS                       R18 R17 K46 ["testId"]
      150 DUPTABLE                         R18 K56 [{"Header", "Tabs", "McpScroll", "Subheader", "Scroll", "Divider", "Footer"}]
      151 GETUPVAL                         R19 8
      152 GETUPVAL                         R20 11
      153 DUPTABLE                         R21 K60 [{["title"], ["LayoutOrder"] = 1}]
      154 LOADK                            R24 K28 ["Plugin"]
      155 LOADK                            R25 K61 ["PageMenu.BackgroundAgents"]
      156 NAMECALL                         R22 R1 K30 ["getText"]
      158 CALL                             R22 3 1
      159 SETTABLEKS                       R22 R21 K57 ["title"]
      161 CALL                             R19 2 1
      162 SETTABLEKS                       R19 R18 K49 ["Header"]
      164 JUMPIFNOT                        R8 ; [+11]
      165 GETUPVAL                         R19 8
      166 GETUPVAL                         R20 12
      167 DUPTABLE                         R21 K66 [{["tabs"], ["defaultSelectedTab"], ["onTabSelected"], ["LayoutOrder"] = 2}]
      168 SETTABLEKS                       R13 R21 K62 ["tabs"]
      170 SETTABLEKS                       R9 R21 K63 ["defaultSelectedTab"]
      172 SETTABLEKS                       R14 R21 K64 ["onTabSelected"]
      174 CALL                             R19 2 1
      175 JUMP                             ; [+1]
      176 LOADNIL                          R19
      177 SETTABLEKS                       R19 R18 K50 ["Tabs"]
      179 JUMPIFNOT                        R8 ; [+29]
      180 GETUPVAL                         R19 8
      181 GETUPVAL                         R20 13
      182 DUPTABLE                         R21 K71 [{["tag"] = "col fill size-full-0", ["scroll"], ["layout"], ["Visible"], ["LayoutOrder"]}]
      183 GETUPVAL                         R22 14
      184 SETTABLEKS                       R22 R21 K68 ["scroll"]
      186 GETUPVAL                         R22 15
      187 SETTABLEKS                       R22 R21 K69 ["layout"]
      189 NOT                              R22 R11
      190 SETTABLEKS                       R22 R21 K70 ["Visible"]
      192 SETTABLEKS                       R12 R21 K58 ["LayoutOrder"]
      194 DUPTABLE                         R22 K73 [{"Content"}]
      195 GETUPVAL                         R23 8
      196 GETUPVAL                         R24 9
      197 DUPTABLE                         R25 K75 [{["tag"] = "col size-full-0 auto-y padding-bottom-medium padding-right-medium"}]
      198 DUPTABLE                         R26 K77 [{"Card"}]
      199 GETUPVAL                         R27 8
      200 GETUPVAL                         R28 16
      201 CALL                             R27 1 1
      202 SETTABLEKS                       R27 R26 K76 ["Card"]
      204 CALL                             R23 3 1
      205 SETTABLEKS                       R23 R22 K72 ["Content"]
      207 CALL                             R19 3 1
      208 JUMP                             ; [+1]
      209 LOADNIL                          R19
      210 SETTABLEKS                       R19 R18 K51 ["McpScroll"]
      212 GETUPVAL                         R19 8
      213 GETUPVAL                         R20 17
      214 DUPTABLE                         R21 K80 [{["tag"] = "size-full-0 auto-y text-heading-small text-align-x-left content-emphasis", ["Text"], ["Visible"], ["LayoutOrder"]}]
      215 LOADK                            R24 K28 ["Plugin"]
      216 LOADK                            R25 K81 ["McpPermissions.Subheader"]
      217 LOADNIL                          R26
      218 NAMECALL                         R22 R1 K30 ["getText"]
      220 CALL                             R22 4 1
      221 SETTABLEKS                       R22 R21 K79 ["Text"]
      223 SETTABLEKS                       R11 R21 K70 ["Visible"]
      225 SETTABLEKS                       R12 R21 K58 ["LayoutOrder"]
      227 CALL                             R19 2 1
      228 SETTABLEKS                       R19 R18 K52 ["Subheader"]
      230 GETUPVAL                         R19 8
      231 GETUPVAL                         R20 13
      232 DUPTABLE                         R21 K71 [{["tag"] = "col fill size-full-0", ["scroll"], ["layout"], ["Visible"], ["LayoutOrder"]}]
      233 GETUPVAL                         R22 14
      234 SETTABLEKS                       R22 R21 K68 ["scroll"]
      236 GETUPVAL                         R22 15
      237 SETTABLEKS                       R22 R21 K69 ["layout"]
      239 SETTABLEKS                       R11 R21 K70 ["Visible"]
      241 ADDK                             R22 R12 K59 [1]
      242 SETTABLEKS                       R22 R21 K58 ["LayoutOrder"]
      244 DUPTABLE                         R22 K73 [{"Content"}]
      245 GETUPVAL                         R23 8
      246 GETUPVAL                         R24 9
      247 DUPTABLE                         R25 K83 [{["tag"] = "col gap-xlarge size-full-0 auto-y padding-bottom-medium padding-right-medium"}]
      248 DUPTABLE                         R26 K85 [{"Body"}]
      249 GETUPVAL                         R27 8
      250 GETUPVAL                         R28 18
      251 DUPTABLE                         R29 K88 [{"permissions", "creator"}]
      252 SETTABLEKS                       R4 R29 K86 ["permissions"]
      254 SETTABLEKS                       R3 R29 K87 ["creator"]
      256 CALL                             R27 2 1
      257 SETTABLEKS                       R27 R26 K84 ["Body"]
      259 CALL                             R23 3 1
      260 SETTABLEKS                       R23 R22 K72 ["Content"]
      262 CALL                             R19 3 1
      263 SETTABLEKS                       R19 R18 K53 ["Scroll"]
      265 GETUPVAL                         R19 8
      266 GETUPVAL                         R20 19
      267 DUPTABLE                         R21 K89 [{"Visible", "LayoutOrder"}]
      268 SETTABLEKS                       R11 R21 K70 ["Visible"]
      270 ADDK                             R22 R12 K65 [2]
      271 SETTABLEKS                       R22 R21 K58 ["LayoutOrder"]
      273 CALL                             R19 2 1
      274 SETTABLEKS                       R19 R18 K54 ["Divider"]
      276 GETUPVAL                         R19 8
      277 GETUPVAL                         R20 9
      278 DUPTABLE                         R21 K91 [{["tag"] = "row align-y-center gap-small size-full-0 auto-y padding-y-medium", ["Visible"], ["LayoutOrder"]}]
      279 SETTABLEKS                       R11 R21 K70 ["Visible"]
      281 ADDK                             R22 R12 K23 [3]
      282 SETTABLEKS                       R22 R21 K58 ["LayoutOrder"]
      284 DUPTABLE                         R22 K95 [{"Status", "Cancel", "Save"}]
      285 GETUPVAL                         R23 8
      286 GETUPVAL                         R24 9
      287 DUPTABLE                         R25 K97 [{["tag"] = "col grow size-0-0 auto-y", ["LayoutOrder"] = 1}]
      288 DUPTABLE                         R26 K100 [{"SaveFailed", "Saving"}]
      289 JUMPIFEQKS                       R7 K6 [""] ; [+23]
      291 GETUPVAL                         R27 8
      292 GETUPVAL                         R28 20
      293 DUPTABLE                         R29 K104 [{["variant"], ["severity"], ["text"], ["testId"], ["LayoutOrder"] = 1}]
      294 GETUPVAL                         R30 21
      295 GETTABLEKS                       R30 R30 K105 ["Feedback"]
      297 SETTABLEKS                       R30 R29 K101 ["variant"]
      299 GETUPVAL                         R30 22
      300 GETTABLEKS                       R30 R30 K106 ["Error"]
      302 SETTABLEKS                       R30 R29 K102 ["severity"]
      304 SETTABLEKS                       R7 R29 K103 ["text"]
      306 GETUPVAL                         R30 10
      307 GETTABLEKS                       R30 R30 K98 ["SaveFailed"]
      309 SETTABLEKS                       R30 R29 K46 ["testId"]
      311 CALL                             R27 2 1
      312 JUMP                             ; [+1]
      313 LOADNIL                          R27
      314 SETTABLEKS                       R27 R26 K98 ["SaveFailed"]
      316 GETTABLEKS                       R28 R4 K16 ["isSaving"]
      318 JUMPIFNOT                        R28 ; [+18]
      319 GETUPVAL                         R27 8
      320 GETUPVAL                         R28 17
      321 DUPTABLE                         R29 K108 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted", ["Text"], ["testId"], ["LayoutOrder"] = 2}]
      322 LOADK                            R32 K28 ["Plugin"]
      323 LOADK                            R33 K109 ["McpPermissions.Saving"]
      324 LOADNIL                          R34
      325 NAMECALL                         R30 R1 K30 ["getText"]
      327 CALL                             R30 4 1
      328 SETTABLEKS                       R30 R29 K79 ["Text"]
      330 GETUPVAL                         R30 10
      331 GETTABLEKS                       R30 R30 K99 ["Saving"]
      333 SETTABLEKS                       R30 R29 K46 ["testId"]
      335 CALL                             R27 2 1
      336 JUMP                             ; [+1]
      337 LOADNIL                          R27
      338 SETTABLEKS                       R27 R26 K99 ["Saving"]
      340 CALL                             R23 3 1
      341 SETTABLEKS                       R23 R22 K92 ["Status"]
      343 GETUPVAL                         R23 8
      344 GETUPVAL                         R24 23
      345 DUPTABLE                         R25 K113 [{["text"], ["size"], ["variant"], ["isDisabled"], ["onActivated"], ["testId"], ["LayoutOrder"] = 2}]
      346 LOADK                            R28 K28 ["Plugin"]
      347 LOADK                            R29 K114 ["McpPermissions.Cancel"]
      348 LOADNIL                          R30
      349 NAMECALL                         R26 R1 K30 ["getText"]
      351 CALL                             R26 4 1
      352 SETTABLEKS                       R26 R25 K103 ["text"]
      354 GETUPVAL                         R26 24
      355 GETTABLEKS                       R26 R26 K115 ["Small"]
      357 SETTABLEKS                       R26 R25 K110 ["size"]
      359 GETUPVAL                         R26 25
      360 GETTABLEKS                       R26 R26 K116 ["Standard"]
      362 SETTABLEKS                       R26 R25 K101 ["variant"]
      364 NOT                              R26 R6
      365 JUMPIF                           R26 ; [+3]
      366 GETTABLEKS                       R27 R4 K117 ["isDirty"]
      368 NOT                              R26 R27
      369 SETTABLEKS                       R26 R25 K111 ["isDisabled"]
      371 GETTABLEKS                       R26 R4 K118 ["cancel"]
      373 SETTABLEKS                       R26 R25 K112 ["onActivated"]
      375 GETUPVAL                         R26 10
      376 GETTABLEKS                       R26 R26 K119 ["CancelButton"]
      378 SETTABLEKS                       R26 R25 K46 ["testId"]
      380 CALL                             R23 2 1
      381 SETTABLEKS                       R23 R22 K93 ["Cancel"]
      383 GETUPVAL                         R23 8
      384 GETUPVAL                         R24 23
      385 DUPTABLE                         R25 K121 [{["text"], ["size"], ["variant"], ["isDisabled"], ["isLoading"], ["onActivated"], ["testId"], ["LayoutOrder"] = 3}]
      386 LOADK                            R28 K28 ["Plugin"]
      387 LOADK                            R29 K122 ["McpPermissions.Save"]
      388 LOADNIL                          R30
      389 NAMECALL                         R26 R1 K30 ["getText"]
      391 CALL                             R26 4 1
      392 SETTABLEKS                       R26 R25 K103 ["text"]
      394 GETUPVAL                         R26 24
      395 GETTABLEKS                       R26 R26 K115 ["Small"]
      397 SETTABLEKS                       R26 R25 K110 ["size"]
      399 GETUPVAL                         R26 25
      400 GETTABLEKS                       R26 R26 K123 ["Emphasis"]
      402 SETTABLEKS                       R26 R25 K101 ["variant"]
      404 GETTABLEKS                       R27 R4 K124 ["canSave"]
      406 NOT                              R26 R27
      407 SETTABLEKS                       R26 R25 K111 ["isDisabled"]
      409 GETTABLEKS                       R26 R4 K16 ["isSaving"]
      411 SETTABLEKS                       R26 R25 K120 ["isLoading"]
      413 GETTABLEKS                       R26 R4 K125 ["save"]
      415 SETTABLEKS                       R26 R25 K112 ["onActivated"]
      417 GETUPVAL                         R26 10
      418 GETTABLEKS                       R26 R26 K126 ["SaveButton"]
      420 SETTABLEKS                       R26 R25 K46 ["testId"]
      422 CALL                             R23 2 1
      423 SETTABLEKS                       R23 R22 K94 ["Save"]
      425 CALL                             R19 3 1
      426 SETTABLEKS                       R19 R18 K55 ["Footer"]
      428 CALL                             R15 3 -1
      429 RETURN                           R15 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["ContextServices"]
       23 GETTABLEKS                       R3 R3 K10 ["Localization"]
       25 GETIMPORT                        R4 K5 [require]
       27 GETTABLEKS                       R5 R0 K11 ["Src"]
       29 GETTABLEKS                       R5 R5 K12 ["Util"]
       31 GETTABLEKS                       R5 R5 K13 ["Foundation"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K5 [require]
       36 GETTABLEKS                       R6 R0 K11 ["Src"]
       38 GETTABLEKS                       R6 R6 K13 ["Foundation"]
       40 GETTABLEKS                       R6 R6 K14 ["Components"]
       42 GETTABLEKS                       R6 R6 K15 ["McpServerTab"]
       44 CALL                             R5 1 1
       45 GETIMPORT                        R6 K5 [require]
       47 GETTABLEKS                       R7 R0 K11 ["Src"]
       49 GETTABLEKS                       R7 R7 K13 ["Foundation"]
       51 GETTABLEKS                       R7 R7 K14 ["Components"]
       53 GETTABLEKS                       R7 R7 K16 ["PageHeader"]
       55 CALL                             R6 1 1
       56 GETIMPORT                        R7 K5 [require]
       58 GETTABLEKS                       R8 R0 K11 ["Src"]
       60 GETTABLEKS                       R8 R8 K13 ["Foundation"]
       62 GETTABLEKS                       R8 R8 K14 ["Components"]
       64 GETTABLEKS                       R8 R8 K17 ["PillTabs"]
       66 CALL                             R7 1 1
       67 GETIMPORT                        R8 K5 [require]
       69 GETTABLEKS                       R9 R0 K11 ["Src"]
       71 GETTABLEKS                       R9 R9 K18 ["Contexts"]
       73 GETTABLEKS                       R9 R9 K19 ["SelectedCreator"]
       75 CALL                             R8 1 1
       76 GETIMPORT                        R9 K5 [require]
       78 GETTABLEKS                       R10 R0 K11 ["Src"]
       80 GETTABLEKS                       R10 R10 K12 ["Util"]
       82 GETTABLEKS                       R10 R10 K20 ["Services"]
       84 CALL                             R9 1 1
       85 GETIMPORT                        R10 K5 [require]
       87 GETTABLEKS                       R11 R0 K11 ["Src"]
       89 GETTABLEKS                       R11 R11 K21 ["Types"]
       91 CALL                             R10 1 1
       92 GETIMPORT                        R11 K5 [require]
       94 GETTABLEKS                       R12 R0 K11 ["Src"]
       96 GETTABLEKS                       R12 R12 K22 ["Hooks"]
       98 GETTABLEKS                       R12 R12 K23 ["useAgentPermissions"]
      100 CALL                             R11 1 1
      101 GETIMPORT                        R12 K5 [require]
      103 GETTABLEKS                       R13 R0 K11 ["Src"]
      105 GETTABLEKS                       R13 R13 K24 ["SharedFlags"]
      107 GETTABLEKS                       R13 R13 K25 ["getFFlagStudioAssistantPermissionsHideNetwork"]
      109 CALL                             R12 1 1
      110 CALL                             R12 0 1
      111 GETIMPORT                        R13 K5 [require]
      113 GETTABLEKS                       R14 R0 K11 ["Src"]
      115 GETTABLEKS                       R14 R14 K24 ["SharedFlags"]
      117 GETTABLEKS                       R14 R14 K26 ["getFFlagStudioStartPageMcpServerTab"]
      119 CALL                             R13 1 1
      120 GETIMPORT                        R14 K5 [require]
      122 GETIMPORT                        R15 K1 [script]
      124 GETTABLEKS                       R15 R15 K27 ["McpPermissionsBody"]
      126 CALL                             R14 1 1
      127 GETIMPORT                        R15 K5 [require]
      129 GETIMPORT                        R16 K1 [script]
      131 GETTABLEKS                       R16 R16 K28 ["TestIds"]
      133 CALL                             R15 1 1
      134 GETTABLEKS                       R16 R4 K29 ["Alert"]
      136 GETTABLEKS                       R17 R4 K30 ["Button"]
      138 GETTABLEKS                       R18 R4 K31 ["Divider"]
      140 GETTABLEKS                       R19 R4 K32 ["ScrollView"]
      142 GETTABLEKS                       R20 R4 K33 ["Text"]
      144 GETTABLEKS                       R21 R4 K34 ["View"]
      146 GETTABLEKS                       R22 R4 K35 ["Enums"]
      148 GETTABLEKS                       R22 R22 K36 ["AlertSeverity"]
      150 GETTABLEKS                       R23 R4 K35 ["Enums"]
      152 GETTABLEKS                       R23 R23 K37 ["AlertVariant"]
      154 GETTABLEKS                       R24 R4 K35 ["Enums"]
      156 GETTABLEKS                       R24 R24 K38 ["ButtonSize"]
      158 GETTABLEKS                       R25 R4 K35 ["Enums"]
      160 GETTABLEKS                       R25 R25 K39 ["ButtonVariant"]
      162 GETTABLEKS                       R26 R1 K40 ["createElement"]
      164 DUPTABLE                         R27 K45 [{"CanvasSize", "AutomaticCanvasSize", "ScrollingDirection", "VerticalScrollBarInset"}]
      165 GETIMPORT                        R28 K48 [UDim2.fromOffset]
      167 LOADN                            R29 0
      168 LOADN                            R30 0
      169 CALL                             R28 2 1
      170 SETTABLEKS                       R28 R27 K41 ["CanvasSize"]
      172 GETIMPORT                        R28 K52 [Enum.AutomaticSize.Y]
      174 SETTABLEKS                       R28 R27 K42 ["AutomaticCanvasSize"]
      176 GETIMPORT                        R28 K53 [Enum.ScrollingDirection.Y]
      178 SETTABLEKS                       R28 R27 K43 ["ScrollingDirection"]
      180 GETIMPORT                        R28 K56 [Enum.ScrollBarInset.Always]
      182 SETTABLEKS                       R28 R27 K44 ["VerticalScrollBarInset"]
      184 DUPTABLE                         R28 K59 [{"SortOrder", "FillDirection"}]
      185 GETIMPORT                        R29 K61 [Enum.SortOrder.LayoutOrder]
      187 SETTABLEKS                       R29 R28 K57 ["SortOrder"]
      189 GETIMPORT                        R29 K63 [Enum.FillDirection.Vertical]
      191 SETTABLEKS                       R29 R28 K58 ["FillDirection"]
      193 NEWTABLE                         R29 0 2
      195 LOADK                            R30 K64 ["Mcp"]
      196 LOADK                            R31 K65 ["Permissions"]
      197 SETLIST                          R29 R30 2 [1]
      199 DUPCLOSURE                       R30 K66 [PROTO_3]
      200 CAPTURE                          VAL R3
      201 CAPTURE                          VAL R1
      202 CAPTURE                          VAL R8
      203 CAPTURE                          VAL R9
      204 CAPTURE                          VAL R11
      205 CAPTURE                          VAL R12
      206 CAPTURE                          VAL R13
      207 CAPTURE                          VAL R29
      208 CAPTURE                          VAL R26
      209 CAPTURE                          VAL R21
      210 CAPTURE                          VAL R15
      211 CAPTURE                          VAL R6
      212 CAPTURE                          VAL R7
      213 CAPTURE                          VAL R19
      214 CAPTURE                          VAL R27
      215 CAPTURE                          VAL R28
      216 CAPTURE                          VAL R5
      217 CAPTURE                          VAL R20
      218 CAPTURE                          VAL R14
      219 CAPTURE                          VAL R18
      220 CAPTURE                          VAL R16
      221 CAPTURE                          VAL R23
      222 CAPTURE                          VAL R22
      223 CAPTURE                          VAL R17
      224 CAPTURE                          VAL R24
      225 CAPTURE                          VAL R25
      226 RETURN                           R30 1
