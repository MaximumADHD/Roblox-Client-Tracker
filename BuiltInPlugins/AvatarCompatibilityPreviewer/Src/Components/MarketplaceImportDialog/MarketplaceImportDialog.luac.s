PROTO_0:
        0 GETIMPORT                        R1 K2 [string.gsub]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 ["[^%d,]"]
        4 LOADK                            R4 K4 [""]
        5 CALL                             R1 3 -1
        6 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 JUMPIFNOT                        R0 ; [+5]
        1 GETIMPORT                        R2 K1 [next]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 JUMPIF                           R2 ; [+2]
        6 LOADNIL                          R2
        7 RETURN                           R2 1
        8 NEWTABLE                         R2 0 0
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K2 ["new"]
       13 CALL                             R3 0 1
       14 MOVE                             R4 R0
       15 LOADNIL                          R5
       16 LOADNIL                          R6
       17 FORGPREP                         R4
       18 GETUPVAL                         R9 1
       19 CALL                             R9 0 1
       20 JUMPIFNOT                        R9 ; [+17]
       21 GETUPVAL                         R9 2
       22 GETTABLEKS                       R9 R9 K3 ["createElement"]
       24 GETUPVAL                         R10 3
       25 DUPTABLE                         R11 K7 [{"item", "onRemoveItem", "LayoutOrder"}]
       26 SETTABLEKS                       R8 R11 K4 ["item"]
       28 SETTABLEKS                       R1 R11 K5 ["onRemoveItem"]
       30 NAMECALL                         R12 R3 K8 ["getNextOrder"]
       32 CALL                             R12 1 1
       33 SETTABLEKS                       R12 R11 K6 ["LayoutOrder"]
       35 CALL                             R9 2 1
       36 SETTABLE                         R9 R2 R7
       37 JUMP                             ; [+192]
       38 GETUPVAL                         R9 2
       39 GETTABLEKS                       R9 R9 K3 ["createElement"]
       41 GETUPVAL                         R10 4
       42 DUPTABLE                         R11 K11 [{["tag"] = "row gap-small size-full-0 auto-y padding-y-small", ["LayoutOrder"]}]
       43 NAMECALL                         R12 R3 K8 ["getNextOrder"]
       45 CALL                             R12 1 1
       46 SETTABLEKS                       R12 R11 K6 ["LayoutOrder"]
       48 DUPTABLE                         R12 K15 [{"Thumbnail", "ItemContent", "RemoveButton"}]
       49 GETUPVAL                         R13 2
       50 GETTABLEKS                       R13 R13 K3 ["createElement"]
       52 GETUPVAL                         R14 4
       53 DUPTABLE                         R15 K17 [{["tag"] = "col auto-xy padding-y-xsmall", ["LayoutOrder"]}]
       54 NAMECALL                         R16 R3 K8 ["getNextOrder"]
       56 CALL                             R16 1 1
       57 SETTABLEKS                       R16 R15 K6 ["LayoutOrder"]
       59 GETUPVAL                         R16 2
       60 GETTABLEKS                       R16 R16 K3 ["createElement"]
       62 GETUPVAL                         R17 5
       63 DUPTABLE                         R18 K20 [{["Image"], ["tag"] = "size-1000-1000 radius-medium"}]
       64 GETTABLEKS                       R20 R8 K21 ["itemType"]
       66 JUMPIFNOTEQKS                    R20 K22 ["Asset"] ; [+6]
       68 GETUPVAL                         R19 6
       69 GETTABLEKS                       R20 R8 K23 ["itemId"]
       71 CALL                             R19 1 1
       72 JUMP                             ; [+4]
       73 GETUPVAL                         R19 7
       74 GETTABLEKS                       R20 R8 K23 ["itemId"]
       76 CALL                             R19 1 1
       77 SETTABLEKS                       R19 R18 K18 ["Image"]
       79 CALL                             R16 2 -1
       80 CALL                             R13 -1 1
       81 SETTABLEKS                       R13 R12 K12 ["Thumbnail"]
       83 GETUPVAL                         R13 2
       84 GETTABLEKS                       R13 R13 K3 ["createElement"]
       86 GETUPVAL                         R14 4
       87 DUPTABLE                         R15 K25 [{["tag"] = "col align-x-left grow", ["LayoutOrder"]}]
       88 NAMECALL                         R16 R3 K8 ["getNextOrder"]
       90 CALL                             R16 1 1
       91 SETTABLEKS                       R16 R15 K6 ["LayoutOrder"]
       93 DUPTABLE                         R16 K29 [{"ItemName", "CreatorNameView", "ItemId"}]
       94 GETUPVAL                         R17 2
       95 GETTABLEKS                       R17 R17 K3 ["createElement"]
       97 GETUPVAL                         R18 8
       98 DUPTABLE                         R19 K32 [{["Text"], ["tag"] = "auto-xy text-title-small content-system-contrast", ["LayoutOrder"]}]
       99 GETTABLEKS                       R20 R8 K33 ["name"]
      101 SETTABLEKS                       R20 R19 K30 ["Text"]
      103 NAMECALL                         R20 R3 K8 ["getNextOrder"]
      105 CALL                             R20 1 1
      106 SETTABLEKS                       R20 R19 K6 ["LayoutOrder"]
      108 CALL                             R17 2 1
      109 SETTABLEKS                       R17 R16 K26 ["ItemName"]
      111 GETUPVAL                         R17 2
      112 GETTABLEKS                       R17 R17 K3 ["createElement"]
      114 GETUPVAL                         R18 4
      115 DUPTABLE                         R19 K35 [{["tag"] = "row gap-xxsmall auto-xy", ["LayoutOrder"]}]
      116 NAMECALL                         R20 R3 K8 ["getNextOrder"]
      118 CALL                             R20 1 1
      119 SETTABLEKS                       R20 R19 K6 ["LayoutOrder"]
      121 DUPTABLE                         R20 K38 [{"CreatorName", "VerificationBadge"}]
      122 GETUPVAL                         R21 2
      123 GETTABLEKS                       R21 R21 K3 ["createElement"]
      125 GETUPVAL                         R22 8
      126 DUPTABLE                         R23 K40 [{["Text"], ["tag"] = "auto-xy text-body-small content-system-contrast"}]
      127 GETTABLEKS                       R24 R8 K41 ["creatorName"]
      129 SETTABLEKS                       R24 R23 K30 ["Text"]
      131 CALL                             R21 2 1
      132 SETTABLEKS                       R21 R20 K36 ["CreatorName"]
      134 GETTABLEKS                       R22 R8 K42 ["hasVerifiedBadge"]
      136 JUMPIFNOT                        R22 ; [+22]
      137 GETUPVAL                         R21 2
      138 GETTABLEKS                       R21 R21 K3 ["createElement"]
      140 GETUPVAL                         R22 9
      141 DUPTABLE                         R23 K45 [{"name", "size", "variant"}]
      142 GETUPVAL                         R24 10
      143 GETTABLEKS                       R24 R24 K46 ["VerifiedMono"]
      145 SETTABLEKS                       R24 R23 K33 ["name"]
      147 GETUPVAL                         R24 11
      148 GETTABLEKS                       R24 R24 K47 ["XSmall"]
      150 SETTABLEKS                       R24 R23 K43 ["size"]
      152 GETUPVAL                         R24 12
      153 GETTABLEKS                       R24 R24 K48 ["Filled"]
      155 SETTABLEKS                       R24 R23 K44 ["variant"]
      157 CALL                             R21 2 1
      158 JUMP                             ; [+1]
      159 LOADNIL                          R21
      160 SETTABLEKS                       R21 R20 K37 ["VerificationBadge"]
      162 CALL                             R17 3 1
      163 SETTABLEKS                       R17 R16 K27 ["CreatorNameView"]
      165 GETUPVAL                         R17 2
      166 GETTABLEKS                       R17 R17 K3 ["createElement"]
      168 GETUPVAL                         R18 8
      169 DUPTABLE                         R19 K49 [{["Text"], ["tag"] = "auto-xy text-body-small content-system-contrast", ["LayoutOrder"]}]
      170 GETTABLEKS                       R21 R8 K23 ["itemId"]
      172 FASTCALL1                        TOSTRING R21 ; [+2]
      173 GETIMPORT                        R20 K51 [tostring]
      175 CALL                             R20 1 1
      176 SETTABLEKS                       R20 R19 K30 ["Text"]
      178 NAMECALL                         R20 R3 K8 ["getNextOrder"]
      180 CALL                             R20 1 1
      181 SETTABLEKS                       R20 R19 K6 ["LayoutOrder"]
      183 CALL                             R17 2 1
      184 SETTABLEKS                       R17 R16 K28 ["ItemId"]
      186 CALL                             R13 3 1
      187 SETTABLEKS                       R13 R12 K13 ["ItemContent"]
      189 GETUPVAL                         R13 2
      190 GETTABLEKS                       R13 R13 K3 ["createElement"]
      192 GETUPVAL                         R14 4
      193 DUPTABLE                         R15 K53 [{["tag"] = "col self-center auto-xy", ["LayoutOrder"]}]
      194 NAMECALL                         R16 R3 K8 ["getNextOrder"]
      196 CALL                             R16 1 1
      197 SETTABLEKS                       R16 R15 K6 ["LayoutOrder"]
      199 GETUPVAL                         R16 2
      200 GETTABLEKS                       R16 R16 K3 ["createElement"]
      202 GETUPVAL                         R17 13
      203 DUPTABLE                         R18 K58 [{["size"], ["icon"], ["isCircular"] = True, ["variant"], ["onActivated"]}]
      204 GETUPVAL                         R19 14
      205 GETTABLEKS                       R19 R19 K59 ["Small"]
      207 SETTABLEKS                       R19 R18 K43 ["size"]
      209 GETUPVAL                         R19 10
      210 GETTABLEKS                       R19 R19 K60 ["CircleMinus"]
      212 SETTABLEKS                       R19 R18 K54 ["icon"]
      214 GETUPVAL                         R19 15
      215 GETTABLEKS                       R19 R19 K61 ["Utility"]
      217 SETTABLEKS                       R19 R18 K44 ["variant"]
      219 NEWCLOSURE                       R19 P0
      220 CAPTURE                          VAL R1
      221 CAPTURE                          VAL R8
      222 SETTABLEKS                       R19 R18 K57 ["onActivated"]
      224 CALL                             R16 2 -1
      225 CALL                             R13 -1 1
      226 SETTABLEKS                       R13 R12 K14 ["RemoveButton"]
      228 CALL                             R9 3 1
      229 SETTABLE                         R9 R2 R7
      230 FORGLOOP                         R4 2 ; [-213]
      232 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["count"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_4:
        0 LOADN                            R2 3
        1 GETUPVAL                         R3 0
        2 FASTCALL2                        MATH_MIN R2 R3 ; [+3]
        4 GETIMPORT                        R1 K3 [math.min]
        6 CALL                             R1 2 1
        7 MULK                             R0 R1 K0 [64]
        8 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isFetching"]
        3 JUMPIF                           R1 ; [+3]
        4 GETUPVAL                         R1 1
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isFetching"]
        3 JUMPIF                           R0 ; [+19]
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 1
        6 JUMPIFNOT                        R0 ; [+6]
        7 GETUPVAL                         R0 0
        8 GETTABLEKS                       R0 R0 K1 ["onTextEntered"]
       10 GETUPVAL                         R1 2
       11 CALL                             R0 1 0
       12 JUMP                             ; [+7]
       13 GETUPVAL                         R0 0
       14 GETTABLEKS                       R0 R0 K1 ["onTextEntered"]
       16 GETUPVAL                         R1 3
       17 GETUPVAL                         R2 2
       18 CALL                             R1 1 -1
       19 CALL                             R0 -1 0
       20 GETUPVAL                         R0 4
       21 LOADK                            R1 K2 [""]
       22 CALL                             R0 1 0
       23 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 CALL                             R1 0 1
        4 NAMECALL                         R1 R1 K1 ["get"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 1
        8 NAMECALL                         R2 R2 K0 ["use"]
       10 CALL                             R2 1 1
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K2 ["new"]
       14 CALL                             R3 0 1
       15 GETTABLEKS                       R4 R0 K3 ["errors"]
       17 GETTABLEKS                       R5 R0 K4 ["itemRows"]
       19 GETUPVAL                         R6 3
       20 GETTABLEKS                       R6 R6 K5 ["useMemo"]
       22 NEWCLOSURE                       R7 P0
       23 CAPTURE                          UPVAL U4
       24 CAPTURE                          VAL R5
       25 NEWTABLE                         R8 0 1
       27 MOVE                             R9 R5
       28 SETLIST                          R8 R9 1 [1]
       30 CALL                             R6 2 1
       31 GETUPVAL                         R7 3
       32 GETTABLEKS                       R7 R7 K5 ["useMemo"]
       34 NEWCLOSURE                       R8 P1
       35 CAPTURE                          VAL R6
       36 NEWTABLE                         R9 0 1
       38 MOVE                             R10 R6
       39 SETLIST                          R9 R10 1 [1]
       41 CALL                             R7 2 1
       42 GETUPVAL                         R8 3
       43 GETTABLEKS                       R8 R8 K6 ["useState"]
       45 LOADK                            R9 K7 [""]
       46 CALL                             R8 1 2
       47 GETUPVAL                         R10 3
       48 GETTABLEKS                       R10 R10 K6 ["useState"]
       50 GETUPVAL                         R11 5
       51 CALL                             R10 1 2
       52 GETUPVAL                         R12 6
       53 LOADB                            R13 0
       54 CALL                             R12 1 1
       55 GETUPVAL                         R13 3
       56 GETTABLEKS                       R13 R13 K8 ["useRef"]
       58 LOADNIL                          R14
       59 CALL                             R13 1 1
       60 JUMPIFNOTEQKN                    R6 K9 [0] ; [+3]
       62 LOADB                            R14 1
       63 JUMP                             ; [+1]
       64 LOADB                            R14 0
       65 GETUPVAL                         R15 3
       66 GETTABLEKS                       R15 R15 K10 ["createElement"]
       68 GETUPVAL                         R16 7
       69 GETTABLEKS                       R16 R16 K11 ["Dialog"]
       71 DUPTABLE                         R17 K20 [{["Title"] = "", ["MinContentSize"], ["Size"], ["Modal"] = True, ["OnClose"], ["Enabled"] = True, ["PluginDesign"]}]
       72 GETUPVAL                         R18 5
       73 SETTABLEKS                       R18 R17 K13 ["MinContentSize"]
       75 SETTABLEKS                       R10 R17 K14 ["Size"]
       77 GETTABLEKS                       R18 R0 K21 ["onClose"]
       79 SETTABLEKS                       R18 R17 K17 ["OnClose"]
       81 GETUPVAL                         R19 8
       82 JUMPIFNOT                        R19 ; [+2]
       83 MOVE                             R18 R1
       84 JUMP                             ; [+1]
       85 LOADNIL                          R18
       86 SETTABLEKS                       R18 R17 K19 ["PluginDesign"]
       88 DUPTABLE                         R18 K24 [{"StyleLink", "Content"}]
       89 GETUPVAL                         R20 8
       90 JUMPIF                           R20 ; [+9]
       91 GETUPVAL                         R19 3
       92 GETTABLEKS                       R19 R19 K10 ["createElement"]
       94 LOADK                            R20 K22 ["StyleLink"]
       95 DUPTABLE                         R21 K26 [{"StyleSheet"}]
       96 SETTABLEKS                       R1 R21 K25 ["StyleSheet"]
       98 CALL                             R19 2 1
       99 JUMP                             ; [+1]
      100 LOADNIL                          R19
      101 SETTABLEKS                       R19 R18 K22 ["StyleLink"]
      103 GETUPVAL                         R19 3
      104 GETTABLEKS                       R19 R19 K10 ["createElement"]
      106 GETUPVAL                         R20 9
      107 DUPTABLE                         R21 K31 [{["onAbsoluteSizeChanged"], ["tag"] = "col gap-medium size-full-0 auto-y padding-x-large padding-bottom-medium padding-top-medium", ["LayoutOrder"]}]
      108 NEWCLOSURE                       R22 P2
      109 CAPTURE                          VAL R11
      110 SETTABLEKS                       R22 R21 K27 ["onAbsoluteSizeChanged"]
      112 NAMECALL                         R22 R3 K32 ["getNextOrder"]
      114 CALL                             R22 1 1
      115 SETTABLEKS                       R22 R21 K30 ["LayoutOrder"]
      117 DUPTABLE                         R22 K39 [{"ItemIdLabel", "ItemIdInputGroup", "ErrorBanner", "ItemRows", "Footer", "ErrorDialog"}]
      118 GETUPVAL                         R23 3
      119 GETTABLEKS                       R23 R23 K10 ["createElement"]
      121 GETUPVAL                         R24 10
      122 DUPTABLE                         R25 K42 [{["Text"], ["tag"] = "auto-xy text-title-medium text-align-y-center content-emphasis"}]
      123 LOADK                            R28 K43 ["MarketplaceImport"]
      124 LOADK                            R29 K44 ["AddAvatarItemsLabel"]
      125 NAMECALL                         R26 R2 K45 ["getText"]
      127 CALL                             R26 3 1
      128 SETTABLEKS                       R26 R25 K40 ["Text"]
      130 CALL                             R23 2 1
      131 SETTABLEKS                       R23 R22 K33 ["ItemIdLabel"]
      133 GETUPVAL                         R23 3
      134 GETTABLEKS                       R23 R23 K10 ["createElement"]
      136 GETUPVAL                         R24 9
      137 DUPTABLE                         R25 K47 [{["tag"] = "col gap-xxsmall size-full-0 auto-y", ["LayoutOrder"]}]
      138 NAMECALL                         R26 R3 K32 ["getNextOrder"]
      140 CALL                             R26 1 1
      141 SETTABLEKS                       R26 R25 K30 ["LayoutOrder"]
      143 DUPTABLE                         R26 K51 [{"ItemIdInput", "ItemIdInputRow", "PressEnterCaption"}]
      144 GETUPVAL                         R28 11
      145 CALL                             R28 0 1
      146 JUMPIFNOT                        R28 ; [+2]
      147 LOADNIL                          R27
      148 JUMP                             ; [+42]
      149 GETUPVAL                         R27 3
      150 GETTABLEKS                       R27 R27 K10 ["createElement"]
      152 GETUPVAL                         R28 12
      153 DUPTABLE                         R29 K63 [{["text"], ["testId"] = "import-dialog-item-id-input", ["textBoxRef"], ["placeholder"], ["label"] = "", ["onChanged"], ["size"], ["width"], ["LayoutOrder"] = 1, ["onReturnPressed"]}]
      154 SETTABLEKS                       R8 R29 K52 ["text"]
      156 SETTABLEKS                       R13 R29 K55 ["textBoxRef"]
      158 LOADK                            R32 K43 ["MarketplaceImport"]
      159 LOADK                            R33 K64 ["ItemIdInputPlaceholder"]
      160 NAMECALL                         R30 R2 K45 ["getText"]
      162 CALL                             R30 3 1
      163 SETTABLEKS                       R30 R29 K56 ["placeholder"]
      165 NEWCLOSURE                       R30 P3
      166 CAPTURE                          VAL R0
      167 CAPTURE                          VAL R9
      168 SETTABLEKS                       R30 R29 K58 ["onChanged"]
      170 GETUPVAL                         R30 13
      171 GETTABLEKS                       R30 R30 K65 ["XSmall"]
      173 SETTABLEKS                       R30 R29 K59 ["size"]
      175 GETIMPORT                        R30 K67 [UDim.new]
      177 LOADN                            R31 1
      178 LOADN                            R32 0
      179 CALL                             R30 2 1
      180 SETTABLEKS                       R30 R29 K60 ["width"]
      182 NEWCLOSURE                       R30 P4
      183 CAPTURE                          VAL R0
      184 CAPTURE                          UPVAL U14
      185 CAPTURE                          VAL R8
      186 CAPTURE                          UPVAL U15
      187 CAPTURE                          VAL R9
      188 SETTABLEKS                       R30 R29 K62 ["onReturnPressed"]
      190 CALL                             R27 2 1
      191 SETTABLEKS                       R27 R26 K48 ["ItemIdInput"]
      193 GETUPVAL                         R28 11
      194 CALL                             R28 0 1
      195 JUMPIFNOT                        R28 ; [+15]
      196 GETUPVAL                         R27 3
      197 GETTABLEKS                       R27 R27 K10 ["createElement"]
      199 GETUPVAL                         R28 16
      200 DUPTABLE                         R29 K70 [{["isFetching"], ["onTextEntered"], ["LayoutOrder"] = 1}]
      201 GETTABLEKS                       R30 R0 K68 ["isFetching"]
      203 SETTABLEKS                       R30 R29 K68 ["isFetching"]
      205 GETTABLEKS                       R30 R0 K69 ["onTextEntered"]
      207 SETTABLEKS                       R30 R29 K69 ["onTextEntered"]
      209 CALL                             R27 2 1
      210 JUMP                             ; [+1]
      211 LOADNIL                          R27
      212 SETTABLEKS                       R27 R26 K49 ["ItemIdInputRow"]
      214 GETUPVAL                         R27 3
      215 GETTABLEKS                       R27 R27 K10 ["createElement"]
      217 GETUPVAL                         R28 10
      218 DUPTABLE                         R29 K73 [{["Text"], ["tag"] = "auto-xy padding-top-xsmall text-caption-small content-default", ["LayoutOrder"] = 2}]
      219 GETUPVAL                         R31 14
      220 CALL                             R31 0 1
      221 JUMPIFNOT                        R31 ; [+6]
      222 LOADK                            R32 K43 ["MarketplaceImport"]
      223 LOADK                            R33 K74 ["AddMultipleIdsHint"]
      224 NAMECALL                         R30 R2 K45 ["getText"]
      226 CALL                             R30 3 1
      227 JUMP                             ; [+5]
      228 LOADK                            R32 K43 ["MarketplaceImport"]
      229 LOADK                            R33 K75 ["PressEnterToLoadAssetIDs"]
      230 NAMECALL                         R30 R2 K45 ["getText"]
      232 CALL                             R30 3 1
      233 SETTABLEKS                       R30 R29 K40 ["Text"]
      235 CALL                             R27 2 1
      236 SETTABLEKS                       R27 R26 K50 ["PressEnterCaption"]
      238 CALL                             R23 3 1
      239 SETTABLEKS                       R23 R22 K34 ["ItemIdInputGroup"]
      241 LENGTH                           R24 R4
      242 JUMPIFNOTEQKN                    R24 K9 [0] ; [+3]
      244 LOADNIL                          R23
      245 JUMP                             ; [+91]
      246 GETUPVAL                         R23 3
      247 GETTABLEKS                       R23 R23 K10 ["createElement"]
      249 GETUPVAL                         R24 9
      250 DUPTABLE                         R25 K77 [{["tag"] = "size-full-0 auto-y stroke-system-alert radius-small", ["LayoutOrder"]}]
      251 NAMECALL                         R26 R3 K32 ["getNextOrder"]
      253 CALL                             R26 1 1
      254 SETTABLEKS                       R26 R25 K30 ["LayoutOrder"]
      256 DUPTABLE                         R26 K79 [{"ErrorBannerContent"}]
      257 LENGTH                           R28 R4
      258 JUMPIFNOTEQKN                    R28 K61 [1] ; [+21]
      260 GETUPVAL                         R27 3
      261 GETTABLEKS                       R27 R27 K10 ["createElement"]
      263 GETUPVAL                         R28 17
      264 DUPTABLE                         R29 K83 [{"variant", "severity", "title"}]
      265 GETUPVAL                         R30 18
      266 GETTABLEKS                       R30 R30 K84 ["Standard"]
      268 SETTABLEKS                       R30 R29 K80 ["variant"]
      270 GETUPVAL                         R30 19
      271 GETTABLEKS                       R30 R30 K85 ["Error"]
      273 SETTABLEKS                       R30 R29 K81 ["severity"]
      275 GETTABLEN                        R30 R4 1
      276 SETTABLEKS                       R30 R29 K82 ["title"]
      278 CALL                             R27 2 1
      279 JUMP                             ; [+54]
      280 GETUPVAL                         R27 3
      281 GETTABLEKS                       R27 R27 K10 ["createElement"]
      283 GETUPVAL                         R28 17
      284 DUPTABLE                         R29 K87 [{"variant", "severity", "title", "actions"}]
      285 GETUPVAL                         R30 18
      286 GETTABLEKS                       R30 R30 K84 ["Standard"]
      288 SETTABLEKS                       R30 R29 K80 ["variant"]
      290 GETUPVAL                         R30 19
      291 GETTABLEKS                       R30 R30 K85 ["Error"]
      293 SETTABLEKS                       R30 R29 K81 ["severity"]
      295 LOADK                            R32 K43 ["MarketplaceImport"]
      296 LOADK                            R33 K88 ["ErrorBannerText"]
      297 DUPTABLE                         R34 K90 [{"numErrors"}]
      298 LENGTH                           R36 R4
      299 FASTCALL1                        TOSTRING R36 ; [+2]
      300 GETIMPORT                        R35 K92 [tostring]
      302 CALL                             R35 1 1
      303 SETTABLEKS                       R35 R34 K89 ["numErrors"]
      305 NAMECALL                         R30 R2 K45 ["getText"]
      307 CALL                             R30 4 1
      308 SETTABLEKS                       R30 R29 K82 ["title"]
      310 NEWTABLE                         R30 0 1
      312 DUPTABLE                         R31 K94 [{"text", "variant", "onActivated"}]
      313 LOADK                            R34 K43 ["MarketplaceImport"]
      314 LOADK                            R35 K95 ["SeeDetailsActionLabel"]
      315 NAMECALL                         R32 R2 K45 ["getText"]
      317 CALL                             R32 3 1
      318 SETTABLEKS                       R32 R31 K52 ["text"]
      320 GETUPVAL                         R32 20
      321 GETTABLEKS                       R32 R32 K84 ["Standard"]
      323 SETTABLEKS                       R32 R31 K80 ["variant"]
      325 GETTABLEKS                       R32 R12 K96 ["enable"]
      327 SETTABLEKS                       R32 R31 K93 ["onActivated"]
      329 SETLIST                          R30 R31 1 [1]
      331 SETTABLEKS                       R30 R29 K86 ["actions"]
      333 CALL                             R27 2 1
      334 SETTABLEKS                       R27 R26 K78 ["ErrorBannerContent"]
      336 CALL                             R23 3 1
      337 SETTABLEKS                       R23 R22 K35 ["ErrorBanner"]
      339 JUMPIFEQKNIL                     R5 ; [+7]
      341 GETIMPORT                        R24 K98 [next]
      343 MOVE                             R25 R5
      344 CALL                             R24 1 1
      345 JUMPIFNOTEQKNIL                  R24 ; [+3]
      347 LOADNIL                          R23
      348 JUMP                             ; [+64]
      349 GETUPVAL                         R23 3
      350 GETTABLEKS                       R23 R23 K10 ["createElement"]
      352 GETUPVAL                         R24 21
      353 DUPTABLE                         R25 K103 [{["tag"] = "grow size-full", ["scroll"], ["sizeConstraint"], ["layout"], ["LayoutOrder"]}]
      354 DUPTABLE                         R26 K109 [{"ScrollingDirection", "AutomaticCanvasSize", "CanvasSize", "scrollBarVisibility", "VerticalScrollBarInset"}]
      355 GETIMPORT                        R27 K112 [Enum.ScrollingDirection.Y]
      357 SETTABLEKS                       R27 R26 K104 ["ScrollingDirection"]
      359 GETIMPORT                        R27 K114 [Enum.AutomaticSize.Y]
      361 SETTABLEKS                       R27 R26 K105 ["AutomaticCanvasSize"]
      363 GETIMPORT                        R27 K117 [UDim2.fromScale]
      365 LOADN                            R28 0
      366 LOADN                            R29 1
      367 CALL                             R27 2 1
      368 SETTABLEKS                       R27 R26 K106 ["CanvasSize"]
      370 GETUPVAL                         R27 22
      371 GETTABLEKS                       R27 R27 K118 ["Auto"]
      373 SETTABLEKS                       R27 R26 K107 ["scrollBarVisibility"]
      375 GETIMPORT                        R27 K121 [Enum.ScrollBarInset.Always]
      377 SETTABLEKS                       R27 R26 K108 ["VerticalScrollBarInset"]
      379 SETTABLEKS                       R26 R25 K100 ["scroll"]
      381 DUPTABLE                         R26 K123 [{"MaxSize"}]
      382 GETIMPORT                        R27 K125 [Vector2.new]
      384 LOADK                            R28 K126 [Infinity]
      385 MOVE                             R29 R7
      386 CALL                             R27 2 1
      387 SETTABLEKS                       R27 R26 K122 ["MaxSize"]
      389 SETTABLEKS                       R26 R25 K101 ["sizeConstraint"]
      391 DUPTABLE                         R26 K129 [{"SortOrder", "FillDirection"}]
      392 GETIMPORT                        R27 K130 [Enum.SortOrder.LayoutOrder]
      394 SETTABLEKS                       R27 R26 K127 ["SortOrder"]
      396 GETIMPORT                        R27 K132 [Enum.FillDirection.Vertical]
      398 SETTABLEKS                       R27 R26 K128 ["FillDirection"]
      400 SETTABLEKS                       R26 R25 K102 ["layout"]
      402 NAMECALL                         R26 R3 K32 ["getNextOrder"]
      404 CALL                             R26 1 1
      405 SETTABLEKS                       R26 R25 K30 ["LayoutOrder"]
      407 GETUPVAL                         R26 23
      408 MOVE                             R27 R5
      409 GETTABLEKS                       R28 R0 K133 ["onRemoveItem"]
      411 CALL                             R26 2 1
      412 CALL                             R23 3 1
      413 SETTABLEKS                       R23 R22 K36 ["ItemRows"]
      415 GETUPVAL                         R23 3
      416 GETTABLEKS                       R23 R23 K10 ["createElement"]
      418 GETUPVAL                         R24 9
      419 DUPTABLE                         R25 K135 [{["tag"] = "row align-x-right gap-small size-full-0 auto-y", ["LayoutOrder"]}]
      420 NAMECALL                         R26 R3 K32 ["getNextOrder"]
      422 CALL                             R26 1 1
      423 SETTABLEKS                       R26 R25 K30 ["LayoutOrder"]
      425 DUPTABLE                         R26 K138 [{"AddItemsButton", "CancelButton"}]
      426 GETUPVAL                         R27 3
      427 GETTABLEKS                       R27 R27 K10 ["createElement"]
      429 GETUPVAL                         R28 24
      430 DUPTABLE                         R29 K140 [{"text", "variant", "onActivated", "isDisabled", "width", "size", "LayoutOrder"}]
      431 GETUPVAL                         R31 11
      432 CALL                             R31 0 1
      433 JUMPIFNOT                        R31 ; [+6]
      434 LOADK                            R32 K43 ["MarketplaceImport"]
      435 LOADK                            R33 K141 ["ContinueButtonLabel"]
      436 NAMECALL                         R30 R2 K45 ["getText"]
      438 CALL                             R30 3 1
      439 JUMP                             ; [+5]
      440 LOADK                            R32 K43 ["MarketplaceImport"]
      441 LOADK                            R33 K142 ["AddButtonLabel"]
      442 NAMECALL                         R30 R2 K45 ["getText"]
      444 CALL                             R30 3 1
      445 SETTABLEKS                       R30 R29 K52 ["text"]
      447 GETUPVAL                         R30 20
      448 GETTABLEKS                       R30 R30 K143 ["Emphasis"]
      450 SETTABLEKS                       R30 R29 K80 ["variant"]
      452 GETTABLEKS                       R30 R0 K144 ["onAddItems"]
      454 SETTABLEKS                       R30 R29 K93 ["onActivated"]
      456 SETTABLEKS                       R14 R29 K139 ["isDisabled"]
      458 GETIMPORT                        R30 K67 [UDim.new]
      460 LOADK                            R31 K145 [0.25]
      461 LOADN                            R32 0
      462 CALL                             R30 2 1
      463 SETTABLEKS                       R30 R29 K60 ["width"]
      465 GETUPVAL                         R30 13
      466 GETTABLEKS                       R30 R30 K65 ["XSmall"]
      468 SETTABLEKS                       R30 R29 K59 ["size"]
      470 NAMECALL                         R30 R3 K32 ["getNextOrder"]
      472 CALL                             R30 1 1
      473 SETTABLEKS                       R30 R29 K30 ["LayoutOrder"]
      475 CALL                             R27 2 1
      476 SETTABLEKS                       R27 R26 K136 ["AddItemsButton"]
      478 GETUPVAL                         R27 3
      479 GETTABLEKS                       R27 R27 K10 ["createElement"]
      481 GETUPVAL                         R28 24
      482 DUPTABLE                         R29 K147 [{["text"], ["variant"], ["onActivated"], ["isDisabled"] = False, ["width"], ["size"], ["LayoutOrder"]}]
      483 LOADK                            R32 K43 ["MarketplaceImport"]
      484 LOADK                            R33 K148 ["CancelButtonLabel"]
      485 NAMECALL                         R30 R2 K45 ["getText"]
      487 CALL                             R30 3 1
      488 SETTABLEKS                       R30 R29 K52 ["text"]
      490 GETUPVAL                         R30 20
      491 GETTABLEKS                       R30 R30 K84 ["Standard"]
      493 SETTABLEKS                       R30 R29 K80 ["variant"]
      495 GETTABLEKS                       R30 R0 K21 ["onClose"]
      497 SETTABLEKS                       R30 R29 K93 ["onActivated"]
      499 GETIMPORT                        R30 K67 [UDim.new]
      501 LOADK                            R31 K145 [0.25]
      502 LOADN                            R32 0
      503 CALL                             R30 2 1
      504 SETTABLEKS                       R30 R29 K60 ["width"]
      506 GETUPVAL                         R30 13
      507 GETTABLEKS                       R30 R30 K65 ["XSmall"]
      509 SETTABLEKS                       R30 R29 K59 ["size"]
      511 NAMECALL                         R30 R3 K32 ["getNextOrder"]
      513 CALL                             R30 1 1
      514 SETTABLEKS                       R30 R29 K30 ["LayoutOrder"]
      516 CALL                             R27 2 1
      517 SETTABLEKS                       R27 R26 K137 ["CancelButton"]
      519 CALL                             R23 3 1
      520 SETTABLEKS                       R23 R22 K37 ["Footer"]
      522 GETTABLEKS                       R24 R12 K149 ["enabled"]
      524 JUMPIFNOT                        R24 ; [+13]
      525 GETUPVAL                         R23 3
      526 GETTABLEKS                       R23 R23 K10 ["createElement"]
      528 GETUPVAL                         R24 25
      529 DUPTABLE                         R25 K150 [{"errors", "onClose"}]
      530 SETTABLEKS                       R4 R25 K3 ["errors"]
      532 GETTABLEKS                       R26 R12 K151 ["disable"]
      534 SETTABLEKS                       R26 R25 K21 ["onClose"]
      536 CALL                             R23 2 1
      537 JUMP                             ; [+1]
      538 LOADNIL                          R23
      539 SETTABLEKS                       R23 R22 K38 ["ErrorDialog"]
      541 CALL                             R19 3 1
      542 SETTABLEKS                       R19 R18 K23 ["Content"]
      544 CALL                             R15 3 -1
      545 RETURN                           R15 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Foundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["Enums"]
       30 GETTABLEKS                       R4 R4 K11 ["AlertVariant"]
       32 GETTABLEKS                       R5 R3 K10 ["Enums"]
       34 GETTABLEKS                       R5 R5 K12 ["AlertSeverity"]
       36 GETTABLEKS                       R6 R3 K10 ["Enums"]
       38 GETTABLEKS                       R6 R6 K13 ["ButtonVariant"]
       40 GETTABLEKS                       R7 R3 K10 ["Enums"]
       42 GETTABLEKS                       R7 R7 K14 ["IconName"]
       44 GETTABLEKS                       R8 R3 K10 ["Enums"]
       46 GETTABLEKS                       R8 R8 K15 ["IconSize"]
       48 GETTABLEKS                       R9 R3 K10 ["Enums"]
       50 GETTABLEKS                       R9 R9 K16 ["IconVariant"]
       52 GETTABLEKS                       R10 R3 K10 ["Enums"]
       54 GETTABLEKS                       R10 R10 K17 ["InputSize"]
       56 GETTABLEKS                       R11 R3 K10 ["Enums"]
       58 GETTABLEKS                       R11 R11 K18 ["ScrollBarVisibility"]
       60 GETTABLEKS                       R12 R3 K19 ["Button"]
       62 GETTABLEKS                       R13 R3 K20 ["Icon"]
       64 GETTABLEKS                       R14 R3 K21 ["Image"]
       66 GETTABLEKS                       R15 R3 K22 ["ScrollView"]
       68 GETTABLEKS                       R16 R3 K23 ["SystemBanner"]
       70 GETTABLEKS                       R17 R3 K24 ["Text"]
       72 GETTABLEKS                       R18 R3 K25 ["TextInput"]
       74 GETTABLEKS                       R19 R3 K26 ["View"]
       76 GETIMPORT                        R20 K5 [require]
       78 GETTABLEKS                       R21 R0 K6 ["Packages"]
       80 GETTABLEKS                       R21 R21 K27 ["Framework"]
       82 CALL                             R20 1 1
       83 GETTABLEKS                       R21 R20 K28 ["SharedFlags"]
       85 GETTABLEKS                       R21 R21 K29 ["getFFlagDevFrameworkUsePluginDesign"]
       87 CALL                             R21 0 1
       88 GETTABLEKS                       R22 R20 K30 ["UI"]
       90 GETTABLEKS                       R23 R20 K31 ["Util"]
       92 GETTABLEKS                       R23 R23 K32 ["LayoutOrderIterator"]
       94 GETTABLEKS                       R24 R20 K33 ["ContextServices"]
       96 GETTABLEKS                       R24 R24 K34 ["Localization"]
       98 GETTABLEKS                       R25 R20 K33 ["ContextServices"]
      100 GETTABLEKS                       R25 R25 K35 ["Design"]
      102 GETIMPORT                        R26 K5 [require]
      104 GETTABLEKS                       R27 R0 K36 ["Src"]
      106 GETTABLEKS                       R27 R27 K37 ["Hooks"]
      108 GETTABLEKS                       R27 R27 K38 ["useToggleState"]
      110 CALL                             R26 1 1
      111 GETIMPORT                        R27 K5 [require]
      113 GETTABLEKS                       R28 R0 K36 ["Src"]
      115 GETTABLEKS                       R28 R28 K31 ["Util"]
      117 GETTABLEKS                       R28 R28 K39 ["getAssetThumbnail"]
      119 CALL                             R27 1 1
      120 GETIMPORT                        R28 K5 [require]
      122 GETTABLEKS                       R29 R0 K36 ["Src"]
      124 GETTABLEKS                       R29 R29 K31 ["Util"]
      126 GETTABLEKS                       R29 R29 K40 ["getBundleThumbnail"]
      128 CALL                             R28 1 1
      129 GETIMPORT                        R29 K5 [require]
      131 GETTABLEKS                       R30 R0 K36 ["Src"]
      133 GETTABLEKS                       R30 R30 K41 ["Types"]
      135 CALL                             R29 1 1
      136 GETIMPORT                        R30 K5 [require]
      138 GETIMPORT                        R31 K1 [script]
      140 GETTABLEKS                       R31 R31 K42 ["Parent"]
      142 GETTABLEKS                       R31 R31 K43 ["ImportErrorsDialog"]
      144 CALL                             R30 1 1
      145 GETIMPORT                        R31 K5 [require]
      147 GETIMPORT                        R32 K1 [script]
      149 GETTABLEKS                       R32 R32 K42 ["Parent"]
      151 GETTABLEKS                       R32 R32 K44 ["ImportItemRow"]
      153 CALL                             R31 1 1
      154 GETIMPORT                        R32 K5 [require]
      156 GETIMPORT                        R33 K1 [script]
      158 GETTABLEKS                       R33 R33 K42 ["Parent"]
      160 GETTABLEKS                       R33 R33 K45 ["ItemIdInputRow"]
      162 CALL                             R32 1 1
      163 GETIMPORT                        R33 K5 [require]
      165 GETTABLEKS                       R34 R0 K36 ["Src"]
      167 GETTABLEKS                       R34 R34 K46 ["Flags"]
      169 GETTABLEKS                       R34 R34 K47 ["getFFlagAvatarPreviewerMarketplaceImportAddButton"]
      171 CALL                             R33 1 1
      172 GETIMPORT                        R34 K5 [require]
      174 GETTABLEKS                       R35 R0 K36 ["Src"]
      176 GETTABLEKS                       R35 R35 K46 ["Flags"]
      178 GETTABLEKS                       R35 R35 K48 ["getFFlagAvatarPreviewerMarketplaceImportFlexibleIds"]
      180 CALL                             R34 1 1
      181 GETIMPORT                        R35 K5 [require]
      183 GETTABLEKS                       R36 R0 K36 ["Src"]
      185 GETTABLEKS                       R36 R36 K46 ["Flags"]
      187 GETTABLEKS                       R36 R36 K49 ["getFFlagAvatarPreviewerMarketplaceImportPriceText"]
      189 CALL                             R35 1 1
      190 GETIMPORT                        R36 K52 [Vector2.new]
      192 LOADN                            R37 400
      193 LOADN                            R38 116
      194 CALL                             R36 2 1
      195 DUPCLOSURE                       R37 K53 [PROTO_0]
      196 DUPCLOSURE                       R38 K54 [PROTO_2]
      197 CAPTURE                          VAL R23
      198 CAPTURE                          VAL R35
      199 CAPTURE                          VAL R2
      200 CAPTURE                          VAL R31
      201 CAPTURE                          VAL R19
      202 CAPTURE                          VAL R14
      203 CAPTURE                          VAL R27
      204 CAPTURE                          VAL R28
      205 CAPTURE                          VAL R17
      206 CAPTURE                          VAL R13
      207 CAPTURE                          VAL R7
      208 CAPTURE                          VAL R8
      209 CAPTURE                          VAL R9
      210 CAPTURE                          VAL R12
      211 CAPTURE                          VAL R10
      212 CAPTURE                          VAL R6
      213 DUPCLOSURE                       R39 K55 [PROTO_8]
      214 CAPTURE                          VAL R25
      215 CAPTURE                          VAL R24
      216 CAPTURE                          VAL R23
      217 CAPTURE                          VAL R2
      218 CAPTURE                          VAL R1
      219 CAPTURE                          VAL R36
      220 CAPTURE                          VAL R26
      221 CAPTURE                          VAL R22
      222 CAPTURE                          VAL R21
      223 CAPTURE                          VAL R19
      224 CAPTURE                          VAL R17
      225 CAPTURE                          VAL R33
      226 CAPTURE                          VAL R18
      227 CAPTURE                          VAL R10
      228 CAPTURE                          VAL R34
      229 CAPTURE                          VAL R37
      230 CAPTURE                          VAL R32
      231 CAPTURE                          VAL R16
      232 CAPTURE                          VAL R4
      233 CAPTURE                          VAL R5
      234 CAPTURE                          VAL R6
      235 CAPTURE                          VAL R15
      236 CAPTURE                          VAL R11
      237 CAPTURE                          VAL R38
      238 CAPTURE                          VAL R12
      239 CAPTURE                          VAL R30
      240 RETURN                           R39 1
