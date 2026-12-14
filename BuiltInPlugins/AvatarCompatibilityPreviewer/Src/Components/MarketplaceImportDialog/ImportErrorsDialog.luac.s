PROTO_0:
        0 LENGTH                           R2 R0
        1 JUMPIFNOTEQKN                    R2 K0 [0] ; [+3]
        3 LOADNIL                          R2
        4 RETURN                           R2 1
        5 NEWTABLE                         R2 0 0
        7 MOVE                             R3 R0
        8 LOADNIL                          R4
        9 LOADNIL                          R5
       10 FORGPREP                         R3
       11 LOADK                            R9 K1 ["ErrorRow_"]
       12 FASTCALL1                        TOSTRING R6 ; [+3]
       13 MOVE                             R11 R6
       14 GETIMPORT                        R10 K3 [tostring]
       16 CALL                             R10 1 1
       17 CONCAT                           R8 R9 R10
       18 GETUPVAL                         R9 0
       19 GETTABLEKS                       R9 R9 K4 ["createElement"]
       21 GETUPVAL                         R10 1
       22 DUPTABLE                         R11 K9 [{["Text"], ["tag"] = "auto-xy text-body-small text-wrap text-align-x-left content-default", ["LayoutOrder"]}]
       23 SETTABLEKS                       R7 R11 K5 ["Text"]
       25 NAMECALL                         R12 R1 K10 ["getNextOrder"]
       27 CALL                             R12 1 1
       28 SETTABLEKS                       R12 R11 K8 ["LayoutOrder"]
       30 CALL                             R9 2 1
       31 SETTABLE                         R9 R2 R8
       32 FORGLOOP                         R3 2 ; [-22]
       34 RETURN                           R2 1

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
       22 GETUPVAL                         R7 5
       23 CALL                             R6 1 2
       24 GETUPVAL                         R8 4
       25 GETTABLEKS                       R8 R8 K5 ["createElement"]
       27 GETUPVAL                         R9 6
       28 GETTABLEKS                       R9 R9 K6 ["Dialog"]
       30 DUPTABLE                         R10 K16 [{["Title"] = "", ["MinContentSize"], ["Size"], ["Modal"] = True, ["OnClose"], ["Enabled"] = True, ["PluginDesign"]}]
       31 GETUPVAL                         R11 5
       32 SETTABLEKS                       R11 R10 K9 ["MinContentSize"]
       34 SETTABLEKS                       R6 R10 K10 ["Size"]
       36 GETTABLEKS                       R11 R0 K17 ["onClose"]
       38 SETTABLEKS                       R11 R10 K13 ["OnClose"]
       40 GETUPVAL                         R12 7
       41 JUMPIFNOT                        R12 ; [+2]
       42 MOVE                             R11 R3
       43 JUMP                             ; [+1]
       44 LOADNIL                          R11
       45 SETTABLEKS                       R11 R10 K15 ["PluginDesign"]
       47 GETUPVAL                         R11 4
       48 GETTABLEKS                       R11 R11 K5 ["createElement"]
       50 GETUPVAL                         R12 8
       51 DUPTABLE                         R13 K22 [{["onAbsoluteSizeChanged"], ["tag"] = "col align-x-left gap-small size-full-0 auto-y padding-x-large", ["LayoutOrder"]}]
       52 NEWCLOSURE                       R14 P0
       53 CAPTURE                          VAL R7
       54 SETTABLEKS                       R14 R13 K18 ["onAbsoluteSizeChanged"]
       56 NAMECALL                         R14 R1 K23 ["getNextOrder"]
       58 CALL                             R14 1 1
       59 SETTABLEKS                       R14 R13 K21 ["LayoutOrder"]
       61 DUPTABLE                         R14 K27 [{"StyleLink", "Content", "ErrorDialogFooter"}]
       62 GETUPVAL                         R16 7
       63 JUMPIF                           R16 ; [+9]
       64 GETUPVAL                         R15 4
       65 GETTABLEKS                       R15 R15 K5 ["createElement"]
       67 LOADK                            R16 K24 ["StyleLink"]
       68 DUPTABLE                         R17 K29 [{"StyleSheet"}]
       69 SETTABLEKS                       R3 R17 K28 ["StyleSheet"]
       71 CALL                             R15 2 1
       72 JUMP                             ; [+1]
       73 LOADNIL                          R15
       74 SETTABLEKS                       R15 R14 K24 ["StyleLink"]
       76 GETUPVAL                         R15 4
       77 GETTABLEKS                       R15 R15 K5 ["createElement"]
       79 GETUPVAL                         R16 8
       80 DUPTABLE                         R17 K31 [{["tag"] = "row gap-medium size-full-0 auto-y padding-y-medium padding-right-large", ["LayoutOrder"]}]
       81 NAMECALL                         R18 R1 K23 ["getNextOrder"]
       83 CALL                             R18 1 1
       84 SETTABLEKS                       R18 R17 K21 ["LayoutOrder"]
       86 DUPTABLE                         R18 K34 [{"Icon", "ErrorTextView"}]
       87 GETUPVAL                         R19 4
       88 GETTABLEKS                       R19 R19 K5 ["createElement"]
       90 GETUPVAL                         R20 9
       91 DUPTABLE                         R21 K39 [{"name", "size", "variant", "style", "LayoutOrder"}]
       92 GETUPVAL                         R22 10
       93 GETTABLEKS                       R22 R22 K40 ["CircleX"]
       95 SETTABLEKS                       R22 R21 K35 ["name"]
       97 GETUPVAL                         R22 11
       98 GETTABLEKS                       R22 R22 K41 ["Large"]
      100 SETTABLEKS                       R22 R21 K36 ["size"]
      102 GETUPVAL                         R22 12
      103 GETTABLEKS                       R22 R22 K42 ["Filled"]
      105 SETTABLEKS                       R22 R21 K37 ["variant"]
      107 GETTABLEKS                       R22 R2 K43 ["Color"]
      109 GETTABLEKS                       R22 R22 K44 ["Extended"]
      111 GETTABLEKS                       R22 R22 K45 ["Red"]
      113 GETTABLEKS                       R22 R22 K46 ["Red_800"]
      115 SETTABLEKS                       R22 R21 K38 ["style"]
      117 NAMECALL                         R22 R1 K23 ["getNextOrder"]
      119 CALL                             R22 1 1
      120 SETTABLEKS                       R22 R21 K21 ["LayoutOrder"]
      122 CALL                             R19 2 1
      123 SETTABLEKS                       R19 R18 K32 ["Icon"]
      125 GETUPVAL                         R19 4
      126 GETTABLEKS                       R19 R19 K5 ["createElement"]
      128 GETUPVAL                         R20 8
      129 DUPTABLE                         R21 K48 [{["tag"] = "col gap-medium size-full-0 auto-y", ["LayoutOrder"]}]
      130 NAMECALL                         R22 R1 K23 ["getNextOrder"]
      132 CALL                             R22 1 1
      133 SETTABLEKS                       R22 R21 K21 ["LayoutOrder"]
      135 DUPTABLE                         R22 K50 [{"Title", "Description"}]
      136 GETUPVAL                         R23 4
      137 GETTABLEKS                       R23 R23 K5 ["createElement"]
      139 GETUPVAL                         R24 13
      140 DUPTABLE                         R25 K53 [{["Text"], ["tag"] = "auto-xy text-title-medium text-align-y-center content-emphasis", ["LayoutOrder"]}]
      141 LOADK                            R28 K54 ["MarketplaceImport"]
      142 LOADK                            R29 K55 ["ErrorDialogHeader"]
      143 DUPTABLE                         R30 K57 [{"numErrors"}]
      144 LENGTH                           R32 R5
      145 FASTCALL1                        TOSTRING R32 ; [+2]
      146 GETIMPORT                        R31 K59 [tostring]
      148 CALL                             R31 1 1
      149 SETTABLEKS                       R31 R30 K56 ["numErrors"]
      151 NAMECALL                         R26 R4 K60 ["getText"]
      153 CALL                             R26 4 1
      154 SETTABLEKS                       R26 R25 K51 ["Text"]
      156 NAMECALL                         R26 R1 K23 ["getNextOrder"]
      158 CALL                             R26 1 1
      159 SETTABLEKS                       R26 R25 K21 ["LayoutOrder"]
      161 CALL                             R23 2 1
      162 SETTABLEKS                       R23 R22 K7 ["Title"]
      164 GETUPVAL                         R23 4
      165 GETTABLEKS                       R23 R23 K5 ["createElement"]
      167 GETUPVAL                         R24 4
      168 GETTABLEKS                       R24 R24 K61 ["Fragment"]
      170 DUPTABLE                         R25 K62 [{"LayoutOrder"}]
      171 NAMECALL                         R26 R1 K23 ["getNextOrder"]
      173 CALL                             R26 1 1
      174 SETTABLEKS                       R26 R25 K21 ["LayoutOrder"]
      176 GETUPVAL                         R26 14
      177 MOVE                             R27 R5
      178 MOVE                             R28 R1
      179 CALL                             R26 2 1
      180 CALL                             R23 3 1
      181 SETTABLEKS                       R23 R22 K49 ["Description"]
      183 CALL                             R19 3 1
      184 SETTABLEKS                       R19 R18 K33 ["ErrorTextView"]
      186 CALL                             R15 3 1
      187 SETTABLEKS                       R15 R14 K25 ["Content"]
      189 GETUPVAL                         R15 4
      190 GETTABLEKS                       R15 R15 K5 ["createElement"]
      192 GETUPVAL                         R16 8
      193 DUPTABLE                         R17 K64 [{["tag"] = "row align-x-right size-full-0 auto-y padding-bottom-medium", ["LayoutOrder"]}]
      194 NAMECALL                         R18 R1 K23 ["getNextOrder"]
      196 CALL                             R18 1 1
      197 SETTABLEKS                       R18 R17 K21 ["LayoutOrder"]
      199 DUPTABLE                         R18 K66 [{"CloseButton"}]
      200 GETUPVAL                         R19 4
      201 GETTABLEKS                       R19 R19 K5 ["createElement"]
      203 GETUPVAL                         R20 15
      204 DUPTABLE                         R21 K71 [{["text"], ["variant"], ["onActivated"], ["isDisabled"] = False, ["size"], ["LayoutOrder"]}]
      205 LOADK                            R24 K54 ["MarketplaceImport"]
      206 LOADK                            R25 K72 ["CloseButtonLabel"]
      207 NAMECALL                         R22 R4 K60 ["getText"]
      209 CALL                             R22 3 1
      210 SETTABLEKS                       R22 R21 K67 ["text"]
      212 GETUPVAL                         R22 16
      213 GETTABLEKS                       R22 R22 K73 ["Standard"]
      215 SETTABLEKS                       R22 R21 K37 ["variant"]
      217 GETTABLEKS                       R22 R0 K17 ["onClose"]
      219 SETTABLEKS                       R22 R21 K68 ["onActivated"]
      221 GETUPVAL                         R22 17
      222 GETTABLEKS                       R22 R22 K74 ["XSmall"]
      224 SETTABLEKS                       R22 R21 K36 ["size"]
      226 NAMECALL                         R22 R1 K23 ["getNextOrder"]
      228 CALL                             R22 1 1
      229 SETTABLEKS                       R22 R21 K21 ["LayoutOrder"]
      231 CALL                             R19 2 1
      232 SETTABLEKS                       R19 R18 K65 ["CloseButton"]
      234 CALL                             R15 3 1
      235 SETTABLEKS                       R15 R14 K26 ["ErrorDialogFooter"]
      237 CALL                             R11 3 -1
      238 CALL                             R8 -1 -1
      239 RETURN                           R8 -1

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
       82 LOADN                            R21 120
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
       93 CAPTURE                          VAL R19
       94 CAPTURE                          VAL R15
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
