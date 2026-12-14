PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["openAutoSetupScreen"]
        2 NAMECALL                         R0 R0 K1 ["report"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["autoSetupState"]
        3 GETTABLEKS                       R0 R0 K1 ["target"]
        5 GETTABLEKS                       R0 R0 K2 ["model"]
        7 NAMECALL                         R1 R0 K3 ["Clone"]
        9 CALL                             R1 1 1
       10 GETTABLEKS                       R2 R1 K4 ["PrimaryPart"]
       12 GETIMPORT                        R3 K7 [CFrame.new]
       14 CALL                             R3 0 1
       15 SETTABLEKS                       R3 R2 K8 ["PivotOffset"]
       17 RETURN                           R1 1

PROTO_2:
        0 NAMECALL                         R1 R0 K0 ["GetBoundingBox"]
        2 CALL                             R1 1 2
        3 DUPTABLE                         R3 K4 [{["cframe"], ["fov"] = 70}]
        4 GETUPVAL                         R5 0
        5 CALL                             R5 0 1
        6 JUMPIFNOT                        R5 ; [+23]
        7 GETUPVAL                         R5 1
        8 JUMPIFNOT                        R5 ; [+21]
        9 GETIMPORT                        R4 K7 [CFrame.lookAt]
       11 GETTABLEKS                       R7 R1 K8 ["Position"]
       13 GETTABLEKS                       R9 R2 K9 ["Magnitude"]
       15 GETTABLEKS                       R10 R1 K10 ["LookVector"]
       17 MUL                              R8 R9 R10
       18 ADD                              R6 R7 R8
       19 GETTABLEKS                       R9 R2 K9 ["Magnitude"]
       21 GETTABLEKS                       R10 R1 K12 ["UpVector"]
       23 MUL                              R8 R9 R10
       24 MULK                             R7 R8 K11 [0.5]
       25 ADD                              R5 R6 R7
       26 GETTABLEKS                       R6 R1 K8 ["Position"]
       28 CALL                             R4 2 1
       29 JUMP                             ; [+1]
       30 LOADNIL                          R4
       31 SETTABLEKS                       R4 R3 K1 ["cframe"]
       33 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["autoSetupState"]
        3 GETTABLEKS                       R0 R0 K1 ["type"]
        5 JUMPIFNOTEQKS                    R0 K2 ["hasSelection"] ; [+3]
        7 LOADB                            R0 1
        8 RETURN                           R0 1
        9 GETUPVAL                         R0 0
       10 GETTABLEKS                       R0 R0 K0 ["autoSetupState"]
       12 GETTABLEKS                       R0 R0 K1 ["type"]
       14 JUMPIFNOTEQKS                    R0 K3 ["error"] ; [+14]
       16 GETUPVAL                         R0 0
       17 GETTABLEKS                       R0 R0 K0 ["autoSetupState"]
       19 GETTABLEKS                       R0 R0 K3 ["error"]
       21 JUMPIFNOTEQKS                    R0 K4 ["ErrorSourceFail"] ; [+3]
       23 LOADB                            R1 1
       24 RETURN                           R1 1
       25 GETUPVAL                         R1 1
       26 MOVE                             R2 R0
       27 CALL                             R1 1 -1
       28 RETURN                           R1 -1
       29 LOADB                            R0 0
       30 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 MUL                              R6 R0 R5
        5 SETTABLEKS                       R6 R4 K0 ["CFrame"]
        7 FORGLOOP                         R1 2 ; [-4]
        9 RETURN                           R0 0

PROTO_5:
        0 GETIMPORT                        R1 K2 [os.clock]
        2 CALL                             R1 0 1
        3 GETUPVAL                         R2 0
        4 SUB                              R0 R1 R2
        5 GETUPVAL                         R4 1
        6 GETTABLEKS                       R4 R4 K4 ["SpinRate"]
        8 MUL                              R3 R0 R4
        9 MULK                             R2 R3 K3 [6.283185307179586]
       10 MODK                             R1 R2 K3 [6.283185307179586]
       11 GETUPVAL                         R3 2
       12 GETIMPORT                        R4 K7 [CFrame.Angles]
       14 LOADN                            R5 0
       15 MOVE                             R6 R1
       16 LOADN                            R7 0
       17 CALL                             R4 3 1
       18 MUL                              R2 R3 R4
       19 GETUPVAL                         R3 3
       20 LOADNIL                          R4
       21 LOADNIL                          R5
       22 FORGPREP                         R3
       23 MUL                              R8 R2 R7
       24 SETTABLEKS                       R8 R6 K5 ["CFrame"]
       26 FORGLOOP                         R3 2 ; [-4]
       28 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 2
        6 LOADNIL                          R2
        7 LOADNIL                          R3
        8 FORGPREP                         R1
        9 MUL                              R6 R0 R5
       10 SETTABLEKS                       R6 R4 K1 ["CFrame"]
       12 FORGLOOP                         R1 2 ; [-4]
       14 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["autoSetupState"]
        3 GETTABLEKS                       R0 R0 K1 ["type"]
        5 JUMPIFEQKS                       R0 K2 ["inAutoSetup"] ; [+2]
        7 RETURN                           R0 0
        8 GETIMPORT                        R0 K5 [os.clock]
       10 CALL                             R0 0 1
       11 GETIMPORT                        R1 K8 [CFrame.new]
       13 GETUPVAL                         R2 1
       14 NAMECALL                         R2 R2 K9 ["GetBoundingBox"]
       16 CALL                             R2 1 1
       17 GETTABLEKS                       R2 R2 K10 ["Position"]
       19 CALL                             R1 1 1
       20 NEWTABLE                         R2 0 0
       22 GETUPVAL                         R3 1
       23 NAMECALL                         R3 R3 K11 ["GetDescendants"]
       25 CALL                             R3 1 3
       26 FORGPREP                         R3
       27 LOADK                            R10 K12 ["BasePart"]
       28 NAMECALL                         R8 R7 K13 ["IsA"]
       30 CALL                             R8 2 1
       31 JUMPIFNOT                        R8 ; [+6]
       32 GETTABLEKS                       R10 R7 K6 ["CFrame"]
       34 NAMECALL                         R8 R1 K14 ["ToObjectSpace"]
       36 CALL                             R8 2 1
       37 SETTABLE                         R8 R2 R7
       38 FORGLOOP                         R3 2 ; [-12]
       40 NEWCLOSURE                       R3 P0
       41 CAPTURE                          VAL R2
       42 GETUPVAL                         R4 2
       43 GETTABLEKS                       R4 R4 K15 ["RenderStepped"]
       45 NEWCLOSURE                       R6 P1
       46 CAPTURE                          VAL R0
       47 CAPTURE                          UPVAL U3
       48 CAPTURE                          VAL R1
       49 CAPTURE                          VAL R2
       50 NAMECALL                         R4 R4 K16 ["Connect"]
       52 CALL                             R4 2 1
       53 NEWCLOSURE                       R5 P2
       54 CAPTURE                          VAL R4
       55 CAPTURE                          VAL R1
       56 CAPTURE                          VAL R2
       57 RETURN                           R5 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+8]
        2 GETUPVAL                         R0 1
        3 GETUPVAL                         R1 2
        4 GETTABLEKS                       R1 R1 K0 ["SplitPane"]
        6 GETTABLEKS                       R1 R1 K1 ["DefaultSizes"]
        8 CALL                             R0 1 0
        9 RETURN                           R0 0
       10 GETUPVAL                         R0 1
       11 GETUPVAL                         R1 2
       12 GETTABLEKS                       R1 R1 K0 ["SplitPane"]
       14 GETTABLEKS                       R1 R1 K2 ["CollapsedSizes"]
       16 CALL                             R0 1 0
       17 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["startAutoSetup"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["options"]
        6 CALL                             R0 1 -1
        7 RETURN                           R0 -1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["cancelAutoSetup"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["disable"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["disable"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_12:
        0 JUMPIFNOTEQKS                    R0 K0 ["yes"] ; [+5]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K1 ["cancelAutoSetup"]
        5 CALL                             R1 0 0
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K2 ["disable"]
        9 CALL                             R1 0 0
       10 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R2 0 0
        3 NAMECALL                         R0 R0 K0 ["Set"]
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_14:
        0 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 LOADK                            R4 K1 ["AutoSetupScreen"]
        6 NAMECALL                         R2 R2 K0 ["use"]
        8 CALL                             R2 2 1
        9 GETUPVAL                         R3 2
       10 NAMECALL                         R3 R3 K0 ["use"]
       12 CALL                             R3 1 1
       13 NAMECALL                         R3 R3 K2 ["get"]
       15 CALL                             R3 1 1
       16 GETUPVAL                         R4 3
       17 NAMECALL                         R4 R4 K0 ["use"]
       19 CALL                             R4 1 1
       20 NAMECALL                         R4 R4 K2 ["get"]
       22 CALL                             R4 1 1
       23 GETUPVAL                         R5 4
       24 GETTABLEKS                       R5 R5 K3 ["useContext"]
       26 GETUPVAL                         R6 5
       27 GETTABLEKS                       R6 R6 K4 ["Context"]
       29 CALL                             R5 1 1
       30 GETTABLEKS                       R8 R0 K5 ["autoSetupState"]
       32 GETTABLEKS                       R8 R8 K6 ["type"]
       34 JUMPIFNOTEQKS                    R8 K7 ["none"] ; [+2]
       36 LOADB                            R7 0 +1
       37 LOADB                            R7 1
       38 GETUPVAL                         R8 6
       39 GETTABLEKS                       R8 R8 K8 ["LUAU_ANALYZE_ERROR"]
       41 FASTCALL2                        ASSERT R7 R8 ; [+3]
       43 GETIMPORT                        R6 K10 [assert]
       45 CALL                             R6 2 0
       46 GETUPVAL                         R6 7
       47 NAMECALL                         R6 R6 K0 ["use"]
       49 CALL                             R6 1 1
       50 GETUPVAL                         R7 4
       51 GETTABLEKS                       R7 R7 K11 ["useEffect"]
       53 NEWCLOSURE                       R8 P0
       54 CAPTURE                          VAL R6
       55 NEWTABLE                         R9 0 0
       57 CALL                             R7 2 0
       58 GETUPVAL                         R7 4
       59 GETTABLEKS                       R7 R7 K12 ["useMemo"]
       61 NEWCLOSURE                       R8 P1
       62 CAPTURE                          VAL R0
       63 NEWTABLE                         R9 0 1
       65 GETTABLEKS                       R10 R0 K5 ["autoSetupState"]
       67 GETTABLEKS                       R10 R10 K13 ["target"]
       69 JUMPIFNOT                        R10 ; [+6]
       70 GETTABLEKS                       R10 R0 K5 ["autoSetupState"]
       72 GETTABLEKS                       R10 R10 K13 ["target"]
       74 GETTABLEKS                       R10 R10 K14 ["model"]
       76 SETLIST                          R9 R10 1 [1]
       78 CALL                             R7 2 1
       79 GETTABLEKS                       R8 R5 K15 ["value"]
       81 GETTABLEKS                       R8 R8 K16 ["alignFrontAngle"]
       83 GETUPVAL                         R9 4
       84 GETTABLEKS                       R9 R9 K17 ["useCallback"]
       86 NEWCLOSURE                       R10 P2
       87 CAPTURE                          UPVAL U8
       88 CAPTURE                          VAL R8
       89 NEWTABLE                         R11 0 1
       91 MOVE                             R12 R8
       92 SETLIST                          R11 R12 1 [1]
       94 CALL                             R9 2 1
       95 GETUPVAL                         R10 4
       96 GETTABLEKS                       R10 R10 K12 ["useMemo"]
       98 NEWCLOSURE                       R11 P3
       99 CAPTURE                          VAL R0
      100 CAPTURE                          UPVAL U9
      101 NEWTABLE                         R12 0 1
      103 GETTABLEKS                       R13 R0 K5 ["autoSetupState"]
      105 SETLIST                          R12 R13 1 [1]
      107 CALL                             R10 2 1
      108 GETUPVAL                         R11 4
      109 GETTABLEKS                       R11 R11 K11 ["useEffect"]
      111 NEWCLOSURE                       R12 P4
      112 CAPTURE                          VAL R0
      113 CAPTURE                          VAL R7
      114 CAPTURE                          UPVAL U10
      115 CAPTURE                          VAL R2
      116 NEWTABLE                         R13 0 2
      118 GETTABLEKS                       R14 R0 K5 ["autoSetupState"]
      120 GETTABLEKS                       R14 R14 K6 ["type"]
      122 MOVE                             R15 R7
      123 SETLIST                          R13 R14 2 [1]
      125 CALL                             R11 2 0
      126 GETUPVAL                         R11 11
      127 LOADB                            R12 0
      128 CALL                             R11 1 1
      129 GETUPVAL                         R12 12
      130 GETTABLEKS                       R12 R12 K18 ["new"]
      132 CALL                             R12 0 1
      133 GETUPVAL                         R13 4
      134 GETTABLEKS                       R13 R13 K19 ["useState"]
      136 GETTABLEKS                       R14 R2 K20 ["SplitPane"]
      138 GETTABLEKS                       R14 R14 K21 ["DefaultSizes"]
      140 CALL                             R13 1 2
      141 GETTABLEN                        R16 R13 2
      142 GETTABLEKS                       R16 R16 K22 ["Scale"]
      144 GETTABLEKS                       R17 R2 K20 ["SplitPane"]
      146 GETTABLEKS                       R17 R17 K23 ["CollapsedTolerance"]
      148 JUMPIFLT                         R16 R17 ; [+2]
      150 LOADB                            R15 0 +1
      151 LOADB                            R15 1
      152 GETUPVAL                         R16 4
      153 GETTABLEKS                       R16 R16 K17 ["useCallback"]
      155 NEWCLOSURE                       R17 P5
      156 CAPTURE                          VAL R15
      157 CAPTURE                          VAL R14
      158 CAPTURE                          VAL R2
      159 NEWTABLE                         R18 0 2
      161 MOVE                             R19 R15
      162 MOVE                             R20 R14
      163 SETLIST                          R18 R19 2 [1]
      165 CALL                             R16 2 1
      166 GETUPVAL                         R17 4
      167 GETTABLEKS                       R17 R17 K17 ["useCallback"]
      169 NEWCLOSURE                       R18 P6
      170 CAPTURE                          VAL R0
      171 CAPTURE                          VAL R5
      172 NEWTABLE                         R19 0 1
      174 GETTABLEKS                       R20 R5 K24 ["options"]
      176 SETLIST                          R19 R20 1 [1]
      178 CALL                             R17 2 1
      179 LOADNIL                          R18
      180 GETUPVAL                         R19 13
      181 CALL                             R19 0 1
      182 JUMPIFNOT                        R19 ; [+122]
      183 GETTABLEKS                       R19 R11 K25 ["enabled"]
      185 JUMPIFNOT                        R19 ; [+191]
      186 GETUPVAL                         R19 14
      187 GETTABLEKS                       R19 R19 K26 ["join"]
      189 NAMECALL                         R20 R4 K27 ["GetUri"]
      191 CALL                             R20 1 1
      192 DUPTABLE                         R21 K32 [{["Category"] = "Widget", ["ItemId"] = "Dialog/AutoSetupCancel"}]
      193 CALL                             R19 2 1
      194 GETUPVAL                         R20 4
      195 GETTABLEKS                       R20 R20 K33 ["createElement"]
      197 GETUPVAL                         R21 15
      198 DUPTABLE                         R22 K46 [{["uri"], ["type"] = "Default", ["title"] = , ["windowTitle"], ["modal"] = True, ["width"] = 340, ["primaryAction"], ["secondaryAction"], ["escapeAction"]}]
      199 SETTABLEKS                       R19 R22 K34 ["uri"]
      201 LOADK                            R25 K47 ["AvatarScreen"]
      202 LOADK                            R26 K48 ["CancelPromptTitle"]
      203 NAMECALL                         R23 R1 K49 ["getText"]
      205 CALL                             R23 3 1
      206 SETTABLEKS                       R23 R22 K38 ["windowTitle"]
      208 DUPTABLE                         R23 K52 [{"uri", "text", "onActivated"}]
      209 GETUPVAL                         R24 14
      210 GETTABLEKS                       R24 R24 K53 ["child"]
      212 MOVE                             R25 R19
      213 LOADK                            R26 K54 ["yes"]
      214 CALL                             R24 2 1
      215 SETTABLEKS                       R24 R23 K34 ["uri"]
      217 LOADK                            R26 K47 ["AvatarScreen"]
      218 LOADK                            R27 K55 ["CancelPromptYes"]
      219 NAMECALL                         R24 R1 K49 ["getText"]
      221 CALL                             R24 3 1
      222 SETTABLEKS                       R24 R23 K50 ["text"]
      224 NEWCLOSURE                       R24 P7
      225 CAPTURE                          VAL R0
      226 CAPTURE                          VAL R11
      227 SETTABLEKS                       R24 R23 K51 ["onActivated"]
      229 SETTABLEKS                       R23 R22 K43 ["primaryAction"]
      231 DUPTABLE                         R23 K52 [{"uri", "text", "onActivated"}]
      232 GETUPVAL                         R24 14
      233 GETTABLEKS                       R24 R24 K53 ["child"]
      235 MOVE                             R25 R19
      236 LOADK                            R26 K56 ["no"]
      237 CALL                             R24 2 1
      238 SETTABLEKS                       R24 R23 K34 ["uri"]
      240 LOADK                            R26 K47 ["AvatarScreen"]
      241 LOADK                            R27 K57 ["CancelPromptNo"]
      242 NAMECALL                         R24 R1 K49 ["getText"]
      244 CALL                             R24 3 1
      245 SETTABLEKS                       R24 R23 K50 ["text"]
      247 NEWCLOSURE                       R24 P8
      248 CAPTURE                          VAL R11
      249 SETTABLEKS                       R24 R23 K51 ["onActivated"]
      251 SETTABLEKS                       R23 R22 K44 ["secondaryAction"]
      253 DUPTABLE                         R23 K59 [{"uri", "onClose"}]
      254 GETUPVAL                         R24 14
      255 GETTABLEKS                       R24 R24 K53 ["child"]
      257 MOVE                             R25 R19
      258 LOADK                            R26 K60 ["Escape"]
      259 CALL                             R24 2 1
      260 SETTABLEKS                       R24 R23 K34 ["uri"]
      262 GETTABLEKS                       R24 R11 K61 ["disable"]
      264 SETTABLEKS                       R24 R23 K58 ["onClose"]
      266 SETTABLEKS                       R23 R22 K45 ["escapeAction"]
      268 DUPTABLE                         R23 K63 [{"Contents"}]
      269 GETUPVAL                         R24 4
      270 GETTABLEKS                       R24 R24 K33 ["createElement"]
      272 LOADK                            R25 K64 ["Frame"]
      273 DUPTABLE                         R26 K68 [{["BackgroundTransparency"] = 1, ["Size"]}]
      274 GETIMPORT                        R27 K70 [UDim2.new]
      276 LOADN                            R28 1
      277 LOADN                            R29 0
      278 LOADN                            R30 0
      279 LOADN                            R31 50
      280 CALL                             R27 4 1
      281 SETTABLEKS                       R27 R26 K67 ["Size"]
      283 DUPTABLE                         R27 K72 [{"Text"}]
      284 GETUPVAL                         R28 4
      285 GETTABLEKS                       R28 R28 K33 ["createElement"]
      287 GETUPVAL                         R29 16
      288 DUPTABLE                         R30 K74 [{["Text"], ["TextWrapped"] = True}]
      289 LOADK                            R33 K47 ["AvatarScreen"]
      290 LOADK                            R34 K75 ["CancelPromptConfirmText"]
      291 NAMECALL                         R31 R1 K49 ["getText"]
      293 CALL                             R31 3 1
      294 SETTABLEKS                       R31 R30 K71 ["Text"]
      296 CALL                             R28 2 1
      297 SETTABLEKS                       R28 R27 K71 ["Text"]
      299 CALL                             R24 3 1
      300 SETTABLEKS                       R24 R23 K62 ["Contents"]
      302 CALL                             R20 3 1
      303 MOVE                             R18 R20
      304 JUMP                             ; [+72]
      305 GETUPVAL                         R19 4
      306 GETTABLEKS                       R19 R19 K33 ["createElement"]
      308 GETUPVAL                         R20 17
      309 DUPTABLE                         R21 K87 [{["Style"] = "AcceptCancel", ["Enabled"], ["Modal"] = True, ["Resizable"] = False, ["Title"], ["MinContentSize"], ["Buttons"], ["OnButtonPressed"], ["OnClose"]}]
      310 GETTABLEKS                       R22 R11 K25 ["enabled"]
      312 SETTABLEKS                       R22 R21 K78 ["Enabled"]
      314 LOADK                            R24 K47 ["AvatarScreen"]
      315 LOADK                            R25 K48 ["CancelPromptTitle"]
      316 NAMECALL                         R22 R1 K49 ["getText"]
      318 CALL                             R22 3 1
      319 SETTABLEKS                       R22 R21 K82 ["Title"]
      321 GETIMPORT                        R22 K89 [Vector2.new]
      323 LOADN                            R23 300
      324 LOADN                            R24 50
      325 CALL                             R22 2 1
      326 SETTABLEKS                       R22 R21 K83 ["MinContentSize"]
      328 NEWTABLE                         R22 0 2
      330 DUPTABLE                         R23 K91 [{["Key"] = "yes", ["Text"]}]
      331 LOADK                            R26 K47 ["AvatarScreen"]
      332 LOADK                            R27 K55 ["CancelPromptYes"]
      333 NAMECALL                         R24 R1 K49 ["getText"]
      335 CALL                             R24 3 1
      336 SETTABLEKS                       R24 R23 K71 ["Text"]
      338 DUPTABLE                         R24 K92 [{["Key"] = "no", ["Text"]}]
      339 LOADK                            R27 K47 ["AvatarScreen"]
      340 LOADK                            R28 K57 ["CancelPromptNo"]
      341 NAMECALL                         R25 R1 K49 ["getText"]
      343 CALL                             R25 3 1
      344 SETTABLEKS                       R25 R24 K71 ["Text"]
      346 SETLIST                          R22 R23 2 [1]
      348 SETTABLEKS                       R22 R21 K84 ["Buttons"]
      350 NEWCLOSURE                       R22 P9
      351 CAPTURE                          VAL R0
      352 CAPTURE                          VAL R11
      353 SETTABLEKS                       R22 R21 K85 ["OnButtonPressed"]
      355 GETTABLEKS                       R22 R11 K61 ["disable"]
      357 SETTABLEKS                       R22 R21 K86 ["OnClose"]
      359 DUPTABLE                         R22 K72 [{"Text"}]
      360 GETUPVAL                         R23 4
      361 GETTABLEKS                       R23 R23 K33 ["createElement"]
      363 GETUPVAL                         R24 16
      364 DUPTABLE                         R25 K74 [{["Text"], ["TextWrapped"] = True}]
      365 LOADK                            R28 K47 ["AvatarScreen"]
      366 LOADK                            R29 K75 ["CancelPromptConfirmText"]
      367 NAMECALL                         R26 R1 K49 ["getText"]
      369 CALL                             R26 3 1
      370 SETTABLEKS                       R26 R25 K71 ["Text"]
      372 CALL                             R23 2 1
      373 SETTABLEKS                       R23 R22 K71 ["Text"]
      375 CALL                             R19 3 1
      376 MOVE                             R18 R19
      377 GETUPVAL                         R19 4
      378 GETTABLEKS                       R19 R19 K33 ["createElement"]
      380 GETUPVAL                         R20 18
      381 NEWTABLE                         R21 0 0
      383 DUPTABLE                         R22 K98 [{"StageSelect", "Contents", "CancelDialog", "ErrorAlert", "GenerationCard", "Controls"}]
      384 MOVE                             R23 R10
      385 JUMPIFNOT                        R23 ; [+17]
      386 GETUPVAL                         R23 4
      387 GETTABLEKS                       R23 R23 K33 ["createElement"]
      389 GETUPVAL                         R24 19
      390 DUPTABLE                         R25 K101 [{["type"] = "autosetup", ["model"], ["onBack"]}]
      391 SETTABLEKS                       R7 R25 K14 ["model"]
      393 GETUPVAL                         R27 20
      394 CALL                             R27 0 1
      395 JUMPIFNOT                        R27 ; [+3]
      396 NEWCLOSURE                       R26 P10
      397 CAPTURE                          VAL R3
      398 JUMP                             ; [+1]
      399 LOADNIL                          R26
      400 SETTABLEKS                       R26 R25 K100 ["onBack"]
      402 CALL                             R23 2 1
      403 SETTABLEKS                       R23 R22 K93 ["StageSelect"]
      405 GETUPVAL                         R23 4
      406 GETTABLEKS                       R23 R23 K33 ["createElement"]
      408 GETUPVAL                         R24 18
      409 DUPTABLE                         R25 K104 [{"AnchorPoint", "Position", "Size"}]
      410 GETIMPORT                        R26 K89 [Vector2.new]
      412 LOADN                            R27 1
      413 LOADN                            R28 0
      414 CALL                             R26 2 1
      415 SETTABLEKS                       R26 R25 K102 ["AnchorPoint"]
      417 GETIMPORT                        R26 K106 [UDim2.fromScale]
      419 LOADN                            R27 1
      420 LOADN                            R28 0
      421 CALL                             R26 2 1
      422 SETTABLEKS                       R26 R25 K103 ["Position"]
      424 JUMPIFNOT                        R10 ; [+12]
      425 GETIMPORT                        R26 K70 [UDim2.new]
      427 LOADN                            R27 1
      428 LOADN                            R28 -65
      429 LOADN                            R29 1
      430 GETTABLEKS                       R31 R2 K97 ["Controls"]
      432 GETTABLEKS                       R31 R31 K107 ["PaneHeight"]
      434 MINUS                            R30 R31
      435 CALL                             R26 4 1
      436 JUMP                             ; [+5]
      437 GETIMPORT                        R26 K106 [UDim2.fromScale]
      439 LOADN                            R27 1
      440 LOADN                            R28 1
      441 CALL                             R26 2 1
      442 SETTABLEKS                       R26 R25 K67 ["Size"]
      444 DUPTABLE                         R26 K109 [{"SplitView"}]
      445 GETUPVAL                         R27 4
      446 GETTABLEKS                       R27 R27 K33 ["createElement"]
      448 GETUPVAL                         R28 21
      449 DUPTABLE                         R29 K118 [{["AutomaticSize"], ["MinSizes"], ["Layout"], ["Sizes"], ["OnSizesChange"], ["ClampSize"] = True, ["UseScale"] = True, ["HideBars"] = True}]
      450 GETIMPORT                        R30 K121 [Enum.AutomaticSize.X]
      452 SETTABLEKS                       R30 R29 K110 ["AutomaticSize"]
      454 GETTABLEKS                       R30 R2 K20 ["SplitPane"]
      456 GETTABLEKS                       R30 R30 K122 ["MinimumSizes"]
      458 SETTABLEKS                       R30 R29 K111 ["MinSizes"]
      460 GETIMPORT                        R30 K125 [Enum.FillDirection.Vertical]
      462 SETTABLEKS                       R30 R29 K112 ["Layout"]
      464 JUMPIFNOT                        R10 ; [+2]
      465 MOVE                             R30 R13
      466 JUMP                             ; [+4]
      467 GETTABLEKS                       R30 R2 K20 ["SplitPane"]
      469 GETTABLEKS                       R30 R30 K126 ["HiddenSizes"]
      471 SETTABLEKS                       R30 R29 K113 ["Sizes"]
      473 JUMPIFNOT                        R10 ; [+2]
      474 MOVE                             R30 R14
      475 JUMP                             ; [+1]
      476 DUPCLOSURE                       R30 K127 [PROTO_14]
      477 SETTABLEKS                       R30 R29 K114 ["OnSizesChange"]
      479 NEWTABLE                         R30 0 2
      481 GETUPVAL                         R31 4
      482 GETTABLEKS                       R31 R31 K33 ["createElement"]
      484 GETUPVAL                         R32 18
      485 NEWTABLE                         R33 0 0
      487 DUPTABLE                         R34 K131 [{"Background", "ModelPreview", "ToggleBar"}]
      488 GETUPVAL                         R35 4
      489 GETTABLEKS                       R35 R35 K33 ["createElement"]
      491 GETUPVAL                         R36 22
      492 CALL                             R35 1 1
      493 SETTABLEKS                       R35 R34 K128 ["Background"]
      495 GETUPVAL                         R35 4
      496 GETTABLEKS                       R35 R35 K33 ["createElement"]
      498 GETUPVAL                         R36 18
      499 DUPTABLE                         R37 K134 [{["Size"], ["ZIndex"], ["LayoutOrder"] = 1}]
      500 JUMPIFNOT                        R10 ; [+10]
      501 GETIMPORT                        R38 K70 [UDim2.new]
      503 LOADN                            R39 1
      504 LOADN                            R40 0
      505 LOADN                            R41 1
      506 GETTABLEKS                       R43 R2 K135 ["ToggleBarHeight"]
      508 MINUS                            R42 R43
      509 CALL                             R38 4 1
      510 JUMP                             ; [+5]
      511 GETIMPORT                        R38 K106 [UDim2.fromScale]
      513 LOADN                            R39 1
      514 LOADN                            R40 1
      515 CALL                             R38 2 1
      516 SETTABLEKS                       R38 R37 K67 ["Size"]
      518 NAMECALL                         R38 R12 K136 ["getNextOrder"]
      520 CALL                             R38 1 1
      521 SETTABLEKS                       R38 R37 K132 ["ZIndex"]
      523 GETUPVAL                         R38 4
      524 GETTABLEKS                       R38 R38 K33 ["createElement"]
      526 GETUPVAL                         R39 23
      527 DUPTABLE                         R40 K142 [{["Model"], ["GetCameraModifications"], ["ShowResetCameraButton"] = True, ["ShowAxisIndicator"], ["ShowFrontIndicator"]}]
      528 SETTABLEKS                       R7 R40 K137 ["Model"]
      530 SETTABLEKS                       R9 R40 K138 ["GetCameraModifications"]
      532 GETUPVAL                         R42 8
      533 CALL                             R42 0 1
      534 JUMPIF                           R42 ; [+8]
      535 GETTABLEKS                       R42 R0 K5 ["autoSetupState"]
      537 GETTABLEKS                       R42 R42 K6 ["type"]
      539 JUMPIFEQKS                       R42 K143 ["inAutoSetup"] ; [+3]
      541 MOVE                             R41 R8
      542 JUMP                             ; [+1]
      543 LOADNIL                          R41
      544 SETTABLEKS                       R41 R40 K140 ["ShowAxisIndicator"]
      546 GETUPVAL                         R42 8
      547 CALL                             R42 0 1
      548 JUMPIFNOT                        R42 ; [+8]
      549 GETTABLEKS                       R42 R0 K5 ["autoSetupState"]
      551 GETTABLEKS                       R42 R42 K6 ["type"]
      553 JUMPIFEQKS                       R42 K143 ["inAutoSetup"] ; [+3]
      555 MOVE                             R41 R8
      556 JUMP                             ; [+1]
      557 LOADNIL                          R41
      558 SETTABLEKS                       R41 R40 K141 ["ShowFrontIndicator"]
      560 CALL                             R38 2 -1
      561 CALL                             R35 -1 1
      562 SETTABLEKS                       R35 R34 K129 ["ModelPreview"]
      564 MOVE                             R35 R10
      565 JUMPIFNOT                        R35 ; [+20]
      566 GETUPVAL                         R35 4
      567 GETTABLEKS                       R35 R35 K33 ["createElement"]
      569 GETUPVAL                         R36 24
      570 DUPTABLE                         R37 K149 [{["LayoutOrder"] = 2, ["Toggle"], ["isTableHidden"], ["Height"], ["ButtonColor"]}]
      571 SETTABLEKS                       R16 R37 K145 ["Toggle"]
      573 SETTABLEKS                       R15 R37 K146 ["isTableHidden"]
      575 GETTABLEKS                       R38 R2 K135 ["ToggleBarHeight"]
      577 SETTABLEKS                       R38 R37 K147 ["Height"]
      579 GETTABLEKS                       R38 R2 K97 ["Controls"]
      581 GETTABLEKS                       R38 R38 K148 ["ButtonColor"]
      583 SETTABLEKS                       R38 R37 K148 ["ButtonColor"]
      585 CALL                             R35 2 1
      586 SETTABLEKS                       R35 R34 K130 ["ToggleBar"]
      588 CALL                             R31 3 1
      589 GETUPVAL                         R32 4
      590 GETTABLEKS                       R32 R32 K33 ["createElement"]
      592 GETUPVAL                         R33 18
      593 DUPTABLE                         R34 K153 [{["AutomaticSize"], ["Layout"], ["Padding"], ["Size"], ["Spacing"] = 8}]
      594 GETIMPORT                        R35 K155 [Enum.AutomaticSize.XY]
      596 SETTABLEKS                       R35 R34 K110 ["AutomaticSize"]
      598 GETIMPORT                        R35 K125 [Enum.FillDirection.Vertical]
      600 SETTABLEKS                       R35 R34 K112 ["Layout"]
      602 GETTABLEKS                       R35 R2 K156 ["TablePadding"]
      604 SETTABLEKS                       R35 R34 K150 ["Padding"]
      606 GETIMPORT                        R35 K106 [UDim2.fromScale]
      608 LOADN                            R36 0
      609 LOADN                            R37 0
      610 CALL                             R35 2 1
      611 SETTABLEKS                       R35 R34 K67 ["Size"]
      613 DUPTABLE                         R35 K159 [{"SetupType", "Table"}]
      614 GETUPVAL                         R36 4
      615 GETTABLEKS                       R36 R36 K33 ["createElement"]
      617 GETUPVAL                         R37 18
      618 DUPTABLE                         R38 K161 [{["LayoutOrder"] = 1, ["Layout"], ["HorizontalAlignment"], ["Size"], ["AutomaticSize"]}]
      619 GETIMPORT                        R39 K163 [Enum.FillDirection.Horizontal]
      621 SETTABLEKS                       R39 R38 K112 ["Layout"]
      623 GETIMPORT                        R39 K165 [Enum.HorizontalAlignment.Left]
      625 SETTABLEKS                       R39 R38 K160 ["HorizontalAlignment"]
      627 GETIMPORT                        R39 K106 [UDim2.fromScale]
      629 LOADN                            R40 1
      630 LOADN                            R41 0
      631 CALL                             R39 2 1
      632 SETTABLEKS                       R39 R38 K67 ["Size"]
      634 GETIMPORT                        R39 K167 [Enum.AutomaticSize.Y]
      636 SETTABLEKS                       R39 R38 K110 ["AutomaticSize"]
      638 DUPTABLE                         R39 K171 [{"Label", "Platform", "Development"}]
      639 GETUPVAL                         R40 4
      640 GETTABLEKS                       R40 R40 K33 ["createElement"]
      642 GETUPVAL                         R41 18
      643 DUPTABLE                         R42 K173 [{["LayoutOrder"] = 0, ["AutomaticSize"], ["Padding"]}]
      644 GETIMPORT                        R43 K155 [Enum.AutomaticSize.XY]
      646 SETTABLEKS                       R43 R42 K110 ["AutomaticSize"]
      648 DUPTABLE                         R43 K176 [{["Left"] = 20, ["Right"] = 20}]
      649 SETTABLEKS                       R43 R42 K150 ["Padding"]
      651 DUPTABLE                         R43 K178 [{"TextLabel"}]
      652 GETUPVAL                         R44 4
      653 GETTABLEKS                       R44 R44 K33 ["createElement"]
      655 GETUPVAL                         R45 16
      656 DUPTABLE                         R46 K180 [{["Text"] = "Preset"}]
      657 CALL                             R44 2 1
      658 SETTABLEKS                       R44 R43 K177 ["TextLabel"]
      660 CALL                             R40 3 1
      661 SETTABLEKS                       R40 R39 K168 ["Label"]
      663 GETUPVAL                         R40 4
      664 GETTABLEKS                       R40 R40 K33 ["createElement"]
      666 GETUPVAL                         R41 25
      667 DUPTABLE                         R42 K185 [{["LayoutOrder"] = 1, ["title"] = "Platform Avatar", ["text"] = "Create marketplace compatible assets for avatars across Roblox", ["side"], ["align"]}]
      668 GETUPVAL                         R43 26
      669 GETTABLEKS                       R43 R43 K186 ["Enums"]
      671 GETTABLEKS                       R43 R43 K187 ["PopoverSide"]
      673 GETTABLEKS                       R43 R43 K188 ["Bottom"]
      675 SETTABLEKS                       R43 R42 K183 ["side"]
      677 GETUPVAL                         R43 26
      678 GETTABLEKS                       R43 R43 K186 ["Enums"]
      680 GETTABLEKS                       R43 R43 K189 ["PopoverAlign"]
      682 GETTABLEKS                       R43 R43 K190 ["Start"]
      684 SETTABLEKS                       R43 R42 K184 ["align"]
      686 GETUPVAL                         R43 4
      687 GETTABLEKS                       R43 R43 K33 ["createElement"]
      689 GETUPVAL                         R44 27
      690 DUPTABLE                         R45 K193 [{["Key"] = 1, ["OnClick"], ["Selected"], ["Text"] = "Platform Avatar"}]
      691 GETTABLEKS                       R46 R5 K194 ["set"]
      693 GETTABLEKS                       R46 R46 K195 ["setupType"]
      695 SETTABLEKS                       R46 R45 K191 ["OnClick"]
      697 GETTABLEKS                       R47 R5 K15 ["value"]
      699 GETTABLEKS                       R47 R47 K195 ["setupType"]
      701 JUMPIFEQKN                       R47 K66 [1] ; [+2]
      703 LOADB                            R46 0 +1
      704 LOADB                            R46 1
      705 SETTABLEKS                       R46 R45 K192 ["Selected"]
      707 CALL                             R43 2 -1
      708 CALL                             R40 -1 1
      709 SETTABLEKS                       R40 R39 K169 ["Platform"]
      711 GETUPVAL                         R40 4
      712 GETTABLEKS                       R40 R40 K33 ["createElement"]
      714 GETUPVAL                         R41 25
      715 DUPTABLE                         R42 K198 [{["LayoutOrder"] = 2, ["title"] = "Development Avatar", ["text"] = "Create development assets for use within your experience", ["side"], ["align"]}]
      716 GETUPVAL                         R43 26
      717 GETTABLEKS                       R43 R43 K186 ["Enums"]
      719 GETTABLEKS                       R43 R43 K187 ["PopoverSide"]
      721 GETTABLEKS                       R43 R43 K188 ["Bottom"]
      723 SETTABLEKS                       R43 R42 K183 ["side"]
      725 GETUPVAL                         R43 26
      726 GETTABLEKS                       R43 R43 K186 ["Enums"]
      728 GETTABLEKS                       R43 R43 K189 ["PopoverAlign"]
      730 GETTABLEKS                       R43 R43 K190 ["Start"]
      732 SETTABLEKS                       R43 R42 K184 ["align"]
      734 GETUPVAL                         R43 4
      735 GETTABLEKS                       R43 R43 K33 ["createElement"]
      737 GETUPVAL                         R44 27
      738 DUPTABLE                         R45 K199 [{["Key"] = 2, ["OnClick"], ["Selected"], ["Text"] = "Development Avatar"}]
      739 GETTABLEKS                       R46 R5 K194 ["set"]
      741 GETTABLEKS                       R46 R46 K195 ["setupType"]
      743 SETTABLEKS                       R46 R45 K191 ["OnClick"]
      745 GETTABLEKS                       R47 R5 K15 ["value"]
      747 GETTABLEKS                       R47 R47 K195 ["setupType"]
      749 JUMPIFEQKN                       R47 K144 [2] ; [+2]
      751 LOADB                            R46 0 +1
      752 LOADB                            R46 1
      753 SETTABLEKS                       R46 R45 K192 ["Selected"]
      755 CALL                             R43 2 -1
      756 CALL                             R40 -1 1
      757 SETTABLEKS                       R40 R39 K170 ["Development"]
      759 CALL                             R36 3 1
      760 SETTABLEKS                       R36 R35 K157 ["SetupType"]
      762 MOVE                             R36 R10
      763 JUMPIFNOT                        R36 ; [+12]
      764 GETUPVAL                         R36 4
      765 GETTABLEKS                       R36 R36 K33 ["createElement"]
      767 GETUPVAL                         R37 28
      768 DUPTABLE                         R38 K200 [{"target"}]
      769 GETTABLEKS                       R39 R0 K5 ["autoSetupState"]
      771 GETTABLEKS                       R39 R39 K13 ["target"]
      773 SETTABLEKS                       R39 R38 K13 ["target"]
      775 CALL                             R36 2 1
      776 SETTABLEKS                       R36 R35 K158 ["Table"]
      778 CALL                             R32 3 -1
      779 SETLIST                          R30 R31 -1 [1]
      781 CALL                             R27 3 1
      782 SETTABLEKS                       R27 R26 K108 ["SplitView"]
      784 CALL                             R23 3 1
      785 SETTABLEKS                       R23 R22 K62 ["Contents"]
      787 SETTABLEKS                       R18 R22 K94 ["CancelDialog"]
      789 GETUPVAL                         R23 4
      790 GETTABLEKS                       R23 R23 K33 ["createElement"]
      792 GETUPVAL                         R24 18
      793 DUPTABLE                         R25 K202 [{["AutomaticSize"], ["Size"], ["ZIndex"] = 4}]
      794 GETIMPORT                        R26 K167 [Enum.AutomaticSize.Y]
      796 SETTABLEKS                       R26 R25 K110 ["AutomaticSize"]
      798 GETIMPORT                        R26 K106 [UDim2.fromScale]
      800 LOADN                            R27 1
      801 LOADN                            R28 0
      802 CALL                             R26 2 1
      803 SETTABLEKS                       R26 R25 K67 ["Size"]
      805 DUPTABLE                         R26 K204 [{"Padding", "Alert"}]
      806 GETUPVAL                         R27 4
      807 GETTABLEKS                       R27 R27 K33 ["createElement"]
      809 LOADK                            R28 K205 ["UIPadding"]
      810 DUPTABLE                         R29 K209 [{"PaddingLeft", "PaddingRight", "PaddingTop"}]
      811 GETTABLEKS                       R30 R2 K210 ["AlertPaddingHorizontal"]
      813 SETTABLEKS                       R30 R29 K206 ["PaddingLeft"]
      815 GETTABLEKS                       R30 R2 K210 ["AlertPaddingHorizontal"]
      817 SETTABLEKS                       R30 R29 K207 ["PaddingRight"]
      819 GETTABLEKS                       R30 R2 K211 ["AlertPaddingVertical"]
      821 SETTABLEKS                       R30 R29 K208 ["PaddingTop"]
      823 CALL                             R27 2 1
      824 SETTABLEKS                       R27 R26 K150 ["Padding"]
      826 GETUPVAL                         R27 4
      827 GETTABLEKS                       R27 R27 K33 ["createElement"]
      829 GETUPVAL                         R28 29
      830 DUPTABLE                         R29 K214 [{"autoSetupState", "clearError", "cancelDialogOpen"}]
      831 GETTABLEKS                       R30 R0 K5 ["autoSetupState"]
      833 SETTABLEKS                       R30 R29 K5 ["autoSetupState"]
      835 GETTABLEKS                       R30 R0 K212 ["clearError"]
      837 SETTABLEKS                       R30 R29 K212 ["clearError"]
      839 SETTABLEKS                       R11 R29 K213 ["cancelDialogOpen"]
      841 CALL                             R27 2 1
      842 SETTABLEKS                       R27 R26 K203 ["Alert"]
      844 CALL                             R23 3 1
      845 SETTABLEKS                       R23 R22 K95 ["ErrorAlert"]
      847 GETTABLEKS                       R24 R0 K5 ["autoSetupState"]
      849 GETTABLEKS                       R24 R24 K6 ["type"]
      851 JUMPIFNOTEQKS                    R24 K143 ["inAutoSetup"] ; [+14]
      853 GETUPVAL                         R23 4
      854 GETTABLEKS                       R23 R23 K33 ["createElement"]
      856 GETUPVAL                         R24 30
      857 DUPTABLE                         R25 K215 [{"autoSetupState", "cancelDialogOpen"}]
      858 GETTABLEKS                       R26 R0 K5 ["autoSetupState"]
      860 SETTABLEKS                       R26 R25 K5 ["autoSetupState"]
      862 SETTABLEKS                       R11 R25 K213 ["cancelDialogOpen"]
      864 CALL                             R23 2 1
      865 JUMP                             ; [+1]
      866 LOADNIL                          R23
      867 SETTABLEKS                       R23 R22 K96 ["GenerationCard"]
      869 GETTABLEKS                       R24 R0 K5 ["autoSetupState"]
      871 GETTABLEKS                       R24 R24 K6 ["type"]
      873 JUMPIFEQKS                       R24 K143 ["inAutoSetup"] ; [+21]
      875 GETUPVAL                         R23 4
      876 GETTABLEKS                       R23 R23 K33 ["createElement"]
      878 GETUPVAL                         R24 31
      879 DUPTABLE                         R25 K218 [{"stateType", "startAutoSetup", "ZIndex"}]
      880 GETTABLEKS                       R26 R0 K5 ["autoSetupState"]
      882 GETTABLEKS                       R26 R26 K6 ["type"]
      884 SETTABLEKS                       R26 R25 K216 ["stateType"]
      886 SETTABLEKS                       R17 R25 K217 ["startAutoSetup"]
      888 NAMECALL                         R26 R12 K136 ["getNextOrder"]
      890 CALL                             R26 1 1
      891 SETTABLEKS                       R26 R25 K132 ["ZIndex"]
      893 CALL                             R23 2 1
      894 JUMP                             ; [+47]
      895 MOVE                             R23 R10
      896 JUMPIFNOT                        R23 ; [+45]
      897 GETUPVAL                         R23 4
      898 GETTABLEKS                       R23 R23 K33 ["createElement"]
      900 GETUPVAL                         R24 18
      901 DUPTABLE                         R25 K219 [{"AnchorPoint", "AutomaticSize", "Position"}]
      902 GETIMPORT                        R26 K89 [Vector2.new]
      904 LOADN                            R27 1
      905 LOADN                            R28 1
      906 CALL                             R26 2 1
      907 SETTABLEKS                       R26 R25 K102 ["AnchorPoint"]
      909 GETIMPORT                        R26 K155 [Enum.AutomaticSize.XY]
      911 SETTABLEKS                       R26 R25 K110 ["AutomaticSize"]
      913 GETTABLEKS                       R26 R2 K97 ["Controls"]
      915 GETTABLEKS                       R26 R26 K103 ["Position"]
      917 SETTABLEKS                       R26 R25 K103 ["Position"]
      919 DUPTABLE                         R26 K220 [{"Start"}]
      920 GETUPVAL                         R27 4
      921 GETTABLEKS                       R27 R27 K33 ["createElement"]
      923 GETUPVAL                         R28 32
      924 DUPTABLE                         R29 K222 [{["AutomaticSize"], ["OnClick"], ["Style"] = "PrimaryBrand", ["Text"]}]
      925 GETIMPORT                        R30 K155 [Enum.AutomaticSize.XY]
      927 SETTABLEKS                       R30 R29 K110 ["AutomaticSize"]
      929 SETTABLEKS                       R17 R29 K191 ["OnClick"]
      931 LOADK                            R32 K47 ["AvatarScreen"]
      932 LOADK                            R33 K223 ["StartAutoSetup"]
      933 NAMECALL                         R30 R1 K49 ["getText"]
      935 CALL                             R30 3 1
      936 SETTABLEKS                       R30 R29 K71 ["Text"]
      938 CALL                             R27 2 1
      939 SETTABLEKS                       R27 R26 K190 ["Start"]
      941 CALL                             R23 3 1
      942 SETTABLEKS                       R23 R22 K97 ["Controls"]
      944 CALL                             R19 3 -1
      945 RETURN                           R19 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["RunService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AvatarCompatibilityPreviewer"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Foundation"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["Framework"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K10 ["Packages"]
       31 GETTABLEKS                       R5 R5 K13 ["React"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R1 K10 ["Packages"]
       38 GETTABLEKS                       R6 R6 K14 ["StudioFoundation"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K9 [require]
       43 GETTABLEKS                       R7 R1 K15 ["Src"]
       45 GETTABLEKS                       R7 R7 K16 ["Components"]
       47 GETTABLEKS                       R7 R7 K17 ["Screens"]
       49 GETTABLEKS                       R7 R7 K18 ["AutoSetupScreen"]
       51 GETTABLEKS                       R7 R7 K19 ["AutoSetupAlert"]
       53 CALL                             R6 1 1
       54 GETIMPORT                        R7 K9 [require]
       56 GETTABLEKS                       R8 R1 K15 ["Src"]
       58 GETTABLEKS                       R8 R8 K16 ["Components"]
       60 GETTABLEKS                       R8 R8 K20 ["AutoSetupOptionsContext"]
       62 CALL                             R7 1 1
       63 GETIMPORT                        R8 K9 [require]
       65 GETTABLEKS                       R9 R1 K15 ["Src"]
       67 GETTABLEKS                       R9 R9 K16 ["Components"]
       69 GETTABLEKS                       R9 R9 K21 ["Background"]
       71 CALL                             R8 1 1
       72 GETIMPORT                        R9 K9 [require]
       74 GETTABLEKS                       R10 R1 K15 ["Src"]
       76 GETTABLEKS                       R10 R10 K16 ["Components"]
       78 GETTABLEKS                       R10 R10 K17 ["Screens"]
       80 GETTABLEKS                       R10 R10 K18 ["AutoSetupScreen"]
       82 GETTABLEKS                       R10 R10 K22 ["ControlsBar"]
       84 CALL                             R9 1 1
       85 GETIMPORT                        R10 K9 [require]
       87 GETTABLEKS                       R11 R1 K15 ["Src"]
       89 GETTABLEKS                       R11 R11 K16 ["Components"]
       91 GETTABLEKS                       R11 R11 K17 ["Screens"]
       93 GETTABLEKS                       R11 R11 K18 ["AutoSetupScreen"]
       95 GETTABLEKS                       R11 R11 K23 ["GenerationCard"]
       97 CALL                             R10 1 1
       98 GETIMPORT                        R11 K9 [require]
      100 GETTABLEKS                       R12 R1 K15 ["Src"]
      102 GETTABLEKS                       R12 R12 K16 ["Components"]
      104 GETTABLEKS                       R12 R12 K24 ["ModelPreview"]
      106 CALL                             R11 1 1
      107 GETIMPORT                        R12 K9 [require]
      109 GETTABLEKS                       R13 R1 K15 ["Src"]
      111 GETTABLEKS                       R13 R13 K16 ["Components"]
      113 GETTABLEKS                       R13 R13 K17 ["Screens"]
      115 GETTABLEKS                       R13 R13 K18 ["AutoSetupScreen"]
      117 GETTABLEKS                       R13 R13 K25 ["SortClothingTable"]
      119 CALL                             R12 1 1
      120 GETIMPORT                        R13 K9 [require]
      122 GETTABLEKS                       R14 R1 K15 ["Src"]
      124 GETTABLEKS                       R14 R14 K16 ["Components"]
      126 GETTABLEKS                       R14 R14 K26 ["StageSelector"]
      128 CALL                             R13 1 1
      129 GETIMPORT                        R14 K9 [require]
      131 GETTABLEKS                       R15 R1 K15 ["Src"]
      133 GETTABLEKS                       R15 R15 K16 ["Components"]
      135 GETTABLEKS                       R15 R15 K17 ["Screens"]
      137 GETTABLEKS                       R15 R15 K18 ["AutoSetupScreen"]
      139 GETTABLEKS                       R15 R15 K27 ["ToggleBar"]
      141 CALL                             R14 1 1
      142 GETIMPORT                        R15 K9 [require]
      144 GETTABLEKS                       R16 R1 K15 ["Src"]
      146 GETTABLEKS                       R16 R16 K28 ["Util"]
      148 GETTABLEKS                       R16 R16 K29 ["Constants"]
      150 CALL                             R15 1 1
      151 GETIMPORT                        R16 K9 [require]
      153 GETTABLEKS                       R17 R1 K15 ["Src"]
      155 GETTABLEKS                       R17 R17 K30 ["Resources"]
      157 GETTABLEKS                       R17 R17 K31 ["Theme"]
      159 CALL                             R16 1 1
      160 GETIMPORT                        R17 K9 [require]
      162 GETTABLEKS                       R18 R1 K15 ["Src"]
      164 GETTABLEKS                       R18 R18 K32 ["Types"]
      166 CALL                             R17 1 1
      167 GETIMPORT                        R18 K9 [require]
      169 GETTABLEKS                       R19 R1 K15 ["Src"]
      171 GETTABLEKS                       R19 R19 K28 ["Util"]
      173 GETTABLEKS                       R19 R19 K33 ["SelectionWrapper"]
      175 CALL                             R18 1 1
      176 GETIMPORT                        R19 K9 [require]
      178 GETTABLEKS                       R20 R1 K15 ["Src"]
      180 GETTABLEKS                       R20 R20 K28 ["Util"]
      182 GETTABLEKS                       R20 R20 K34 ["exhaustiveMatch"]
      184 CALL                             R19 1 1
      185 GETIMPORT                        R20 K9 [require]
      187 GETTABLEKS                       R21 R1 K15 ["Src"]
      189 GETTABLEKS                       R21 R21 K35 ["Hooks"]
      191 GETTABLEKS                       R21 R21 K36 ["useToggleState"]
      193 CALL                             R20 1 1
      194 GETTABLEKS                       R21 R3 K37 ["UI"]
      196 GETTABLEKS                       R22 R21 K38 ["IconButton"]
      198 GETTABLEKS                       R23 R21 K39 ["Pane"]
      200 GETTABLEKS                       R24 R21 K40 ["RadioButton"]
      202 GETTABLEKS                       R25 R21 K41 ["SplitPane"]
      204 GETTABLEKS                       R26 R21 K42 ["StyledDialog"]
      206 GETTABLEKS                       R27 R21 K43 ["TextLabel"]
      208 GETTABLEKS                       R28 R2 K44 ["Tooltip"]
      210 GETTABLEKS                       R29 R5 K16 ["Components"]
      212 GETTABLEKS                       R29 R29 K45 ["Dialog"]
      214 GETTABLEKS                       R30 R5 K28 ["Util"]
      216 GETTABLEKS                       R30 R30 K46 ["StudioUri"]
      218 GETTABLEKS                       R31 R3 K28 ["Util"]
      220 GETTABLEKS                       R31 R31 K47 ["LayoutOrderIterator"]
      222 GETTABLEKS                       R32 R3 K48 ["ContextServices"]
      224 GETTABLEKS                       R32 R32 K49 ["Analytics"]
      226 GETTABLEKS                       R33 R3 K48 ["ContextServices"]
      228 GETTABLEKS                       R33 R33 K50 ["Localization"]
      230 GETTABLEKS                       R34 R3 K48 ["ContextServices"]
      232 GETTABLEKS                       R34 R34 K51 ["Plugin"]
      234 GETTABLEKS                       R35 R3 K48 ["ContextServices"]
      236 GETTABLEKS                       R35 R35 K52 ["Stylizer"]
      238 GETIMPORT                        R36 K9 [require]
      240 GETTABLEKS                       R37 R1 K15 ["Src"]
      242 GETTABLEKS                       R37 R37 K53 ["Flags"]
      244 GETTABLEKS                       R37 R37 K54 ["getFFlagAvatarPreviewerAvatarScreenBack"]
      246 CALL                             R36 1 1
      247 GETIMPORT                        R37 K9 [require]
      249 GETTABLEKS                       R38 R1 K15 ["Src"]
      251 GETTABLEKS                       R38 R38 K53 ["Flags"]
      253 GETTABLEKS                       R38 R38 K55 ["getFFlagAvatarPreviewerPedestalFrontIndicator"]
      255 CALL                             R37 1 1
      256 GETIMPORT                        R38 K9 [require]
      258 GETTABLEKS                       R39 R1 K15 ["Src"]
      260 GETTABLEKS                       R39 R39 K53 ["Flags"]
      262 GETTABLEKS                       R39 R39 K56 ["getFFlagAvatarCompatibilityPreviewerMigrateStyledDialog"]
      264 CALL                             R38 1 1
      265 DUPCLOSURE                       R39 K57 [PROTO_15]
      266 CAPTURE                          VAL R33
      267 CAPTURE                          VAL R35
      268 CAPTURE                          VAL R18
      269 CAPTURE                          VAL R34
      270 CAPTURE                          VAL R4
      271 CAPTURE                          VAL R7
      272 CAPTURE                          VAL R15
      273 CAPTURE                          VAL R32
      274 CAPTURE                          VAL R37
      275 CAPTURE                          VAL R19
      276 CAPTURE                          VAL R0
      277 CAPTURE                          VAL R20
      278 CAPTURE                          VAL R31
      279 CAPTURE                          VAL R38
      280 CAPTURE                          VAL R30
      281 CAPTURE                          VAL R29
      282 CAPTURE                          VAL R27
      283 CAPTURE                          VAL R26
      284 CAPTURE                          VAL R23
      285 CAPTURE                          VAL R13
      286 CAPTURE                          VAL R36
      287 CAPTURE                          VAL R25
      288 CAPTURE                          VAL R8
      289 CAPTURE                          VAL R11
      290 CAPTURE                          VAL R14
      291 CAPTURE                          VAL R28
      292 CAPTURE                          VAL R2
      293 CAPTURE                          VAL R24
      294 CAPTURE                          VAL R12
      295 CAPTURE                          VAL R6
      296 CAPTURE                          VAL R10
      297 CAPTURE                          VAL R9
      298 CAPTURE                          VAL R22
      299 RETURN                           R39 1
