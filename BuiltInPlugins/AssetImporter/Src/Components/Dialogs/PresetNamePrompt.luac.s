PROTO_0:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"currentText"}]
        2 SETTABLEKS                       R0 R3 K0 ["currentText"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["OnButtonPressed"]
        5 MOVE                             R2 R0
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K2 ["state"]
        9 GETTABLEKS                       R3 R3 K3 ["currentText"]
       11 CALL                             R1 2 0
       12 RETURN                           R0 0

PROTO_2:
        0 DUPTABLE                         R1 K3 [{[1], ["title"] = ""}]
        1 NAMECALL                         R2 R0 K4 ["_getInitialPresetName"]
        3 CALL                             R2 1 1
        4 SETTABLEKS                       R2 R1 K0 ["currentText"]
        6 SETTABLEKS                       R1 R0 K5 ["state"]
        8 NEWCLOSURE                       R1 P0
        9 CAPTURE                          VAL R0
       10 SETTABLEKS                       R1 R0 K6 ["onTextChanged"]
       12 NEWCLOSURE                       R1 P1
       13 CAPTURE                          VAL R0
       14 SETTABLEKS                       R1 R0 K7 ["onButtonPressed"]
       16 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Intent"]
        4 JUMPIFNOTEQKS                    R2 K2 ["Rename"] ; [+4]
        6 GETTABLEKS                       R2 R1 K3 ["CurrentPreset"]
        8 RETURN                           R2 1
        9 GETTABLEKS                       R2 R1 K4 ["PresetController"]
       11 NAMECALL                         R2 R2 K5 ["getAllPresets"]
       13 CALL                             R2 1 1
       14 GETTABLEKS                       R3 R1 K6 ["Localization"]
       16 LOADK                            R5 K7 ["Templates"]
       17 LOADK                            R6 K8 ["NewPreset"]
       18 NAMECALL                         R3 R3 K9 ["getText"]
       20 CALL                             R3 3 1
       21 GETTABLE                         R4 R2 R3
       22 JUMPIFNOTEQKNIL                  R4 ; [+2]
       24 RETURN                           R3 1
       25 LOADN                            R6 1
       26 GETUPVAL                         R7 0
       27 CALL                             R7 0 1
       28 ADDK                             R4 R7 K10 [1]
       29 LOADN                            R5 1
       30 FORNPREP                         R4
       31 LOADK                            R7 K11 ["%* %*"]
       32 MOVE                             R9 R3
       33 MOVE                             R10 R6
       34 NAMECALL                         R7 R7 K12 ["format"]
       36 CALL                             R7 3 1
       37 GETTABLE                         R8 R2 R7
       38 JUMPIFNOTEQKNIL                  R8 ; [+2]
       40 RETURN                           R7 1
       41 FORNLOOP                         R4
       42 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Localization"]
        4 GETTABLEKS                       R3 R1 K2 ["PresetController"]
        6 GETTABLEKS                       R4 R1 K3 ["Stylizer"]
        8 GETTABLEKS                       R4 R4 K4 ["PresetNamePrompt"]
       10 GETTABLEKS                       R7 R4 K5 ["LabelSize"]
       12 GETTABLEKS                       R7 R7 K6 ["X"]
       14 GETTABLEKS                       R7 R7 K7 ["Offset"]
       16 GETTABLEKS                       R8 R4 K8 ["TextboxSize"]
       18 GETTABLEKS                       R8 R8 K6 ["X"]
       20 GETTABLEKS                       R8 R8 K7 ["Offset"]
       22 ADD                              R6 R7 R8
       23 GETTABLEKS                       R7 R4 K9 ["Padding"]
       25 ADD                              R5 R6 R7
       26 GETTABLEKS                       R6 R0 K10 ["state"]
       28 GETTABLEKS                       R6 R6 K11 ["currentText"]
       30 NAMECALL                         R7 R3 K12 ["getNumPresetsRemaining"]
       32 CALL                             R7 1 1
       33 GETTABLEKS                       R9 R1 K13 ["Intent"]
       35 JUMPIFEQKS                       R9 K14 ["Create"] ; [+2]
       37 LOADB                            R8 0 +1
       38 LOADB                            R8 1
       39 LOADN                            R10 0
       40 JUMPIFLE                         R7 R10 ; [+2]
       42 LOADB                            R9 0 +1
       43 LOADB                            R9 1
       44 MOVE                             R12 R6
       45 NAMECALL                         R10 R3 K15 ["isLastImport"]
       47 CALL                             R10 2 1
       48 JUMPIF                           R10 ; [+4]
       49 MOVE                             R12 R6
       50 NAMECALL                         R10 R3 K16 ["isStudioDefault"]
       52 CALL                             R10 2 1
       53 LOADB                            R11 0
       54 NAMECALL                         R13 R3 K17 ["getAllPresets"]
       56 CALL                             R13 1 1
       57 GETTABLE                         R12 R13 R6
       58 JUMPIFEQKNIL                     R12 ; [+9]
       60 MOVE                             R11 R8
       61 JUMPIF                           R11 ; [+6]
       62 GETTABLEKS                       R12 R1 K18 ["CurrentPreset"]
       64 JUMPIFNOTEQ                      R6 R12 ; [+2]
       66 LOADB                            R11 0 +1
       67 LOADB                            R11 1
       68 LOADK                            R12 K19 [""]
       69 LOADB                            R13 0
       70 LOADB                            R14 0
       71 JUMPIFNOT                        R10 ; [+8]
       72 LOADK                            R17 K20 ["Templates"]
       73 LOADK                            R18 K21 ["OverwritingReservedName"]
       74 NAMECALL                         R15 R2 K22 ["getText"]
       76 CALL                             R15 3 1
       77 MOVE                             R12 R15
       78 LOADB                            R13 1
       79 JUMP                             ; [+34]
       80 JUMPIFNOT                        R11 ; [+8]
       81 LOADK                            R17 K20 ["Templates"]
       82 LOADK                            R18 K23 ["PresetNameOverwriteWarning"]
       83 NAMECALL                         R15 R2 K22 ["getText"]
       85 CALL                             R15 3 1
       86 MOVE                             R12 R15
       87 LOADB                            R14 1
       88 JUMP                             ; [+25]
       89 JUMPIFNOT                        R9 ; [+9]
       90 JUMPIFNOT                        R8 ; [+8]
       91 LOADK                            R17 K20 ["Templates"]
       92 LOADK                            R18 K24 ["TooManyPresets"]
       93 NAMECALL                         R15 R2 K22 ["getText"]
       95 CALL                             R15 3 1
       96 MOVE                             R12 R15
       97 LOADB                            R13 1
       98 JUMP                             ; [+15]
       99 JUMPIFNOT                        R8 ; [+14]
      100 LOADK                            R17 K20 ["Templates"]
      101 LOADK                            R18 K25 ["PresetsRemaining1"]
      102 DUPTABLE                         R19 K27 [{"presetsRemaining"}]
      103 FASTCALL1                        TOSTRING R7 ; [+3]
      104 MOVE                             R21 R7
      105 GETIMPORT                        R20 K29 [tostring]
      107 CALL                             R20 1 1
      108 SETTABLEKS                       R20 R19 K26 ["presetsRemaining"]
      110 NAMECALL                         R15 R2 K22 ["getText"]
      112 CALL                             R15 4 1
      113 MOVE                             R12 R15
      114 LOADNIL                          R15
      115 JUMPIFNOT                        R13 ; [+2]
      116 LOADK                            R15 K30 ["Error"]
      117 JUMP                             ; [+2]
      118 JUMPIFNOT                        R14 ; [+1]
      119 LOADK                            R15 K31 ["Warning"]
      120 GETUPVAL                         R16 0
      121 GETTABLEKS                       R16 R16 K32 ["createElement"]
      123 GETUPVAL                         R17 1
      124 DUPTABLE                         R18 K43 [{["AutomaticSize"], ["Size"], ["Text"], ["Style"], ["LayoutOrder"] = 2, ["TextWrapped"] = True, ["TextXAlignment"], ["TextYAlignment"]}]
      125 GETIMPORT                        R19 K46 [Enum.AutomaticSize.Y]
      127 SETTABLEKS                       R19 R18 K33 ["AutomaticSize"]
      129 GETIMPORT                        R19 K49 [UDim2.fromOffset]
      131 MOVE                             R20 R5
      132 LOADN                            R21 0
      133 CALL                             R19 2 1
      134 SETTABLEKS                       R19 R18 K34 ["Size"]
      136 SETTABLEKS                       R12 R18 K35 ["Text"]
      138 SETTABLEKS                       R15 R18 K36 ["Style"]
      140 GETIMPORT                        R19 K51 [Enum.TextXAlignment.Left]
      142 SETTABLEKS                       R19 R18 K41 ["TextXAlignment"]
      144 GETIMPORT                        R19 K53 [Enum.TextYAlignment.Top]
      146 SETTABLEKS                       R19 R18 K42 ["TextYAlignment"]
      148 CALL                             R16 2 -1
      149 RETURN                           R16 -1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onButtonPressed"]
        3 LOADK                            R1 K1 ["Save"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onButtonPressed"]
        3 LOADK                            R1 K1 ["Cancel"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Localization"]
        4 GETTABLEKS                       R3 R1 K2 ["PresetController"]
        6 GETTABLEKS                       R4 R1 K3 ["Stylizer"]
        8 GETTABLEKS                       R4 R4 K4 ["PresetNamePrompt"]
       10 GETTABLEKS                       R5 R4 K5 ["RenameMinContentSize"]
       12 GETTABLEKS                       R6 R1 K6 ["Intent"]
       14 JUMPIFNOTEQKS                    R6 K7 ["Create"] ; [+7]
       16 LOADK                            R9 K8 ["Templates"]
       17 LOADK                            R10 K9 ["WindowTitleNewPreset"]
       18 NAMECALL                         R7 R2 K10 ["getText"]
       20 CALL                             R7 3 1
       21 JUMP                             ; [+9]
       22 JUMPIFNOTEQKS                    R6 K11 ["Rename"] ; [+7]
       24 LOADK                            R9 K8 ["Templates"]
       25 LOADK                            R10 K12 ["WindowTitleRenamePreset"]
       26 NAMECALL                         R7 R2 K10 ["getText"]
       28 CALL                             R7 3 1
       29 JUMP                             ; [+1]
       30 LOADNIL                          R7
       31 GETTABLEKS                       R8 R0 K13 ["state"]
       33 GETTABLEKS                       R8 R8 K14 ["currentText"]
       35 NAMECALL                         R9 R3 K15 ["getNumPresetsRemaining"]
       37 CALL                             R9 1 1
       38 LOADN                            R11 0
       39 JUMPIFLE                         R9 R11 ; [+2]
       41 LOADB                            R10 0 +1
       42 LOADB                            R10 1
       43 NAMECALL                         R13 R3 K16 ["getAllPresets"]
       45 CALL                             R13 1 1
       46 GETTABLE                         R12 R13 R8
       47 JUMPIFNOTEQKNIL                  R12 ; [+2]
       49 LOADB                            R11 0 +1
       50 LOADB                            R11 1
       51 LOADB                            R12 0
       52 JUMPIFNOTEQKS                    R6 K7 ["Create"] ; [+2]
       54 MOVE                             R12 R10
       55 JUMPIFNOTEQKS                    R6 K7 ["Create"] ; [+4]
       57 JUMPIFNOT                        R10 ; [+2]
       58 JUMPIFNOT                        R11 ; [+1]
       59 LOADB                            R12 0
       60 MOVE                             R15 R8
       61 NAMECALL                         R13 R3 K17 ["isLastImport"]
       63 CALL                             R13 2 1
       64 JUMPIF                           R13 ; [+5]
       65 MOVE                             R15 R8
       66 NAMECALL                         R13 R3 K18 ["isStudioDefault"]
       68 CALL                             R13 2 1
       69 JUMPIFNOT                        R13 ; [+1]
       70 LOADB                            R12 1
       71 GETIMPORT                        R13 K21 [utf8.len]
       73 MOVE                             R14 R8
       74 CALL                             R13 1 1
       75 GETUPVAL                         R14 0
       76 CALL                             R14 0 1
       77 JUMPIFLT                         R14 R13 ; [+8]
       79 GETIMPORT                        R13 K21 [utf8.len]
       81 MOVE                             R14 R8
       82 CALL                             R13 1 1
       83 LOADN                            R14 1
       84 JUMPIFNOTLT                      R13 R14 ; [+2]
       86 LOADB                            R12 1
       87 DUPTABLE                         R13 K23 [{"Pane"}]
       88 GETUPVAL                         R14 1
       89 GETTABLEKS                       R14 R14 K24 ["createElement"]
       91 GETUPVAL                         R15 2
       92 DUPTABLE                         R16 K29 [{"Layout", "VerticalAlignment", "Spacing", "Size"}]
       93 GETIMPORT                        R17 K33 [Enum.FillDirection.Vertical]
       95 SETTABLEKS                       R17 R16 K25 ["Layout"]
       97 GETIMPORT                        R17 K35 [Enum.VerticalAlignment.Top]
       99 SETTABLEKS                       R17 R16 K26 ["VerticalAlignment"]
      101 GETTABLEKS                       R17 R4 K36 ["Padding"]
      103 SETTABLEKS                       R17 R16 K27 ["Spacing"]
      105 GETIMPORT                        R17 K39 [UDim2.fromScale]
      107 LOADN                            R18 1
      108 LOADN                            R19 1
      109 CALL                             R17 2 1
      110 SETTABLEKS                       R17 R16 K28 ["Size"]
      112 DUPTABLE                         R17 K42 [{"TextBox", "Message"}]
      113 GETUPVAL                         R18 1
      114 GETTABLEKS                       R18 R18 K24 ["createElement"]
      116 GETUPVAL                         R19 2
      117 DUPTABLE                         R20 K46 [{["AutomaticSize"], ["Layout"], ["VerticalAlignment"], ["Size"], ["LayoutOrder"] = 1, ["Spacing"]}]
      118 GETIMPORT                        R21 K48 [Enum.AutomaticSize.XY]
      120 SETTABLEKS                       R21 R20 K43 ["AutomaticSize"]
      122 GETIMPORT                        R21 K50 [Enum.FillDirection.Horizontal]
      124 SETTABLEKS                       R21 R20 K25 ["Layout"]
      126 GETIMPORT                        R21 K35 [Enum.VerticalAlignment.Top]
      128 SETTABLEKS                       R21 R20 K26 ["VerticalAlignment"]
      130 GETTABLEKS                       R21 R4 K51 ["TextboxSize"]
      132 SETTABLEKS                       R21 R20 K28 ["Size"]
      134 GETTABLEKS                       R21 R4 K36 ["Padding"]
      136 SETTABLEKS                       R21 R20 K27 ["Spacing"]
      138 DUPTABLE                         R21 K54 [{"Label", "Input"}]
      139 GETUPVAL                         R22 1
      140 GETTABLEKS                       R22 R22 K24 ["createElement"]
      142 GETUPVAL                         R23 3
      143 DUPTABLE                         R24 K57 [{["Text"], ["TextXAlignment"], ["Size"], ["LayoutOrder"] = 1}]
      144 GETTABLEKS                       R25 R0 K0 ["props"]
      146 GETTABLEKS                       R25 R25 K1 ["Localization"]
      148 LOADK                            R27 K58 ["Properties"]
      149 LOADK                            R28 K59 ["ImportName"]
      150 NAMECALL                         R25 R25 K10 ["getText"]
      152 CALL                             R25 3 1
      153 SETTABLEKS                       R25 R24 K55 ["Text"]
      155 GETIMPORT                        R25 K61 [Enum.TextXAlignment.Left]
      157 SETTABLEKS                       R25 R24 K56 ["TextXAlignment"]
      159 GETTABLEKS                       R25 R4 K62 ["LabelSize"]
      161 SETTABLEKS                       R25 R24 K28 ["Size"]
      163 CALL                             R22 2 1
      164 SETTABLEKS                       R22 R21 K52 ["Label"]
      166 GETUPVAL                         R22 1
      167 GETTABLEKS                       R22 R22 K24 ["createElement"]
      169 GETUPVAL                         R23 4
      170 DUPTABLE                         R24 K66 [{["Text"], ["MaxLength"], ["LayoutOrder"] = 2, ["OnTextChanged"], ["Size"]}]
      171 GETTABLEKS                       R25 R0 K13 ["state"]
      173 GETTABLEKS                       R25 R25 K14 ["currentText"]
      175 SETTABLEKS                       R25 R24 K55 ["Text"]
      177 GETUPVAL                         R25 0
      178 CALL                             R25 0 1
      179 SETTABLEKS                       R25 R24 K63 ["MaxLength"]
      181 GETTABLEKS                       R25 R0 K67 ["onTextChanged"]
      183 SETTABLEKS                       R25 R24 K65 ["OnTextChanged"]
      185 GETTABLEKS                       R25 R4 K51 ["TextboxSize"]
      187 SETTABLEKS                       R25 R24 K28 ["Size"]
      189 CALL                             R22 2 1
      190 SETTABLEKS                       R22 R21 K53 ["Input"]
      192 CALL                             R18 3 1
      193 SETTABLEKS                       R18 R17 K40 ["TextBox"]
      195 NAMECALL                         R18 R0 K68 ["_createMessage"]
      197 CALL                             R18 1 1
      198 SETTABLEKS                       R18 R17 K41 ["Message"]
      200 CALL                             R14 3 1
      201 SETTABLEKS                       R14 R13 K22 ["Pane"]
      203 GETUPVAL                         R14 5
      204 CALL                             R14 0 1
      205 JUMPIFNOT                        R14 ; [+88]
      206 GETUPVAL                         R14 1
      207 GETTABLEKS                       R14 R14 K24 ["createElement"]
      209 GETUPVAL                         R15 6
      210 DUPTABLE                         R16 K80 [{["uri"], ["type"] = "Default", ["title"] = , ["windowTitle"], ["modal"], ["width"], ["primaryAction"], ["secondaryAction"], ["escapeAction"]}]
      211 GETUPVAL                         R17 7
      212 SETTABLEKS                       R17 R16 K69 ["uri"]
      214 SETTABLEKS                       R7 R16 K74 ["windowTitle"]
      216 GETUPVAL                         R18 8
      217 CALL                             R18 0 1
      218 NOT                              R17 R18
      219 SETTABLEKS                       R17 R16 K75 ["modal"]
      221 GETTABLEKS                       R18 R5 K82 ["X"]
      223 ADDK                             R17 R18 K81 [40]
      224 SETTABLEKS                       R17 R16 K76 ["width"]
      226 DUPTABLE                         R17 K86 [{"uri", "text", "disabled", "onActivated"}]
      227 GETUPVAL                         R18 9
      228 SETTABLEKS                       R18 R17 K69 ["uri"]
      230 LOADK                            R20 K87 ["Plugin"]
      231 LOADK                            R21 K88 ["Save"]
      232 NAMECALL                         R18 R2 K10 ["getText"]
      234 CALL                             R18 3 1
      235 SETTABLEKS                       R18 R17 K83 ["text"]
      237 SETTABLEKS                       R12 R17 K84 ["disabled"]
      239 NEWCLOSURE                       R18 P0
      240 CAPTURE                          VAL R0
      241 SETTABLEKS                       R18 R17 K85 ["onActivated"]
      243 SETTABLEKS                       R17 R16 K77 ["primaryAction"]
      245 DUPTABLE                         R17 K89 [{"uri", "text", "onActivated"}]
      246 GETUPVAL                         R18 10
      247 SETTABLEKS                       R18 R17 K69 ["uri"]
      249 LOADK                            R20 K87 ["Plugin"]
      250 LOADK                            R21 K90 ["Cancel"]
      251 NAMECALL                         R18 R2 K10 ["getText"]
      253 CALL                             R18 3 1
      254 SETTABLEKS                       R18 R17 K83 ["text"]
      256 NEWCLOSURE                       R18 P1
      257 CAPTURE                          VAL R0
      258 SETTABLEKS                       R18 R17 K85 ["onActivated"]
      260 SETTABLEKS                       R17 R16 K78 ["secondaryAction"]
      262 DUPTABLE                         R17 K92 [{"uri", "onClose"}]
      263 GETUPVAL                         R18 11
      264 SETTABLEKS                       R18 R17 K69 ["uri"]
      266 GETTABLEKS                       R18 R1 K93 ["OnClose"]
      268 SETTABLEKS                       R18 R17 K91 ["onClose"]
      270 SETTABLEKS                       R17 R16 K79 ["escapeAction"]
      272 DUPTABLE                         R17 K95 [{"Contents"}]
      273 GETUPVAL                         R18 1
      274 GETTABLEKS                       R18 R18 K24 ["createElement"]
      276 LOADK                            R19 K96 ["Frame"]
      277 DUPTABLE                         R20 K98 [{["BackgroundTransparency"] = 1, ["Size"]}]
      278 GETIMPORT                        R21 K100 [UDim2.new]
      280 LOADN                            R22 1
      281 LOADN                            R23 0
      282 LOADN                            R24 0
      283 GETTABLEKS                       R25 R5 K101 ["Y"]
      285 CALL                             R21 4 1
      286 SETTABLEKS                       R21 R20 K28 ["Size"]
      288 MOVE                             R21 R13
      289 CALL                             R18 3 1
      290 SETTABLEKS                       R18 R17 K94 ["Contents"]
      292 CALL                             R14 3 -1
      293 RETURN                           R14 -1
      294 GETUPVAL                         R14 1
      295 GETTABLEKS                       R14 R14 K24 ["createElement"]
      297 GETUPVAL                         R15 12
      298 DUPTABLE                         R16 K108 [{"Title", "MinContentSize", "Buttons", "OnButtonPressed", "OnClose", "ButtonHorizontalAlignment", "Modal"}]
      299 SETTABLEKS                       R7 R16 K102 ["Title"]
      301 SETTABLEKS                       R5 R16 K103 ["MinContentSize"]
      303 NEWTABLE                         R17 0 2
      305 DUPTABLE                         R18 K110 [{["Key"] = "Cancel", ["Text"]}]
      306 LOADK                            R21 K87 ["Plugin"]
      307 LOADK                            R22 K90 ["Cancel"]
      308 NAMECALL                         R19 R2 K10 ["getText"]
      310 CALL                             R19 3 1
      311 SETTABLEKS                       R19 R18 K55 ["Text"]
      313 DUPTABLE                         R19 K112 [{["Key"] = "Save", ["Text"], ["StyleModifier"]}]
      314 LOADK                            R22 K87 ["Plugin"]
      315 LOADK                            R23 K88 ["Save"]
      316 NAMECALL                         R20 R2 K10 ["getText"]
      318 CALL                             R20 3 1
      319 SETTABLEKS                       R20 R19 K55 ["Text"]
      321 JUMPIFNOT                        R12 ; [+4]
      322 GETUPVAL                         R20 13
      323 GETTABLEKS                       R20 R20 K113 ["Disabled"]
      325 JUMP                             ; [+1]
      326 LOADNIL                          R20
      327 SETTABLEKS                       R20 R19 K111 ["StyleModifier"]
      329 SETLIST                          R17 R18 2 [1]
      331 SETTABLEKS                       R17 R16 K104 ["Buttons"]
      333 GETTABLEKS                       R17 R0 K114 ["onButtonPressed"]
      335 SETTABLEKS                       R17 R16 K105 ["OnButtonPressed"]
      337 GETTABLEKS                       R17 R1 K93 ["OnClose"]
      339 SETTABLEKS                       R17 R16 K93 ["OnClose"]
      341 GETIMPORT                        R17 K117 [Enum.HorizontalAlignment.Center]
      343 SETTABLEKS                       R17 R16 K106 ["ButtonHorizontalAlignment"]
      345 GETUPVAL                         R18 8
      346 CALL                             R18 0 1
      347 NOT                              R17 R18
      348 SETTABLEKS                       R17 R16 K107 ["Modal"]
      350 MOVE                             R17 R13
      351 CALL                             R14 3 -1
      352 RETURN                           R14 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["RoactCompat"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["Components"]
       30 GETTABLEKS                       R4 R4 K11 ["Dialog"]
       32 GETTABLEKS                       R5 R3 K12 ["Util"]
       34 GETTABLEKS                       R5 R5 K13 ["StudioUri"]
       36 GETTABLEKS                       R6 R1 K14 ["ContextServices"]
       38 GETTABLEKS                       R7 R6 K15 ["withContext"]
       40 GETTABLEKS                       R8 R6 K16 ["Stylizer"]
       42 GETTABLEKS                       R9 R6 K17 ["Localization"]
       44 GETTABLEKS                       R10 R1 K18 ["UI"]
       46 GETTABLEKS                       R11 R10 K19 ["Pane"]
       48 GETTABLEKS                       R12 R10 K20 ["TextInput"]
       50 GETTABLEKS                       R13 R10 K21 ["StyledDialog"]
       52 GETTABLEKS                       R14 R10 K22 ["TextLabel"]
       54 GETTABLEKS                       R15 R1 K12 ["Util"]
       56 GETTABLEKS                       R15 R15 K23 ["StyleModifier"]
       58 GETIMPORT                        R16 K5 [require]
       60 GETTABLEKS                       R17 R0 K24 ["Src"]
       62 GETTABLEKS                       R17 R17 K25 ["Controllers"]
       64 GETTABLEKS                       R17 R17 K26 ["PresetController"]
       66 CALL                             R16 1 1
       67 GETIMPORT                        R17 K5 [require]
       69 GETTABLEKS                       R18 R0 K24 ["Src"]
       71 GETTABLEKS                       R18 R18 K27 ["Flags"]
       73 GETTABLEKS                       R18 R18 K28 ["getFIntAssetImportMaxPresetNameLength"]
       75 CALL                             R17 1 1
       76 GETIMPORT                        R18 K5 [require]
       78 GETTABLEKS                       R19 R0 K24 ["Src"]
       80 GETTABLEKS                       R19 R19 K27 ["Flags"]
       82 GETTABLEKS                       R19 R19 K29 ["getFIntAssetImportMaxPresetCount"]
       84 CALL                             R18 1 1
       85 GETIMPORT                        R19 K5 [require]
       87 GETTABLEKS                       R20 R0 K24 ["Src"]
       89 GETTABLEKS                       R20 R20 K27 ["Flags"]
       91 GETTABLEKS                       R20 R20 K30 ["getFFlagDebugAssetImportPlugin"]
       93 CALL                             R19 1 1
       94 GETIMPORT                        R20 K5 [require]
       96 GETTABLEKS                       R21 R0 K24 ["Src"]
       98 GETTABLEKS                       R21 R21 K27 ["Flags"]
      100 GETTABLEKS                       R21 R21 K31 ["getFFlagAssetImporterMigrateStyledDialog"]
      102 CALL                             R20 1 1
      103 GETTABLEKS                       R21 R5 K32 ["fromWidget"]
      105 LOADK                            R22 K2 ["AssetImporter"]
      106 LOADK                            R23 K33 ["PresetNamePrompt"]
      107 CALL                             R21 2 1
      108 GETTABLEKS                       R22 R5 K34 ["child"]
      110 MOVE                             R23 R21
      111 LOADK                            R24 K35 ["Cancel"]
      112 CALL                             R22 2 1
      113 GETTABLEKS                       R23 R5 K34 ["child"]
      115 MOVE                             R24 R21
      116 LOADK                            R25 K36 ["Save"]
      117 CALL                             R23 2 1
      118 GETTABLEKS                       R24 R5 K34 ["child"]
      120 MOVE                             R25 R21
      121 LOADK                            R26 K37 ["Escape"]
      122 CALL                             R24 2 1
      123 GETTABLEKS                       R25 R2 K38 ["PureComponent"]
      125 LOADK                            R27 K33 ["PresetNamePrompt"]
      126 NAMECALL                         R25 R25 K39 ["extend"]
      128 CALL                             R25 2 1
      129 DUPCLOSURE                       R26 K40 [PROTO_2]
      130 SETTABLEKS                       R26 R25 K41 ["init"]
      132 DUPCLOSURE                       R26 K42 [PROTO_3]
      133 CAPTURE                          VAL R18
      134 SETTABLEKS                       R26 R25 K43 ["_getInitialPresetName"]
      136 DUPCLOSURE                       R26 K44 [PROTO_4]
      137 CAPTURE                          VAL R2
      138 CAPTURE                          VAL R14
      139 SETTABLEKS                       R26 R25 K45 ["_createMessage"]
      141 DUPCLOSURE                       R26 K46 [PROTO_7]
      142 CAPTURE                          VAL R17
      143 CAPTURE                          VAL R2
      144 CAPTURE                          VAL R11
      145 CAPTURE                          VAL R14
      146 CAPTURE                          VAL R12
      147 CAPTURE                          VAL R20
      148 CAPTURE                          VAL R4
      149 CAPTURE                          VAL R21
      150 CAPTURE                          VAL R19
      151 CAPTURE                          VAL R23
      152 CAPTURE                          VAL R22
      153 CAPTURE                          VAL R24
      154 CAPTURE                          VAL R13
      155 CAPTURE                          VAL R15
      156 SETTABLEKS                       R26 R25 K47 ["render"]
      158 MOVE                             R26 R7
      159 DUPTABLE                         R27 K48 [{"Stylizer", "Localization", "PresetController"}]
      160 SETTABLEKS                       R8 R27 K16 ["Stylizer"]
      162 SETTABLEKS                       R9 R27 K17 ["Localization"]
      164 SETTABLEKS                       R16 R27 K26 ["PresetController"]
      166 CALL                             R26 1 1
      167 MOVE                             R27 R25
      168 CALL                             R26 1 1
      169 MOVE                             R25 R26
      170 RETURN                           R25 1
