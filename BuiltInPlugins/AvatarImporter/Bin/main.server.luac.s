PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["StudioService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 1
        6 NAMECALL                         R0 R0 K4 ["HasInternalPermission"]
        8 CALL                             R0 1 -1
        9 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 CALL                             R2 0 -1
        3 NAMECALL                         R0 R0 K0 ["dispatch"]
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["StoreProvider"]
        6 DUPTABLE                         R2 K3 [{"store"}]
        7 GETUPVAL                         R3 2
        8 SETTABLEKS                       R3 R2 K2 ["store"]
       10 DUPTABLE                         R3 K5 [{"AvatarImporter"}]
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K0 ["createElement"]
       14 GETUPVAL                         R5 3
       15 DUPTABLE                         R6 K7 [{"pluginGui"}]
       16 GETUPVAL                         R7 4
       17 SETTABLEKS                       R7 R6 K6 ["pluginGui"]
       19 CALL                             R4 2 1
       20 SETTABLEKS                       R4 R3 K4 ["AvatarImporter"]
       22 CALL                             R0 3 -1
       23 RETURN                           R0 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 CALL                             R2 0 -1
        3 NAMECALL                         R0 R0 K0 ["dispatch"]
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["plugin"]
        2 GETTABLEKS                       R1 R1 K1 ["enabled"]
        4 GETUPVAL                         R2 0
        5 MOVE                             R4 R1
        6 NAMECALL                         R2 R2 K2 ["SetActive"]
        8 CALL                             R2 2 0
        9 GETUPVAL                         R2 1
       10 SETTABLEKS                       R1 R2 K3 ["Enabled"]
       12 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["update"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R2 0 -1
        6 CALL                             R0 -1 0
        7 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["Packages"]
       11 GETTABLEKS                       R2 R2 K6 ["TestLoader"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K7 ["launch"]
       16 LOADK                            R3 K8 ["AvatarImporter"]
       17 GETTABLEKS                       R4 R0 K9 ["src"]
       19 CALL                             R2 2 0
       20 GETTABLEKS                       R2 R1 K10 ["isCli"]
       22 CALL                             R2 0 1
       23 JUMPIFNOT                        R2 ; [+1]
       24 RETURN                           R0 0
       25 GETIMPORT                        R2 K12 [game]
       27 LOADK                            R4 K13 ["DebugEnableRobloxAvatarItemConfigurer"]
       28 LOADB                            R5 0
       29 NAMECALL                         R2 R2 K14 ["DefineFastFlag"]
       31 CALL                             R2 3 0
       32 DUPCLOSURE                       R3 K15 [PROTO_0]
       33 FASTPCALL                        pcall 1 ; [+2]
       34 GETIMPORT                        R2 K17 [pcall]
       36 CALL                             R2 1 2
       37 AND                              R4 R2 R3
       38 GETIMPORT                        R5 K12 [game]
       40 LOADK                            R7 K13 ["DebugEnableRobloxAvatarItemConfigurer"]
       41 NAMECALL                         R5 R5 K18 ["GetFastFlag"]
       43 CALL                             R5 2 1
       44 JUMPIFNOT                        R5 ; [+1]
       45 JUMPIF                           R4 ; [+1]
       46 RETURN                           R0 0
       47 GETIMPORT                        R5 K4 [require]
       49 GETTABLEKS                       R6 R0 K19 ["Bin"]
       51 GETTABLEKS                       R6 R6 K20 ["defineLuaFlags"]
       53 CALL                             R5 1 0
       54 GETIMPORT                        R5 K4 [require]
       56 GETTABLEKS                       R6 R0 K9 ["src"]
       58 GETTABLEKS                       R6 R6 K21 ["Constants"]
       60 CALL                             R5 1 1
       61 GETIMPORT                        R6 K4 [require]
       63 GETTABLEKS                       R7 R0 K9 ["src"]
       65 GETTABLEKS                       R7 R7 K22 ["Globals"]
       67 CALL                             R6 1 1
       68 GETIMPORT                        R7 K24 [plugin]
       70 SETTABLEKS                       R7 R6 K23 ["plugin"]
       72 GETTABLEKS                       R7 R6 K23 ["plugin"]
       74 GETTABLEKS                       R9 R5 K25 ["TOOLBAR_NAME"]
       76 NAMECALL                         R7 R7 K26 ["CreateToolbar"]
       78 CALL                             R7 2 1
       79 SETTABLEKS                       R7 R6 K27 ["toolbar"]
       81 GETIMPORT                        R7 K4 [require]
       83 GETTABLEKS                       R8 R0 K5 ["Packages"]
       85 GETTABLEKS                       R8 R8 K28 ["Roact"]
       87 CALL                             R7 1 1
       88 GETIMPORT                        R8 K4 [require]
       90 GETTABLEKS                       R9 R0 K5 ["Packages"]
       92 GETTABLEKS                       R9 R9 K29 ["Rodux"]
       94 CALL                             R8 1 1
       95 GETIMPORT                        R9 K4 [require]
       97 GETTABLEKS                       R10 R0 K5 ["Packages"]
       99 GETTABLEKS                       R10 R10 K30 ["RoactRodux"]
      101 CALL                             R9 1 1
      102 GETIMPORT                        R10 K4 [require]
      104 GETTABLEKS                       R11 R0 K9 ["src"]
      106 GETTABLEKS                       R11 R11 K31 ["components"]
      108 GETTABLEKS                       R11 R11 K8 ["AvatarImporter"]
      110 CALL                             R10 1 1
      111 GETIMPORT                        R11 K4 [require]
      113 GETTABLEKS                       R12 R0 K9 ["src"]
      115 GETTABLEKS                       R12 R12 K32 ["reducers"]
      117 CALL                             R11 1 1
      118 GETIMPORT                        R12 K4 [require]
      120 GETTABLEKS                       R13 R0 K9 ["src"]
      122 GETTABLEKS                       R13 R13 K33 ["actions"]
      124 GETTABLEKS                       R13 R13 K34 ["ClosePlugin"]
      126 CALL                             R12 1 1
      127 GETIMPORT                        R13 K4 [require]
      129 GETTABLEKS                       R14 R0 K9 ["src"]
      131 GETTABLEKS                       R14 R14 K33 ["actions"]
      133 GETTABLEKS                       R14 R14 K35 ["TogglePlugin"]
      135 CALL                             R13 1 1
      136 GETTABLEKS                       R14 R8 K36 ["Store"]
      138 GETTABLEKS                       R14 R14 K37 ["new"]
      140 MOVE                             R15 R11
      141 LOADNIL                          R16
      142 NEWTABLE                         R17 0 1
      144 GETTABLEKS                       R18 R8 K38 ["thunkMiddleware"]
      146 SETLIST                          R17 R18 1 [1]
      148 CALL                             R14 3 1
      149 GETTABLEKS                       R15 R6 K23 ["plugin"]
      151 GETTABLEKS                       R17 R5 K39 ["NAME"]
      153 DUPTABLE                         R18 K47 [{["Enabled"] = False, ["Title"], ["Name"], ["Modal"] = True, ["Size"]}]
      154 GETTABLEKS                       R19 R5 K48 ["TITLE"]
      156 SETTABLEKS                       R19 R18 K42 ["Title"]
      158 GETTABLEKS                       R19 R5 K39 ["NAME"]
      160 SETTABLEKS                       R19 R18 K43 ["Name"]
      162 GETIMPORT                        R19 K50 [Vector2.new]
      164 GETTABLEKS                       R20 R5 K51 ["BACKGROUND_WIDTH"]
      166 GETTABLEKS                       R21 R5 K52 ["BACKGROUND_HEIGHT"]
      168 CALL                             R19 2 1
      169 SETTABLEKS                       R19 R18 K46 ["Size"]
      171 NAMECALL                         R15 R15 K53 ["CreateQWidgetPluginGui"]
      173 CALL                             R15 3 1
      174 GETTABLEKS                       R16 R5 K39 ["NAME"]
      176 SETTABLEKS                       R16 R15 K43 ["Name"]
      178 DUPCLOSURE                       R18 K54 [PROTO_1]
      179 CAPTURE                          VAL R14
      180 CAPTURE                          VAL R12
      181 NAMECALL                         R16 R15 K55 ["BindToClose"]
      183 CALL                             R16 2 0
      184 DUPCLOSURE                       R16 K56 [PROTO_2]
      185 CAPTURE                          VAL R7
      186 CAPTURE                          VAL R9
      187 CAPTURE                          VAL R14
      188 CAPTURE                          VAL R10
      189 CAPTURE                          VAL R15
      190 GETTABLEKS                       R17 R7 K57 ["mount"]
      192 MOVE                             R18 R16
      193 CALL                             R18 0 1
      194 MOVE                             R19 R15
      195 CALL                             R17 2 1
      196 GETTABLEKS                       R18 R6 K27 ["toolbar"]
      198 GETTABLEKS                       R20 R5 K58 ["BUTTON_NAME"]
      200 GETTABLEKS                       R21 R5 K59 ["BUTTON_TOOLTIP"]
      202 LOADK                            R22 K60 ["rbxlocaltheme://AvatarImporter"]
      203 NAMECALL                         R18 R18 K61 ["CreateButton"]
      205 CALL                             R18 4 1
      206 GETTABLEKS                       R19 R18 K62 ["Click"]
      208 DUPCLOSURE                       R21 K63 [PROTO_3]
      209 CAPTURE                          VAL R14
      210 CAPTURE                          VAL R13
      211 NAMECALL                         R19 R19 K64 ["Connect"]
      213 CALL                             R19 2 0
      214 GETTABLEKS                       R19 R14 K65 ["changed"]
      216 DUPCLOSURE                       R21 K66 [PROTO_4]
      217 CAPTURE                          VAL R18
      218 CAPTURE                          VAL R15
      219 NAMECALL                         R19 R19 K67 ["connect"]
      221 CALL                             R19 2 0
      222 GETIMPORT                        R19 K69 [settings]
      224 CALL                             R19 0 1
      225 GETTABLEKS                       R19 R19 K70 ["Studio"]
      227 GETTABLEKS                       R19 R19 K71 ["ThemeChanged"]
      229 DUPCLOSURE                       R21 K72 [PROTO_5]
      230 CAPTURE                          VAL R7
      231 CAPTURE                          VAL R17
      232 CAPTURE                          VAL R16
      233 NAMECALL                         R19 R19 K64 ["Connect"]
      235 CALL                             R19 2 0
      236 LOADNIL                          R19
      237 RETURN                           R19 1
