PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Pause"]
        3 JUMPIFNOTEQ                      R0 R1 ; [+10]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["OnPause"]
        8 JUMPIFNOT                        R1 ; [+5]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K1 ["OnPause"]
       12 CALL                             R1 0 0
       13 RETURN                           R0 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K2 ["Resume"]
       17 JUMPIFNOTEQ                      R0 R1 ; [+10]
       19 GETUPVAL                         R1 1
       20 GETTABLEKS                       R1 R1 K3 ["OnResume"]
       22 JUMPIFNOT                        R1 ; [+5]
       23 GETUPVAL                         R1 1
       24 GETTABLEKS                       R1 R1 K3 ["OnResume"]
       26 CALL                             R1 0 0
       27 RETURN                           R0 0
       28 GETUPVAL                         R1 0
       29 GETTABLEKS                       R1 R1 K4 ["Cancel"]
       31 JUMPIFNOTEQ                      R0 R1 ; [+9]
       33 GETUPVAL                         R1 1
       34 GETTABLEKS                       R1 R1 K5 ["OnCancel"]
       36 JUMPIFNOT                        R1 ; [+4]
       37 GETUPVAL                         R1 1
       38 GETTABLEKS                       R1 R1 K5 ["OnCancel"]
       40 CALL                             R1 0 0
       41 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Key"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Pause"]
        6 JUMPIFNOTEQ                      R0 R1 ; [+10]
        8 GETUPVAL                         R1 2
        9 GETTABLEKS                       R1 R1 K2 ["OnPause"]
       11 JUMPIFNOT                        R1 ; [+5]
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R1 R1 K2 ["OnPause"]
       15 CALL                             R1 0 0
       16 RETURN                           R0 0
       17 GETUPVAL                         R1 1
       18 GETTABLEKS                       R1 R1 K3 ["Resume"]
       20 JUMPIFNOTEQ                      R0 R1 ; [+10]
       22 GETUPVAL                         R1 2
       23 GETTABLEKS                       R1 R1 K4 ["OnResume"]
       25 JUMPIFNOT                        R1 ; [+5]
       26 GETUPVAL                         R1 2
       27 GETTABLEKS                       R1 R1 K4 ["OnResume"]
       29 CALL                             R1 0 0
       30 RETURN                           R0 0
       31 GETUPVAL                         R1 1
       32 GETTABLEKS                       R1 R1 K5 ["Cancel"]
       34 JUMPIFNOTEQ                      R0 R1 ; [+9]
       36 GETUPVAL                         R1 2
       37 GETTABLEKS                       R1 R1 K6 ["OnCancel"]
       39 JUMPIFNOT                        R1 ; [+4]
       40 GETUPVAL                         R1 2
       41 GETTABLEKS                       R1 R1 K6 ["OnCancel"]
       43 CALL                             R1 0 0
       44 RETURN                           R0 0

