PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["descriptionRef"]
        3 GETTABLEKS                       R0 R0 K1 ["current"]
        5 JUMPIF                           R0 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R1 0
        8 DUPTABLE                         R3 K3 [{"descriptionWidth"}]
        9 GETTABLEKS                       R4 R0 K4 ["AbsoluteSize"]
       11 GETTABLEKS                       R4 R4 K5 ["X"]
       13 SETTABLEKS                       R4 R3 K2 ["descriptionWidth"]
       15 NAMECALL                         R1 R1 K6 ["setState"]
       17 CALL                             R1 2 0
       18 RETURN                           R0 0

PROTO_1:
        0 DUPTABLE                         R1 K2 [{[1] = 0}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K4 ["createRef"]
        6 CALL                             R1 0 1
        7 SETTABLEKS                       R1 R0 K5 ["descriptionRef"]
        9 NEWCLOSURE                       R1 P0
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R1 R0 K6 ["onResize"]
       13 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+6]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["fontStyle"]
        5 GETTABLEKS                       R0 R0 K1 ["SmallError"]
        7 JUMP                             ; [+5]
        8 GETUPVAL                         R0 1
        9 GETTABLEKS                       R0 R0 K0 ["fontStyle"]
       11 GETTABLEKS                       R0 R0 K2 ["Subtext"]
       13 GETUPVAL                         R1 2
       14 GETTABLEKS                       R1 R1 K3 ["createElement"]
       16 GETUPVAL                         R2 3
       17 DUPTABLE                         R3 K18 [{["Font"], ["TextSize"], ["TextColor"], ["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["LayoutOrder"], ["TextTransparency"], ["TextXAlignment"], ["TextYAlignment"], ["Text"], ["TextWrapped"] = True}]
       18 GETTABLEKS                       R4 R0 K4 ["Font"]
       20 SETTABLEKS                       R4 R3 K4 ["Font"]
       22 GETTABLEKS                       R4 R0 K5 ["TextSize"]
       24 SETTABLEKS                       R4 R3 K5 ["TextSize"]
       26 GETTABLEKS                       R4 R0 K19 ["TextColor3"]
       28 SETTABLEKS                       R4 R3 K6 ["TextColor"]
       30 GETIMPORT                        R4 K22 [UDim2.fromOffset]
       32 GETUPVAL                         R5 4
       33 LOADN                            R6 0
       34 CALL                             R4 2 1
       35 SETTABLEKS                       R4 R3 K7 ["Size"]
       37 GETIMPORT                        R4 K25 [Enum.AutomaticSize.Y]
       39 SETTABLEKS                       R4 R3 K8 ["AutomaticSize"]
       41 GETUPVAL                         R4 5
       42 NAMECALL                         R4 R4 K26 ["getNextOrder"]
       44 CALL                             R4 1 1
       45 SETTABLEKS                       R4 R3 K11 ["LayoutOrder"]
       47 GETUPVAL                         R5 6
       48 GETTABLEKS                       R5 R5 K27 ["Disabled"]
       50 JUMPIFNOT                        R5 ; [+2]
       51 LOADK                            R4 K28 [0.5]
       52 JUMP                             ; [+1]
       53 LOADN                            R4 0
       54 SETTABLEKS                       R4 R3 K12 ["TextTransparency"]
       56 GETIMPORT                        R4 K30 [Enum.TextXAlignment.Left]
       58 SETTABLEKS                       R4 R3 K13 ["TextXAlignment"]
       60 GETIMPORT                        R4 K32 [Enum.TextYAlignment.Top]
       62 SETTABLEKS                       R4 R3 K14 ["TextYAlignment"]
       64 GETUPVAL                         R4 7
       65 SETTABLEKS                       R4 R3 K15 ["Text"]
       67 CALL                             R1 2 -1
       68 RETURN                           R1 -1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R0 K2 ["state"]
        6 GETTABLEKS                       R3 R3 K3 ["descriptionWidth"]
        8 GETTABLEKS                       R4 R1 K4 ["Description"]
       10 GETTABLEKS                       R5 R1 K5 ["Disabled"]
       12 GETTABLEKS                       R6 R1 K6 ["LayoutOrder"]
       14 GETTABLEKS                       R7 R1 K7 ["Selected"]
       16 GETTABLEKS                       R8 R1 K8 ["Title"]
       18 GETTABLEKS                       R9 R1 K9 ["OnClick"]
       20 GETTABLEKS                       R10 R1 K10 ["ShowWarning"]
       22 GETTABLEKS                       R11 R1 K11 ["LinkProps"]
       24 GETTABLEKS                       R13 R1 K12 ["WarningTooltipText"]
       26 JUMPIFNOTEQKNIL                  R13 ; [+2]
       28 LOADB                            R12 0 +1
       29 LOADB                            R12 1
       30 GETTABLEKS                       R13 R1 K12 ["WarningTooltipText"]
       32 GETUPVAL                         R14 0
       33 GETTABLEKS                       R14 R14 K13 ["new"]
       35 CALL                             R14 0 1
       36 LOADNIL                          R15
       37 JUMPIFNOT                        R12 ; [+91]
       38 GETUPVAL                         R16 1
       39 GETTABLEKS                       R16 R16 K14 ["createElement"]
       41 GETUPVAL                         R17 2
       42 DUPTABLE                         R18 K20 [{"AutomaticSize", "HorizontalAlignment", "VerticalAlignment", "Layout", "LayoutOrder", "Spacing"}]
       43 GETIMPORT                        R19 K23 [Enum.AutomaticSize.XY]
       45 SETTABLEKS                       R19 R18 K15 ["AutomaticSize"]
       47 GETIMPORT                        R19 K25 [Enum.HorizontalAlignment.Left]
       49 SETTABLEKS                       R19 R18 K16 ["HorizontalAlignment"]
       51 GETIMPORT                        R19 K27 [Enum.VerticalAlignment.Center]
       53 SETTABLEKS                       R19 R18 K17 ["VerticalAlignment"]
       55 GETIMPORT                        R19 K30 [Enum.FillDirection.Horizontal]
       57 SETTABLEKS                       R19 R18 K18 ["Layout"]
       59 NAMECALL                         R19 R14 K31 ["getNextOrder"]
       61 CALL                             R19 1 1
       62 SETTABLEKS                       R19 R18 K6 ["LayoutOrder"]
       64 GETIMPORT                        R19 K33 [UDim.new]
       66 LOADN                            R20 0
       67 LOADN                            R21 8
       68 CALL                             R19 2 1
       69 SETTABLEKS                       R19 R18 K19 ["Spacing"]
       71 DUPTABLE                         R19 K36 [{"Toggle", "Warning"}]
       72 GETUPVAL                         R20 1
       73 GETTABLEKS                       R20 R20 K14 ["createElement"]
       75 GETUPVAL                         R21 3
       76 DUPTABLE                         R22 K38 [{"Disabled", "Selected", "OnClick", "Size"}]
       77 SETTABLEKS                       R5 R22 K5 ["Disabled"]
       79 SETTABLEKS                       R7 R22 K7 ["Selected"]
       81 SETTABLEKS                       R9 R22 K9 ["OnClick"]
       83 GETTABLEKS                       R23 R2 K39 ["settingsPage"]
       85 GETTABLEKS                       R23 R23 K40 ["toggleButtonSize"]
       87 SETTABLEKS                       R23 R22 K37 ["Size"]
       89 CALL                             R20 2 1
       90 SETTABLEKS                       R20 R19 K34 ["Toggle"]
       92 GETUPVAL                         R20 1
       93 GETTABLEKS                       R20 R20 K14 ["createElement"]
       95 GETUPVAL                         R21 4
       96 DUPTABLE                         R22 K43 [{["Size"], ["Style"] = "WarningStyle"}]
       97 GETIMPORT                        R23 K46 [UDim2.fromOffset]
       99 LOADN                            R24 16
      100 LOADN                            R25 16
      101 CALL                             R23 2 1
      102 SETTABLEKS                       R23 R22 K37 ["Size"]
      104 DUPTABLE                         R23 K49 [{"Tooltip", "HoverArea"}]
      105 GETUPVAL                         R24 1
      106 GETTABLEKS                       R24 R24 K14 ["createElement"]
      108 GETUPVAL                         R25 5
      109 DUPTABLE                         R26 K51 [{"Text"}]
      110 SETTABLEKS                       R13 R26 K50 ["Text"]
      112 CALL                             R24 2 1
      113 SETTABLEKS                       R24 R23 K47 ["Tooltip"]
      115 GETUPVAL                         R24 1
      116 GETTABLEKS                       R24 R24 K14 ["createElement"]
      118 GETUPVAL                         R25 6
      119 DUPTABLE                         R26 K54 [{["Cursor"] = "PointingHand"}]
      120 CALL                             R24 2 1
      121 SETTABLEKS                       R24 R23 K48 ["HoverArea"]
      123 CALL                             R20 3 1
      124 SETTABLEKS                       R20 R19 K35 ["Warning"]
      126 CALL                             R16 3 1
      127 MOVE                             R15 R16
      128 JUMP                             ; [+24]
      129 GETUPVAL                         R16 1
      130 GETTABLEKS                       R16 R16 K14 ["createElement"]
      132 GETUPVAL                         R17 3
      133 DUPTABLE                         R18 K55 [{"Disabled", "Selected", "LayoutOrder", "OnClick", "Size"}]
      134 SETTABLEKS                       R5 R18 K5 ["Disabled"]
      136 SETTABLEKS                       R7 R18 K7 ["Selected"]
      138 NAMECALL                         R19 R14 K31 ["getNextOrder"]
      140 CALL                             R19 1 1
      141 SETTABLEKS                       R19 R18 K6 ["LayoutOrder"]
      143 SETTABLEKS                       R9 R18 K9 ["OnClick"]
      145 GETTABLEKS                       R19 R2 K39 ["settingsPage"]
      147 GETTABLEKS                       R19 R19 K40 ["toggleButtonSize"]
      149 SETTABLEKS                       R19 R18 K37 ["Size"]
      151 CALL                             R16 2 1
      152 MOVE                             R15 R16
      153 GETUPVAL                         R16 1
      154 GETTABLEKS                       R16 R16 K14 ["createElement"]
      156 GETUPVAL                         R17 7
      157 DUPTABLE                         R18 K57 [{"Title", "TitleWidth", "LayoutOrder"}]
      158 SETTABLEKS                       R8 R18 K8 ["Title"]
      160 GETTABLEKS                       R19 R2 K39 ["settingsPage"]
      162 GETTABLEKS                       R19 R19 K58 ["toggleButtonTitleWidth"]
      164 SETTABLEKS                       R19 R18 K56 ["TitleWidth"]
      166 SETTABLEKS                       R6 R18 K6 ["LayoutOrder"]
      168 DUPTABLE                         R19 K62 [{"ToggleButton", "Description", "LinkText", "DescriptionWidth"}]
      169 SETTABLEKS                       R15 R19 K59 ["ToggleButton"]
      171 GETTABLEKS                       R20 R1 K4 ["Description"]
      173 JUMPIFNOT                        R20 ; [+63]
      174 JUMPIFNOT                        R10 ; [+5]
      175 GETTABLEKS                       R21 R2 K63 ["fontStyle"]
      177 GETTABLEKS                       R21 R21 K64 ["SmallError"]
      179 JUMP                             ; [+4]
      180 GETTABLEKS                       R21 R2 K63 ["fontStyle"]
      182 GETTABLEKS                       R21 R21 K65 ["Subtext"]
      184 GETUPVAL                         R22 1
      185 GETTABLEKS                       R22 R22 K14 ["createElement"]
      187 GETUPVAL                         R23 8
      188 DUPTABLE                         R24 K76 [{["Font"], ["TextSize"], ["TextColor"], ["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["LayoutOrder"], ["TextTransparency"], ["TextXAlignment"], ["TextYAlignment"], ["Text"], ["TextWrapped"] = True}]
      189 GETTABLEKS                       R25 R21 K66 ["Font"]
      191 SETTABLEKS                       R25 R24 K66 ["Font"]
      193 GETTABLEKS                       R25 R21 K67 ["TextSize"]
      195 SETTABLEKS                       R25 R24 K67 ["TextSize"]
      197 GETTABLEKS                       R25 R21 K77 ["TextColor3"]
      199 SETTABLEKS                       R25 R24 K68 ["TextColor"]
      201 GETIMPORT                        R25 K46 [UDim2.fromOffset]
      203 MOVE                             R26 R3
      204 LOADN                            R27 0
      205 CALL                             R25 2 1
      206 SETTABLEKS                       R25 R24 K37 ["Size"]
      208 GETIMPORT                        R25 K79 [Enum.AutomaticSize.Y]
      210 SETTABLEKS                       R25 R24 K15 ["AutomaticSize"]
      212 NAMECALL                         R25 R14 K31 ["getNextOrder"]
      214 CALL                             R25 1 1
      215 SETTABLEKS                       R25 R24 K6 ["LayoutOrder"]
      217 GETTABLEKS                       R26 R1 K5 ["Disabled"]
      219 JUMPIFNOT                        R26 ; [+2]
      220 LOADK                            R25 K80 [0.5]
      221 JUMP                             ; [+1]
      222 LOADN                            R25 0
      223 SETTABLEKS                       R25 R24 K71 ["TextTransparency"]
      225 GETIMPORT                        R25 K81 [Enum.TextXAlignment.Left]
      227 SETTABLEKS                       R25 R24 K72 ["TextXAlignment"]
      229 GETIMPORT                        R25 K83 [Enum.TextYAlignment.Top]
      231 SETTABLEKS                       R25 R24 K73 ["TextYAlignment"]
      233 SETTABLEKS                       R4 R24 K50 ["Text"]
      235 CALL                             R22 2 1
      236 MOVE                             R20 R22
      237 SETTABLEKS                       R20 R19 K4 ["Description"]
      239 GETTABLEKS                       R21 R1 K84 ["LinkMap"]
      241 JUMPIFNOT                        R21 ; [+65]
      242 GETTABLEKS                       R21 R1 K60 ["LinkText"]
      244 JUMPIFNOT                        R21 ; [+62]
      245 GETUPVAL                         R20 1
      246 GETTABLEKS                       R20 R20 K14 ["createElement"]
      248 GETUPVAL                         R21 9
      249 GETUPVAL                         R22 10
      250 GETTABLEKS                       R22 R22 K85 ["Dictionary"]
      252 GETTABLEKS                       R22 R22 K86 ["join"]
      254 DUPTABLE                         R23 K88 [{"Size", "LayoutOrder", "Text", "LinkMap", "TextProps", "HorizontalAlignment"}]
      255 GETIMPORT                        R24 K46 [UDim2.fromOffset]
      257 MOVE                             R25 R3
      258 LOADN                            R26 0
      259 CALL                             R24 2 1
      260 SETTABLEKS                       R24 R23 K37 ["Size"]
      262 NAMECALL                         R24 R14 K31 ["getNextOrder"]
      264 CALL                             R24 1 1
      265 SETTABLEKS                       R24 R23 K6 ["LayoutOrder"]
      267 GETTABLEKS                       R24 R1 K60 ["LinkText"]
      269 SETTABLEKS                       R24 R23 K50 ["Text"]
      271 GETTABLEKS                       R24 R1 K84 ["LinkMap"]
      273 SETTABLEKS                       R24 R23 K84 ["LinkMap"]
      275 GETUPVAL                         R24 10
      276 GETTABLEKS                       R24 R24 K85 ["Dictionary"]
      278 GETTABLEKS                       R24 R24 K86 ["join"]
      280 GETTABLEKS                       R25 R2 K63 ["fontStyle"]
      282 GETTABLEKS                       R25 R25 K65 ["Subtext"]
      284 DUPTABLE                         R26 K89 [{["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextTransparency"]}]
      285 GETIMPORT                        R27 K81 [Enum.TextXAlignment.Left]
      287 SETTABLEKS                       R27 R26 K72 ["TextXAlignment"]
      289 GETTABLEKS                       R28 R1 K5 ["Disabled"]
      291 JUMPIFNOT                        R28 ; [+2]
      292 LOADK                            R27 K80 [0.5]
      293 JUMP                             ; [+1]
      294 LOADN                            R27 0
      295 SETTABLEKS                       R27 R26 K71 ["TextTransparency"]
      297 CALL                             R24 2 1
      298 SETTABLEKS                       R24 R23 K87 ["TextProps"]
      300 GETIMPORT                        R24 K25 [Enum.HorizontalAlignment.Left]
      302 SETTABLEKS                       R24 R23 K16 ["HorizontalAlignment"]
      304 CALL                             R22 1 -1
      305 CALL                             R20 -1 1
      306 JUMP                             ; [+44]
      307 GETTABLEKS                       R20 R1 K11 ["LinkProps"]
      309 JUMPIFNOT                        R20 ; [+41]
      310 GETUPVAL                         R20 1
      311 GETTABLEKS                       R20 R20 K14 ["createElement"]
      313 GETUPVAL                         R21 11
      314 GETUPVAL                         R22 10
      315 GETTABLEKS                       R22 R22 K85 ["Dictionary"]
      317 GETTABLEKS                       R22 R22 K86 ["join"]
      319 MOVE                             R23 R11
      320 DUPTABLE                         R24 K93 [{["LinkPlaceholder"] = "[link]", ["MaxWidth"], ["LayoutOrder"], ["TextProps"], ["HorizontalAlignment"]}]
      321 SETTABLEKS                       R3 R24 K92 ["MaxWidth"]
      323 NAMECALL                         R25 R14 K31 ["getNextOrder"]
      325 CALL                             R25 1 1
      326 SETTABLEKS                       R25 R24 K6 ["LayoutOrder"]
      328 GETUPVAL                         R25 10
      329 GETTABLEKS                       R25 R25 K85 ["Dictionary"]
      331 GETTABLEKS                       R25 R25 K86 ["join"]
      333 GETTABLEKS                       R26 R2 K63 ["fontStyle"]
      335 GETTABLEKS                       R26 R26 K65 ["Subtext"]
      337 DUPTABLE                         R27 K94 [{["BackgroundTransparency"] = 1, ["TextXAlignment"]}]
      338 GETIMPORT                        R28 K81 [Enum.TextXAlignment.Left]
      340 SETTABLEKS                       R28 R27 K72 ["TextXAlignment"]
      342 CALL                             R25 2 1
      343 SETTABLEKS                       R25 R24 K87 ["TextProps"]
      345 GETIMPORT                        R25 K25 [Enum.HorizontalAlignment.Left]
      347 SETTABLEKS                       R25 R24 K16 ["HorizontalAlignment"]
      349 CALL                             R22 2 -1
      350 CALL                             R20 -1 1
      351 SETTABLEKS                       R20 R19 K60 ["LinkText"]
      353 GETUPVAL                         R20 1
      354 GETTABLEKS                       R20 R20 K14 ["createElement"]
      356 LOADK                            R21 K95 ["Frame"]
      357 NEWTABLE                         R22 8 0
      359 LOADN                            R23 1
      360 SETTABLEKS                       R23 R22 K69 ["BackgroundTransparency"]
      362 NAMECALL                         R23 R14 K31 ["getNextOrder"]
      364 CALL                             R23 1 1
      365 SETTABLEKS                       R23 R22 K6 ["LayoutOrder"]
      367 GETIMPORT                        R23 K97 [UDim2.fromScale]
      369 LOADN                            R24 1
      370 LOADN                            R25 0
      371 CALL                             R23 2 1
      372 SETTABLEKS                       R23 R22 K37 ["Size"]
      374 GETUPVAL                         R23 1
      375 GETTABLEKS                       R23 R23 K98 ["Ref"]
      377 GETTABLEKS                       R24 R0 K99 ["descriptionRef"]
      379 SETTABLE                         R24 R22 R23
      380 GETUPVAL                         R23 1
      381 GETTABLEKS                       R23 R23 K100 ["Change"]
      383 GETTABLEKS                       R23 R23 K101 ["AbsoluteSize"]
      385 GETTABLEKS                       R24 R0 K102 ["onResize"]
      387 SETTABLE                         R24 R22 R23
      388 CALL                             R20 2 1
      389 SETTABLEKS                       R20 R19 K61 ["DescriptionWidth"]
      391 CALL                             R16 3 -1
      392 RETURN                           R16 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Cryo"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K5 ["Packages"]
       27 GETTABLEKS                       R4 R4 K8 ["Framework"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R3 K9 ["ContextServices"]
       32 GETTABLEKS                       R5 R4 K10 ["withContext"]
       34 GETTABLEKS                       R6 R3 K11 ["Util"]
       36 GETTABLEKS                       R7 R3 K12 ["UI"]
       38 GETTABLEKS                       R8 R7 K13 ["HoverArea"]
       40 GETTABLEKS                       R9 R7 K14 ["Image"]
       42 GETTABLEKS                       R10 R7 K15 ["Pane"]
       44 GETTABLEKS                       R11 R7 K16 ["TitledFrame"]
       46 GETTABLEKS                       R12 R7 K17 ["ToggleButton"]
       48 GETTABLEKS                       R13 R7 K18 ["Tooltip"]
       50 GETTABLEKS                       R14 R7 K19 ["TextWithInlineLink"]
       52 GETTABLEKS                       R15 R7 K20 ["TextWithLinks"]
       54 GETTABLEKS                       R16 R7 K21 ["TextLabel"]
       56 GETTABLEKS                       R17 R6 K22 ["LayoutOrderIterator"]
       58 GETTABLEKS                       R18 R1 K23 ["PureComponent"]
       60 LOADK                            R20 K24 ["ToggleButtonWithTitle"]
       61 NAMECALL                         R18 R18 K25 ["extend"]
       63 CALL                             R18 2 1
       64 DUPCLOSURE                       R19 K26 [PROTO_1]
       65 CAPTURE                          VAL R1
       66 SETTABLEKS                       R19 R18 K27 ["init"]
       68 DUPCLOSURE                       R19 K28 [PROTO_3]
       69 CAPTURE                          VAL R17
       70 CAPTURE                          VAL R1
       71 CAPTURE                          VAL R10
       72 CAPTURE                          VAL R12
       73 CAPTURE                          VAL R9
       74 CAPTURE                          VAL R13
       75 CAPTURE                          VAL R8
       76 CAPTURE                          VAL R11
       77 CAPTURE                          VAL R16
       78 CAPTURE                          VAL R15
       79 CAPTURE                          VAL R2
       80 CAPTURE                          VAL R14
       81 SETTABLEKS                       R19 R18 K29 ["render"]
       83 MOVE                             R19 R5
       84 DUPTABLE                         R20 K31 [{"Stylizer"}]
       85 GETTABLEKS                       R21 R4 K30 ["Stylizer"]
       87 SETTABLEKS                       R21 R20 K30 ["Stylizer"]
       89 CALL                             R19 1 1
       90 MOVE                             R20 R18
       91 CALL                             R19 1 1
       92 MOVE                             R18 R19
       93 RETURN                           R18 1
