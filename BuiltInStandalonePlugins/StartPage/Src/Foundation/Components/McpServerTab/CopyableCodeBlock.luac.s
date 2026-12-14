PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETUPVAL                         R3 2
        8 GETTABLEKS                       R3 R3 K2 ["Root"]
       10 DUPTABLE                         R4 K4 [{"isOpen"}]
       11 GETTABLEKS                       R5 R0 K3 ["isOpen"]
       13 SETTABLEKS                       R5 R4 K3 ["isOpen"]
       15 DUPTABLE                         R5 K7 [{"Anchor", "Content"}]
       16 GETUPVAL                         R6 1
       17 GETUPVAL                         R7 2
       18 GETTABLEKS                       R7 R7 K5 ["Anchor"]
       20 DUPTABLE                         R8 K9 [{"LayoutOrder"}]
       21 GETTABLEKS                       R9 R0 K8 ["LayoutOrder"]
       23 SETTABLEKS                       R9 R8 K8 ["LayoutOrder"]
       25 DUPTABLE                         R9 K11 [{"CopyButton"}]
       26 GETUPVAL                         R10 1
       27 GETUPVAL                         R11 3
       28 DUPTABLE                         R12 K18 [{"icon", "size", "variant", "isDisabled", "onActivated", "testId"}]
       29 GETUPVAL                         R13 0
       30 GETTABLEKS                       R13 R13 K19 ["Enums"]
       32 GETTABLEKS                       R13 R13 K20 ["IconName"]
       34 GETTABLEKS                       R13 R13 K21 ["TwoStackedSquares"]
       36 SETTABLEKS                       R13 R12 K12 ["icon"]
       38 GETUPVAL                         R13 0
       39 GETTABLEKS                       R13 R13 K19 ["Enums"]
       41 GETTABLEKS                       R13 R13 K22 ["InputSize"]
       43 GETTABLEKS                       R13 R13 K23 ["XSmall"]
       45 SETTABLEKS                       R13 R12 K13 ["size"]
       47 GETUPVAL                         R13 0
       48 GETTABLEKS                       R13 R13 K19 ["Enums"]
       50 GETTABLEKS                       R13 R13 K24 ["ButtonVariant"]
       52 GETTABLEKS                       R13 R13 K25 ["Utility"]
       54 SETTABLEKS                       R13 R12 K14 ["variant"]
       56 GETTABLEKS                       R13 R0 K15 ["isDisabled"]
       58 SETTABLEKS                       R13 R12 K15 ["isDisabled"]
       60 GETTABLEKS                       R13 R0 K16 ["onActivated"]
       62 SETTABLEKS                       R13 R12 K16 ["onActivated"]
       64 GETTABLEKS                       R13 R0 K17 ["testId"]
       66 SETTABLEKS                       R13 R12 K17 ["testId"]
       68 CALL                             R10 2 1
       69 SETTABLEKS                       R10 R9 K10 ["CopyButton"]
       71 CALL                             R6 3 1
       72 SETTABLEKS                       R6 R5 K5 ["Anchor"]
       74 GETUPVAL                         R6 1
       75 GETUPVAL                         R7 2
       76 GETTABLEKS                       R7 R7 K6 ["Content"]
       78 DUPTABLE                         R8 K33 [{["hasArrow"] = False, ["align"], ["side"], ["radius"], ["backgroundStyle"], ["selectionGroup"] = False}]
       79 GETUPVAL                         R9 0
       80 GETTABLEKS                       R9 R9 K19 ["Enums"]
       82 GETTABLEKS                       R9 R9 K34 ["PopoverAlign"]
       84 GETTABLEKS                       R9 R9 K35 ["Center"]
       86 SETTABLEKS                       R9 R8 K28 ["align"]
       88 DUPTABLE                         R9 K38 [{"position", "offset"}]
       89 GETUPVAL                         R10 0
       90 GETTABLEKS                       R10 R10 K19 ["Enums"]
       92 GETTABLEKS                       R10 R10 K39 ["PopoverSide"]
       94 GETTABLEKS                       R10 R10 K40 ["Top"]
       96 SETTABLEKS                       R10 R9 K36 ["position"]
       98 GETTABLEKS                       R10 R1 K41 ["Size"]
      100 GETTABLEKS                       R10 R10 K42 ["Size_100"]
      102 SETTABLEKS                       R10 R9 K37 ["offset"]
      104 SETTABLEKS                       R9 R8 K29 ["side"]
      106 GETUPVAL                         R9 0
      107 GETTABLEKS                       R9 R9 K19 ["Enums"]
      109 GETTABLEKS                       R9 R9 K43 ["Radius"]
      111 GETTABLEKS                       R9 R9 K44 ["Small"]
      113 SETTABLEKS                       R9 R8 K30 ["radius"]
      115 GETTABLEKS                       R9 R1 K45 ["Inverse"]
      117 GETTABLEKS                       R9 R9 K46 ["Surface"]
      119 GETTABLEKS                       R9 R9 K47 ["Surface_0"]
      121 SETTABLEKS                       R9 R8 K31 ["backgroundStyle"]
      123 DUPTABLE                         R9 K49 [{"TooltipBody"}]
      124 GETUPVAL                         R10 1
      125 GETUPVAL                         R11 4
      126 DUPTABLE                         R12 K52 [{["tag"] = "auto-xy padding-x-small padding-y-xsmall"}]
      127 DUPTABLE                         R13 K54 [{"Title"}]
      128 GETUPVAL                         R14 1
      129 GETUPVAL                         R15 5
      130 DUPTABLE                         R16 K57 [{["Text"], ["tag"] = "auto-xy text-title-small content-inverse-emphasis"}]
      131 GETTABLEKS                       R17 R0 K58 ["copiedText"]
      133 SETTABLEKS                       R17 R16 K55 ["Text"]
      135 CALL                             R14 2 1
      136 SETTABLEKS                       R14 R13 K53 ["Title"]
      138 CALL                             R10 3 1
      139 SETTABLEKS                       R10 R9 K48 ["TooltipBody"]
      141 CALL                             R6 3 1
      142 SETTABLEKS                       R6 R5 K6 ["Content"]
      144 CALL                             R2 3 -1
      145 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETTABLEKS                       R2 R1 K2 ["Color"]
        8 GETTABLEKS                       R2 R2 K3 ["Content"]
       10 GETTABLEKS                       R2 R2 K4 ["Default"]
       12 GETUPVAL                         R3 1
       13 LOADK                            R4 K5 ["TextBox"]
       14 DUPTABLE                         R5 K22 [{["Text"], ["AutomaticSize"], ["FontFace"], ["TextSize"], ["LineHeight"], ["TextColor3"], ["TextTransparency"], ["TextXAlignment"], ["MultiLine"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["ClearTextOnFocus"] = False, ["TextEditable"] = False}]
       15 GETTABLEKS                       R6 R0 K23 ["text"]
       17 SETTABLEKS                       R6 R5 K6 ["Text"]
       19 GETIMPORT                        R6 K26 [Enum.AutomaticSize.XY]
       21 SETTABLEKS                       R6 R5 K7 ["AutomaticSize"]
       23 GETUPVAL                         R6 2
       24 SETTABLEKS                       R6 R5 K8 ["FontFace"]
       26 GETTABLEKS                       R6 R1 K27 ["FontSize"]
       28 GETTABLEKS                       R6 R6 K28 ["FontSize_300"]
       30 SETTABLEKS                       R6 R5 K9 ["TextSize"]
       32 GETTABLEKS                       R6 R1 K29 ["Typography"]
       34 GETTABLEKS                       R6 R6 K30 ["BodySmall"]
       36 GETTABLEKS                       R6 R6 K10 ["LineHeight"]
       38 SETTABLEKS                       R6 R5 K10 ["LineHeight"]
       40 GETTABLEKS                       R6 R2 K31 ["Color3"]
       42 SETTABLEKS                       R6 R5 K11 ["TextColor3"]
       44 GETTABLEKS                       R6 R2 K32 ["Transparency"]
       46 SETTABLEKS                       R6 R5 K12 ["TextTransparency"]
       48 GETIMPORT                        R6 K34 [Enum.TextXAlignment.Left]
       50 SETTABLEKS                       R6 R5 K13 ["TextXAlignment"]
       52 GETTABLEKS                       R6 R0 K35 ["multiLine"]
       54 SETTABLEKS                       R6 R5 K14 ["MultiLine"]
       56 DUPTABLE                         R6 K37 [{"Padding"}]
       57 GETUPVAL                         R7 1
       58 LOADK                            R8 K38 ["UIPadding"]
       59 DUPTABLE                         R9 K43 [{"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"}]
       60 GETTABLEKS                       R10 R0 K44 ["padding"]
       62 GETTABLEKS                       R10 R10 K45 ["X"]
       64 SETTABLEKS                       R10 R9 K39 ["PaddingLeft"]
       66 GETTABLEKS                       R10 R0 K44 ["padding"]
       68 GETTABLEKS                       R10 R10 K45 ["X"]
       70 SETTABLEKS                       R10 R9 K40 ["PaddingRight"]
       72 GETTABLEKS                       R10 R0 K44 ["padding"]
       74 GETTABLEKS                       R10 R10 K46 ["Y"]
       76 SETTABLEKS                       R10 R9 K41 ["PaddingTop"]
       78 GETTABLEKS                       R10 R0 K44 ["padding"]
       80 GETTABLEKS                       R10 R10 K46 ["Y"]
       82 SETTABLEKS                       R10 R9 K42 ["PaddingBottom"]
       84 CALL                             R7 2 1
       85 SETTABLEKS                       R7 R6 K36 ["Padding"]
       87 CALL                             R3 3 -1
       88 RETURN                           R3 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+10]
        4 GETIMPORT                        R0 K3 [task.cancel]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["current"]
        9 CALL                             R0 1 0
       10 GETUPVAL                         R0 0
       11 LOADNIL                          R1
       12 SETTABLEKS                       R1 R0 K0 ["current"]
       14 RETURN                           R0 0