PROTO_2:
        0 DUPTABLE                         R1 K3 [{"uri", "text", "onActivated"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K4 ["child"]
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R5 R0 K5 ["Key"]
        7 FASTCALL1                        TOSTRING R5 ; [+2]
        8 GETIMPORT                        R4 K7 [tostring]
       10 CALL                             R4 1 1
       11 CALL                             R2 2 1
       12 SETTABLEKS                       R2 R1 K0 ["uri"]
       14 GETTABLEKS                       R2 R0 K8 ["Text"]
       16 SETTABLEKS                       R2 R1 K1 ["text"]
       18 NEWCLOSURE                       R2 P0
       19 CAPTURE                          VAL R0
       20 CAPTURE                          UPVAL U2
       21 CAPTURE                          UPVAL U3
       22 SETTABLEKS                       R2 R1 K2 ["onActivated"]
       24 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["ProgressDialog"]
        2 NAMECALL                         R1 R1 K1 ["use"]
        4 CALL                             R1 2 1
        5 GETUPVAL                         R2 1
        6 NAMECALL                         R2 R2 K1 ["use"]
        8 CALL                             R2 1 1
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K2 ["new"]
       12 CALL                             R3 0 1
       13 NEWTABLE                         R4 0 0
       15 GETTABLEKS                       R5 R0 K3 ["OnPause"]
       17 JUMPIFNOT                        R5 ; [+49]
       18 GETTABLEKS                       R5 R0 K4 ["OnResume"]
       20 JUMPIFNOT                        R5 ; [+46]
       21 GETTABLEKS                       R5 R0 K5 ["Paused"]
       23 JUMPIFNOT                        R5 ; [+22]
       24 DUPTABLE                         R7 K8 [{"Key", "Text"}]
       25 GETUPVAL                         R8 3
       26 GETTABLEKS                       R8 R8 K9 ["Resume"]
       28 SETTABLEKS                       R8 R7 K6 ["Key"]
       30 LOADK                            R10 K10 ["Dialog"]
       31 GETUPVAL                         R11 3
       32 GETTABLEKS                       R11 R11 K9 ["Resume"]
       34 NAMECALL                         R8 R2 K11 ["getText"]
       36 CALL                             R8 3 1
       37 SETTABLEKS                       R8 R7 K7 ["Text"]
       39 FASTCALL2                        TABLE_INSERT R4 R7 ; [+4]
       41 MOVE                             R6 R4
       42 GETIMPORT                        R5 K14 [table.insert]
       44 CALL                             R5 2 0
       45 JUMP                             ; [+21]
       46 DUPTABLE                         R7 K8 [{"Key", "Text"}]
       47 GETUPVAL                         R8 3
       48 GETTABLEKS                       R8 R8 K15 ["Pause"]
       50 SETTABLEKS                       R8 R7 K6 ["Key"]
       52 LOADK                            R10 K10 ["Dialog"]
       53 GETUPVAL                         R11 3
       54 GETTABLEKS                       R11 R11 K15 ["Pause"]
       56 NAMECALL                         R8 R2 K11 ["getText"]
       58 CALL                             R8 3 1
       59 SETTABLEKS                       R8 R7 K7 ["Text"]
       61 FASTCALL2                        TABLE_INSERT R4 R7 ; [+4]
       63 MOVE                             R6 R4
       64 GETIMPORT                        R5 K14 [table.insert]
       66 CALL                             R5 2 0
       67 GETTABLEKS                       R5 R0 K16 ["OnCancel"]
       69 JUMPIFNOT                        R5 ; [+21]
       70 DUPTABLE                         R7 K8 [{"Key", "Text"}]
       71 GETUPVAL                         R8 3
       72 GETTABLEKS                       R8 R8 K17 ["Cancel"]
       74 SETTABLEKS                       R8 R7 K6 ["Key"]
       76 LOADK                            R10 K10 ["Dialog"]
       77 GETUPVAL                         R11 3
       78 GETTABLEKS                       R11 R11 K17 ["Cancel"]
       80 NAMECALL                         R8 R2 K11 ["getText"]
       82 CALL                             R8 3 1
       83 SETTABLEKS                       R8 R7 K7 ["Text"]
       85 FASTCALL2                        TABLE_INSERT R4 R7 ; [+4]
       87 MOVE                             R6 R4
       88 GETIMPORT                        R5 K14 [table.insert]
       90 CALL                             R5 2 0
       91 NEWCLOSURE                       R5 P0
       92 CAPTURE                          UPVAL U3
       93 CAPTURE                          VAL R0
       94 GETUPVAL                         R6 4
       95 GETTABLEKS                       R6 R6 K18 ["createElement"]
       97 GETUPVAL                         R7 5
       98 DUPTABLE                         R8 K23 [{"Layout", "Padding", "Size", "Spacing"}]
       99 GETIMPORT                        R9 K27 [Enum.FillDirection.Vertical]
      101 SETTABLEKS                       R9 R8 K19 ["Layout"]
      103 GETTABLEKS                       R9 R1 K20 ["Padding"]
      105 SETTABLEKS                       R9 R8 K20 ["Padding"]
      107 GETIMPORT                        R9 K30 [UDim2.fromScale]
      109 LOADN                            R10 1
      110 LOADN                            R11 1
      111 CALL                             R9 2 1
      112 SETTABLEKS                       R9 R8 K21 ["Size"]
      114 GETTABLEKS                       R9 R1 K22 ["Spacing"]
      116 SETTABLEKS                       R9 R8 K22 ["Spacing"]
      118 DUPTABLE                         R9 K34 [{"Description", "Progress", "Time"}]
      119 GETUPVAL                         R10 4
      120 GETTABLEKS                       R10 R10 K18 ["createElement"]
      122 GETUPVAL                         R11 6
      123 DUPTABLE                         R12 K36 [{"LayoutOrder", "Size", "Text"}]
      124 NAMECALL                         R13 R3 K37 ["getNextOrder"]
      126 CALL                             R13 1 1
      127 SETTABLEKS                       R13 R12 K35 ["LayoutOrder"]
      129 GETIMPORT                        R13 K38 [UDim2.new]
      131 LOADN                            R14 1
      132 LOADN                            R15 0
      133 LOADN                            R16 0
      134 GETTABLEKS                       R17 R1 K39 ["DescriptionHeight"]
      136 CALL                             R13 4 1
      137 SETTABLEKS                       R13 R12 K21 ["Size"]
      139 GETTABLEKS                       R13 R0 K31 ["Description"]
      141 SETTABLEKS                       R13 R12 K7 ["Text"]
      143 CALL                             R10 2 1
      144 SETTABLEKS                       R10 R9 K31 ["Description"]
      146 GETUPVAL                         R10 4
      147 GETTABLEKS                       R10 R10 K18 ["createElement"]
      149 GETUPVAL                         R11 7
      150 DUPTABLE                         R12 K40 [{"LayoutOrder", "Progress", "Size"}]
      151 NAMECALL                         R13 R3 K37 ["getNextOrder"]
      153 CALL                             R13 1 1
      154 SETTABLEKS                       R13 R12 K35 ["LayoutOrder"]
      156 GETTABLEKS                       R13 R0 K32 ["Progress"]
      158 SETTABLEKS                       R13 R12 K32 ["Progress"]
      160 GETIMPORT                        R13 K38 [UDim2.new]
      162 LOADN                            R14 1
      163 LOADN                            R15 0
      164 LOADN                            R16 0
      165 GETTABLEKS                       R17 R1 K41 ["ProgressHeight"]
      167 CALL                             R13 4 1
      168 SETTABLEKS                       R13 R12 K21 ["Size"]
      170 CALL                             R10 2 1
      171 SETTABLEKS                       R10 R9 K32 ["Progress"]
      173 GETTABLEKS                       R11 R0 K42 ["TimeRemaining"]
      175 JUMPIFNOT                        R11 ; [+37]
      176 GETUPVAL                         R10 4
      177 GETTABLEKS                       R10 R10 K18 ["createElement"]
      179 GETUPVAL                         R11 6
      180 DUPTABLE                         R12 K36 [{"LayoutOrder", "Size", "Text"}]
      181 NAMECALL                         R13 R3 K37 ["getNextOrder"]
      183 CALL                             R13 1 1
      184 SETTABLEKS                       R13 R12 K35 ["LayoutOrder"]
      186 GETIMPORT                        R13 K38 [UDim2.new]
      188 LOADN                            R14 1
      189 LOADN                            R15 0
      190 LOADN                            R16 0
      191 GETTABLEKS                       R17 R1 K39 ["DescriptionHeight"]
      193 CALL                             R13 4 1
      194 SETTABLEKS                       R13 R12 K21 ["Size"]
      196 LOADK                            R15 K10 ["Dialog"]
      197 LOADK                            R16 K42 ["TimeRemaining"]
      198 DUPTABLE                         R17 K43 [{"Time"}]
      199 GETUPVAL                         R18 8
      200 GETTABLEKS                       R19 R0 K42 ["TimeRemaining"]
      202 MOVE                             R20 R2
      203 CALL                             R18 2 1
      204 SETTABLEKS                       R18 R17 K33 ["Time"]
      206 NAMECALL                         R13 R2 K11 ["getText"]
      208 CALL                             R13 4 1
      209 SETTABLEKS                       R13 R12 K7 ["Text"]
      211 CALL                             R10 2 1
      212 JUMP                             ; [+1]
      213 LOADNIL                          R10
      214 SETTABLEKS                       R10 R9 K33 ["Time"]
      216 CALL                             R6 3 1
      217 GETUPVAL                         R7 9
      218 CALL                             R7 0 1
      219 JUMPIFNOT                        R7 ; [+82]
      220 GETTABLEKS                       R7 R0 K44 ["Enabled"]
      222 JUMPIF                           R7 ; [+2]
      223 LOADNIL                          R7
      224 RETURN                           R7 1
      225 NEWCLOSURE                       R7 P1
      226 CAPTURE                          UPVAL U10
      227 CAPTURE                          UPVAL U11
      228 CAPTURE                          UPVAL U3
      229 CAPTURE                          VAL R0
      230 GETUPVAL                         R8 4
      231 GETTABLEKS                       R8 R8 K18 ["createElement"]
      233 GETUPVAL                         R9 12
      234 DUPTABLE                         R10 K57 [{["uri"], ["type"] = "Default", ["title"] = , ["windowTitle"], ["modal"] = False, ["width"], ["primaryAction"], ["secondaryAction"], ["escapeAction"]}]
      235 GETUPVAL                         R11 11
      236 SETTABLEKS                       R11 R10 K45 ["uri"]
      238 GETTABLEKS                       R11 R0 K58 ["Title"]
      240 SETTABLEKS                       R11 R10 K50 ["windowTitle"]
      242 GETTABLEKS                       R13 R1 K61 ["MinContentSize"]
      244 GETTABLEKS                       R13 R13 K62 ["X"]
      246 ADDK                             R12 R13 K60 [32]
      247 ADDK                             R11 R12 K59 [8]
      248 SETTABLEKS                       R11 R10 K53 ["width"]
      250 GETTABLEN                        R12 R4 1
      251 JUMPIFNOT                        R12 ; [+4]
      252 MOVE                             R11 R7
      253 GETTABLEN                        R12 R4 1
      254 CALL                             R11 1 1
      255 JUMP                             ; [+1]
      256 LOADNIL                          R11
      257 SETTABLEKS                       R11 R10 K54 ["primaryAction"]
      259 GETTABLEN                        R12 R4 2
      260 JUMPIFNOT                        R12 ; [+4]
      261 MOVE                             R11 R7
      262 GETTABLEN                        R12 R4 2
      263 CALL                             R11 1 1
      264 JUMP                             ; [+1]
      265 LOADNIL                          R11
      266 SETTABLEKS                       R11 R10 K55 ["secondaryAction"]
      268 DUPTABLE                         R11 K64 [{"uri", "onClose"}]
      269 GETUPVAL                         R12 13
      270 SETTABLEKS                       R12 R11 K45 ["uri"]
      272 GETTABLEKS                       R12 R0 K65 ["OnClose"]
      274 SETTABLEKS                       R12 R11 K63 ["onClose"]
      276 SETTABLEKS                       R11 R10 K56 ["escapeAction"]
      278 DUPTABLE                         R11 K67 [{"Contents"}]
      279 GETUPVAL                         R12 4
      280 GETTABLEKS                       R12 R12 K18 ["createElement"]
      282 LOADK                            R13 K68 ["Frame"]
      283 DUPTABLE                         R14 K71 [{["BackgroundTransparency"] = 1, ["Size"]}]
      284 GETIMPORT                        R15 K38 [UDim2.new]
      286 LOADN                            R16 1
      287 LOADN                            R17 0
      288 LOADN                            R18 0
      289 GETTABLEKS                       R19 R1 K61 ["MinContentSize"]
      291 GETTABLEKS                       R19 R19 K72 ["Y"]
      293 CALL                             R15 4 1
      294 SETTABLEKS                       R15 R14 K21 ["Size"]
      296 MOVE                             R15 R6
      297 CALL                             R12 3 1
      298 SETTABLEKS                       R12 R11 K66 ["Contents"]
      300 CALL                             R8 3 -1
      301 RETURN                           R8 -1
      302 GETUPVAL                         R7 4
      303 GETTABLEKS                       R7 R7 K18 ["createElement"]
      305 GETUPVAL                         R8 14
      306 DUPTABLE                         R9 K76 [{["Enabled"], ["Modal"] = False, ["Title"], ["MinContentSize"], ["Buttons"], ["OnButtonPressed"], ["OnClose"]}]
      307 GETTABLEKS                       R10 R0 K44 ["Enabled"]
      309 SETTABLEKS                       R10 R9 K44 ["Enabled"]
      311 GETTABLEKS                       R10 R0 K58 ["Title"]
      313 SETTABLEKS                       R10 R9 K58 ["Title"]
      315 GETTABLEKS                       R10 R1 K61 ["MinContentSize"]
      317 SETTABLEKS                       R10 R9 K61 ["MinContentSize"]
      319 SETTABLEKS                       R4 R9 K74 ["Buttons"]
      321 SETTABLEKS                       R5 R9 K75 ["OnButtonPressed"]
      323 GETTABLEKS                       R10 R0 K65 ["OnClose"]
      325 SETTABLEKS                       R10 R9 K65 ["OnClose"]
      327 DUPTABLE                         R10 K67 [{"Contents"}]
      328 SETTABLEKS                       R6 R10 K66 ["Contents"]
      330 CALL                             R7 3 -1
      331 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainEditor"]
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
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R2 K10 ["ContextServices"]
       30 GETTABLEKS                       R4 R4 K11 ["Localization"]
       32 GETTABLEKS                       R5 R2 K10 ["ContextServices"]
       34 GETTABLEKS                       R5 R5 K12 ["Stylizer"]
       36 GETTABLEKS                       R6 R3 K13 ["Components"]
       38 GETTABLEKS                       R6 R6 K14 ["Dialog"]
       40 GETTABLEKS                       R7 R3 K15 ["Util"]
       42 GETTABLEKS                       R7 R7 K16 ["StudioUri"]
       44 GETTABLEKS                       R8 R2 K17 ["UI"]
       46 GETTABLEKS                       R9 R8 K18 ["Pane"]
       48 GETTABLEKS                       R10 R8 K19 ["LoadingBar"]
       50 GETTABLEKS                       R11 R8 K20 ["StyledDialog"]
       52 GETTABLEKS                       R12 R8 K21 ["TextLabel"]
       54 GETTABLEKS                       R13 R2 K15 ["Util"]
       56 GETTABLEKS                       R13 R13 K22 ["LayoutOrderIterator"]
       58 GETIMPORT                        R14 K5 [require]
       60 GETTABLEKS                       R15 R0 K23 ["Src"]
       62 GETTABLEKS                       R15 R15 K24 ["Hooks"]
       64 GETTABLEKS                       R15 R15 K25 ["useOperation"]
       66 CALL                             R14 1 1
       67 GETIMPORT                        R15 K5 [require]
       69 GETTABLEKS                       R16 R0 K23 ["Src"]
       71 GETTABLEKS                       R16 R16 K15 ["Util"]
       73 GETTABLEKS                       R16 R16 K26 ["FormatTimeRemaining"]
       75 CALL                             R15 1 1
       76 GETIMPORT                        R16 K5 [require]
       78 GETTABLEKS                       R17 R0 K23 ["Src"]
       80 GETTABLEKS                       R17 R17 K27 ["Flags"]
       82 GETTABLEKS                       R17 R17 K28 ["getFFlagTerrainEditorMigrateStyledDialog"]
       84 CALL                             R16 1 1
       85 GETIMPORT                        R17 K5 [require]
       87 GETTABLEKS                       R18 R0 K23 ["Src"]
       89 GETTABLEKS                       R18 R18 K29 ["Types"]
       91 CALL                             R17 1 1
       92 GETTABLEKS                       R18 R17 K30 ["DialogOption"]
       94 GETTABLEKS                       R19 R7 K31 ["fromWidget"]
       96 LOADK                            R20 K2 ["TerrainEditor"]
       97 LOADK                            R21 K32 ["ProgressDialog"]
       98 CALL                             R19 2 1
       99 GETTABLEKS                       R20 R7 K33 ["child"]
      101 MOVE                             R21 R19
      102 LOADK                            R22 K34 ["Escape"]
      103 CALL                             R20 2 1
      104 DUPCLOSURE                       R21 K35 [PROTO_3]
      105 CAPTURE                          VAL R5
      106 CAPTURE                          VAL R4
      107 CAPTURE                          VAL R13
      108 CAPTURE                          VAL R18
      109 CAPTURE                          VAL R1
      110 CAPTURE                          VAL R9
      111 CAPTURE                          VAL R12
      112 CAPTURE                          VAL R10
      113 CAPTURE                          VAL R15
      114 CAPTURE                          VAL R16
      115 CAPTURE                          VAL R7
      116 CAPTURE                          VAL R19
      117 CAPTURE                          VAL R6
      118 CAPTURE                          VAL R20
      119 CAPTURE                          VAL R11
      120 RETURN                           R21 1
