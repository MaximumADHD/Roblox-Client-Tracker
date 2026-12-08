PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onPageSwap"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R3 0
        1 NOT                              R2 R3
        2 FASTCALL1                        ASSERT R2 ; [+2]
        3 GETIMPORT                        R1 K1 [assert]
        5 CALL                             R1 1 0
        6 GETUPVAL                         R1 1
        7 CALL                             R1 0 1
        8 GETUPVAL                         R2 2
        9 NAMECALL                         R2 R2 K2 ["use"]
       11 CALL                             R2 1 1
       12 GETUPVAL                         R3 3
       13 CALL                             R3 0 1
       14 GETIMPORT                        R4 K5 [UDim2.new]
       16 LOADN                            R5 0
       17 GETUPVAL                         R7 4
       18 GETTABLEKS                       R7 R7 K6 ["MENU_CONTENT_WIDTH"]
       20 GETTABLEKS                       R9 R3 K8 ["Padding"]
       22 GETTABLEKS                       R9 R9 K9 ["Medium"]
       24 MULK                             R8 R9 K7 [2]
       25 ADD                              R6 R7 R8
       26 LOADN                            R7 1
       27 LOADN                            R8 0
       28 CALL                             R4 4 1
       29 DUPTABLE                         R5 K13 [{"StudioLogo", "GroupSelector", "NewButton"}]
       30 GETUPVAL                         R6 5
       31 GETTABLEKS                       R6 R6 K14 ["createElement"]
       33 GETUPVAL                         R7 6
       34 DUPTABLE                         R8 K18 [{["LayoutOrder"] = 1, ["isCollapsed"]}]
       35 GETTABLEKS                       R9 R0 K17 ["isCollapsed"]
       37 SETTABLEKS                       R9 R8 K17 ["isCollapsed"]
       39 CALL                             R6 2 1
       40 SETTABLEKS                       R6 R5 K10 ["StudioLogo"]
       42 GETUPVAL                         R6 5
       43 GETTABLEKS                       R6 R6 K14 ["createElement"]
       45 GETUPVAL                         R7 7
       46 DUPTABLE                         R8 K19 [{["LayoutOrder"] = 2, ["isCollapsed"]}]
       47 GETTABLEKS                       R9 R0 K17 ["isCollapsed"]
       49 SETTABLEKS                       R9 R8 K17 ["isCollapsed"]
       51 CALL                             R6 2 1
       52 SETTABLEKS                       R6 R5 K11 ["GroupSelector"]
       54 GETUPVAL                         R6 5
       55 GETTABLEKS                       R6 R6 K14 ["createElement"]
       57 GETUPVAL                         R7 8
       58 DUPTABLE                         R8 K21 [{["LayoutOrder"] = 3, ["isCollapsed"]}]
       59 GETTABLEKS                       R9 R0 K17 ["isCollapsed"]
       61 SETTABLEKS                       R9 R8 K17 ["isCollapsed"]
       63 CALL                             R6 2 1
       64 SETTABLEKS                       R6 R5 K12 ["NewButton"]
       66 GETTABLEKS                       R6 R0 K22 ["pages"]
       68 LOADNIL                          R7
       69 LOADNIL                          R8
       70 FORGPREP                         R6
       71 GETTABLEKS                       R12 R0 K23 ["selectedPage"]
       73 JUMPIFEQ                         R12 R10 ; [+2]
       75 LOADB                            R11 0 +1
       76 LOADB                            R11 1
       77 MOVE                             R13 R5
       78 GETUPVAL                         R14 5
       79 GETTABLEKS                       R14 R14 K14 ["createElement"]
       81 GETUPVAL                         R15 9
       82 DUPTABLE                         R16 K28 [{"LayoutOrder", "onActivated", "isActive", "icon", "isCollapsed", "text"}]
       83 ADDK                             R17 R9 K20 [3]
       84 SETTABLEKS                       R17 R16 K15 ["LayoutOrder"]
       86 NEWCLOSURE                       R17 P0
       87 CAPTURE                          VAL R0
       88 CAPTURE                          VAL R10
       89 SETTABLEKS                       R17 R16 K24 ["onActivated"]
       91 SETTABLEKS                       R11 R16 K25 ["isActive"]
       93 JUMPIFNOT                        R11 ; [+3]
       94 GETTABLEKS                       R17 R10 K29 ["ActiveIcon"]
       96 JUMP                             ; [+2]
       97 GETTABLEKS                       R17 R10 K30 ["Icon"]
       99 SETTABLEKS                       R17 R16 K26 ["icon"]
      101 GETTABLEKS                       R17 R0 K17 ["isCollapsed"]
      103 SETTABLEKS                       R17 R16 K17 ["isCollapsed"]
      105 LOADK                            R19 K31 ["Plugin"]
      106 GETTABLEKS                       R20 R10 K32 ["TextKey"]
      108 NAMECALL                         R17 R2 K33 ["getText"]
      110 CALL                             R17 3 1
      111 SETTABLEKS                       R17 R16 K27 ["text"]
      113 CALL                             R14 2 -1
      114 FASTCALL                         TABLE_INSERT ; [+2]
      115 GETIMPORT                        R12 K36 [table.insert]
      117 CALL                             R12 -1 0
      118 FORGLOOP                         R6 2 ; [-48]
      120 GETUPVAL                         R6 5
      121 GETTABLEKS                       R6 R6 K14 ["createElement"]
      123 GETUPVAL                         R7 10
      124 DUPTABLE                         R8 K40 [{["Size"], ["tag"] = "col flex-x-fill padding-medium auto-x"}]
      125 GETTABLEKS                       R10 R0 K17 ["isCollapsed"]
      127 JUMPIFNOT                        R10 ; [+6]
      128 GETIMPORT                        R9 K42 [UDim2.fromScale]
      130 LOADN                            R10 0
      131 LOADN                            R11 1
      132 CALL                             R9 2 1
      133 JUMP                             ; [+1]
      134 MOVE                             R9 R4
      135 SETTABLEKS                       R9 R8 K37 ["Size"]
      137 DUPTABLE                         R9 K45 [{"TopGroup", "Collapse"}]
      138 GETUPVAL                         R10 5
      139 GETTABLEKS                       R10 R10 K14 ["createElement"]
      141 GETUPVAL                         R11 10
      142 DUPTABLE                         R12 K47 [{["LayoutOrder"], ["tag"] = "col flex-x-fill grow gap-small auto-xy"}]
      143 MOVE                             R13 R1
      144 CALL                             R13 0 1
      145 SETTABLEKS                       R13 R12 K15 ["LayoutOrder"]
      147 MOVE                             R13 R5
      148 CALL                             R10 3 1
      149 SETTABLEKS                       R10 R9 K43 ["TopGroup"]
      151 GETUPVAL                         R10 5
      152 GETTABLEKS                       R10 R10 K14 ["createElement"]
      154 GETUPVAL                         R11 9
      155 DUPTABLE                         R12 K48 [{"LayoutOrder", "icon", "onActivated", "text", "isCollapsed"}]
      156 MOVE                             R13 R1
      157 CALL                             R13 0 1
      158 SETTABLEKS                       R13 R12 K15 ["LayoutOrder"]
      160 GETTABLEKS                       R14 R0 K17 ["isCollapsed"]
      162 JUMPIFNOT                        R14 ; [+2]
      163 LOADK                            R13 K49 ["rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/SidebarOpen.png"]
      164 JUMP                             ; [+1]
      165 LOADK                            R13 K50 ["rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/SidebarCollapse.png"]
      166 SETTABLEKS                       R13 R12 K26 ["icon"]
      168 GETTABLEKS                       R13 R0 K51 ["toggleIsCollapsed"]
      170 SETTABLEKS                       R13 R12 K24 ["onActivated"]
      172 LOADK                            R15 K31 ["Plugin"]
      173 GETTABLEKS                       R17 R0 K17 ["isCollapsed"]
      175 JUMPIFNOT                        R17 ; [+2]
      176 LOADK                            R16 K52 ["PageMenu.Open"]
      177 JUMP                             ; [+1]
      178 LOADK                            R16 K53 ["PageMenu.Hide"]
      179 NAMECALL                         R13 R2 K33 ["getText"]
      181 CALL                             R13 3 1
      182 SETTABLEKS                       R13 R12 K27 ["text"]
      184 GETTABLEKS                       R13 R0 K17 ["isCollapsed"]
      186 SETTABLEKS                       R13 R12 K17 ["isCollapsed"]
      188 CALL                             R10 2 1
      189 SETTABLEKS                       R10 R9 K44 ["Collapse"]
      191 CALL                             R6 3 -1
      192 RETURN                           R6 -1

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
       21 GETTABLEKS                       R3 R2 K9 ["Util"]
       23 GETTABLEKS                       R3 R3 K10 ["counter"]
       25 GETTABLEKS                       R4 R2 K11 ["ContextServices"]
       27 GETTABLEKS                       R4 R4 K12 ["Localization"]
       29 GETIMPORT                        R5 K5 [require]
       31 GETTABLEKS                       R6 R0 K13 ["Src"]
       33 GETTABLEKS                       R6 R6 K9 ["Util"]
       35 GETTABLEKS                       R6 R6 K14 ["Foundation"]
       37 CALL                             R5 1 1
       38 GETTABLEKS                       R6 R5 K15 ["View"]
       40 GETTABLEKS                       R7 R5 K16 ["Hooks"]
       42 GETTABLEKS                       R7 R7 K17 ["useTokens"]
       44 GETIMPORT                        R8 K5 [require]
       46 GETIMPORT                        R9 K1 [script]
       48 GETTABLEKS                       R9 R9 K18 ["Parent"]
       50 GETTABLEKS                       R9 R9 K19 ["NewButton"]
       52 CALL                             R8 1 1
       53 GETIMPORT                        R9 K5 [require]
       55 GETIMPORT                        R10 K1 [script]
       57 GETTABLEKS                       R10 R10 K18 ["Parent"]
       59 GETTABLEKS                       R10 R10 K20 ["StudioLogo"]
       61 CALL                             R9 1 1
       62 GETIMPORT                        R10 K5 [require]
       64 GETIMPORT                        R11 K1 [script]
       66 GETTABLEKS                       R11 R11 K18 ["Parent"]
       68 GETTABLEKS                       R11 R11 K21 ["CollapsibleButton"]
       70 CALL                             R10 1 1
       71 GETIMPORT                        R11 K5 [require]
       73 GETIMPORT                        R12 K1 [script]
       75 GETTABLEKS                       R12 R12 K18 ["Parent"]
       77 GETTABLEKS                       R12 R12 K22 ["Constants"]
       79 CALL                             R11 1 1
       80 GETIMPORT                        R12 K5 [require]
       82 GETIMPORT                        R13 K1 [script]
       84 GETTABLEKS                       R13 R13 K18 ["Parent"]
       86 GETTABLEKS                       R13 R13 K23 ["GroupSelector"]
       88 CALL                             R12 1 1
       89 GETIMPORT                        R13 K5 [require]
       91 GETTABLEKS                       R14 R0 K13 ["Src"]
       93 GETTABLEKS                       R14 R14 K24 ["SharedFlags"]
       95 GETTABLEKS                       R14 R14 K25 ["getFFlagLuaStartPageNavigationRail"]
       97 CALL                             R13 1 1
       98 CALL                             R13 0 1
       99 GETIMPORT                        R14 K5 [require]
      101 GETTABLEKS                       R15 R0 K13 ["Src"]
      103 GETTABLEKS                       R15 R15 K26 ["Types"]
      105 CALL                             R14 1 1
      106 DUPCLOSURE                       R15 K27 [PROTO_1]
      107 CAPTURE                          VAL R13
      108 CAPTURE                          VAL R3
      109 CAPTURE                          VAL R4
      110 CAPTURE                          VAL R7
      111 CAPTURE                          VAL R11
      112 CAPTURE                          VAL R1
      113 CAPTURE                          VAL R9
      114 CAPTURE                          VAL R12
      115 CAPTURE                          VAL R8
      116 CAPTURE                          VAL R10
      117 CAPTURE                          VAL R6
      118 RETURN                           R15 1
