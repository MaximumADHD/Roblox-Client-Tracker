PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setTimeFormat"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Seconds"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setTimeFormat"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Frames"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setFrameRate"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R0 K2 [task.spawn]
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 DUPTABLE                         R3 K5 [{["includePinned"] = True}]
        5 CALL                             R0 3 0
        6 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R0 K1 [{"menus"}]
        1 NEWTABLE                         R1 0 2
        3 DUPTABLE                         R2 K7 [{["id"] = "graph", ["text"] = "Graph", ["groups"]}]
        4 NEWTABLE                         R3 0 4
        6 DUPTABLE                         R4 K9 [{"items"}]
        7 NEWTABLE                         R5 0 2
        9 DUPTABLE                         R6 K13 [{["id"] = "new", ["text"] = "New", ["onActivated"]}]
       10 GETUPVAL                         R7 0
       11 SETTABLEKS                       R7 R6 K12 ["onActivated"]
       13 DUPTABLE                         R7 K16 [{["id"] = "open", ["text"] = "OpenPopup", ["onActivated"]}]
       14 GETUPVAL                         R8 1
       15 SETTABLEKS                       R8 R7 K12 ["onActivated"]
       17 SETLIST                          R5 R6 2 [1]
       19 SETTABLEKS                       R5 R4 K8 ["items"]
       21 DUPTABLE                         R5 K9 [{"items"}]
       22 NEWTABLE                         R6 0 3
       24 DUPTABLE                         R7 K19 [{["id"] = "saveToRoblox", ["text"] = "SaveToRoblox", ["onActivated"]}]
       25 GETUPVAL                         R8 2
       26 SETTABLEKS                       R8 R7 K12 ["onActivated"]
       28 DUPTABLE                         R8 K22 [{["id"] = "saveToRobloxAs", ["text"] = "SaveToRobloxAs", ["onActivated"]}]
       29 GETUPVAL                         R9 3
       30 SETTABLEKS                       R9 R8 K12 ["onActivated"]
       32 DUPTABLE                         R9 K25 [{["id"] = "copyAssetId", ["text"] = "CopyAssetId", ["onActivated"]}]
       33 GETUPVAL                         R10 4
       34 SETTABLEKS                       R10 R9 K12 ["onActivated"]
       36 SETLIST                          R6 R7 3 [1]
       38 SETTABLEKS                       R6 R5 K8 ["items"]
       40 DUPTABLE                         R6 K9 [{"items"}]
       41 NEWTABLE                         R7 0 2
       43 DUPTABLE                         R8 K27 [{["id"] = "createScriptForSelection", ["text"], ["onActivated"]}]
       44 GETUPVAL                         R10 5
       45 GETTABLEKS                       R10 R10 K28 ["selectedTargetName"]
       47 JUMPIFNOT                        R10 ; [+2]
       48 LOADK                            R9 K29 ["CreateScriptFor"]
       49 JUMP                             ; [+1]
       50 LOADK                            R9 K30 ["CreateScriptForSelection"]
       51 SETTABLEKS                       R9 R8 K4 ["text"]
       53 GETUPVAL                         R10 6
       54 JUMPIFNOT                        R10 ; [+8]
       55 GETUPVAL                         R10 7
       56 GETTABLEKS                       R10 R10 K31 ["canCreateScript"]
       58 JUMPIFNOT                        R10 ; [+4]
       59 GETUPVAL                         R9 7
       60 GETTABLEKS                       R9 R9 K32 ["createScriptForSelectedGraphAsync"]
       62 JUMP                             ; [+1]
       63 LOADNIL                          R9
       64 SETTABLEKS                       R9 R8 K12 ["onActivated"]
       66 DUPTABLE                         R9 K35 [{["id"] = "createScriptForStarterPlayer", ["text"] = "CreateScriptForStarterPlayer", ["onActivated"]}]
       67 GETUPVAL                         R11 7
       68 GETTABLEKS                       R11 R11 K31 ["canCreateScript"]
       70 JUMPIFNOT                        R11 ; [+4]
       71 GETUPVAL                         R10 7
       72 GETTABLEKS                       R10 R10 K36 ["createScriptForStarterPlayerAsync"]
       74 JUMP                             ; [+1]
       75 LOADNIL                          R10
       76 SETTABLEKS                       R10 R9 K12 ["onActivated"]
       78 SETLIST                          R7 R8 2 [1]
       80 SETTABLEKS                       R7 R6 K8 ["items"]
       82 DUPTABLE                         R7 K9 [{"items"}]
       83 NEWTABLE                         R8 0 1
       85 DUPTABLE                         R9 K39 [{["id"] = "showInExplorer", ["text"] = "ShowInExplorer", ["onActivated"]}]
       86 GETUPVAL                         R10 8
       87 SETTABLEKS                       R10 R9 K12 ["onActivated"]
       89 SETLIST                          R8 R9 1 [1]
       91 SETTABLEKS                       R8 R7 K8 ["items"]
       93 SETLIST                          R3 R4 4 [1]
       95 SETTABLEKS                       R3 R2 K6 ["groups"]
       97 DUPTABLE                         R3 K42 [{["id"] = "view", ["text"] = "View", ["groups"]}]
       98 NEWTABLE                         R4 0 1
      100 DUPTABLE                         R5 K9 [{"items"}]
      101 NEWTABLE                         R6 0 3
      103 DUPTABLE                         R7 K44 [{["id"] = "frameSelection", ["text"], ["onActivated"]}]
      104 GETUPVAL                         R9 9
      105 JUMPIFNOT                        R9 ; [+2]
      106 LOADK                            R8 K45 ["FrameSelection"]
      107 JUMP                             ; [+1]
      108 LOADK                            R8 K46 ["FrameAll"]
      109 SETTABLEKS                       R8 R7 K4 ["text"]
      111 GETUPVAL                         R8 10
      112 GETTABLEKS                       R8 R8 K43 ["frameSelection"]
      114 SETTABLEKS                       R8 R7 K12 ["onActivated"]
      116 DUPTABLE                         R8 K49 [{["id"] = "zoomIn", ["text"] = "ZoomIn", ["onActivated"]}]
      117 GETUPVAL                         R9 11
      118 SETTABLEKS                       R9 R8 K12 ["onActivated"]
      120 DUPTABLE                         R9 K52 [{["id"] = "zoomOut", ["text"] = "ZoomOut", ["onActivated"]}]
      121 GETUPVAL                         R10 12
      122 SETTABLEKS                       R10 R9 K12 ["onActivated"]
      124 SETLIST                          R6 R7 3 [1]
      126 SETTABLEKS                       R6 R5 K8 ["items"]
      128 SETLIST                          R4 R5 1 [1]
      130 SETTABLEKS                       R4 R3 K6 ["groups"]
      132 SETLIST                          R1 R2 2 [1]
      134 SETTABLEKS                       R1 R0 K0 ["menus"]
      136 GETUPVAL                         R1 13
      137 CALL                             R1 0 1
      138 JUMPIFNOT                        R1 ; [+121]
      139 NEWTABLE                         R1 0 2
      141 DUPTABLE                         R2 K56 [{["id"] = "timeFormatSeconds", ["text"] = "Seconds", ["isChecked"], ["onActivated"]}]
      142 GETUPVAL                         R4 14
      143 GETTABLEKS                       R4 R4 K57 ["timeFormat"]
      145 GETUPVAL                         R5 15
      146 GETTABLEKS                       R5 R5 K54 ["Seconds"]
      148 JUMPIFEQ                         R4 R5 ; [+2]
      150 LOADB                            R3 0 +1
      151 LOADB                            R3 1
      152 SETTABLEKS                       R3 R2 K55 ["isChecked"]
      154 NEWCLOSURE                       R3 P0
      155 CAPTURE                          UPVAL U14
      156 CAPTURE                          UPVAL U15
      157 SETTABLEKS                       R3 R2 K12 ["onActivated"]
      159 DUPTABLE                         R3 K60 [{["id"] = "timeFormatFrames", ["text"] = "Frames", ["isChecked"], ["onActivated"]}]
      160 GETUPVAL                         R5 14
      161 GETTABLEKS                       R5 R5 K57 ["timeFormat"]
      163 GETUPVAL                         R6 15
      164 GETTABLEKS                       R6 R6 K59 ["Frames"]
      166 JUMPIFEQ                         R5 R6 ; [+2]
      168 LOADB                            R4 0 +1
      169 LOADB                            R4 1
      170 SETTABLEKS                       R4 R3 K55 ["isChecked"]
      172 NEWCLOSURE                       R4 P1
      173 CAPTURE                          UPVAL U14
      174 CAPTURE                          UPVAL U15
      175 SETTABLEKS                       R4 R3 K12 ["onActivated"]
      177 SETLIST                          R1 R2 2 [1]
      179 NEWTABLE                         R2 0 0
      181 GETUPVAL                         R3 16
      182 LOADNIL                          R4
      183 LOADNIL                          R5
      184 FORGPREP                         R3
      185 DUPTABLE                         R8 K63 [{["id"], ["text"] = "FramesPerSecond", ["textArgs"], ["isChecked"], ["onActivated"]}]
      186 LOADK                            R9 K64 ["frameRate%*"]
      187 MOVE                             R11 R7
      188 NAMECALL                         R9 R9 K65 ["format"]
      190 CALL                             R9 2 1
      191 SETTABLEKS                       R9 R8 K2 ["id"]
      193 DUPTABLE                         R9 K67 [{"fps"}]
      194 SETTABLEKS                       R7 R9 K66 ["fps"]
      196 SETTABLEKS                       R9 R8 K62 ["textArgs"]
      198 GETUPVAL                         R10 14
      199 GETTABLEKS                       R10 R10 K68 ["frameRate"]
      201 JUMPIFEQ                         R10 R7 ; [+2]
      203 LOADB                            R9 0 +1
      204 LOADB                            R9 1
      205 SETTABLEKS                       R9 R8 K55 ["isChecked"]
      207 NEWCLOSURE                       R9 P2
      208 CAPTURE                          UPVAL U14
      209 CAPTURE                          VAL R7
      210 SETTABLEKS                       R9 R8 K12 ["onActivated"]
      212 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
      214 MOVE                             R10 R2
      215 MOVE                             R11 R8
      216 GETIMPORT                        R9 K71 [table.insert]
      218 CALL                             R9 2 0
      219 FORGLOOP                         R3 2 ; [-35]
      221 NEWTABLE                         R3 0 2
      223 DUPTABLE                         R4 K9 [{"items"}]
      224 SETTABLEKS                       R1 R4 K8 ["items"]
      226 DUPTABLE                         R5 K9 [{"items"}]
      227 SETTABLEKS                       R2 R5 K8 ["items"]
      229 SETLIST                          R3 R4 2 [1]
      231 GETTABLEKS                       R4 R0 K0 ["menus"]
      233 LOADNIL                          R5
      234 LOADNIL                          R6
      235 FORGPREP                         R4
      236 GETTABLEKS                       R9 R8 K2 ["id"]
      238 JUMPIFNOTEQKS                    R9 K40 ["view"] ; [+19]
      240 GETTABLEKS                       R10 R8 K6 ["groups"]
      242 DUPTABLE                         R11 K9 [{"items"}]
      243 NEWTABLE                         R12 0 1
      245 DUPTABLE                         R13 K74 [{["id"] = "time", ["text"] = "Time", ["items"]}]
      246 SETTABLEKS                       R3 R13 K8 ["items"]
      248 SETLIST                          R12 R13 1 [1]
      250 SETTABLEKS                       R12 R11 K8 ["items"]
      252 FASTCALL2                        TABLE_INSERT R10 R11 ; [+3]
      254 GETIMPORT                        R9 K71 [table.insert]
      256 CALL                             R9 2 0
      257 JUMP                             ; [+2]
      258 FORGLOOP                         R4 2 ; [-23]
      260 GETUPVAL                         R1 17
      261 CALL                             R1 0 1
      262 JUMPIFNOT                        R1 ; [+44]
      263 GETTABLEKS                       R1 R0 K0 ["menus"]
      265 LOADNIL                          R2
      266 LOADNIL                          R3
      267 FORGPREP                         R1
      268 GETTABLEKS                       R6 R5 K2 ["id"]
      270 JUMPIFNOTEQKS                    R6 K3 ["graph"] ; [+34]
      272 GETTABLEKS                       R7 R5 K6 ["groups"]
      274 LOADN                            R8 4
      275 DUPTABLE                         R9 K9 [{"items"}]
      276 NEWTABLE                         R10 0 1
      278 DUPTABLE                         R11 K77 [{["id"] = "updateAllClipsToLatest", ["text"] = "UpdateAllClipsToLatest", ["onActivated"]}]
      279 GETUPVAL                         R13 18
      280 JUMPIFNOT                        R13 ; [+12]
      281 GETUPVAL                         R13 19
      282 JUMPIFEQKNIL                     R13 ; [+10]
      284 GETUPVAL                         R13 20
      285 JUMPIF                           R13 ; [+7]
      286 GETUPVAL                         R13 21
      287 GETTABLEKS                       R13 R13 K78 ["isPreviewRunning"]
      289 JUMPIF                           R13 ; [+3]
      290 NEWCLOSURE                       R12 P3
      291 CAPTURE                          UPVAL U18
      292 JUMP                             ; [+1]
      293 LOADNIL                          R12
      294 SETTABLEKS                       R12 R11 K12 ["onActivated"]
      296 SETLIST                          R10 R11 1 [1]
      298 SETTABLEKS                       R10 R9 K8 ["items"]
      300 FASTCALL                         TABLE_INSERT ; [+2]
      301 GETIMPORT                        R6 K71 [table.insert]
      303 CALL                             R6 3 0
      304 JUMP                             ; [+2]
      305 FORGLOOP                         R1 2 ; [-38]
      307 GETTABLEKS                       R1 R0 K0 ["menus"]
      309 LOADNIL                          R2
      310 LOADNIL                          R3
      311 FORGPREP                         R1
      312 GETTABLEKS                       R6 R5 K2 ["id"]
      314 JUMPIFNOTEQKS                    R6 K40 ["view"] ; [+20]
      316 GETTABLEKS                       R7 R5 K6 ["groups"]
      318 DUPTABLE                         R8 K9 [{"items"}]
      319 NEWTABLE                         R9 0 1
      321 DUPTABLE                         R10 K81 [{["id"] = "organize", ["text"] = "Organize", ["onActivated"]}]
      322 GETUPVAL                         R11 22
      323 SETTABLEKS                       R11 R10 K12 ["onActivated"]
      325 SETLIST                          R9 R10 1 [1]
      327 SETTABLEKS                       R9 R8 K8 ["items"]
      329 FASTCALL2                        TABLE_INSERT R7 R8 ; [+3]
      331 GETIMPORT                        R6 K71 [table.insert]
      333 CALL                             R6 2 0
      334 JUMP                             ; [+2]
      335 FORGLOOP                         R1 2 ; [-24]
      337 GETIMPORT                        R1 K83 [game]
      339 LOADK                            R3 K84 ["DebugAnimationEditorDebugMenu"]
      340 LOADB                            R4 0
      341 NAMECALL                         R1 R1 K85 ["DefineFastFlag"]
      343 CALL                             R1 3 1
      344 JUMPIFNOT                        R1 ; [+27]
      345 GETTABLEKS                       R2 R0 K0 ["menus"]
      347 DUPTABLE                         R3 K88 [{["id"] = "debug", ["text"] = "Debug", ["groups"]}]
      348 NEWTABLE                         R4 0 1
      350 DUPTABLE                         R5 K9 [{"items"}]
      351 NEWTABLE                         R6 0 1
      353 DUPTABLE                         R7 K91 [{["id"] = "copyUi", ["text"] = "DebugCopyUi", ["onActivated"]}]
      354 GETUPVAL                         R8 23
      355 GETTABLEKS                       R8 R8 K89 ["copyUi"]
      357 SETTABLEKS                       R8 R7 K12 ["onActivated"]
      359 SETLIST                          R6 R7 1 [1]
      361 SETTABLEKS                       R6 R5 K8 ["items"]
      363 SETLIST                          R4 R5 1 [1]
      365 SETTABLEKS                       R4 R3 K6 ["groups"]
      367 FASTCALL2                        TABLE_INSERT R2 R3 ; [+3]
      369 GETIMPORT                        R1 K71 [table.insert]
      371 CALL                             R1 2 0
      372 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K0 ["useContext"]
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K1 ["Context"]
       13 CALL                             R2 1 1
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K0 ["useContext"]
       17 GETUPVAL                         R4 3
       18 GETTABLEKS                       R4 R4 K1 ["Context"]
       20 CALL                             R3 1 1
       21 GETUPVAL                         R4 0
       22 GETTABLEKS                       R4 R4 K0 ["useContext"]
       24 GETUPVAL                         R5 4
       25 GETTABLEKS                       R5 R5 K1 ["Context"]
       27 CALL                             R4 1 1
       28 GETUPVAL                         R5 0
       29 GETTABLEKS                       R5 R5 K0 ["useContext"]
       31 GETUPVAL                         R6 5
       32 GETTABLEKS                       R6 R6 K1 ["Context"]
       34 CALL                             R5 1 1
       35 GETUPVAL                         R6 0
       36 GETTABLEKS                       R6 R6 K0 ["useContext"]
       38 GETUPVAL                         R7 6
       39 GETTABLEKS                       R7 R7 K2 ["ViewportRectContext"]
       41 GETTABLEKS                       R7 R7 K1 ["Context"]
       43 CALL                             R6 1 1
       44 GETUPVAL                         R7 0
       45 GETTABLEKS                       R7 R7 K0 ["useContext"]
       47 GETUPVAL                         R8 6
       48 GETTABLEKS                       R8 R8 K3 ["SettingsContext"]
       50 GETTABLEKS                       R8 R8 K1 ["Context"]
       52 CALL                             R7 1 1
       53 GETTABLEKS                       R8 R1 K4 ["canCreateGraph"]
       55 GETUPVAL                         R9 7
       56 CALL                             R9 0 1
       57 GETUPVAL                         R10 8
       58 CALL                             R10 0 1
       59 GETUPVAL                         R11 9
       60 CALL                             R11 0 1
       61 GETUPVAL                         R12 10
       62 CALL                             R12 0 1
       63 GETUPVAL                         R13 11
       64 CALL                             R13 0 1
       65 GETUPVAL                         R14 12
       66 CALL                             R14 0 1
       67 GETUPVAL                         R15 13
       68 CALL                             R15 0 1
       69 GETUPVAL                         R17 14
       70 CALL                             R17 0 1
       71 JUMPIFNOT                        R17 ; [+3]
       72 GETUPVAL                         R16 15
       73 CALL                             R16 0 1
       74 JUMP                             ; [+1]
       75 LOADNIL                          R16
       76 GETUPVAL                         R18 14
       77 CALL                             R18 0 1
       78 JUMPIFNOT                        R18 ; [+7]
       79 GETUPVAL                         R17 16
       80 GETTABLEKS                       R17 R17 K5 ["useSignalState"]
       82 GETTABLEKS                       R18 R5 K6 ["observeSelectedGraphInstanceId"]
       84 CALL                             R17 1 1
       85 JUMP                             ; [+1]
       86 LOADNIL                          R17
       87 GETUPVAL                         R19 14
       88 CALL                             R19 0 1
       89 JUMPIFNOT                        R19 ; [+7]
       90 GETUPVAL                         R18 16
       91 GETTABLEKS                       R18 R18 K5 ["useSignalState"]
       93 GETTABLEKS                       R19 R5 K7 ["observeSelectedGraphIsEphemeral"]
       95 CALL                             R18 1 1
       96 JUMP                             ; [+1]
       97 LOADNIL                          R18
       98 GETUPVAL                         R19 17
       99 LOADK                            R20 K8 [0.5]
      100 CALL                             R19 1 1
      101 GETUPVAL                         R20 17
      102 LOADK                            R21 K9 [-0.5]
      103 CALL                             R20 1 1
      104 GETUPVAL                         R21 16
      105 GETTABLEKS                       R21 R21 K5 ["useSignalState"]
      107 GETTABLEKS                       R22 R6 K10 ["observeSelectionRect"]
      109 CALL                             R21 1 1
      110 GETUPVAL                         R22 0
      111 GETTABLEKS                       R22 R22 K11 ["useMemo"]
      113 NEWCLOSURE                       R23 P0
      114 CAPTURE                          VAL R10
      115 CAPTURE                          VAL R11
      116 CAPTURE                          VAL R12
      117 CAPTURE                          VAL R13
      118 CAPTURE                          VAL R14
      119 CAPTURE                          VAL R1
      120 CAPTURE                          VAL R8
      121 CAPTURE                          VAL R2
      122 CAPTURE                          VAL R15
      123 CAPTURE                          VAL R21
      124 CAPTURE                          VAL R6
      125 CAPTURE                          VAL R19
      126 CAPTURE                          VAL R20
      127 CAPTURE                          UPVAL U18
      128 CAPTURE                          VAL R7
      129 CAPTURE                          UPVAL U19
      130 CAPTURE                          UPVAL U20
      131 CAPTURE                          UPVAL U14
      132 CAPTURE                          VAL R16
      133 CAPTURE                          VAL R17
      134 CAPTURE                          VAL R18
      135 CAPTURE                          VAL R4
      136 CAPTURE                          VAL R9
      137 CAPTURE                          VAL R3
      138 NEWTABLE                         R24 0 22
      140 MOVE                             R25 R8
      141 MOVE                             R26 R21
      142 GETTABLEKS                       R27 R1 K12 ["selectedTargetName"]
      144 GETTABLEKS                       R28 R2 K13 ["canCreateScript"]
      146 GETTABLEKS                       R29 R2 K14 ["createScriptForSelectedGraphAsync"]
      148 GETTABLEKS                       R30 R2 K15 ["createScriptForStarterPlayerAsync"]
      150 GETTABLEKS                       R31 R6 K16 ["frameSelection"]
      152 MOVE                             R32 R7
      153 GETTABLEKS                       R33 R3 K17 ["copyUi"]
      155 MOVE                             R34 R9
      156 MOVE                             R35 R10
      157 MOVE                             R36 R11
      158 MOVE                             R37 R12
      159 MOVE                             R38 R13
      160 MOVE                             R39 R14
      161 MOVE                             R40 R15
      162 SETLIST                          R24 R25 16 [1]
      164 MOVE                             R25 R16
      165 MOVE                             R26 R17
      166 MOVE                             R27 R18
      167 GETTABLEKS                       R28 R4 K18 ["isPreviewRunning"]
      169 MOVE                             R29 R19
      170 MOVE                             R30 R20
      171 SETLIST                          R24 R25 6 [17]
      173 CALL                             R22 2 1
      174 GETUPVAL                         R23 0
      175 GETTABLEKS                       R23 R23 K19 ["createElement"]
      177 GETUPVAL                         R24 21
      178 GETTABLEKS                       R24 R24 K20 ["Provider"]
      180 DUPTABLE                         R25 K22 [{"value"}]
      181 SETTABLEKS                       R22 R25 K21 ["value"]
      183 GETTABLEKS                       R26 R0 K23 ["children"]
      185 CALL                             R23 3 -1
      186 RETURN                           R23 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Contexts"]
       11 GETTABLEKS                       R2 R2 K7 ["CreateGraphContext"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Contexts"]
       18 GETTABLEKS                       R3 R3 K8 ["CreateScriptContext"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Contexts"]
       25 GETTABLEKS                       R4 R4 K9 ["DebugUiContext"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Parent"]
       32 GETTABLEKS                       R5 R5 K11 ["Foundation"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Contexts"]
       39 GETTABLEKS                       R6 R6 K12 ["GraphPlayedContext"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K10 ["Parent"]
       46 GETTABLEKS                       R7 R7 K13 ["NodeGraphing"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K5 [require]
       51 GETTABLEKS                       R8 R0 K10 ["Parent"]
       53 GETTABLEKS                       R8 R8 K14 ["React"]
       55 CALL                             R7 1 1
       56 GETIMPORT                        R8 K5 [require]
       58 GETTABLEKS                       R9 R0 K6 ["Contexts"]
       60 GETTABLEKS                       R9 R9 K15 ["SelectedGraphContext"]
       62 CALL                             R8 1 1
       63 GETIMPORT                        R9 K5 [require]
       65 GETTABLEKS                       R10 R0 K10 ["Parent"]
       67 GETTABLEKS                       R10 R10 K16 ["SignalsReact"]
       69 CALL                             R9 1 1
       70 GETIMPORT                        R10 K5 [require]
       72 GETTABLEKS                       R11 R0 K17 ["Flags"]
       74 GETTABLEKS                       R11 R11 K18 ["getFFlagAnimGraphUITimestampFrames"]
       76 CALL                             R10 1 1
       77 GETIMPORT                        R11 K5 [require]
       79 GETTABLEKS                       R12 R0 K17 ["Flags"]
       81 GETTABLEKS                       R12 R12 K19 ["getFFlagAnimGraphUI_ClipVersionSelection"]
       83 CALL                             R11 1 1
       84 GETIMPORT                        R12 K5 [require]
       86 GETTABLEKS                       R13 R0 K20 ["Components"]
       88 GETTABLEKS                       R13 R13 K21 ["NodeView"]
       90 GETTABLEKS                       R13 R13 K22 ["MenuActions"]
       92 GETTABLEKS                       R13 R13 K23 ["useCopyAssetId"]
       94 CALL                             R12 1 1
       95 GETIMPORT                        R13 K5 [require]
       97 GETTABLEKS                       R14 R0 K20 ["Components"]
       99 GETTABLEKS                       R14 R14 K21 ["NodeView"]
      101 GETTABLEKS                       R14 R14 K22 ["MenuActions"]
      103 GETTABLEKS                       R14 R14 K24 ["useNewGraph"]
      105 CALL                             R13 1 1
      106 GETIMPORT                        R14 K5 [require]
      108 GETTABLEKS                       R15 R0 K20 ["Components"]
      110 GETTABLEKS                       R15 R15 K21 ["NodeView"]
      112 GETTABLEKS                       R15 R15 K22 ["MenuActions"]
      114 GETTABLEKS                       R15 R15 K25 ["useOpenGraph"]
      116 CALL                             R14 1 1
      117 GETIMPORT                        R15 K5 [require]
      119 GETTABLEKS                       R16 R0 K20 ["Components"]
      121 GETTABLEKS                       R16 R16 K21 ["NodeView"]
      123 GETTABLEKS                       R16 R16 K22 ["MenuActions"]
      125 GETTABLEKS                       R16 R16 K26 ["useOrganize"]
      127 CALL                             R15 1 1
      128 GETIMPORT                        R16 K5 [require]
      130 GETTABLEKS                       R17 R0 K20 ["Components"]
      132 GETTABLEKS                       R17 R17 K21 ["NodeView"]
      134 GETTABLEKS                       R17 R17 K22 ["MenuActions"]
      136 GETTABLEKS                       R17 R17 K27 ["usePublishAs"]
      138 CALL                             R16 1 1
      139 GETIMPORT                        R17 K5 [require]
      141 GETTABLEKS                       R18 R0 K20 ["Components"]
      143 GETTABLEKS                       R18 R18 K21 ["NodeView"]
      145 GETTABLEKS                       R18 R18 K22 ["MenuActions"]
      147 GETTABLEKS                       R18 R18 K28 ["useSaveToRoblox"]
      149 CALL                             R17 1 1
      150 GETIMPORT                        R18 K5 [require]
      152 GETTABLEKS                       R19 R0 K20 ["Components"]
      154 GETTABLEKS                       R19 R19 K21 ["NodeView"]
      156 GETTABLEKS                       R19 R19 K22 ["MenuActions"]
      158 GETTABLEKS                       R19 R19 K29 ["useShowInExplorer"]
      160 CALL                             R18 1 1
      161 GETIMPORT                        R19 K5 [require]
      163 GETTABLEKS                       R20 R0 K20 ["Components"]
      165 GETTABLEKS                       R20 R20 K21 ["NodeView"]
      167 GETTABLEKS                       R20 R20 K30 ["useUpdateClipsToLatest"]
      169 CALL                             R19 1 1
      170 GETIMPORT                        R20 K5 [require]
      172 GETTABLEKS                       R21 R0 K20 ["Components"]
      174 GETTABLEKS                       R21 R21 K21 ["NodeView"]
      176 GETTABLEKS                       R21 R21 K22 ["MenuActions"]
      178 GETTABLEKS                       R21 R21 K31 ["useZoom"]
      180 CALL                             R20 1 1
      181 NEWTABLE                         R21 0 4
      183 LOADN                            R22 12
      184 LOADN                            R23 24
      185 LOADN                            R24 30
      186 LOADN                            R25 60
      187 SETLIST                          R21 R22 4 [1]
      189 GETTABLEKS                       R22 R6 K32 ["SettingsContext"]
      191 GETTABLEKS                       R22 R22 K33 ["TimeFormat"]
      193 DUPTABLE                         R23 K35 [{"menus"}]
      194 NEWTABLE                         R24 0 0
      196 SETTABLEKS                       R24 R23 K34 ["menus"]
      198 GETTABLEKS                       R24 R7 K36 ["createContext"]
      200 MOVE                             R25 R23
      201 CALL                             R24 1 1
      202 LOADK                            R25 K37 ["MenuItemsContext"]
      203 SETTABLEKS                       R25 R24 K38 ["displayName"]
      205 DUPCLOSURE                       R25 K39 [PROTO_5]
      206 CAPTURE                          VAL R7
      207 CAPTURE                          VAL R1
      208 CAPTURE                          VAL R2
      209 CAPTURE                          VAL R3
      210 CAPTURE                          VAL R5
      211 CAPTURE                          VAL R8
      212 CAPTURE                          VAL R6
      213 CAPTURE                          VAL R15
      214 CAPTURE                          VAL R13
      215 CAPTURE                          VAL R14
      216 CAPTURE                          VAL R17
      217 CAPTURE                          VAL R16
      218 CAPTURE                          VAL R12
      219 CAPTURE                          VAL R18
      220 CAPTURE                          VAL R11
      221 CAPTURE                          VAL R19
      222 CAPTURE                          VAL R9
      223 CAPTURE                          VAL R20
      224 CAPTURE                          VAL R10
      225 CAPTURE                          VAL R22
      226 CAPTURE                          VAL R21
      227 CAPTURE                          VAL R24
      228 DUPTABLE                         R26 K42 [{"Context", "Provider"}]
      229 SETTABLEKS                       R24 R26 K40 ["Context"]
      231 SETTABLEKS                       R25 R26 K41 ["Provider"]
      233 RETURN                           R26 1
