PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["portalTarget"]
        2 JUMPIF                           R1 ; [+2]
        3 LOADNIL                          R1
        4 RETURN                           R1 1
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K1 ["createPortal"]
        8 DUPTABLE                         R2 K3 [{"MenuBar"}]
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K4 ["createElement"]
       12 GETUPVAL                         R4 2
       13 DUPTABLE                         R5 K8 [{"LayoutOrder", "menuOpen", "setMenuOpen"}]
       14 GETTABLEKS                       R6 R0 K5 ["LayoutOrder"]
       16 SETTABLEKS                       R6 R5 K5 ["LayoutOrder"]
       18 GETTABLEKS                       R6 R0 K6 ["menuOpen"]
       20 SETTABLEKS                       R6 R5 K6 ["menuOpen"]
       22 GETTABLEKS                       R6 R0 K7 ["setMenuOpen"]
       24 SETTABLEKS                       R6 R5 K7 ["setMenuOpen"]
       26 CALL                             R3 2 1
       27 SETTABLEKS                       R3 R2 K2 ["MenuBar"]
       29 GETTABLEKS                       R3 R0 K0 ["portalTarget"]
       31 LOADK                            R4 K2 ["MenuBar"]
       32 CALL                             R1 3 -1
       33 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 JUMPIFEQKNIL                     R2 ; [+12]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K3 [{"graphId", "position", "zoomRatio"}]
        5 GETUPVAL                         R4 0
        6 SETTABLEKS                       R4 R3 K0 ["graphId"]
        8 SETTABLEKS                       R0 R3 K1 ["position"]
       10 SETTABLEKS                       R1 R3 K2 ["zoomRatio"]
       12 SETTABLEKS                       R3 R2 K4 ["current"]
       14 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+4]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["close"]
        6 CALL                             R0 0 0
        7 RETURN                           R0 0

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
       21 GETUPVAL                         R4 4
       22 CALL                             R4 0 1
       23 JUMPIFNOT                        R4 ; [+2]
       24 GETUPVAL                         R4 5
       25 CALL                             R4 0 0
       26 GETUPVAL                         R4 6
       27 GETTABLEKS                       R4 R4 K2 ["useSignalState"]
       29 GETTABLEKS                       R5 R2 K3 ["observeSelectedGraphInstanceId"]
       31 CALL                             R4 1 1
       32 GETUPVAL                         R5 6
       33 GETTABLEKS                       R5 R5 K2 ["useSignalState"]
       35 GETTABLEKS                       R6 R3 K4 ["observeOpenNodeId"]
       37 CALL                             R5 1 1
       38 GETUPVAL                         R6 0
       39 GETTABLEKS                       R6 R6 K5 ["useRef"]
       41 LOADNIL                          R7
       42 CALL                             R6 1 1
       43 GETUPVAL                         R7 0
       44 GETTABLEKS                       R7 R7 K5 ["useRef"]
       46 LOADNIL                          R8
       47 CALL                             R7 1 1
       48 LOADB                            R8 0
       49 GETTABLEKS                       R9 R7 K6 ["current"]
       51 JUMPIFEQKNIL                     R9 ; [+5]
       53 JUMPIFEQKNIL                     R5 ; [+2]
       55 LOADB                            R8 0 +1
       56 LOADB                            R8 1
       57 GETUPVAL                         R9 0
       58 GETTABLEKS                       R9 R9 K7 ["useEffect"]
       60 NEWCLOSURE                       R10 P0
       61 CAPTURE                          VAL R7
       62 CAPTURE                          VAL R5
       63 NEWTABLE                         R11 0 1
       65 ORK                              R12 R5 K8 [""]
       66 SETLIST                          R11 R12 1 [1]
       68 CALL                             R9 2 0
       69 GETUPVAL                         R9 0
       70 GETTABLEKS                       R9 R9 K9 ["useCallback"]
       72 NEWCLOSURE                       R10 P1
       73 CAPTURE                          VAL R4
       74 CAPTURE                          VAL R6
       75 NEWTABLE                         R11 0 1
       77 ORK                              R12 R4 K8 [""]
       78 SETLIST                          R11 R12 1 [1]
       80 CALL                             R9 2 1
       81 LOADNIL                          R10
       82 GETUPVAL                         R11 7
       83 CALL                             R11 0 1
       84 JUMPIFNOT                        R11 ; [+10]
       85 JUMPIFNOT                        R8 ; [+9]
       86 GETTABLEKS                       R11 R6 K6 ["current"]
       88 JUMPIFEQKNIL                     R11 ; [+6]
       90 GETTABLEKS                       R12 R11 K10 ["graphId"]
       92 JUMPIFNOTEQ                      R12 R4 ; [+2]
       94 MOVE                             R10 R11
       95 GETUPVAL                         R11 0
       96 GETTABLEKS                       R11 R11 K11 ["useState"]
       98 LOADK                            R12 K8 [""]
       99 CALL                             R11 1 2
      100 GETUPVAL                         R13 0
      101 GETTABLEKS                       R13 R13 K5 ["useRef"]
      103 LOADNIL                          R14
      104 CALL                             R13 1 1
      105 GETUPVAL                         R14 0
      106 GETTABLEKS                       R14 R14 K11 ["useState"]
      108 LOADNIL                          R15
      109 CALL                             R14 1 2
      110 GETUPVAL                         R16 0
      111 GETTABLEKS                       R16 R16 K9 ["useCallback"]
      113 NEWCLOSURE                       R17 P2
      114 CAPTURE                          VAL R13
      115 CAPTURE                          VAL R15
      116 NEWTABLE                         R18 0 0
      118 CALL                             R16 2 1
      119 GETUPVAL                         R17 8
      120 GETTABLEKS                       R17 R17 K12 ["createNextOrder"]
      122 CALL                             R17 0 1
      123 GETUPVAL                         R18 6
      124 GETTABLEKS                       R18 R18 K2 ["useSignalState"]
      126 GETTABLEKS                       R19 R2 K3 ["observeSelectedGraphInstanceId"]
      128 CALL                             R18 1 1
      129 MOVE                             R19 R17
      130 CALL                             R19 0 1
      131 GETUPVAL                         R20 0
      132 GETTABLEKS                       R20 R20 K7 ["useEffect"]
      134 NEWCLOSURE                       R21 P3
      135 CAPTURE                          UPVAL U9
      136 CAPTURE                          VAL R3
      137 NEWTABLE                         R22 0 2
      139 ORK                              R23 R18 K8 [""]
      140 MOVE                             R24 R3
      141 SETLIST                          R22 R23 2 [1]
      143 CALL                             R20 2 0
      144 GETUPVAL                         R20 0
      145 GETTABLEKS                       R20 R20 K13 ["createElement"]
      147 GETUPVAL                         R21 0
      148 GETTABLEKS                       R21 R21 K14 ["Fragment"]
      150 LOADNIL                          R22
      151 DUPTABLE                         R23 K17 [{"Contents", "MaskEditorPopup"}]
      152 GETUPVAL                         R24 0
      153 GETTABLEKS                       R24 R24 K13 ["createElement"]
      155 GETUPVAL                         R25 10
      156 GETTABLEKS                       R25 R25 K18 ["View"]
      158 DUPTABLE                         R26 K22 [{["tag"] = "col size-full-full", ["ref"]}]
      159 SETTABLEKS                       R16 R26 K21 ["ref"]
      161 DUPTABLE                         R27 K24 [{"Contents", "GraphNotPlayedBannerOverlay"}]
      162 GETUPVAL                         R28 0
      163 GETTABLEKS                       R28 R28 K13 ["createElement"]
      165 GETUPVAL                         R29 10
      166 GETTABLEKS                       R29 R29 K18 ["View"]
      168 DUPTABLE                         R30 K27 [{["tag"] = "fill size-full-0", ["LayoutOrder"]}]
      169 MOVE                             R31 R17
      170 CALL                             R31 0 1
      171 SETTABLEKS                       R31 R30 K26 ["LayoutOrder"]
      173 JUMPIFEQKNIL                     R5 ; [+43]
      175 GETUPVAL                         R31 0
      176 GETTABLEKS                       R31 R31 K13 ["createElement"]
      178 GETUPVAL                         R32 11
      179 DUPTABLE                         R33 K30 [{"nodeId", "pluginGui"}]
      180 SETTABLEKS                       R5 R33 K28 ["nodeId"]
      182 GETTABLEKS                       R34 R0 K29 ["pluginGui"]
      184 SETTABLEKS                       R34 R33 K29 ["pluginGui"]
      186 DUPTABLE                         R34 K32 [{"MenuItemsContext"}]
      187 GETUPVAL                         R35 0
      188 GETTABLEKS                       R35 R35 K13 ["createElement"]
      190 GETUPVAL                         R36 12
      191 GETTABLEKS                       R36 R36 K33 ["Provider"]
      193 NEWTABLE                         R37 0 0
      195 DUPTABLE                         R38 K35 [{"MenuBarPortal"}]
      196 GETUPVAL                         R39 0
      197 GETTABLEKS                       R39 R39 K13 ["createElement"]
      199 GETUPVAL                         R40 13
      200 DUPTABLE                         R41 K39 [{"LayoutOrder", "menuOpen", "setMenuOpen", "portalTarget"}]
      201 SETTABLEKS                       R19 R41 K26 ["LayoutOrder"]
      203 SETTABLEKS                       R11 R41 K36 ["menuOpen"]
      205 SETTABLEKS                       R12 R41 K37 ["setMenuOpen"]
      207 SETTABLEKS                       R14 R41 K38 ["portalTarget"]
      209 CALL                             R39 2 1
      210 SETTABLEKS                       R39 R38 K34 ["MenuBarPortal"]
      212 CALL                             R35 3 1
      213 SETTABLEKS                       R35 R34 K31 ["MenuItemsContext"]
      215 CALL                             R31 3 1
      216 JUMP                             ; [+96]
      217 GETUPVAL                         R31 0
      218 GETTABLEKS                       R31 R31 K13 ["createElement"]
      220 GETUPVAL                         R32 14
      221 GETTABLEKS                       R32 R32 K40 ["GraphingCanvas"]
      223 DUPTABLE                         R33 K46 [{"initialGraphRect", "initialViewportPosition", "initialZoomRatio", "onSaveViewState", "key"}]
      224 GETTABLEKS                       R34 R1 K47 ["graphRect"]
      226 SETTABLEKS                       R34 R33 K41 ["initialGraphRect"]
      228 JUMPIFNOT                        R10 ; [+3]
      229 GETTABLEKS                       R34 R10 K48 ["position"]
      231 JUMP                             ; [+1]
      232 LOADNIL                          R34
      233 SETTABLEKS                       R34 R33 K42 ["initialViewportPosition"]
      235 JUMPIFNOT                        R10 ; [+3]
      236 GETTABLEKS                       R34 R10 K49 ["zoomRatio"]
      238 JUMP                             ; [+1]
      239 LOADNIL                          R34
      240 SETTABLEKS                       R34 R33 K43 ["initialZoomRatio"]
      242 GETUPVAL                         R35 7
      243 CALL                             R35 0 1
      244 JUMPIFNOT                        R35 ; [+2]
      245 MOVE                             R34 R9
      246 JUMP                             ; [+1]
      247 LOADNIL                          R34
      248 SETTABLEKS                       R34 R33 K44 ["onSaveViewState"]
      250 LOADK                            R34 K50 ["Graph_%*"]
      251 MOVE                             R36 R4
      252 NAMECALL                         R34 R34 K51 ["format"]
      254 CALL                             R34 2 1
      255 SETTABLEKS                       R34 R33 K45 ["key"]
      257 DUPTABLE                         R34 K54 [{"MenuItemsContext", "NodeStudioActionOverrides", "NoodleFlowPlayState"}]
      258 GETUPVAL                         R35 0
      259 GETTABLEKS                       R35 R35 K13 ["createElement"]
      261 GETUPVAL                         R36 12
      262 GETTABLEKS                       R36 R36 K33 ["Provider"]
      264 NEWTABLE                         R37 0 0
      266 DUPTABLE                         R38 K35 [{"MenuBarPortal"}]
      267 GETUPVAL                         R39 0
      268 GETTABLEKS                       R39 R39 K13 ["createElement"]
      270 GETUPVAL                         R40 13
      271 DUPTABLE                         R41 K39 [{"LayoutOrder", "menuOpen", "setMenuOpen", "portalTarget"}]
      272 SETTABLEKS                       R19 R41 K26 ["LayoutOrder"]
      274 SETTABLEKS                       R11 R41 K36 ["menuOpen"]
      276 SETTABLEKS                       R12 R41 K37 ["setMenuOpen"]
      278 SETTABLEKS                       R14 R41 K38 ["portalTarget"]
      280 CALL                             R39 2 1
      281 SETTABLEKS                       R39 R38 K34 ["MenuBarPortal"]
      283 CALL                             R35 3 1
      284 SETTABLEKS                       R35 R34 K31 ["MenuItemsContext"]
      286 GETUPVAL                         R35 0
      287 GETTABLEKS                       R35 R35 K13 ["createElement"]
      289 GETUPVAL                         R36 15
      290 DUPTABLE                         R37 K55 [{"pluginGui"}]
      291 GETTABLEKS                       R38 R0 K29 ["pluginGui"]
      293 SETTABLEKS                       R38 R37 K29 ["pluginGui"]
      295 CALL                             R35 2 1
      296 SETTABLEKS                       R35 R34 K52 ["NodeStudioActionOverrides"]
      298 GETUPVAL                         R36 14
      299 GETTABLEKS                       R36 R36 K56 ["getFFlagAnimGraphUI_NoodleFlow"]
      301 CALL                             R36 0 1
      302 JUMPIFNOT                        R36 ; [+6]
      303 GETUPVAL                         R35 0
      304 GETTABLEKS                       R35 R35 K13 ["createElement"]
      306 GETUPVAL                         R36 16
      307 CALL                             R35 1 1
      308 JUMP                             ; [+1]
      309 LOADNIL                          R35
      310 SETTABLEKS                       R35 R34 K53 ["NoodleFlowPlayState"]
      312 CALL                             R31 3 1
      313 CALL                             R28 3 1
      314 SETTABLEKS                       R28 R27 K15 ["Contents"]
      316 GETUPVAL                         R28 0
      317 GETTABLEKS                       R28 R28 K13 ["createElement"]
      319 GETUPVAL                         R29 17
      320 DUPTABLE                         R30 K58 [{"anchorRef"}]
      321 SETTABLEKS                       R13 R30 K57 ["anchorRef"]
      323 CALL                             R28 2 1
      324 SETTABLEKS                       R28 R27 K23 ["GraphNotPlayedBannerOverlay"]
      326 CALL                             R24 3 1
      327 SETTABLEKS                       R24 R23 K15 ["Contents"]
      329 GETUPVAL                         R24 0
      330 GETTABLEKS                       R24 R24 K13 ["createElement"]
      332 GETUPVAL                         R25 18
      333 CALL                             R24 1 1
      334 SETTABLEKS                       R24 R23 K16 ["MaskEditorPopup"]
      336 CALL                             R20 3 -1
      337 RETURN                           R20 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R1 2 1
        6 GETUPVAL                         R2 2
        7 CALL                             R2 0 1
        8 JUMPIFNOT                        R2 ; [+13]
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K0 ["createElement"]
       12 GETUPVAL                         R3 3
       13 GETTABLEKS                       R3 R3 K1 ["Provider"]
       15 NEWTABLE                         R4 0 0
       17 DUPTABLE                         R5 K3 [{"Inner"}]
       18 SETTABLEKS                       R1 R5 K2 ["Inner"]
       20 CALL                             R2 3 -1
       21 RETURN                           R2 -1
       22 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Components"]
       11 GETTABLEKS                       R2 R2 K7 ["NodeView"]
       13 GETTABLEKS                       R2 R2 K8 ["CompositorMenu"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Parent"]
       20 GETTABLEKS                       R3 R3 K10 ["Foundation"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Components"]
       27 GETTABLEKS                       R4 R4 K7 ["NodeView"]
       29 GETTABLEKS                       R4 R4 K11 ["GraphNotPlayedBanner"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETIMPORT                        R5 K1 [script]
       36 GETTABLEKS                       R5 R5 K12 ["Masks"]
       38 GETTABLEKS                       R5 R5 K13 ["MaskEditorPopup"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K14 ["Contexts"]
       45 GETTABLEKS                       R6 R6 K15 ["MenuItemsContext"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K14 ["Contexts"]
       52 GETTABLEKS                       R7 R7 K16 ["NativeGraphContext"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K5 [require]
       57 GETTABLEKS                       R8 R0 K9 ["Parent"]
       59 GETTABLEKS                       R8 R8 K17 ["NodeGraphing"]
       61 CALL                             R7 1 1
       62 GETIMPORT                        R8 K5 [require]
       64 GETTABLEKS                       R9 R0 K6 ["Components"]
       66 GETTABLEKS                       R9 R9 K18 ["NodeStudioActionOverrides"]
       68 CALL                             R8 1 1
       69 GETIMPORT                        R9 K5 [require]
       71 GETTABLEKS                       R10 R0 K6 ["Components"]
       73 GETTABLEKS                       R10 R10 K7 ["NodeView"]
       75 GETTABLEKS                       R10 R10 K19 ["NoodleFlowPlayState"]
       77 CALL                             R9 1 1
       78 GETIMPORT                        R10 K5 [require]
       80 GETTABLEKS                       R11 R0 K9 ["Parent"]
       82 GETTABLEKS                       R11 R11 K20 ["React"]
       84 CALL                             R10 1 1
       85 GETIMPORT                        R11 K5 [require]
       87 GETTABLEKS                       R12 R0 K9 ["Parent"]
       89 GETTABLEKS                       R12 R12 K21 ["ReactRoblox"]
       91 CALL                             R11 1 1
       92 GETIMPORT                        R12 K5 [require]
       94 GETTABLEKS                       R13 R0 K9 ["Parent"]
       96 GETTABLEKS                       R13 R13 K22 ["ReactUtils"]
       98 CALL                             R12 1 1
       99 GETIMPORT                        R13 K5 [require]
      101 GETTABLEKS                       R14 R0 K14 ["Contexts"]
      103 GETTABLEKS                       R14 R14 K23 ["SelectedGraphContext"]
      105 CALL                             R13 1 1
      106 GETIMPORT                        R14 K5 [require]
      108 GETTABLEKS                       R15 R0 K9 ["Parent"]
      110 GETTABLEKS                       R15 R15 K24 ["SignalsReact"]
      112 CALL                             R14 1 1
      113 GETIMPORT                        R15 K5 [require]
      115 GETTABLEKS                       R16 R0 K9 ["Parent"]
      117 GETTABLEKS                       R16 R16 K25 ["StateMachineGraphing"]
      119 CALL                             R15 1 1
      120 GETIMPORT                        R16 K5 [require]
      122 GETTABLEKS                       R17 R0 K6 ["Components"]
      124 GETTABLEKS                       R17 R17 K7 ["NodeView"]
      126 GETTABLEKS                       R17 R17 K26 ["StateMachine"]
      128 GETTABLEKS                       R17 R17 K27 ["StateMachineView"]
      130 CALL                             R16 1 1
      131 GETIMPORT                        R17 K5 [require]
      133 GETTABLEKS                       R18 R0 K28 ["Flags"]
      135 GETTABLEKS                       R18 R18 K29 ["getFFlagAnimGraphUI_ClipVersionSelection"]
      137 CALL                             R17 1 1
      138 GETIMPORT                        R18 K5 [require]
      140 GETTABLEKS                       R19 R0 K28 ["Flags"]
      142 GETTABLEKS                       R19 R19 K30 ["getFFlagAnimGraphUI_PoseStateMachineNode"]
      144 CALL                             R18 1 1
      145 GETIMPORT                        R19 K5 [require]
      147 GETTABLEKS                       R20 R0 K28 ["Flags"]
      149 GETTABLEKS                       R20 R20 K31 ["getFFlagAnimGraphUI_RestoreViewOnBack"]
      151 CALL                             R19 1 1
      152 GETIMPORT                        R20 K5 [require]
      154 GETTABLEKS                       R21 R0 K6 ["Components"]
      156 GETTABLEKS                       R21 R21 K7 ["NodeView"]
      158 GETTABLEKS                       R21 R21 K32 ["useUpdateClipsToLatestOnOpen"]
      160 CALL                             R20 1 1
      161 GETTABLEKS                       R21 R15 K33 ["NavContext"]
      163 DUPCLOSURE                       R22 K34 [PROTO_0]
      164 CAPTURE                          VAL R11
      165 CAPTURE                          VAL R10
      166 CAPTURE                          VAL R1
      167 DUPCLOSURE                       R23 K35 [PROTO_5]
      168 CAPTURE                          VAL R10
      169 CAPTURE                          VAL R6
      170 CAPTURE                          VAL R13
      171 CAPTURE                          VAL R21
      172 CAPTURE                          VAL R17
      173 CAPTURE                          VAL R20
      174 CAPTURE                          VAL R14
      175 CAPTURE                          VAL R19
      176 CAPTURE                          VAL R12
      177 CAPTURE                          VAL R18
      178 CAPTURE                          VAL R2
      179 CAPTURE                          VAL R16
      180 CAPTURE                          VAL R5
      181 CAPTURE                          VAL R22
      182 CAPTURE                          VAL R7
      183 CAPTURE                          VAL R8
      184 CAPTURE                          VAL R9
      185 CAPTURE                          VAL R3
      186 CAPTURE                          VAL R4
      187 DUPCLOSURE                       R24 K36 [PROTO_6]
      188 CAPTURE                          VAL R10
      189 CAPTURE                          VAL R23
      190 CAPTURE                          VAL R18
      191 CAPTURE                          VAL R21
      192 RETURN                           R24 1
