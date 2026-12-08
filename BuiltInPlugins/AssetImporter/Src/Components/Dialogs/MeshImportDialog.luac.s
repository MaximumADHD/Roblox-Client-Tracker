PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["ImportTree"]
        2 JUMPIFNOT                        R2 ; [+5]
        3 GETTABLEKS                       R1 R0 K0 ["ImportTree"]
        5 GETTABLEKS                       R1 R1 K1 ["ImportName"]
        7 JUMP                             ; [+1]
        8 LOADNIL                          R1
        9 GETTABLEKS                       R3 R0 K2 ["HasInvalidPackageId"]
       11 NOT                              R2 R3
       12 JUMPIFNOT                        R2 ; [+12]
       13 LOADB                            R2 0
       14 GETTABLEKS                       R3 R0 K3 ["ImportDataCheckedCount"]
       16 JUMPIFEQKN                       R3 K4 [0] ; [+8]
       18 GETTABLEKS                       R3 R0 K5 ["ErrorNodeChecked"]
       20 NOT                              R2 R3
       21 JUMPIFNOT                        R2 ; [+3]
       22 GETUPVAL                         R2 0
       23 MOVE                             R3 R1
       24 CALL                             R2 1 1
       25 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["ClosePreview"]
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R2 R0 K1 ["SessionQueue"]
        5 GETTABLEKS                       R3 R0 K2 ["Filename"]
        7 GETTABLE                         R1 R2 R3
        8 GETTABLEKS                       R2 R0 K3 ["ClosePreview"]
       10 CALL                             R2 0 0
       11 GETTABLEKS                       R2 R0 K4 ["UploadController"]
       13 NEWTABLE                         R4 0 1
       15 MOVE                             R5 R1
       16 SETLIST                          R4 R5 1 [1]
       18 NAMECALL                         R2 R2 K5 ["uploadItems"]
       20 CALL                             R2 2 0
       21 RETURN                           R0 0

