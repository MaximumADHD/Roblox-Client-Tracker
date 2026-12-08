PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K4 [{["LayoutOrder"], ["tag"] = "row align-x-left align-y-center gap-medium auto-xy padding-medium radius-medium"}]
        5 GETTABLEKS                       R4 R0 K1 ["LayoutOrder"]
        7 SETTABLEKS                       R4 R3 K1 ["LayoutOrder"]
        9 DUPTABLE                         R4 K7 [{"Image", "Text"}]
       10 GETUPVAL                         R5 0
       11 GETTABLEKS                       R5 R5 K0 ["createElement"]
       13 GETUPVAL                         R6 2
       14 DUPTABLE                         R7 K11 [{["LayoutOrder"] = 1, ["Image"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Medium/StudioLogo.png", ["tag"] = "size-600 content-default"}]
       15 CALL                             R5 2 1
       16 SETTABLEKS                       R5 R4 K5 ["Image"]
       18 GETTABLEKS                       R6 R0 K12 ["isCollapsed"]
       20 JUMPIFNOT                        R6 ; [+2]
       21 LOADNIL                          R5
       22 JUMP                             ; [+9]
       23 GETUPVAL                         R5 0
       24 GETTABLEKS                       R5 R5 K0 ["createElement"]
       26 GETUPVAL                         R6 2
       27 DUPTABLE                         R7 K17 [{["Size"], ["LayoutOrder"] = 2, ["Image"] = "rbxasset://textures/StartPage/RobloxStudioLockup.png", ["tag"] = "content-default"}]
       28 GETUPVAL                         R8 3
       29 SETTABLEKS                       R8 R7 K13 ["Size"]
       31 CALL                             R5 2 1
       32 SETTABLEKS                       R5 R4 K6 ["Text"]
       34 CALL                             R1 3 -1
       35 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onPageSwap"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 NAMECALL                         R2 R2 K0 ["use"]
        5 CALL                             R2 1 1
        6 GETUPVAL                         R3 2
        7 CALL                             R3 0 1
        8 GETIMPORT                        R4 K3 [UDim2.new]
       10 LOADN                            R5 0
       11 GETUPVAL                         R7 3
       12 GETTABLEKS                       R7 R7 K4 ["MENU_CONTENT_WIDTH"]
       14 GETTABLEKS                       R9 R3 K6 ["Padding"]
       16 GETTABLEKS                       R9 R9 K7 ["Medium"]
       18 MULK                             R8 R9 K5 [2]
       19 ADD                              R6 R7 R8
       20 LOADN                            R7 1
       21 LOADN                            R8 0
       22 CALL                             R4 4 1
       23 DUPTABLE                         R5 K11 [{"StudioLogo", "GroupSelector", "NewButton"}]
       24 GETUPVAL                         R6 4
       25 GETTABLEKS                       R6 R6 K12 ["createElement"]
       27 GETUPVAL                         R7 5
       28 DUPTABLE                         R8 K16 [{["LayoutOrder"] = 1, ["isCollapsed"]}]
       29 GETTABLEKS                       R9 R0 K15 ["isCollapsed"]
       31 SETTABLEKS                       R9 R8 K15 ["isCollapsed"]
       33 CALL                             R6 2 1
       34 SETTABLEKS                       R6 R5 K8 ["StudioLogo"]
       36 GETUPVAL                         R6 4
       37 GETTABLEKS                       R6 R6 K12 ["createElement"]
       39 GETUPVAL                         R7 6
       40 DUPTABLE                         R8 K17 [{["LayoutOrder"] = 2, ["isCollapsed"]}]
       41 GETTABLEKS                       R9 R0 K15 ["isCollapsed"]
       43 SETTABLEKS                       R9 R8 K15 ["isCollapsed"]
       45 CALL                             R6 2 1
       46 SETTABLEKS                       R6 R5 K9 ["GroupSelector"]
       48 GETUPVAL                         R6 4
       49 GETTABLEKS                       R6 R6 K12 ["createElement"]
       51 GETUPVAL                         R7 7
       52 DUPTABLE                         R8 K19 [{["LayoutOrder"] = 3, ["isCollapsed"]}]
       53 GETTABLEKS                       R9 R0 K15 ["isCollapsed"]
       55 SETTABLEKS                       R9 R8 K15 ["isCollapsed"]
       57 CALL                             R6 2 1
       58 SETTABLEKS                       R6 R5 K10 ["NewButton"]
       60 GETTABLEKS                       R6 R0 K20 ["pages"]
       62 LOADNIL                          R7
       63 LOADNIL                          R8
       64 FORGPREP                         R6
       65 GETTABLEKS                       R12 R0 K21 ["selectedPage"]
       67 JUMPIFEQ                         R12 R10 ; [+2]
       69 LOADB                            R11 0 +1
       70 LOADB                            R11 1
       71 MOVE                             R13 R5
       72 GETUPVAL                         R14 4
       73 GETTABLEKS                       R14 R14 K12 ["createElement"]
       75 GETUPVAL                         R15 8
       76 DUPTABLE                         R16 K26 [{"LayoutOrder", "onActivated", "isActive", "icon", "isCollapsed", "text"}]
       77 ADDK                             R17 R9 K18 [3]
       78 SETTABLEKS                       R17 R16 K13 ["LayoutOrder"]
       80 NEWCLOSURE                       R17 P0
       81 CAPTURE                          VAL R0
       82 CAPTURE                          VAL R10
       83 SETTABLEKS                       R17 R16 K22 ["onActivated"]
       85 SETTABLEKS                       R11 R16 K23 ["isActive"]
       87 JUMPIFNOT                        R11 ; [+3]
       88 GETTABLEKS                       R17 R10 K27 ["ActiveIcon"]
       90 JUMP                             ; [+2]
       91 GETTABLEKS                       R17 R10 K28 ["Icon"]
       93 SETTABLEKS                       R17 R16 K24 ["icon"]
       95 GETTABLEKS                       R17 R0 K15 ["isCollapsed"]
       97 SETTABLEKS                       R17 R16 K15 ["isCollapsed"]
       99 LOADK                            R19 K29 ["Plugin"]
      100 GETTABLEKS                       R20 R10 K30 ["TextKey"]
      102 NAMECALL                         R17 R2 K31 ["getText"]
      104 CALL                             R17 3 1
      105 SETTABLEKS                       R17 R16 K25 ["text"]
      107 CALL                             R14 2 -1
      108 FASTCALL                         TABLE_INSERT ; [+2]
      109 GETIMPORT                        R12 K34 [table.insert]
      111 CALL                             R12 -1 0
      112 FORGLOOP                         R6 2 ; [-48]
      114 GETUPVAL                         R6 4
      115 GETTABLEKS                       R6 R6 K12 ["createElement"]
      117 GETUPVAL                         R7 9
      118 DUPTABLE                         R8 K38 [{["Size"], ["tag"] = "col flex-x-fill padding-medium auto-x"}]
      119 GETTABLEKS                       R10 R0 K15 ["isCollapsed"]
      121 JUMPIFNOT                        R10 ; [+6]
      122 GETIMPORT                        R9 K40 [UDim2.fromScale]
      124 LOADN                            R10 0
      125 LOADN                            R11 1
      126 CALL                             R9 2 1
      127 JUMP                             ; [+1]
      128 MOVE                             R9 R4
      129 SETTABLEKS                       R9 R8 K35 ["Size"]
      131 DUPTABLE                         R9 K43 [{"TopGroup", "Collapse"}]
      132 GETUPVAL                         R10 4
      133 GETTABLEKS                       R10 R10 K12 ["createElement"]
      135 GETUPVAL                         R11 9
      136 DUPTABLE                         R12 K45 [{["LayoutOrder"], ["tag"] = "col flex-x-fill grow gap-small auto-xy"}]
      137 MOVE                             R13 R1
      138 CALL                             R13 0 1
      139 SETTABLEKS                       R13 R12 K13 ["LayoutOrder"]
      141 MOVE                             R13 R5
      142 CALL                             R10 3 1
      143 SETTABLEKS                       R10 R9 K41 ["TopGroup"]
      145 GETUPVAL                         R10 4
      146 GETTABLEKS                       R10 R10 K12 ["createElement"]
      148 GETUPVAL                         R11 8
      149 DUPTABLE                         R12 K46 [{"LayoutOrder", "icon", "onActivated", "text", "isCollapsed"}]
      150 MOVE                             R13 R1
      151 CALL                             R13 0 1
      152 SETTABLEKS                       R13 R12 K13 ["LayoutOrder"]
      154 GETTABLEKS                       R14 R0 K15 ["isCollapsed"]
      156 JUMPIFNOT                        R14 ; [+2]
      157 LOADK                            R13 K47 ["rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/SidebarOpen.png"]
      158 JUMP                             ; [+1]
      159 LOADK                            R13 K48 ["rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/SidebarCollapse.png"]
      160 SETTABLEKS                       R13 R12 K24 ["icon"]
      162 GETTABLEKS                       R13 R0 K49 ["toggleIsCollapsed"]
      164 SETTABLEKS                       R13 R12 K22 ["onActivated"]
      166 LOADK                            R15 K29 ["Plugin"]
      167 GETTABLEKS                       R17 R0 K15 ["isCollapsed"]
      169 JUMPIFNOT                        R17 ; [+2]
      170 LOADK                            R16 K50 ["PageMenu.Open"]
      171 JUMP                             ; [+1]
      172 LOADK                            R16 K51 ["PageMenu.Hide"]
      173 NAMECALL                         R13 R2 K31 ["getText"]
      175 CALL                             R13 3 1
      176 SETTABLEKS                       R13 R12 K25 ["text"]
      178 GETTABLEKS                       R13 R0 K15 ["isCollapsed"]
      180 SETTABLEKS                       R13 R12 K15 ["isCollapsed"]
      182 CALL                             R10 2 1
      183 SETTABLEKS                       R10 R9 K42 ["Collapse"]
      185 CALL                             R6 3 -1
      186 RETURN                           R6 -1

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
       40 GETTABLEKS                       R7 R5 K16 ["Image"]
       42 GETTABLEKS                       R8 R5 K17 ["Hooks"]
       44 GETTABLEKS                       R8 R8 K18 ["useTokens"]
       46 GETIMPORT                        R9 K5 [require]
       48 GETIMPORT                        R10 K1 [script]
       50 GETTABLEKS                       R10 R10 K19 ["Parent"]
       52 GETTABLEKS                       R10 R10 K20 ["NewButton"]
       54 CALL                             R9 1 1
       55 GETIMPORT                        R10 K5 [require]
       57 GETIMPORT                        R11 K1 [script]
       59 GETTABLEKS                       R11 R11 K19 ["Parent"]
       61 GETTABLEKS                       R11 R11 K21 ["CollapsibleButton"]
       63 CALL                             R10 1 1
       64 GETIMPORT                        R11 K5 [require]
       66 GETIMPORT                        R12 K1 [script]
       68 GETTABLEKS                       R12 R12 K19 ["Parent"]
       70 GETTABLEKS                       R12 R12 K22 ["Constants"]
       72 CALL                             R11 1 1
       73 GETIMPORT                        R12 K5 [require]
       75 GETIMPORT                        R13 K1 [script]
       77 GETTABLEKS                       R13 R13 K19 ["Parent"]
       79 GETTABLEKS                       R13 R13 K23 ["GroupSelector"]
       81 CALL                             R12 1 1
       82 GETIMPORT                        R13 K5 [require]
       84 GETTABLEKS                       R14 R0 K13 ["Src"]
       86 GETTABLEKS                       R14 R14 K24 ["Types"]
       88 CALL                             R13 1 1
       89 GETIMPORT                        R14 K27 [UDim2.new]
       91 LOADN                            R15 0
       92 LOADN                            R16 96
       93 LOADN                            R17 0
       94 LOADN                            R18 24
       95 CALL                             R14 4 1
       96 DUPCLOSURE                       R15 K28 [PROTO_0]
       97 CAPTURE                          VAL R1
       98 CAPTURE                          VAL R6
       99 CAPTURE                          VAL R7
      100 CAPTURE                          VAL R14
      101 DUPCLOSURE                       R16 K29 [PROTO_2]
      102 CAPTURE                          VAL R3
      103 CAPTURE                          VAL R4
      104 CAPTURE                          VAL R8
      105 CAPTURE                          VAL R11
      106 CAPTURE                          VAL R1
      107 CAPTURE                          VAL R15
      108 CAPTURE                          VAL R12
      109 CAPTURE                          VAL R9
      110 CAPTURE                          VAL R10
      111 CAPTURE                          VAL R6
      112 RETURN                           R16 1
