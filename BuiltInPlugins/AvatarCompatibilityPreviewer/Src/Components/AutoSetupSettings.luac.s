PROTO_0:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["createElement"]
        7 GETUPVAL                         R3 2
        8 DUPTABLE                         R4 K6 [{["Size"], ["tag"] = "row align-y-center gap-small auto-y", ["LayoutOrder"]}]
        9 GETIMPORT                        R5 K9 [UDim2.fromOffset]
       11 GETTABLEKS                       R6 R0 K10 ["width"]
       13 LOADN                            R7 0
       14 CALL                             R5 2 1
       15 SETTABLEKS                       R5 R4 K2 ["Size"]
       17 GETTABLEKS                       R5 R0 K5 ["LayoutOrder"]
       19 SETTABLEKS                       R5 R4 K5 ["LayoutOrder"]
       21 DUPTABLE                         R5 K13 [{"Radio", "Description"}]
       22 GETUPVAL                         R6 1
       23 GETTABLEKS                       R6 R6 K1 ["createElement"]
       25 GETUPVAL                         R7 3
       26 GETTABLEKS                       R7 R7 K14 ["Item"]
       28 DUPTABLE                         R8 K19 [{["value"], ["label"], ["size"], ["LayoutOrder"] = 1}]
       29 GETTABLEKS                       R9 R0 K20 ["option"]
       31 GETTABLEKS                       R9 R9 K15 ["value"]
       33 SETTABLEKS                       R9 R8 K15 ["value"]
       35 LOADK                            R11 K21 ["AutoSetupOptions"]
       36 GETTABLEKS                       R12 R0 K20 ["option"]
       38 GETTABLEKS                       R12 R12 K22 ["labelKey"]
       40 NAMECALL                         R9 R1 K23 ["getText"]
       42 CALL                             R9 3 1
       43 SETTABLEKS                       R9 R8 K16 ["label"]
       45 GETUPVAL                         R9 4
       46 GETTABLEKS                       R9 R9 K24 ["XSmall"]
       48 SETTABLEKS                       R9 R8 K17 ["size"]
       50 CALL                             R6 2 1
       51 SETTABLEKS                       R6 R5 K11 ["Radio"]
       53 GETUPVAL                         R6 1
       54 GETTABLEKS                       R6 R6 K1 ["createElement"]
       56 GETUPVAL                         R7 5
       57 DUPTABLE                         R8 K28 [{["tag"] = "fill size-0-0 auto-y text-body-small text-wrap text-align-x-right content-muted", ["Text"], ["LayoutOrder"] = 2}]
       58 LOADK                            R11 K21 ["AutoSetupOptions"]
       59 GETTABLEKS                       R12 R0 K20 ["option"]
       61 GETTABLEKS                       R12 R12 K29 ["descriptionKey"]
       63 NAMECALL                         R9 R1 K23 ["getText"]
       65 CALL                             R9 3 1
       66 SETTABLEKS                       R9 R8 K26 ["Text"]
       68 CALL                             R6 2 1
       69 SETTABLEKS                       R6 R5 K12 ["Description"]
       71 CALL                             R2 3 -1
       72 RETURN                           R2 -1

