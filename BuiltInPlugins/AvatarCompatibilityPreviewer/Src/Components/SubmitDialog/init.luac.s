PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEN                        R0 R1 1
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["showSaveToRoblox"]
        5 NEWTABLE                         R2 0 1
        7 GETTABLEKS                       R3 R0 K1 ["instance"]
        9 SETLIST                          R2 R3 1 [1]
       11 GETTABLEKS                       R3 R0 K2 ["assetType"]
       13 CALL                             R1 2 0
       14 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R1 1
        4 LENGTH                           R0 R1
        5 JUMPIFNOTEQKN                    R0 K0 [1] ; [+11]
        7 GETIMPORT                        R0 K3 [task.spawn]
        9 NEWCLOSURE                       R1 P0
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          UPVAL U2
       12 CALL                             R0 1 0
       13 GETUPVAL                         R0 3
       14 GETTABLEKS                       R0 R0 K4 ["close"]
       16 CALL                             R0 0 0
       17 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETUPVAL                         R5 1
        5 LOADK                            R7 K0 ["Toolbox.SaveToRobloxProgress"]
        6 MOVE                             R9 R3
        7 LOADK                            R10 K1 [","]
        8 GETUPVAL                         R12 0
        9 LENGTH                           R11 R12
       10 CONCAT                           R8 R9 R11
       11 NAMECALL                         R5 R5 K2 ["SetItem"]
       13 CALL                             R5 3 0
       14 GETUPVAL                         R5 2
       15 GETTABLEKS                       R5 R5 K3 ["showSaveToRoblox"]
       17 NEWTABLE                         R6 0 1
       19 GETTABLEKS                       R7 R4 K4 ["instance"]
       21 SETLIST                          R6 R7 1 [1]
       23 GETTABLEKS                       R7 R4 K5 ["assetType"]
       25 GETUPVAL                         R10 0
       26 LENGTH                           R9 R10
       27 JUMPIFNOTEQ                      R3 R9 ; [+2]
       29 LOADB                            R8 0 +1
       30 LOADB                            R8 1
       31 CALL                             R5 3 0
       32 GETUPVAL                         R5 2
       33 GETTABLEKS                       R5 R5 K6 ["onUGCSubmitCompleted"]
       35 NAMECALL                         R5 R5 K7 ["Wait"]
       37 CALL                             R5 1 1
       38 JUMPIF                           R5 ; [+2]
       39 FORGLOOP                         R0 2 ; [-36]
       41 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["close"]
        3 CALL                             R1 0 0
        4 JUMPIFNOTEQKS                    R0 K1 ["cancel"] ; [+2]
        6 RETURN                           R0 0
        7 GETIMPORT                        R1 K4 [task.spawn]
        9 NEWCLOSURE                       R2 P0
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          UPVAL U3
       13 CALL                             R1 1 0
       14 RETURN                           R0 0

PROTO_4:
        0 GETIMPORT                        R4 K2 [table.find]
        2 GETUPVAL                         R5 0
        3 MOVE                             R6 R0
        4 CALL                             R4 2 1
        5 FASTCALL2K                       ASSERT R4 K3 ; [+4]
        7 LOADK                            R5 K3 ["Couldn't find available choice index for A"]
        8 GETIMPORT                        R3 K5 [assert]
       10 CALL                             R3 2 1
       11 GETIMPORT                        R5 K2 [table.find]
       13 GETUPVAL                         R6 0
       14 MOVE                             R7 R1
       15 CALL                             R5 2 1
       16 FASTCALL2K                       ASSERT R5 K6 ; [+4]
       18 LOADK                            R6 K6 ["Couldn't find available choice index for B"]
       19 GETIMPORT                        R4 K5 [assert]
       21 CALL                             R4 2 1
       22 JUMPIFLT                         R3 R4 ; [+2]
       24 LOADB                            R2 0 +1
       25 LOADB                            R2 1
       26 RETURN                           R2 1

