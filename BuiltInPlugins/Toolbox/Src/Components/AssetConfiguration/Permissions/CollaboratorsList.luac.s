PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["UserSubjectKey"]
        3 JUMPIFEQ                         R0 R3 ; [+7]
        5 LOADB                            R2 0
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K1 ["GroupSubjectKey"]
        9 JUMPIFNOTEQ                      R0 R3 ; [+6]
       11 GETIMPORT                        R2 K4 [table.find]
       13 GETUPVAL                         R3 1
       14 MOVE                             R4 R1
       15 CALL                             R2 2 1
       16 RETURN                           R2 1

PROTO_1:
        0 NEWTABLE                         R1 0 1
        2 DUPTABLE                         R2 K2 [{"Id", "Label"}]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K3 ["UseViewKey"]
        6 SETTABLEKS                       R3 R2 K0 ["Id"]
        8 GETUPVAL                         R3 1
        9 LOADK                            R5 K4 ["AssetConfigPackagePermissions"]
       10 LOADK                            R6 K5 ["UseViewLabel"]
       11 NAMECALL                         R3 R3 K6 ["getText"]
       13 CALL                             R3 3 1
       14 SETTABLEKS                       R3 R2 K1 ["Label"]
       16 SETLIST                          R1 R2 1 [1]
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K7 ["UserSubjectKey"]
       21 JUMPIFNOTEQ                      R0 R2 ; [+21]
       23 DUPTABLE                         R4 K2 [{"Id", "Label"}]
       24 GETUPVAL                         R5 0
       25 GETTABLEKS                       R5 R5 K8 ["EditKey"]
       27 SETTABLEKS                       R5 R4 K0 ["Id"]
       29 GETUPVAL                         R5 1
       30 LOADK                            R7 K4 ["AssetConfigPackagePermissions"]
       31 LOADK                            R8 K9 ["EditLabel"]
       32 NAMECALL                         R5 R5 K6 ["getText"]
       34 CALL                             R5 3 1
       35 SETTABLEKS                       R5 R4 K1 ["Label"]
       37 FASTCALL2                        TABLE_INSERT R1 R4 ; [+4]
       39 MOVE                             R3 R1
       40 GETIMPORT                        R2 K12 [table.insert]
       42 CALL                             R2 2 0
       43 RETURN                           R1 1