PROTO_1:
        0 JUMPIFNOTEQKS                    R1 K0 ["EnableCaging"] ; [+7]
        2 GETTABLEKS                       R2 R0 K1 ["toggle"]
        4 GETTABLEKS                       R2 R2 K2 ["enableCaging"]
        6 CALL                             R2 0 0
        7 RETURN                           R0 0
        8 JUMPIFNOTEQKS                    R1 K3 ["EnableR15Split"] ; [+7]
       10 GETTABLEKS                       R2 R0 K1 ["toggle"]
       12 GETTABLEKS                       R2 R2 K4 ["enableR15Split"]
       14 CALL                             R2 0 0
       15 RETURN                           R0 0
       16 JUMPIFNOTEQKS                    R1 K5 ["EnableFACSShim"] ; [+7]
       18 GETTABLEKS                       R2 R0 K1 ["toggle"]
       20 GETTABLEKS                       R2 R2 K6 ["enableFACSShim"]
       22 CALL                             R2 0 0
       23 RETURN                           R0 0
       24 JUMPIFNOTEQKS                    R1 K7 ["EnableImproveFacialCaging"] ; [+6]
       26 GETTABLEKS                       R2 R0 K1 ["toggle"]
       28 GETTABLEKS                       R2 R2 K8 ["enableImproveFacialCaging"]
       30 CALL                             R2 0 0
       31 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["detectPresence"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["model"]
        6 CALL                             R0 1 -1
        7 RETURN                           R0 -1

PROTO_3:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETTABLE                         R7 R0 R6
        7 JUMPIFNOT                        R7 ; [+15]
        8 MOVE                             R8 R1
        9 GETUPVAL                         R9 1
       10 LOADK                            R11 K0 ["AutoSetupOptions"]
       11 LOADK                            R12 K1 ["Requirement%*"]
       12 MOVE                             R14 R6
       13 NAMECALL                         R12 R12 K2 ["format"]
       15 CALL                             R12 2 1
       16 NAMECALL                         R9 R9 K3 ["getText"]
       18 CALL                             R9 3 -1
       19 FASTCALL                         TABLE_INSERT ; [+2]
       20 GETIMPORT                        R7 K6 [table.insert]
       22 CALL                             R7 -1 0
       23 FORGLOOP                         R2 2 ; [-18]
       25 GETIMPORT                        R2 K8 [table.concat]
       27 MOVE                             R3 R1
       28 LOADK                            R4 K9 [", "]
       29 CALL                             R2 2 -1
       30 RETURN                           R2 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R0 2 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["openAutoSetupOptions"]
        2 NAMECALL                         R0 R0 K1 ["report"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_6:
        0 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["set"]
        3 GETTABLEKS                       R1 R1 K1 ["pipelineMode"]
        5 JUMPIFNOTEQKS                    R0 K2 ["ChooseStages"] ; [+3]
        7 LOADK                            R2 K2 ["ChooseStages"]
        8 JUMP                             ; [+1]
        9 LOADK                            R2 K3 ["FullSetup"]
       10 CALL                             R1 1 0
       11 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["set"]
        3 GETTABLEKS                       R1 R1 K1 ["setupType"]
        5 FASTCALL1                        TONUMBER R0 ; [+3]
        6 MOVE                             R4 R0
        7 GETIMPORT                        R3 K4 [tonumber]
        9 CALL                             R3 1 1
       10 ORK                              R2 R3 K2 [1]
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 FASTCALL1                        TONUMBER R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [tonumber]
        5 CALL                             R2 1 1
        6 JUMPIF                           R2 ; [+3]
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K2 ["Standard"]
       10 CALL                             R1 1 0
       11 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 2
        8 NAMECALL                         R2 R2 K2 ["use"]
       10 CALL                             R2 1 1
       11 GETUPVAL                         R3 3
       12 GETTABLEKS                       R3 R3 K3 ["createNextOrder"]
       14 CALL                             R3 0 1
       15 GETUPVAL                         R4 0
       16 GETTABLEKS                       R4 R4 K4 ["useMemo"]
       18 NEWCLOSURE                       R5 P0
       19 CAPTURE                          UPVAL U4
       20 CAPTURE                          VAL R0
       21 NEWTABLE                         R6 0 1
       23 GETTABLEKS                       R7 R0 K5 ["model"]
       25 SETLIST                          R6 R7 1 [1]
       27 CALL                             R4 2 1
       28 GETTABLEKS                       R6 R1 K6 ["value"]
       30 GETTABLEKS                       R6 R6 K7 ["canChooseStages"]
       32 JUMPIFNOT                        R6 ; [+5]
       33 GETTABLEKS                       R5 R1 K6 ["value"]
       35 GETTABLEKS                       R5 R5 K8 ["pipelineMode"]
       37 JUMP                             ; [+1]
       38 LOADK                            R5 K9 ["FullSetup"]
       39 GETTABLEKS                       R6 R1 K6 ["value"]
       41 GETTABLEKS                       R6 R6 K10 ["pipelineStageSelect"]
       43 GETTABLEKS                       R7 R1 K6 ["value"]
       45 GETTABLEKS                       R7 R7 K11 ["savedPipelineStageSelect"]
       47 GETTABLEKS                       R8 R1 K6 ["value"]
       49 GETTABLEKS                       R8 R8 K12 ["rigType"]
       51 GETTABLEKS                       R9 R1 K13 ["set"]
       53 GETTABLEKS                       R9 R9 K12 ["rigType"]
       55 GETUPVAL                         R10 5
       56 CALL                             R10 0 1
       57 GETTABLEKS                       R13 R10 K16 ["Padding"]
       59 GETTABLEKS                       R13 R13 K17 ["Medium"]
       61 MULK                             R12 R13 K15 [2]
       62 SUBRK                            R11 K14 [420] R12
       63 NEWTABLE                         R12 0 0
       65 GETUPVAL                         R13 6
       66 LOADNIL                          R14
       67 LOADNIL                          R15
       68 FORGPREP                         R13
       69 GETTABLEKS                       R18 R17 K18 ["labelKey"]
       71 GETUPVAL                         R19 0
       72 GETTABLEKS                       R19 R19 K19 ["createElement"]
       74 GETUPVAL                         R20 7
       75 DUPTABLE                         R21 K23 [{"option", "width", "LayoutOrder"}]
       76 SETTABLEKS                       R17 R21 K20 ["option"]
       78 SETTABLEKS                       R11 R21 K21 ["width"]
       80 SETTABLEKS                       R16 R21 K22 ["LayoutOrder"]
       82 CALL                             R19 2 1
       83 SETTABLE                         R19 R12 R18
       84 FORGLOOP                         R13 2 ; [-16]
       86 NEWTABLE                         R13 0 0
       88 GETUPVAL                         R14 8
       89 LOADNIL                          R15
       90 LOADNIL                          R16
       91 FORGPREP                         R14
       92 GETTABLEKS                       R19 R18 K6 ["value"]
       94 GETUPVAL                         R21 9
       95 GETTABLEKS                       R21 R21 K24 ["NonHumanoid"]
       97 FASTCALL1                        TOSTRING R21 ; [+2]
       98 GETIMPORT                        R20 K26 [tostring]
      100 CALL                             R20 1 1
      101 JUMPIFNOTEQ                      R19 R20 ; [+4]
      103 GETUPVAL                         R19 10
      104 CALL                             R19 0 1
      105 JUMPIFNOT                        R19 ; [+15]
      106 GETTABLEKS                       R19 R18 K18 ["labelKey"]
      108 GETUPVAL                         R20 0
      109 GETTABLEKS                       R20 R20 K19 ["createElement"]
      111 GETUPVAL                         R21 7
      112 DUPTABLE                         R22 K23 [{"option", "width", "LayoutOrder"}]
      113 SETTABLEKS                       R18 R22 K20 ["option"]
      115 SETTABLEKS                       R11 R22 K21 ["width"]
      117 SETTABLEKS                       R17 R22 K22 ["LayoutOrder"]
      119 CALL                             R20 2 1
      120 SETTABLE                         R20 R13 R19
      121 FORGLOOP                         R14 2 ; [-30]
      123 NEWCLOSURE                       R14 P1
      124 CAPTURE                          UPVAL U11
      125 CAPTURE                          VAL R2
      126 NEWTABLE                         R15 0 0
      128 GETUPVAL                         R16 4
      129 GETTABLEKS                       R16 R16 K27 ["getStagesInOrder"]
      131 CALL                             R16 0 3
      132 FORGPREP                         R16
      133 GETUPVAL                         R22 12
      134 GETTABLE                         R21 R22 R20
      135 GETUPVAL                         R22 4
      136 GETTABLEKS                       R22 R22 K28 ["getMissingRequirementsForStage"]
      138 MOVE                             R23 R20
      139 MOVE                             R24 R6
      140 MOVE                             R25 R4
      141 CALL                             R22 3 1
      142 MOVE                             R23 R14
      143 MOVE                             R24 R22
      144 CALL                             R23 1 1
      145 GETTABLE                         R24 R6 R20
      146 LOADB                            R25 0
      147 GETUPVAL                         R26 9
      148 GETTABLEKS                       R26 R26 K24 ["NonHumanoid"]
      150 JUMPIFNOTEQ                      R8 R26 ; [+6]
      152 GETUPVAL                         R25 4
      153 GETTABLEKS                       R25 R25 K29 ["isHumanoidOnlyStage"]
      155 MOVE                             R26 R20
      156 CALL                             R25 1 1
      157 MOVE                             R26 R24
      158 JUMPIFNOT                        R26 ; [+4]
      159 JUMPIFNOTEQKS                    R23 K30 [""] ; [+2]
      161 LOADB                            R26 0 +1
      162 LOADB                            R26 1
      163 GETUPVAL                         R27 0
      164 GETTABLEKS                       R27 R27 K19 ["createElement"]
      166 GETUPVAL                         R28 13
      167 DUPTABLE                         R29 K33 [{["tag"] = "row align-y-center gap-small size-full-0 auto-y", ["LayoutOrder"]}]
      168 MOVE                             R30 R3
      169 CALL                             R30 0 1
      170 SETTABLEKS                       R30 R29 K22 ["LayoutOrder"]
      172 DUPTABLE                         R30 K36 [{"Checkbox", "Description"}]
      173 GETUPVAL                         R31 0
      174 GETTABLEKS                       R31 R31 K19 ["createElement"]
      176 GETUPVAL                         R32 14
      177 DUPTABLE                         R33 K43 [{["isChecked"], ["isDisabled"], ["label"], ["onActivated"], ["size"], ["LayoutOrder"] = 1}]
      178 GETTABLE                         R34 R7 R20
      179 SETTABLEKS                       R34 R33 K37 ["isChecked"]
      181 SETTABLEKS                       R25 R33 K38 ["isDisabled"]
      183 LOADK                            R36 K44 ["AutoSetupOptions"]
      184 GETTABLEKS                       R37 R21 K18 ["labelKey"]
      186 NAMECALL                         R34 R2 K45 ["getText"]
      188 CALL                             R34 3 1
      189 SETTABLEKS                       R34 R33 K39 ["label"]
      191 NEWCLOSURE                       R34 P2
      192 CAPTURE                          UPVAL U15
      193 CAPTURE                          VAL R1
      194 CAPTURE                          VAL R20
      195 SETTABLEKS                       R34 R33 K40 ["onActivated"]
      197 GETUPVAL                         R34 16
      198 GETTABLEKS                       R34 R34 K46 ["XSmall"]
      200 SETTABLEKS                       R34 R33 K41 ["size"]
      202 CALL                             R31 2 1
      203 SETTABLEKS                       R31 R30 K34 ["Checkbox"]
      205 GETUPVAL                         R31 0
      206 GETTABLEKS                       R31 R31 K19 ["createElement"]
      208 GETUPVAL                         R32 13
      209 DUPTABLE                         R33 K49 [{["tag"] = "fill size-0-0 auto-y", ["GroupTransparency"], ["LayoutOrder"] = 2}]
      210 JUMPIFNOT                        R25 ; [+2]
      211 LOADK                            R34 K50 [0.5]
      212 JUMP                             ; [+1]
      213 LOADN                            R34 0
      214 SETTABLEKS                       R34 R33 K48 ["GroupTransparency"]
      216 DUPTABLE                         R34 K52 [{"Text"}]
      217 GETUPVAL                         R35 0
      218 GETTABLEKS                       R35 R35 K19 ["createElement"]
      220 GETUPVAL                         R36 17
      221 DUPTABLE                         R37 K53 [{"tag", "Text"}]
      222 NEWTABLE                         R38 4 0
      224 LOADB                            R39 1
      225 SETTABLEKS                       R39 R38 K54 ["size-full-0 auto-y text-body-small text-wrap text-align-x-right"]
      227 SETTABLEKS                       R26 R38 K55 ["content-system-warning"]
      229 NOT                              R39 R26
      230 SETTABLEKS                       R39 R38 K56 ["content-muted"]
      232 SETTABLEKS                       R38 R37 K31 ["tag"]
      234 JUMPIFNOT                        R26 ; [+9]
      235 LOADK                            R40 K44 ["AutoSetupOptions"]
      236 LOADK                            R41 K57 ["StageNeeds"]
      237 DUPTABLE                         R42 K59 [{"requirements"}]
      238 SETTABLEKS                       R23 R42 K58 ["requirements"]
      240 NAMECALL                         R38 R2 K45 ["getText"]
      242 CALL                             R38 4 1
      243 JUMP                             ; [+6]
      244 LOADK                            R40 K44 ["AutoSetupOptions"]
      245 GETTABLEKS                       R41 R21 K60 ["descriptionKey"]
      247 NAMECALL                         R38 R2 K45 ["getText"]
      249 CALL                             R38 3 1
      250 SETTABLEKS                       R38 R37 K51 ["Text"]
      252 CALL                             R35 2 1
      253 SETTABLEKS                       R35 R34 K51 ["Text"]
      255 CALL                             R31 3 1
      256 SETTABLEKS                       R31 R30 K35 ["Description"]
      258 CALL                             R27 3 1
      259 SETTABLE                         R27 R15 R20
      260 FORGLOOP                         R16 2 ; [-128]
      262 GETUPVAL                         R16 4
      263 GETTABLEKS                       R16 R16 K61 ["getMissingRequirements"]
      265 MOVE                             R17 R6
      266 MOVE                             R18 R4
      267 CALL                             R16 2 1
      268 MOVE                             R17 R14
      269 MOVE                             R18 R16
      270 CALL                             R17 1 1
      271 NEWTABLE                         R18 0 0
      273 NEWTABLE                         R19 0 0
      275 MOVE                             R20 R16
      276 LOADNIL                          R21
      277 LOADNIL                          R22
      278 FORGPREP                         R20
      279 GETUPVAL                         R25 4
      280 GETTABLEKS                       R25 R25 K62 ["getProducer"]
      282 MOVE                             R26 R23
      283 CALL                             R25 1 1
      284 JUMPIFNOTEQKNIL                  R25 ; [+4]
      286 LOADB                            R25 1
      287 SETTABLE                         R25 R18 R23
      288 JUMP                             ; [+2]
      289 LOADB                            R25 1
      290 SETTABLE                         R25 R19 R23
      291 FORGLOOP                         R20 1 ; [-13]
      293 MOVE                             R20 R14
      294 MOVE                             R21 R18
      295 CALL                             R20 1 1
      296 MOVE                             R21 R14
      297 MOVE                             R22 R19
      298 CALL                             R21 1 1
      299 NEWTABLE                         R22 0 0
      301 GETUPVAL                         R23 4
      302 GETTABLEKS                       R23 R23 K27 ["getStagesInOrder"]
      304 CALL                             R23 0 3
      305 FORGPREP                         R23
      306 MOVE                             R28 R16
      307 LOADNIL                          R29
      308 LOADNIL                          R30
      309 FORGPREP                         R28
      310 GETUPVAL                         R33 4
      311 GETTABLEKS                       R33 R33 K62 ["getProducer"]
      313 MOVE                             R34 R31
      314 CALL                             R33 1 1
      315 JUMPIFNOTEQ                      R33 R27 ; [+15]
      317 MOVE                             R34 R22
      318 LOADK                            R37 K44 ["AutoSetupOptions"]
      319 GETUPVAL                         R39 12
      320 GETTABLE                         R38 R39 R27
      321 GETTABLEKS                       R38 R38 K18 ["labelKey"]
      323 NAMECALL                         R35 R2 K45 ["getText"]
      325 CALL                             R35 3 -1
      326 FASTCALL                         TABLE_INSERT ; [+2]
      327 GETIMPORT                        R33 K65 [table.insert]
      329 CALL                             R33 -1 0
      330 JUMP                             ; [+2]
      331 FORGLOOP                         R28 1 ; [-22]
      333 FORGLOOP                         R23 2 ; [-28]
      335 LENGTH                           R24 R22
      336 LOADN                            R25 0
      337 JUMPIFLT                         R25 R24 ; [+2]
      339 LOADB                            R23 0 +1
      340 LOADB                            R23 1
      341 NEWTABLE                         R24 0 0
      343 JUMPIFEQKS                       R20 K30 [""] ; [+14]
      345 MOVE                             R26 R24
      346 LOADK                            R29 K44 ["AutoSetupOptions"]
      347 LOADK                            R30 K66 ["MissingRequirementsFile"]
      348 DUPTABLE                         R31 K59 [{"requirements"}]
      349 SETTABLEKS                       R20 R31 K58 ["requirements"]
      351 NAMECALL                         R27 R2 K45 ["getText"]
      353 CALL                             R27 4 -1
      354 FASTCALL                         TABLE_INSERT ; [+2]
      355 GETIMPORT                        R25 K65 [table.insert]
      357 CALL                             R25 -1 0
      358 JUMPIFEQKS                       R21 K30 [""] ; [+21]
      360 MOVE                             R26 R24
      361 LOADK                            R29 K44 ["AutoSetupOptions"]
      362 LOADK                            R30 K67 ["MissingRequirementsSelectable"]
      363 DUPTABLE                         R31 K69 [{"requirements", "stages"}]
      364 SETTABLEKS                       R21 R31 K58 ["requirements"]
      366 GETIMPORT                        R32 K71 [table.concat]
      368 MOVE                             R33 R22
      369 LOADK                            R34 K72 [", "]
      370 CALL                             R32 2 1
      371 SETTABLEKS                       R32 R31 K68 ["stages"]
      373 NAMECALL                         R27 R2 K45 ["getText"]
      375 CALL                             R27 4 -1
      376 FASTCALL                         TABLE_INSERT ; [+2]
      377 GETIMPORT                        R25 K65 [table.insert]
      379 CALL                             R25 -1 0
      380 GETIMPORT                        R25 K71 [table.concat]
      382 MOVE                             R26 R24
      383 LOADK                            R27 K73 [" "]
      384 CALL                             R25 2 1
      385 GETUPVAL                         R26 18
      386 NAMECALL                         R26 R26 K2 ["use"]
      388 CALL                             R26 1 1
      389 GETUPVAL                         R27 0
      390 GETTABLEKS                       R27 R27 K74 ["useEffect"]
      392 NEWCLOSURE                       R28 P3
      393 CAPTURE                          VAL R26
      394 NEWTABLE                         R29 0 1
      396 MOVE                             R30 R26
      397 SETLIST                          R29 R30 1 [1]
      399 CALL                             R27 2 0
      400 GETUPVAL                         R27 0
      401 GETTABLEKS                       R27 R27 K19 ["createElement"]
      403 GETUPVAL                         R28 19
      404 DUPTABLE                         R29 K78 [{["OnFocusLost"], ["Priority"] = -999999}]
      405 GETTABLEKS                       R30 R0 K79 ["close"]
      407 SETTABLEKS                       R30 R29 K75 ["OnFocusLost"]
      409 GETUPVAL                         R30 0
      410 GETTABLEKS                       R30 R30 K19 ["createElement"]
      412 GETUPVAL                         R31 13
      413 DUPTABLE                         R32 K86 [{["AnchorPoint"], ["AutomaticSize"], ["onActivated"], ["Position"], ["Size"], ["stateLayer"], ["tag"] = "col gap-medium padding-medium bg-surface-100 radius-medium stroke-default"}]
      414 GETIMPORT                        R33 K89 [Vector2.new]
      416 LOADN                            R34 0
      417 LOADN                            R35 1
      418 CALL                             R33 2 1
      419 SETTABLEKS                       R33 R32 K80 ["AnchorPoint"]
      421 GETIMPORT                        R33 K92 [Enum.AutomaticSize.Y]
      423 SETTABLEKS                       R33 R32 K81 ["AutomaticSize"]
      425 DUPCLOSURE                       R33 K93 [PROTO_6]
      426 SETTABLEKS                       R33 R32 K40 ["onActivated"]
      428 GETIMPORT                        R33 K95 [UDim2.new]
      430 LOADN                            R34 0
      431 LOADN                            R35 0
      432 LOADN                            R36 1
      433 LOADN                            R37 -32
      434 CALL                             R33 4 1
      435 SETTABLEKS                       R33 R32 K82 ["Position"]
      437 GETIMPORT                        R33 K97 [UDim2.fromOffset]
      439 LOADN                            R34 420
      440 LOADN                            R35 0
      441 CALL                             R33 2 1
      442 SETTABLEKS                       R33 R32 K83 ["Size"]
      444 DUPTABLE                         R33 K99 [{"affordance"}]
      445 GETUPVAL                         R34 20
      446 GETTABLEKS                       R34 R34 K100 ["None"]
      448 SETTABLEKS                       R34 R33 K98 ["affordance"]
      450 SETTABLEKS                       R33 R32 K84 ["stateLayer"]
      452 DUPTABLE                         R33 K106 [{"PipelineSection", "AvatarLabel", "Avatar", "RigTypeSection", "Stages"}]
      453 GETUPVAL                         R35 21
      454 CALL                             R35 0 1
      455 JUMPIFNOT                        R35 ; [+114]
      456 GETUPVAL                         R34 0
      457 GETTABLEKS                       R34 R34 K19 ["createElement"]
      459 GETUPVAL                         R35 0
      460 GETTABLEKS                       R35 R35 K107 ["Fragment"]
      462 NEWTABLE                         R36 0 0
      464 DUPTABLE                         R37 K111 [{"Label", "Pipeline", "Divider"}]
      465 GETUPVAL                         R38 0
      466 GETTABLEKS                       R38 R38 K19 ["createElement"]
      468 GETUPVAL                         R39 17
      469 DUPTABLE                         R40 K113 [{["Text"], ["tag"] = "auto-xy text-label-small content-muted", ["LayoutOrder"]}]
      470 LOADK                            R43 K44 ["AutoSetupOptions"]
      471 LOADK                            R44 K109 ["Pipeline"]
      472 NAMECALL                         R41 R2 K45 ["getText"]
      474 CALL                             R41 3 1
      475 SETTABLEKS                       R41 R40 K51 ["Text"]
      477 MOVE                             R41 R3
      478 CALL                             R41 0 1
      479 SETTABLEKS                       R41 R40 K22 ["LayoutOrder"]
      481 CALL                             R38 2 1
      482 SETTABLEKS                       R38 R37 K108 ["Label"]
      484 GETUPVAL                         R38 0
      485 GETTABLEKS                       R38 R38 K19 ["createElement"]
      487 GETUPVAL                         R39 22
      488 GETTABLEKS                       R39 R39 K114 ["Root"]
      490 DUPTABLE                         R40 K116 [{"value", "onValueChanged", "LayoutOrder"}]
      491 SETTABLEKS                       R5 R40 K6 ["value"]
      493 NEWCLOSURE                       R41 P5
      494 CAPTURE                          VAL R1
      495 SETTABLEKS                       R41 R40 K115 ["onValueChanged"]
      497 MOVE                             R41 R3
      498 CALL                             R41 0 1
      499 SETTABLEKS                       R41 R40 K22 ["LayoutOrder"]
      501 DUPTABLE                         R41 K118 [{"FullSetup", "ChooseStages"}]
      502 GETUPVAL                         R42 0
      503 GETTABLEKS                       R42 R42 K19 ["createElement"]
      505 GETUPVAL                         R43 22
      506 GETTABLEKS                       R43 R43 K119 ["Item"]
      508 DUPTABLE                         R44 K120 [{["value"] = "FullSetup", ["label"], ["size"], ["LayoutOrder"] = 1}]
      509 LOADK                            R47 K44 ["AutoSetupOptions"]
      510 LOADK                            R48 K9 ["FullSetup"]
      511 NAMECALL                         R45 R2 K45 ["getText"]
      513 CALL                             R45 3 1
      514 SETTABLEKS                       R45 R44 K39 ["label"]
      516 GETUPVAL                         R45 16
      517 GETTABLEKS                       R45 R45 K46 ["XSmall"]
      519 SETTABLEKS                       R45 R44 K41 ["size"]
      521 CALL                             R42 2 1
      522 SETTABLEKS                       R42 R41 K9 ["FullSetup"]
      524 GETUPVAL                         R42 0
      525 GETTABLEKS                       R42 R42 K19 ["createElement"]
      527 GETUPVAL                         R43 22
      528 GETTABLEKS                       R43 R43 K119 ["Item"]
      530 DUPTABLE                         R44 K121 [{["value"] = "ChooseStages", ["label"], ["isDisabled"], ["size"], ["LayoutOrder"] = 2}]
      531 LOADK                            R47 K44 ["AutoSetupOptions"]
      532 LOADK                            R48 K117 ["ChooseStages"]
      533 NAMECALL                         R45 R2 K45 ["getText"]
      535 CALL                             R45 3 1
      536 SETTABLEKS                       R45 R44 K39 ["label"]
      538 GETTABLEKS                       R46 R1 K6 ["value"]
      540 GETTABLEKS                       R46 R46 K7 ["canChooseStages"]
      542 NOT                              R45 R46
      543 SETTABLEKS                       R45 R44 K38 ["isDisabled"]
      545 GETUPVAL                         R45 16
      546 GETTABLEKS                       R45 R45 K46 ["XSmall"]
      548 SETTABLEKS                       R45 R44 K41 ["size"]
      550 CALL                             R42 2 1
      551 SETTABLEKS                       R42 R41 K117 ["ChooseStages"]
      553 CALL                             R38 3 1
      554 SETTABLEKS                       R38 R37 K109 ["Pipeline"]
      556 GETUPVAL                         R38 0
      557 GETTABLEKS                       R38 R38 K19 ["createElement"]
      559 GETUPVAL                         R39 23
      560 DUPTABLE                         R40 K122 [{"LayoutOrder"}]
      561 MOVE                             R41 R3
      562 CALL                             R41 0 1
      563 SETTABLEKS                       R41 R40 K22 ["LayoutOrder"]
      565 CALL                             R38 2 1
      566 SETTABLEKS                       R38 R37 K110 ["Divider"]
      568 CALL                             R34 3 1
      569 JUMP                             ; [+1]
      570 LOADNIL                          R34
      571 SETTABLEKS                       R34 R33 K101 ["PipelineSection"]
      573 GETUPVAL                         R34 0
      574 GETTABLEKS                       R34 R34 K19 ["createElement"]
      576 GETUPVAL                         R35 17
      577 DUPTABLE                         R36 K113 [{["Text"], ["tag"] = "auto-xy text-label-small content-muted", ["LayoutOrder"]}]
      578 LOADK                            R39 K44 ["AutoSetupOptions"]
      579 LOADK                            R40 K103 ["Avatar"]
      580 NAMECALL                         R37 R2 K45 ["getText"]
      582 CALL                             R37 3 1
      583 SETTABLEKS                       R37 R36 K51 ["Text"]
      585 MOVE                             R37 R3
      586 CALL                             R37 0 1
      587 SETTABLEKS                       R37 R36 K22 ["LayoutOrder"]
      589 CALL                             R34 2 1
      590 SETTABLEKS                       R34 R33 K102 ["AvatarLabel"]
      592 GETUPVAL                         R34 0
      593 GETTABLEKS                       R34 R34 K19 ["createElement"]
      595 GETUPVAL                         R35 22
      596 GETTABLEKS                       R35 R35 K114 ["Root"]
      598 DUPTABLE                         R36 K116 [{"value", "onValueChanged", "LayoutOrder"}]
      599 GETTABLEKS                       R38 R1 K6 ["value"]
      601 GETTABLEKS                       R38 R38 K123 ["setupType"]
      603 FASTCALL1                        TOSTRING R38 ; [+2]
      604 GETIMPORT                        R37 K26 [tostring]
      606 CALL                             R37 1 1
      607 SETTABLEKS                       R37 R36 K6 ["value"]
      609 NEWCLOSURE                       R37 P6
      610 CAPTURE                          VAL R1
      611 SETTABLEKS                       R37 R36 K115 ["onValueChanged"]
      613 MOVE                             R37 R3
      614 CALL                             R37 0 1
      615 SETTABLEKS                       R37 R36 K22 ["LayoutOrder"]
      617 MOVE                             R37 R12
      618 CALL                             R34 3 1
      619 SETTABLEKS                       R34 R33 K103 ["Avatar"]
      621 JUMPIFEQKNIL                     R8 ; [+72]
      623 JUMPIFEQKNIL                     R9 ; [+70]
      625 GETUPVAL                         R34 0
      626 GETTABLEKS                       R34 R34 K19 ["createElement"]
      628 GETUPVAL                         R35 0
      629 GETTABLEKS                       R35 R35 K107 ["Fragment"]
      631 NEWTABLE                         R36 0 0
      633 DUPTABLE                         R37 K125 [{"Divider", "Label", "RigType"}]
      634 GETUPVAL                         R38 0
      635 GETTABLEKS                       R38 R38 K19 ["createElement"]
      637 GETUPVAL                         R39 23
      638 DUPTABLE                         R40 K122 [{"LayoutOrder"}]
      639 MOVE                             R41 R3
      640 CALL                             R41 0 1
      641 SETTABLEKS                       R41 R40 K22 ["LayoutOrder"]
      643 CALL                             R38 2 1
      644 SETTABLEKS                       R38 R37 K110 ["Divider"]
      646 GETUPVAL                         R38 0
      647 GETTABLEKS                       R38 R38 K19 ["createElement"]
      649 GETUPVAL                         R39 17
      650 DUPTABLE                         R40 K113 [{["Text"], ["tag"] = "auto-xy text-label-small content-muted", ["LayoutOrder"]}]
      651 LOADK                            R43 K44 ["AutoSetupOptions"]
      652 LOADK                            R44 K124 ["RigType"]
      653 NAMECALL                         R41 R2 K45 ["getText"]
      655 CALL                             R41 3 1
      656 SETTABLEKS                       R41 R40 K51 ["Text"]
      658 MOVE                             R41 R3
      659 CALL                             R41 0 1
      660 SETTABLEKS                       R41 R40 K22 ["LayoutOrder"]
      662 CALL                             R38 2 1
      663 SETTABLEKS                       R38 R37 K108 ["Label"]
      665 GETUPVAL                         R38 0
      666 GETTABLEKS                       R38 R38 K19 ["createElement"]
      668 GETUPVAL                         R39 22
      669 GETTABLEKS                       R39 R39 K114 ["Root"]
      671 DUPTABLE                         R40 K116 [{"value", "onValueChanged", "LayoutOrder"}]
      672 FASTCALL1                        TOSTRING R8 ; [+3]
      673 MOVE                             R42 R8
      674 GETIMPORT                        R41 K26 [tostring]
      676 CALL                             R41 1 1
      677 SETTABLEKS                       R41 R40 K6 ["value"]
      679 NEWCLOSURE                       R41 P7
      680 CAPTURE                          VAL R9
      681 CAPTURE                          UPVAL U9
      682 SETTABLEKS                       R41 R40 K115 ["onValueChanged"]
      684 MOVE                             R41 R3
      685 CALL                             R41 0 1
      686 SETTABLEKS                       R41 R40 K22 ["LayoutOrder"]
      688 MOVE                             R41 R13
      689 CALL                             R38 3 1
      690 SETTABLEKS                       R38 R37 K124 ["RigType"]
      692 CALL                             R34 3 1
      693 JUMP                             ; [+1]
      694 LOADNIL                          R34
      695 SETTABLEKS                       R34 R33 K104 ["RigTypeSection"]
      697 JUMPIFNOTEQKS                    R5 K117 ["ChooseStages"] ; [+110]
      699 GETUPVAL                         R34 0
      700 GETTABLEKS                       R34 R34 K19 ["createElement"]
      702 GETUPVAL                         R35 0
      703 GETTABLEKS                       R35 R35 K107 ["Fragment"]
      705 NEWTABLE                         R36 0 0
      707 DUPTABLE                         R37 K128 [{"Divider", "Label", "Rows", "Requirements"}]
      708 GETUPVAL                         R38 0
      709 GETTABLEKS                       R38 R38 K19 ["createElement"]
      711 GETUPVAL                         R39 23
      712 DUPTABLE                         R40 K122 [{"LayoutOrder"}]
      713 MOVE                             R41 R3
      714 CALL                             R41 0 1
      715 SETTABLEKS                       R41 R40 K22 ["LayoutOrder"]
      717 CALL                             R38 2 1
      718 SETTABLEKS                       R38 R37 K110 ["Divider"]
      720 GETUPVAL                         R38 0
      721 GETTABLEKS                       R38 R38 K19 ["createElement"]
      723 GETUPVAL                         R39 17
      724 DUPTABLE                         R40 K113 [{["Text"], ["tag"] = "auto-xy text-label-small content-muted", ["LayoutOrder"]}]
      725 LOADK                            R43 K44 ["AutoSetupOptions"]
      726 LOADK                            R44 K105 ["Stages"]
      727 NAMECALL                         R41 R2 K45 ["getText"]
      729 CALL                             R41 3 1
      730 SETTABLEKS                       R41 R40 K51 ["Text"]
      732 MOVE                             R41 R3
      733 CALL                             R41 0 1
      734 SETTABLEKS                       R41 R40 K22 ["LayoutOrder"]
      736 CALL                             R38 2 1
      737 SETTABLEKS                       R38 R37 K108 ["Label"]
      739 GETUPVAL                         R38 0
      740 GETTABLEKS                       R38 R38 K19 ["createElement"]
      742 GETUPVAL                         R39 13
      743 DUPTABLE                         R40 K130 [{["tag"] = "col gap-small size-full-0 auto-y", ["LayoutOrder"]}]
      744 MOVE                             R41 R3
      745 CALL                             R41 0 1
      746 SETTABLEKS                       R41 R40 K22 ["LayoutOrder"]
      748 MOVE                             R41 R15
      749 CALL                             R38 3 1
      750 SETTABLEKS                       R38 R37 K126 ["Rows"]
      752 JUMPIFEQKS                       R17 K30 [""] ; [+50]
      754 GETUPVAL                         R38 0
      755 GETTABLEKS                       R38 R38 K19 ["createElement"]
      757 GETUPVAL                         R39 13
      758 DUPTABLE                         R40 K131 [{"tag", "LayoutOrder"}]
      759 NEWTABLE                         R41 4 0
      761 LOADB                            R42 1
      762 SETTABLEKS                       R42 R41 K132 ["size-full-0 auto-y radius-small"]
      764 SETTABLEKS                       R23 R41 K133 ["stroke-system-warning"]
      766 NOT                              R42 R23
      767 SETTABLEKS                       R42 R41 K134 ["stroke-system-emphasis"]
      769 SETTABLEKS                       R41 R40 K31 ["tag"]
      771 MOVE                             R41 R3
      772 CALL                             R41 0 1
      773 SETTABLEKS                       R41 R40 K22 ["LayoutOrder"]
      775 DUPTABLE                         R41 K136 [{"Banner"}]
      776 GETUPVAL                         R42 0
      777 GETTABLEKS                       R42 R42 K19 ["createElement"]
      779 GETUPVAL                         R43 24
      780 DUPTABLE                         R44 K140 [{"variant", "severity", "title"}]
      781 GETUPVAL                         R45 25
      782 GETTABLEKS                       R45 R45 K141 ["Standard"]
      784 SETTABLEKS                       R45 R44 K137 ["variant"]
      786 JUMPIFNOT                        R23 ; [+4]
      787 GETUPVAL                         R45 26
      788 GETTABLEKS                       R45 R45 K142 ["Warning"]
      790 JUMP                             ; [+3]
      791 GETUPVAL                         R45 26
      792 GETTABLEKS                       R45 R45 K143 ["Info"]
      794 SETTABLEKS                       R45 R44 K138 ["severity"]
      796 SETTABLEKS                       R25 R44 K139 ["title"]
      798 CALL                             R42 2 1
      799 SETTABLEKS                       R42 R41 K135 ["Banner"]
      801 CALL                             R38 3 1
      802 JUMP                             ; [+1]
      803 LOADNIL                          R38
      804 SETTABLEKS                       R38 R37 K127 ["Requirements"]
      806 CALL                             R34 3 1
      807 JUMP                             ; [+1]
      808 LOADNIL                          R34
      809 SETTABLEKS                       R34 R33 K105 ["Stages"]
      811 CALL                             R30 3 -1
      812 CALL                             R27 -1 -1
      813 RETURN                           R27 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Components"]
       13 GETTABLEKS                       R2 R2 K8 ["AutoSetupOptionsContext"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K9 ["Util"]
       22 GETTABLEKS                       R3 R3 K10 ["AutoSetupStageSelection"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Src"]
       29 GETTABLEKS                       R4 R4 K11 ["Flags"]
       31 GETTABLEKS                       R4 R4 K12 ["getEngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K6 ["Src"]
       38 GETTABLEKS                       R5 R5 K11 ["Flags"]
       40 GETTABLEKS                       R5 R5 K13 ["getEngineFeatureAvatarAutosetupPipelineStageSelectOption"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K14 ["Packages"]
       47 GETTABLEKS                       R6 R6 K15 ["Foundation"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K14 ["Packages"]
       54 GETTABLEKS                       R7 R7 K16 ["Framework"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K5 [require]
       59 GETTABLEKS                       R8 R0 K14 ["Packages"]
       61 GETTABLEKS                       R8 R8 K17 ["React"]
       63 CALL                             R7 1 1
       64 GETIMPORT                        R8 K5 [require]
       66 GETTABLEKS                       R9 R0 K14 ["Packages"]
       68 GETTABLEKS                       R9 R9 K18 ["ReactUtils"]
       70 CALL                             R8 1 1
       71 GETTABLEKS                       R9 R5 K19 ["Enums"]
       73 GETTABLEKS                       R9 R9 K20 ["AlertSeverity"]
       75 GETTABLEKS                       R10 R5 K19 ["Enums"]
       77 GETTABLEKS                       R10 R10 K21 ["AlertVariant"]
       79 GETTABLEKS                       R11 R5 K19 ["Enums"]
       81 GETTABLEKS                       R11 R11 K22 ["InputSize"]
       83 GETTABLEKS                       R12 R5 K19 ["Enums"]
       85 GETTABLEKS                       R12 R12 K23 ["StateLayerAffordance"]
       87 GETTABLEKS                       R13 R6 K24 ["UI"]
       89 GETTABLEKS                       R13 R13 K25 ["CaptureFocus"]
       91 GETTABLEKS                       R14 R5 K26 ["Checkbox"]
       93 GETTABLEKS                       R15 R5 K27 ["Divider"]
       95 GETTABLEKS                       R16 R5 K28 ["RadioGroup"]
       97 GETTABLEKS                       R17 R5 K29 ["SystemBanner"]
       99 GETTABLEKS                       R18 R5 K30 ["Text"]
      101 GETTABLEKS                       R19 R5 K31 ["View"]
      103 GETTABLEKS                       R20 R5 K32 ["Hooks"]
      105 GETTABLEKS                       R20 R20 K33 ["useTokens"]
      107 GETTABLEKS                       R21 R6 K34 ["ContextServices"]
      109 GETTABLEKS                       R21 R21 K35 ["Analytics"]
      111 GETTABLEKS                       R22 R6 K34 ["ContextServices"]
      113 GETTABLEKS                       R22 R22 K36 ["Localization"]
      115 GETTABLEKS                       R23 R1 K37 ["RIG_TYPE"]
      117 NEWTABLE                         R24 0 5
      119 LOADK                            R25 K38 ["Cage"]
      120 LOADK                            R26 K39 ["R15Split"]
      121 LOADK                            R27 K40 ["DynamicHead"]
      122 LOADK                            R28 K41 ["HeadMesh"]
      123 LOADK                            R29 K42 ["HeadTexture"]
      124 SETLIST                          R24 R25 5 [1]
      126 DUPTABLE                         R25 K47 [{"EnableCaging", "EnableR15Split", "EnableFACSShim", "EnableImproveFacialCaging"}]
      127 DUPTABLE                         R26 K52 [{["labelKey"] = "StageCaging", ["descriptionKey"] = "StageCagingDescription"}]
      128 SETTABLEKS                       R26 R25 K43 ["EnableCaging"]
      130 DUPTABLE                         R26 K55 [{["labelKey"] = "StageR15Split", ["descriptionKey"] = "StageR15SplitDescription"}]
      131 SETTABLEKS                       R26 R25 K44 ["EnableR15Split"]
      133 DUPTABLE                         R26 K58 [{["labelKey"] = "StageFACSShim", ["descriptionKey"] = "StageFACSShimsDescription"}]
      134 SETTABLEKS                       R26 R25 K45 ["EnableFACSShim"]
      136 DUPTABLE                         R26 K61 [{["labelKey"] = "EnableAdditionalHeadProcessing", ["descriptionKey"] = "EnableAdditionalHeadProcessingDescription"}]
      137 SETTABLEKS                       R26 R25 K46 ["EnableImproveFacialCaging"]
      139 NEWTABLE                         R26 0 2
      141 DUPTABLE                         R27 K66 [{["value"] = "1", ["labelKey"] = "PlatformAvatar", ["descriptionKey"] = "PlatformAvatarDecimation"}]
      142 DUPTABLE                         R28 K70 [{["value"] = "2", ["labelKey"] = "DevelopmentAvatar", ["descriptionKey"] = "DevelopmentAvatarDecimation"}]
      143 SETLIST                          R26 R27 2 [1]
      145 NEWTABLE                         R27 0 3
      147 DUPTABLE                         R28 K73 [{["value"], ["labelKey"] = "R15", ["descriptionKey"] = "R15Title"}]
      148 GETTABLEKS                       R30 R23 K74 ["Standard"]
      150 FASTCALL1                        TOSTRING R30 ; [+2]
      151 GETIMPORT                        R29 K76 [tostring]
      153 CALL                             R29 1 1
      154 SETTABLEKS                       R29 R28 K62 ["value"]
      156 DUPTABLE                         R29 K79 [{["value"], ["labelKey"] = "AdvancedR15", ["descriptionKey"] = "AdvancedR15Title"}]
      157 GETTABLEKS                       R31 R23 K80 ["AdditionalJoints"]
      159 FASTCALL1                        TOSTRING R31 ; [+2]
      160 GETIMPORT                        R30 K76 [tostring]
      162 CALL                             R30 1 1
      163 SETTABLEKS                       R30 R29 K62 ["value"]
      165 DUPTABLE                         R30 K83 [{["value"], ["labelKey"] = "Custom", ["descriptionKey"] = "CustomTitle"}]
      166 GETTABLEKS                       R32 R23 K84 ["NonHumanoid"]
      168 FASTCALL1                        TOSTRING R32 ; [+2]
      169 GETIMPORT                        R31 K76 [tostring]
      171 CALL                             R31 1 1
      172 SETTABLEKS                       R31 R30 K62 ["value"]
      174 SETLIST                          R27 R28 3 [1]
      176 DUPCLOSURE                       R28 K85 [PROTO_0]
      177 CAPTURE                          VAL R22
      178 CAPTURE                          VAL R7
      179 CAPTURE                          VAL R19
      180 CAPTURE                          VAL R16
      181 CAPTURE                          VAL R11
      182 CAPTURE                          VAL R18
      183 DUPCLOSURE                       R29 K86 [PROTO_1]
      184 DUPCLOSURE                       R30 K87 [PROTO_10]
      185 CAPTURE                          VAL R7
      186 CAPTURE                          VAL R1
      187 CAPTURE                          VAL R22
      188 CAPTURE                          VAL R8
      189 CAPTURE                          VAL R2
      190 CAPTURE                          VAL R20
      191 CAPTURE                          VAL R26
      192 CAPTURE                          VAL R28
      193 CAPTURE                          VAL R27
      194 CAPTURE                          VAL R23
      195 CAPTURE                          VAL R3
      196 CAPTURE                          VAL R24
      197 CAPTURE                          VAL R25
      198 CAPTURE                          VAL R19
      199 CAPTURE                          VAL R14
      200 CAPTURE                          VAL R29
      201 CAPTURE                          VAL R11
      202 CAPTURE                          VAL R18
      203 CAPTURE                          VAL R21
      204 CAPTURE                          VAL R13
      205 CAPTURE                          VAL R12
      206 CAPTURE                          VAL R4
      207 CAPTURE                          VAL R16
      208 CAPTURE                          VAL R15
      209 CAPTURE                          VAL R17
      210 CAPTURE                          VAL R10
      211 CAPTURE                          VAL R9
      212 RETURN                           R30 1
