PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetBadgeUploadUrl"]
        3 CALL                             R0 1 1
        4 JUMPIFNOT                        R0 ; [+14]
        5 FASTCALL1                        STRING_LEN R0 ; [+3]
        6 MOVE                             R2 R0
        7 GETIMPORT                        R1 K3 [string.len]
        9 CALL                             R1 1 1
       10 LOADN                            R2 0
       11 JUMPIFNOTLT                      R2 R1 ; [+7]
       13 GETUPVAL                         R1 1
       14 MOVE                             R3 R0
       15 NAMECALL                         R1 R1 K4 ["OpenBrowserWindow"]
       17 CALL                             R1 2 0
       18 RETURN                           R0 0
       19 GETIMPORT                        R1 K6 [error]
       21 LOADK                            R2 K7 ["Failed to open Badge Creation page"]
       22 CALL                             R1 1 0
       23 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOTEQ                      R0 R2 ; [+7]
        4 GETUPVAL                         R2 1
        5 MOVE                             R4 R1
        6 NAMECALL                         R2 R2 K0 ["CopyToClipboard"]
        8 CALL                             R2 2 0
        9 RETURN                           R0 0
       10 GETUPVAL                         R2 2
       11 CALL                             R2 0 1
       12 JUMPIFNOTEQ                      R0 R2 ; [+26]
       14 GETUPVAL                         R2 1
       15 MOVE                             R4 R1
       16 NAMECALL                         R2 R2 K1 ["GetBadgeConfigureUrl"]
       18 CALL                             R2 2 1
       19 JUMPIFNOT                        R2 ; [+14]
       20 FASTCALL1                        STRING_LEN R2 ; [+3]
       21 MOVE                             R4 R2
       22 GETIMPORT                        R3 K4 [string.len]
       24 CALL                             R3 1 1
       25 LOADN                            R4 0
       26 JUMPIFNOTLT                      R4 R3 ; [+7]
       28 GETUPVAL                         R3 3
       29 MOVE                             R5 R2
       30 NAMECALL                         R3 R3 K5 ["OpenBrowserWindow"]
       32 CALL                             R3 2 0
       33 RETURN                           R0 0
       34 GETIMPORT                        R3 K7 [error]
       36 LOADK                            R4 K8 ["Failed to open Badge Configuration page"]
       37 CALL                             R3 1 0
       38 RETURN                           R0 0
       39 LOADB                            R3 0
       40 FASTCALL1                        ASSERT R3 ; [+2]
       41 GETIMPORT                        R2 K10 [assert]
       43 CALL                             R2 1 0
       44 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+2]
        3 LOADNIL                          R1
        4 RETURN                           R1 1
        5 GETTABLEKS                       R1 R0 K0 ["props"]
        7 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        9 GETTABLEKS                       R3 R1 K2 ["Localization"]
       11 GETTABLEKS                       R4 R1 K3 ["BadgeList"]
       13 GETTABLEKS                       R5 R1 K4 ["OnLoadMoreBadges"]
       15 GETTABLEKS                       R6 R1 K5 ["RefreshBadges"]
       17 GETTABLEKS                       R7 R1 K6 ["LayoutOrder"]
       19 LOADK                            R10 K7 ["General"]
       20 LOADK                            R11 K8 ["ButtonCreate"]
       21 NAMECALL                         R8 R3 K9 ["getText"]
       23 CALL                             R8 3 1
       24 GETUPVAL                         R9 1
       25 MOVE                             R11 R8
       26 GETTABLEKS                       R12 R2 K10 ["fontStyle"]
       28 GETTABLEKS                       R12 R12 K11 ["Normal"]
       30 GETTABLEKS                       R12 R12 K12 ["TextSize"]
       32 GETTABLEKS                       R13 R2 K10 ["fontStyle"]
       34 GETTABLEKS                       R13 R13 K11 ["Normal"]
       36 GETTABLEKS                       R13 R13 K13 ["Font"]
       38 GETIMPORT                        R14 K16 [Vector2.new]
       40 LOADK                            R15 K17 [Infinity]
       41 LOADK                            R16 K17 [Infinity]
       42 CALL                             R14 2 -1
       43 NAMECALL                         R9 R9 K18 ["GetTextSize"]
       45 CALL                             R9 -1 1
       46 NEWTABLE                         R10 0 3
       48 LOADK                            R13 K19 ["Monetization"]
       49 LOADK                            R14 K20 ["BadgeImage"]
       50 NAMECALL                         R11 R3 K9 ["getText"]
       52 CALL                             R11 3 1
       53 LOADK                            R14 K19 ["Monetization"]
       54 LOADK                            R15 K21 ["BadgeName"]
       55 NAMECALL                         R12 R3 K9 ["getText"]
       57 CALL                             R12 3 1
       58 LOADK                            R15 K19 ["Monetization"]
       59 LOADK                            R16 K22 ["BadgeDescription"]
       60 NAMECALL                         R13 R3 K9 ["getText"]
       62 CALL                             R13 3 -1
       63 SETLIST                          R10 R11 -1 [1]
       65 LOADK                            R13 K19 ["Monetization"]
       66 LOADK                            R14 K23 ["NoBadges"]
       67 NAMECALL                         R11 R3 K9 ["getText"]
       69 CALL                             R11 3 1
       70 GETUPVAL                         R12 2
       71 GETTABLEKS                       R12 R12 K24 ["createElement"]
       73 GETUPVAL                         R13 3
       74 DUPTABLE                         R14 K30 [{["axis"], ["minimumSize"], ["contentPadding"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
       75 GETUPVAL                         R15 3
       76 GETTABLEKS                       R15 R15 K31 ["Axis"]
       78 GETTABLEKS                       R15 R15 K32 ["Vertical"]
       80 SETTABLEKS                       R15 R14 K25 ["axis"]
       82 GETIMPORT                        R15 K35 [UDim2.fromScale]
       84 LOADN                            R16 1
       85 LOADN                            R17 0
       86 CALL                             R15 2 1
       87 SETTABLEKS                       R15 R14 K26 ["minimumSize"]
       89 GETIMPORT                        R15 K37 [UDim.new]
       91 LOADN                            R16 0
       92 GETTABLEKS                       R17 R2 K38 ["badges"]
       94 GETTABLEKS                       R17 R17 K39 ["headerPadding"]
       96 CALL                             R15 2 1
       97 SETTABLEKS                       R15 R14 K27 ["contentPadding"]
       99 SETTABLEKS                       R7 R14 K6 ["LayoutOrder"]
      101 DUPTABLE                         R15 K42 [{"BadgesTitle", "BadgesTable"}]
      102 GETUPVAL                         R16 2
      103 GETTABLEKS                       R16 R16 K24 ["createElement"]
      105 GETUPVAL                         R17 4
      106 DUPTABLE                         R18 K44 [{["LayoutOrder"] = 1, ["Title"]}]
      107 LOADK                            R21 K19 ["Monetization"]
      108 LOADK                            R22 K45 ["Badges"]
      109 NAMECALL                         R19 R3 K9 ["getText"]
      111 CALL                             R19 3 1
      112 SETTABLEKS                       R19 R18 K43 ["Title"]
      114 DUPTABLE                         R19 K49 [{"Padding", "Layout", "CreateButton"}]
      115 GETUPVAL                         R20 2
      116 GETTABLEKS                       R20 R20 K24 ["createElement"]
      118 LOADK                            R21 K50 ["UIPadding"]
      119 DUPTABLE                         R22 K52 [{"PaddingRight"}]
      120 GETIMPORT                        R23 K37 [UDim.new]
      122 LOADN                            R24 0
      123 GETTABLEKS                       R25 R2 K38 ["badges"]
      125 GETTABLEKS                       R25 R25 K53 ["titlePadding"]
      127 CALL                             R23 2 1
      128 SETTABLEKS                       R23 R22 K51 ["PaddingRight"]
      130 CALL                             R20 2 1
      131 SETTABLEKS                       R20 R19 K46 ["Padding"]
      133 GETUPVAL                         R20 2
      134 GETTABLEKS                       R20 R20 K24 ["createElement"]
      136 LOADK                            R21 K54 ["UIListLayout"]
      137 DUPTABLE                         R22 K57 [{"HorizontalAlignment", "VerticalAlignment"}]
      138 GETIMPORT                        R23 K60 [Enum.HorizontalAlignment.Right]
      140 SETTABLEKS                       R23 R22 K55 ["HorizontalAlignment"]
      142 GETIMPORT                        R23 K62 [Enum.VerticalAlignment.Center]
      144 SETTABLEKS                       R23 R22 K56 ["VerticalAlignment"]
      146 CALL                             R20 2 1
      147 SETTABLEKS                       R20 R19 K47 ["Layout"]
      149 GETUPVAL                         R20 2
      150 GETTABLEKS                       R20 R20 K24 ["createElement"]
      152 GETUPVAL                         R21 5
      153 DUPTABLE                         R22 K68 [{["Style"] = "GameSettingsPrimaryButton", ["Text"], ["Size"], ["OnClick"]}]
      154 SETTABLEKS                       R8 R22 K65 ["Text"]
      156 GETIMPORT                        R23 K70 [UDim2.fromOffset]
      158 GETTABLEKS                       R25 R9 K71 ["X"]
      160 GETTABLEKS                       R26 R2 K72 ["createButton"]
      162 GETTABLEKS                       R26 R26 K73 ["PaddingX"]
      164 ADD                              R24 R25 R26
      165 GETTABLEKS                       R26 R9 K74 ["Y"]
      167 GETTABLEKS                       R27 R2 K72 ["createButton"]
      169 GETTABLEKS                       R27 R27 K75 ["PaddingY"]
      171 ADD                              R25 R26 R27
      172 CALL                             R23 2 1
      173 SETTABLEKS                       R23 R22 K66 ["Size"]
      175 DUPCLOSURE                       R23 K76 [PROTO_0]
      176 CAPTURE                          UPVAL U6
      177 CAPTURE                          UPVAL U7
      178 SETTABLEKS                       R23 R22 K67 ["OnClick"]
      180 NEWTABLE                         R23 0 1
      182 GETUPVAL                         R24 2
      183 GETTABLEKS                       R24 R24 K24 ["createElement"]
      185 GETUPVAL                         R25 8
      186 DUPTABLE                         R26 K79 [{["Cursor"] = "PointingHand"}]
      187 CALL                             R24 2 -1
      188 SETLIST                          R23 R24 -1 [1]
      190 CALL                             R20 3 1
      191 SETTABLEKS                       R20 R19 K48 ["CreateButton"]
      193 CALL                             R16 3 1
      194 SETTABLEKS                       R16 R15 K40 ["BadgesTitle"]
      196 GETUPVAL                         R16 2
      197 GETTABLEKS                       R16 R16 K24 ["createElement"]
      199 GETUPVAL                         R17 9
      200 DUPTABLE                         R18 K93 [{["Headers"], ["Data"], ["TableHeight"], ["LayoutOrder"] = 2, ["NextPageFunc"], ["ScrollingFrameNextPageRequestDistance"] = 200, ["EmptyText"], ["ShowTableBackground"] = True, ["MenuItems"], ["OnItemClicked"], ["HeaderButton"]}]
      201 SETTABLEKS                       R10 R18 K80 ["Headers"]
      203 SETTABLEKS                       R4 R18 K81 ["Data"]
      205 GETTABLEKS                       R20 R2 K94 ["table"]
      207 GETTABLEKS                       R20 R20 K95 ["height"]
      209 DIVK                             R19 R20 K83 [2]
      210 SETTABLEKS                       R19 R18 K82 ["TableHeight"]
      212 SETTABLEKS                       R5 R18 K84 ["NextPageFunc"]
      214 SETTABLEKS                       R11 R18 K87 ["EmptyText"]
      216 NEWTABLE                         R19 0 2
      218 DUPTABLE                         R20 K97 [{"Key", "Text"}]
      219 GETUPVAL                         R21 10
      220 CALL                             R21 0 1
      221 SETTABLEKS                       R21 R20 K96 ["Key"]
      223 LOADK                            R23 K7 ["General"]
      224 GETUPVAL                         R24 10
      225 CALL                             R24 0 -1
      226 NAMECALL                         R21 R3 K9 ["getText"]
      228 CALL                             R21 -1 1
      229 SETTABLEKS                       R21 R20 K65 ["Text"]
      231 DUPTABLE                         R21 K97 [{"Key", "Text"}]
      232 GETUPVAL                         R22 11
      233 CALL                             R22 0 1
      234 SETTABLEKS                       R22 R21 K96 ["Key"]
      236 LOADK                            R24 K7 ["General"]
      237 GETUPVAL                         R25 11
      238 CALL                             R25 0 -1
      239 NAMECALL                         R22 R3 K9 ["getText"]
      241 CALL                             R22 -1 1
      242 SETTABLEKS                       R22 R21 K65 ["Text"]
      244 SETLIST                          R19 R20 2 [1]
      246 SETTABLEKS                       R19 R18 K90 ["MenuItems"]
      248 DUPCLOSURE                       R19 K98 [PROTO_1]
      249 CAPTURE                          UPVAL U10
      250 CAPTURE                          UPVAL U6
      251 CAPTURE                          UPVAL U11
      252 CAPTURE                          UPVAL U7
      253 SETTABLEKS                       R19 R18 K91 ["OnItemClicked"]
      255 GETUPVAL                         R19 2
      256 GETTABLEKS                       R19 R19 K24 ["createElement"]
      258 LOADK                            R20 K99 ["ImageButton"]
      259 NEWTABLE                         R21 8 0
      261 LOADN                            R22 1
      262 SETTABLEKS                       R22 R21 K28 ["BackgroundTransparency"]
      264 GETTABLEKS                       R22 R2 K38 ["badges"]
      266 GETTABLEKS                       R22 R22 K100 ["refreshButton"]
      268 GETTABLEKS                       R22 R22 K101 ["icon"]
      270 SETTABLEKS                       R22 R21 K102 ["Image"]
      272 GETIMPORT                        R22 K70 [UDim2.fromOffset]
      274 GETTABLEKS                       R23 R2 K38 ["badges"]
      276 GETTABLEKS                       R23 R23 K100 ["refreshButton"]
      278 GETTABLEKS                       R23 R23 K103 ["size"]
      280 GETTABLEKS                       R24 R2 K38 ["badges"]
      282 GETTABLEKS                       R24 R24 K100 ["refreshButton"]
      284 GETTABLEKS                       R24 R24 K103 ["size"]
      286 CALL                             R22 2 1
      287 SETTABLEKS                       R22 R21 K66 ["Size"]
      289 GETIMPORT                        R22 K104 [UDim2.new]
      291 LOADK                            R23 K105 [0.5]
      292 GETTABLEKS                       R24 R2 K38 ["badges"]
      294 GETTABLEKS                       R24 R24 K100 ["refreshButton"]
      296 GETTABLEKS                       R24 R24 K106 ["offset"]
      298 GETTABLEKS                       R24 R24 K107 ["x"]
      300 LOADK                            R25 K105 [0.5]
      301 LOADN                            R26 0
      302 CALL                             R22 4 1
      303 SETTABLEKS                       R22 R21 K108 ["Position"]
      305 GETIMPORT                        R22 K16 [Vector2.new]
      307 LOADK                            R23 K105 [0.5]
      308 LOADK                            R24 K105 [0.5]
      309 CALL                             R22 2 1
      310 SETTABLEKS                       R22 R21 K109 ["AnchorPoint"]
      312 GETUPVAL                         R22 2
      313 GETTABLEKS                       R22 R22 K110 ["Event"]
      315 GETTABLEKS                       R22 R22 K111 ["Activated"]
      317 SETTABLE                         R6 R21 R22
      318 NEWTABLE                         R22 0 1
      320 GETUPVAL                         R23 2
      321 GETTABLEKS                       R23 R23 K24 ["createElement"]
      323 GETUPVAL                         R24 8
      324 DUPTABLE                         R25 K79 [{["Cursor"] = "PointingHand"}]
      325 CALL                             R23 2 -1
      326 SETLIST                          R22 R23 -1 [1]
      328 CALL                             R19 3 1
      329 SETTABLEKS                       R19 R18 K92 ["HeaderButton"]
      331 CALL                             R16 2 1
      332 SETTABLEKS                       R16 R15 K41 ["BadgesTable"]
      334 CALL                             R12 3 -1
      335 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["FitFrame"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Packages"]
       22 GETTABLEKS                       R3 R3 K7 ["Roact"]
       24 CALL                             R2 1 1
       25 GETTABLEKS                       R3 R2 K8 ["PureComponent"]
       27 GETIMPORT                        R5 K1 [script]
       29 GETTABLEKS                       R5 R5 K9 ["Name"]
       31 NAMECALL                         R3 R3 K10 ["extend"]
       33 CALL                             R3 2 1
       34 GETIMPORT                        R4 K4 [require]
       36 GETTABLEKS                       R5 R0 K5 ["Packages"]
       38 GETTABLEKS                       R5 R5 K11 ["Framework"]
       40 CALL                             R4 1 1
       41 GETTABLEKS                       R5 R4 K12 ["ContextServices"]
       43 GETTABLEKS                       R6 R5 K13 ["withContext"]
       45 GETTABLEKS                       R7 R4 K14 ["UI"]
       47 GETTABLEKS                       R8 R7 K15 ["Button"]
       49 GETTABLEKS                       R9 R7 K16 ["HoverArea"]
       51 GETTABLEKS                       R10 R7 K17 ["TitledFrame"]
       53 GETIMPORT                        R11 K19 [game]
       55 LOADK                            R13 K20 ["TextService"]
       56 NAMECALL                         R11 R11 K21 ["GetService"]
       58 CALL                             R11 2 1
       59 GETIMPORT                        R12 K19 [game]
       61 LOADK                            R14 K22 ["StudioService"]
       62 NAMECALL                         R12 R12 K21 ["GetService"]
       64 CALL                             R12 2 1
       65 GETIMPORT                        R13 K19 [game]
       67 LOADK                            R15 K23 ["GuiService"]
       68 NAMECALL                         R13 R13 K21 ["GetService"]
       70 CALL                             R13 2 1
       71 GETIMPORT                        R14 K4 [require]
       73 GETTABLEKS                       R15 R0 K24 ["Src"]
       75 GETTABLEKS                       R15 R15 K25 ["Components"]
       77 GETTABLEKS                       R15 R15 K26 ["TableWithMenu"]
       79 CALL                             R14 1 1
       80 GETTABLEKS                       R15 R1 K27 ["FitFrameOnAxis"]
       82 GETIMPORT                        R16 K4 [require]
       84 GETTABLEKS                       R17 R0 K24 ["Src"]
       86 GETTABLEKS                       R17 R17 K28 ["Util"]
       88 GETTABLEKS                       R17 R17 K29 ["KeyProvider"]
       90 CALL                             R16 1 1
       91 GETTABLEKS                       R17 R16 K30 ["getCopyIdKeyName"]
       93 GETTABLEKS                       R18 R16 K31 ["getConfigureKeyName"]
       95 GETIMPORT                        R19 K4 [require]
       97 GETTABLEKS                       R20 R0 K24 ["Src"]
       99 GETTABLEKS                       R20 R20 K28 ["Util"]
      101 GETTABLEKS                       R20 R20 K32 ["GameSettingsUtilities"]
      103 CALL                             R19 1 1
      104 GETTABLEKS                       R19 R19 K33 ["shouldAllowBadges"]
      106 DUPCLOSURE                       R20 K34 [PROTO_2]
      107 CAPTURE                          VAL R19
      108 CAPTURE                          VAL R11
      109 CAPTURE                          VAL R2
      110 CAPTURE                          VAL R15
      111 CAPTURE                          VAL R10
      112 CAPTURE                          VAL R8
      113 CAPTURE                          VAL R12
      114 CAPTURE                          VAL R13
      115 CAPTURE                          VAL R9
      116 CAPTURE                          VAL R14
      117 CAPTURE                          VAL R17
      118 CAPTURE                          VAL R18
      119 SETTABLEKS                       R20 R3 K35 ["render"]
      121 MOVE                             R20 R6
      122 DUPTABLE                         R21 K38 [{"Localization", "Stylizer"}]
      123 GETTABLEKS                       R22 R5 K36 ["Localization"]
      125 SETTABLEKS                       R22 R21 K36 ["Localization"]
      127 GETTABLEKS                       R22 R5 K37 ["Stylizer"]
      129 SETTABLEKS                       R22 R21 K37 ["Stylizer"]
      131 CALL                             R20 1 1
      132 MOVE                             R21 R3
      133 CALL                             R20 1 1
      134 MOVE                             R3 R20
      135 RETURN                           R3 1
