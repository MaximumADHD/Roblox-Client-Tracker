PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["props"]
        3 GETTABLEKS                       R2 R2 K1 ["Modal"]
        5 GETTABLEKS                       R3 R2 K2 ["onDropdownToggled"]
        7 LOADB                            R4 1
        8 CALL                             R3 1 0
        9 DUPTABLE                         R3 K5 [{["isShowingDropdown"] = True}]
       10 RETURN                           R3 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Disabled"]
        5 JUMPIFNOT                        R0 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R0 0
        8 NEWCLOSURE                       R2 P0
        9 CAPTURE                          UPVAL U0
       10 NAMECALL                         R0 R0 K2 ["setState"]
       12 CALL                             R0 2 0
       13 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Disabled"]
        5 JUMPIFNOT                        R0 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R0 0
        8 DUPTABLE                         R2 K4 [{["showDropDownButtonHovered"] = True}]
        9 NAMECALL                         R0 R0 K5 ["setState"]
       11 CALL                             R0 2 0
       12 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Disabled"]
        5 JUMPIFNOT                        R0 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R0 0
        8 DUPTABLE                         R2 K4 [{["showDropDownButtonHovered"] = False}]
        9 NAMECALL                         R0 R0 K5 ["setState"]
       11 CALL                             R0 2 0
       12 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Modal"]
        5 GETTABLEKS                       R1 R0 K2 ["onDropdownToggled"]
        7 LOADB                            R2 0
        8 CALL                             R1 1 0
        9 GETUPVAL                         R1 0
       10 DUPTABLE                         R3 K5 [{["isShowingDropdown"] = False}]
       11 NAMECALL                         R1 R1 K6 ["setState"]
       13 CALL                             R1 2 0
       14 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.Focus]
        4 JUMPIFNOTEQ                      R2 R3 ; [+5]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K4 ["closeDropdown"]
        9 CALL                             R2 0 0
       10 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["currentSelectionRef"]
        3 GETTABLEKS                       R1 R1 K1 ["current"]
        5 JUMPIFNOT                        R1 ; [+55]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["currentSelectionRef"]
        9 GETTABLEKS                       R1 R1 K1 ["current"]
       11 GETTABLEKS                       R2 R1 K2 ["AbsoluteSize"]
       13 GETTABLEKS                       R3 R1 K3 ["AbsolutePosition"]
       15 GETTABLEKS                       R4 R2 K4 ["X"]
       17 JUMPIF                           R4 ; [+3]
       18 GETUPVAL                         R4 1
       19 GETTABLEKS                       R4 R4 K5 ["DROPDOWN_WIDTH"]
       21 GETTABLEKS                       R7 R3 K7 ["y"]
       23 GETTABLEKS                       R8 R2 K7 ["y"]
       25 ADD                              R6 R7 R8
       26 ADDK                             R5 R6 K6 [2]
       27 GETTABLEKS                       R6 R3 K8 ["x"]
       29 GETUPVAL                         R7 0
       30 GETTABLEKS                       R7 R7 K9 ["state"]
       32 GETTABLEKS                       R7 R7 K10 ["dropDownWidth"]
       34 JUMPIFNOTEQ                      R7 R4 ; [+15]
       36 GETUPVAL                         R7 0
       37 GETTABLEKS                       R7 R7 K9 ["state"]
       39 GETTABLEKS                       R7 R7 K11 ["dropDownTop"]
       41 JUMPIFNOTEQ                      R7 R5 ; [+8]
       43 GETUPVAL                         R7 0
       44 GETTABLEKS                       R7 R7 K9 ["state"]
       46 GETTABLEKS                       R7 R7 K12 ["dropDownLeft"]
       48 JUMPIFEQ                         R7 R6 ; [+12]
       50 GETUPVAL                         R7 0
       51 DUPTABLE                         R9 K13 [{"dropDownWidth", "dropDownTop", "dropDownLeft"}]
       52 SETTABLEKS                       R4 R9 K10 ["dropDownWidth"]
       54 SETTABLEKS                       R5 R9 K11 ["dropDownTop"]
       56 SETTABLEKS                       R6 R9 K12 ["dropDownLeft"]
       58 NAMECALL                         R7 R7 K14 ["setState"]
       60 CALL                             R7 2 0
       61 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["props"]
        3 GETTABLEKS                       R2 R2 K1 ["onItemClicked"]
        5 JUMPIFNOT                        R2 ; [+8]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K0 ["props"]
        9 GETTABLEKS                       R2 R2 K1 ["onItemClicked"]
       11 MOVE                             R3 R0
       12 MOVE                             R4 R1
       13 CALL                             R2 2 0
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K2 ["closeDropdown"]
       17 CALL                             R2 0 0
       18 RETURN                           R0 0

