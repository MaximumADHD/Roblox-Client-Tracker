PROTO_0:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["string"] ; [+8]
        7 MOVE                             R1 R0
        8 LOADNIL                          R2
        9 LOADNIL                          R3
       10 LOADNIL                          R4
       11 LOADNIL                          R5
       12 LOADNIL                          R6
       13 RETURN                           R1 6
       14 FASTCALL1                        TYPEOF R0 ; [+3]
       15 MOVE                             R2 R0
       16 GETIMPORT                        R1 K1 [typeof]
       18 CALL                             R1 1 1
       19 JUMPIFNOTEQKS                    R1 K3 ["table"] ; [+14]
       21 GETTABLEKS                       R1 R0 K4 ["label"]
       23 GETTABLEKS                       R2 R0 K5 ["input"]
       25 GETTABLEKS                       R3 R0 K6 ["onActivated"]
       27 GETTABLEKS                       R4 R0 K7 ["onSecondaryActivated"]
       29 GETTABLEKS                       R5 R0 K8 ["sortDirection"]
       31 GETTABLEKS                       R6 R0 K9 ["testId"]
       33 RETURN                           R1 6
       34 LOADNIL                          R1
       35 LOADNIL                          R2
       36 LOADNIL                          R3
       37 LOADNIL                          R4
       38 LOADNIL                          R5
       39 LOADNIL                          R6
       40 RETURN                           R1 6

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isHeader"]
        3 JUMPIFNOT                        R0 ; [+7]
        4 DUPTABLE                         R0 K4 [{["iconName"] = "flag", ["iconVariant"]}]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K5 ["Filled"]
        8 SETTABLEKS                       R1 R0 K3 ["iconVariant"]
       10 RETURN                           R0 1
       11 GETUPVAL                         R0 0
       12 GETTABLEKS                       R0 R0 K6 ["status"]
       14 GETUPVAL                         R1 2
       15 GETTABLEKS                       R1 R1 K7 ["InvalidFlag"]
       17 JUMPIFNOTEQ                      R0 R1 ; [+26]
       19 DUPTABLE                         R0 K11 [{["iconName"] = "circle-minus", ["iconVariant"], ["textStyle"], ["tooltip"]}]
       20 GETUPVAL                         R1 1
       21 GETTABLEKS                       R1 R1 K5 ["Filled"]
       23 SETTABLEKS                       R1 R0 K3 ["iconVariant"]
       25 GETUPVAL                         R1 3
       26 GETTABLEKS                       R1 R1 K12 ["Color"]
       28 GETTABLEKS                       R1 R1 K13 ["System"]
       30 GETTABLEKS                       R1 R1 K14 ["Alert"]
       32 SETTABLEKS                       R1 R0 K9 ["textStyle"]
       34 GETUPVAL                         R1 4
       35 GETUPVAL                         R3 5
       36 GETTABLEKS                       R3 R3 K15 ["StatusInvalidName"]
       38 NAMECALL                         R1 R1 K16 ["FormatByKey"]
       40 CALL                             R1 2 1
       41 SETTABLEKS                       R1 R0 K10 ["tooltip"]
       43 RETURN                           R0 1
       44 GETUPVAL                         R0 0
       45 GETTABLEKS                       R0 R0 K6 ["status"]
       47 GETUPVAL                         R1 2
       48 GETTABLEKS                       R1 R1 K17 ["InvalidValue"]
       50 JUMPIFNOTEQ                      R0 R1 ; [+26]
       52 DUPTABLE                         R0 K19 [{["iconName"] = "circle-question", ["iconVariant"], ["textStyle"], ["tooltip"]}]
       53 GETUPVAL                         R1 1
       54 GETTABLEKS                       R1 R1 K5 ["Filled"]
       56 SETTABLEKS                       R1 R0 K3 ["iconVariant"]
       58 GETUPVAL                         R1 3
       59 GETTABLEKS                       R1 R1 K12 ["Color"]
       61 GETTABLEKS                       R1 R1 K13 ["System"]
       63 GETTABLEKS                       R1 R1 K20 ["Warning"]
       65 SETTABLEKS                       R1 R0 K9 ["textStyle"]
       67 GETUPVAL                         R1 4
       68 GETUPVAL                         R3 5
       69 GETTABLEKS                       R3 R3 K21 ["StatusInvalidValue"]
       71 NAMECALL                         R1 R1 K16 ["FormatByKey"]
       73 CALL                             R1 2 1
       74 SETTABLEKS                       R1 R0 K10 ["tooltip"]
       76 RETURN                           R0 1
       77 GETUPVAL                         R0 0
       78 GETTABLEKS                       R0 R0 K6 ["status"]
       80 GETUPVAL                         R1 2
       81 GETTABLEKS                       R1 R1 K22 ["MissingFlag"]
       83 JUMPIFNOTEQ                      R0 R1 ; [+26]
       85 DUPTABLE                         R0 K19 [{["iconName"] = "circle-question", ["iconVariant"], ["textStyle"], ["tooltip"]}]
       86 GETUPVAL                         R1 1
       87 GETTABLEKS                       R1 R1 K5 ["Filled"]
       89 SETTABLEKS                       R1 R0 K3 ["iconVariant"]
       91 GETUPVAL                         R1 3
       92 GETTABLEKS                       R1 R1 K12 ["Color"]
       94 GETTABLEKS                       R1 R1 K13 ["System"]
       96 GETTABLEKS                       R1 R1 K20 ["Warning"]
       98 SETTABLEKS                       R1 R0 K9 ["textStyle"]
      100 GETUPVAL                         R1 4
      101 GETUPVAL                         R3 5
      102 GETTABLEKS                       R3 R3 K23 ["StatusMissingFlag"]
      104 NAMECALL                         R1 R1 K16 ["FormatByKey"]
      106 CALL                             R1 2 1
      107 SETTABLEKS                       R1 R0 K10 ["tooltip"]
      109 RETURN                           R0 1
      110 GETUPVAL                         R0 6
      111 JUMPIFNOT                        R0 ; [+25]
      112 DUPTABLE                         R0 K25 [{["iconName"] = "circle-check", ["iconVariant"], ["textStyle"], ["tooltip"]}]
      113 GETUPVAL                         R1 1
      114 GETTABLEKS                       R1 R1 K5 ["Filled"]
      116 SETTABLEKS                       R1 R0 K3 ["iconVariant"]
      118 GETUPVAL                         R1 3
      119 GETTABLEKS                       R1 R1 K12 ["Color"]
      121 GETTABLEKS                       R1 R1 K26 ["Content"]
      123 GETTABLEKS                       R1 R1 K27 ["Link"]
      125 SETTABLEKS                       R1 R0 K9 ["textStyle"]
      127 GETUPVAL                         R1 4
      128 GETUPVAL                         R3 5
      129 GETTABLEKS                       R3 R3 K28 ["StatusChanged"]
      131 NAMECALL                         R1 R1 K16 ["FormatByKey"]
      133 CALL                             R1 2 1
      134 SETTABLEKS                       R1 R0 K10 ["tooltip"]
      136 RETURN                           R0 1
      137 GETUPVAL                         R0 7
      138 JUMPIFNOT                        R0 ; [+20]
      139 DUPTABLE                         R0 K30 [{["iconName"] = "circle", ["textStyle"], ["tooltip"]}]
      140 GETUPVAL                         R1 3
      141 GETTABLEKS                       R1 R1 K12 ["Color"]
      143 GETTABLEKS                       R1 R1 K26 ["Content"]
      145 GETTABLEKS                       R1 R1 K31 ["Emphasis"]
      147 SETTABLEKS                       R1 R0 K9 ["textStyle"]
      149 GETUPVAL                         R1 4
      150 GETUPVAL                         R3 5
      151 GETTABLEKS                       R3 R3 K32 ["StatusUnchanged"]
      153 NAMECALL                         R1 R1 K16 ["FormatByKey"]
      155 CALL                             R1 2 1
      156 SETTABLEKS                       R1 R0 K10 ["tooltip"]
      158 RETURN                           R0 1
      159 NEWTABLE                         R0 0 0
      161 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["createElement"]
        3 GETUPVAL                         R5 1
        4 GETUPVAL                         R6 2
        5 GETTABLEKS                       R6 R6 K1 ["Dictionary"]
        7 GETTABLEKS                       R6 R6 K2 ["join"]
        9 DUPTABLE                         R7 K8 [{"tag", "text", "fontStyle", "textStyle", "LayoutOrder"}]
       10 SETTABLEKS                       R1 R7 K3 ["tag"]
       12 SETTABLEKS                       R2 R7 K4 ["text"]
       14 GETUPVAL                         R8 3
       15 SETTABLEKS                       R8 R7 K5 ["fontStyle"]
       17 GETUPVAL                         R8 4
       18 GETTABLEKS                       R8 R8 K6 ["textStyle"]
       20 SETTABLEKS                       R8 R7 K6 ["textStyle"]
       22 SETTABLEKS                       R0 R7 K7 ["LayoutOrder"]
       24 MOVE                             R8 R3
       25 JUMPIF                           R8 ; [+2]
       26 NEWTABLE                         R8 0 0
       28 CALL                             R6 2 -1
       29 CALL                             R4 -1 -1
       30 RETURN                           R4 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETTABLEKS                       R2 R1 K0 ["Size"]
        4 GETTABLEKS                       R2 R2 K1 ["Size_800"]
        6 GETTABLEKS                       R5 R0 K2 ["value"]
        8 FASTCALL1                        TYPEOF R5 ; [+2]
        9 GETIMPORT                        R4 K4 [typeof]
       11 CALL                             R4 1 1
       12 JUMPIFNOTEQKS                    R4 K5 ["string"] ; [+4]
       14 GETTABLEKS                       R3 R0 K2 ["value"]
       16 JUMP                             ; [+23]
       17 GETTABLEKS                       R5 R0 K2 ["value"]
       19 FASTCALL1                        TYPEOF R5 ; [+2]
       20 GETIMPORT                        R4 K4 [typeof]
       22 CALL                             R4 1 1
       23 JUMPIFNOTEQKS                    R4 K6 ["table"] ; [+15]
       25 GETTABLEKS                       R4 R0 K2 ["value"]
       27 GETTABLEKS                       R4 R4 K7 ["label"]
       29 JUMPIFNOT                        R4 ; [+9]
       30 GETTABLEKS                       R4 R0 K2 ["value"]
       32 GETTABLEKS                       R4 R4 K7 ["label"]
       34 FASTCALL1                        TOSTRING R4 ; [+2]
       35 GETIMPORT                        R3 K9 [tostring]
       37 CALL                             R3 1 1
       38 JUMP                             ; [+1]
       39 LOADNIL                          R3
       40 GETTABLEKS                       R5 R0 K10 ["overrideValue"]
       42 JUMPIFNOTEQKNIL                  R5 ; [+2]
       44 LOADB                            R4 0 +1
       45 LOADB                            R4 1
       46 MOVE                             R5 R4
       47 JUMPIFNOT                        R5 ; [+6]
       48 GETTABLEKS                       R6 R0 K10 ["overrideValue"]
       50 JUMPIFNOTEQ                      R6 R3 ; [+2]
       52 LOADB                            R5 0 +1
       53 LOADB                            R5 1
       54 GETUPVAL                         R6 1
       55 GETTABLEKS                       R6 R6 K11 ["useMemo"]
       57 NEWCLOSURE                       R7 P0
       58 CAPTURE                          VAL R0
       59 CAPTURE                          UPVAL U2
       60 CAPTURE                          UPVAL U3
       61 CAPTURE                          VAL R1
       62 CAPTURE                          UPVAL U4
       63 CAPTURE                          UPVAL U5
       64 CAPTURE                          VAL R5
       65 CAPTURE                          VAL R4
       66 NEWTABLE                         R8 0 5
       68 GETTABLEKS                       R9 R0 K12 ["isHeader"]
       70 GETTABLEKS                       R10 R0 K13 ["status"]
       72 MOVE                             R11 R5
       73 MOVE                             R12 R4
       74 MOVE                             R13 R1
       75 SETLIST                          R8 R9 5 [1]
       77 CALL                             R6 2 1
       78 GETTABLEKS                       R8 R6 K14 ["iconName"]
       80 JUMPIFNOTEQKNIL                  R8 ; [+2]
       82 LOADB                            R7 0 +1
       83 LOADB                            R7 1
       84 JUMPIFNOT                        R7 ; [+5]
       85 GETTABLEKS                       R8 R1 K15 ["Typography"]
       87 GETTABLEKS                       R8 R8 K16 ["LabelSmall"]
       89 JUMP                             ; [+4]
       90 GETTABLEKS                       R8 R1 K15 ["Typography"]
       92 GETTABLEKS                       R8 R8 K17 ["BodySmall"]
       94 GETTABLEKS                       R11 R0 K19 ["LayoutOrder"]
       96 MODK                             R10 R11 K18 [2]
       97 JUMPIFNOTEQKN                    R10 K20 [0] ; [+8]
       99 GETTABLEKS                       R9 R1 K21 ["Color"]
      101 GETTABLEKS                       R9 R9 K22 ["Surface"]
      103 GETTABLEKS                       R9 R9 K23 ["Surface_100"]
      105 JUMP                             ; [+6]
      106 GETTABLEKS                       R9 R1 K21 ["Color"]
      108 GETTABLEKS                       R9 R9 K22 ["Surface"]
      110 GETTABLEKS                       R9 R9 K24 ["Surface_0"]
      112 NEWCLOSURE                       R10 P1
      113 CAPTURE                          UPVAL U1
      114 CAPTURE                          UPVAL U6
      115 CAPTURE                          UPVAL U7
      116 CAPTURE                          VAL R8
      117 CAPTURE                          VAL R6
      118 GETTABLEKS                       R12 R0 K25 ["override"]
      120 JUMPIFNOTEQKNIL                  R12 ; [+2]
      122 LOADB                            R11 0 +1
      123 LOADB                            R11 1
      124 GETTABLEKS                       R18 R0 K26 ["type"]
      126 FASTCALL1                        TYPEOF R18 ; [+3]
      127 MOVE                             R20 R18
      128 GETIMPORT                        R19 K4 [typeof]
      130 CALL                             R19 1 1
      131 JUMPIFNOTEQKS                    R19 K5 ["string"] ; [+8]
      133 MOVE                             R12 R18
      134 LOADNIL                          R13
      135 LOADNIL                          R14
      136 LOADNIL                          R15
      137 LOADNIL                          R16
      138 LOADNIL                          R17
      139 JUMP                             ; [+26]
      140 FASTCALL1                        TYPEOF R18 ; [+3]
      141 MOVE                             R20 R18
      142 GETIMPORT                        R19 K4 [typeof]
      144 CALL                             R19 1 1
      145 JUMPIFNOTEQKS                    R19 K6 ["table"] ; [+14]
      147 GETTABLEKS                       R12 R18 K7 ["label"]
      149 GETTABLEKS                       R13 R18 K27 ["input"]
      151 GETTABLEKS                       R14 R18 K28 ["onActivated"]
      153 GETTABLEKS                       R15 R18 K29 ["onSecondaryActivated"]
      155 GETTABLEKS                       R16 R18 K30 ["sortDirection"]
      157 GETTABLEKS                       R17 R18 K31 ["testId"]
      159 JUMP                             ; [+6]
      160 LOADNIL                          R12
      161 LOADNIL                          R13
      162 LOADNIL                          R14
      163 LOADNIL                          R15
      164 LOADNIL                          R16
      165 LOADNIL                          R17
      166 GETTABLEKS                       R24 R0 K32 ["name"]
      168 FASTCALL1                        TYPEOF R24 ; [+3]
      169 MOVE                             R26 R24
      170 GETIMPORT                        R25 K4 [typeof]
      172 CALL                             R25 1 1
      173 JUMPIFNOTEQKS                    R25 K5 ["string"] ; [+8]
      175 MOVE                             R18 R24
      176 LOADNIL                          R19
      177 LOADNIL                          R20
      178 LOADNIL                          R21
      179 LOADNIL                          R22
      180 LOADNIL                          R23
      181 JUMP                             ; [+26]
      182 FASTCALL1                        TYPEOF R24 ; [+3]
      183 MOVE                             R26 R24
      184 GETIMPORT                        R25 K4 [typeof]
      186 CALL                             R25 1 1
      187 JUMPIFNOTEQKS                    R25 K6 ["table"] ; [+14]
      189 GETTABLEKS                       R18 R24 K7 ["label"]
      191 GETTABLEKS                       R19 R24 K27 ["input"]
      193 GETTABLEKS                       R20 R24 K28 ["onActivated"]
      195 GETTABLEKS                       R21 R24 K29 ["onSecondaryActivated"]
      197 GETTABLEKS                       R22 R24 K30 ["sortDirection"]
      199 GETTABLEKS                       R23 R24 K31 ["testId"]
      201 JUMP                             ; [+6]
      202 LOADNIL                          R18
      203 LOADNIL                          R19
      204 LOADNIL                          R20
      205 LOADNIL                          R21
      206 LOADNIL                          R22
      207 LOADNIL                          R23
      208 GETTABLEKS                       R30 R0 K2 ["value"]
      210 FASTCALL1                        TYPEOF R30 ; [+3]
      211 MOVE                             R32 R30
      212 GETIMPORT                        R31 K4 [typeof]
      214 CALL                             R31 1 1
      215 JUMPIFNOTEQKS                    R31 K5 ["string"] ; [+8]
      217 MOVE                             R24 R30
      218 LOADNIL                          R25
      219 LOADNIL                          R26
      220 LOADNIL                          R27
      221 LOADNIL                          R28
      222 LOADNIL                          R29
      223 JUMP                             ; [+26]
      224 FASTCALL1                        TYPEOF R30 ; [+3]
      225 MOVE                             R32 R30
      226 GETIMPORT                        R31 K4 [typeof]
      228 CALL                             R31 1 1
      229 JUMPIFNOTEQKS                    R31 K6 ["table"] ; [+14]
      231 GETTABLEKS                       R24 R30 K7 ["label"]
      233 GETTABLEKS                       R25 R30 K27 ["input"]
      235 GETTABLEKS                       R26 R30 K28 ["onActivated"]
      237 GETTABLEKS                       R27 R30 K29 ["onSecondaryActivated"]
      239 GETTABLEKS                       R28 R30 K30 ["sortDirection"]
      241 GETTABLEKS                       R29 R30 K31 ["testId"]
      243 JUMP                             ; [+6]
      244 LOADNIL                          R24
      245 LOADNIL                          R25
      246 LOADNIL                          R26
      247 LOADNIL                          R27
      248 LOADNIL                          R28
      249 LOADNIL                          R29
      250 GETTABLEKS                       R36 R0 K25 ["override"]
      252 FASTCALL1                        TYPEOF R36 ; [+3]
      253 MOVE                             R38 R36
      254 GETIMPORT                        R37 K4 [typeof]
      256 CALL                             R37 1 1
      257 JUMPIFNOTEQKS                    R37 K5 ["string"] ; [+8]
      259 MOVE                             R30 R36
      260 LOADNIL                          R31
      261 LOADNIL                          R32
      262 LOADNIL                          R33
      263 LOADNIL                          R34
      264 LOADNIL                          R35
      265 JUMP                             ; [+26]
      266 FASTCALL1                        TYPEOF R36 ; [+3]
      267 MOVE                             R38 R36
      268 GETIMPORT                        R37 K4 [typeof]
      270 CALL                             R37 1 1
      271 JUMPIFNOTEQKS                    R37 K6 ["table"] ; [+14]
      273 GETTABLEKS                       R30 R36 K7 ["label"]
      275 GETTABLEKS                       R31 R36 K27 ["input"]
      277 GETTABLEKS                       R32 R36 K28 ["onActivated"]
      279 GETTABLEKS                       R33 R36 K29 ["onSecondaryActivated"]
      281 GETTABLEKS                       R34 R36 K30 ["sortDirection"]
      283 GETTABLEKS                       R35 R36 K31 ["testId"]
      285 JUMP                             ; [+6]
      286 LOADNIL                          R30
      287 LOADNIL                          R31
      288 LOADNIL                          R32
      289 LOADNIL                          R33
      290 LOADNIL                          R34
      291 LOADNIL                          R35
      292 GETUPVAL                         R36 1
      293 GETTABLEKS                       R36 R36 K33 ["createElement"]
      295 GETUPVAL                         R37 8
      296 DUPTABLE                         R38 K38 [{["tag"] = "row gap-xsmall flex-x-fill items-stretch", [2], ["backgroundStyle"], ["onActivated"], ["onStateChanged"], ["LayoutOrder"]}]
      297 GETIMPORT                        R39 K41 [UDim2.new]
      299 LOADN                            R40 1
      300 GETTABLEKS                       R42 R0 K12 ["isHeader"]
      302 JUMPIFNOT                        R42 ; [+6]
      303 GETTABLEKS                       R42 R1 K42 ["Padding"]
      305 GETTABLEKS                       R42 R42 K43 ["Small"]
      307 MINUS                            R41 R42
      308 JUMP                             ; [+1]
      309 LOADN                            R41 0
      310 LOADN                            R42 0
      311 MOVE                             R43 R2
      312 CALL                             R39 4 1
      313 SETTABLEKS                       R39 R38 K0 ["Size"]
      315 SETTABLEKS                       R9 R38 K36 ["backgroundStyle"]
      317 GETTABLEKS                       R39 R0 K28 ["onActivated"]
      319 SETTABLEKS                       R39 R38 K28 ["onActivated"]
      321 GETTABLEKS                       R39 R0 K37 ["onStateChanged"]
      323 SETTABLEKS                       R39 R38 K37 ["onStateChanged"]
      325 GETTABLEKS                       R39 R0 K19 ["LayoutOrder"]
      327 SETTABLEKS                       R39 R38 K19 ["LayoutOrder"]
      329 DUPTABLE                         R39 K50 [{"Icon", "Type", "Name", "Value", "Override", "Actions"}]
      330 GETTABLEKS                       R41 R0 K51 ["valueType"]
      332 JUMPIFNOT                        R41 ; [+58]
      333 MOVE                             R40 R10
      334 LOADN                            R41 -1
      335 LOADK                            R42 K52 ["size-600-full no-flex"]
      336 GETTABLEKS                       R44 R6 K14 ["iconName"]
      338 JUMPIFNOT                        R44 ; [+49]
      339 GETUPVAL                         R43 1
      340 GETTABLEKS                       R43 R43 K33 ["createElement"]
      342 GETTABLEKS                       R45 R6 K53 ["tooltip"]
      344 JUMPIFNOT                        R45 ; [+2]
      345 GETUPVAL                         R44 9
      346 JUMP                             ; [+3]
      347 GETUPVAL                         R44 1
      348 GETTABLEKS                       R44 R44 K54 ["Fragment"]
      350 GETTABLEKS                       R46 R6 K53 ["tooltip"]
      352 JUMPIFNOT                        R46 ; [+6]
      353 DUPTABLE                         R45 K56 [{"title"}]
      354 GETTABLEKS                       R46 R6 K53 ["tooltip"]
      356 SETTABLEKS                       R46 R45 K55 ["title"]
      358 JUMP                             ; [+1]
      359 LOADNIL                          R45
      360 DUPTABLE                         R46 K57 [{"Icon"}]
      361 GETUPVAL                         R47 1
      362 GETTABLEKS                       R47 R47 K33 ["createElement"]
      364 GETUPVAL                         R48 10
      365 DUPTABLE                         R49 K61 [{"name", "size", "variant", "style"}]
      366 GETTABLEKS                       R50 R6 K14 ["iconName"]
      368 SETTABLEKS                       R50 R49 K32 ["name"]
      370 GETUPVAL                         R50 11
      371 GETTABLEKS                       R50 R50 K62 ["XSmall"]
      373 SETTABLEKS                       R50 R49 K58 ["size"]
      375 GETTABLEKS                       R50 R6 K63 ["iconVariant"]
      377 SETTABLEKS                       R50 R49 K59 ["variant"]
      379 GETTABLEKS                       R50 R6 K64 ["textStyle"]
      381 SETTABLEKS                       R50 R49 K60 ["style"]
      383 CALL                             R47 2 1
      384 SETTABLEKS                       R47 R46 K44 ["Icon"]
      386 CALL                             R43 3 1
      387 JUMP                             ; [+1]
      388 LOADNIL                          R43
      389 CALL                             R40 3 1
      390 JUMP                             ; [+1]
      391 LOADNIL                          R40
      392 SETTABLEKS                       R40 R39 K44 ["Icon"]
      394 JUMPIFNOT                        R12 ; [+30]
      395 MOVE                             R40 R10
      396 LOADN                            R41 1
      397 LOADK                            R42 K65 ["grow-2 size-0-full"]
      398 MOVE                             R43 R12
      399 DUPTABLE                         R44 K67 [{"input", "sortable", "onActivated", "onSecondaryActivated", "sortDirection", "testId"}]
      400 SETTABLEKS                       R13 R44 K27 ["input"]
      402 JUMPIFNOTEQKNIL                  R14 ; [+2]
      404 LOADB                            R45 0 +1
      405 LOADB                            R45 1
      406 SETTABLEKS                       R45 R44 K66 ["sortable"]
      408 MOVE                             R45 R14
      409 JUMPIF                           R45 ; [+5]
      410 JUMPIFNOT                        R15 ; [+3]
      411 GETTABLEKS                       R45 R0 K28 ["onActivated"]
      413 JUMP                             ; [+1]
      414 LOADNIL                          R45
      415 SETTABLEKS                       R45 R44 K28 ["onActivated"]
      417 SETTABLEKS                       R15 R44 K29 ["onSecondaryActivated"]
      419 SETTABLEKS                       R16 R44 K30 ["sortDirection"]
      421 SETTABLEKS                       R17 R44 K31 ["testId"]
      423 CALL                             R40 4 1
      424 JUMP                             ; [+1]
      425 LOADNIL                          R40
      426 SETTABLEKS                       R40 R39 K45 ["Type"]
      428 MOVE                             R40 R10
      429 LOADN                            R41 2
      430 LOADK                            R42 K68 ["grow-%* size-0-full"]
      431 JUMPIFNOT                        R11 ; [+2]
      432 LOADN                            R44 5
      433 JUMP                             ; [+1]
      434 LOADN                            R44 4
      435 NAMECALL                         R42 R42 K69 ["format"]
      437 CALL                             R42 2 1
      438 MOVE                             R43 R18
      439 DUPTABLE                         R44 K67 [{"input", "sortable", "onActivated", "onSecondaryActivated", "sortDirection", "testId"}]
      440 SETTABLEKS                       R19 R44 K27 ["input"]
      442 JUMPIFNOTEQKNIL                  R20 ; [+2]
      444 LOADB                            R45 0 +1
      445 LOADB                            R45 1
      446 SETTABLEKS                       R45 R44 K66 ["sortable"]
      448 MOVE                             R45 R20
      449 JUMPIF                           R45 ; [+5]
      450 JUMPIFNOT                        R21 ; [+3]
      451 GETTABLEKS                       R45 R0 K28 ["onActivated"]
      453 JUMP                             ; [+1]
      454 LOADNIL                          R45
      455 SETTABLEKS                       R45 R44 K28 ["onActivated"]
      457 SETTABLEKS                       R21 R44 K29 ["onSecondaryActivated"]
      459 SETTABLEKS                       R22 R44 K30 ["sortDirection"]
      461 SETTABLEKS                       R23 R44 K31 ["testId"]
      463 CALL                             R40 4 1
      464 SETTABLEKS                       R40 R39 K46 ["Name"]
      466 MOVE                             R40 R10
      467 LOADN                            R41 3
      468 LOADK                            R42 K70 ["grow-3 size-0-full"]
      469 MOVE                             R43 R24
      470 DUPTABLE                         R44 K72 [{"input", "sortable", "onActivated", "onSecondaryActivated", "sortDirection", "testId", "fontStyle"}]
      471 SETTABLEKS                       R25 R44 K27 ["input"]
      473 JUMPIFNOTEQKNIL                  R26 ; [+2]
      475 LOADB                            R45 0 +1
      476 LOADB                            R45 1
      477 SETTABLEKS                       R45 R44 K66 ["sortable"]
      479 MOVE                             R45 R26
      480 JUMPIF                           R45 ; [+5]
      481 JUMPIFNOT                        R27 ; [+3]
      482 GETTABLEKS                       R45 R0 K28 ["onActivated"]
      484 JUMP                             ; [+1]
      485 LOADNIL                          R45
      486 SETTABLEKS                       R45 R44 K28 ["onActivated"]
      488 SETTABLEKS                       R27 R44 K29 ["onSecondaryActivated"]
      490 SETTABLEKS                       R28 R44 K30 ["sortDirection"]
      492 SETTABLEKS                       R29 R44 K31 ["testId"]
      494 GETTABLEKS                       R46 R0 K12 ["isHeader"]
      496 JUMPIFNOT                        R46 ; [+2]
      497 MOVE                             R45 R8
      498 JUMP                             ; [+14]
      499 GETUPVAL                         R45 7
      500 GETTABLEKS                       R45 R45 K73 ["Dictionary"]
      502 GETTABLEKS                       R45 R45 K74 ["join"]
      504 MOVE                             R46 R8
      505 DUPTABLE                         R47 K76 [{"Font"}]
      506 JUMPIFNOT                        R7 ; [+2]
      507 GETUPVAL                         R48 12
      508 JUMP                             ; [+1]
      509 GETUPVAL                         R48 13
      510 SETTABLEKS                       R48 R47 K75 ["Font"]
      512 CALL                             R45 2 1
      513 SETTABLEKS                       R45 R44 K71 ["fontStyle"]
      515 CALL                             R40 4 1
      516 SETTABLEKS                       R40 R39 K47 ["Value"]
      518 JUMPIFNOT                        R11 ; [+23]
      519 MOVE                             R40 R10
      520 LOADN                            R41 4
      521 LOADK                            R42 K77 ["grow-4 size-0-full"]
      522 MOVE                             R43 R30
      523 DUPTABLE                         R44 K67 [{"input", "sortable", "onActivated", "onSecondaryActivated", "sortDirection", "testId"}]
      524 SETTABLEKS                       R31 R44 K27 ["input"]
      526 JUMPIFNOTEQKNIL                  R32 ; [+2]
      528 LOADB                            R45 0 +1
      529 LOADB                            R45 1
      530 SETTABLEKS                       R45 R44 K66 ["sortable"]
      532 SETTABLEKS                       R32 R44 K28 ["onActivated"]
      534 SETTABLEKS                       R33 R44 K29 ["onSecondaryActivated"]
      536 SETTABLEKS                       R34 R44 K30 ["sortDirection"]
      538 SETTABLEKS                       R35 R44 K31 ["testId"]
      540 CALL                             R40 4 1
      541 JUMP                             ; [+1]
      542 LOADNIL                          R40
      543 SETTABLEKS                       R40 R39 K48 ["Override"]
      545 GETTABLEKS                       R41 R0 K78 ["actions"]
      547 JUMPIFNOT                        R41 ; [+40]
      548 MOVE                             R40 R10
      549 LOADN                            R41 5
      550 LOADK                            R42 K79 ["no-flex align-x-right"]
      551 GETUPVAL                         R43 1
      552 GETTABLEKS                       R43 R43 K33 ["createElement"]
      554 GETUPVAL                         R44 1
      555 GETTABLEKS                       R44 R44 K54 ["Fragment"]
      557 LOADNIL                          R45
      558 GETTABLEKS                       R46 R0 K78 ["actions"]
      560 CALL                             R43 3 1
      561 DUPTABLE                         R44 K80 [{"size"}]
      562 GETIMPORT                        R45 K41 [UDim2.new]
      564 LOADN                            R46 0
      565 GETTABLEKS                       R50 R1 K0 ["Size"]
      567 GETTABLEKS                       R50 R50 K81 ["Size_600"]
      569 MULK                             R49 R50 K18 [2]
      570 GETTABLEKS                       R50 R1 K82 ["Gap"]
      572 GETTABLEKS                       R50 R50 K43 ["Small"]
      574 ADD                              R48 R49 R50
      575 GETTABLEKS                       R50 R1 K42 ["Padding"]
      577 GETTABLEKS                       R50 R50 K62 ["XSmall"]
      579 MULK                             R49 R50 K18 [2]
      580 ADD                              R47 R48 R49
      581 LOADN                            R48 1
      582 LOADN                            R49 0
      583 CALL                             R45 4 1
      584 SETTABLEKS                       R45 R44 K58 ["size"]
      586 CALL                             R40 4 1
      587 JUMP                             ; [+1]
      588 LOADNIL                          R40
      589 SETTABLEKS                       R40 R39 K49 ["Actions"]
      591 CALL                             R36 3 -1
      592 RETURN                           R36 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["FlagEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["React"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Cryo"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["Foundation"]
       23 CALL                             R4 1 1
       24 GETTABLEKS                       R5 R4 K10 ["Icon"]
       26 GETTABLEKS                       R6 R4 K11 ["Tooltip"]
       28 GETTABLEKS                       R7 R4 K12 ["View"]
       30 GETTABLEKS                       R8 R4 K13 ["Enums"]
       32 GETTABLEKS                       R8 R8 K14 ["IconSize"]
       34 GETTABLEKS                       R9 R4 K13 ["Enums"]
       36 GETTABLEKS                       R9 R9 K15 ["IconVariant"]
       38 GETTABLEKS                       R10 R4 K16 ["Hooks"]
       40 GETTABLEKS                       R10 R10 K17 ["useTokens"]
       42 GETIMPORT                        R11 K6 [require]
       44 GETIMPORT                        R12 K1 [script]
       46 GETTABLEKS                       R12 R12 K4 ["Parent"]
       48 GETTABLEKS                       R12 R12 K18 ["FlagRowCell"]
       50 CALL                             R11 1 1
       51 GETIMPORT                        R12 K6 [require]
       53 GETTABLEKS                       R13 R0 K19 ["Util"]
       55 GETTABLEKS                       R13 R13 K20 ["Localization"]
       57 GETTABLEKS                       R13 R13 K21 ["Translator"]
       59 CALL                             R12 1 1
       60 GETIMPORT                        R13 K6 [require]
       62 GETTABLEKS                       R14 R0 K19 ["Util"]
       64 GETTABLEKS                       R14 R14 K20 ["Localization"]
       66 GETTABLEKS                       R14 R14 K22 ["Constants"]
       68 CALL                             R13 1 1
       69 GETIMPORT                        R14 K6 [require]
       71 GETTABLEKS                       R15 R0 K13 ["Enums"]
       73 GETTABLEKS                       R15 R15 K23 ["OverrideStatus"]
       75 CALL                             R14 1 1
       76 GETIMPORT                        R15 K26 [Font.new]
       78 LOADK                            R16 K27 ["rbxasset://fonts/families/BuilderMono.json"]
       79 GETIMPORT                        R17 K31 [Enum.FontWeight.Regular]
       81 GETIMPORT                        R18 K34 [Enum.FontStyle.Normal]
       83 CALL                             R15 3 1
       84 GETIMPORT                        R16 K26 [Font.new]
       86 LOADK                            R17 K27 ["rbxasset://fonts/families/BuilderMono.json"]
       87 GETIMPORT                        R18 K36 [Enum.FontWeight.Bold]
       89 GETIMPORT                        R19 K34 [Enum.FontStyle.Normal]
       91 CALL                             R16 3 1
       92 GETIMPORT                        R17 K6 [require]
       94 GETTABLEKS                       R18 R0 K13 ["Enums"]
       96 GETTABLEKS                       R18 R18 K37 ["SortDirection"]
       98 CALL                             R17 1 1
       99 DUPCLOSURE                       R18 K38 [PROTO_0]
      100 DUPCLOSURE                       R19 K39 [PROTO_3]
      101 CAPTURE                          VAL R10
      102 CAPTURE                          VAL R2
      103 CAPTURE                          VAL R9
      104 CAPTURE                          VAL R14
      105 CAPTURE                          VAL R12
      106 CAPTURE                          VAL R13
      107 CAPTURE                          VAL R11
      108 CAPTURE                          VAL R3
      109 CAPTURE                          VAL R7
      110 CAPTURE                          VAL R6
      111 CAPTURE                          VAL R5
      112 CAPTURE                          VAL R8
      113 CAPTURE                          VAL R16
      114 CAPTURE                          VAL R15
      115 GETTABLEKS                       R20 R2 K40 ["memo"]
      117 MOVE                             R21 R19
      118 CALL                             R20 1 -1
      119 RETURN                           R20 -1