PROTO_3:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+3]
        2 GETUPVAL                         R0 1
        3 LOADB                            R1 0
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_5:
        0 NOT                              R1 R0
        1 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 DUPCLOSURE                       R1 K0 [PROTO_5]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 GETUPVAL                         R0 1
        5 LOADB                            R1 0
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+2]
        3 RETURN                           R0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K0 ["StudioService"]
        7 GETUPVAL                         R2 0
        8 NAMECALL                         R0 R0 K1 ["CopyToClipboard"]
       10 CALL                             R0 2 0
       11 GETUPVAL                         R0 2
       12 LOADB                            R1 1
       13 CALL                             R0 1 0
       14 GETUPVAL                         R0 3
       15 GETTABLEKS                       R0 R0 K2 ["current"]
       17 JUMPIFNOT                        R0 ; [+6]
       18 GETIMPORT                        R0 K5 [task.cancel]
       20 GETUPVAL                         R1 3
       21 GETTABLEKS                       R1 R1 K2 ["current"]
       23 CALL                             R0 1 0
       24 GETUPVAL                         R0 3
       25 GETIMPORT                        R1 K7 [task.delay]
       27 LOADK                            R2 K8 [0.5]
       28 NEWCLOSURE                       R3 P0
       29 CAPTURE                          UPVAL U3
       30 CAPTURE                          UPVAL U2
       31 CALL                             R1 2 1
       32 SETTABLEKS                       R1 R0 K2 ["current"]
       34 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["useState"]
        9 LOADB                            R3 0
       10 CALL                             R2 1 2
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K2 ["useState"]
       14 LOADB                            R5 0
       15 CALL                             R4 1 2
       16 GETUPVAL                         R6 1
       17 GETTABLEKS                       R6 R6 K3 ["useRef"]
       19 LOADNIL                          R7
       20 CALL                             R6 1 1
       21 GETTABLEKS                       R8 R0 K4 ["variant"]
       23 JUMPIFEQKS                       R8 K5 ["inline"] ; [+2]
       25 LOADB                            R7 0 +1
       26 LOADB                            R7 1
       27 GETTABLEKS                       R9 R0 K6 ["isDisabled"]
       29 JUMPIFEQKB                       R9 TRUE ; [+2]
       31 LOADB                            R8 0 +1
       32 LOADB                            R8 1
       33 GETUPVAL                         R9 1
       34 GETTABLEKS                       R9 R9 K7 ["useEffect"]
       36 NEWCLOSURE                       R10 P0
       37 CAPTURE                          VAL R6
       38 NEWTABLE                         R11 0 0
       40 CALL                             R9 2 0
       41 GETUPVAL                         R9 1
       42 GETTABLEKS                       R9 R9 K7 ["useEffect"]
       44 NEWCLOSURE                       R10 P1
       45 CAPTURE                          VAL R8
       46 CAPTURE                          VAL R3
       47 NEWTABLE                         R11 0 1
       49 MOVE                             R12 R8
       50 SETLIST                          R11 R12 1 [1]
       52 CALL                             R9 2 0
       53 GETUPVAL                         R9 1
       54 GETTABLEKS                       R9 R9 K8 ["useCallback"]
       56 NEWCLOSURE                       R10 P2
       57 CAPTURE                          VAL R8
       58 CAPTURE                          VAL R3
       59 NEWTABLE                         R11 0 1
       61 MOVE                             R12 R8
       62 SETLIST                          R11 R12 1 [1]
       64 CALL                             R9 2 1
       65 GETTABLEKS                       R10 R0 K9 ["data"]
       67 GETTABLEKS                       R10 R10 K10 ["copyText"]
       69 GETUPVAL                         R11 1
       70 GETTABLEKS                       R11 R11 K8 ["useCallback"]
       72 NEWCLOSURE                       R12 P3
       73 CAPTURE                          VAL R10
       74 CAPTURE                          UPVAL U2
       75 CAPTURE                          VAL R5
       76 CAPTURE                          VAL R6
       77 NEWTABLE                         R13 0 1
       79 MOVE                             R14 R10
       80 SETLIST                          R13 R14 1 [1]
       82 CALL                             R11 2 1
       83 GETUPVAL                         R12 3
       84 CALL                             R12 0 1
       85 JUMPIFNOT                        R7 ; [+213]
       86 GETUPVAL                         R13 4
       87 GETUPVAL                         R14 5
       88 DUPTABLE                         R15 K14 [{["tag"] = "col size-full-0 auto-y", ["LayoutOrder"]}]
       89 GETTABLEKS                       R16 R0 K13 ["LayoutOrder"]
       91 SETTABLEKS                       R16 R15 K13 ["LayoutOrder"]
       93 DUPTABLE                         R16 K17 [{"Header", "ExpandedContent"}]
       94 GETUPVAL                         R17 4
       95 GETUPVAL                         R18 5
       96 DUPTABLE                         R19 K20 [{["tag"] = "row align-y-center size-full-0 auto-y padding-y-xxsmall", ["LayoutOrder"], ["onActivated"]}]
       97 MOVE                             R20 R12
       98 CALL                             R20 0 1
       99 SETTABLEKS                       R20 R19 K13 ["LayoutOrder"]
      101 JUMPIFNOT                        R8 ; [+2]
      102 LOADNIL                          R20
      103 JUMP                             ; [+1]
      104 MOVE                             R20 R9
      105 SETTABLEKS                       R20 R19 K19 ["onActivated"]
      107 DUPTABLE                         R20 K24 [{"Label", "Spacer", "ExpandIcon"}]
      108 GETUPVAL                         R21 4
      109 GETUPVAL                         R22 6
      110 DUPTABLE                         R23 K28 [{["tag"] = "auto-xy text-body-medium text-align-x-left", ["Text"], ["LayoutOrder"], ["testId"]}]
      111 GETTABLEKS                       R24 R0 K29 ["label"]
      113 SETTABLEKS                       R24 R23 K26 ["Text"]
      115 MOVE                             R24 R12
      116 CALL                             R24 0 1
      117 SETTABLEKS                       R24 R23 K13 ["LayoutOrder"]
      119 GETTABLEKS                       R24 R0 K30 ["labelTestId"]
      121 SETTABLEKS                       R24 R23 K27 ["testId"]
      123 CALL                             R21 2 1
      124 SETTABLEKS                       R21 R20 K21 ["Label"]
      126 GETUPVAL                         R21 4
      127 GETUPVAL                         R22 5
      128 DUPTABLE                         R23 K32 [{["tag"] = "fill", ["LayoutOrder"]}]
      129 MOVE                             R24 R12
      130 CALL                             R24 0 1
      131 SETTABLEKS                       R24 R23 K13 ["LayoutOrder"]
      133 CALL                             R21 2 1
      134 SETTABLEKS                       R21 R20 K22 ["Spacer"]
      136 GETUPVAL                         R21 4
      137 GETUPVAL                         R22 7
      138 DUPTABLE                         R23 K36 [{"name", "size", "style", "LayoutOrder"}]
      139 JUMPIFNOT                        R2 ; [+8]
      140 GETUPVAL                         R24 0
      141 GETTABLEKS                       R24 R24 K37 ["Enums"]
      143 GETTABLEKS                       R24 R24 K38 ["IconName"]
      145 GETTABLEKS                       R24 R24 K39 ["ChevronSmallDown"]
      147 JUMP                             ; [+7]
      148 GETUPVAL                         R24 0
      149 GETTABLEKS                       R24 R24 K37 ["Enums"]
      151 GETTABLEKS                       R24 R24 K38 ["IconName"]
      153 GETTABLEKS                       R24 R24 K40 ["ChevronSmallRight"]
      155 SETTABLEKS                       R24 R23 K33 ["name"]
      157 GETUPVAL                         R24 0
      158 GETTABLEKS                       R24 R24 K37 ["Enums"]
      160 GETTABLEKS                       R24 R24 K41 ["IconSize"]
      162 GETTABLEKS                       R24 R24 K42 ["Small"]
      164 SETTABLEKS                       R24 R23 K34 ["size"]
      166 JUMPIFNOT                        R8 ; [+7]
      167 GETTABLEKS                       R24 R1 K43 ["Color"]
      169 GETTABLEKS                       R24 R24 K44 ["Content"]
      171 GETTABLEKS                       R24 R24 K45 ["Muted"]
      173 JUMP                             ; [+6]
      174 GETTABLEKS                       R24 R1 K43 ["Color"]
      176 GETTABLEKS                       R24 R24 K44 ["Content"]
      178 GETTABLEKS                       R24 R24 K46 ["Emphasis"]
      180 SETTABLEKS                       R24 R23 K35 ["style"]
      182 MOVE                             R24 R12
      183 CALL                             R24 0 1
      184 SETTABLEKS                       R24 R23 K13 ["LayoutOrder"]
      186 CALL                             R21 2 1
      187 SETTABLEKS                       R21 R20 K23 ["ExpandIcon"]
      189 CALL                             R17 3 1
      190 SETTABLEKS                       R17 R16 K15 ["Header"]
      192 JUMPIFNOT                        R2 ; [+101]
      193 GETUPVAL                         R17 4
      194 GETUPVAL                         R18 5
      195 DUPTABLE                         R19 K48 [{["tag"] = "col gap-xsmall size-full-0 auto-y padding-y-xsmall", ["LayoutOrder"]}]
      196 MOVE                             R20 R12
      197 CALL                             R20 0 1
      198 SETTABLEKS                       R20 R19 K13 ["LayoutOrder"]
      200 DUPTABLE                         R20 K51 [{"Description", "CommandBlock"}]
      201 GETTABLEKS                       R22 R0 K52 ["description"]
      203 JUMPIFNOT                        R22 ; [+13]
      204 GETUPVAL                         R21 4
      205 GETUPVAL                         R22 6
      206 DUPTABLE                         R23 K54 [{["tag"] = "auto-xy text-caption-small text-wrap text-align-x-left content-muted", ["Text"], ["LayoutOrder"]}]
      207 GETTABLEKS                       R24 R0 K52 ["description"]
      209 SETTABLEKS                       R24 R23 K26 ["Text"]
      211 MOVE                             R24 R12
      212 CALL                             R24 0 1
      213 SETTABLEKS                       R24 R23 K13 ["LayoutOrder"]
      215 CALL                             R21 2 1
      216 JUMP                             ; [+1]
      217 LOADNIL                          R21
      218 SETTABLEKS                       R21 R20 K49 ["Description"]
      220 GETUPVAL                         R21 4
      221 GETUPVAL                         R22 5
      222 DUPTABLE                         R23 K56 [{["tag"] = "row align-y-center size-full-0 auto-y stroke-standard stroke-default radius-small", ["LayoutOrder"]}]
      223 MOVE                             R24 R12
      224 CALL                             R24 0 1
      225 SETTABLEKS                       R24 R23 K13 ["LayoutOrder"]
      227 DUPTABLE                         R24 K59 [{"CodeScrollView", "Copy"}]
      228 GETUPVAL                         R25 4
      229 GETUPVAL                         R26 8
      230 DUPTABLE                         R27 K62 [{["tag"] = "fill auto-y", ["LayoutOrder"], ["scroll"]}]
      231 MOVE                             R28 R12
      232 CALL                             R28 0 1
      233 SETTABLEKS                       R28 R27 K13 ["LayoutOrder"]
      235 GETUPVAL                         R28 9
      236 SETTABLEKS                       R28 R27 K61 ["scroll"]
      238 DUPTABLE                         R28 K64 [{"Code"}]
      239 GETUPVAL                         R29 4
      240 GETUPVAL                         R30 10
      241 DUPTABLE                         R31 K69 [{["text"], ["multiLine"] = False, ["padding"]}]
      242 GETTABLEKS                       R32 R0 K9 ["data"]
      244 GETTABLEKS                       R32 R32 K65 ["text"]
      246 SETTABLEKS                       R32 R31 K65 ["text"]
      248 GETIMPORT                        R32 K72 [UDim2.fromOffset]
      250 LOADN                            R33 8
      251 LOADN                            R34 6
      252 CALL                             R32 2 1
      253 SETTABLEKS                       R32 R31 K68 ["padding"]
      255 CALL                             R29 2 1
      256 SETTABLEKS                       R29 R28 K63 ["Code"]
      258 CALL                             R25 3 1
      259 SETTABLEKS                       R25 R24 K57 ["CodeScrollView"]
      261 GETUPVAL                         R25 4
      262 GETUPVAL                         R26 11
      263 DUPTABLE                         R27 K75 [{"copiedText", "isOpen", "isDisabled", "onActivated", "testId", "LayoutOrder"}]
      264 GETTABLEKS                       R28 R0 K73 ["copiedText"]
      266 SETTABLEKS                       R28 R27 K73 ["copiedText"]
      268 SETTABLEKS                       R4 R27 K74 ["isOpen"]
      270 JUMPIFEQKNIL                     R10 ; [+2]
      272 LOADB                            R28 0 +1
      273 LOADB                            R28 1
      274 SETTABLEKS                       R28 R27 K6 ["isDisabled"]
      276 SETTABLEKS                       R11 R27 K19 ["onActivated"]
      278 GETTABLEKS                       R28 R0 K76 ["copyButtonTestId"]
      280 SETTABLEKS                       R28 R27 K27 ["testId"]
      282 MOVE                             R28 R12
      283 CALL                             R28 0 1
      284 SETTABLEKS                       R28 R27 K13 ["LayoutOrder"]
      286 CALL                             R25 2 1
      287 SETTABLEKS                       R25 R24 K58 ["Copy"]
      289 CALL                             R21 3 1
      290 SETTABLEKS                       R21 R20 K50 ["CommandBlock"]
      292 CALL                             R17 3 1
      293 JUMP                             ; [+1]
      294 LOADNIL                          R17
      295 SETTABLEKS                       R17 R16 K16 ["ExpandedContent"]
      297 CALL                             R13 3 -1
      298 RETURN                           R13 -1
      299 GETUPVAL                         R13 4
      300 GETUPVAL                         R14 5
      301 DUPTABLE                         R15 K78 [{["tag"] = "col size-full-0 auto-y stroke-standard stroke-default radius-small", ["LayoutOrder"]}]
      302 GETTABLEKS                       R16 R0 K13 ["LayoutOrder"]
      304 SETTABLEKS                       R16 R15 K13 ["LayoutOrder"]
      306 DUPTABLE                         R16 K80 [{"Header", "HeaderDivider", "CodeScrollView"}]
      307 GETUPVAL                         R17 4
      308 GETUPVAL                         R18 5
      309 DUPTABLE                         R19 K82 [{["tag"] = "row align-y-center gap-xsmall size-full-0 auto-y padding-xsmall bg-shift-100", ["LayoutOrder"], ["onActivated"]}]
      310 MOVE                             R20 R12
      311 CALL                             R20 0 1
      312 SETTABLEKS                       R20 R19 K13 ["LayoutOrder"]
      314 SETTABLEKS                       R9 R19 K19 ["onActivated"]
      316 DUPTABLE                         R20 K83 [{"ExpandIcon", "Label", "Spacer", "Copy"}]
      317 GETUPVAL                         R21 4
      318 GETUPVAL                         R22 7
      319 DUPTABLE                         R23 K36 [{"name", "size", "style", "LayoutOrder"}]
      320 JUMPIFNOT                        R2 ; [+8]
      321 GETUPVAL                         R24 0
      322 GETTABLEKS                       R24 R24 K37 ["Enums"]
      324 GETTABLEKS                       R24 R24 K38 ["IconName"]
      326 GETTABLEKS                       R24 R24 K39 ["ChevronSmallDown"]
      328 JUMP                             ; [+7]
      329 GETUPVAL                         R24 0
      330 GETTABLEKS                       R24 R24 K37 ["Enums"]
      332 GETTABLEKS                       R24 R24 K38 ["IconName"]
      334 GETTABLEKS                       R24 R24 K40 ["ChevronSmallRight"]
      336 SETTABLEKS                       R24 R23 K33 ["name"]
      338 GETUPVAL                         R24 0
      339 GETTABLEKS                       R24 R24 K37 ["Enums"]
      341 GETTABLEKS                       R24 R24 K41 ["IconSize"]
      343 GETTABLEKS                       R24 R24 K84 ["XSmall"]
      345 SETTABLEKS                       R24 R23 K34 ["size"]
      347 GETTABLEKS                       R24 R1 K43 ["Color"]
      349 GETTABLEKS                       R24 R24 K44 ["Content"]
      351 GETTABLEKS                       R24 R24 K46 ["Emphasis"]
      353 SETTABLEKS                       R24 R23 K35 ["style"]
      355 MOVE                             R24 R12
      356 CALL                             R24 0 1
      357 SETTABLEKS                       R24 R23 K13 ["LayoutOrder"]
      359 CALL                             R21 2 1
      360 SETTABLEKS                       R21 R20 K23 ["ExpandIcon"]
      362 GETUPVAL                         R21 4
      363 GETUPVAL                         R22 6
      364 DUPTABLE                         R23 K86 [{["tag"] = "shrink auto-xy text-label-small text-align-x-left", ["Text"], ["LayoutOrder"], ["testId"]}]
      365 GETTABLEKS                       R24 R0 K29 ["label"]
      367 SETTABLEKS                       R24 R23 K26 ["Text"]
      369 MOVE                             R24 R12
      370 CALL                             R24 0 1
      371 SETTABLEKS                       R24 R23 K13 ["LayoutOrder"]
      373 GETTABLEKS                       R24 R0 K30 ["labelTestId"]
      375 SETTABLEKS                       R24 R23 K27 ["testId"]
      377 CALL                             R21 2 1
      378 SETTABLEKS                       R21 R20 K21 ["Label"]
      380 GETUPVAL                         R21 4
      381 GETUPVAL                         R22 5
      382 DUPTABLE                         R23 K32 [{["tag"] = "fill", ["LayoutOrder"]}]
      383 MOVE                             R24 R12
      384 CALL                             R24 0 1
      385 SETTABLEKS                       R24 R23 K13 ["LayoutOrder"]
      387 CALL                             R21 2 1
      388 SETTABLEKS                       R21 R20 K22 ["Spacer"]
      390 GETUPVAL                         R21 4
      391 GETUPVAL                         R22 11
      392 DUPTABLE                         R23 K75 [{"copiedText", "isOpen", "isDisabled", "onActivated", "testId", "LayoutOrder"}]
      393 GETTABLEKS                       R24 R0 K73 ["copiedText"]
      395 SETTABLEKS                       R24 R23 K73 ["copiedText"]
      397 SETTABLEKS                       R4 R23 K74 ["isOpen"]
      399 JUMPIFEQKNIL                     R10 ; [+2]
      401 LOADB                            R24 0 +1
      402 LOADB                            R24 1
      403 SETTABLEKS                       R24 R23 K6 ["isDisabled"]
      405 SETTABLEKS                       R11 R23 K19 ["onActivated"]
      407 GETTABLEKS                       R24 R0 K76 ["copyButtonTestId"]
      409 SETTABLEKS                       R24 R23 K27 ["testId"]
      411 MOVE                             R24 R12
      412 CALL                             R24 0 1
      413 SETTABLEKS                       R24 R23 K13 ["LayoutOrder"]
      415 CALL                             R21 2 1
      416 SETTABLEKS                       R21 R20 K58 ["Copy"]
      418 CALL                             R17 3 1
      419 SETTABLEKS                       R17 R16 K15 ["Header"]
      421 JUMPIFNOT                        R2 ; [+9]
      422 GETUPVAL                         R17 4
      423 GETUPVAL                         R18 12
      424 DUPTABLE                         R19 K87 [{"LayoutOrder"}]
      425 MOVE                             R20 R12
      426 CALL                             R20 0 1
      427 SETTABLEKS                       R20 R19 K13 ["LayoutOrder"]
      429 CALL                             R17 2 1
      430 JUMP                             ; [+1]
      431 LOADNIL                          R17
      432 SETTABLEKS                       R17 R16 K79 ["HeaderDivider"]
      434 JUMPIFNOT                        R2 ; [+32]
      435 GETUPVAL                         R17 4
      436 GETUPVAL                         R18 8
      437 DUPTABLE                         R19 K89 [{["tag"] = "size-full-0 auto-y", ["LayoutOrder"], ["scroll"]}]
      438 MOVE                             R20 R12
      439 CALL                             R20 0 1
      440 SETTABLEKS                       R20 R19 K13 ["LayoutOrder"]
      442 GETUPVAL                         R20 9
      443 SETTABLEKS                       R20 R19 K61 ["scroll"]
      445 DUPTABLE                         R20 K64 [{"Code"}]
      446 GETUPVAL                         R21 4
      447 GETUPVAL                         R22 10
      448 DUPTABLE                         R23 K91 [{["text"], ["multiLine"] = True, ["padding"]}]
      449 GETTABLEKS                       R24 R0 K9 ["data"]
      451 GETTABLEKS                       R24 R24 K65 ["text"]
      453 SETTABLEKS                       R24 R23 K65 ["text"]
      455 GETIMPORT                        R24 K72 [UDim2.fromOffset]
      457 LOADN                            R25 12
      458 LOADN                            R26 12
      459 CALL                             R24 2 1
      460 SETTABLEKS                       R24 R23 K68 ["padding"]
      462 CALL                             R21 2 1
      463 SETTABLEKS                       R21 R20 K63 ["Code"]
      465 CALL                             R17 3 1
      466 JUMP                             ; [+1]
      467 LOADNIL                          R17
      468 SETTABLEKS                       R17 R16 K57 ["CodeScrollView"]
      470 CALL                             R13 3 -1
      471 RETURN                           R13 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["ReactUtils"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Util"]
       27 GETTABLEKS                       R4 R4 K11 ["Foundation"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K9 ["Src"]
       34 GETTABLEKS                       R5 R5 K10 ["Util"]
       36 GETTABLEKS                       R5 R5 K12 ["Services"]
       38 CALL                             R4 1 1
       39 GETTABLEKS                       R5 R3 K13 ["Divider"]
       41 GETTABLEKS                       R6 R3 K14 ["Icon"]
       43 GETTABLEKS                       R7 R3 K15 ["IconButton"]
       45 GETTABLEKS                       R8 R3 K16 ["Popover"]
       47 GETTABLEKS                       R9 R3 K17 ["ScrollView"]
       49 GETTABLEKS                       R10 R3 K18 ["Text"]
       51 GETTABLEKS                       R11 R3 K19 ["View"]
       53 GETTABLEKS                       R12 R3 K20 ["Enums"]
       55 GETTABLEKS                       R12 R12 K21 ["Visibility"]
       57 GETTABLEKS                       R13 R2 K22 ["createNextOrder"]
       59 GETTABLEKS                       R14 R1 K23 ["createElement"]
       61 GETIMPORT                        R15 K26 [Font.new]
       63 LOADK                            R16 K27 ["rbxasset://fonts/families/BuilderMono.json"]
       64 GETIMPORT                        R17 K31 [Enum.FontWeight.Regular]
       66 GETIMPORT                        R18 K34 [Enum.FontStyle.Normal]
       68 CALL                             R15 3 1
       69 DUPTABLE                         R16 K41 [{"CanvasSize", "AutomaticSize", "AutomaticCanvasSize", "ScrollingDirection", "scrollBarVisibility", "HorizontalScrollBarInset"}]
       70 GETIMPORT                        R17 K44 [UDim2.fromOffset]
       72 LOADN                            R18 0
       73 LOADN                            R19 0
       74 CALL                             R17 2 1
       75 SETTABLEKS                       R17 R16 K35 ["CanvasSize"]
       77 GETIMPORT                        R17 K46 [Enum.AutomaticSize.Y]
       79 SETTABLEKS                       R17 R16 K36 ["AutomaticSize"]
       81 GETIMPORT                        R17 K48 [Enum.AutomaticSize.X]
       83 SETTABLEKS                       R17 R16 K37 ["AutomaticCanvasSize"]
       85 GETIMPORT                        R17 K49 [Enum.ScrollingDirection.X]
       87 SETTABLEKS                       R17 R16 K38 ["ScrollingDirection"]
       89 GETTABLEKS                       R17 R12 K50 ["Always"]
       91 SETTABLEKS                       R17 R16 K39 ["scrollBarVisibility"]
       93 GETIMPORT                        R17 K52 [Enum.ScrollBarInset.Always]
       95 SETTABLEKS                       R17 R16 K40 ["HorizontalScrollBarInset"]
       97 DUPCLOSURE                       R17 K53 [PROTO_0]
       98 CAPTURE                          VAL R3
       99 CAPTURE                          VAL R14
      100 CAPTURE                          VAL R8
      101 CAPTURE                          VAL R7
      102 CAPTURE                          VAL R11
      103 CAPTURE                          VAL R10
      104 DUPCLOSURE                       R18 K54 [PROTO_1]
      105 CAPTURE                          VAL R3
      106 CAPTURE                          VAL R14
      107 CAPTURE                          VAL R15
      108 DUPCLOSURE                       R19 K55 [PROTO_9]
      109 CAPTURE                          VAL R3
      110 CAPTURE                          VAL R1
      111 CAPTURE                          VAL R4
      112 CAPTURE                          VAL R13
      113 CAPTURE                          VAL R14
      114 CAPTURE                          VAL R11
      115 CAPTURE                          VAL R10
      116 CAPTURE                          VAL R6
      117 CAPTURE                          VAL R9
      118 CAPTURE                          VAL R16
      119 CAPTURE                          VAL R18
      120 CAPTURE                          VAL R17
      121 CAPTURE                          VAL R5
      122 RETURN                           R19 1
