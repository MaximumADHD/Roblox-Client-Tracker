PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["progress"]
        3 NAMECALL                         R1 R1 K1 ["getValue"]
        5 CALL                             R1 1 1
        6 LOADK                            R2 K2 [0.5]
        7 JUMPIFLE                         R2 R1 ; [+2]
        9 LOADB                            R0 0 +1
       10 LOADB                            R0 1
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K3 ["current"]
       14 JUMPIFEQ                         R1 R0 ; [+7]
       16 GETUPVAL                         R1 1
       17 SETTABLEKS                       R0 R1 K3 ["current"]
       19 GETUPVAL                         R1 2
       20 MOVE                             R2 R0
       21 CALL                             R1 1 0
       22 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onCompactChange"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 2
        6 CALL                             R0 0 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETTABLEKS                       R2 R1 K0 ["isCollapsed"]
        4 JUMPIFNOT                        R2 ; [+3]
        5 GETTABLEKS                       R3 R1 K1 ["isAnimating"]
        7 NOT                              R2 R3
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K2 ["useRef"]
       11 GETTABLEKS                       R4 R1 K0 ["isCollapsed"]
       13 CALL                             R3 1 1
       14 GETTABLEKS                       R4 R0 K3 ["onMidpointChange"]
       16 GETUPVAL                         R5 1
       17 GETTABLEKS                       R5 R5 K4 ["useCallback"]
       19 NEWCLOSURE                       R6 P0
       20 CAPTURE                          VAL R1
       21 CAPTURE                          VAL R3
       22 CAPTURE                          VAL R4
       23 NEWTABLE                         R7 0 2
       25 GETTABLEKS                       R8 R1 K5 ["progress"]
       27 MOVE                             R9 R4
       28 SETLIST                          R7 R8 2 [1]
       30 CALL                             R5 2 1
       31 GETUPVAL                         R6 1
       32 GETTABLEKS                       R6 R6 K6 ["useEffect"]
       34 NEWCLOSURE                       R7 P1
       35 CAPTURE                          VAL R0
       36 CAPTURE                          VAL R2
       37 CAPTURE                          VAL R5
       38 NEWTABLE                         R8 0 3
       40 MOVE                             R9 R2
       41 GETTABLEKS                       R10 R0 K7 ["onCompactChange"]
       43 MOVE                             R11 R5
       44 SETLIST                          R8 R9 3 [1]
       46 CALL                             R6 2 0
       47 GETUPVAL                         R6 1
       48 GETTABLEKS                       R6 R6 K8 ["createElement"]
       50 GETUPVAL                         R7 2
       51 DUPTABLE                         R8 K14 [{["onAbsoluteSizeChanged"], ["tag"] = "col gap-small size-full-0 auto-y", ["testId"] = "--start-page-NavigationRail-header-content"}]
       52 SETTABLEKS                       R5 R8 K9 ["onAbsoluteSizeChanged"]
       54 DUPTABLE                         R9 K18 [{"StudioLogo", "GroupSelector", "NewButton"}]
       55 GETUPVAL                         R10 1
       56 GETTABLEKS                       R10 R10 K8 ["createElement"]
       58 GETUPVAL                         R11 3
       59 DUPTABLE                         R12 K22 [{["LayoutOrder"] = 1, [2], ["labelTransparency"]}]
       60 SETTABLEKS                       R2 R12 K0 ["isCollapsed"]
       62 GETTABLEKS                       R13 R1 K21 ["labelTransparency"]
       64 SETTABLEKS                       R13 R12 K21 ["labelTransparency"]
       66 CALL                             R10 2 1
       67 SETTABLEKS                       R10 R9 K15 ["StudioLogo"]
       69 GETUPVAL                         R10 1
       70 GETTABLEKS                       R10 R10 K8 ["createElement"]
       72 GETUPVAL                         R11 4
       73 DUPTABLE                         R12 K24 [{["LayoutOrder"] = 2, [2], ["labelTransparency"]}]
       74 SETTABLEKS                       R2 R12 K0 ["isCollapsed"]
       76 GETTABLEKS                       R13 R1 K21 ["labelTransparency"]
       78 SETTABLEKS                       R13 R12 K21 ["labelTransparency"]
       80 CALL                             R10 2 1
       81 SETTABLEKS                       R10 R9 K16 ["GroupSelector"]
       83 GETUPVAL                         R10 1
       84 GETTABLEKS                       R10 R10 K8 ["createElement"]
       86 GETUPVAL                         R11 5
       87 DUPTABLE                         R12 K26 [{["LayoutOrder"] = 3, [2], ["labelTransparency"]}]
       88 SETTABLEKS                       R2 R12 K0 ["isCollapsed"]
       90 GETTABLEKS                       R13 R1 K21 ["labelTransparency"]
       92 SETTABLEKS                       R13 R12 K21 ["labelTransparency"]
       94 CALL                             R10 2 1
       95 SETTABLEKS                       R10 R9 K17 ["NewButton"]
       97 CALL                             R6 3 -1
       98 RETURN                           R6 -1

