PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NOT                              R1 R2
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["sort"]
        6 JUMPIFNOTEQ                      R0 R6 ; [+8]
        8 GETUPVAL                         R6 1
        9 GETTABLEKS                       R6 R6 K1 ["onSortChanged"]
       11 GETTABLEKS                       R7 R5 K0 ["sort"]
       13 CALL                             R6 1 0
       14 JUMP                             ; [+2]
       15 FORGLOOP                         R1 2 ; [-12]
       17 GETUPVAL                         R1 2
       18 LOADB                            R2 0
       19 CALL                             R1 1 0
       20 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 CALL                             R2 0 1
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K1 ["useState"]
        9 LOADB                            R4 0
       10 CALL                             R3 1 2
       11 NEWCLOSURE                       R5 P0
       12 CAPTURE                          VAL R4
       13 CAPTURE                          VAL R3
       14 NEWCLOSURE                       R6 P1
       15 CAPTURE                          VAL R4
       16 NEWTABLE                         R7 0 0
       18 GETUPVAL                         R8 3
       19 LOADNIL                          R9
       20 LOADNIL                          R10
       21 FORGPREP                         R8
       22 GETTABLEKS                       R13 R12 K2 ["sort"]
       24 GETUPVAL                         R14 2
       25 GETTABLEKS                       R14 R14 K3 ["createElement"]
       27 GETUPVAL                         R15 4
       28 GETTABLEKS                       R15 R15 K4 ["Item"]
       30 DUPTABLE                         R16 K13 [{["LayoutOrder"], ["id"], ["text"], ["isChecked"], ["menuHasCheck"] = True, ["testId"] = "--start-page-GroupSelector-SortItem"}]
       31 SETTABLEKS                       R11 R16 K5 ["LayoutOrder"]
       33 GETTABLEKS                       R17 R12 K2 ["sort"]
       35 SETTABLEKS                       R17 R16 K6 ["id"]
       37 LOADK                            R19 K14 ["Plugin"]
       38 GETTABLEKS                       R20 R12 K15 ["textKey"]
       40 NAMECALL                         R17 R1 K16 ["getText"]
       42 CALL                             R17 3 1
       43 SETTABLEKS                       R17 R16 K7 ["text"]
       45 GETTABLEKS                       R18 R0 K2 ["sort"]
       47 GETTABLEKS                       R19 R12 K2 ["sort"]
       49 JUMPIFEQ                         R18 R19 ; [+2]
       51 LOADB                            R17 0 +1
       52 LOADB                            R17 1
       53 SETTABLEKS                       R17 R16 K8 ["isChecked"]
       55 CALL                             R14 2 1
       56 SETTABLE                         R14 R7 R13
       57 FORGLOOP                         R8 2 ; [-36]
       59 GETUPVAL                         R8 2
       60 GETTABLEKS                       R8 R8 K3 ["createElement"]
       62 GETUPVAL                         R9 5
       63 GETTABLEKS                       R9 R9 K17 ["Root"]
       65 DUPTABLE                         R10 K20 [{["isOpen"], ["testId"] = "--start-page-GroupSelector-SortMenu"}]
       66 SETTABLEKS                       R3 R10 K18 ["isOpen"]
       68 DUPTABLE                         R11 K24 [{"Anchor", "Button", "Content"}]
       69 GETUPVAL                         R12 2
       70 GETTABLEKS                       R12 R12 K3 ["createElement"]
       72 GETUPVAL                         R13 5
       73 GETTABLEKS                       R13 R13 K21 ["Anchor"]
       75 DUPTABLE                         R14 K26 [{"anchorRef"}]
       76 GETTABLEKS                       R15 R0 K25 ["anchorRef"]
       78 SETTABLEKS                       R15 R14 K25 ["anchorRef"]
       80 CALL                             R12 2 1
       81 SETTABLEKS                       R12 R11 K21 ["Anchor"]
       83 GETUPVAL                         R12 2
       84 GETTABLEKS                       R12 R12 K3 ["createElement"]
       86 GETUPVAL                         R13 6
       87 DUPTABLE                         R14 K32 [{["LayoutOrder"], ["icon"], ["size"], ["variant"], ["onActivated"], ["testId"] = "--start-page-GroupSelector-SortButton"}]
       88 GETTABLEKS                       R15 R0 K5 ["LayoutOrder"]
       90 SETTABLEKS                       R15 R14 K5 ["LayoutOrder"]
       92 GETUPVAL                         R15 7
       93 GETTABLEKS                       R15 R15 K33 ["TwoArrowsDownAndUp"]
       95 SETTABLEKS                       R15 R14 K27 ["icon"]
       97 GETUPVAL                         R15 8
       98 GETTABLEKS                       R15 R15 K34 ["Small"]
      100 SETTABLEKS                       R15 R14 K28 ["size"]
      102 GETUPVAL                         R15 9
      103 GETTABLEKS                       R15 R15 K35 ["Utility"]
      105 SETTABLEKS                       R15 R14 K29 ["variant"]
      107 SETTABLEKS                       R5 R14 K30 ["onActivated"]
      109 CALL                             R12 2 1
      110 SETTABLEKS                       R12 R11 K22 ["Button"]
      112 GETUPVAL                         R12 2
      113 GETTABLEKS                       R12 R12 K3 ["createElement"]
      115 GETUPVAL                         R13 5
      116 GETTABLEKS                       R13 R13 K23 ["Content"]
      118 DUPTABLE                         R14 K43 [{["side"], ["align"], ["hasArrow"] = False, ["onPressedOutside"], ["backgroundStyle"], ["radius"]}]
      119 DUPTABLE                         R15 K46 [{"position", "offset"}]
      120 GETUPVAL                         R16 10
      121 GETTABLEKS                       R16 R16 K47 ["Right"]
      123 SETTABLEKS                       R16 R15 K44 ["position"]
      125 GETTABLEKS                       R16 R2 K48 ["Padding"]
      127 GETTABLEKS                       R16 R16 K34 ["Small"]
      129 SETTABLEKS                       R16 R15 K45 ["offset"]
      131 SETTABLEKS                       R15 R14 K36 ["side"]
      133 GETUPVAL                         R15 11
      134 GETTABLEKS                       R15 R15 K49 ["Start"]
      136 SETTABLEKS                       R15 R14 K37 ["align"]
      138 SETTABLEKS                       R6 R14 K40 ["onPressedOutside"]
      140 GETTABLEKS                       R15 R2 K50 ["Color"]
      142 GETTABLEKS                       R15 R15 K51 ["Surface"]
      144 GETTABLEKS                       R15 R15 K52 ["Surface_200"]
      146 SETTABLEKS                       R15 R14 K41 ["backgroundStyle"]
      148 GETUPVAL                         R15 12
      149 GETTABLEKS                       R15 R15 K53 ["Medium"]
      151 SETTABLEKS                       R15 R14 K42 ["radius"]
      153 DUPTABLE                         R15 K55 [{"Panel"}]
      154 GETUPVAL                         R16 2
      155 GETTABLEKS                       R16 R16 K3 ["createElement"]
      157 GETUPVAL                         R17 13
      158 DUPTABLE                         R18 K59 [{["Size"], ["tag"] = "col auto-y radius-medium clip"}]
      159 GETIMPORT                        R19 K62 [UDim2.fromOffset]
      161 GETUPVAL                         R20 14
      162 GETTABLEKS                       R20 R20 K63 ["GROUP_SORT_MENU_WIDTH"]
      164 LOADN                            R21 0
      165 CALL                             R19 2 1
      166 SETTABLEKS                       R19 R18 K56 ["Size"]
      168 DUPTABLE                         R19 K65 [{"Menu"}]
      169 GETUPVAL                         R20 2
      170 GETTABLEKS                       R20 R20 K3 ["createElement"]
      172 GETUPVAL                         R21 4
      173 GETTABLEKS                       R21 R21 K17 ["Root"]
      175 DUPTABLE                         R22 K67 [{"size", "width", "onActivated"}]
      176 GETUPVAL                         R23 8
      177 GETTABLEKS                       R23 R23 K34 ["Small"]
      179 SETTABLEKS                       R23 R22 K28 ["size"]
      181 GETIMPORT                        R23 K70 [UDim.new]
      183 LOADN                            R24 0
      184 GETUPVAL                         R25 14
      185 GETTABLEKS                       R25 R25 K63 ["GROUP_SORT_MENU_WIDTH"]
      187 CALL                             R23 2 1
      188 SETTABLEKS                       R23 R22 K66 ["width"]
      190 NEWCLOSURE                       R23 P2
      191 CAPTURE                          UPVAL U3
      192 CAPTURE                          VAL R0
      193 CAPTURE                          VAL R4
      194 SETTABLEKS                       R23 R22 K30 ["onActivated"]
      196 DUPTABLE                         R23 K72 [{"Sorts"}]
      197 GETUPVAL                         R24 2
      198 GETTABLEKS                       R24 R24 K3 ["createElement"]
      200 GETUPVAL                         R25 4
      201 GETTABLEKS                       R25 R25 K73 ["Group"]
      203 DUPTABLE                         R26 K76 [{["LayoutOrder"] = 1, ["title"], ["menuHasCheck"] = True}]
      204 LOADK                            R29 K14 ["Plugin"]
      205 LOADK                            R30 K77 ["SortDropdown.Placeholder"]
      206 NAMECALL                         R27 R1 K16 ["getText"]
      208 CALL                             R27 3 1
      209 SETTABLEKS                       R27 R26 K75 ["title"]
      211 MOVE                             R27 R7
      212 CALL                             R24 3 1
      213 SETTABLEKS                       R24 R23 K71 ["Sorts"]
      215 CALL                             R20 3 1
      216 SETTABLEKS                       R20 R19 K64 ["Menu"]
      218 CALL                             R16 3 1
      219 SETTABLEKS                       R16 R15 K54 ["Panel"]
      221 CALL                             R12 3 1
      222 SETTABLEKS                       R12 R11 K23 ["Content"]
      224 CALL                             R8 3 -1
      225 RETURN                           R8 -1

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
       34 GETTABLEKS                       R5 R4 K14 ["View"]
       36 GETTABLEKS                       R6 R4 K15 ["IconButton"]
       38 GETTABLEKS                       R7 R4 K16 ["Popover"]
       40 GETTABLEKS                       R8 R4 K17 ["UNSTABLE"]
       42 GETTABLEKS                       R8 R8 K18 ["BaseMenu"]
       44 GETTABLEKS                       R9 R4 K19 ["Hooks"]
       46 GETTABLEKS                       R9 R9 K20 ["useTokens"]
       48 GETTABLEKS                       R10 R4 K21 ["Enums"]
       50 GETTABLEKS                       R10 R10 K22 ["ButtonVariant"]
       52 GETTABLEKS                       R11 R4 K21 ["Enums"]
       54 GETTABLEKS                       R11 R11 K23 ["IconName"]
       56 GETTABLEKS                       R12 R4 K21 ["Enums"]
       58 GETTABLEKS                       R12 R12 K24 ["InputSize"]
       60 GETTABLEKS                       R13 R4 K21 ["Enums"]
       62 GETTABLEKS                       R13 R13 K25 ["PopoverAlign"]
       64 GETTABLEKS                       R14 R4 K21 ["Enums"]
       66 GETTABLEKS                       R14 R14 K26 ["PopoverSide"]
       68 GETTABLEKS                       R15 R4 K21 ["Enums"]
       70 GETTABLEKS                       R15 R15 K27 ["Radius"]
       72 GETIMPORT                        R16 K5 [require]
       74 GETIMPORT                        R17 K1 [script]
       76 GETTABLEKS                       R17 R17 K28 ["Parent"]
       78 GETTABLEKS                       R17 R17 K29 ["Constants"]
       80 CALL                             R16 1 1
       81 GETIMPORT                        R17 K5 [require]
       83 GETIMPORT                        R18 K1 [script]
       85 GETTABLEKS                       R18 R18 K28 ["Parent"]
       87 GETTABLEKS                       R18 R18 K30 ["GroupSort"]
       89 CALL                             R17 1 1
       90 GETTABLEKS                       R18 R17 K30 ["GroupSort"]
       92 NEWTABLE                         R19 0 2
       94 DUPTABLE                         R20 K34 [{["sort"], ["textKey"] = "SortOptions.Alphabetical"}]
       95 GETTABLEKS                       R21 R18 K35 ["Alphabetical"]
       97 SETTABLEKS                       R21 R20 K31 ["sort"]
       99 DUPTABLE                         R21 K37 [{["sort"], ["textKey"] = "SortOptions.Created"}]
      100 GETTABLEKS                       R22 R18 K38 ["CreatedAt"]
      102 SETTABLEKS                       R22 R21 K31 ["sort"]
      104 SETLIST                          R19 R20 2 [1]
      106 DUPCLOSURE                       R20 K39 [PROTO_3]
      107 CAPTURE                          VAL R3
      108 CAPTURE                          VAL R9
      109 CAPTURE                          VAL R1
      110 CAPTURE                          VAL R19
      111 CAPTURE                          VAL R8
      112 CAPTURE                          VAL R7
      113 CAPTURE                          VAL R6
      114 CAPTURE                          VAL R11
      115 CAPTURE                          VAL R12
      116 CAPTURE                          VAL R10
      117 CAPTURE                          VAL R14
      118 CAPTURE                          VAL R13
      119 CAPTURE                          VAL R15
      120 CAPTURE                          VAL R5
      121 CAPTURE                          VAL R16
      122 RETURN                           R20 1
