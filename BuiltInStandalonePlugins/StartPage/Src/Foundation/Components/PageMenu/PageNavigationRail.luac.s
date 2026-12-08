PROTO_0:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 DUPTABLE                         R8 K4 [{"id", "text", "icon", "selectedIcon"}]
        7 GETTABLEKS                       R9 R5 K5 ["TextKey"]
        9 SETTABLEKS                       R9 R8 K0 ["id"]
       11 GETUPVAL                         R9 1
       12 LOADK                            R11 K6 ["Plugin"]
       13 GETTABLEKS                       R12 R5 K5 ["TextKey"]
       15 NAMECALL                         R9 R9 K7 ["getText"]
       17 CALL                             R9 3 1
       18 SETTABLEKS                       R9 R8 K1 ["text"]
       20 GETTABLEKS                       R9 R5 K8 ["NavIcon"]
       22 JUMPIF                           R9 ; [+5]
       23 DUPTABLE                         R9 K12 [{["type"] = "Image", ["image"]}]
       24 GETTABLEKS                       R10 R5 K13 ["Icon"]
       26 SETTABLEKS                       R10 R9 K11 ["image"]
       28 SETTABLEKS                       R9 R8 K2 ["icon"]
       30 GETTABLEKS                       R10 R5 K8 ["NavIcon"]
       32 JUMPIFNOT                        R10 ; [+2]
       33 LOADNIL                          R9
       34 JUMP                             ; [+5]
       35 DUPTABLE                         R9 K12 [{["type"] = "Image", ["image"]}]
       36 GETTABLEKS                       R10 R5 K14 ["ActiveIcon"]
       38 SETTABLEKS                       R10 R9 K11 ["image"]
       40 SETTABLEKS                       R9 R8 K3 ["selectedIcon"]
       42 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
       44 MOVE                             R7 R0
       45 GETIMPORT                        R6 K17 [table.insert]
       47 CALL                             R6 2 0
       48 FORGLOOP                         R1 2 ; [-43]
       50 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["TextKey"]
        6 JUMPIFNOTEQ                      R6 R0 ; [+5]
        8 GETUPVAL                         R6 1
        9 MOVE                             R7 R5
       10 CALL                             R6 1 0
       11 RETURN                           R0 0
       12 FORGLOOP                         R1 2 ; [-9]
       14 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["openLink"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R2 R0 K1 ["pages"]
        6 GETTABLEKS                       R3 R0 K2 ["onPageSwap"]
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R5 R0 K3 ["isCollapsed"]
       11 CALL                             R4 1 1
       12 GETUPVAL                         R5 2
       13 CALL                             R5 0 1
       14 GETUPVAL                         R6 3
       15 GETTABLEKS                       R6 R6 K4 ["useMemo"]
       17 NEWCLOSURE                       R7 P0
       18 CAPTURE                          VAL R2
       19 CAPTURE                          VAL R1
       20 NEWTABLE                         R8 0 2
       22 MOVE                             R9 R2
       23 MOVE                             R10 R1
       24 SETLIST                          R8 R9 2 [1]
       26 CALL                             R6 2 1
       27 GETUPVAL                         R7 3
       28 GETTABLEKS                       R7 R7 K5 ["useCallback"]
       30 NEWCLOSURE                       R8 P1
       31 CAPTURE                          VAL R2
       32 CAPTURE                          VAL R3
       33 NEWTABLE                         R9 0 2
       35 MOVE                             R10 R2
       36 MOVE                             R11 R3
       37 SETLIST                          R9 R10 2 [1]
       39 CALL                             R7 2 1
       40 GETUPVAL                         R8 3
       41 GETTABLEKS                       R8 R8 K6 ["createElement"]
       43 GETUPVAL                         R9 4
       44 DUPTABLE                         R10 K19 [{["LayoutOrder"], ["activeItemId"], ["onActivated"], ["isCollapsed"], ["collapsedLabels"], ["stickyHeader"] = True, ["stickyFooter"] = True, ["testId"] = "--start-page-NavigationRail", ["header"], ["items"], ["footerItems"]}]
       45 GETTABLEKS                       R11 R0 K7 ["LayoutOrder"]
       47 SETTABLEKS                       R11 R10 K7 ["LayoutOrder"]
       49 GETTABLEKS                       R11 R0 K20 ["selectedPage"]
       51 GETTABLEKS                       R11 R11 K21 ["TextKey"]
       53 SETTABLEKS                       R11 R10 K8 ["activeItemId"]
       55 SETTABLEKS                       R7 R10 K9 ["onActivated"]
       57 GETTABLEKS                       R11 R0 K3 ["isCollapsed"]
       59 SETTABLEKS                       R11 R10 K3 ["isCollapsed"]
       61 GETUPVAL                         R11 5
       62 SETTABLEKS                       R11 R10 K10 ["collapsedLabels"]
       64 GETUPVAL                         R11 3
       65 GETTABLEKS                       R11 R11 K6 ["createElement"]
       67 GETUPVAL                         R12 6
       68 DUPTABLE                         R13 K25 [{["tag"], ["padding"], ["testId"] = "--start-page-NavigationRail-header-content"}]
       69 LOADK                            R14 K26 ["col size-full-0 auto-y %*"]
       70 GETUPVAL                         R17 5
       71 JUMPIFNOT                        R17 ; [+2]
       72 LOADK                            R16 K27 ["gap-small"]
       73 JUMP                             ; [+1]
       74 LOADK                            R16 K28 ["gap-xxsmall"]
       75 NAMECALL                         R14 R14 K29 ["format"]
       77 CALL                             R14 2 1
       78 SETTABLEKS                       R14 R13 K22 ["tag"]
       80 GETUPVAL                         R15 5
       81 JUMPIFNOT                        R15 ; [+2]
       82 LOADNIL                          R14
       83 JUMP                             ; [+16]
       84 DUPTABLE                         R14 K31 [{"bottom"}]
       85 GETIMPORT                        R15 K34 [UDim.new]
       87 LOADN                            R16 0
       88 GETTABLEKS                       R18 R5 K35 ["Size"]
       90 GETTABLEKS                       R18 R18 K36 ["Size_50"]
       92 GETTABLEKS                       R19 R5 K35 ["Size"]
       94 GETTABLEKS                       R19 R19 K37 ["Size_200"]
       96 SUB                              R17 R18 R19
       97 CALL                             R15 2 1
       98 SETTABLEKS                       R15 R14 K30 ["bottom"]
      100 SETTABLEKS                       R14 R13 K23 ["padding"]
      102 DUPTABLE                         R14 K41 [{"StudioLogo", "GroupSelector", "NewButton"}]
      103 GETUPVAL                         R15 3
      104 GETTABLEKS                       R15 R15 K6 ["createElement"]
      106 GETUPVAL                         R16 7
      107 DUPTABLE                         R17 K44 [{["LayoutOrder"] = 1, ["isCollapsed"], ["labelTransparency"]}]
      108 GETTABLEKS                       R18 R4 K45 ["isCompact"]
      110 SETTABLEKS                       R18 R17 K3 ["isCollapsed"]
      112 GETTABLEKS                       R18 R4 K43 ["labelTransparency"]
      114 SETTABLEKS                       R18 R17 K43 ["labelTransparency"]
      116 CALL                             R15 2 1
      117 SETTABLEKS                       R15 R14 K38 ["StudioLogo"]
      119 GETUPVAL                         R15 3
      120 GETTABLEKS                       R15 R15 K6 ["createElement"]
      122 GETUPVAL                         R16 8
      123 DUPTABLE                         R17 K47 [{["LayoutOrder"] = 2, ["isCollapsed"], ["labelTransparency"]}]
      124 GETTABLEKS                       R18 R4 K45 ["isCompact"]
      126 SETTABLEKS                       R18 R17 K3 ["isCollapsed"]
      128 GETTABLEKS                       R18 R4 K43 ["labelTransparency"]
      130 SETTABLEKS                       R18 R17 K43 ["labelTransparency"]
      132 CALL                             R15 2 1
      133 SETTABLEKS                       R15 R14 K39 ["GroupSelector"]
      135 GETUPVAL                         R15 3
      136 GETTABLEKS                       R15 R15 K6 ["createElement"]
      138 GETUPVAL                         R16 9
      139 DUPTABLE                         R17 K49 [{["LayoutOrder"] = 3, ["isCollapsed"], ["labelTransparency"]}]
      140 GETTABLEKS                       R18 R4 K45 ["isCompact"]
      142 SETTABLEKS                       R18 R17 K3 ["isCollapsed"]
      144 GETTABLEKS                       R18 R4 K43 ["labelTransparency"]
      146 SETTABLEKS                       R18 R17 K43 ["labelTransparency"]
      148 CALL                             R15 2 1
      149 SETTABLEKS                       R15 R14 K40 ["NewButton"]
      151 CALL                             R11 3 1
      152 SETTABLEKS                       R11 R10 K16 ["header"]
      154 SETTABLEKS                       R6 R10 K17 ["items"]
      156 NEWTABLE                         R11 0 2
      158 DUPTABLE                         R12 K55 [{["id"] = "PageNavigationRail.CreatorHub", ["text"], ["icon"], ["onActivated"], ["testId"] = "--start-page-NavigationRail-CreatorHub"}]
      159 GETUPVAL                         R14 5
      160 JUMPIFNOT                        R14 ; [+9]
      161 GETTABLEKS                       R14 R4 K56 ["isPastMidpoint"]
      163 JUMPIFNOT                        R14 ; [+6]
      164 LOADK                            R15 K57 ["Plugin"]
      165 LOADK                            R16 K58 ["PageMenu.Hub"]
      166 NAMECALL                         R13 R1 K59 ["getText"]
      168 CALL                             R13 3 1
      169 JUMP                             ; [+5]
      170 LOADK                            R15 K60 ["DiscoverStudioPlaceholder"]
      171 LOADK                            R16 K61 ["CreatorHub.Title"]
      172 NAMECALL                         R13 R1 K59 ["getText"]
      174 CALL                             R13 3 1
      175 SETTABLEKS                       R13 R12 K52 ["text"]
      177 DUPTABLE                         R13 K64 [{"name", "variant"}]
      178 GETUPVAL                         R14 10
      179 GETTABLEKS                       R14 R14 K65 ["Tilt"]
      181 SETTABLEKS                       R14 R13 K62 ["name"]
      183 GETUPVAL                         R14 11
      184 GETTABLEKS                       R14 R14 K66 ["Filled"]
      186 SETTABLEKS                       R14 R13 K63 ["variant"]
      188 SETTABLEKS                       R13 R12 K53 ["icon"]
      190 DUPCLOSURE                       R13 K67 [PROTO_2]
      191 CAPTURE                          UPVAL U12
      192 CAPTURE                          UPVAL U13
      193 SETTABLEKS                       R13 R12 K9 ["onActivated"]
      195 DUPTABLE                         R13 K70 [{["id"] = "PageNavigationRail.Toggle", ["text"], ["icon"], ["onActivated"], ["testId"] = "--start-page-NavigationRail-Toggle"}]
      196 LOADK                            R16 K57 ["Plugin"]
      197 GETUPVAL                         R18 5
      198 JUMPIFNOT                        R18 ; [+7]
      199 GETTABLEKS                       R18 R4 K56 ["isPastMidpoint"]
      201 JUMPIFNOT                        R18 ; [+2]
      202 LOADK                            R17 K71 ["PageMenu.Show"]
      203 JUMP                             ; [+8]
      204 LOADK                            R17 K72 ["PageMenu.Hide"]
      205 JUMP                             ; [+6]
      206 GETTABLEKS                       R18 R4 K45 ["isCompact"]
      208 JUMPIFNOT                        R18 ; [+2]
      209 LOADK                            R17 K73 ["PageMenu.Open"]
      210 JUMP                             ; [+1]
      211 LOADK                            R17 K72 ["PageMenu.Hide"]
      212 NAMECALL                         R14 R1 K59 ["getText"]
      214 CALL                             R14 3 1
      215 SETTABLEKS                       R14 R13 K52 ["text"]
      217 DUPTABLE                         R14 K64 [{"name", "variant"}]
      218 GETUPVAL                         R15 10
      219 GETTABLEKS                       R15 R15 K74 ["Sidebar"]
      221 SETTABLEKS                       R15 R14 K62 ["name"]
      223 GETTABLEKS                       R16 R0 K3 ["isCollapsed"]
      225 JUMPIFNOT                        R16 ; [+4]
      226 GETUPVAL                         R15 11
      227 GETTABLEKS                       R15 R15 K75 ["Regular"]
      229 JUMP                             ; [+3]
      230 GETUPVAL                         R15 11
      231 GETTABLEKS                       R15 R15 K66 ["Filled"]
      233 SETTABLEKS                       R15 R14 K63 ["variant"]
      235 SETTABLEKS                       R14 R13 K53 ["icon"]
      237 GETTABLEKS                       R14 R0 K76 ["toggleIsCollapsed"]
      239 SETTABLEKS                       R14 R13 K9 ["onActivated"]
      241 SETLIST                          R11 R12 2 [1]
      243 SETTABLEKS                       R11 R10 K18 ["footerItems"]
      245 CALL                             R8 2 -1
      246 RETURN                           R8 -1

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
       25 GETTABLEKS                       R4 R2 K11 ["RobloxAPI"]
       27 GETTABLEKS                       R4 R4 K12 ["Url"]
       29 GETIMPORT                        R5 K5 [require]
       31 GETTABLEKS                       R6 R0 K13 ["Src"]
       33 GETTABLEKS                       R6 R6 K14 ["Util"]
       35 GETTABLEKS                       R6 R6 K15 ["Foundation"]
       37 CALL                             R5 1 1
       38 GETTABLEKS                       R6 R5 K16 ["View"]
       40 GETTABLEKS                       R7 R5 K17 ["NavigationRail"]
       42 GETTABLEKS                       R8 R5 K18 ["Enums"]
       44 GETTABLEKS                       R8 R8 K19 ["IconName"]
       46 GETTABLEKS                       R9 R5 K18 ["Enums"]
       48 GETTABLEKS                       R9 R9 K20 ["IconVariant"]
       50 GETTABLEKS                       R10 R5 K21 ["Hooks"]
       52 GETTABLEKS                       R10 R10 K22 ["useTokens"]
       54 GETIMPORT                        R11 K5 [require]
       56 GETIMPORT                        R12 K1 [script]
       58 GETTABLEKS                       R12 R12 K23 ["Parent"]
       60 GETTABLEKS                       R12 R12 K24 ["NewButton"]
       62 CALL                             R11 1 1
       63 GETIMPORT                        R12 K5 [require]
       65 GETIMPORT                        R13 K1 [script]
       67 GETTABLEKS                       R13 R13 K23 ["Parent"]
       69 GETTABLEKS                       R13 R13 K25 ["GroupSelector"]
       71 CALL                             R12 1 1
       72 GETIMPORT                        R13 K5 [require]
       74 GETIMPORT                        R14 K1 [script]
       76 GETTABLEKS                       R14 R14 K23 ["Parent"]
       78 GETTABLEKS                       R14 R14 K26 ["StudioLogo"]
       80 CALL                             R13 1 1
       81 GETIMPORT                        R14 K5 [require]
       83 GETTABLEKS                       R15 R0 K13 ["Src"]
       85 GETTABLEKS                       R15 R15 K21 ["Hooks"]
       87 GETTABLEKS                       R15 R15 K27 ["useRailLabelFade"]
       89 CALL                             R14 1 1
       90 GETIMPORT                        R15 K5 [require]
       92 GETTABLEKS                       R16 R0 K13 ["Src"]
       94 GETTABLEKS                       R16 R16 K14 ["Util"]
       96 GETTABLEKS                       R16 R16 K28 ["Services"]
       98 CALL                             R15 1 1
       99 GETTABLEKS                       R16 R15 K29 ["StartPageManager"]
      101 GETIMPORT                        R17 K5 [require]
      103 GETTABLEKS                       R18 R0 K13 ["Src"]
      105 GETTABLEKS                       R18 R18 K30 ["SharedFlags"]
      107 GETTABLEKS                       R18 R18 K31 ["getFFlagLuaStartPageNavigationRailCollapsedLabels"]
      109 CALL                             R17 1 1
      110 CALL                             R17 0 1
      111 GETTABLEKS                       R18 R4 K32 ["new"]
      113 CALL                             R18 0 1
      114 GETTABLEKS                       R18 R18 K33 ["CREATOR_HUB_URL"]
      116 GETIMPORT                        R19 K5 [require]
      118 GETTABLEKS                       R20 R0 K13 ["Src"]
      120 GETTABLEKS                       R20 R20 K34 ["Types"]
      122 CALL                             R19 1 1
      123 DUPCLOSURE                       R20 K35 [PROTO_3]
      124 CAPTURE                          VAL R3
      125 CAPTURE                          VAL R14
      126 CAPTURE                          VAL R10
      127 CAPTURE                          VAL R1
      128 CAPTURE                          VAL R7
      129 CAPTURE                          VAL R17
      130 CAPTURE                          VAL R6
      131 CAPTURE                          VAL R13
      132 CAPTURE                          VAL R12
      133 CAPTURE                          VAL R11
      134 CAPTURE                          VAL R8
      135 CAPTURE                          VAL R9
      136 CAPTURE                          VAL R16
      137 CAPTURE                          VAL R18
      138 RETURN                           R20 1
