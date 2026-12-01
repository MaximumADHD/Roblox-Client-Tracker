PROTO_0:
        0 DUPTABLE                         R0 K2 [{"OtherPlaceholder", "Skip"}]
        1 GETUPVAL                         R1 0
        2 LOADK                            R3 K3 ["QuestionAnswer"]
        3 LOADK                            R4 K0 ["OtherPlaceholder"]
        4 NAMECALL                         R1 R1 K4 ["getText"]
        6 CALL                             R1 3 1
        7 SETTABLEKS                       R1 R0 K0 ["OtherPlaceholder"]
        9 GETUPVAL                         R1 0
       10 LOADK                            R3 K3 ["QuestionAnswer"]
       11 LOADK                            R4 K1 ["Skip"]
       12 NAMECALL                         R1 R1 K4 ["getText"]
       14 CALL                             R1 3 1
       15 SETTABLEKS                       R1 R0 K1 ["Skip"]
       17 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["onFocused"]
        6 JUMPIFNOT                        R0 ; [+4]
        7 GETUPVAL                         R0 1
        8 GETTABLEKS                       R0 R0 K0 ["onFocused"]
       10 CALL                             R0 0 0
       11 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R3 0
        1 LOADB                            R4 0
        2 CALL                             R3 1 0
        3 JUMPIFNOT                        R1 ; [+8]
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K0 ["onReturnPressed"]
        7 JUMPIFNOT                        R3 ; [+4]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K0 ["onReturnPressed"]
       11 CALL                             R3 0 0
       12 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["CursorPosition"]
        2 JUMPIFEQKN                       R1 K1 [-1] ; [+4]
        4 GETUPVAL                         R2 0
        5 SETTABLEKS                       R1 R2 K2 ["current"]
        7 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["Text"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["customText"]
        5 JUMPIFEQ                         R1 R2 ; [+7]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K2 ["onTextChanged"]
       10 GETTABLEKS                       R2 R0 K0 ["Text"]
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onReturnPressed"]
        3 JUMPIFNOT                        R0 ; [+4]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["onReturnPressed"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETTABLEKS                       R2 R1 K2 ["Typography"]
        8 GETTABLEKS                       R2 R2 K3 ["BodySmall"]
       10 GETTABLEKS                       R3 R1 K4 ["Color"]
       12 GETTABLEKS                       R3 R3 K5 ["Content"]
       14 GETTABLEKS                       R3 R3 K6 ["Emphasis"]
       16 GETTABLEKS                       R4 R1 K4 ["Color"]
       18 GETTABLEKS                       R4 R4 K5 ["Content"]
       20 GETTABLEKS                       R4 R4 K7 ["Muted"]
       22 GETUPVAL                         R5 1
       23 CALL                             R5 0 1
       24 GETUPVAL                         R6 2
       25 GETTABLEKS                       R6 R6 K8 ["useMemo"]
       27 DUPCLOSURE                       R7 K9 [PROTO_0]
       28 CAPTURE                          UPVAL U3
       29 NEWTABLE                         R8 0 1
       31 GETUPVAL                         R9 3
       32 GETTABLEKS                       R9 R9 K10 ["locale"]
       34 SETLIST                          R8 R9 1 [1]
       36 CALL                             R6 2 1
       37 GETUPVAL                         R7 2
       38 GETTABLEKS                       R7 R7 K11 ["useRef"]
       40 LOADNIL                          R8
       41 CALL                             R7 1 1
       42 GETUPVAL                         R8 2
       43 GETTABLEKS                       R8 R8 K12 ["useState"]
       45 LOADB                            R9 0
       46 CALL                             R8 1 2
       47 NEWCLOSURE                       R10 P1
       48 CAPTURE                          VAL R9
       49 CAPTURE                          VAL R0
       50 GETUPVAL                         R11 2
       51 GETTABLEKS                       R11 R11 K13 ["useCallback"]
       53 NEWCLOSURE                       R12 P2
       54 CAPTURE                          VAL R9
       55 CAPTURE                          VAL R0
       56 NEWTABLE                         R13 0 1
       58 GETTABLEKS                       R14 R0 K14 ["onReturnPressed"]
       60 SETLIST                          R13 R14 1 [1]
       62 CALL                             R11 2 1
       63 GETUPVAL                         R12 2
       64 GETTABLEKS                       R12 R12 K13 ["useCallback"]
       66 NEWCLOSURE                       R13 P3
       67 CAPTURE                          VAL R7
       68 NEWTABLE                         R14 0 0
       70 CALL                             R12 2 1
       71 GETUPVAL                         R13 4
       72 GETTABLEKS                       R13 R13 K15 ["get"]
       74 CALL                             R13 0 1
       75 GETTABLEKS                       R15 R0 K16 ["customText"]
       77 JUMPIFNOTEQKS                    R15 K17 [""] ; [+2]
       79 LOADB                            R14 0 +1
       80 LOADB                            R14 1
       81 MOVE                             R15 R8
       82 JUMPIF                           R15 ; [+5]
       83 MOVE                             R15 R14
       84 JUMPIFNOT                        R15 ; [+3]
       85 GETTABLEKS                       R16 R0 K18 ["hasOptionSelected"]
       87 NOT                              R15 R16
       88 GETUPVAL                         R16 5
       89 GETUPVAL                         R17 6
       90 DUPTABLE                         R18 K23 [{["tag"] = "col size-full-0 auto-y", ["GroupTransparency"], ["LayoutOrder"]}]
       91 GETTABLEKS                       R20 R0 K18 ["hasOptionSelected"]
       93 JUMPIFNOT                        R20 ; [+2]
       94 LOADK                            R19 K24 [0.5]
       95 JUMP                             ; [+1]
       96 LOADN                            R19 0
       97 SETTABLEKS                       R19 R18 K21 ["GroupTransparency"]
       99 GETTABLEKS                       R19 R0 K22 ["LayoutOrder"]
      101 SETTABLEKS                       R19 R18 K22 ["LayoutOrder"]
      103 DUPTABLE                         R19 K26 [{"Row"}]
      104 GETUPVAL                         R20 5
      105 GETUPVAL                         R21 6
      106 DUPTABLE                         R22 K27 [{"tag", "LayoutOrder"}]
      107 NEWTABLE                         R23 2 0
      109 LOADB                            R24 1
      110 SETTABLEKS                       R24 R23 K28 ["row align-y-center gap-medium size-full-0 auto-y padding-x-small padding-y-xsmall radius-small"]
      112 SETTABLEKS                       R15 R23 K29 ["bg-shift-200"]
      114 SETTABLEKS                       R23 R22 K19 ["tag"]
      116 MOVE                             R23 R5
      117 CALL                             R23 0 1
      118 SETTABLEKS                       R23 R22 K22 ["LayoutOrder"]
      120 DUPTABLE                         R23 K34 [{"KeyLabel", "InputContainer", "ConfirmButton", "SkipButton"}]
      121 GETTABLEKS                       R24 R0 K35 ["index"]
      123 JUMPIFNOT                        R24 ; [+27]
      124 GETUPVAL                         R24 5
      125 GETUPVAL                         R25 6
      126 DUPTABLE                         R26 K37 [{["tag"] = "col align-x-center align-y-center size-500-500 radius-small bg-shift-200", ["LayoutOrder"]}]
      127 MOVE                             R27 R5
      128 CALL                             R27 0 1
      129 SETTABLEKS                       R27 R26 K22 ["LayoutOrder"]
      131 DUPTABLE                         R27 K39 [{"Number"}]
      132 GETUPVAL                         R28 5
      133 GETUPVAL                         R29 7
      134 DUPTABLE                         R30 K42 [{["tag"] = "auto-xy text-caption-small text-align-x-center content-emphasis", ["Text"], ["LayoutOrder"]}]
      135 GETTABLEKS                       R32 R0 K35 ["index"]
      137 FASTCALL1                        TOSTRING R32 ; [+2]
      138 GETIMPORT                        R31 K44 [tostring]
      140 CALL                             R31 1 1
      141 SETTABLEKS                       R31 R30 K41 ["Text"]
      143 MOVE                             R31 R5
      144 CALL                             R31 0 1
      145 SETTABLEKS                       R31 R30 K22 ["LayoutOrder"]
      147 CALL                             R28 2 1
      148 SETTABLEKS                       R28 R27 K38 ["Number"]
      150 CALL                             R24 3 1
      151 SETTABLEKS                       R24 R23 K30 ["KeyLabel"]
      153 GETUPVAL                         R24 5
      154 GETUPVAL                         R25 6
      155 DUPTABLE                         R26 K46 [{["tag"] = "align-y-center fill auto-y", ["LayoutOrder"]}]
      156 MOVE                             R27 R5
      157 CALL                             R27 0 1
      158 SETTABLEKS                       R27 R26 K22 ["LayoutOrder"]
      160 DUPTABLE                         R27 K48 [{"Input"}]
      161 GETUPVAL                         R28 5
      162 LOADK                            R29 K49 ["TextBox"]
      163 NEWTABLE                         R30 32 0
      165 GETTABLEKS                       R31 R0 K16 ["customText"]
      167 SETTABLEKS                       R31 R30 K41 ["Text"]
      169 GETTABLEKS                       R31 R6 K50 ["OtherPlaceholder"]
      171 SETTABLEKS                       R31 R30 K51 ["PlaceholderText"]
      173 GETTABLEKS                       R31 R4 K52 ["Color3"]
      175 SETTABLEKS                       R31 R30 K53 ["PlaceholderColor3"]
      177 GETTABLEKS                       R31 R3 K52 ["Color3"]
      179 SETTABLEKS                       R31 R30 K54 ["TextColor3"]
      181 GETTABLEKS                       R31 R3 K55 ["Transparency"]
      183 SETTABLEKS                       R31 R30 K56 ["TextTransparency"]
      185 GETUPVAL                         R31 8
      186 GETTABLEKS                       R32 R2 K57 ["Font"]
      188 CALL                             R31 1 1
      189 SETTABLEKS                       R31 R30 K58 ["FontFace"]
      191 GETTABLEKS                       R31 R2 K59 ["FontSize"]
      193 SETTABLEKS                       R31 R30 K60 ["TextSize"]
      195 GETTABLEKS                       R31 R2 K61 ["LineHeight"]
      197 SETTABLEKS                       R31 R30 K61 ["LineHeight"]
      199 GETIMPORT                        R31 K65 [Enum.TextXAlignment.Left]
      201 SETTABLEKS                       R31 R30 K63 ["TextXAlignment"]
      203 LOADB                            R31 1
      204 SETTABLEKS                       R31 R30 K66 ["TextWrapped"]
      206 LOADB                            R31 0
      207 SETTABLEKS                       R31 R30 K67 ["ClearTextOnFocus"]
      209 LOADN                            R31 1
      210 SETTABLEKS                       R31 R30 K68 ["BackgroundTransparency"]
      212 GETIMPORT                        R31 K71 [UDim2.new]
      214 LOADN                            R32 1
      215 LOADN                            R33 0
      216 LOADN                            R34 0
      217 LOADN                            R35 16
      218 CALL                             R31 4 1
      219 SETTABLEKS                       R31 R30 K72 ["Size"]
      221 GETIMPORT                        R31 K75 [Enum.AutomaticSize.Y]
      223 SETTABLEKS                       R31 R30 K73 ["AutomaticSize"]
      225 GETTABLEKS                       R32 R13 K76 ["isRobloxScriptSecurity"]
      227 CALL                             R32 0 1
      228 JUMPIFNOT                        R32 ; [+2]
      229 LOADB                            R31 1
      230 JUMP                             ; [+1]
      231 LOADNIL                          R31
      232 SETTABLEKS                       R31 R30 K77 ["ShouldEmitUpAndDownArrowEvents"]
      234 GETTABLEKS                       R31 R0 K78 ["textBoxRef"]
      236 SETTABLEKS                       R31 R30 K79 ["ref"]
      238 GETUPVAL                         R31 2
      239 GETTABLEKS                       R31 R31 K80 ["Event"]
      241 GETTABLEKS                       R31 R31 K81 ["Changed"]
      243 NEWCLOSURE                       R32 P4
      244 CAPTURE                          VAL R0
      245 SETTABLE                         R32 R30 R31
      246 GETUPVAL                         R31 2
      247 GETTABLEKS                       R31 R31 K80 ["Event"]
      249 GETTABLEKS                       R31 R31 K82 ["Focused"]
      251 SETTABLE                         R10 R30 R31
      252 GETUPVAL                         R31 2
      253 GETTABLEKS                       R31 R31 K80 ["Event"]
      255 GETTABLEKS                       R31 R31 K83 ["FocusLost"]
      257 SETTABLE                         R11 R30 R31
      258 GETUPVAL                         R31 2
      259 GETTABLEKS                       R31 R31 K84 ["Change"]
      261 GETTABLEKS                       R31 R31 K85 ["CursorPosition"]
      263 SETTABLE                         R12 R30 R31
      264 CALL                             R28 2 1
      265 SETTABLEKS                       R28 R27 K47 ["Input"]
      267 CALL                             R24 3 1
      268 SETTABLEKS                       R24 R23 K31 ["InputContainer"]
      270 MOVE                             R24 R14
      271 JUMPIFNOT                        R24 ; [+42]
      272 GETUPVAL                         R24 5
      273 GETUPVAL                         R25 9
      274 DUPTABLE                         R26 K93 [{["icon"], ["variant"], ["size"], ["onActivated"], ["Selectable"] = False, ["LayoutOrder"], ["testId"]}]
      275 GETUPVAL                         R27 0
      276 GETTABLEKS                       R27 R27 K94 ["Enums"]
      278 GETTABLEKS                       R27 R27 K95 ["IconName"]
      280 GETTABLEKS                       R27 R27 K96 ["KeyReturn"]
      282 SETTABLEKS                       R27 R26 K86 ["icon"]
      284 GETUPVAL                         R27 0
      285 GETTABLEKS                       R27 R27 K94 ["Enums"]
      287 GETTABLEKS                       R27 R27 K97 ["ButtonVariant"]
      289 GETTABLEKS                       R27 R27 K6 ["Emphasis"]
      291 SETTABLEKS                       R27 R26 K87 ["variant"]
      293 GETUPVAL                         R27 10
      294 GETTABLEKS                       R27 R27 K98 ["XSmall"]
      296 SETTABLEKS                       R27 R26 K88 ["size"]
      298 NEWCLOSURE                       R27 P5
      299 CAPTURE                          VAL R0
      300 SETTABLEKS                       R27 R26 K89 ["onActivated"]
      302 MOVE                             R27 R5
      303 CALL                             R27 0 1
      304 SETTABLEKS                       R27 R26 K22 ["LayoutOrder"]
      306 GETUPVAL                         R27 11
      307 GETTABLEKS                       R27 R27 K99 ["QuestionAnswer"]
      309 GETTABLEKS                       R27 R27 K32 ["ConfirmButton"]
      311 SETTABLEKS                       R27 R26 K92 ["testId"]
      313 CALL                             R24 2 1
      314 SETTABLEKS                       R24 R23 K32 ["ConfirmButton"]
      316 NOT                              R24 R14
      317 JUMPIFNOT                        R24 ; [+29]
      318 GETTABLEKS                       R24 R0 K100 ["onSkip"]
      320 JUMPIFNOT                        R24 ; [+26]
      321 GETUPVAL                         R24 5
      322 GETUPVAL                         R25 12
      323 DUPTABLE                         R26 K102 [{"text", "size", "variant", "onActivated", "LayoutOrder"}]
      324 GETTABLEKS                       R27 R6 K103 ["Skip"]
      326 SETTABLEKS                       R27 R26 K101 ["text"]
      328 GETUPVAL                         R27 13
      329 GETTABLEKS                       R27 R27 K98 ["XSmall"]
      331 SETTABLEKS                       R27 R26 K88 ["size"]
      333 GETUPVAL                         R27 14
      334 GETTABLEKS                       R27 R27 K104 ["Standard"]
      336 SETTABLEKS                       R27 R26 K87 ["variant"]
      338 GETTABLEKS                       R27 R0 K100 ["onSkip"]
      340 SETTABLEKS                       R27 R26 K89 ["onActivated"]
      342 MOVE                             R27 R5
      343 CALL                             R27 0 1
      344 SETTABLEKS                       R27 R26 K22 ["LayoutOrder"]
      346 CALL                             R24 2 1
      347 SETTABLEKS                       R24 R23 K33 ["SkipButton"]
      349 CALL                             R20 3 1
      350 SETTABLEKS                       R20 R19 K25 ["Row"]
      352 CALL                             R16 3 -1
      353 RETURN                           R16 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Guest"]
       11 GETTABLEKS                       R2 R2 K7 ["Environment"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Parent"]
       18 GETTABLEKS                       R3 R3 K9 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Parent"]
       25 GETTABLEKS                       R4 R4 K10 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K8 ["Parent"]
       32 GETTABLEKS                       R5 R5 K11 ["ReactUtils"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K12 ["Util"]
       39 GETTABLEKS                       R6 R6 K13 ["TestIds"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K14 ["Resources"]
       46 GETTABLEKS                       R7 R7 K15 ["Localization"]
       48 GETTABLEKS                       R7 R7 K16 ["Translator"]
       50 CALL                             R6 1 1
       51 GETTABLEKS                       R7 R2 K17 ["Button"]
       53 GETTABLEKS                       R8 R2 K18 ["IconButton"]
       55 GETTABLEKS                       R9 R2 K19 ["Text"]
       57 GETTABLEKS                       R10 R2 K20 ["View"]
       59 GETTABLEKS                       R11 R2 K21 ["Enums"]
       61 GETTABLEKS                       R11 R11 K22 ["ButtonSize"]
       63 GETTABLEKS                       R12 R2 K21 ["Enums"]
       65 GETTABLEKS                       R12 R12 K23 ["ButtonVariant"]
       67 GETTABLEKS                       R13 R2 K21 ["Enums"]
       69 GETTABLEKS                       R13 R13 K24 ["InputSize"]
       71 GETTABLEKS                       R14 R2 K25 ["Utility"]
       73 GETTABLEKS                       R14 R14 K26 ["normalizeFontFace"]
       75 GETTABLEKS                       R15 R4 K27 ["createNextOrder"]
       77 GETTABLEKS                       R16 R3 K28 ["createElement"]
       79 DUPCLOSURE                       R17 K29 [PROTO_6]
       80 CAPTURE                          VAL R2
       81 CAPTURE                          VAL R15
       82 CAPTURE                          VAL R3
       83 CAPTURE                          VAL R6
       84 CAPTURE                          VAL R1
       85 CAPTURE                          VAL R16
       86 CAPTURE                          VAL R10
       87 CAPTURE                          VAL R9
       88 CAPTURE                          VAL R14
       89 CAPTURE                          VAL R8
       90 CAPTURE                          VAL R13
       91 CAPTURE                          VAL R5
       92 CAPTURE                          VAL R7
       93 CAPTURE                          VAL R11
       94 CAPTURE                          VAL R12
       95 RETURN                           R17 1
