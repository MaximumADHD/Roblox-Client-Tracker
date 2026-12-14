PROTO_0:
        0 LENGTH                           R3 R0
        1 JUMPIFNOTEQKN                    R3 K0 [0] ; [+4]
        3 NEWTABLE                         R3 0 0
        5 RETURN                           R3 1
        6 NEWTABLE                         R3 0 0
        8 MOVE                             R4 R0
        9 LOADNIL                          R5
       10 LOADNIL                          R6
       11 FORGPREP                         R4
       12 LOADK                            R10 K1 ["ErrorRow_"]
       13 MOVE                             R11 R7
       14 CONCAT                           R9 R10 R11
       15 GETUPVAL                         R10 0
       16 GETTABLEKS                       R10 R10 K2 ["createElement"]
       18 GETUPVAL                         R11 1
       19 DUPTABLE                         R12 K9 [{["Text"], ["tag"] = "text-body-small text-wrap text-align-x-left content-default", ["Size"], ["AutomaticSize"], ["LayoutOrder"]}]
       20 SETTABLEKS                       R8 R12 K3 ["Text"]
       22 GETIMPORT                        R13 K12 [UDim2.fromScale]
       24 LOADN                            R14 1
       25 LOADN                            R15 0
       26 CALL                             R13 2 1
       27 SETTABLEKS                       R13 R12 K6 ["Size"]
       29 GETIMPORT                        R13 K15 [Enum.AutomaticSize.Y]
       31 SETTABLEKS                       R13 R12 K7 ["AutomaticSize"]
       33 NAMECALL                         R13 R2 K16 ["getNextOrder"]
       35 CALL                             R13 1 1
       36 SETTABLEKS                       R13 R12 K8 ["LayoutOrder"]
       38 CALL                             R10 2 1
       39 SETTABLE                         R10 R3 R9
       40 FORGLOOP                         R4 2 ; [-29]
       42 RETURN                           R3 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 CALL                             R2 0 1
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K1 ["use"]
        9 CALL                             R3 0 1
       10 NAMECALL                         R3 R3 K2 ["get"]
       12 CALL                             R3 1 1
       13 GETUPVAL                         R4 3
       14 NAMECALL                         R4 R4 K1 ["use"]
       16 CALL                             R4 1 1
       17 GETTABLEKS                       R5 R0 K3 ["errors"]
       19 GETUPVAL                         R6 4
       20 GETTABLEKS                       R6 R6 K4 ["useState"]
       22 GETIMPORT                        R7 K6 [Vector2.new]
       24 LOADN                            R8 350
       25 LOADN                            R9 210
       26 CALL                             R7 2 -1
       27 CALL                             R6 -1 2
       28 GETUPVAL                         R8 4
       29 GETTABLEKS                       R8 R8 K7 ["createElement"]
       31 GETUPVAL                         R9 5
       32 GETTABLEKS                       R9 R9 K8 ["Dialog"]
       34 DUPTABLE                         R10 K18 [{["Title"] = "", ["MinContentSize"], ["Size"], ["Modal"] = True, ["OnClose"], ["Enabled"] = True, ["PluginDesign"]}]
       35 GETUPVAL                         R11 6
       36 SETTABLEKS                       R11 R10 K11 ["MinContentSize"]
       38 SETTABLEKS                       R6 R10 K12 ["Size"]
       40 GETTABLEKS                       R11 R0 K19 ["onClose"]
       42 SETTABLEKS                       R11 R10 K15 ["OnClose"]
       44 GETUPVAL                         R12 7
       45 JUMPIFNOT                        R12 ; [+2]
       46 MOVE                             R11 R3
       47 JUMP                             ; [+1]
       48 LOADNIL                          R11
       49 SETTABLEKS                       R11 R10 K17 ["PluginDesign"]
       51 GETUPVAL                         R11 4
       52 GETTABLEKS                       R11 R11 K7 ["createElement"]
       54 GETUPVAL                         R12 8
       55 DUPTABLE                         R13 K25 [{["onAbsoluteSizeChanged"], ["Size"], ["AutomaticSize"], ["tag"] = "col align-x-left gap-small size-full padding-x-large padding-bottom-large", ["LayoutOrder"]}]
       56 NEWCLOSURE                       R14 P0
       57 CAPTURE                          VAL R7
       58 SETTABLEKS                       R14 R13 K20 ["onAbsoluteSizeChanged"]
       60 GETIMPORT                        R14 K28 [UDim2.fromOffset]
       62 LOADN                            R15 350
       63 LOADN                            R16 1
       64 CALL                             R14 2 1
       65 SETTABLEKS                       R14 R13 K12 ["Size"]
       67 GETIMPORT                        R14 K31 [Enum.AutomaticSize.Y]
       69 SETTABLEKS                       R14 R13 K21 ["AutomaticSize"]
       71 NAMECALL                         R14 R1 K32 ["getNextOrder"]
       73 CALL                             R14 1 1
       74 SETTABLEKS                       R14 R13 K24 ["LayoutOrder"]
       76 DUPTABLE                         R14 K36 [{"StyleLink", "Content", "ErrorDialogFooter"}]
       77 GETUPVAL                         R16 7
       78 JUMPIF                           R16 ; [+9]
       79 GETUPVAL                         R15 4
       80 GETTABLEKS                       R15 R15 K7 ["createElement"]
       82 LOADK                            R16 K33 ["StyleLink"]
       83 DUPTABLE                         R17 K38 [{"StyleSheet"}]
       84 SETTABLEKS                       R3 R17 K37 ["StyleSheet"]
       86 CALL                             R15 2 1
       87 JUMP                             ; [+1]
       88 LOADNIL                          R15
       89 SETTABLEKS                       R15 R14 K33 ["StyleLink"]
       91 GETUPVAL                         R15 4
       92 GETTABLEKS                       R15 R15 K7 ["createElement"]
       94 GETUPVAL                         R16 8
       95 DUPTABLE                         R17 K40 [{["tag"] = "row gap-medium size-full-0 auto-y padding-y-medium padding-right-large", ["LayoutOrder"]}]
       96 NAMECALL                         R18 R1 K32 ["getNextOrder"]
       98 CALL                             R18 1 1
       99 SETTABLEKS                       R18 R17 K24 ["LayoutOrder"]
      101 DUPTABLE                         R18 K43 [{"Icon", "ErrorTextView"}]
      102 GETUPVAL                         R19 4
      103 GETTABLEKS                       R19 R19 K7 ["createElement"]
      105 GETUPVAL                         R20 9
      106 DUPTABLE                         R21 K48 [{"name", "size", "variant", "style", "LayoutOrder"}]
      107 GETUPVAL                         R22 10
      108 GETTABLEKS                       R22 R22 K49 ["TriangleExclamation"]
      110 SETTABLEKS                       R22 R21 K44 ["name"]
      112 GETUPVAL                         R22 11
      113 GETTABLEKS                       R22 R22 K50 ["Large"]
      115 SETTABLEKS                       R22 R21 K45 ["size"]
      117 GETUPVAL                         R22 12
      118 GETTABLEKS                       R22 R22 K51 ["Filled"]
      120 SETTABLEKS                       R22 R21 K46 ["variant"]
      122 GETTABLEKS                       R22 R2 K52 ["Color"]
      124 GETTABLEKS                       R22 R22 K53 ["Extended"]
      126 GETTABLEKS                       R22 R22 K54 ["Yellow"]
      128 GETTABLEKS                       R22 R22 K55 ["Yellow_800"]
      130 SETTABLEKS                       R22 R21 K47 ["style"]
      132 NAMECALL                         R22 R1 K32 ["getNextOrder"]
      134 CALL                             R22 1 1
      135 SETTABLEKS                       R22 R21 K24 ["LayoutOrder"]
      137 CALL                             R19 2 1
      138 SETTABLEKS                       R19 R18 K41 ["Icon"]
      140 GETUPVAL                         R19 4
      141 GETTABLEKS                       R19 R19 K7 ["createElement"]
      143 GETUPVAL                         R20 8
      144 DUPTABLE                         R21 K57 [{["tag"] = "col grow gap-medium", ["AutomaticSize"], ["LayoutOrder"]}]
      145 GETIMPORT                        R22 K31 [Enum.AutomaticSize.Y]
      147 SETTABLEKS                       R22 R21 K21 ["AutomaticSize"]
      149 NAMECALL                         R22 R1 K32 ["getNextOrder"]
      151 CALL                             R22 1 1
      152 SETTABLEKS                       R22 R21 K24 ["LayoutOrder"]
      154 DUPTABLE                         R22 K59 [{"Title", "Description"}]
      155 GETUPVAL                         R23 4
      156 GETTABLEKS                       R23 R23 K7 ["createElement"]
      158 GETUPVAL                         R24 13
      159 DUPTABLE                         R25 K62 [{["Text"], ["tag"] = "auto-xy text-title-medium text-align-y-center content-emphasis", ["LayoutOrder"]}]
      160 LOADK                            R28 K63 ["LookComposerDialog"]
      161 LOADK                            R29 K64 ["Warnings"]
      162 DUPTABLE                         R30 K66 [{"count"}]
      163 LENGTH                           R32 R5
      164 FASTCALL1                        TOSTRING R32 ; [+2]
      165 GETIMPORT                        R31 K68 [tostring]
      167 CALL                             R31 1 1
      168 SETTABLEKS                       R31 R30 K65 ["count"]
      170 NAMECALL                         R26 R4 K69 ["getText"]
      172 CALL                             R26 4 1
      173 SETTABLEKS                       R26 R25 K60 ["Text"]
      175 NAMECALL                         R26 R1 K32 ["getNextOrder"]
      177 CALL                             R26 1 1
      178 SETTABLEKS                       R26 R25 K24 ["LayoutOrder"]
      180 CALL                             R23 2 1
      181 SETTABLEKS                       R23 R22 K9 ["Title"]
      183 GETUPVAL                         R23 4
      184 GETTABLEKS                       R23 R23 K7 ["createElement"]
      186 GETUPVAL                         R24 4
      187 GETTABLEKS                       R24 R24 K70 ["Fragment"]
      189 DUPTABLE                         R25 K71 [{"LayoutOrder"}]
      190 NAMECALL                         R26 R1 K32 ["getNextOrder"]
      192 CALL                             R26 1 1
      193 SETTABLEKS                       R26 R25 K24 ["LayoutOrder"]
      195 GETUPVAL                         R26 14
      196 MOVE                             R27 R5
      197 MOVE                             R28 R4
      198 MOVE                             R29 R1
      199 CALL                             R26 3 1
      200 CALL                             R23 3 1
      201 SETTABLEKS                       R23 R22 K58 ["Description"]
      203 CALL                             R19 3 1
      204 SETTABLEKS                       R19 R18 K42 ["ErrorTextView"]
      206 CALL                             R15 3 1
      207 SETTABLEKS                       R15 R14 K34 ["Content"]
      209 GETUPVAL                         R15 4
      210 GETTABLEKS                       R15 R15 K7 ["createElement"]
      212 GETUPVAL                         R16 8
      213 DUPTABLE                         R17 K73 [{["tag"] = "row align-x-right size-full-0 auto-y", ["LayoutOrder"]}]
      214 NAMECALL                         R18 R1 K32 ["getNextOrder"]
      216 CALL                             R18 1 1
      217 SETTABLEKS                       R18 R17 K24 ["LayoutOrder"]
      219 DUPTABLE                         R18 K75 [{"CloseButton"}]
      220 GETUPVAL                         R19 4
      221 GETTABLEKS                       R19 R19 K7 ["createElement"]
      223 GETUPVAL                         R20 15
      224 DUPTABLE                         R21 K80 [{["text"], ["variant"], ["onActivated"], ["isDisabled"] = False, ["size"], ["LayoutOrder"]}]
      225 LOADK                            R24 K63 ["LookComposerDialog"]
      226 LOADK                            R25 K81 ["Close"]
      227 NAMECALL                         R22 R4 K69 ["getText"]
      229 CALL                             R22 3 1
      230 SETTABLEKS                       R22 R21 K76 ["text"]
      232 GETUPVAL                         R22 16
      233 GETTABLEKS                       R22 R22 K82 ["Standard"]
      235 SETTABLEKS                       R22 R21 K46 ["variant"]
      237 GETTABLEKS                       R22 R0 K19 ["onClose"]
      239 SETTABLEKS                       R22 R21 K77 ["onActivated"]
      241 GETUPVAL                         R22 17
      242 GETTABLEKS                       R22 R22 K83 ["Small"]
      244 SETTABLEKS                       R22 R21 K45 ["size"]
      246 NAMECALL                         R22 R1 K32 ["getNextOrder"]
      248 CALL                             R22 1 1
      249 SETTABLEKS                       R22 R21 K24 ["LayoutOrder"]
      251 CALL                             R19 2 1
      252 SETTABLEKS                       R19 R18 K74 ["CloseButton"]
      254 CALL                             R15 3 1
      255 SETTABLEKS                       R15 R14 K35 ["ErrorDialogFooter"]
      257 CALL                             R11 3 -1
      258 CALL                             R8 -1 -1
      259 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["Button"]
       23 GETTABLEKS                       R4 R2 K10 ["Enums"]
       25 GETTABLEKS                       R4 R4 K11 ["ButtonVariant"]
       27 GETTABLEKS                       R5 R2 K10 ["Enums"]
       29 GETTABLEKS                       R5 R5 K12 ["IconName"]
       31 GETTABLEKS                       R6 R2 K10 ["Enums"]
       33 GETTABLEKS                       R6 R6 K13 ["IconSize"]
       35 GETTABLEKS                       R7 R2 K10 ["Enums"]
       37 GETTABLEKS                       R7 R7 K14 ["IconVariant"]
       39 GETTABLEKS                       R8 R2 K10 ["Enums"]
       41 GETTABLEKS                       R8 R8 K15 ["InputSize"]
       43 GETTABLEKS                       R9 R2 K16 ["Hooks"]
       45 GETTABLEKS                       R9 R9 K17 ["useTokens"]
       47 GETTABLEKS                       R10 R2 K18 ["Icon"]
       49 GETTABLEKS                       R11 R2 K19 ["Text"]
       51 GETTABLEKS                       R12 R2 K20 ["View"]
       53 GETIMPORT                        R13 K5 [require]
       55 GETTABLEKS                       R14 R0 K6 ["Packages"]
       57 GETTABLEKS                       R14 R14 K21 ["Framework"]
       59 CALL                             R13 1 1
       60 GETTABLEKS                       R14 R13 K22 ["SharedFlags"]
       62 GETTABLEKS                       R14 R14 K23 ["getFFlagDevFrameworkUsePluginDesign"]
       64 CALL                             R14 0 1
       65 GETTABLEKS                       R15 R13 K24 ["UI"]
       67 GETTABLEKS                       R16 R13 K25 ["Util"]
       69 GETTABLEKS                       R16 R16 K26 ["LayoutOrderIterator"]
       71 GETTABLEKS                       R17 R13 K27 ["ContextServices"]
       73 GETTABLEKS                       R17 R17 K28 ["Localization"]
       75 GETTABLEKS                       R18 R13 K27 ["ContextServices"]
       77 GETTABLEKS                       R18 R18 K29 ["Design"]
       79 GETIMPORT                        R19 K32 [Vector2.new]
       81 LOADN                            R20 350
       82 LOADN                            R21 210
       83 CALL                             R19 2 1
       84 DUPCLOSURE                       R20 K33 [PROTO_0]
       85 CAPTURE                          VAL R1
       86 CAPTURE                          VAL R11
       87 DUPCLOSURE                       R21 K34 [PROTO_2]
       88 CAPTURE                          VAL R16
       89 CAPTURE                          VAL R9
       90 CAPTURE                          VAL R18
       91 CAPTURE                          VAL R17
       92 CAPTURE                          VAL R1
       93 CAPTURE                          VAL R15
       94 CAPTURE                          VAL R19
       95 CAPTURE                          VAL R14
       96 CAPTURE                          VAL R12
       97 CAPTURE                          VAL R10
       98 CAPTURE                          VAL R5
       99 CAPTURE                          VAL R6
      100 CAPTURE                          VAL R7
      101 CAPTURE                          VAL R11
      102 CAPTURE                          VAL R20
      103 CAPTURE                          VAL R3
      104 CAPTURE                          VAL R4
      105 CAPTURE                          VAL R8
      106 RETURN                           R21 1