PROTO_5:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETIMPORT                        R2 K4 [table.find]
        6 MOVE                             R3 R1
        7 GETUPVAL                         R4 0
        8 CALL                             R2 2 1
        9 JUMPIFEQKNIL                     R2 ; [+7]
       11 GETIMPORT                        R3 K6 [table.remove]
       13 MOVE                             R4 R1
       14 MOVE                             R5 R2
       15 CALL                             R3 2 0
       16 RETURN                           R1 1
       17 GETUPVAL                         R5 0
       18 FASTCALL2                        TABLE_INSERT R1 R5 ; [+4]
       20 MOVE                             R4 R1
       21 GETIMPORT                        R3 K8 [table.insert]
       23 CALL                             R3 2 0
       24 GETIMPORT                        R3 K10 [table.sort]
       26 MOVE                             R4 R1
       27 NEWCLOSURE                       R5 P0
       28 CAPTURE                          UPVAL U1
       29 CALL                             R3 2 0
       30 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U1
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["ok"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["cancel"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_10:
        0 GETTABLEKS                       R2 R1 K0 ["instance"]
        2 GETTABLEKS                       R2 R2 K1 ["Name"]
        4 GETIMPORT                        R4 K4 [table.find]
        6 GETUPVAL                         R5 0
        7 MOVE                             R6 R1
        8 CALL                             R4 2 1
        9 JUMPIFNOTEQKNIL                  R4 ; [+2]
       11 LOADB                            R3 0 +1
       12 LOADB                            R3 1
       13 GETUPVAL                         R4 1
       14 GETTABLEKS                       R4 R4 K5 ["new"]
       16 CALL                             R4 0 1
       17 GETUPVAL                         R5 2
       18 GETTABLEKS                       R5 R5 K6 ["createElement"]
       20 GETUPVAL                         R6 3
       21 GETTABLEKS                       R6 R6 K7 ["View"]
       23 DUPTABLE                         R7 K16 [{["key"], ["tag"] = "row align-y-center auto-y padding-y-small padding-left-small", ["Size"], ["LayoutOrder"] = 0, ["testId"] = "submit-dialog-choice-row"}]
       24 GETTABLEKS                       R10 R1 K17 ["assetType"]
       26 FASTCALL1                        TOSTRING R10 ; [+2]
       27 GETIMPORT                        R9 K19 [tostring]
       29 CALL                             R9 1 1
       30 GETTABLEKS                       R10 R1 K0 ["instance"]
       32 GETTABLEKS                       R10 R10 K1 ["Name"]
       34 CONCAT                           R8 R9 R10
       35 SETTABLEKS                       R8 R7 K8 ["key"]
       37 GETIMPORT                        R8 K22 [UDim2.fromScale]
       39 LOADN                            R9 1
       40 LOADN                            R10 0
       41 CALL                             R8 2 1
       42 SETTABLEKS                       R8 R7 K11 ["Size"]
       44 DUPTABLE                         R8 K26 [{"Thumbnail", "Name", "Spacer", "Checkbox"}]
       45 GETUPVAL                         R9 2
       46 GETTABLEKS                       R9 R9 K6 ["createElement"]
       48 GETUPVAL                         R10 3
       49 GETTABLEKS                       R10 R10 K7 ["View"]
       51 DUPTABLE                         R11 K28 [{["tag"] = "stroke-default radius-small", ["Size"], ["LayoutOrder"]}]
       52 GETIMPORT                        R12 K30 [UDim2.fromOffset]
       54 LOADN                            R13 32
       55 LOADN                            R14 32
       56 CALL                             R12 2 1
       57 SETTABLEKS                       R12 R11 K11 ["Size"]
       59 NAMECALL                         R12 R4 K31 ["getNextOrder"]
       61 CALL                             R12 1 1
       62 SETTABLEKS                       R12 R11 K12 ["LayoutOrder"]
       64 GETUPVAL                         R12 2
       65 GETTABLEKS                       R12 R12 K6 ["createElement"]
       67 GETUPVAL                         R13 4
       68 DUPTABLE                         R14 K33 [{"Instance"}]
       69 GETTABLEKS                       R15 R1 K0 ["instance"]
       71 SETTABLEKS                       R15 R14 K32 ["Instance"]
       73 CALL                             R12 2 -1
       74 CALL                             R9 -1 1
       75 SETTABLEKS                       R9 R8 K23 ["Thumbnail"]
       77 GETUPVAL                         R9 2
       78 GETTABLEKS                       R9 R9 K6 ["createElement"]
       80 GETUPVAL                         R10 3
       81 GETTABLEKS                       R10 R10 K34 ["Text"]
       83 DUPTABLE                         R11 K36 [{["Text"], ["tag"] = "auto-y padding-x-medium text-title-small text-align-x-left text-truncate-end content-default", ["Size"], ["LayoutOrder"]}]
       84 SETTABLEKS                       R2 R11 K34 ["Text"]
       86 GETIMPORT                        R12 K30 [UDim2.fromOffset]
       88 LOADN                            R13 304
       89 LOADN                            R14 0
       90 CALL                             R12 2 1
       91 SETTABLEKS                       R12 R11 K11 ["Size"]
       93 NAMECALL                         R12 R4 K31 ["getNextOrder"]
       95 CALL                             R12 1 1
       96 SETTABLEKS                       R12 R11 K12 ["LayoutOrder"]
       98 CALL                             R9 2 1
       99 SETTABLEKS                       R9 R8 K1 ["Name"]
      101 GETUPVAL                         R9 2
      102 GETTABLEKS                       R9 R9 K6 ["createElement"]
      104 GETUPVAL                         R10 3
      105 GETTABLEKS                       R10 R10 K7 ["View"]
      107 DUPTABLE                         R11 K38 [{["tag"] = "grow", ["LayoutOrder"]}]
      108 NAMECALL                         R12 R4 K31 ["getNextOrder"]
      110 CALL                             R12 1 1
      111 SETTABLEKS                       R12 R11 K12 ["LayoutOrder"]
      113 CALL                             R9 2 1
      114 SETTABLEKS                       R9 R8 K24 ["Spacer"]
      116 GETUPVAL                         R9 2
      117 GETTABLEKS                       R9 R9 K6 ["createElement"]
      119 GETUPVAL                         R10 3
      120 GETTABLEKS                       R10 R10 K25 ["Checkbox"]
      122 DUPTABLE                         R11 K44 [{["isChecked"], ["label"] = "", ["onActivated"], ["size"], ["LayoutOrder"]}]
      123 SETTABLEKS                       R3 R11 K39 ["isChecked"]
      125 NEWCLOSURE                       R12 P0
      126 CAPTURE                          UPVAL U5
      127 CAPTURE                          VAL R1
      128 SETTABLEKS                       R12 R11 K42 ["onActivated"]
      130 GETUPVAL                         R12 6
      131 GETTABLEKS                       R12 R12 K45 ["Small"]
      133 SETTABLEKS                       R12 R11 K43 ["size"]
      135 NAMECALL                         R12 R4 K31 ["getNextOrder"]
      137 CALL                             R12 1 1
      138 SETTABLEKS                       R12 R11 K12 ["LayoutOrder"]
      140 CALL                             R9 2 1
      141 SETTABLEKS                       R9 R8 K25 ["Checkbox"]
      143 CALL                             R5 3 -1
      144 RETURN                           R5 -1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["collectArray"]
        3 GETUPVAL                         R1 1
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          UPVAL U5
        9 CAPTURE                          UPVAL U6
       10 CAPTURE                          UPVAL U7
       11 CAPTURE                          UPVAL U8
       12 CALL                             R0 2 -1
       13 RETURN                           R0 -1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R3 R0 K1 ["avatar"]
        7 CALL                             R2 1 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K2 ["useState"]
       11 MOVE                             R4 R2
       12 CALL                             R3 1 2
       13 GETUPVAL                         R5 2
       14 GETTABLEKS                       R5 R5 K3 ["useContext"]
       16 GETUPVAL                         R6 3
       17 CALL                             R5 1 1
       18 GETUPVAL                         R6 2
       19 GETTABLEKS                       R6 R6 K4 ["useEffect"]
       21 NEWCLOSURE                       R7 P0
       22 CAPTURE                          VAL R4
       23 CAPTURE                          VAL R2
       24 CAPTURE                          VAL R5
       25 CAPTURE                          VAL R0
       26 NEWTABLE                         R8 0 1
       28 MOVE                             R9 R2
       29 SETLIST                          R8 R9 1 [1]
       31 CALL                             R6 2 0
       32 LENGTH                           R8 R2
       33 LOADN                            R9 0
       34 JUMPIFLT                         R9 R8 ; [+2]
       36 LOADB                            R7 0 +1
       37 LOADB                            R7 1
       38 FASTCALL2K                       ASSERT R7 K5 ; [+4]
       40 LOADK                            R8 K5 ["No available publish choices"]
       41 GETIMPORT                        R6 K7 [assert]
       43 CALL                             R6 2 0
       44 LENGTH                           R6 R2
       45 JUMPIFNOTEQKN                    R6 K8 [1] ; [+3]
       47 LOADNIL                          R6
       48 RETURN                           R6 1
       49 GETUPVAL                         R6 2
       50 GETTABLEKS                       R6 R6 K9 ["useCallback"]
       52 NEWCLOSURE                       R7 P1
       53 CAPTURE                          VAL R0
       54 CAPTURE                          VAL R3
       55 CAPTURE                          UPVAL U4
       56 CAPTURE                          VAL R5
       57 NEWTABLE                         R8 0 3
       59 GETTABLEKS                       R9 R0 K10 ["close"]
       61 MOVE                             R10 R3
       62 MOVE                             R11 R5
       63 SETLIST                          R8 R9 3 [1]
       65 CALL                             R6 2 1
       66 GETUPVAL                         R7 5
       67 GETTABLEKS                       R7 R7 K0 ["use"]
       69 CALL                             R7 0 1
       70 NAMECALL                         R7 R7 K11 ["get"]
       72 CALL                             R7 1 1
       73 GETUPVAL                         R8 2
       74 GETTABLEKS                       R8 R8 K9 ["useCallback"]
       76 NEWCLOSURE                       R9 P2
       77 CAPTURE                          VAL R4
       78 CAPTURE                          VAL R2
       79 NEWTABLE                         R10 0 1
       81 MOVE                             R11 R2
       82 SETLIST                          R10 R11 1 [1]
       84 CALL                             R8 2 1
       85 GETUPVAL                         R9 2
       86 GETTABLEKS                       R9 R9 K9 ["useCallback"]
       88 NEWCLOSURE                       R10 P3
       89 CAPTURE                          VAL R6
       90 NEWTABLE                         R11 0 1
       92 MOVE                             R12 R6
       93 SETLIST                          R11 R12 1 [1]
       95 CALL                             R9 2 1
       96 GETUPVAL                         R10 2
       97 GETTABLEKS                       R10 R10 K9 ["useCallback"]
       99 NEWCLOSURE                       R11 P4
      100 CAPTURE                          VAL R6
      101 NEWTABLE                         R12 0 1
      103 MOVE                             R13 R6
      104 SETLIST                          R12 R13 1 [1]
      106 CALL                             R10 2 1
      107 GETUPVAL                         R11 2
      108 GETTABLEKS                       R11 R11 K12 ["useMemo"]
      110 NEWCLOSURE                       R12 P5
      111 CAPTURE                          UPVAL U6
      112 CAPTURE                          VAL R2
      113 CAPTURE                          VAL R3
      114 CAPTURE                          UPVAL U7
      115 CAPTURE                          UPVAL U2
      116 CAPTURE                          UPVAL U8
      117 CAPTURE                          UPVAL U9
      118 CAPTURE                          VAL R8
      119 CAPTURE                          UPVAL U10
      120 NEWTABLE                         R13 0 3
      122 MOVE                             R14 R2
      123 MOVE                             R15 R3
      124 MOVE                             R16 R8
      125 SETLIST                          R13 R14 3 [1]
      127 CALL                             R11 2 1
      128 GETUPVAL                         R12 7
      129 GETTABLEKS                       R12 R12 K13 ["new"]
      131 CALL                             R12 0 1
      132 GETUPVAL                         R13 2
      133 GETTABLEKS                       R13 R13 K14 ["createElement"]
      135 GETUPVAL                         R14 11
      136 DUPTABLE                         R15 K26 [{["key"] = "SubmitDialogSelectAssets", ["Title"] = "", ["MinContentSize"], ["Size"], ["Modal"] = True, ["OnClose"], ["Enabled"] = True, ["PluginDesign"]}]
      137 GETIMPORT                        R16 K28 [Vector2.new]
      139 LOADN                            R17 400
      140 LOADN                            R18 278
      141 CALL                             R16 2 1
      142 SETTABLEKS                       R16 R15 K19 ["MinContentSize"]
      144 GETIMPORT                        R16 K28 [Vector2.new]
      146 LOADN                            R17 400
      147 LOADN                            R18 278
      148 CALL                             R16 2 1
      149 SETTABLEKS                       R16 R15 K20 ["Size"]
      151 GETTABLEKS                       R16 R0 K10 ["close"]
      153 SETTABLEKS                       R16 R15 K23 ["OnClose"]
      155 GETUPVAL                         R17 12
      156 JUMPIFNOT                        R17 ; [+2]
      157 MOVE                             R16 R7
      158 JUMP                             ; [+1]
      159 LOADNIL                          R16
      160 SETTABLEKS                       R16 R15 K25 ["PluginDesign"]
      162 DUPTABLE                         R16 K31 [{"StyleLink", "Content"}]
      163 GETUPVAL                         R18 12
      164 JUMPIF                           R18 ; [+9]
      165 GETUPVAL                         R17 2
      166 GETTABLEKS                       R17 R17 K14 ["createElement"]
      168 LOADK                            R18 K29 ["StyleLink"]
      169 DUPTABLE                         R19 K33 [{"StyleSheet"}]
      170 SETTABLEKS                       R7 R19 K32 ["StyleSheet"]
      172 CALL                             R17 2 1
      173 JUMP                             ; [+1]
      174 LOADNIL                          R17
      175 SETTABLEKS                       R17 R16 K29 ["StyleLink"]
      177 GETUPVAL                         R17 2
      178 GETTABLEKS                       R17 R17 K14 ["createElement"]
      180 GETUPVAL                         R18 8
      181 GETTABLEKS                       R18 R18 K34 ["View"]
      183 DUPTABLE                         R19 K37 [{["tag"] = "col gap-medium size-full padding-y-medium padding-left-medium padding-right-medium"}]
      184 DUPTABLE                         R20 K40 [{"Title", "ScrollArea", "Footer"}]
      185 GETUPVAL                         R21 2
      186 GETTABLEKS                       R21 R21 K14 ["createElement"]
      188 GETUPVAL                         R22 8
      189 GETTABLEKS                       R22 R22 K41 ["Text"]
      191 DUPTABLE                         R23 K44 [{["Text"], ["tag"] = "auto-xy padding-left-small text-title-medium content-emphasis", ["LayoutOrder"]}]
      192 LOADK                            R26 K45 ["SubmitDialog"]
      193 LOADK                            R27 K46 ["SelectAssetsToSaveToRoblox"]
      194 NAMECALL                         R24 R1 K47 ["getText"]
      196 CALL                             R24 3 1
      197 SETTABLEKS                       R24 R23 K41 ["Text"]
      199 NAMECALL                         R24 R12 K48 ["getNextOrder"]
      201 CALL                             R24 1 1
      202 SETTABLEKS                       R24 R23 K43 ["LayoutOrder"]
      204 CALL                             R21 2 1
      205 SETTABLEKS                       R21 R20 K17 ["Title"]
      207 GETUPVAL                         R21 2
      208 GETTABLEKS                       R21 R21 K14 ["createElement"]
      210 GETUPVAL                         R22 8
      211 GETTABLEKS                       R22 R22 K34 ["View"]
      213 DUPTABLE                         R23 K50 [{["tag"] = "grow size-full-0", ["LayoutOrder"]}]
      214 NAMECALL                         R24 R12 K48 ["getNextOrder"]
      216 CALL                             R24 1 1
      217 SETTABLEKS                       R24 R23 K43 ["LayoutOrder"]
      219 DUPTABLE                         R24 K52 [{"Scroll"}]
      220 GETUPVAL                         R25 2
      221 GETTABLEKS                       R25 R25 K14 ["createElement"]
      223 GETUPVAL                         R26 8
      224 GETTABLEKS                       R26 R26 K53 ["ScrollView"]
      226 DUPTABLE                         R27 K57 [{["tag"] = "size-full", ["scroll"], ["layout"]}]
      227 DUPTABLE                         R28 K63 [{"ScrollingDirection", "AutomaticCanvasSize", "CanvasSize", "scrollBarVisibility", "VerticalScrollBarInset"}]
      228 GETIMPORT                        R29 K66 [Enum.ScrollingDirection.Y]
      230 SETTABLEKS                       R29 R28 K58 ["ScrollingDirection"]
      232 GETIMPORT                        R29 K68 [Enum.AutomaticSize.Y]
      234 SETTABLEKS                       R29 R28 K59 ["AutomaticCanvasSize"]
      236 GETIMPORT                        R29 K71 [UDim2.fromScale]
      238 LOADN                            R30 0
      239 LOADN                            R31 1
      240 CALL                             R29 2 1
      241 SETTABLEKS                       R29 R28 K60 ["CanvasSize"]
      243 GETUPVAL                         R29 13
      244 GETTABLEKS                       R29 R29 K72 ["Auto"]
      246 SETTABLEKS                       R29 R28 K61 ["scrollBarVisibility"]
      248 GETIMPORT                        R29 K75 [Enum.ScrollBarInset.Always]
      250 SETTABLEKS                       R29 R28 K62 ["VerticalScrollBarInset"]
      252 SETTABLEKS                       R28 R27 K55 ["scroll"]
      254 DUPTABLE                         R28 K78 [{"SortOrder", "FillDirection"}]
      255 GETIMPORT                        R29 K79 [Enum.SortOrder.LayoutOrder]
      257 SETTABLEKS                       R29 R28 K76 ["SortOrder"]
      259 GETIMPORT                        R29 K81 [Enum.FillDirection.Vertical]
      261 SETTABLEKS                       R29 R28 K77 ["FillDirection"]
      263 SETTABLEKS                       R28 R27 K56 ["layout"]
      265 MOVE                             R28 R11
      266 CALL                             R25 3 1
      267 SETTABLEKS                       R25 R24 K51 ["Scroll"]
      269 CALL                             R21 3 1
      270 SETTABLEKS                       R21 R20 K38 ["ScrollArea"]
      272 GETUPVAL                         R21 2
      273 GETTABLEKS                       R21 R21 K14 ["createElement"]
      275 GETUPVAL                         R22 8
      276 GETTABLEKS                       R22 R22 K34 ["View"]
      278 DUPTABLE                         R23 K83 [{["tag"] = "row align-x-right gap-small size-full-0 auto-y", ["LayoutOrder"]}]
      279 NAMECALL                         R24 R12 K48 ["getNextOrder"]
      281 CALL                             R24 1 1
      282 SETTABLEKS                       R24 R23 K43 ["LayoutOrder"]
      284 DUPTABLE                         R24 K86 [{"ContinueButton", "CancelButton"}]
      285 GETUPVAL                         R25 2
      286 GETTABLEKS                       R25 R25 K14 ["createElement"]
      288 GETUPVAL                         R26 8
      289 GETTABLEKS                       R26 R26 K87 ["Button"]
      291 DUPTABLE                         R27 K93 [{"text", "variant", "onActivated", "isDisabled", "size"}]
      292 LOADK                            R30 K45 ["SubmitDialog"]
      293 LOADK                            R31 K94 ["Continue"]
      294 NAMECALL                         R28 R1 K47 ["getText"]
      296 CALL                             R28 3 1
      297 SETTABLEKS                       R28 R27 K88 ["text"]
      299 GETUPVAL                         R28 14
      300 GETTABLEKS                       R28 R28 K95 ["Emphasis"]
      302 SETTABLEKS                       R28 R27 K89 ["variant"]
      304 SETTABLEKS                       R9 R27 K90 ["onActivated"]
      306 GETIMPORT                        R29 K97 [next]
      308 MOVE                             R30 R3
      309 CALL                             R29 1 1
      310 JUMPIFEQKNIL                     R29 ; [+2]
      312 LOADB                            R28 0 +1
      313 LOADB                            R28 1
      314 SETTABLEKS                       R28 R27 K91 ["isDisabled"]
      316 GETUPVAL                         R28 10
      317 GETTABLEKS                       R28 R28 K98 ["XSmall"]
      319 SETTABLEKS                       R28 R27 K92 ["size"]
      321 CALL                             R25 2 1
      322 SETTABLEKS                       R25 R24 K84 ["ContinueButton"]
      324 GETUPVAL                         R25 2
      325 GETTABLEKS                       R25 R25 K14 ["createElement"]
      327 GETUPVAL                         R26 8
      328 GETTABLEKS                       R26 R26 K87 ["Button"]
      330 DUPTABLE                         R27 K99 [{"text", "variant", "onActivated", "size"}]
      331 LOADK                            R30 K45 ["SubmitDialog"]
      332 LOADK                            R31 K100 ["Cancel"]
      333 NAMECALL                         R28 R1 K47 ["getText"]
      335 CALL                             R28 3 1
      336 SETTABLEKS                       R28 R27 K88 ["text"]
      338 GETUPVAL                         R28 14
      339 GETTABLEKS                       R28 R28 K101 ["Standard"]
      341 SETTABLEKS                       R28 R27 K89 ["variant"]
      343 SETTABLEKS                       R10 R27 K90 ["onActivated"]
      345 GETUPVAL                         R28 10
      346 GETTABLEKS                       R28 R28 K98 ["XSmall"]
      348 SETTABLEKS                       R28 R27 K92 ["size"]
      350 CALL                             R25 2 1
      351 SETTABLEKS                       R25 R24 K85 ["CancelButton"]
      353 CALL                             R21 3 1
      354 SETTABLEKS                       R21 R20 K39 ["Footer"]
      356 CALL                             R17 3 1
      357 SETTABLEKS                       R17 R16 K30 ["Content"]
      359 CALL                             R13 3 -1
      360 RETURN                           R13 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["SharedFlags"]
       23 GETTABLEKS                       R3 R3 K10 ["getFFlagDevFrameworkUsePluginDesign"]
       25 CALL                             R3 0 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K6 ["Packages"]
       30 GETTABLEKS                       R5 R5 K11 ["Foundation"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K5 [require]
       35 GETTABLEKS                       R6 R0 K6 ["Packages"]
       37 GETTABLEKS                       R6 R6 K12 ["React"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K5 [require]
       42 GETTABLEKS                       R7 R0 K13 ["Src"]
       44 GETTABLEKS                       R7 R7 K14 ["Types"]
       46 CALL                             R6 1 1
       47 GETIMPORT                        R7 K5 [require]
       49 GETTABLEKS                       R8 R0 K13 ["Src"]
       51 GETTABLEKS                       R8 R8 K15 ["Components"]
       53 GETTABLEKS                       R8 R8 K16 ["ItemDataPreview"]
       55 GETTABLEKS                       R8 R8 K17 ["ItemDataPreviewModel"]
       57 CALL                             R7 1 1
       58 GETIMPORT                        R8 K5 [require]
       60 GETTABLEKS                       R9 R0 K13 ["Src"]
       62 GETTABLEKS                       R9 R9 K15 ["Components"]
       64 GETTABLEKS                       R9 R9 K18 ["StudioAssetServiceContext"]
       66 CALL                             R8 1 1
       67 GETIMPORT                        R9 K5 [require]
       69 GETIMPORT                        R10 K1 [script]
       71 GETTABLEKS                       R10 R10 K19 ["useAvailableSubmitChoices"]
       73 CALL                             R9 1 1
       74 GETIMPORT                        R10 K21 [game]
       76 LOADK                            R12 K22 ["MemStorageService"]
       77 NAMECALL                         R10 R10 K23 ["GetService"]
       79 CALL                             R10 2 1
       80 GETTABLEKS                       R11 R2 K24 ["UI"]
       82 GETTABLEKS                       R12 R11 K25 ["Dialog"]
       84 GETTABLEKS                       R13 R2 K26 ["ContextServices"]
       86 GETTABLEKS                       R13 R13 K27 ["Design"]
       88 GETTABLEKS                       R14 R2 K26 ["ContextServices"]
       90 GETTABLEKS                       R14 R14 K28 ["Localization"]
       92 GETTABLEKS                       R15 R2 K29 ["Util"]
       94 GETTABLEKS                       R15 R15 K30 ["LayoutOrderIterator"]
       96 GETTABLEKS                       R16 R4 K31 ["Enums"]
       98 GETTABLEKS                       R16 R16 K32 ["ButtonVariant"]
      100 GETTABLEKS                       R17 R4 K31 ["Enums"]
      102 GETTABLEKS                       R17 R17 K33 ["InputSize"]
      104 GETTABLEKS                       R18 R4 K31 ["Enums"]
      106 GETTABLEKS                       R18 R18 K34 ["ScrollBarVisibility"]
      108 DUPCLOSURE                       R19 K35 [PROTO_12]
      109 CAPTURE                          VAL R14
      110 CAPTURE                          VAL R9
      111 CAPTURE                          VAL R5
      112 CAPTURE                          VAL R8
      113 CAPTURE                          VAL R10
      114 CAPTURE                          VAL R13
      115 CAPTURE                          VAL R1
      116 CAPTURE                          VAL R15
      117 CAPTURE                          VAL R4
      118 CAPTURE                          VAL R7
      119 CAPTURE                          VAL R17
      120 CAPTURE                          VAL R12
      121 CAPTURE                          VAL R3
      122 CAPTURE                          VAL R18
      123 CAPTURE                          VAL R16
      124 RETURN                           R19 1