PROTO_3:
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

PROTO_4:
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

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["openLink"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R2 R0 K1 ["pages"]
        6 GETTABLEKS                       R3 R0 K2 ["onPageSwap"]
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K3 ["useState"]
       11 GETTABLEKS                       R5 R0 K4 ["isCollapsed"]
       13 CALL                             R4 1 2
       14 GETUPVAL                         R6 1
       15 GETTABLEKS                       R6 R6 K3 ["useState"]
       17 GETTABLEKS                       R7 R0 K4 ["isCollapsed"]
       19 CALL                             R6 1 2
       20 GETUPVAL                         R8 1
       21 GETTABLEKS                       R8 R8 K5 ["useMemo"]
       23 NEWCLOSURE                       R9 P0
       24 CAPTURE                          VAL R2
       25 CAPTURE                          VAL R1
       26 NEWTABLE                         R10 0 2
       28 MOVE                             R11 R2
       29 MOVE                             R12 R1
       30 SETLIST                          R10 R11 2 [1]
       32 CALL                             R8 2 1
       33 GETUPVAL                         R9 1
       34 GETTABLEKS                       R9 R9 K6 ["useCallback"]
       36 NEWCLOSURE                       R10 P1
       37 CAPTURE                          VAL R2
       38 CAPTURE                          VAL R3
       39 NEWTABLE                         R11 0 2
       41 MOVE                             R12 R2
       42 MOVE                             R13 R3
       43 SETLIST                          R11 R12 2 [1]
       45 CALL                             R9 2 1
       46 GETUPVAL                         R10 1
       47 GETTABLEKS                       R10 R10 K7 ["createElement"]
       49 GETUPVAL                         R11 2
       50 DUPTABLE                         R12 K20 [{["LayoutOrder"], ["activeItemId"], ["onActivated"], ["isCollapsed"], ["collapsedLabels"], ["stickyHeader"] = True, ["stickyFooter"] = True, ["testId"] = "--start-page-NavigationRail", ["header"], ["items"], ["footerItems"]}]
       51 GETTABLEKS                       R13 R0 K8 ["LayoutOrder"]
       53 SETTABLEKS                       R13 R12 K8 ["LayoutOrder"]
       55 GETTABLEKS                       R13 R0 K21 ["selectedPage"]
       57 GETTABLEKS                       R13 R13 K22 ["TextKey"]
       59 SETTABLEKS                       R13 R12 K9 ["activeItemId"]
       61 SETTABLEKS                       R9 R12 K10 ["onActivated"]
       63 GETTABLEKS                       R13 R0 K4 ["isCollapsed"]
       65 SETTABLEKS                       R13 R12 K4 ["isCollapsed"]
       67 GETUPVAL                         R13 3
       68 SETTABLEKS                       R13 R12 K11 ["collapsedLabels"]
       70 GETUPVAL                         R13 1
       71 GETTABLEKS                       R13 R13 K7 ["createElement"]
       73 GETUPVAL                         R14 4
       74 DUPTABLE                         R15 K25 [{"onCompactChange", "onMidpointChange"}]
       75 SETTABLEKS                       R5 R15 K23 ["onCompactChange"]
       77 SETTABLEKS                       R7 R15 K24 ["onMidpointChange"]
       79 CALL                             R13 2 1
       80 SETTABLEKS                       R13 R12 K17 ["header"]
       82 SETTABLEKS                       R8 R12 K18 ["items"]
       84 NEWTABLE                         R13 0 2
       86 DUPTABLE                         R14 K31 [{["id"] = "PageNavigationRail.CreatorHub", ["text"], ["icon"], ["onActivated"], ["testId"] = "--start-page-NavigationRail-CreatorHub"}]
       87 GETUPVAL                         R16 3
       88 JUMPIFNOT                        R16 ; [+7]
       89 JUMPIFNOT                        R6 ; [+6]
       90 LOADK                            R17 K32 ["Plugin"]
       91 LOADK                            R18 K33 ["PageMenu.Hub"]
       92 NAMECALL                         R15 R1 K34 ["getText"]
       94 CALL                             R15 3 1
       95 JUMP                             ; [+5]
       96 LOADK                            R17 K35 ["DiscoverStudioPlaceholder"]
       97 LOADK                            R18 K36 ["CreatorHub.Title"]
       98 NAMECALL                         R15 R1 K34 ["getText"]
      100 CALL                             R15 3 1
      101 SETTABLEKS                       R15 R14 K28 ["text"]
      103 DUPTABLE                         R15 K39 [{"name", "variant"}]
      104 GETUPVAL                         R16 5
      105 GETTABLEKS                       R16 R16 K40 ["Tilt"]
      107 SETTABLEKS                       R16 R15 K37 ["name"]
      109 GETUPVAL                         R16 6
      110 GETTABLEKS                       R16 R16 K41 ["Filled"]
      112 SETTABLEKS                       R16 R15 K38 ["variant"]
      114 SETTABLEKS                       R15 R14 K29 ["icon"]
      116 DUPCLOSURE                       R15 K42 [PROTO_5]
      117 CAPTURE                          UPVAL U7
      118 CAPTURE                          UPVAL U8
      119 SETTABLEKS                       R15 R14 K10 ["onActivated"]
      121 DUPTABLE                         R15 K45 [{["id"] = "PageNavigationRail.Toggle", ["text"], ["icon"], ["onActivated"], ["testId"] = "--start-page-NavigationRail-Toggle"}]
      122 LOADK                            R18 K32 ["Plugin"]
      123 GETUPVAL                         R20 3
      124 JUMPIFNOT                        R20 ; [+5]
      125 JUMPIFNOT                        R6 ; [+2]
      126 LOADK                            R19 K46 ["PageMenu.Show"]
      127 JUMP                             ; [+6]
      128 LOADK                            R19 K47 ["PageMenu.Hide"]
      129 JUMP                             ; [+4]
      130 JUMPIFNOT                        R4 ; [+2]
      131 LOADK                            R19 K48 ["PageMenu.Open"]
      132 JUMP                             ; [+1]
      133 LOADK                            R19 K47 ["PageMenu.Hide"]
      134 NAMECALL                         R16 R1 K34 ["getText"]
      136 CALL                             R16 3 1
      137 SETTABLEKS                       R16 R15 K28 ["text"]
      139 DUPTABLE                         R16 K39 [{"name", "variant"}]
      140 GETUPVAL                         R17 5
      141 GETTABLEKS                       R17 R17 K49 ["Sidebar"]
      143 SETTABLEKS                       R17 R16 K37 ["name"]
      145 GETTABLEKS                       R18 R0 K4 ["isCollapsed"]
      147 JUMPIFNOT                        R18 ; [+4]
      148 GETUPVAL                         R17 6
      149 GETTABLEKS                       R17 R17 K50 ["Regular"]
      151 JUMP                             ; [+3]
      152 GETUPVAL                         R17 6
      153 GETTABLEKS                       R17 R17 K41 ["Filled"]
      155 SETTABLEKS                       R17 R16 K38 ["variant"]
      157 SETTABLEKS                       R16 R15 K29 ["icon"]
      159 GETTABLEKS                       R16 R0 K51 ["toggleIsCollapsed"]
      161 SETTABLEKS                       R16 R15 K10 ["onActivated"]
      163 SETLIST                          R13 R14 2 [1]
      165 SETTABLEKS                       R13 R12 K19 ["footerItems"]
      167 CALL                             R10 2 -1
      168 RETURN                           R10 -1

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
       52 GETTABLEKS                       R10 R10 K22 ["useNavigationRailCollapse"]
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
       85 GETTABLEKS                       R15 R15 K14 ["Util"]
       87 GETTABLEKS                       R15 R15 K27 ["Services"]
       89 CALL                             R14 1 1
       90 GETTABLEKS                       R15 R14 K28 ["StartPageManager"]
       92 GETIMPORT                        R16 K5 [require]
       94 GETTABLEKS                       R17 R0 K13 ["Src"]
       96 GETTABLEKS                       R17 R17 K29 ["SharedFlags"]
       98 GETTABLEKS                       R17 R17 K30 ["getFFlagLuaStartPageNavigationRailCollapsedLabels"]
      100 CALL                             R16 1 1
      101 CALL                             R16 0 1
      102 GETTABLEKS                       R17 R4 K31 ["new"]
      104 CALL                             R17 0 1
      105 GETTABLEKS                       R17 R17 K32 ["CREATOR_HUB_URL"]
      107 GETIMPORT                        R18 K5 [require]
      109 GETTABLEKS                       R19 R0 K13 ["Src"]
      111 GETTABLEKS                       R19 R19 K33 ["Types"]
      113 CALL                             R18 1 1
      114 DUPCLOSURE                       R19 K34 [PROTO_2]
      115 CAPTURE                          VAL R10
      116 CAPTURE                          VAL R1
      117 CAPTURE                          VAL R6
      118 CAPTURE                          VAL R13
      119 CAPTURE                          VAL R12
      120 CAPTURE                          VAL R11
      121 DUPCLOSURE                       R20 K35 [PROTO_6]
      122 CAPTURE                          VAL R3
      123 CAPTURE                          VAL R1
      124 CAPTURE                          VAL R7
      125 CAPTURE                          VAL R16
      126 CAPTURE                          VAL R19
      127 CAPTURE                          VAL R8
      128 CAPTURE                          VAL R9
      129 CAPTURE                          VAL R15
      130 CAPTURE                          VAL R17
      131 RETURN                           R20 1