PROTO_8:
        0 DUPTABLE                         R2 K3 [{[1] = False, ["showDropDownButtonHovered"] = False}]
        1 SETTABLEKS                       R2 R0 K4 ["state"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K5 ["createRef"]
        6 CALL                             R2 0 1
        7 SETTABLEKS                       R2 R0 K6 ["currentSelectionRef"]
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K5 ["createRef"]
       12 CALL                             R2 0 1
       13 SETTABLEKS                       R2 R0 K7 ["baseFrameRef"]
       15 NEWCLOSURE                       R2 P0
       16 CAPTURE                          VAL R0
       17 SETTABLEKS                       R2 R0 K8 ["openDropdown"]
       19 NEWCLOSURE                       R2 P1
       20 CAPTURE                          VAL R0
       21 SETTABLEKS                       R2 R0 K9 ["showDropDownButtonEntered"]
       23 NEWCLOSURE                       R2 P2
       24 CAPTURE                          VAL R0
       25 SETTABLEKS                       R2 R0 K10 ["showDropDownButtonLeft"]
       27 NEWCLOSURE                       R2 P3
       28 CAPTURE                          VAL R0
       29 SETTABLEKS                       R2 R0 K11 ["closeDropdown"]
       31 NEWCLOSURE                       R2 P4
       32 CAPTURE                          VAL R0
       33 SETTABLEKS                       R2 R0 K12 ["focusLost"]
       35 NEWCLOSURE                       R2 P5
       36 CAPTURE                          VAL R0
       37 CAPTURE                          UPVAL U1
       38 SETTABLEKS                       R2 R0 K13 ["refresh"]
       40 NEWCLOSURE                       R2 P6
       41 CAPTURE                          VAL R0
       42 SETTABLEKS                       R2 R0 K14 ["onItemClicked"]
       44 RETURN                           R0 0

PROTO_9:
        0 LOADB                            R1 1
        1 GETTABLEKS                       R2 R0 K0 ["selectable"]
        3 JUMPIFEQKNIL                     R2 ; [+3]
        5 GETTABLEKS                       R1 R0 K0 ["selectable"]
        7 RETURN                           R1 1

PROTO_10:
        0 GETIMPORT                        R1 K1 [ipairs]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 3
        4 FORGPREP_INEXT                   R1
        5 LOADB                            R6 1
        6 GETTABLEKS                       R7 R5 K2 ["selectable"]
        8 JUMPIFEQKNIL                     R7 ; [+3]
       10 GETTABLEKS                       R6 R5 K2 ["selectable"]
       12 JUMPIFNOT                        R6 ; [+1]
       13 RETURN                           R4 1
       14 FORGLOOP                         R1 2 [inext] ; [-10]
       16 GETIMPORT                        R1 K4 [warn]
       18 LOADK                            R2 K5 ["No selectable items found in DropdownMenu"]
       19 CALL                             R1 1 0
       20 LOADN                            R1 1
       21 RETURN                           R1 1

PROTO_11:
        0 GETTABLEKS                       R1 R0 K0 ["refresh"]
        2 CALL                             R1 0 0
        3 RETURN                           R0 0

PROTO_12:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Stylizer"]
        6 GETTABLEKS                       R4 R1 K3 ["menuKey"]
        8 GETTABLEKS                       R5 R1 K4 ["Position"]
       10 GETTABLEKS                       R6 R1 K5 ["Size"]
       12 GETTABLEKS                       R8 R1 K7 ["LayoutOrder"]
       14 ORK                              R7 R8 K6 [0]
       15 GETTABLEKS                       R8 R1 K8 ["items"]
       17 JUMPIF                           R8 ; [+2]
       18 NEWTABLE                         R8 0 0
       20 LENGTH                           R9 R8
       21 GETTABLEKS                       R12 R1 K10 ["visibleDropDownCount"]
       23 ORK                              R11 R12 K9 [5]
       24 FASTCALL2                        MATH_MIN R11 R9 ; [+4]
       26 MOVE                             R12 R9
       27 GETIMPORT                        R10 K13 [math.min]
       29 CALL                             R10 2 1
       30 GETTABLEKS                       R12 R1 K15 ["rowHeight"]
       32 ORK                              R11 R12 K14 [24]
       33 GETTABLEKS                       R13 R1 K17 ["selectedDropDownIndex"]
       35 ORK                              R12 R13 K16 [1]
       36 GETTABLEKS                       R13 R1 K18 ["fontSize"]
       38 JUMPIF                           R13 ; [+3]
       39 GETUPVAL                         R13 0
       40 GETTABLEKS                       R13 R13 K19 ["FONT_SIZE_MEDIUM"]
       42 GETTABLEKS                       R14 R1 K20 ["setDropdownHeight"]
       44 LENGTH                           R15 R8
       45 JUMPIFNOTLT                      R15 R12 ; [+2]
       47 LOADN                            R12 0
       48 LOADB                            R15 0
       49 LOADN                            R16 0
       50 JUMPIFNOTLT                      R16 R12 ; [+16]
       52 LOADB                            R15 0
       53 LENGTH                           R16 R8
       54 JUMPIFNOTLE                      R12 R16 ; [+12]
       56 GETTABLE                         R15 R8 R12
       57 JUMPIFNOT                        R15 ; [+9]
       58 GETTABLE                         R17 R8 R12
       59 LOADB                            R16 1
       60 GETTABLEKS                       R18 R17 K21 ["selectable"]
       62 JUMPIFEQKNIL                     R18 ; [+3]
       64 GETTABLEKS                       R16 R17 K21 ["selectable"]
       66 NOT                              R15 R16
       67 JUMPIFNOT                        R15 ; [+4]
       68 GETUPVAL                         R16 1
       69 MOVE                             R17 R8
       70 CALL                             R16 1 1
       71 MOVE                             R12 R16
       72 LOADB                            R16 0
       73 LOADN                            R17 0
       74 JUMPIFNOTLT                      R17 R12 ; [+6]
       76 LENGTH                           R17 R8
       77 JUMPIFLE                         R12 R17 ; [+2]
       79 LOADB                            R16 0 +1
       80 LOADB                            R16 1
       81 GETTABLEKS                       R17 R1 K22 ["Localization"]
       83 LOADK                            R19 K23 ["Dropdown"]
       84 LOADK                            R20 K24 ["ChooseOne"]
       85 NAMECALL                         R17 R17 K25 ["getText"]
       87 CALL                             R17 3 1
       88 JUMPIFNOT                        R16 ; [+9]
       89 GETTABLE                         R18 R8 R12
       90 JUMPIFNOT                        R18 ; [+7]
       91 GETTABLE                         R18 R8 R12
       92 GETTABLEKS                       R18 R18 K26 ["name"]
       94 JUMPIFNOT                        R18 ; [+3]
       95 GETTABLE                         R18 R8 R12
       96 GETTABLEKS                       R17 R18 K26 ["name"]
       98 GETUPVAL                         R18 0
       99 GETTABLEKS                       R18 R18 K27 ["DROPDOWN_SELECTED_BAR"]
      101 GETUPVAL                         R20 0
      102 GETTABLEKS                       R20 R20 K28 ["DROPDOWN_TEXT_INSET"]
      104 ADD                              R19 R18 R20
      105 GETUPVAL                         R22 0
      106 GETTABLEKS                       R22 R22 K29 ["DROPDOWN_ICON_SIZE"]
      108 MUL                              R21 R22 R13
      109 GETUPVAL                         R22 0
      110 GETTABLEKS                       R22 R22 K19 ["FONT_SIZE_MEDIUM"]
      112 DIV                              R20 R21 R22
      113 GETUPVAL                         R21 0
      114 GETTABLEKS                       R21 R21 K30 ["DROPDOWN_ICON_FROM_RIGHT"]
      116 GETTABLEKS                       R22 R3 K31 ["dropdownMenu"]
      118 GETTABLEKS                       R23 R22 K32 ["currentSelection"]
      120 GETTABLEKS                       R24 R2 K33 ["showDropDownButtonHovered"]
      122 GETTABLEKS                       R25 R2 K34 ["isShowingDropdown"]
      124 OR                               R26 R25 R24
      125 JUMPIFNOT                        R26 ; [+3]
      126 GETTABLEKS                       R27 R23 K35 ["borderSelectedColor"]
      128 JUMPIF                           R27 ; [+2]
      129 GETTABLEKS                       R27 R23 K36 ["borderColor"]
      131 GETTABLEKS                       R29 R1 K37 ["Disabled"]
      133 JUMPIFNOT                        R29 ; [+3]
      134 GETTABLEKS                       R28 R23 K38 ["backgroundDisabledColor"]
      136 JUMP                             ; [+6]
      137 JUMPIFNOT                        R26 ; [+3]
      138 GETTABLEKS                       R28 R23 K39 ["backgroundSelectedColor"]
      140 JUMP                             ; [+2]
      141 GETTABLEKS                       R28 R23 K40 ["backgroundColor"]
      143 JUMPIFNOT                        R26 ; [+3]
      144 GETTABLEKS                       R29 R23 K41 ["textSelectedColor"]
      146 JUMPIF                           R29 ; [+2]
      147 GETTABLEKS                       R29 R23 K42 ["textColor"]
      149 GETTABLEKS                       R30 R23 K43 ["dropdownIconColor"]
      151 GETIMPORT                        R31 K46 [UDim2.fromScale]
      153 LOADN                            R32 1
      154 LOADN                            R33 1
      155 CALL                             R31 2 1
      156 GETUPVAL                         R32 2
      157 GETTABLEKS                       R32 R32 K47 ["createElement"]
      159 LOADK                            R33 K48 ["Frame"]
      160 NEWTABLE                         R34 8 0
      162 SETTABLEKS                       R5 R34 K4 ["Position"]
      164 SETTABLEKS                       R6 R34 K5 ["Size"]
      166 LOADN                            R35 1
      167 SETTABLEKS                       R35 R34 K49 ["BackgroundTransparency"]
      169 GETUPVAL                         R35 2
      170 GETTABLEKS                       R35 R35 K50 ["Ref"]
      172 GETTABLEKS                       R36 R0 K51 ["baseFrameRef"]
      174 SETTABLE                         R36 R34 R35
      175 SETTABLEKS                       R7 R34 K7 ["LayoutOrder"]
      177 DUPTABLE                         R35 K54 [{"CurrentSelection", "DropdownItemsWrapper"}]
      178 GETUPVAL                         R36 2
      179 GETTABLEKS                       R36 R36 K47 ["createElement"]
      181 GETUPVAL                         R37 3
      182 NEWTABLE                         R38 16 0
      184 SETTABLEKS                       R31 R38 K5 ["Size"]
      186 SETTABLEKS                       R28 R38 K55 ["BackgroundColor3"]
      188 SETTABLEKS                       R27 R38 K56 ["BorderColor3"]
      190 GETUPVAL                         R39 2
      191 GETTABLEKS                       R39 R39 K50 ["Ref"]
      193 GETTABLEKS                       R40 R0 K57 ["currentSelectionRef"]
      195 SETTABLE                         R40 R38 R39
      196 GETUPVAL                         R39 2
      197 GETTABLEKS                       R39 R39 K58 ["Event"]
      199 GETTABLEKS                       R39 R39 K59 ["Activated"]
      201 GETTABLEKS                       R40 R0 K60 ["openDropdown"]
      203 SETTABLE                         R40 R38 R39
      204 GETUPVAL                         R39 2
      205 GETTABLEKS                       R39 R39 K58 ["Event"]
      207 GETTABLEKS                       R39 R39 K61 ["MouseEnter"]
      209 GETTABLEKS                       R40 R0 K62 ["showDropDownButtonEntered"]
      211 SETTABLE                         R40 R38 R39
      212 GETUPVAL                         R39 2
      213 GETTABLEKS                       R39 R39 K58 ["Event"]
      215 GETTABLEKS                       R39 R39 K63 ["MouseLeave"]
      217 GETTABLEKS                       R40 R0 K64 ["showDropDownButtonLeft"]
      219 SETTABLE                         R40 R38 R39
      220 GETUPVAL                         R39 2
      221 GETTABLEKS                       R39 R39 K58 ["Event"]
      223 GETTABLEKS                       R39 R39 K65 ["InputEnded"]
      225 GETTABLEKS                       R40 R0 K66 ["focusLost"]
      227 SETTABLE                         R40 R38 R39
      228 GETUPVAL                         R39 2
      229 GETTABLEKS                       R39 R39 K67 ["Change"]
      231 GETTABLEKS                       R39 R39 K68 ["AbsolutePosition"]
      233 GETTABLEKS                       R40 R0 K69 ["refresh"]
      235 SETTABLE                         R40 R38 R39
      236 GETUPVAL                         R39 2
      237 GETTABLEKS                       R39 R39 K67 ["Change"]
      239 GETTABLEKS                       R39 R39 K70 ["AbsoluteSize"]
      241 GETTABLEKS                       R40 R0 K69 ["refresh"]
      243 SETTABLE                         R40 R38 R39
      244 DUPTABLE                         R39 K73 [{"CurrentSelectionLabel", "DropDownIcon"}]
      245 GETUPVAL                         R40 2
      246 GETTABLEKS                       R40 R40 K47 ["createElement"]
      248 LOADK                            R41 K74 ["TextLabel"]
      249 DUPTABLE                         R42 K84 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["TextColor3"], ["Text"], ["Font"], ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["ClipsDescendants"] = True, ["TextTruncate"]}]
      250 GETIMPORT                        R43 K86 [UDim2.fromOffset]
      252 MOVE                             R44 R19
      253 LOADN                            R45 0
      254 CALL                             R43 2 1
      255 SETTABLEKS                       R43 R42 K4 ["Position"]
      257 GETIMPORT                        R43 K88 [UDim2.new]
      259 LOADN                            R44 1
      260 ADD                              R47 R19 R20
      261 ADD                              R46 R47 R21
      262 MINUS                            R45 R46
      263 LOADN                            R46 1
      264 LOADN                            R47 0
      265 CALL                             R43 4 1
      266 SETTABLEKS                       R43 R42 K5 ["Size"]
      268 SETTABLEKS                       R29 R42 K75 ["TextColor3"]
      270 SETTABLEKS                       R17 R42 K76 ["Text"]
      272 GETUPVAL                         R43 0
      273 GETTABLEKS                       R43 R43 K89 ["FONT"]
      275 SETTABLEKS                       R43 R42 K77 ["Font"]
      277 SETTABLEKS                       R13 R42 K78 ["TextSize"]
      279 GETIMPORT                        R43 K92 [Enum.TextXAlignment.Left]
      281 SETTABLEKS                       R43 R42 K79 ["TextXAlignment"]
      283 GETIMPORT                        R43 K94 [Enum.TextYAlignment.Center]
      285 SETTABLEKS                       R43 R42 K80 ["TextYAlignment"]
      287 GETIMPORT                        R43 K96 [Enum.TextTruncate.AtEnd]
      289 SETTABLEKS                       R43 R42 K83 ["TextTruncate"]
      291 CALL                             R40 2 1
      292 SETTABLEKS                       R40 R39 K71 ["CurrentSelectionLabel"]
      294 GETUPVAL                         R40 2
      295 GETTABLEKS                       R40 R40 K47 ["createElement"]
      297 LOADK                            R41 K97 ["ImageLabel"]
      298 DUPTABLE                         R42 K102 [{["AnchorPoint"], ["Size"], ["Position"], ["Image"], ["Rotation"], ["ImageColor3"], ["BackgroundTransparency"] = 1}]
      299 GETIMPORT                        R43 K104 [Vector2.new]
      301 LOADN                            R44 1
      302 LOADK                            R45 K105 [0.5]
      303 CALL                             R43 2 1
      304 SETTABLEKS                       R43 R42 K98 ["AnchorPoint"]
      306 GETIMPORT                        R43 K86 [UDim2.fromOffset]
      308 MOVE                             R44 R20
      309 MOVE                             R45 R20
      310 CALL                             R43 2 1
      311 SETTABLEKS                       R43 R42 K5 ["Size"]
      313 GETIMPORT                        R43 K88 [UDim2.new]
      315 LOADN                            R44 1
      316 MINUS                            R45 R21
      317 LOADK                            R46 K105 [0.5]
      318 LOADN                            R47 0
      319 CALL                             R43 4 1
      320 SETTABLEKS                       R43 R42 K4 ["Position"]
      322 GETUPVAL                         R43 4
      323 GETTABLEKS                       R43 R43 K106 ["ARROW_DOWN_ICON"]
      325 SETTABLEKS                       R43 R42 K99 ["Image"]
      327 JUMPIFNOT                        R25 ; [+2]
      328 LOADN                            R43 180
      329 JUMP                             ; [+1]
      330 LOADN                            R43 0
      331 SETTABLEKS                       R43 R42 K100 ["Rotation"]
      333 SETTABLEKS                       R30 R42 K101 ["ImageColor3"]
      335 CALL                             R40 2 1
      336 SETTABLEKS                       R40 R39 K72 ["DropDownIcon"]
      338 CALL                             R36 3 1
      339 SETTABLEKS                       R36 R35 K52 ["CurrentSelection"]
      341 MOVE                             R36 R25
      342 JUMPIFNOT                        R36 ; [+47]
      343 GETUPVAL                         R36 2
      344 GETTABLEKS                       R36 R36 K47 ["createElement"]
      346 GETUPVAL                         R37 5
      347 DUPTABLE                         R38 K109 [{["Priority"] = 2}]
      348 DUPTABLE                         R39 K111 [{"DropdownItemsList"}]
      349 GETUPVAL                         R40 2
      350 GETTABLEKS                       R40 R40 K47 ["createElement"]
      352 GETUPVAL                         R41 6
      353 DUPTABLE                         R42 K118 [{"listKey", "items", "visibleDropDownCount", "rowHeight", "fontSize", "onItemClicked", "closeDropdown", "setDropdownHeight", "dropDownWidth", "top", "left"}]
      354 SETTABLEKS                       R4 R42 K112 ["listKey"]
      356 SETTABLEKS                       R8 R42 K8 ["items"]
      358 SETTABLEKS                       R10 R42 K10 ["visibleDropDownCount"]
      360 SETTABLEKS                       R11 R42 K15 ["rowHeight"]
      362 SETTABLEKS                       R13 R42 K18 ["fontSize"]
      364 GETTABLEKS                       R43 R0 K113 ["onItemClicked"]
      366 SETTABLEKS                       R43 R42 K113 ["onItemClicked"]
      368 GETTABLEKS                       R43 R0 K114 ["closeDropdown"]
      370 SETTABLEKS                       R43 R42 K114 ["closeDropdown"]
      372 SETTABLEKS                       R14 R42 K20 ["setDropdownHeight"]
      374 GETTABLEKS                       R43 R2 K115 ["dropDownWidth"]
      376 SETTABLEKS                       R43 R42 K115 ["dropDownWidth"]
      378 GETTABLEKS                       R43 R2 K119 ["dropDownTop"]
      380 SETTABLEKS                       R43 R42 K116 ["top"]
      382 GETTABLEKS                       R43 R2 K120 ["dropDownLeft"]
      384 SETTABLEKS                       R43 R42 K117 ["left"]
      386 CALL                             R40 2 1
      387 SETTABLEKS                       R40 R39 K110 ["DropdownItemsList"]
      389 CALL                             R36 3 1
      390 SETTABLEKS                       R36 R35 K53 ["DropdownItemsWrapper"]
      392 CALL                             R32 3 -1
      393 RETURN                           R32 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R1 R0 K3 ["Packages"]
       11 GETIMPORT                        R2 K5 [require]
       13 GETTABLEKS                       R3 R1 K6 ["Roact"]
       15 CALL                             R2 1 1
       16 GETIMPORT                        R3 K5 [require]
       18 GETTABLEKS                       R4 R1 K7 ["Framework"]
       20 CALL                             R3 1 1
       21 GETTABLEKS                       R4 R0 K8 ["Src"]
       23 GETTABLEKS                       R4 R4 K9 ["Util"]
       25 GETIMPORT                        R5 K5 [require]
       27 GETTABLEKS                       R6 R4 K10 ["Constants"]
       29 CALL                             R5 1 1
       30 GETIMPORT                        R6 K5 [require]
       32 GETTABLEKS                       R7 R0 K8 ["Src"]
       34 GETTABLEKS                       R7 R7 K11 ["ContextServices"]
       36 GETTABLEKS                       R7 R7 K12 ["ModalContext"]
       38 CALL                             R6 1 1
       39 GETIMPORT                        R7 K5 [require]
       41 GETTABLEKS                       R8 R4 K13 ["Images"]
       43 CALL                             R7 1 1
       44 GETTABLEKS                       R8 R3 K14 ["UI"]
       46 GETTABLEKS                       R8 R8 K15 ["ShowOnTop"]
       48 GETTABLEKS                       R9 R3 K11 ["ContextServices"]
       50 GETTABLEKS                       R10 R9 K16 ["withContext"]
       52 GETTABLEKS                       R11 R0 K8 ["Src"]
       54 GETTABLEKS                       R11 R11 K17 ["Components"]
       56 GETIMPORT                        R12 K5 [require]
       58 GETTABLEKS                       R13 R11 K18 ["RoundButton"]
       60 CALL                             R12 1 1
       61 GETIMPORT                        R13 K5 [require]
       63 GETTABLEKS                       R14 R11 K19 ["DropdownItemsList"]
       65 CALL                             R13 1 1
       66 GETTABLEKS                       R14 R2 K20 ["PureComponent"]
       68 LOADK                            R16 K21 ["DropdownMenu"]
       69 NAMECALL                         R14 R14 K22 ["extend"]
       71 CALL                             R14 2 1
       72 DUPCLOSURE                       R15 K23 [PROTO_8]
       73 CAPTURE                          VAL R2
       74 CAPTURE                          VAL R5
       75 SETTABLEKS                       R15 R14 K24 ["init"]
       77 DUPCLOSURE                       R15 K25 [PROTO_9]
       78 DUPCLOSURE                       R16 K26 [PROTO_10]
       79 DUPCLOSURE                       R17 K27 [PROTO_11]
       80 SETTABLEKS                       R17 R14 K28 ["didMount"]
       82 DUPCLOSURE                       R17 K29 [PROTO_12]
       83 CAPTURE                          VAL R5
       84 CAPTURE                          VAL R16
       85 CAPTURE                          VAL R2
       86 CAPTURE                          VAL R12
       87 CAPTURE                          VAL R7
       88 CAPTURE                          VAL R8
       89 CAPTURE                          VAL R13
       90 SETTABLEKS                       R17 R14 K30 ["render"]
       92 MOVE                             R17 R10
       93 DUPTABLE                         R18 K34 [{"Stylizer", "Localization", "Modal"}]
       94 GETTABLEKS                       R19 R9 K31 ["Stylizer"]
       96 SETTABLEKS                       R19 R18 K31 ["Stylizer"]
       98 GETTABLEKS                       R19 R9 K32 ["Localization"]
      100 SETTABLEKS                       R19 R18 K32 ["Localization"]
      102 SETTABLEKS                       R6 R18 K33 ["Modal"]
      104 CALL                             R17 1 1
      105 MOVE                             R18 R14
      106 CALL                             R17 1 1
      107 MOVE                             R14 R17
      108 RETURN                           R14 1