PROTO_2:
        0 GETTABLEKS                       R3 R0 K0 ["DisplayName"]
        2 GETTABLEKS                       R4 R1 K0 ["DisplayName"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_3:
        0 NEWTABLE                         R0 0 0
        2 GETIMPORT                        R1 K1 [pairs]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K2 ["Permissions"]
        7 CALL                             R1 1 3
        8 FORGPREP_NEXT                    R1
        9 GETIMPORT                        R6 K1 [pairs]
       11 MOVE                             R7 R5
       12 CALL                             R6 1 3
       13 FORGPREP_NEXT                    R6
       14 GETUPVAL                         R12 1
       15 GETTABLEKS                       R12 R12 K3 ["ActionKey"]
       17 GETTABLE                         R11 R10 R12
       18 GETGLOBAL                        R12 K4 ["permissionVisible"]
       20 MOVE                             R13 R4
       21 MOVE                             R14 R11
       22 CALL                             R12 2 1
       23 JUMPIFNOT                        R12 ; [+27]
       24 GETUPVAL                         R12 2
       25 GETTABLEKS                       R12 R12 K5 ["GetDisplayName"]
       27 DUPTABLE                         R13 K8 [{"Type", "Id"}]
       28 GETUPVAL                         R15 3
       29 GETTABLE                         R14 R15 R4
       30 SETTABLEKS                       R14 R13 K6 ["Type"]
       32 SETTABLEKS                       R9 R13 K7 ["Id"]
       34 CALL                             R12 1 1
       35 JUMPIFNOT                        R12 ; [+15]
       36 DUPTABLE                         R15 K13 [{"Action", "SubjectType", "SubjectId", "DisplayName"}]
       37 SETTABLEKS                       R11 R15 K9 ["Action"]
       39 SETTABLEKS                       R4 R15 K10 ["SubjectType"]
       41 SETTABLEKS                       R9 R15 K11 ["SubjectId"]
       43 SETTABLEKS                       R12 R15 K12 ["DisplayName"]
       45 FASTCALL2                        TABLE_INSERT R0 R15 ; [+4]
       47 MOVE                             R14 R0
       48 GETIMPORT                        R13 K16 [table.insert]
       50 CALL                             R13 2 0
       51 FORGLOOP                         R6 2 ; [-38]
       53 FORGLOOP                         R1 2 ; [-45]
       55 GETIMPORT                        R1 K18 [table.sort]
       57 MOVE                             R2 R0
       58 DUPCLOSURE                       R3 K19 [PROTO_2]
       59 CALL                             R1 2 0
       60 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["Enabled"]
        3 FASTCALL1                        ASSERT R3 ; [+2]
        4 GETIMPORT                        R2 K2 [assert]
        6 CALL                             R2 1 0
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K3 ["PermissionChanged"]
       10 GETUPVAL                         R3 1
       11 GETUPVAL                         R4 2
       12 DUPTABLE                         R5 K5 [{"Action"}]
       13 GETTABLEKS                       R6 R0 K6 ["Id"]
       15 SETTABLEKS                       R6 R5 K4 ["Action"]
       17 CALL                             R3 2 -1
       18 CALL                             R2 -1 0
       19 RETURN                           R0 0

PROTO_5:
        0 GETIMPORT                        R0 K2 [table.clone]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K3 ["RevokedKey"]
        7 SETTABLEKS                       R1 R0 K4 ["Action"]
        9 GETUPVAL                         R1 2
       10 GETTABLEKS                       R1 R1 K5 ["PermissionChanged"]
       12 MOVE                             R2 R0
       13 CALL                             R1 1 0
       14 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 NAMECALL                         R2 R2 K0 ["use"]
        7 CALL                             R2 1 1
        8 LOADNIL                          R3
        9 LOADNIL                          R4
       10 GETUPVAL                         R5 2
       11 JUMPIFNOT                        R5 ; [+32]
       12 NEWTABLE                         R5 0 2
       14 DUPTABLE                         R6 K3 [{"Id", "Label"}]
       15 GETUPVAL                         R7 3
       16 GETTABLEKS                       R7 R7 K4 ["UseViewKey"]
       18 SETTABLEKS                       R7 R6 K1 ["Id"]
       20 LOADK                            R9 K5 ["AssetConfigPackagePermissions"]
       21 LOADK                            R10 K6 ["UseViewLabel"]
       22 NAMECALL                         R7 R2 K7 ["getText"]
       24 CALL                             R7 3 1
       25 SETTABLEKS                       R7 R6 K2 ["Label"]
       27 DUPTABLE                         R7 K3 [{"Id", "Label"}]
       28 GETUPVAL                         R8 3
       29 GETTABLEKS                       R8 R8 K8 ["EditKey"]
       31 SETTABLEKS                       R8 R7 K1 ["Id"]
       33 LOADK                            R10 K5 ["AssetConfigPackagePermissions"]
       34 LOADK                            R11 K9 ["EditLabel"]
       35 NAMECALL                         R8 R2 K7 ["getText"]
       37 CALL                             R8 3 1
       38 SETTABLEKS                       R8 R7 K2 ["Label"]
       40 SETLIST                          R5 R6 2 [1]
       42 MOVE                             R4 R5
       43 JUMP                             ; [+13]
       44 GETUPVAL                         R5 4
       45 GETTABLEKS                       R5 R5 K10 ["useCallback"]
       47 NEWCLOSURE                       R6 P0
       48 CAPTURE                          UPVAL U3
       49 CAPTURE                          VAL R2
       50 NEWTABLE                         R7 0 1
       52 MOVE                             R8 R2
       53 SETLIST                          R7 R8 1 [1]
       55 CALL                             R5 2 1
       56 MOVE                             R3 R5
       57 GETUPVAL                         R5 4
       58 GETTABLEKS                       R5 R5 K11 ["useContext"]
       60 GETUPVAL                         R6 5
       61 GETTABLEKS                       R6 R6 K12 ["Context"]
       63 CALL                             R5 1 1
       64 GETUPVAL                         R6 4
       65 GETTABLEKS                       R6 R6 K13 ["useMemo"]
       67 NEWCLOSURE                       R7 P1
       68 CAPTURE                          VAL R0
       69 CAPTURE                          UPVAL U3
       70 CAPTURE                          VAL R5
       71 CAPTURE                          UPVAL U6
       72 NEWTABLE                         R8 0 2
       74 GETTABLEKS                       R9 R0 K14 ["Permissions"]
       76 GETTABLEKS                       R10 R5 K15 ["GetDisplayName"]
       78 SETLIST                          R8 R9 2 [1]
       80 CALL                             R6 2 1
       81 GETIMPORT                        R7 K18 [UDim2.new]
       83 GETIMPORT                        R8 K20 [UDim.new]
       85 LOADN                            R9 1
       86 LOADN                            R10 0
       87 CALL                             R8 2 1
       88 GETTABLEKS                       R9 R0 K21 ["ItemHeight"]
       90 CALL                             R7 2 1
       91 NEWTABLE                         R8 0 0
       93 GETIMPORT                        R9 K23 [ipairs]
       95 MOVE                             R10 R6
       96 CALL                             R9 1 3
       97 FORGPREP_INEXT                   R9
       98 MOVE                             R15 R8
       99 GETUPVAL                         R16 4
      100 GETTABLEKS                       R16 R16 K24 ["createElement"]
      102 LOADK                            R17 K25 ["Frame"]
      103 DUPTABLE                         R18 K30 [{["Size"], ["LayoutOrder"], ["BackgroundTransparency"] = 1}]
      104 SETTABLEKS                       R7 R18 K26 ["Size"]
      106 SETTABLEKS                       R12 R18 K27 ["LayoutOrder"]
      108 DUPTABLE                         R19 K34 [{"FirstSeparator", "PaddingFrame", "LastSeparator"}]
      109 GETUPVAL                         R20 4
      110 GETTABLEKS                       R20 R20 K24 ["createElement"]
      112 GETUPVAL                         R21 7
      113 DUPTABLE                         R22 K36 [{"Position"}]
      114 GETIMPORT                        R23 K38 [UDim2.fromScale]
      116 LOADK                            R24 K39 [0.5]
      117 LOADN                            R25 0
      118 CALL                             R23 2 1
      119 SETTABLEKS                       R23 R22 K35 ["Position"]
      121 CALL                             R20 2 1
      122 SETTABLEKS                       R20 R19 K31 ["FirstSeparator"]
      124 GETUPVAL                         R20 4
      125 GETTABLEKS                       R20 R20 K24 ["createElement"]
      127 LOADK                            R21 K25 ["Frame"]
      128 DUPTABLE                         R22 K40 [{["Size"], ["BackgroundTransparency"] = 1}]
      129 GETIMPORT                        R23 K38 [UDim2.fromScale]
      131 LOADN                            R24 1
      132 LOADN                            R25 1
      133 CALL                             R23 2 1
      134 SETTABLEKS                       R23 R22 K26 ["Size"]
      136 DUPTABLE                         R23 K44 [{"Padding", "CollaboratorLabel", "ControlsFrame"}]
      137 GETUPVAL                         R24 4
      138 GETTABLEKS                       R24 R24 K24 ["createElement"]
      140 LOADK                            R25 K45 ["UIPadding"]
      141 DUPTABLE                         R26 K48 [{"PaddingTop", "PaddingBottom"}]
      142 GETUPVAL                         R27 8
      143 SETTABLEKS                       R27 R26 K46 ["PaddingTop"]
      145 GETUPVAL                         R27 8
      146 SETTABLEKS                       R27 R26 K47 ["PaddingBottom"]
      148 CALL                             R24 2 1
      149 SETTABLEKS                       R24 R23 K41 ["Padding"]
      151 GETUPVAL                         R24 4
      152 GETTABLEKS                       R24 R24 K24 ["createElement"]
      154 GETUPVAL                         R25 9
      155 DUPTABLE                         R26 K50 [{"Size", "Id", "SubjectType"}]
      156 GETIMPORT                        R27 K18 [UDim2.new]
      158 GETUPVAL                         R28 10
      159 GETIMPORT                        R29 K20 [UDim.new]
      161 LOADN                            R30 1
      162 LOADN                            R31 0
      163 CALL                             R29 2 -1
      164 CALL                             R27 -1 1
      165 SETTABLEKS                       R27 R26 K26 ["Size"]
      167 GETTABLEKS                       R27 R13 K51 ["SubjectId"]
      169 SETTABLEKS                       R27 R26 K1 ["Id"]
      171 GETUPVAL                         R28 6
      172 GETTABLEKS                       R29 R13 K49 ["SubjectType"]
      174 GETTABLE                         R27 R28 R29
      175 SETTABLEKS                       R27 R26 K49 ["SubjectType"]
      177 CALL                             R24 2 1
      178 SETTABLEKS                       R24 R23 K42 ["CollaboratorLabel"]
      180 GETUPVAL                         R24 4
      181 GETTABLEKS                       R24 R24 K24 ["createElement"]
      183 LOADK                            R25 K25 ["Frame"]
      184 DUPTABLE                         R26 K54 [{["AnchorPoint"], ["Position"], ["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1}]
      185 GETIMPORT                        R27 K56 [Vector2.new]
      187 LOADN                            R28 1
      188 LOADK                            R29 K39 [0.5]
      189 CALL                             R27 2 1
      190 SETTABLEKS                       R27 R26 K52 ["AnchorPoint"]
      192 GETIMPORT                        R27 K38 [UDim2.fromScale]
      194 LOADN                            R28 1
      195 LOADK                            R29 K39 [0.5]
      196 CALL                             R27 2 1
      197 SETTABLEKS                       R27 R26 K35 ["Position"]
      199 GETIMPORT                        R27 K38 [UDim2.fromScale]
      201 LOADN                            R28 0
      202 LOADN                            R29 1
      203 CALL                             R27 2 1
      204 SETTABLEKS                       R27 R26 K26 ["Size"]
      206 GETIMPORT                        R27 K59 [Enum.AutomaticSize.X]
      208 SETTABLEKS                       R27 R26 K53 ["AutomaticSize"]
      210 DUPTABLE                         R27 K63 [{"Layout", "ActionSelect", "RemoveButton"}]
      211 GETUPVAL                         R28 4
      212 GETTABLEKS                       R28 R28 K24 ["createElement"]
      214 LOADK                            R29 K64 ["UIListLayout"]
      215 DUPTABLE                         R30 K68 [{"FillDirection", "VerticalAlignment", "Padding", "SortOrder"}]
      216 GETIMPORT                        R31 K70 [Enum.FillDirection.Horizontal]
      218 SETTABLEKS                       R31 R30 K65 ["FillDirection"]
      220 GETIMPORT                        R31 K72 [Enum.VerticalAlignment.Center]
      222 SETTABLEKS                       R31 R30 K66 ["VerticalAlignment"]
      224 GETUPVAL                         R31 8
      225 SETTABLEKS                       R31 R30 K41 ["Padding"]
      227 GETIMPORT                        R31 K73 [Enum.SortOrder.LayoutOrder]
      229 SETTABLEKS                       R31 R30 K67 ["SortOrder"]
      231 CALL                             R28 2 1
      232 SETTABLEKS                       R28 R27 K60 ["Layout"]
      234 GETUPVAL                         R28 4
      235 GETTABLEKS                       R28 R28 K24 ["createElement"]
      237 GETUPVAL                         R29 11
      238 DUPTABLE                         R30 K81 [{["Width"] = 130, ["LayoutOrder"] = 1, ["TextTruncate"], ["Enabled"], ["Items"], ["SelectedId"], ["OnItemActivated"]}]
      239 GETIMPORT                        R31 K83 [Enum.TextTruncate.AtEnd]
      241 SETTABLEKS                       R31 R30 K76 ["TextTruncate"]
      243 GETTABLEKS                       R31 R0 K77 ["Enabled"]
      245 SETTABLEKS                       R31 R30 K77 ["Enabled"]
      247 GETUPVAL                         R32 2
      248 JUMPIFNOT                        R32 ; [+2]
      249 MOVE                             R31 R4
      250 JUMP                             ; [+4]
      251 MOVE                             R31 R3
      252 GETTABLEKS                       R32 R13 K49 ["SubjectType"]
      254 CALL                             R31 1 1
      255 SETTABLEKS                       R31 R30 K78 ["Items"]
      257 GETTABLEKS                       R31 R13 K84 ["Action"]
      259 SETTABLEKS                       R31 R30 K79 ["SelectedId"]
      261 NEWCLOSURE                       R31 P2
      262 CAPTURE                          VAL R0
      263 CAPTURE                          UPVAL U12
      264 CAPTURE                          VAL R13
      265 SETTABLEKS                       R31 R30 K80 ["OnItemActivated"]
      267 CALL                             R28 2 1
      268 SETTABLEKS                       R28 R27 K61 ["ActionSelect"]
      270 GETUPVAL                         R28 4
      271 GETTABLEKS                       R28 R28 K24 ["createElement"]
      273 GETUPVAL                         R29 13
      274 DUPTABLE                         R30 K92 [{["LayoutOrder"] = 2, ["isDisabled"], ["AutomaticSize"], ["BackgroundStyle"] = "RoundBox", ["IconColor"], ["LeftIcon"], ["OnClick"]}]
      275 GETTABLEKS                       R32 R0 K77 ["Enabled"]
      277 NOT                              R31 R32
      278 SETTABLEKS                       R31 R30 K86 ["isDisabled"]
      280 GETIMPORT                        R31 K94 [Enum.AutomaticSize.XY]
      282 SETTABLEKS                       R31 R30 K53 ["AutomaticSize"]
      284 GETTABLEKS                       R31 R1 K95 ["assetConfig"]
      286 GETTABLEKS                       R31 R31 K96 ["packagePermissions"]
      288 GETTABLEKS                       R31 R31 K97 ["collaboratorItem"]
      290 GETTABLEKS                       R31 R31 K98 ["deleteButton"]
      292 SETTABLEKS                       R31 R30 K89 ["IconColor"]
      294 GETUPVAL                         R31 14
      295 GETTABLEKS                       R31 R31 K99 ["CLOSE_ICON"]
      297 SETTABLEKS                       R31 R30 K90 ["LeftIcon"]
      299 GETTABLEKS                       R32 R0 K77 ["Enabled"]
      301 JUMPIFNOT                        R32 ; [+5]
      302 NEWCLOSURE                       R31 P3
      303 CAPTURE                          VAL R13
      304 CAPTURE                          UPVAL U3
      305 CAPTURE                          VAL R0
      306 JUMP                             ; [+1]
      307 LOADNIL                          R31
      308 SETTABLEKS                       R31 R30 K91 ["OnClick"]
      310 CALL                             R28 2 1
      311 SETTABLEKS                       R28 R27 K62 ["RemoveButton"]
      313 CALL                             R24 3 1
      314 SETTABLEKS                       R24 R23 K43 ["ControlsFrame"]
      316 CALL                             R20 3 1
      317 SETTABLEKS                       R20 R19 K32 ["PaddingFrame"]
      319 LOADB                            R20 0
      320 LENGTH                           R21 R6
      321 JUMPIFNOTEQ                      R12 R21 ; [+16]
      323 GETUPVAL                         R20 4
      324 GETTABLEKS                       R20 R20 K24 ["createElement"]
      326 GETUPVAL                         R21 7
      327 DUPTABLE                         R22 K36 [{"Position"}]
      328 GETIMPORT                        R23 K18 [UDim2.new]
      330 LOADK                            R24 K39 [0.5]
      331 LOADN                            R25 0
      332 LOADN                            R26 1
      333 LOADN                            R27 -1
      334 CALL                             R23 4 1
      335 SETTABLEKS                       R23 R22 K35 ["Position"]
      337 CALL                             R20 2 1
      338 SETTABLEKS                       R20 R19 K33 ["LastSeparator"]
      340 CALL                             R16 3 -1
      341 FASTCALL                         TABLE_INSERT ; [+2]
      342 GETIMPORT                        R14 K102 [table.insert]
      344 CALL                             R14 -1 0
      345 FORGLOOP                         R9 2 [inext] ; [-248]
      347 DUPTABLE                         R9 K103 [{"UIListLayout"}]
      348 GETUPVAL                         R10 4
      349 GETTABLEKS                       R10 R10 K24 ["createElement"]
      351 LOADK                            R11 K64 ["UIListLayout"]
      352 DUPTABLE                         R12 K104 [{"SortOrder", "Padding"}]
      353 GETIMPORT                        R13 K73 [Enum.SortOrder.LayoutOrder]
      355 SETTABLEKS                       R13 R12 K67 ["SortOrder"]
      357 GETUPVAL                         R13 15
      358 SETTABLEKS                       R13 R12 K41 ["Padding"]
      360 CALL                             R10 2 1
      361 SETTABLEKS                       R10 R9 K64 ["UIListLayout"]
      363 GETUPVAL                         R10 16
      364 CALL                             R10 0 1
      365 JUMPIFNOT                        R10 ; [+2]
      366 GETUPVAL                         R10 17
      367 CALL                             R10 0 1
      368 LENGTH                           R12 R8
      369 LOADN                            R13 0
      370 JUMPIFNOTLT                      R13 R12 ; [+84]
      372 DUPTABLE                         R11 K107 [{"CollaboratorsTitle", "Users"}]
      373 GETUPVAL                         R12 4
      374 GETTABLEKS                       R12 R12 K24 ["createElement"]
      376 LOADK                            R13 K108 ["TextLabel"]
      377 DUPTABLE                         R14 K115 [{["AutomaticSize"], ["LayoutOrder"] = 0, ["Font"], ["Text"], ["TextSize"], ["TextColor3"], ["TextXAlignment"], ["BackgroundTransparency"] = 1}]
      378 GETIMPORT                        R15 K94 [Enum.AutomaticSize.XY]
      380 SETTABLEKS                       R15 R14 K53 ["AutomaticSize"]
      382 GETUPVAL                         R15 18
      383 GETTABLEKS                       R15 R15 K116 ["FONT"]
      385 SETTABLEKS                       R15 R14 K110 ["Font"]
      387 LOADK                            R17 K5 ["AssetConfigPackagePermissions"]
      388 LOADK                            R18 K117 ["Collaborator"]
      389 NAMECALL                         R15 R2 K7 ["getText"]
      391 CALL                             R15 3 1
      392 SETTABLEKS                       R15 R14 K111 ["Text"]
      394 GETUPVAL                         R15 18
      395 GETTABLEKS                       R15 R15 K118 ["FONT_SIZE_TITLE"]
      397 SETTABLEKS                       R15 R14 K112 ["TextSize"]
      399 GETTABLEKS                       R15 R1 K95 ["assetConfig"]
      401 GETTABLEKS                       R15 R15 K96 ["packagePermissions"]
      403 GETTABLEKS                       R15 R15 K119 ["subTextColor"]
      405 SETTABLEKS                       R15 R14 K113 ["TextColor3"]
      407 GETIMPORT                        R15 K121 [Enum.TextXAlignment.Left]
      409 SETTABLEKS                       R15 R14 K114 ["TextXAlignment"]
      411 CALL                             R12 2 1
      412 SETTABLEKS                       R12 R11 K105 ["CollaboratorsTitle"]
      414 GETUPVAL                         R12 4
      415 GETTABLEKS                       R12 R12 K24 ["createElement"]
      417 LOADK                            R13 K25 ["Frame"]
      418 DUPTABLE                         R14 K122 [{["AutomaticSize"], ["LayoutOrder"] = 1, ["BackgroundTransparency"] = 1, ["Size"]}]
      419 GETIMPORT                        R15 K94 [Enum.AutomaticSize.XY]
      421 SETTABLEKS                       R15 R14 K53 ["AutomaticSize"]
      423 GETIMPORT                        R15 K38 [UDim2.fromScale]
      425 LOADN                            R16 1
      426 LOADN                            R17 0
      427 CALL                             R15 2 1
      428 SETTABLEKS                       R15 R14 K26 ["Size"]
      430 NEWTABLE                         R15 1 1
      432 GETUPVAL                         R17 4
      433 GETTABLEKS                       R17 R17 K24 ["createElement"]
      435 LOADK                            R18 K64 ["UIListLayout"]
      436 DUPTABLE                         R19 K123 [{"SortOrder"}]
      437 GETIMPORT                        R20 K73 [Enum.SortOrder.LayoutOrder]
      439 SETTABLEKS                       R20 R19 K67 ["SortOrder"]
      441 CALL                             R17 2 1
      442 SETTABLEKS                       R17 R15 K64 ["UIListLayout"]
      444 FASTCALL1                        TABLE_UNPACK R8 ; [+3]
      445 MOVE                             R17 R8
      446 GETIMPORT                        R16 K125 [table.unpack]
      448 CALL                             R16 1 -1
      449 SETLIST                          R15 R16 -1 [1]
      451 CALL                             R12 3 1
      452 SETTABLEKS                       R12 R11 K106 ["Users"]
      454 JUMP                             ; [+80]
      455 DUPTABLE                         R11 K128 [{"NoCollabsText", "SubText"}]
      456 GETUPVAL                         R12 4
      457 GETTABLEKS                       R12 R12 K24 ["createElement"]
      459 LOADK                            R13 K108 ["TextLabel"]
      460 DUPTABLE                         R14 K129 [{["Text"], ["LayoutOrder"] = 0, ["AutomaticSize"], ["Font"], ["TextSize"], ["TextColor3"], ["BackgroundTransparency"] = 1}]
      461 LOADK                            R17 K5 ["AssetConfigPackagePermissions"]
      462 LOADK                            R18 K130 ["NoCollaborators"]
      463 NAMECALL                         R15 R2 K7 ["getText"]
      465 CALL                             R15 3 1
      466 SETTABLEKS                       R15 R14 K111 ["Text"]
      468 GETIMPORT                        R15 K94 [Enum.AutomaticSize.XY]
      470 SETTABLEKS                       R15 R14 K53 ["AutomaticSize"]
      472 GETUPVAL                         R15 18
      473 GETTABLEKS                       R15 R15 K131 ["FONT_BOLD"]
      475 SETTABLEKS                       R15 R14 K110 ["Font"]
      477 GETUPVAL                         R15 18
      478 GETTABLEKS                       R15 R15 K132 ["FONT_SIZE_SMALL"]
      480 SETTABLEKS                       R15 R14 K112 ["TextSize"]
      482 GETTABLEKS                       R15 R1 K95 ["assetConfig"]
      484 GETTABLEKS                       R15 R15 K133 ["textColor"]
      486 SETTABLEKS                       R15 R14 K113 ["TextColor3"]
      488 CALL                             R12 2 1
      489 SETTABLEKS                       R12 R11 K126 ["NoCollabsText"]
      491 GETUPVAL                         R12 4
      492 GETTABLEKS                       R12 R12 K24 ["createElement"]
      494 LOADK                            R13 K108 ["TextLabel"]
      495 DUPTABLE                         R14 K134 [{["Text"], ["LayoutOrder"] = 1, ["AutomaticSize"], ["Font"], ["TextSize"], ["TextColor3"], ["BackgroundTransparency"] = 1}]
      496 JUMPIFNOT                        R10 ; [+6]
      497 LOADK                            R17 K5 ["AssetConfigPackagePermissions"]
      498 LOADK                            R18 K135 ["GiveAccessConnectionsSubtext"]
      499 NAMECALL                         R15 R2 K7 ["getText"]
      501 CALL                             R15 3 1
      502 JUMP                             ; [+5]
      503 LOADK                            R17 K5 ["AssetConfigPackagePermissions"]
      504 LOADK                            R18 K136 ["GiveAccessSubtext"]
      505 NAMECALL                         R15 R2 K7 ["getText"]
      507 CALL                             R15 3 1
      508 SETTABLEKS                       R15 R14 K111 ["Text"]
      510 GETIMPORT                        R15 K94 [Enum.AutomaticSize.XY]
      512 SETTABLEKS                       R15 R14 K53 ["AutomaticSize"]
      514 GETUPVAL                         R15 18
      515 GETTABLEKS                       R15 R15 K116 ["FONT"]
      517 SETTABLEKS                       R15 R14 K110 ["Font"]
      519 GETUPVAL                         R15 18
      520 GETTABLEKS                       R15 R15 K132 ["FONT_SIZE_SMALL"]
      522 SETTABLEKS                       R15 R14 K112 ["TextSize"]
      524 GETTABLEKS                       R15 R1 K95 ["assetConfig"]
      526 GETTABLEKS                       R15 R15 K96 ["packagePermissions"]
      528 GETTABLEKS                       R15 R15 K119 ["subTextColor"]
      530 SETTABLEKS                       R15 R14 K113 ["TextColor3"]
      532 CALL                             R12 2 1
      533 SETTABLEKS                       R12 R11 K127 ["SubText"]
      535 GETUPVAL                         R12 4
      536 GETTABLEKS                       R12 R12 K24 ["createElement"]
      538 LOADK                            R13 K25 ["Frame"]
      539 DUPTABLE                         R14 K137 [{["AutomaticSize"], ["LayoutOrder"], ["BackgroundTransparency"] = 1, ["Size"]}]
      540 GETIMPORT                        R15 K139 [Enum.AutomaticSize.Y]
      542 SETTABLEKS                       R15 R14 K53 ["AutomaticSize"]
      544 GETTABLEKS                       R16 R0 K27 ["LayoutOrder"]
      546 ORK                              R15 R16 K109 [0]
      547 SETTABLEKS                       R15 R14 K27 ["LayoutOrder"]
      549 GETIMPORT                        R15 K38 [UDim2.fromScale]
      551 LOADN                            R16 1
      552 LOADN                            R17 0
      553 CALL                             R15 2 1
      554 SETTABLEKS                       R15 R14 K26 ["Size"]
      556 GETUPVAL                         R15 12
      557 MOVE                             R16 R9
      558 MOVE                             R17 R11
      559 CALL                             R15 2 -1
      560 CALL                             R12 -1 -1
      561 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["React"]
       13 CALL                             R2 1 1
       14 GETTABLEKS                       R3 R0 K8 ["Src"]
       16 GETTABLEKS                       R3 R3 K9 ["Util"]
       18 GETIMPORT                        R4 K6 [require]
       20 GETTABLEKS                       R5 R3 K10 ["Constants"]
       22 CALL                             R4 1 1
       23 GETIMPORT                        R5 K6 [require]
       25 GETTABLEKS                       R6 R3 K11 ["Images"]
       27 CALL                             R5 1 1
       28 GETIMPORT                        R6 K6 [require]
       30 GETTABLEKS                       R7 R1 K12 ["Framework"]
       32 CALL                             R6 1 1
       33 GETTABLEKS                       R7 R6 K13 ["ContextServices"]
       35 GETTABLEKS                       R8 R7 K14 ["Stylizer"]
       37 GETTABLEKS                       R9 R7 K15 ["Localization"]
       39 GETTABLEKS                       R10 R0 K8 ["Src"]
       41 GETTABLEKS                       R10 R10 K16 ["Components"]
       43 GETTABLEKS                       R10 R10 K17 ["AssetConfiguration"]
       45 GETTABLEKS                       R10 R10 K18 ["Permissions"]
       47 GETIMPORT                        R11 K6 [require]
       49 GETTABLEKS                       R12 R10 K19 ["PermissionsConstants"]
       51 CALL                             R11 1 1
       52 GETIMPORT                        R12 K6 [require]
       54 GETTABLEKS                       R13 R10 K20 ["CollaboratorLabel"]
       56 CALL                             R12 1 1
       57 GETIMPORT                        R13 K6 [require]
       59 GETTABLEKS                       R14 R10 K21 ["CollaboratorInfo"]
       61 CALL                             R13 1 1
       62 GETTABLEKS                       R14 R6 K22 ["UI"]
       64 GETTABLEKS                       R14 R14 K23 ["Separator"]
       66 GETTABLEKS                       R15 R6 K22 ["UI"]
       68 GETTABLEKS                       R15 R15 K24 ["SelectInput"]
       70 GETTABLEKS                       R16 R6 K22 ["UI"]
       72 GETTABLEKS                       R16 R16 K25 ["IconButton"]
       74 GETIMPORT                        R17 K6 [require]
       76 GETTABLEKS                       R18 R1 K26 ["Cryo"]
       78 CALL                             R17 1 1
       79 GETTABLEKS                       R18 R17 K27 ["Dictionary"]
       81 GETTABLEKS                       R18 R18 K28 ["join"]
       83 GETIMPORT                        R19 K6 [require]
       85 GETTABLEKS                       R20 R0 K8 ["Src"]
       87 GETTABLEKS                       R20 R20 K9 ["Util"]
       89 GETTABLEKS                       R20 R20 K29 ["ToolboxUtilities"]
       91 CALL                             R19 1 1
       92 GETTABLEKS                       R19 R19 K30 ["shouldRenameFriendsToConnections"]
       94 GETIMPORT                        R20 K6 [require]
       96 GETTABLEKS                       R21 R0 K8 ["Src"]
       98 GETTABLEKS                       R21 R21 K31 ["Flags"]
      100 GETTABLEKS                       R21 R21 K32 ["getFFlagStudioFriendToConnection"]
      102 CALL                             R20 1 1
      103 GETIMPORT                        R21 K34 [game]
      105 LOADK                            R23 K35 ["AACGrantGroupsEditPerm"]
      106 LOADB                            R24 0
      107 NAMECALL                         R21 R21 K36 ["DefineFastFlag"]
      109 CALL                             R21 3 1
      110 GETIMPORT                        R22 K39 [UDim.new]
      112 LOADN                            R23 0
      113 LOADN                            R24 300
      114 CALL                             R22 2 1
      115 GETIMPORT                        R23 K39 [UDim.new]
      117 LOADN                            R24 0
      118 LOADN                            R25 10
      119 CALL                             R23 2 1
      120 GETIMPORT                        R24 K39 [UDim.new]
      122 LOADN                            R25 0
      123 LOADN                            R26 8
      124 CALL                             R24 2 1
      125 NEWTABLE                         R25 0 2
      127 GETTABLEKS                       R26 R11 K40 ["UseViewKey"]
      129 GETTABLEKS                       R27 R11 K41 ["EditKey"]
      131 SETLIST                          R25 R26 2 [1]
      133 DUPCLOSURE                       R26 K42 [PROTO_0]
      134 CAPTURE                          VAL R11
      135 CAPTURE                          VAL R25
      136 SETGLOBAL                        R26 K43 ["permissionVisible"]
      138 NEWTABLE                         R26 2 0
      140 GETTABLEKS                       R27 R11 K44 ["UserSubjectKey"]
      142 GETIMPORT                        R28 K48 [Enum.CreatorType.User]
      144 SETTABLE                         R28 R26 R27
      145 GETTABLEKS                       R27 R11 K49 ["GroupSubjectKey"]
      147 GETIMPORT                        R28 K51 [Enum.CreatorType.Group]
      149 SETTABLE                         R28 R26 R27
      150 DUPCLOSURE                       R27 K52 [PROTO_6]
      151 CAPTURE                          VAL R8
      152 CAPTURE                          VAL R9
      153 CAPTURE                          VAL R21
      154 CAPTURE                          VAL R11
      155 CAPTURE                          VAL R2
      156 CAPTURE                          VAL R13
      157 CAPTURE                          VAL R26
      158 CAPTURE                          VAL R14
      159 CAPTURE                          VAL R24
      160 CAPTURE                          VAL R12
      161 CAPTURE                          VAL R22
      162 CAPTURE                          VAL R15
      163 CAPTURE                          VAL R18
      164 CAPTURE                          VAL R16
      165 CAPTURE                          VAL R5
      166 CAPTURE                          VAL R23
      167 CAPTURE                          VAL R20
      168 CAPTURE                          VAL R19
      169 CAPTURE                          VAL R4
      170 RETURN                           R27 1
