PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getStudioColor"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Localization"]
        3 NAMECALL                         R1 R1 K1 ["use"]
        5 CALL                             R1 1 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["Hooks"]
        9 GETTABLEKS                       R2 R2 K3 ["useTokens"]
       11 CALL                             R2 0 1
       12 GETTABLEKS                       R3 R0 K4 ["instances"]
       14 GETUPVAL                         R4 2
       15 GETTABLEKS                       R4 R4 K5 ["useMemo"]
       17 NEWCLOSURE                       R5 P0
       18 CAPTURE                          UPVAL U3
       19 CAPTURE                          VAL R3
       20 NEWTABLE                         R6 0 1
       22 MOVE                             R7 R3
       23 SETLIST                          R6 R7 1 [1]
       25 CALL                             R4 2 1
       26 LOADB                            R5 0
       27 JUMPIFNOTEQKNIL                  R4 ; [+7]
       29 GETTABLEKS                       R6 R0 K6 ["skinColor"]
       31 JUMPIFEQKNIL                     R6 ; [+2]
       33 LOADB                            R5 0 +1
       34 LOADB                            R5 1
       35 GETUPVAL                         R6 2
       36 GETTABLEKS                       R6 R6 K7 ["createElement"]
       38 GETUPVAL                         R7 1
       39 GETTABLEKS                       R7 R7 K8 ["View"]
       41 DUPTABLE                         R8 K13 [{["tag"] = "row align-x-left align-y-top auto-y", ["Size"], ["LayoutOrder"]}]
       42 GETIMPORT                        R9 K16 [UDim2.fromScale]
       44 LOADN                            R10 1
       45 LOADN                            R11 0
       46 CALL                             R9 2 1
       47 SETTABLEKS                       R9 R8 K11 ["Size"]
       49 GETTABLEKS                       R9 R0 K12 ["LayoutOrder"]
       51 SETTABLEKS                       R9 R8 K12 ["LayoutOrder"]
       53 DUPTABLE                         R9 K20 [{"Padding", "Title", "Controls"}]
       54 GETUPVAL                         R10 2
       55 GETTABLEKS                       R10 R10 K7 ["createElement"]
       57 LOADK                            R11 K21 ["UIPadding"]
       58 DUPTABLE                         R12 K23 [{"PaddingBottom"}]
       59 GETIMPORT                        R13 K26 [UDim.new]
       61 LOADN                            R14 0
       62 LOADN                            R15 24
       63 CALL                             R13 2 1
       64 SETTABLEKS                       R13 R12 K22 ["PaddingBottom"]
       66 CALL                             R10 2 1
       67 SETTABLEKS                       R10 R9 K17 ["Padding"]
       69 GETUPVAL                         R10 2
       70 GETTABLEKS                       R10 R10 K7 ["createElement"]
       72 GETUPVAL                         R11 1
       73 GETTABLEKS                       R11 R11 K27 ["Text"]
       75 DUPTABLE                         R12 K30 [{["tag"] = "text-title-small content-emphasis text-align-x-left text-align-y-top", ["Text"], ["Size"], ["LayoutOrder"] = 1}]
       76 LOADK                            R15 K31 ["General"]
       77 LOADK                            R16 K32 ["ThumbnailSkinTone"]
       78 NAMECALL                         R13 R1 K33 ["getText"]
       80 CALL                             R13 3 1
       81 SETTABLEKS                       R13 R12 K27 ["Text"]
       83 GETIMPORT                        R13 K35 [UDim2.fromOffset]
       85 GETUPVAL                         R14 4
       86 GETTABLEKS                       R14 R14 K36 ["TITLE_GUTTER_WIDTH"]
       88 LOADN                            R15 18
       89 CALL                             R13 2 1
       90 SETTABLEKS                       R13 R12 K11 ["Size"]
       92 CALL                             R10 2 1
       93 SETTABLEKS                       R10 R9 K18 ["Title"]
       95 GETUPVAL                         R10 2
       96 GETTABLEKS                       R10 R10 K7 ["createElement"]
       98 GETUPVAL                         R11 1
       99 GETTABLEKS                       R11 R11 K8 ["View"]
      101 DUPTABLE                         R12 K39 [{["tag"] = "row gap-small align-y-top auto-xy", ["LayoutOrder"] = 2}]
      102 DUPTABLE                         R13 K43 [{"ColorPicker", "ResetButton", "MissingBodyColorsError"}]
      103 GETUPVAL                         R14 2
      104 GETTABLEKS                       R14 R14 K7 ["createElement"]
      106 GETUPVAL                         R15 5
      107 DUPTABLE                         R16 K50 [{["selectedColor"], ["setSelectedColor"], [3], ["Width"] = 216, ["hideTooltip"] = True, ["LayoutOrder"] = 1}]
      108 GETTABLEKS                       R17 R0 K6 ["skinColor"]
      110 SETTABLEKS                       R17 R16 K44 ["selectedColor"]
      112 GETTABLEKS                       R17 R0 K51 ["onSkinColorChanged"]
      114 SETTABLEKS                       R17 R16 K45 ["setSelectedColor"]
      116 SETTABLEKS                       R1 R16 K0 ["Localization"]
      118 CALL                             R14 2 1
      119 SETTABLEKS                       R14 R13 K40 ["ColorPicker"]
      121 GETUPVAL                         R14 2
      122 GETTABLEKS                       R14 R14 K7 ["createElement"]
      124 GETUPVAL                         R15 1
      125 GETTABLEKS                       R15 R15 K52 ["Button"]
      127 DUPTABLE                         R16 K58 [{["text"], ["size"], ["variant"], ["isDisabled"], ["onActivated"], ["LayoutOrder"] = 2}]
      128 LOADK                            R19 K59 ["AssetConfig"]
      129 LOADK                            R20 K60 ["ResetLabel"]
      130 NAMECALL                         R17 R1 K33 ["getText"]
      132 CALL                             R17 3 1
      133 SETTABLEKS                       R17 R16 K53 ["text"]
      135 GETUPVAL                         R17 1
      136 GETTABLEKS                       R17 R17 K61 ["Enums"]
      138 GETTABLEKS                       R17 R17 K62 ["InputSize"]
      140 GETTABLEKS                       R17 R17 K63 ["Small"]
      142 SETTABLEKS                       R17 R16 K54 ["size"]
      144 GETUPVAL                         R17 1
      145 GETTABLEKS                       R17 R17 K61 ["Enums"]
      147 GETTABLEKS                       R17 R17 K64 ["ButtonVariant"]
      149 GETTABLEKS                       R17 R17 K65 ["Standard"]
      151 SETTABLEKS                       R17 R16 K55 ["variant"]
      153 GETTABLEKS                       R18 R0 K6 ["skinColor"]
      155 JUMPIFEQKNIL                     R18 ; [+2]
      157 LOADB                            R17 0 +1
      158 LOADB                            R17 1
      159 SETTABLEKS                       R17 R16 K56 ["isDisabled"]
      161 GETTABLEKS                       R17 R0 K66 ["onSkinColorReset"]
      163 SETTABLEKS                       R17 R16 K57 ["onActivated"]
      165 CALL                             R14 2 1
      166 SETTABLEKS                       R14 R13 K41 ["ResetButton"]
      168 JUMPIFNOT                        R5 ; [+87]
      169 GETUPVAL                         R14 2
      170 GETTABLEKS                       R14 R14 K7 ["createElement"]
      172 GETUPVAL                         R15 1
      173 GETTABLEKS                       R15 R15 K8 ["View"]
      175 DUPTABLE                         R16 K69 [{["tag"] = "row align-y-center auto-x", ["Size"], ["LayoutOrder"] = 3}]
      176 GETIMPORT                        R17 K35 [UDim2.fromOffset]
      178 LOADN                            R18 0
      179 LOADN                            R19 32
      180 CALL                             R17 2 1
      181 SETTABLEKS                       R17 R16 K11 ["Size"]
      183 DUPTABLE                         R17 K71 [{"Tooltip"}]
      184 GETUPVAL                         R18 2
      185 GETTABLEKS                       R18 R18 K7 ["createElement"]
      187 GETUPVAL                         R19 1
      188 GETTABLEKS                       R19 R19 K70 ["Tooltip"]
      190 DUPTABLE                         R20 K74 [{"title", "text", "side"}]
      191 LOADK                            R23 K31 ["General"]
      192 LOADK                            R24 K32 ["ThumbnailSkinTone"]
      193 NAMECALL                         R21 R1 K33 ["getText"]
      195 CALL                             R21 3 1
      196 SETTABLEKS                       R21 R20 K72 ["title"]
      198 LOADK                            R23 K59 ["AssetConfig"]
      199 LOADK                            R24 K75 ["UGCBodyValidationColorsError"]
      200 NAMECALL                         R21 R1 K33 ["getText"]
      202 CALL                             R21 3 1
      203 SETTABLEKS                       R21 R20 K53 ["text"]
      205 GETUPVAL                         R21 1
      206 GETTABLEKS                       R21 R21 K61 ["Enums"]
      208 GETTABLEKS                       R21 R21 K76 ["PopoverSide"]
      210 GETTABLEKS                       R21 R21 K77 ["Bottom"]
      212 SETTABLEKS                       R21 R20 K73 ["side"]
      214 DUPTABLE                         R21 K79 [{"Icon"}]
      215 GETUPVAL                         R22 2
      216 GETTABLEKS                       R22 R22 K7 ["createElement"]
      218 GETUPVAL                         R23 1
      219 GETTABLEKS                       R23 R23 K78 ["Icon"]
      221 DUPTABLE                         R24 K82 [{"name", "size", "style"}]
      222 GETUPVAL                         R25 1
      223 GETTABLEKS                       R25 R25 K61 ["Enums"]
      225 GETTABLEKS                       R25 R25 K83 ["IconName"]
      227 GETTABLEKS                       R25 R25 K84 ["TriangleExclamation"]
      229 SETTABLEKS                       R25 R24 K80 ["name"]
      231 GETUPVAL                         R25 1
      232 GETTABLEKS                       R25 R25 K61 ["Enums"]
      234 GETTABLEKS                       R25 R25 K85 ["IconSize"]
      236 GETTABLEKS                       R25 R25 K63 ["Small"]
      238 SETTABLEKS                       R25 R24 K54 ["size"]
      240 GETTABLEKS                       R25 R2 K86 ["Color"]
      242 GETTABLEKS                       R25 R25 K87 ["System"]
      244 GETTABLEKS                       R25 R25 K88 ["Alert"]
      246 SETTABLEKS                       R25 R24 K81 ["style"]
      248 CALL                             R22 2 1
      249 SETTABLEKS                       R22 R21 K78 ["Icon"]
      251 CALL                             R18 3 1
      252 SETTABLEKS                       R18 R17 K70 ["Tooltip"]
      254 CALL                             R14 3 1
      255 JUMP                             ; [+1]
      256 LOADNIL                          R14
      257 SETTABLEKS                       R14 R13 K42 ["MissingBodyColorsError"]
      259 CALL                             R10 3 1
      260 SETTABLEKS                       R10 R9 K19 ["Controls"]
      262 CALL                             R6 3 -1
      263 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETTABLEKS                       R1 R0 K3 ["Packages"]
       13 GETIMPORT                        R2 K5 [require]
       15 GETTABLEKS                       R3 R1 K6 ["Framework"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R1 K7 ["React"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R1 K8 ["Foundation"]
       27 CALL                             R4 1 1
       28 GETTABLEKS                       R5 R2 K9 ["ContextServices"]
       30 GETTABLEKS                       R6 R0 K10 ["Src"]
       32 GETTABLEKS                       R6 R6 K11 ["Util"]
       34 GETIMPORT                        R7 K5 [require]
       36 GETTABLEKS                       R8 R6 K12 ["AssetConfigConstants"]
       38 CALL                             R7 1 1
       39 GETIMPORT                        R8 K5 [require]
       41 GETTABLEKS                       R9 R6 K13 ["ColorPicker"]
       43 CALL                             R8 1 1
       44 GETIMPORT                        R9 K5 [require]
       46 GETTABLEKS                       R10 R6 K14 ["ThumbnailSkinColor"]
       48 CALL                             R9 1 1
       49 DUPCLOSURE                       R10 K15 [PROTO_1]
       50 CAPTURE                          VAL R5
       51 CAPTURE                          VAL R4
       52 CAPTURE                          VAL R3
       53 CAPTURE                          VAL R9
       54 CAPTURE                          VAL R7
       55 CAPTURE                          VAL R8
       56 RETURN                           R10 1
