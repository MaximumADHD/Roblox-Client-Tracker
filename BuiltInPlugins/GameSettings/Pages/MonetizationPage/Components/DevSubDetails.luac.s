PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["state"]
        3 GETTABLEKS                       R0 R0 K1 ["isNameDirty"]
        5 JUMPIF                           R0 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R0 0
        8 GETTABLEKS                       R0 R0 K2 ["props"]
       10 GETTABLEKS                       R0 R0 K3 ["ModerateDevSub"]
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K2 ["props"]
       15 GETTABLEKS                       R1 R1 K4 ["DeveloperSubscription"]
       17 CALL                             R0 1 0
       18 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["props"]
        3 GETTABLEKS                       R2 R2 K1 ["DeveloperSubscription"]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K0 ["props"]
        8 GETTABLEKS                       R3 R3 K2 ["SetDevSubKey"]
       10 GETTABLEKS                       R4 R2 K3 ["Key"]
       12 MOVE                             R5 R0
       13 MOVE                             R6 R1
       14 CALL                             R3 3 0
       15 SETTABLE                         R1 R2 R0
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K0 ["props"]
       19 GETTABLEKS                       R3 R3 K4 ["OnDeveloperSubscriptionChanged"]
       21 MOVE                             R4 R2
       22 CALL                             R3 1 0
       23 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onKeyChanged"]
        3 LOADK                            R2 K1 ["Name"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K2 ["state"]
        9 GETTABLEKS                       R1 R1 K3 ["isNameDirty"]
       11 JUMPIF                           R1 ; [+5]
       12 GETUPVAL                         R1 0
       13 DUPTABLE                         R3 K5 [{["isNameDirty"] = True}]
       14 NAMECALL                         R1 R1 K6 ["setState"]
       16 CALL                             R1 2 0
       17 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["CheckName"]
        3 CALL                             R1 0 0
        4 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onKeyChanged"]
        3 LOADK                            R2 K1 ["Price"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onKeyChanged"]
        3 LOADK                            R2 K1 ["Image"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onKeyChanged"]
        3 LOADK                            R2 K1 ["Prepaid"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["OnEditFinished"]
        5 LOADB                            R1 0
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Localization"]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K2 ["PromptForGameIcon"]
        8 GETUPVAL                         R2 0
        9 MOVE                             R3 R0
       10 CALL                             R1 2 1
       11 JUMPIFNOT                        R1 ; [+5]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K3 ["onImageChanged"]
       15 MOVE                             R3 R1
       16 CALL                             R2 1 0
       17 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["DeveloperSubscription"]
        5 GETTABLEKS                       R0 R0 K2 ["IsNew"]
        7 JUMPIFNOT                        R0 ; [+16]
        8 GETUPVAL                         R0 0
        9 GETTABLEKS                       R0 R0 K0 ["props"]
       11 GETTABLEKS                       R0 R0 K3 ["OnDevSubDeleted"]
       13 GETUPVAL                         R1 0
       14 GETTABLEKS                       R1 R1 K0 ["props"]
       16 GETTABLEKS                       R1 R1 K1 ["DeveloperSubscription"]
       18 CALL                             R0 1 0
       19 GETUPVAL                         R0 0
       20 GETTABLEKS                       R0 R0 K4 ["onBackButtonActivated"]
       22 CALL                             R0 0 0
       23 RETURN                           R0 0
       24 GETUPVAL                         R0 0
       25 GETTABLEKS                       R0 R0 K0 ["props"]
       27 GETTABLEKS                       R0 R0 K5 ["Localization"]
       29 GETUPVAL                         R1 0
       30 GETTABLEKS                       R1 R1 K0 ["props"]
       32 GETTABLEKS                       R1 R1 K6 ["Dialog"]
       34 DUPTABLE                         R2 K11 [{"Title", "Header", "Description", "Buttons"}]
       35 LOADK                            R5 K12 ["General"]
       36 LOADK                            R6 K13 ["DevSubsDeleteTitle"]
       37 NAMECALL                         R3 R0 K14 ["getText"]
       39 CALL                             R3 3 1
       40 SETTABLEKS                       R3 R2 K7 ["Title"]
       42 LOADK                            R5 K12 ["General"]
       43 LOADK                            R6 K15 ["DevSubsDeleteHeader"]
       44 NAMECALL                         R3 R0 K14 ["getText"]
       46 CALL                             R3 3 1
       47 SETTABLEKS                       R3 R2 K8 ["Header"]
       49 LOADK                            R5 K12 ["General"]
       50 LOADK                            R6 K16 ["DevSubsDeleteDescription"]
       51 NAMECALL                         R3 R0 K14 ["getText"]
       53 CALL                             R3 3 1
       54 SETTABLEKS                       R3 R2 K9 ["Description"]
       56 NEWTABLE                         R3 0 2
       58 LOADK                            R6 K12 ["General"]
       59 LOADK                            R7 K17 ["ButtonCancel"]
       60 NAMECALL                         R4 R0 K14 ["getText"]
       62 CALL                             R4 3 1
       63 LOADK                            R7 K12 ["General"]
       64 LOADK                            R8 K18 ["DevSubsDeleteConfirm"]
       65 NAMECALL                         R5 R0 K14 ["getText"]
       67 CALL                             R5 3 -1
       68 SETLIST                          R3 R4 -1 [1]
       70 SETTABLEKS                       R3 R2 K10 ["Buttons"]
       72 GETTABLEKS                       R3 R1 K19 ["showDialog"]
       74 GETUPVAL                         R4 1
       75 MOVE                             R5 R2
       76 CALL                             R3 2 1
       77 NAMECALL                         R3 R3 K20 ["await"]
       79 CALL                             R3 1 1
       80 JUMPIFNOT                        R3 ; [+11]
       81 GETUPVAL                         R4 0
       82 GETTABLEKS                       R4 R4 K0 ["props"]
       84 GETTABLEKS                       R4 R4 K3 ["OnDevSubDeleted"]
       86 GETUPVAL                         R5 0
       87 GETTABLEKS                       R5 R5 K0 ["props"]
       89 GETTABLEKS                       R5 R5 K1 ["DeveloperSubscription"]
       91 CALL                             R4 1 0
       92 RETURN                           R0 0

PROTO_10:
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          VAL R0
        5 SETTABLEKS                       R1 R0 K4 ["CheckName"]
        7 NEWCLOSURE                       R1 P1
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R1 R0 K5 ["onKeyChanged"]
       11 NEWCLOSURE                       R1 P2
       12 CAPTURE                          VAL R0
       13 SETTABLEKS                       R1 R0 K6 ["onNameChanged"]
       15 NEWCLOSURE                       R1 P3
       16 CAPTURE                          VAL R0
       17 SETTABLEKS                       R1 R0 K7 ["onNameFocusChanged"]
       19 NEWCLOSURE                       R1 P4
       20 CAPTURE                          VAL R0
       21 SETTABLEKS                       R1 R0 K8 ["onPriceChanged"]
       23 NEWCLOSURE                       R1 P5
       24 CAPTURE                          VAL R0
       25 SETTABLEKS                       R1 R0 K9 ["onImageChanged"]
       27 NEWCLOSURE                       R1 P6
       28 CAPTURE                          VAL R0
       29 SETTABLEKS                       R1 R0 K10 ["onPrepaidChanged"]
       31 NEWCLOSURE                       R1 P7
       32 CAPTURE                          VAL R0
       33 SETTABLEKS                       R1 R0 K11 ["onBackButtonActivated"]
       35 NEWCLOSURE                       R1 P8
       36 CAPTURE                          VAL R0
       37 CAPTURE                          UPVAL U0
       38 SETTABLEKS                       R1 R0 K12 ["setImage"]
       40 NEWCLOSURE                       R1 P9
       41 CAPTURE                          VAL R0
       42 CAPTURE                          UPVAL U1
       43 SETTABLEKS                       R1 R0 K13 ["onDeleteClicked"]
       45 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onBackButtonActivated"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["Id"]
        4 NAMECALL                         R0 R0 K1 ["CopyToClipboard"]
        6 CALL                             R0 2 0
        7 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onPrepaidChanged"]
        3 GETTABLEKS                       R2 R0 K1 ["Id"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_14:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["DeveloperSubscription"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["ModeratedDevSub"]
        8 GETTABLEKS                       R3 R0 K0 ["props"]
       10 GETTABLEKS                       R3 R3 K3 ["DevSubErrors"]
       12 GETTABLEKS                       R4 R0 K0 ["props"]
       14 GETTABLEKS                       R4 R4 K4 ["Stylizer"]
       16 GETTABLEKS                       R5 R0 K0 ["props"]
       18 GETTABLEKS                       R5 R5 K5 ["Localization"]
       20 GETTABLEKS                       R6 R1 K6 ["IsNew"]
       22 JUMPIF                           R6 ; [+2]
       23 GETTABLEKS                       R6 R1 K7 ["Active"]
       25 GETTABLEKS                       R7 R1 K6 ["IsNew"]
       27 GETUPVAL                         R8 0
       28 GETTABLEKS                       R8 R8 K8 ["new"]
       30 CALL                             R8 0 1
       31 LOADNIL                          R9
       32 LOADNIL                          R10
       33 LOADNIL                          R11
       34 JUMPIFNOT                        R6 ; [+76]
       35 GETTABLEKS                       R12 R3 K9 ["Name"]
       37 JUMPIFNOT                        R12 ; [+29]
       38 GETTABLEKS                       R12 R3 K9 ["Name"]
       40 GETTABLEKS                       R12 R12 K10 ["Empty"]
       42 JUMPIFNOT                        R12 ; [+7]
       43 LOADK                            R14 K11 ["General"]
       44 LOADK                            R15 K12 ["ErrorNameEmpty"]
       45 NAMECALL                         R12 R5 K13 ["getText"]
       47 CALL                             R12 3 1
       48 MOVE                             R9 R12
       49 JUMP                             ; [+17]
       50 GETTABLEKS                       R12 R3 K9 ["Name"]
       52 GETTABLEKS                       R12 R12 K14 ["Moderated"]
       54 JUMPIFNOT                        R12 ; [+12]
       55 JUMPIFNOT                        R2 ; [+11]
       56 LOADK                            R14 K11 ["General"]
       57 LOADK                            R15 K15 ["ErrorDevSubFiltered"]
       58 DUPTABLE                         R16 K17 [{"filteredText"}]
       59 GETTABLEKS                       R17 R2 K18 ["filteredName"]
       61 SETTABLEKS                       R17 R16 K16 ["filteredText"]
       63 NAMECALL                         R12 R5 K13 ["getText"]
       65 CALL                             R12 4 1
       66 MOVE                             R9 R12
       67 GETTABLEKS                       R12 R1 K6 ["IsNew"]
       69 JUMPIFNOT                        R12 ; [+32]
       70 GETTABLEKS                       R12 R3 K19 ["Price"]
       72 JUMPIFNOT                        R12 ; [+29]
       73 GETTABLEKS                       R12 R3 K19 ["Price"]
       75 GETTABLEKS                       R12 R12 K20 ["NotANumber"]
       77 JUMPIFNOT                        R12 ; [+7]
       78 LOADK                            R14 K11 ["General"]
       79 LOADK                            R15 K21 ["ErrorDevSubInvalidPrice"]
       80 NAMECALL                         R12 R5 K13 ["getText"]
       82 CALL                             R12 3 1
       83 MOVE                             R10 R12
       84 JUMP                             ; [+17]
       85 GETUPVAL                         R12 1
       86 JUMPIFNOT                        R12 ; [+15]
       87 GETTABLEKS                       R12 R3 K19 ["Price"]
       89 GETTABLEKS                       R12 R12 K22 ["AboveMaxRobuxAmount"]
       91 JUMPIFNOT                        R12 ; [+10]
       92 LOADK                            R14 K11 ["General"]
       93 LOADK                            R15 K23 ["ErrorDevSubMaxPrice"]
       94 DUPTABLE                         R16 K25 [{"maxRobuxAmount"}]
       95 GETUPVAL                         R17 1
       96 SETTABLEKS                       R17 R16 K24 ["maxRobuxAmount"]
       98 NAMECALL                         R12 R5 K13 ["getText"]
      100 CALL                             R12 4 1
      101 MOVE                             R10 R12
      102 GETTABLEKS                       R12 R3 K26 ["Image"]
      104 JUMPIFNOT                        R12 ; [+6]
      105 LOADK                            R14 K11 ["General"]
      106 LOADK                            R15 K27 ["ErrorImageRequired"]
      107 NAMECALL                         R12 R5 K13 ["getText"]
      109 CALL                             R12 3 1
      110 MOVE                             R11 R12
      111 NEWTABLE                         R12 0 2
      113 DUPTABLE                         R13 K31 [{["Id"] = 6, ["Label"]}]
      114 LOADK                            R16 K11 ["General"]
      115 LOADK                            R17 K32 ["DevSubsDuration6Months"]
      116 NAMECALL                         R14 R5 K13 ["getText"]
      118 CALL                             R14 3 1
      119 SETTABLEKS                       R14 R13 K30 ["Label"]
      121 DUPTABLE                         R14 K34 [{["Id"] = 12, ["Label"]}]
      122 LOADK                            R17 K11 ["General"]
      123 LOADK                            R18 K35 ["DevSubsDuration12Months"]
      124 NAMECALL                         R15 R5 K13 ["getText"]
      126 CALL                             R15 3 1
      127 SETTABLEKS                       R15 R14 K30 ["Label"]
      129 SETLIST                          R12 R13 2 [1]
      131 GETUPVAL                         R13 2
      132 GETTABLEKS                       R14 R1 K28 ["Id"]
      134 GETTABLEKS                       R15 R4 K36 ["fontStyle"]
      136 GETTABLEKS                       R15 R15 K37 ["Normal"]
      138 GETTABLEKS                       R15 R15 K38 ["TextSize"]
      140 GETTABLEKS                       R16 R4 K36 ["fontStyle"]
      142 GETTABLEKS                       R16 R16 K37 ["Normal"]
      144 GETTABLEKS                       R16 R16 K39 ["Font"]
      146 CALL                             R13 3 1
      147 GETTABLEKS                       R14 R4 K36 ["fontStyle"]
      149 GETTABLEKS                       R14 R14 K37 ["Normal"]
      151 GETTABLEKS                       R14 R14 K38 ["TextSize"]
      153 DUPTABLE                         R15 K46 [{"HeaderFrame", "IdFrame", "NameFrame", "Image", "PriceFrame", "PrepaidFrame", "EarningFrame"}]
      154 GETUPVAL                         R16 3
      155 GETTABLEKS                       R16 R16 K47 ["createElement"]
      157 GETUPVAL                         R17 4
      158 DUPTABLE                         R18 K54 [{["LayoutOrder"], ["BackgroundTransparency"] = 1, ["axis"], ["minimumSize"], ["contentPadding"]}]
      159 NAMECALL                         R19 R8 K55 ["getNextOrder"]
      161 CALL                             R19 1 1
      162 SETTABLEKS                       R19 R18 K48 ["LayoutOrder"]
      164 GETUPVAL                         R19 4
      165 GETTABLEKS                       R19 R19 K56 ["Axis"]
      167 GETTABLEKS                       R19 R19 K57 ["Vertical"]
      169 SETTABLEKS                       R19 R18 K51 ["axis"]
      171 GETIMPORT                        R19 K60 [UDim2.fromScale]
      173 LOADN                            R20 1
      174 LOADN                            R21 0
      175 CALL                             R19 2 1
      176 SETTABLEKS                       R19 R18 K52 ["minimumSize"]
      178 GETIMPORT                        R19 K62 [UDim.new]
      180 LOADN                            R20 0
      181 GETTABLEKS                       R21 R4 K63 ["settingsPage"]
      183 GETTABLEKS                       R21 R21 K64 ["headerPadding"]
      185 CALL                             R19 2 1
      186 SETTABLEKS                       R19 R18 K53 ["contentPadding"]
      188 NEWTABLE                         R19 2 1
      190 GETUPVAL                         R21 3
      191 GETTABLEKS                       R21 R21 K47 ["createElement"]
      193 LOADK                            R22 K65 ["ImageButton"]
      194 NEWTABLE                         R23 8 0
      196 GETIMPORT                        R24 K67 [UDim2.fromOffset]
      198 GETTABLEKS                       R25 R4 K68 ["backButton"]
      200 GETTABLEKS                       R25 R25 K69 ["size"]
      202 GETTABLEKS                       R26 R4 K68 ["backButton"]
      204 GETTABLEKS                       R26 R26 K69 ["size"]
      206 CALL                             R24 2 1
      207 SETTABLEKS                       R24 R23 K70 ["Size"]
      209 LOADN                            R24 0
      210 SETTABLEKS                       R24 R23 K48 ["LayoutOrder"]
      212 GETTABLEKS                       R24 R4 K68 ["backButton"]
      214 GETTABLEKS                       R24 R24 K71 ["image"]
      216 SETTABLEKS                       R24 R23 K26 ["Image"]
      218 LOADN                            R24 1
      219 SETTABLEKS                       R24 R23 K49 ["BackgroundTransparency"]
      221 GETUPVAL                         R24 3
      222 GETTABLEKS                       R24 R24 K72 ["Event"]
      224 GETTABLEKS                       R24 R24 K73 ["Activated"]
      226 NEWCLOSURE                       R25 P0
      227 CAPTURE                          VAL R0
      228 SETTABLE                         R25 R23 R24
      229 NEWTABLE                         R24 0 1
      231 GETUPVAL                         R25 3
      232 GETTABLEKS                       R25 R25 K47 ["createElement"]
      234 GETUPVAL                         R26 5
      235 DUPTABLE                         R27 K76 [{["Cursor"] = "PointingHand"}]
      236 CALL                             R25 2 -1
      237 SETLIST                          R24 R25 -1 [1]
      239 CALL                             R21 3 1
      240 SETTABLEKS                       R21 R19 K77 ["BackButton"]
      242 GETUPVAL                         R20 3
      243 GETTABLEKS                       R20 R20 K47 ["createElement"]
      245 GETUPVAL                         R21 6
      246 DUPTABLE                         R22 K78 [{["LayoutOrder"] = 1}]
      247 CALL                             R20 2 1
      248 SETLIST                          R19 R20 1 [1]
      250 GETUPVAL                         R21 3
      251 GETTABLEKS                       R21 R21 K47 ["createElement"]
      253 LOADK                            R22 K79 ["TextLabel"]
      254 GETUPVAL                         R23 7
      255 GETTABLEKS                       R23 R23 K80 ["Dictionary"]
      257 GETTABLEKS                       R23 R23 K81 ["join"]
      259 GETTABLEKS                       R24 R4 K36 ["fontStyle"]
      261 GETTABLEKS                       R24 R24 K82 ["Title"]
      263 DUPTABLE                         R25 K89 [{["Size"], ["Text"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["TextXAlignment"], ["TextYAlignment"], ["LayoutOrder"] = 2}]
      264 GETIMPORT                        R26 K90 [UDim2.new]
      266 LOADN                            R27 1
      267 LOADN                            R28 0
      268 LOADN                            R29 0
      269 GETUPVAL                         R30 8
      270 GETTABLEKS                       R30 R30 K91 ["HEADER_HEIGHT"]
      272 CALL                             R26 4 1
      273 SETTABLEKS                       R26 R25 K70 ["Size"]
      275 GETTABLEKS                       R27 R1 K6 ["IsNew"]
      277 JUMPIFNOT                        R27 ; [+6]
      278 LOADK                            R28 K11 ["General"]
      279 LOADK                            R29 K92 ["DevSubsNewHeader"]
      280 NAMECALL                         R26 R5 K13 ["getText"]
      282 CALL                             R26 3 1
      283 JUMPIF                           R26 ; [+5]
      284 LOADK                            R28 K11 ["General"]
      285 LOADK                            R29 K93 ["DevSubsEditHeader"]
      286 NAMECALL                         R26 R5 K13 ["getText"]
      288 CALL                             R26 3 1
      289 SETTABLEKS                       R26 R25 K83 ["Text"]
      291 GETIMPORT                        R26 K96 [Enum.TextXAlignment.Left]
      293 SETTABLEKS                       R26 R25 K86 ["TextXAlignment"]
      295 GETIMPORT                        R26 K98 [Enum.TextYAlignment.Center]
      297 SETTABLEKS                       R26 R25 K87 ["TextYAlignment"]
      299 CALL                             R23 2 1
      300 DUPTABLE                         R24 K102 [{"Padding", "Layout", "Button"}]
      301 GETUPVAL                         R25 3
      302 GETTABLEKS                       R25 R25 K47 ["createElement"]
      304 LOADK                            R26 K103 ["UIPadding"]
      305 DUPTABLE                         R27 K105 [{"PaddingRight"}]
      306 GETIMPORT                        R28 K62 [UDim.new]
      308 LOADN                            R29 0
      309 LOADN                            R30 12
      310 CALL                             R28 2 1
      311 SETTABLEKS                       R28 R27 K104 ["PaddingRight"]
      313 CALL                             R25 2 1
      314 SETTABLEKS                       R25 R24 K99 ["Padding"]
      316 GETUPVAL                         R25 3
      317 GETTABLEKS                       R25 R25 K47 ["createElement"]
      319 LOADK                            R26 K106 ["UIListLayout"]
      320 DUPTABLE                         R27 K109 [{"HorizontalAlignment", "VerticalAlignment"}]
      321 GETIMPORT                        R28 K111 [Enum.HorizontalAlignment.Right]
      323 SETTABLEKS                       R28 R27 K107 ["HorizontalAlignment"]
      325 GETIMPORT                        R28 K113 [Enum.VerticalAlignment.Bottom]
      327 SETTABLEKS                       R28 R27 K108 ["VerticalAlignment"]
      329 CALL                             R25 2 1
      330 SETTABLEKS                       R25 R24 K100 ["Layout"]
      332 GETUPVAL                         R25 3
      333 GETTABLEKS                       R25 R25 K47 ["createElement"]
      335 GETUPVAL                         R26 9
      336 DUPTABLE                         R27 K117 [{["Text"], ["OnClick"], ["Style"] = "Round"}]
      337 LOADK                            R30 K11 ["General"]
      338 LOADK                            R31 K118 ["DevSubsDeleteAction"]
      339 NAMECALL                         R28 R5 K13 ["getText"]
      341 CALL                             R28 3 1
      342 SETTABLEKS                       R28 R27 K83 ["Text"]
      344 GETTABLEKS                       R28 R0 K119 ["onDeleteClicked"]
      346 SETTABLEKS                       R28 R27 K114 ["OnClick"]
      348 CALL                             R25 2 1
      349 SETTABLEKS                       R25 R24 K101 ["Button"]
      351 CALL                             R21 3 1
      352 SETTABLEKS                       R21 R19 K120 ["Header"]
      354 CALL                             R16 3 1
      355 SETTABLEKS                       R16 R15 K40 ["HeaderFrame"]
      357 NOT                              R16 R7
      358 JUMPIFNOT                        R16 ; [+112]
      359 GETUPVAL                         R16 3
      360 GETTABLEKS                       R16 R16 K47 ["createElement"]
      362 GETUPVAL                         R17 10
      363 DUPTABLE                         R18 K121 [{"LayoutOrder", "Title"}]
      364 NAMECALL                         R19 R8 K55 ["getNextOrder"]
      366 CALL                             R19 1 1
      367 SETTABLEKS                       R19 R18 K48 ["LayoutOrder"]
      369 LOADK                            R21 K11 ["General"]
      370 LOADK                            R22 K122 ["DevSubsId"]
      371 NAMECALL                         R19 R5 K13 ["getText"]
      373 CALL                             R19 3 1
      374 SETTABLEKS                       R19 R18 K82 ["Title"]
      376 DUPTABLE                         R19 K123 [{"Layout", "Text", "Button"}]
      377 GETUPVAL                         R20 3
      378 GETTABLEKS                       R20 R20 K47 ["createElement"]
      380 LOADK                            R21 K106 ["UIListLayout"]
      381 DUPTABLE                         R22 K126 [{"SortOrder", "FillDirection", "VerticalAlignment"}]
      382 GETIMPORT                        R23 K127 [Enum.SortOrder.LayoutOrder]
      384 SETTABLEKS                       R23 R22 K124 ["SortOrder"]
      386 GETIMPORT                        R23 K129 [Enum.FillDirection.Horizontal]
      388 SETTABLEKS                       R23 R22 K125 ["FillDirection"]
      390 GETIMPORT                        R23 K131 [Enum.VerticalAlignment.Top]
      392 SETTABLEKS                       R23 R22 K108 ["VerticalAlignment"]
      394 CALL                             R20 2 1
      395 SETTABLEKS                       R20 R19 K100 ["Layout"]
      397 GETUPVAL                         R20 3
      398 GETTABLEKS                       R20 R20 K47 ["createElement"]
      400 GETUPVAL                         R21 11
      401 DUPTABLE                         R22 K133 [{["Text"], ["Size"], ["Alignment"], ["LayoutOrder"] = 1}]
      402 GETTABLEKS                       R23 R1 K28 ["Id"]
      404 SETTABLEKS                       R23 R22 K83 ["Text"]
      406 GETIMPORT                        R23 K90 [UDim2.new]
      408 LOADN                            R24 0
      409 GETTABLEKS                       R25 R13 K134 ["X"]
      411 LOADK                            R26 K135 [0.5]
      412 LOADN                            R27 0
      413 CALL                             R23 4 1
      414 SETTABLEKS                       R23 R22 K70 ["Size"]
      416 GETIMPORT                        R23 K96 [Enum.TextXAlignment.Left]
      418 SETTABLEKS                       R23 R22 K132 ["Alignment"]
      420 CALL                             R20 2 1
      421 SETTABLEKS                       R20 R19 K83 ["Text"]
      423 GETUPVAL                         R20 3
      424 GETTABLEKS                       R20 R20 K47 ["createElement"]
      426 LOADK                            R21 K65 ["ImageButton"]
      427 NEWTABLE                         R22 8 0
      429 LOADN                            R23 1
      430 SETTABLEKS                       R23 R22 K49 ["BackgroundTransparency"]
      432 GETTABLEKS                       R23 R4 K136 ["copyButton"]
      434 GETTABLEKS                       R23 R23 K71 ["image"]
      436 SETTABLEKS                       R23 R22 K26 ["Image"]
      438 GETTABLEKS                       R23 R4 K136 ["copyButton"]
      440 GETTABLEKS                       R23 R23 K137 ["imageColor"]
      442 SETTABLEKS                       R23 R22 K138 ["ImageColor3"]
      444 GETIMPORT                        R23 K67 [UDim2.fromOffset]
      446 LOADN                            R24 16
      447 LOADN                            R25 16
      448 CALL                             R23 2 1
      449 SETTABLEKS                       R23 R22 K70 ["Size"]
      451 GETIMPORT                        R23 K141 [Enum.SizeConstraint.RelativeYY]
      453 SETTABLEKS                       R23 R22 K139 ["SizeConstraint"]
      455 LOADN                            R23 2
      456 SETTABLEKS                       R23 R22 K48 ["LayoutOrder"]
      458 GETUPVAL                         R23 3
      459 GETTABLEKS                       R23 R23 K72 ["Event"]
      461 GETTABLEKS                       R23 R23 K73 ["Activated"]
      463 NEWCLOSURE                       R24 P1
      464 CAPTURE                          UPVAL U12
      465 CAPTURE                          VAL R1
      466 SETTABLE                         R24 R22 R23
      467 CALL                             R20 2 1
      468 SETTABLEKS                       R20 R19 K101 ["Button"]
      470 CALL                             R16 3 1
      471 SETTABLEKS                       R16 R15 K41 ["IdFrame"]
      473 GETUPVAL                         R16 3
      474 GETTABLEKS                       R16 R16 K47 ["createElement"]
      476 GETUPVAL                         R17 10
      477 DUPTABLE                         R18 K121 [{"LayoutOrder", "Title"}]
      478 NAMECALL                         R19 R8 K55 ["getNextOrder"]
      480 CALL                             R19 1 1
      481 SETTABLEKS                       R19 R18 K48 ["LayoutOrder"]
      483 LOADK                            R21 K11 ["General"]
      484 LOADK                            R22 K142 ["DevSubsName"]
      485 NAMECALL                         R19 R5 K13 ["getText"]
      487 CALL                             R19 3 1
      488 SETTABLEKS                       R19 R18 K82 ["Title"]
      490 DUPTABLE                         R19 K144 [{"TextBox"}]
      491 GETUPVAL                         R20 3
      492 GETTABLEKS                       R20 R20 K47 ["createElement"]
      494 GETUPVAL                         R21 13
      495 DUPTABLE                         R22 K151 [{["Disabled"], ["ErrorText"], ["MaxLength"] = 32, ["OnTextChanged"], ["OnFocusLost"], ["Text"]}]
      496 NOT                              R23 R6
      497 SETTABLEKS                       R23 R22 K145 ["Disabled"]
      499 SETTABLEKS                       R9 R22 K146 ["ErrorText"]
      501 GETTABLEKS                       R23 R0 K152 ["onNameChanged"]
      503 SETTABLEKS                       R23 R22 K149 ["OnTextChanged"]
      505 GETTABLEKS                       R23 R0 K153 ["onNameFocusChanged"]
      507 SETTABLEKS                       R23 R22 K150 ["OnFocusLost"]
      509 GETTABLEKS                       R24 R1 K9 ["Name"]
      511 ORK                              R23 R24 K154 [""]
      512 SETTABLEKS                       R23 R22 K83 ["Text"]
      514 CALL                             R20 2 1
      515 SETTABLEKS                       R20 R19 K143 ["TextBox"]
      517 CALL                             R16 3 1
      518 SETTABLEKS                       R16 R15 K42 ["NameFrame"]
      520 JUMPIFNOT                        R6 ; [+29]
      521 GETUPVAL                         R16 3
      522 GETTABLEKS                       R16 R16 K47 ["createElement"]
      524 GETUPVAL                         R17 14
      525 DUPTABLE                         R18 K162 [{["Title"], ["Enabled"] = True, ["Icon"], ["LayoutOrder"], ["TutorialEnabled"] = False, ["ErrorMessage"], ["AddIcon"]}]
      526 LOADK                            R21 K11 ["General"]
      527 LOADK                            R22 K163 ["DevSubsImage"]
      528 NAMECALL                         R19 R5 K13 ["getText"]
      530 CALL                             R19 3 1
      531 SETTABLEKS                       R19 R18 K82 ["Title"]
      533 GETTABLEKS                       R19 R1 K26 ["Image"]
      535 SETTABLEKS                       R19 R18 K157 ["Icon"]
      537 NAMECALL                         R19 R8 K55 ["getNextOrder"]
      539 CALL                             R19 1 1
      540 SETTABLEKS                       R19 R18 K48 ["LayoutOrder"]
      542 SETTABLEKS                       R11 R18 K160 ["ErrorMessage"]
      544 GETTABLEKS                       R19 R0 K164 ["setImage"]
      546 SETTABLEKS                       R19 R18 K161 ["AddIcon"]
      548 CALL                             R16 2 1
      549 JUMPIF                           R16 ; [+38]
      550 GETUPVAL                         R16 3
      551 GETTABLEKS                       R16 R16 K47 ["createElement"]
      553 GETUPVAL                         R17 10
      554 DUPTABLE                         R18 K121 [{"LayoutOrder", "Title"}]
      555 NAMECALL                         R19 R8 K55 ["getNextOrder"]
      557 CALL                             R19 1 1
      558 SETTABLEKS                       R19 R18 K48 ["LayoutOrder"]
      560 LOADK                            R21 K11 ["General"]
      561 LOADK                            R22 K163 ["DevSubsImage"]
      562 NAMECALL                         R19 R5 K13 ["getText"]
      564 CALL                             R19 3 1
      565 SETTABLEKS                       R19 R18 K82 ["Title"]
      567 DUPTABLE                         R19 K165 [{"Image"}]
      568 GETUPVAL                         R20 3
      569 GETTABLEKS                       R20 R20 K47 ["createElement"]
      571 LOADK                            R21 K166 ["ImageLabel"]
      572 DUPTABLE                         R22 K167 [{"Image", "Size"}]
      573 GETTABLEKS                       R23 R1 K26 ["Image"]
      575 SETTABLEKS                       R23 R22 K26 ["Image"]
      577 GETIMPORT                        R23 K67 [UDim2.fromOffset]
      579 LOADN                            R24 150
      580 LOADN                            R25 150
      581 CALL                             R23 2 1
      582 SETTABLEKS                       R23 R22 K70 ["Size"]
      584 CALL                             R20 2 1
      585 SETTABLEKS                       R20 R19 K26 ["Image"]
      587 CALL                             R16 3 1
      588 SETTABLEKS                       R16 R15 K26 ["Image"]
      590 GETUPVAL                         R16 3
      591 GETTABLEKS                       R16 R16 K47 ["createElement"]
      593 GETUPVAL                         R17 10
      594 DUPTABLE                         R18 K121 [{"LayoutOrder", "Title"}]
      595 NAMECALL                         R19 R8 K55 ["getNextOrder"]
      597 CALL                             R19 1 1
      598 SETTABLEKS                       R19 R18 K48 ["LayoutOrder"]
      600 LOADK                            R21 K11 ["General"]
      601 LOADK                            R22 K168 ["DevSubsPrice"]
      602 NAMECALL                         R19 R5 K13 ["getText"]
      604 CALL                             R19 3 1
      605 SETTABLEKS                       R19 R18 K82 ["Title"]
      607 DUPTABLE                         R19 K170 [{"Input"}]
      608 GETUPVAL                         R20 3
      609 GETTABLEKS                       R20 R20 K47 ["createElement"]
      611 GETUPVAL                         R21 13
      612 DUPTABLE                         R22 K174 [{["Disabled"], ["ErrorText"], ["MaxLength"] = 50000, ["OnTextChanged"], ["Text"], ["Size"], ["LeadingComponent"], ["LeadingComponentProps"]}]
      613 GETTABLEKS                       R24 R1 K6 ["IsNew"]
      615 NOT                              R23 R24
      616 SETTABLEKS                       R23 R22 K145 ["Disabled"]
      618 SETTABLEKS                       R10 R22 K146 ["ErrorText"]
      620 GETTABLEKS                       R23 R0 K175 ["onPriceChanged"]
      622 SETTABLEKS                       R23 R22 K149 ["OnTextChanged"]
      624 GETTABLEKS                       R24 R1 K19 ["Price"]
      626 FASTCALL1                        TOSTRING R24 ; [+2]
      627 GETIMPORT                        R23 K177 [tostring]
      629 CALL                             R23 1 1
      630 SETTABLEKS                       R23 R22 K83 ["Text"]
      632 GETIMPORT                        R23 K67 [UDim2.fromOffset]
      634 LOADN                            R24 200
      635 LOADN                            R25 32
      636 CALL                             R23 2 1
      637 SETTABLEKS                       R23 R22 K70 ["Size"]
      639 GETUPVAL                         R23 15
      640 SETTABLEKS                       R23 R22 K172 ["LeadingComponent"]
      642 DUPTABLE                         R23 K178 [{"Size", "Image", "ImageColor3"}]
      643 GETIMPORT                        R24 K67 [UDim2.fromOffset]
      645 MOVE                             R25 R14
      646 MOVE                             R26 R14
      647 CALL                             R24 2 1
      648 SETTABLEKS                       R24 R23 K70 ["Size"]
      650 GETTABLEKS                       R24 R4 K179 ["robuxFeeBase"]
      652 GETTABLEKS                       R24 R24 K180 ["icon"]
      654 GETTABLEKS                       R24 R24 K71 ["image"]
      656 SETTABLEKS                       R24 R23 K26 ["Image"]
      658 GETIMPORT                        R24 K183 [Color3.fromRGB]
      660 LOADN                            R25 25
      661 LOADN                            R26 25
      662 LOADN                            R27 25
      663 CALL                             R24 3 1
      664 SETTABLEKS                       R24 R23 K138 ["ImageColor3"]
      666 SETTABLEKS                       R23 R22 K173 ["LeadingComponentProps"]
      668 CALL                             R20 2 1
      669 SETTABLEKS                       R20 R19 K169 ["Input"]
      671 CALL                             R16 3 1
      672 SETTABLEKS                       R16 R15 K43 ["PriceFrame"]
      674 GETUPVAL                         R16 3
      675 GETTABLEKS                       R16 R16 K47 ["createElement"]
      677 GETUPVAL                         R17 10
      678 DUPTABLE                         R18 K121 [{"LayoutOrder", "Title"}]
      679 NAMECALL                         R19 R8 K55 ["getNextOrder"]
      681 CALL                             R19 1 1
      682 SETTABLEKS                       R19 R18 K48 ["LayoutOrder"]
      684 LOADK                            R21 K11 ["General"]
      685 LOADK                            R22 K184 ["DevSubsDuration"]
      686 NAMECALL                         R19 R5 K13 ["getText"]
      688 CALL                             R19 3 1
      689 SETTABLEKS                       R19 R18 K82 ["Title"]
      691 DUPTABLE                         R19 K186 [{"Selector"}]
      692 GETUPVAL                         R20 3
      693 GETTABLEKS                       R20 R20 K47 ["createElement"]
      695 GETUPVAL                         R21 16
      696 DUPTABLE                         R22 K190 [{"Items", "Enabled", "SelectedId", "OnItemActivated"}]
      697 SETTABLEKS                       R12 R22 K187 ["Items"]
      699 GETTABLEKS                       R24 R1 K191 ["Prepaid"]
      701 JUMPIFNOTEQKNIL                  R24 ; [+2]
      703 LOADB                            R23 0 +1
      704 LOADB                            R23 1
      705 SETTABLEKS                       R23 R22 K155 ["Enabled"]
      707 GETTABLEKS                       R23 R1 K191 ["Prepaid"]
      709 SETTABLEKS                       R23 R22 K188 ["SelectedId"]
      711 NEWCLOSURE                       R23 P2
      712 CAPTURE                          VAL R0
      713 SETTABLEKS                       R23 R22 K189 ["OnItemActivated"]
      715 CALL                             R20 2 1
      716 SETTABLEKS                       R20 R19 K185 ["Selector"]
      718 CALL                             R16 3 1
      719 SETTABLEKS                       R16 R15 K44 ["PrepaidFrame"]
      721 NOT                              R16 R7
      722 JUMPIFNOT                        R16 ; [+46]
      723 GETUPVAL                         R16 3
      724 GETTABLEKS                       R16 R16 K47 ["createElement"]
      726 GETUPVAL                         R17 10
      727 DUPTABLE                         R18 K121 [{"LayoutOrder", "Title"}]
      728 NAMECALL                         R19 R8 K55 ["getNextOrder"]
      730 CALL                             R19 1 1
      731 SETTABLEKS                       R19 R18 K48 ["LayoutOrder"]
      733 LOADK                            R21 K11 ["General"]
      734 LOADK                            R22 K192 ["DevSubsPendingEarning"]
      735 NAMECALL                         R19 R5 K13 ["getText"]
      737 CALL                             R19 3 1
      738 SETTABLEKS                       R19 R18 K82 ["Title"]
      740 DUPTABLE                         R19 K193 [{"Text"}]
      741 GETUPVAL                         R20 3
      742 GETTABLEKS                       R20 R20 K47 ["createElement"]
      744 GETUPVAL                         R21 11
      745 DUPTABLE                         R22 K194 [{"Text", "Size", "Alignment"}]
      746 GETTABLEKS                       R24 R1 K195 ["PendingEarning"]
      748 FASTCALL1                        TOSTRING R24 ; [+2]
      749 GETIMPORT                        R23 K177 [tostring]
      751 CALL                             R23 1 1
      752 SETTABLEKS                       R23 R22 K83 ["Text"]
      754 GETIMPORT                        R23 K60 [UDim2.fromScale]
      756 LOADN                            R24 1
      757 LOADK                            R25 K135 [0.5]
      758 CALL                             R23 2 1
      759 SETTABLEKS                       R23 R22 K70 ["Size"]
      761 GETIMPORT                        R23 K96 [Enum.TextXAlignment.Left]
      763 SETTABLEKS                       R23 R22 K132 ["Alignment"]
      765 CALL                             R20 2 1
      766 SETTABLEKS                       R20 R19 K83 ["Text"]
      768 CALL                             R16 3 1
      769 SETTABLEKS                       R16 R15 K45 ["EarningFrame"]
      771 GETUPVAL                         R16 3
      772 GETTABLEKS                       R16 R16 K47 ["createElement"]
      774 GETUPVAL                         R17 17
      775 DUPTABLE                         R18 K198 [{"AutomaticSize", "HorizontalAlignment", "LayoutOrder", "Layout", "Spacing"}]
      776 GETIMPORT                        R19 K200 [Enum.AutomaticSize.Y]
      778 SETTABLEKS                       R19 R18 K196 ["AutomaticSize"]
      780 GETIMPORT                        R19 K201 [Enum.HorizontalAlignment.Left]
      782 SETTABLEKS                       R19 R18 K107 ["HorizontalAlignment"]
      784 GETTABLEKS                       R20 R0 K0 ["props"]
      786 GETTABLEKS                       R20 R20 K48 ["LayoutOrder"]
      788 ORK                              R19 R20 K50 [1]
      789 SETTABLEKS                       R19 R18 K48 ["LayoutOrder"]
      791 GETIMPORT                        R19 K202 [Enum.FillDirection.Vertical]
      793 SETTABLEKS                       R19 R18 K100 ["Layout"]
      795 GETIMPORT                        R19 K62 [UDim.new]
      797 LOADN                            R20 0
      798 GETUPVAL                         R21 8
      799 GETTABLEKS                       R21 R21 K203 ["ELEMENT_PADDING"]
      801 CALL                             R19 2 1
      802 SETTABLEKS                       R19 R18 K197 ["Spacing"]
      804 MOVE                             R19 R15
      805 CALL                             R16 3 -1
      806 RETURN                           R16 -1

PROTO_15:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["Settings"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_16:
        0 GETTABLEKS                       R2 R0 K0 ["Settings"]
        2 GETTABLEKS                       R2 R2 K1 ["Errors"]
        4 GETTABLEKS                       R3 R0 K0 ["Settings"]
        6 GETTABLEKS                       R3 R3 K2 ["Current"]
        8 JUMPIF                           R3 ; [+2]
        9 NEWTABLE                         R3 0 0
       11 GETTABLEKS                       R4 R3 K3 ["DeveloperSubscriptions"]
       13 JUMPIF                           R4 ; [+2]
       14 NEWTABLE                         R4 0 0
       16 MOVE                             R3 R4
       17 GETTABLEKS                       R4 R0 K0 ["Settings"]
       19 GETTABLEKS                       R4 R4 K4 ["Changed"]
       21 JUMPIF                           R4 ; [+2]
       22 NEWTABLE                         R4 0 0
       24 GETTABLEKS                       R5 R4 K3 ["DeveloperSubscriptions"]
       26 JUMPIF                           R5 ; [+2]
       27 NEWTABLE                         R5 0 0
       29 MOVE                             R4 R5
       30 NEWCLOSURE                       R5 P0
       31 CAPTURE                          UPVAL U0
       32 CAPTURE                          VAL R0
       33 GETUPVAL                         R6 1
       34 GETTABLEKS                       R6 R6 K5 ["Merge"]
       36 MOVE                             R7 R3
       37 MOVE                             R8 R4
       38 CALL                             R6 2 1
       39 JUMPIF                           R6 ; [+2]
       40 NEWTABLE                         R6 0 0
       42 GETUPVAL                         R7 0
       43 GETTABLEKS                       R8 R0 K0 ["Settings"]
       45 LOADK                            R9 K6 ["editedSubscriptionKey"]
       46 CALL                             R7 2 1
       47 GETTABLEKS                       R8 R2 K3 ["DeveloperSubscriptions"]
       49 JUMPIF                           R8 ; [+2]
       50 NEWTABLE                         R8 0 0
       52 DUPTABLE                         R9 K10 [{"DeveloperSubscription", "ModeratedDevSubs", "DevSubErrors"}]
       53 GETTABLE                         R10 R6 R7
       54 SETTABLEKS                       R10 R9 K7 ["DeveloperSubscription"]
       56 GETTABLEKS                       R10 R0 K11 ["DevSubModeration"]
       58 JUMPIF                           R10 ; [+2]
       59 NEWTABLE                         R10 0 0
       61 SETTABLEKS                       R10 R9 K8 ["ModeratedDevSubs"]
       63 GETTABLE                         R10 R8 R7
       64 JUMPIF                           R10 ; [+2]
       65 NEWTABLE                         R10 0 0
       67 SETTABLEKS                       R10 R9 K9 ["DevSubErrors"]
       69 RETURN                           R9 1

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADK                            R2 K0 ["isEditingSubscription"]
        3 LOADB                            R3 0
        4 CALL                             R1 2 -1
        5 CALL                             R0 -1 0
        6 GETUPVAL                         R0 0
        7 GETUPVAL                         R1 1
        8 LOADK                            R2 K1 ["editedSubscriptionKey"]
        9 LOADNIL                          R3
       10 CALL                             R1 2 -1
       11 CALL                             R0 -1 0
       12 RETURN                           R0 0

PROTO_18:
        0 GETTABLEKS                       R1 R0 K0 ["IsNew"]
        2 JUMPIF                           R1 ; [+8]
        3 GETUPVAL                         R1 0
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R3 R0 K1 ["Key"]
        7 LOADK                            R4 K2 ["Active"]
        8 LOADB                            R5 0
        9 CALL                             R2 3 -1
       10 CALL                             R1 -1 0
       11 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_20:
        0 DUPTABLE                         R1 K3 [{"OnEditFinished", "OnDevSubDeleted", "ModerateDevSub"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["OnEditFinished"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 SETTABLEKS                       R2 R1 K1 ["OnDevSubDeleted"]
       11 NEWCLOSURE                       R2 P2
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U2
       14 SETTABLEKS                       R2 R1 K2 ["ModerateDevSub"]
       16 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["StudioService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 GETTABLEKS                       R1 R1 K6 ["Parent"]
       11 GETTABLEKS                       R1 R1 K6 ["Parent"]
       13 GETIMPORT                        R2 K5 [script]
       15 GETTABLEKS                       R2 R2 K6 ["Parent"]
       17 GETTABLEKS                       R2 R2 K6 ["Parent"]
       19 GETTABLEKS                       R2 R2 K6 ["Parent"]
       21 GETTABLEKS                       R2 R2 K6 ["Parent"]
       23 GETIMPORT                        R3 K8 [require]
       25 GETTABLEKS                       R4 R2 K9 ["Packages"]
       27 GETTABLEKS                       R4 R4 K10 ["FitFrame"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K8 [require]
       32 GETTABLEKS                       R5 R2 K11 ["Src"]
       34 GETTABLEKS                       R5 R5 K12 ["Util"]
       36 GETTABLEKS                       R5 R5 K13 ["FileUtils"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K8 [require]
       41 GETTABLEKS                       R6 R2 K11 ["Src"]
       43 GETTABLEKS                       R6 R6 K12 ["Util"]
       45 GETTABLEKS                       R6 R6 K14 ["DEPRECATED_Constants"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K8 [require]
       50 GETTABLEKS                       R7 R2 K11 ["Src"]
       52 GETTABLEKS                       R7 R7 K12 ["Util"]
       54 GETTABLEKS                       R7 R7 K15 ["DeepMergeTables"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K8 [require]
       59 GETTABLEKS                       R8 R2 K9 ["Packages"]
       61 GETTABLEKS                       R8 R8 K16 ["Cryo"]
       63 CALL                             R7 1 1
       64 GETIMPORT                        R8 K8 [require]
       66 GETTABLEKS                       R9 R2 K9 ["Packages"]
       68 GETTABLEKS                       R9 R9 K17 ["RoactRodux"]
       70 CALL                             R8 1 1
       71 GETIMPORT                        R9 K8 [require]
       73 GETTABLEKS                       R10 R2 K9 ["Packages"]
       75 GETTABLEKS                       R10 R10 K18 ["Roact"]
       77 CALL                             R9 1 1
       78 GETIMPORT                        R10 K8 [require]
       80 GETTABLEKS                       R11 R2 K11 ["Src"]
       82 GETTABLEKS                       R11 R11 K19 ["Components"]
       84 GETTABLEKS                       R11 R11 K20 ["UploadableIcon"]
       86 GETTABLEKS                       R11 R11 K21 ["UploadableIconWidget"]
       88 CALL                             R10 1 1
       89 GETIMPORT                        R11 K8 [require]
       91 GETTABLEKS                       R12 R2 K11 ["Src"]
       93 GETTABLEKS                       R12 R12 K19 ["Components"]
       95 GETTABLEKS                       R12 R12 K22 ["Dialog"]
       97 GETTABLEKS                       R12 R12 K23 ["WarningDialog"]
       99 CALL                             R11 1 1
      100 GETIMPORT                        R12 K8 [require]
      102 GETTABLEKS                       R13 R2 K11 ["Src"]
      104 GETTABLEKS                       R13 R13 K24 ["ContextServices"]
      106 GETTABLEKS                       R13 R13 K22 ["Dialog"]
      108 CALL                             R12 1 1
      109 GETIMPORT                        R13 K8 [require]
      111 GETIMPORT                        R14 K5 [script]
      113 GETTABLEKS                       R14 R14 K6 ["Parent"]
      115 GETTABLEKS                       R14 R14 K25 ["DevSubListItemText"]
      117 CALL                             R13 1 1
      118 GETIMPORT                        R14 K8 [require]
      120 GETTABLEKS                       R15 R2 K11 ["Src"]
      122 GETTABLEKS                       R15 R15 K26 ["Actions"]
      124 GETTABLEKS                       R15 R15 K27 ["AddChange"]
      126 CALL                             R14 1 1
      127 GETIMPORT                        R15 K8 [require]
      129 GETTABLEKS                       R16 R1 K28 ["Thunks"]
      131 GETTABLEKS                       R16 R16 K29 ["AddDevSubKeyChange"]
      133 CALL                             R15 1 1
      134 GETIMPORT                        R16 K8 [require]
      136 GETTABLEKS                       R17 R1 K28 ["Thunks"]
      138 GETTABLEKS                       R17 R17 K30 ["DevSubModeration"]
      140 CALL                             R16 1 1
      141 GETIMPORT                        R17 K8 [require]
      143 GETTABLEKS                       R18 R2 K9 ["Packages"]
      145 GETTABLEKS                       R18 R18 K31 ["Framework"]
      147 CALL                             R17 1 1
      148 GETTABLEKS                       R18 R17 K24 ["ContextServices"]
      150 GETTABLEKS                       R19 R18 K32 ["withContext"]
      152 GETTABLEKS                       R20 R17 K33 ["UI"]
      154 GETTABLEKS                       R21 R20 K34 ["Button"]
      156 GETTABLEKS                       R22 R20 K35 ["HoverArea"]
      158 GETTABLEKS                       R23 R20 K36 ["Image"]
      160 GETTABLEKS                       R24 R20 K37 ["Pane"]
      162 GETTABLEKS                       R25 R20 K38 ["Separator"]
      164 GETTABLEKS                       R26 R20 K39 ["SelectInput"]
      166 GETTABLEKS                       R27 R20 K40 ["TextInput"]
      168 GETTABLEKS                       R28 R20 K41 ["TitledFrame"]
      170 GETTABLEKS                       R29 R17 K12 ["Util"]
      172 GETTABLEKS                       R30 R29 K42 ["GetTextSize"]
      174 GETTABLEKS                       R31 R3 K43 ["FitFrameOnAxis"]
      176 GETTABLEKS                       R32 R29 K44 ["LayoutOrderIterator"]
      178 GETTABLEKS                       R33 R9 K45 ["Component"]
      180 LOADK                            R35 K46 ["DeveloperSubscriptionDetails"]
      181 NAMECALL                         R33 R33 K47 ["extend"]
      183 CALL                             R33 2 1
      184 GETIMPORT                        R34 K1 [game]
      186 LOADK                            R36 K48 ["DeveloperSubscriptionsMaxRobuxPrice"]
      187 LOADN                            R37 2000
      188 NAMECALL                         R34 R34 K49 ["DefineFastInt"]
      190 CALL                             R34 3 1
      191 DUPCLOSURE                       R35 K50 [PROTO_10]
      192 CAPTURE                          VAL R4
      193 CAPTURE                          VAL R11
      194 SETTABLEKS                       R35 R33 K51 ["init"]
      196 DUPCLOSURE                       R35 K52 [PROTO_14]
      197 CAPTURE                          VAL R32
      198 CAPTURE                          VAL R34
      199 CAPTURE                          VAL R30
      200 CAPTURE                          VAL R9
      201 CAPTURE                          VAL R31
      202 CAPTURE                          VAL R22
      203 CAPTURE                          VAL R25
      204 CAPTURE                          VAL R7
      205 CAPTURE                          VAL R5
      206 CAPTURE                          VAL R21
      207 CAPTURE                          VAL R28
      208 CAPTURE                          VAL R13
      209 CAPTURE                          VAL R0
      210 CAPTURE                          VAL R27
      211 CAPTURE                          VAL R10
      212 CAPTURE                          VAL R23
      213 CAPTURE                          VAL R26
      214 CAPTURE                          VAL R24
      215 SETTABLEKS                       R35 R33 K53 ["render"]
      217 MOVE                             R35 R19
      218 DUPTABLE                         R36 K56 [{"Stylizer", "Localization", "Dialog"}]
      219 GETTABLEKS                       R37 R18 K54 ["Stylizer"]
      221 SETTABLEKS                       R37 R36 K54 ["Stylizer"]
      223 GETTABLEKS                       R37 R18 K55 ["Localization"]
      225 SETTABLEKS                       R37 R36 K55 ["Localization"]
      227 SETTABLEKS                       R12 R36 K22 ["Dialog"]
      229 CALL                             R35 1 1
      230 MOVE                             R36 R33
      231 CALL                             R35 1 1
      232 MOVE                             R33 R35
      233 GETIMPORT                        R35 K8 [require]
      235 GETTABLEKS                       R36 R2 K11 ["Src"]
      237 GETTABLEKS                       R36 R36 K57 ["Networking"]
      239 GETTABLEKS                       R36 R36 K58 ["settingFromState"]
      241 CALL                             R35 1 1
      242 GETTABLEKS                       R36 R8 K59 ["connect"]
      244 DUPCLOSURE                       R37 K60 [PROTO_16]
      245 CAPTURE                          VAL R35
      246 CAPTURE                          VAL R6
      247 DUPCLOSURE                       R38 K61 [PROTO_20]
      248 CAPTURE                          VAL R14
      249 CAPTURE                          VAL R15
      250 CAPTURE                          VAL R16
      251 CALL                             R36 2 1
      252 MOVE                             R37 R33
      253 CALL                             R36 1 -1
      254 RETURN                           R36 -1