PROTO_3:
        0 JUMPIFNOTEQKS                    R0 K0 ["Close"] ; [+6]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K1 ["onClose"]
        5 CALL                             R1 0 0
        6 RETURN                           R0 0
        7 JUMPIFNOTEQKS                    R0 K2 ["Import"] ; [+5]
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K3 ["onImport"]
       12 CALL                             R1 0 0
       13 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R1 K2 [{[1] = ""}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 LOADNIL                          R1
        4 SETTABLEKS                       R1 R0 K4 ["_importNameChangedConnection"]
        6 NEWCLOSURE                       R1 P0
        7 CAPTURE                          VAL R0
        8 SETTABLEKS                       R1 R0 K5 ["onClose"]
       10 NEWCLOSURE                       R1 P1
       11 CAPTURE                          VAL R0
       12 SETTABLEKS                       R1 R0 K6 ["onImport"]
       14 NEWCLOSURE                       R1 P2
       15 CAPTURE                          VAL R0
       16 SETTABLEKS                       R1 R0 K7 ["onButtonPressed"]
       18 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Localization"]
        4 GETTABLEKS                       R5 R1 K2 ["ImportTree"]
        6 JUMPIFNOT                        R5 ; [+5]
        7 GETTABLEKS                       R4 R1 K2 ["ImportTree"]
        9 GETTABLEKS                       R4 R4 K3 ["ImportName"]
       11 JUMP                             ; [+1]
       12 LOADNIL                          R4
       13 GETTABLEKS                       R5 R1 K4 ["HasInvalidPackageId"]
       15 NOT                              R3 R5
       16 JUMPIFNOT                        R3 ; [+13]
       17 LOADB                            R3 0
       18 GETTABLEKS                       R5 R1 K5 ["ImportDataCheckedCount"]
       20 JUMPIFEQKN                       R5 K6 [0] ; [+9]
       22 GETTABLEKS                       R5 R1 K7 ["ErrorNodeChecked"]
       24 NOT                              R3 R5
       25 JUMPIFNOT                        R3 ; [+4]
       26 GETUPVAL                         R5 0
       27 MOVE                             R6 R4
       28 CALL                             R5 1 1
       29 MOVE                             R3 R5
       30 NEWTABLE                         R4 0 2
       32 DUPTABLE                         R5 K11 [{["Key"] = "Close", ["Text"]}]
       33 LOADK                            R8 K12 ["Plugin"]
       34 LOADK                            R9 K9 ["Close"]
       35 NAMECALL                         R6 R2 K13 ["getText"]
       37 CALL                             R6 3 1
       38 SETTABLEKS                       R6 R5 K10 ["Text"]
       40 DUPTABLE                         R6 K18 [{["Key"] = "Import", ["Text"], ["Style"] = "RoundPrimary", ["StyleModifier"]}]
       41 LOADK                            R9 K12 ["Plugin"]
       42 LOADK                            R10 K14 ["Import"]
       43 NAMECALL                         R7 R2 K13 ["getText"]
       45 CALL                             R7 3 1
       46 SETTABLEKS                       R7 R6 K10 ["Text"]
       48 JUMPIF                           R3 ; [+4]
       49 GETUPVAL                         R7 1
       50 GETTABLEKS                       R7 R7 K19 ["Disabled"]
       52 JUMPIF                           R7 ; [+1]
       53 LOADNIL                          R7
       54 SETTABLEKS                       R7 R6 K17 ["StyleModifier"]
       56 SETLIST                          R4 R5 2 [1]
       58 GETTABLEKS                       R5 R0 K20 ["onClose"]
       60 GETTABLEKS                       R6 R1 K21 ["PreviewLoading"]
       62 GETUPVAL                         R8 2
       63 CALL                             R8 0 1
       64 AND                              R7 R8 R6
       65 MOVE                             R8 R7
       66 JUMPIFNOT                        R8 ; [+3]
       67 GETTABLEKS                       R9 R1 K22 ["ShowPreview"]
       69 NOT                              R8 R9
       70 DUPTABLE                         R9 K24 [{"Content"}]
       71 GETUPVAL                         R10 3
       72 GETTABLEKS                       R10 R10 K25 ["createElement"]
       74 GETUPVAL                         R11 4
       75 GETTABLEKS                       R11 R11 K26 ["View"]
       77 DUPTABLE                         R12 K29 [{["tag"] = "col align-x-center align-y-center gap-medium size-full padding-medium"}]
       78 DUPTABLE                         R13 K32 [{"Spinner", "MainText"}]
       79 GETUPVAL                         R14 3
       80 GETTABLEKS                       R14 R14 K25 ["createElement"]
       82 GETUPVAL                         R15 4
       83 GETTABLEKS                       R15 R15 K33 ["Loading"]
       85 DUPTABLE                         R16 K39 [{["size"], ["LayoutOrder"] = 1, ["testId"] = "loadingSymbol"}]
       86 GETUPVAL                         R17 5
       87 GETTABLEKS                       R17 R17 K40 ["Medium"]
       89 SETTABLEKS                       R17 R16 K34 ["size"]
       91 CALL                             R14 2 1
       92 SETTABLEKS                       R14 R13 K30 ["Spinner"]
       94 GETUPVAL                         R14 3
       95 GETTABLEKS                       R14 R14 K25 ["createElement"]
       97 GETUPVAL                         R15 4
       98 GETTABLEKS                       R15 R15 K10 ["Text"]
      100 DUPTABLE                         R16 K44 [{["tag"] = "auto-xy text-body-medium text-align-x-center", ["Text"], ["LayoutOrder"] = 2, ["testId"] = "loadingText"}]
      101 LOADK                            R19 K45 ["SingleImport"]
      102 LOADK                            R20 K46 ["Parsing"]
      103 NAMECALL                         R17 R2 K13 ["getText"]
      105 CALL                             R17 3 1
      106 SETTABLEKS                       R17 R16 K10 ["Text"]
      108 CALL                             R14 2 1
      109 SETTABLEKS                       R14 R13 K31 ["MainText"]
      111 CALL                             R10 3 1
      112 SETTABLEKS                       R10 R9 K23 ["Content"]
      114 DUPTABLE                         R10 K49 [{"Layout", "AssetImporterUI"}]
      115 GETUPVAL                         R11 3
      116 GETTABLEKS                       R11 R11 K25 ["createElement"]
      118 LOADK                            R12 K50 ["UIListLayout"]
      119 DUPTABLE                         R13 K52 [{"FillDirection"}]
      120 GETIMPORT                        R14 K55 [Enum.FillDirection.Vertical]
      122 SETTABLEKS                       R14 R13 K51 ["FillDirection"]
      124 CALL                             R11 2 1
      125 SETTABLEKS                       R11 R10 K47 ["Layout"]
      127 GETTABLEKS                       R12 R1 K22 ["ShowPreview"]
      129 JUMPIFNOT                        R12 ; [+7]
      130 GETUPVAL                         R11 3
      131 GETTABLEKS                       R11 R11 K25 ["createElement"]
      133 GETUPVAL                         R12 6
      134 DUPTABLE                         R13 K56 [{["LayoutOrder"] = 1}]
      135 CALL                             R11 2 1
      136 JUMP                             ; [+1]
      137 LOADNIL                          R11
      138 SETTABLEKS                       R11 R10 K48 ["AssetImporterUI"]
      140 GETUPVAL                         R11 7
      141 CALL                             R11 0 1
      142 JUMPIF                           R11 ; [+12]
      143 GETUPVAL                         R11 3
      144 GETTABLEKS                       R11 R11 K25 ["createElement"]
      146 GETUPVAL                         R12 8
      147 DUPTABLE                         R13 K58 [{["DominantAxis"], ["LayoutOrder"] = 2}]
      148 GETIMPORT                        R14 K60 [Enum.DominantAxis.Width]
      150 SETTABLEKS                       R14 R13 K57 ["DominantAxis"]
      152 CALL                             R11 2 1
      153 SETTABLEKS                       R11 R10 K61 ["Separator"]
      155 JUMPIFNOT                        R8 ; [+6]
      156 DUPTABLE                         R11 K63 [{"theme"}]
      157 GETUPVAL                         R12 9
      158 CALL                             R12 0 1
      159 SETTABLEKS                       R12 R11 K62 ["theme"]
      161 JUMP                             ; [+1]
      162 LOADNIL                          R11
      163 JUMPIFNOT                        R8 ; [+2]
      164 MOVE                             R12 R9
      165 JUMP                             ; [+1]
      166 MOVE                             R12 R10
      167 GETUPVAL                         R13 7
      168 CALL                             R13 0 1
      169 JUMPIFNOT                        R13 ; [+116]
      170 GETTABLEKS                       R13 R1 K22 ["ShowPreview"]
      172 JUMPIF                           R13 ; [+3]
      173 JUMPIF                           R7 ; [+2]
      174 LOADNIL                          R13
      175 RETURN                           R13 1
      176 GETUPVAL                         R13 3
      177 GETTABLEKS                       R13 R13 K25 ["createElement"]
      179 GETUPVAL                         R14 10
      180 LOADNIL                          R15
      181 DUPTABLE                         R16 K65 [{"Dialog"}]
      182 GETUPVAL                         R17 3
      183 GETTABLEKS                       R17 R17 K25 ["createElement"]
      185 GETUPVAL                         R18 11
      186 DUPTABLE                         R19 K80 [{["uri"], ["type"] = "Default", ["windowTitle"], ["showIndeterminateProgressIndicator"] = False, ["resizable"] = True, ["minSize"], ["isContentFullBleed"] = True, ["modal"], ["primaryAction"], ["secondaryAction"], ["escapeAction"]}]
      187 GETUPVAL                         R20 12
      188 SETTABLEKS                       R20 R19 K66 ["uri"]
      190 GETTABLEKS                       R20 R1 K81 ["Title"]
      192 SETTABLEKS                       R20 R19 K69 ["windowTitle"]
      194 GETIMPORT                        R20 K84 [Vector2.new]
      196 LOADN                            R21 800
      197 LOADN                            R22 650
      198 CALL                             R20 2 1
      199 SETTABLEKS                       R20 R19 K74 ["minSize"]
      201 GETUPVAL                         R21 13
      202 CALL                             R21 0 1
      203 NOT                              R20 R21
      204 SETTABLEKS                       R20 R19 K76 ["modal"]
      206 DUPTABLE                         R20 K88 [{"uri", "text", "disabled", "onActivated"}]
      207 GETUPVAL                         R21 14
      208 SETTABLEKS                       R21 R20 K66 ["uri"]
      210 LOADK                            R23 K12 ["Plugin"]
      211 LOADK                            R24 K14 ["Import"]
      212 NAMECALL                         R21 R2 K13 ["getText"]
      214 CALL                             R21 3 1
      215 SETTABLEKS                       R21 R20 K85 ["text"]
      217 NOT                              R21 R3
      218 SETTABLEKS                       R21 R20 K86 ["disabled"]
      220 GETTABLEKS                       R21 R0 K89 ["onImport"]
      222 SETTABLEKS                       R21 R20 K87 ["onActivated"]
      224 SETTABLEKS                       R20 R19 K77 ["primaryAction"]
      226 DUPTABLE                         R20 K90 [{"uri", "text", "onActivated"}]
      227 GETUPVAL                         R21 15
      228 SETTABLEKS                       R21 R20 K66 ["uri"]
      230 LOADK                            R23 K12 ["Plugin"]
      231 LOADK                            R24 K9 ["Close"]
      232 NAMECALL                         R21 R2 K13 ["getText"]
      234 CALL                             R21 3 1
      235 SETTABLEKS                       R21 R20 K85 ["text"]
      237 GETTABLEKS                       R21 R0 K20 ["onClose"]
      239 SETTABLEKS                       R21 R20 K87 ["onActivated"]
      241 SETTABLEKS                       R20 R19 K78 ["secondaryAction"]
      243 DUPTABLE                         R20 K91 [{"uri", "onClose"}]
      244 GETUPVAL                         R21 16
      245 SETTABLEKS                       R21 R20 K66 ["uri"]
      247 SETTABLEKS                       R5 R20 K20 ["onClose"]
      249 SETTABLEKS                       R20 R19 K79 ["escapeAction"]
      251 DUPTABLE                         R20 K93 [{"Stylizer"}]
      252 GETUPVAL                         R21 17
      253 GETTABLEKS                       R21 R21 K94 ["provide"]
      255 NEWTABLE                         R22 0 1
      257 GETTABLEKS                       R23 R1 K95 ["Theme"]
      259 SETLIST                          R22 R23 1 [1]
      261 DUPTABLE                         R23 K24 [{"Content"}]
      262 GETUPVAL                         R24 3
      263 GETTABLEKS                       R24 R24 K25 ["createElement"]
      265 LOADK                            R25 K96 ["Frame"]
      266 DUPTABLE                         R26 K99 [{["BackgroundTransparency"] = 1, ["Size"]}]
      267 GETIMPORT                        R27 K102 [UDim2.fromScale]
      269 LOADN                            R28 1
      270 LOADN                            R29 1
      271 CALL                             R27 2 1
      272 SETTABLEKS                       R27 R26 K98 ["Size"]
      274 MOVE                             R27 R12
      275 CALL                             R24 3 1
      276 SETTABLEKS                       R24 R23 K23 ["Content"]
      278 CALL                             R21 2 1
      279 SETTABLEKS                       R21 R20 K92 ["Stylizer"]
      281 CALL                             R17 3 1
      282 SETTABLEKS                       R17 R16 K64 ["Dialog"]
      284 CALL                             R13 3 -1
      285 RETURN                           R13 -1
      286 DUPTABLE                         R13 K104 [{"Root"}]
      287 GETUPVAL                         R14 3
      288 GETTABLEKS                       R14 R14 K25 ["createElement"]
      290 GETUPVAL                         R15 10
      291 MOVE                             R16 R11
      292 MOVE                             R17 R12
      293 CALL                             R14 3 1
      294 SETTABLEKS                       R14 R13 K103 ["Root"]
      296 GETUPVAL                         R14 3
      297 GETTABLEKS                       R14 R14 K25 ["createElement"]
      299 GETUPVAL                         R15 18
      300 DUPTABLE                         R16 K113 [{["Enabled"], ["MinContentSize"], ["Modal"], ["Resizable"] = True, ["Title"], ["Buttons"], ["OnClose"], ["OnButtonPressed"], ["Style"] = "FullBleed"}]
      301 GETTABLEKS                       R18 R1 K22 ["ShowPreview"]
      303 OR                               R17 R18 R7
      304 SETTABLEKS                       R17 R16 K105 ["Enabled"]
      306 GETIMPORT                        R17 K84 [Vector2.new]
      308 LOADN                            R18 800
      309 LOADN                            R19 650
      310 CALL                             R17 2 1
      311 SETTABLEKS                       R17 R16 K106 ["MinContentSize"]
      313 GETUPVAL                         R18 13
      314 CALL                             R18 0 1
      315 NOT                              R17 R18
      316 SETTABLEKS                       R17 R16 K107 ["Modal"]
      318 GETTABLEKS                       R17 R1 K81 ["Title"]
      320 SETTABLEKS                       R17 R16 K81 ["Title"]
      322 SETTABLEKS                       R4 R16 K109 ["Buttons"]
      324 SETTABLEKS                       R5 R16 K110 ["OnClose"]
      326 GETTABLEKS                       R17 R0 K114 ["onButtonPressed"]
      328 SETTABLEKS                       R17 R16 K111 ["OnButtonPressed"]
      330 MOVE                             R17 R13
      331 CALL                             R14 3 -1
      332 RETURN                           R14 -1

PROTO_6:
        0 NAMECALL                         R1 R0 K0 ["_connect"]
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_7:
        0 JUMPIFNOTEQKS                    R0 K0 ["ImportName"] ; [+11]
        2 GETUPVAL                         R1 0
        3 DUPTABLE                         R3 K2 [{"assetName"}]
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K0 ["ImportName"]
        7 SETTABLEKS                       R4 R3 K1 ["assetName"]
        9 NAMECALL                         R1 R1 K3 ["setState"]
       11 CALL                             R1 2 0
       12 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["ImportTree"]
        4 JUMPIFEQKNIL                     R1 ; [+11]
        6 GETTABLEKS                       R2 R1 K2 ["Changed"]
        8 NEWCLOSURE                       R4 P0
        9 CAPTURE                          VAL R0
       10 CAPTURE                          VAL R1
       11 NAMECALL                         R2 R2 K3 ["Connect"]
       13 CALL                             R2 2 1
       14 SETTABLEKS                       R2 R0 K4 ["_importNameChangedConnection"]
       16 RETURN                           R0 0

PROTO_9:
        0 NAMECALL                         R1 R0 K0 ["_disconnect"]
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_10:
        0 GETTABLEKS                       R1 R0 K0 ["_importNameChangedConnection"]
        2 JUMPIFNOT                        R1 ; [+8]
        3 GETTABLEKS                       R1 R0 K0 ["_importNameChangedConnection"]
        5 NAMECALL                         R1 R1 K1 ["Disconnect"]
        7 CALL                             R1 1 0
        8 LOADNIL                          R1
        9 SETTABLEKS                       R1 R0 K0 ["_importNameChangedConnection"]
       11 RETURN                           R0 0

PROTO_11:
        0 GETTABLEKS                       R3 R1 K0 ["ImportTree"]
        2 GETTABLEKS                       R4 R0 K1 ["props"]
        4 GETTABLEKS                       R4 R4 K0 ["ImportTree"]
        6 JUMPIFEQ                         R3 R4 ; [+7]
        8 NAMECALL                         R3 R0 K2 ["_disconnect"]
       10 CALL                             R3 1 0
       11 NAMECALL                         R3 R0 K3 ["_connect"]
       13 CALL                             R3 1 0
       14 RETURN                           R0 0

PROTO_12:
        0 DUPTABLE                         R2 K1 [{"assetName"}]
        1 GETTABLEKS                       R4 R0 K2 ["ImportTree"]
        3 JUMPIFNOT                        R4 ; [+5]
        4 GETTABLEKS                       R3 R0 K2 ["ImportTree"]
        6 GETTABLEKS                       R3 R3 K3 ["ImportName"]
        8 JUMP                             ; [+1]
        9 LOADNIL                          R3
       10 SETTABLEKS                       R3 R2 K0 ["assetName"]
       12 RETURN                           R2 1

PROTO_13:
        0 DUPTABLE                         R1 K9 [{"ImportTree", "AssetImportSession", "ImportDataCheckedCount", "ErrorNodeChecked", "HasInvalidPackageId", "ShowPreview", "PreviewLoading", "SessionQueue", "Filename"}]
        1 GETTABLEKS                       R2 R0 K10 ["Preview"]
        3 GETTABLEKS                       R2 R2 K11 ["importTree"]
        5 SETTABLEKS                       R2 R1 K0 ["ImportTree"]
        7 GETTABLEKS                       R2 R0 K10 ["Preview"]
        9 GETTABLEKS                       R2 R2 K12 ["assetImportSession"]
       11 SETTABLEKS                       R2 R1 K1 ["AssetImportSession"]
       13 GETTABLEKS                       R2 R0 K10 ["Preview"]
       15 GETTABLEKS                       R2 R2 K13 ["importDataCheckedCount"]
       17 SETTABLEKS                       R2 R1 K2 ["ImportDataCheckedCount"]
       19 GETTABLEKS                       R2 R0 K10 ["Preview"]
       21 GETTABLEKS                       R2 R2 K14 ["errorNodeChecked"]
       23 SETTABLEKS                       R2 R1 K3 ["ErrorNodeChecked"]
       25 GETTABLEKS                       R2 R0 K10 ["Preview"]
       27 GETTABLEKS                       R2 R2 K15 ["hasInvalidPackageId"]
       29 SETTABLEKS                       R2 R1 K4 ["HasInvalidPackageId"]
       31 GETTABLEKS                       R2 R0 K16 ["Dialogs"]
       33 GETTABLEKS                       R2 R2 K17 ["showPreview"]
       35 SETTABLEKS                       R2 R1 K5 ["ShowPreview"]
       37 GETTABLEKS                       R2 R0 K16 ["Dialogs"]
       39 GETTABLEKS                       R2 R2 K18 ["previewLoading"]
       41 SETTABLEKS                       R2 R1 K6 ["PreviewLoading"]
       43 GETTABLEKS                       R2 R0 K19 ["Sessions"]
       45 GETTABLEKS                       R2 R2 K20 ["sessionQueue"]
       47 SETTABLEKS                       R2 R1 K7 ["SessionQueue"]
       49 GETTABLEKS                       R2 R0 K10 ["Preview"]
       51 GETTABLEKS                       R2 R2 K21 ["filename"]
       53 SETTABLEKS                       R2 R1 K8 ["Filename"]
       55 RETURN                           R1 1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R1 0 -1
        3 CALL                             R0 -1 0
        4 RETURN                           R0 0

PROTO_15:
        0 DUPTABLE                         R1 K1 [{"ClosePreview"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["ClosePreview"]
        6 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["RoactCompat"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["RoactRodux"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["Foundation"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Packages"]
       39 GETTABLEKS                       R6 R6 K11 ["StudioFoundation"]
       41 CALL                             R5 1 1
       42 GETTABLEKS                       R6 R4 K12 ["Enums"]
       44 GETTABLEKS                       R6 R6 K13 ["IconSize"]
       46 GETTABLEKS                       R7 R3 K14 ["ContextServices"]
       48 GETTABLEKS                       R8 R7 K15 ["withContext"]
       50 GETTABLEKS                       R9 R7 K16 ["Localization"]
       52 GETTABLEKS                       R10 R5 K17 ["Components"]
       54 GETTABLEKS                       R10 R10 K18 ["FoundationProviderAdapter"]
       56 GETTABLEKS                       R11 R5 K17 ["Components"]
       58 GETTABLEKS                       R11 R11 K19 ["Dialog"]
       60 GETTABLEKS                       R12 R5 K20 ["Util"]
       62 GETTABLEKS                       R12 R12 K21 ["StudioUri"]
       64 GETTABLEKS                       R13 R3 K20 ["Util"]
       66 GETTABLEKS                       R14 R13 K22 ["StyleModifier"]
       68 GETTABLEKS                       R15 R3 K23 ["UI"]
       70 GETTABLEKS                       R16 R15 K24 ["Separator"]
       72 GETTABLEKS                       R17 R15 K25 ["StyledDialog"]
       74 GETIMPORT                        R18 K5 [require]
       76 GETTABLEKS                       R19 R0 K26 ["Src"]
       78 GETTABLEKS                       R19 R19 K17 ["Components"]
       80 GETTABLEKS                       R19 R19 K27 ["AssetImporterUI"]
       82 CALL                             R18 1 1
       83 GETIMPORT                        R19 K5 [require]
       85 GETTABLEKS                       R20 R0 K26 ["Src"]
       87 GETTABLEKS                       R20 R20 K28 ["Controllers"]
       89 GETTABLEKS                       R20 R20 K29 ["FileController"]
       91 CALL                             R19 1 1
       92 GETIMPORT                        R20 K5 [require]
       94 GETTABLEKS                       R21 R0 K26 ["Src"]
       96 GETTABLEKS                       R21 R21 K28 ["Controllers"]
       98 GETTABLEKS                       R21 R21 K30 ["UploadController"]
      100 CALL                             R20 1 1
      101 GETIMPORT                        R21 K5 [require]
      103 GETTABLEKS                       R22 R0 K26 ["Src"]
      105 GETTABLEKS                       R22 R22 K31 ["Thunks"]
      107 GETTABLEKS                       R22 R22 K32 ["ClosePreview"]
      109 CALL                             R21 1 1
      110 GETIMPORT                        R22 K5 [require]
      112 GETTABLEKS                       R23 R0 K26 ["Src"]
      114 GETTABLEKS                       R23 R23 K33 ["Utility"]
      116 GETTABLEKS                       R23 R23 K34 ["getStudioTheme"]
      118 CALL                             R22 1 1
      119 GETIMPORT                        R23 K5 [require]
      121 GETTABLEKS                       R24 R0 K26 ["Src"]
      123 GETTABLEKS                       R24 R24 K33 ["Utility"]
      125 GETTABLEKS                       R24 R24 K35 ["isAssetNameValid"]
      127 CALL                             R23 1 1
      128 GETIMPORT                        R24 K5 [require]
      130 GETTABLEKS                       R25 R0 K26 ["Src"]
      132 GETTABLEKS                       R25 R25 K36 ["Flags"]
      134 GETTABLEKS                       R25 R25 K37 ["getFFlagAssetImporterShowPreviewLoading"]
      136 CALL                             R24 1 1
      137 GETIMPORT                        R25 K5 [require]
      139 GETTABLEKS                       R26 R0 K26 ["Src"]
      141 GETTABLEKS                       R26 R26 K36 ["Flags"]
      143 GETTABLEKS                       R26 R26 K38 ["getFFlagAssetImporterStudioFoundationPreview"]
      145 CALL                             R25 1 1
      146 GETIMPORT                        R26 K5 [require]
      148 GETTABLEKS                       R27 R0 K26 ["Src"]
      150 GETTABLEKS                       R27 R27 K36 ["Flags"]
      152 GETTABLEKS                       R27 R27 K39 ["getFFlagDebugAssetImportPlugin"]
      154 CALL                             R26 1 1
      155 GETTABLEKS                       R27 R12 K40 ["fromWidget"]
      157 LOADK                            R28 K2 ["AssetImporter"]
      158 LOADK                            R29 K41 ["MeshImportDialog"]
      159 CALL                             R27 2 1
      160 GETTABLEKS                       R28 R12 K42 ["child"]
      162 MOVE                             R29 R27
      163 LOADK                            R30 K43 ["Close"]
      164 CALL                             R28 2 1
      165 GETTABLEKS                       R29 R12 K42 ["child"]
      167 MOVE                             R30 R27
      168 LOADK                            R31 K44 ["Import"]
      169 CALL                             R29 2 1
      170 GETTABLEKS                       R30 R12 K42 ["child"]
      172 MOVE                             R31 R27
      173 LOADK                            R32 K45 ["Escape"]
      174 CALL                             R30 2 1
      175 GETTABLEKS                       R31 R1 K46 ["PureComponent"]
      177 LOADK                            R33 K41 ["MeshImportDialog"]
      178 NAMECALL                         R31 R31 K47 ["extend"]
      180 CALL                             R31 2 1
      181 DUPCLOSURE                       R32 K48 [PROTO_0]
      182 CAPTURE                          VAL R23
      183 DUPCLOSURE                       R33 K49 [PROTO_4]
      184 SETTABLEKS                       R33 R31 K50 ["init"]
      186 DUPCLOSURE                       R33 K51 [PROTO_5]
      187 CAPTURE                          VAL R23
      188 CAPTURE                          VAL R14
      189 CAPTURE                          VAL R24
      190 CAPTURE                          VAL R1
      191 CAPTURE                          VAL R4
      192 CAPTURE                          VAL R6
      193 CAPTURE                          VAL R18
      194 CAPTURE                          VAL R25
      195 CAPTURE                          VAL R16
      196 CAPTURE                          VAL R22
      197 CAPTURE                          VAL R10
      198 CAPTURE                          VAL R11
      199 CAPTURE                          VAL R27
      200 CAPTURE                          VAL R26
      201 CAPTURE                          VAL R29
      202 CAPTURE                          VAL R28
      203 CAPTURE                          VAL R30
      204 CAPTURE                          VAL R7
      205 CAPTURE                          VAL R17
      206 SETTABLEKS                       R33 R31 K52 ["render"]
      208 DUPCLOSURE                       R33 K53 [PROTO_6]
      209 SETTABLEKS                       R33 R31 K54 ["didMount"]
      211 DUPCLOSURE                       R33 K55 [PROTO_8]
      212 SETTABLEKS                       R33 R31 K56 ["_connect"]
      214 DUPCLOSURE                       R33 K57 [PROTO_9]
      215 SETTABLEKS                       R33 R31 K58 ["willUnmount"]
      217 DUPCLOSURE                       R33 K59 [PROTO_10]
      218 SETTABLEKS                       R33 R31 K60 ["_disconnect"]
      220 DUPCLOSURE                       R33 K61 [PROTO_11]
      221 SETTABLEKS                       R33 R31 K62 ["didUpdate"]
      223 DUPCLOSURE                       R33 K63 [PROTO_12]
      224 SETTABLEKS                       R33 R31 K64 ["getDerivedStateFromProps"]
      226 MOVE                             R33 R8
      227 DUPTABLE                         R34 K66 [{"FileController", "UploadController", "Localization", "Plugin"}]
      228 SETTABLEKS                       R19 R34 K29 ["FileController"]
      230 SETTABLEKS                       R20 R34 K30 ["UploadController"]
      232 SETTABLEKS                       R9 R34 K16 ["Localization"]
      234 GETTABLEKS                       R35 R7 K65 ["Plugin"]
      236 SETTABLEKS                       R35 R34 K65 ["Plugin"]
      238 CALL                             R33 1 1
      239 MOVE                             R34 R31
      240 CALL                             R33 1 1
      241 MOVE                             R31 R33
      242 DUPCLOSURE                       R33 K67 [PROTO_13]
      243 DUPCLOSURE                       R34 K68 [PROTO_15]
      244 CAPTURE                          VAL R21
      245 GETTABLEKS                       R35 R2 K69 ["connect"]
      247 MOVE                             R36 R33
      248 MOVE                             R37 R34
      249 CALL                             R35 2 1
      250 MOVE                             R36 R31
      251 CALL                             R35 1 -1
      252 RETURN                           R35 -1
