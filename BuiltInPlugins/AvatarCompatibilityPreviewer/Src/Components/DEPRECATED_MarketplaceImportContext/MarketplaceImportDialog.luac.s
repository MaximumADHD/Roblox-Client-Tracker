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
       19 GETTABLEKS                       R9 R9 K3 ["createElement"]
       21 GETUPVAL                         R10 2
       22 DUPTABLE                         R11 K7 [{["tag"] = "row gap-small size-full-0 auto-y padding-y-small", ["LayoutOrder"]}]
       23 NAMECALL                         R12 R3 K8 ["getNextOrder"]
       25 CALL                             R12 1 1
       26 SETTABLEKS                       R12 R11 K6 ["LayoutOrder"]
       28 DUPTABLE                         R12 K12 [{"Thumbnail", "ItemContent", "RemoveButton"}]
       29 GETUPVAL                         R13 1
       30 GETTABLEKS                       R13 R13 K3 ["createElement"]
       32 GETUPVAL                         R14 2
       33 DUPTABLE                         R15 K14 [{["tag"] = "col auto-xy padding-y-xsmall", ["LayoutOrder"]}]
       34 NAMECALL                         R16 R3 K8 ["getNextOrder"]
       36 CALL                             R16 1 1
       37 SETTABLEKS                       R16 R15 K6 ["LayoutOrder"]
       39 GETUPVAL                         R16 1
       40 GETTABLEKS                       R16 R16 K3 ["createElement"]
       42 GETUPVAL                         R17 3
       43 DUPTABLE                         R18 K17 [{["Image"], ["tag"] = "size-1000-1000 radius-medium"}]
       44 GETTABLEKS                       R20 R8 K18 ["itemType"]
       46 JUMPIFNOTEQKS                    R20 K19 ["Asset"] ; [+6]
       48 GETUPVAL                         R19 4
       49 GETTABLEKS                       R20 R8 K20 ["itemId"]
       51 CALL                             R19 1 1
       52 JUMP                             ; [+4]
       53 GETUPVAL                         R19 5
       54 GETTABLEKS                       R20 R8 K20 ["itemId"]
       56 CALL                             R19 1 1
       57 SETTABLEKS                       R19 R18 K15 ["Image"]
       59 CALL                             R16 2 -1
       60 CALL                             R13 -1 1
       61 SETTABLEKS                       R13 R12 K9 ["Thumbnail"]
       63 GETUPVAL                         R13 1
       64 GETTABLEKS                       R13 R13 K3 ["createElement"]
       66 GETUPVAL                         R14 2
       67 DUPTABLE                         R15 K22 [{["tag"] = "col align-x-left grow", ["LayoutOrder"]}]
       68 NAMECALL                         R16 R3 K8 ["getNextOrder"]
       70 CALL                             R16 1 1
       71 SETTABLEKS                       R16 R15 K6 ["LayoutOrder"]
       73 DUPTABLE                         R16 K26 [{"ItemName", "CreatorNameView", "ItemId"}]
       74 GETUPVAL                         R17 1
       75 GETTABLEKS                       R17 R17 K3 ["createElement"]
       77 GETUPVAL                         R18 6
       78 DUPTABLE                         R19 K29 [{["Text"], ["tag"] = "auto-xy text-title-small content-system-contrast", ["LayoutOrder"]}]
       79 GETTABLEKS                       R20 R8 K30 ["name"]
       81 SETTABLEKS                       R20 R19 K27 ["Text"]
       83 NAMECALL                         R20 R3 K8 ["getNextOrder"]
       85 CALL                             R20 1 1
       86 SETTABLEKS                       R20 R19 K6 ["LayoutOrder"]
       88 CALL                             R17 2 1
       89 SETTABLEKS                       R17 R16 K23 ["ItemName"]
       91 GETUPVAL                         R17 1
       92 GETTABLEKS                       R17 R17 K3 ["createElement"]
       94 GETUPVAL                         R18 2
       95 DUPTABLE                         R19 K32 [{["tag"] = "row gap-xxsmall auto-xy", ["LayoutOrder"]}]
       96 NAMECALL                         R20 R3 K8 ["getNextOrder"]
       98 CALL                             R20 1 1
       99 SETTABLEKS                       R20 R19 K6 ["LayoutOrder"]
      101 DUPTABLE                         R20 K35 [{"CreatorName", "VerificationBadge"}]
      102 GETUPVAL                         R21 1
      103 GETTABLEKS                       R21 R21 K3 ["createElement"]
      105 GETUPVAL                         R22 6
      106 DUPTABLE                         R23 K37 [{["Text"], ["tag"] = "auto-xy text-body-small content-system-contrast"}]
      107 GETTABLEKS                       R24 R8 K38 ["creatorName"]
      109 SETTABLEKS                       R24 R23 K27 ["Text"]
      111 CALL                             R21 2 1
      112 SETTABLEKS                       R21 R20 K33 ["CreatorName"]
      114 GETTABLEKS                       R22 R8 K39 ["hasVerifiedBadge"]
      116 JUMPIFNOT                        R22 ; [+22]
      117 GETUPVAL                         R21 1
      118 GETTABLEKS                       R21 R21 K3 ["createElement"]
      120 GETUPVAL                         R22 7
      121 DUPTABLE                         R23 K42 [{"name", "size", "variant"}]
      122 GETUPVAL                         R24 8
      123 GETTABLEKS                       R24 R24 K43 ["VerifiedMono"]
      125 SETTABLEKS                       R24 R23 K30 ["name"]
      127 GETUPVAL                         R24 9
      128 GETTABLEKS                       R24 R24 K44 ["XSmall"]
      130 SETTABLEKS                       R24 R23 K40 ["size"]
      132 GETUPVAL                         R24 10
      133 GETTABLEKS                       R24 R24 K45 ["Filled"]
      135 SETTABLEKS                       R24 R23 K41 ["variant"]
      137 CALL                             R21 2 1
      138 JUMP                             ; [+1]
      139 LOADNIL                          R21
      140 SETTABLEKS                       R21 R20 K34 ["VerificationBadge"]
      142 CALL                             R17 3 1
      143 SETTABLEKS                       R17 R16 K24 ["CreatorNameView"]
      145 GETUPVAL                         R17 1
      146 GETTABLEKS                       R17 R17 K3 ["createElement"]
      148 GETUPVAL                         R18 6
      149 DUPTABLE                         R19 K46 [{["Text"], ["tag"] = "auto-xy text-body-small content-system-contrast", ["LayoutOrder"]}]
      150 GETTABLEKS                       R20 R8 K20 ["itemId"]
      152 SETTABLEKS                       R20 R19 K27 ["Text"]
      154 NAMECALL                         R20 R3 K8 ["getNextOrder"]
      156 CALL                             R20 1 1
      157 SETTABLEKS                       R20 R19 K6 ["LayoutOrder"]
      159 CALL                             R17 2 1
      160 SETTABLEKS                       R17 R16 K25 ["ItemId"]
      162 CALL                             R13 3 1
      163 SETTABLEKS                       R13 R12 K10 ["ItemContent"]
      165 GETUPVAL                         R13 1
      166 GETTABLEKS                       R13 R13 K3 ["createElement"]
      168 GETUPVAL                         R14 2
      169 DUPTABLE                         R15 K48 [{["tag"] = "col self-center auto-xy", ["LayoutOrder"]}]
      170 NAMECALL                         R16 R3 K8 ["getNextOrder"]
      172 CALL                             R16 1 1
      173 SETTABLEKS                       R16 R15 K6 ["LayoutOrder"]
      175 GETUPVAL                         R16 1
      176 GETTABLEKS                       R16 R16 K3 ["createElement"]
      178 GETUPVAL                         R17 11
      179 DUPTABLE                         R18 K53 [{["size"], ["icon"], ["isCircular"] = True, ["variant"], ["onActivated"]}]
      180 GETUPVAL                         R19 12
      181 GETTABLEKS                       R19 R19 K54 ["Small"]
      183 SETTABLEKS                       R19 R18 K40 ["size"]
      185 GETUPVAL                         R19 8
      186 GETTABLEKS                       R19 R19 K55 ["CircleMinus"]
      188 SETTABLEKS                       R19 R18 K49 ["icon"]
      190 GETUPVAL                         R19 13
      191 GETTABLEKS                       R19 R19 K56 ["Utility"]
      193 SETTABLEKS                       R19 R18 K41 ["variant"]
      195 NEWCLOSURE                       R19 P0
      196 CAPTURE                          VAL R1
      197 CAPTURE                          VAL R8
      198 SETTABLEKS                       R19 R18 K52 ["onActivated"]
      200 CALL                             R16 2 -1
      201 CALL                             R13 -1 1
      202 SETTABLEKS                       R13 R12 K11 ["RemoveButton"]
      204 CALL                             R9 3 1
      205 SETTABLE                         R9 R2 R7
      206 FORGLOOP                         R4 2 ; [-189]
      208 RETURN                           R2 1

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
        3 JUMPIF                           R0 ; [+10]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["onTextEntered"]
        7 GETUPVAL                         R1 1
        8 GETUPVAL                         R2 2
        9 CALL                             R1 1 -1
       10 CALL                             R0 -1 0
       11 GETUPVAL                         R0 3
       12 LOADK                            R1 K2 [""]
       13 CALL                             R0 1 0
       14 RETURN                           R0 0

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
      143 DUPTABLE                         R26 K50 [{"ItemIdInput", "PressEnterCaption"}]
      144 GETUPVAL                         R27 3
      145 GETTABLEKS                       R27 R27 K10 ["createElement"]
      147 GETUPVAL                         R28 11
      148 DUPTABLE                         R29 K60 [{["text"], ["textBoxRef"], ["placeholder"], ["label"] = "", ["onChanged"], ["size"], ["width"], ["LayoutOrder"] = 1, ["onReturnPressed"]}]
      149 SETTABLEKS                       R8 R29 K51 ["text"]
      151 SETTABLEKS                       R13 R29 K52 ["textBoxRef"]
      153 LOADK                            R32 K43 ["MarketplaceImport"]
      154 LOADK                            R33 K61 ["ItemIdInputPlaceholder"]
      155 NAMECALL                         R30 R2 K45 ["getText"]
      157 CALL                             R30 3 1
      158 SETTABLEKS                       R30 R29 K53 ["placeholder"]
      160 NEWCLOSURE                       R30 P3
      161 CAPTURE                          VAL R0
      162 CAPTURE                          VAL R9
      163 SETTABLEKS                       R30 R29 K55 ["onChanged"]
      165 GETUPVAL                         R30 12
      166 GETTABLEKS                       R30 R30 K62 ["XSmall"]
      168 SETTABLEKS                       R30 R29 K56 ["size"]
      170 GETIMPORT                        R30 K64 [UDim.new]
      172 LOADN                            R31 1
      173 LOADN                            R32 0
      174 CALL                             R30 2 1
      175 SETTABLEKS                       R30 R29 K57 ["width"]
      177 NEWCLOSURE                       R30 P4
      178 CAPTURE                          VAL R0
      179 CAPTURE                          UPVAL U13
      180 CAPTURE                          VAL R8
      181 CAPTURE                          VAL R9
      182 SETTABLEKS                       R30 R29 K59 ["onReturnPressed"]
      184 CALL                             R27 2 1
      185 SETTABLEKS                       R27 R26 K48 ["ItemIdInput"]
      187 GETUPVAL                         R27 3
      188 GETTABLEKS                       R27 R27 K10 ["createElement"]
      190 GETUPVAL                         R28 10
      191 DUPTABLE                         R29 K67 [{["Text"], ["tag"] = "auto-xy padding-top-xsmall text-caption-small content-default", ["LayoutOrder"] = 2}]
      192 LOADK                            R32 K43 ["MarketplaceImport"]
      193 LOADK                            R33 K68 ["PressEnterToLoadAssetIDs"]
      194 NAMECALL                         R30 R2 K45 ["getText"]
      196 CALL                             R30 3 1
      197 SETTABLEKS                       R30 R29 K40 ["Text"]
      199 CALL                             R27 2 1
      200 SETTABLEKS                       R27 R26 K49 ["PressEnterCaption"]
      202 CALL                             R23 3 1
      203 SETTABLEKS                       R23 R22 K34 ["ItemIdInputGroup"]
      205 LENGTH                           R24 R4
      206 JUMPIFNOTEQKN                    R24 K9 [0] ; [+3]
      208 LOADNIL                          R23
      209 JUMP                             ; [+91]
      210 GETUPVAL                         R23 3
      211 GETTABLEKS                       R23 R23 K10 ["createElement"]
      213 GETUPVAL                         R24 9
      214 DUPTABLE                         R25 K70 [{["tag"] = "size-full-0 auto-y stroke-system-alert radius-small", ["LayoutOrder"]}]
      215 NAMECALL                         R26 R3 K32 ["getNextOrder"]
      217 CALL                             R26 1 1
      218 SETTABLEKS                       R26 R25 K30 ["LayoutOrder"]
      220 DUPTABLE                         R26 K72 [{"ErrorBannerContent"}]
      221 LENGTH                           R28 R4
      222 JUMPIFNOTEQKN                    R28 K58 [1] ; [+21]
      224 GETUPVAL                         R27 3
      225 GETTABLEKS                       R27 R27 K10 ["createElement"]
      227 GETUPVAL                         R28 14
      228 DUPTABLE                         R29 K76 [{"variant", "severity", "title"}]
      229 GETUPVAL                         R30 15
      230 GETTABLEKS                       R30 R30 K77 ["Standard"]
      232 SETTABLEKS                       R30 R29 K73 ["variant"]
      234 GETUPVAL                         R30 16
      235 GETTABLEKS                       R30 R30 K78 ["Error"]
      237 SETTABLEKS                       R30 R29 K74 ["severity"]
      239 GETTABLEN                        R30 R4 1
      240 SETTABLEKS                       R30 R29 K75 ["title"]
      242 CALL                             R27 2 1
      243 JUMP                             ; [+54]
      244 GETUPVAL                         R27 3
      245 GETTABLEKS                       R27 R27 K10 ["createElement"]
      247 GETUPVAL                         R28 14
      248 DUPTABLE                         R29 K80 [{"variant", "severity", "title", "actions"}]
      249 GETUPVAL                         R30 15
      250 GETTABLEKS                       R30 R30 K77 ["Standard"]
      252 SETTABLEKS                       R30 R29 K73 ["variant"]
      254 GETUPVAL                         R30 16
      255 GETTABLEKS                       R30 R30 K78 ["Error"]
      257 SETTABLEKS                       R30 R29 K74 ["severity"]
      259 LOADK                            R32 K43 ["MarketplaceImport"]
      260 LOADK                            R33 K81 ["ErrorBannerText"]
      261 DUPTABLE                         R34 K83 [{"numErrors"}]
      262 LENGTH                           R36 R4
      263 FASTCALL1                        TOSTRING R36 ; [+2]
      264 GETIMPORT                        R35 K85 [tostring]
      266 CALL                             R35 1 1
      267 SETTABLEKS                       R35 R34 K82 ["numErrors"]
      269 NAMECALL                         R30 R2 K45 ["getText"]
      271 CALL                             R30 4 1
      272 SETTABLEKS                       R30 R29 K75 ["title"]
      274 NEWTABLE                         R30 0 1
      276 DUPTABLE                         R31 K87 [{"text", "variant", "onActivated"}]
      277 LOADK                            R34 K43 ["MarketplaceImport"]
      278 LOADK                            R35 K88 ["SeeDetailsActionLabel"]
      279 NAMECALL                         R32 R2 K45 ["getText"]
      281 CALL                             R32 3 1
      282 SETTABLEKS                       R32 R31 K51 ["text"]
      284 GETUPVAL                         R32 17
      285 GETTABLEKS                       R32 R32 K77 ["Standard"]
      287 SETTABLEKS                       R32 R31 K73 ["variant"]
      289 GETTABLEKS                       R32 R12 K89 ["enable"]
      291 SETTABLEKS                       R32 R31 K86 ["onActivated"]
      293 SETLIST                          R30 R31 1 [1]
      295 SETTABLEKS                       R30 R29 K79 ["actions"]
      297 CALL                             R27 2 1
      298 SETTABLEKS                       R27 R26 K71 ["ErrorBannerContent"]
      300 CALL                             R23 3 1
      301 SETTABLEKS                       R23 R22 K35 ["ErrorBanner"]
      303 JUMPIFEQKNIL                     R5 ; [+7]
      305 GETIMPORT                        R24 K91 [next]
      307 MOVE                             R25 R5
      308 CALL                             R24 1 1
      309 JUMPIFNOTEQKNIL                  R24 ; [+3]
      311 LOADNIL                          R23
      312 JUMP                             ; [+64]
      313 GETUPVAL                         R23 3
      314 GETTABLEKS                       R23 R23 K10 ["createElement"]
      316 GETUPVAL                         R24 18
      317 DUPTABLE                         R25 K96 [{["tag"] = "grow size-full", ["scroll"], ["sizeConstraint"], ["layout"], ["LayoutOrder"]}]
      318 DUPTABLE                         R26 K102 [{"ScrollingDirection", "AutomaticCanvasSize", "CanvasSize", "scrollBarVisibility", "VerticalScrollBarInset"}]
      319 GETIMPORT                        R27 K105 [Enum.ScrollingDirection.Y]
      321 SETTABLEKS                       R27 R26 K97 ["ScrollingDirection"]
      323 GETIMPORT                        R27 K107 [Enum.AutomaticSize.Y]
      325 SETTABLEKS                       R27 R26 K98 ["AutomaticCanvasSize"]
      327 GETIMPORT                        R27 K110 [UDim2.fromScale]
      329 LOADN                            R28 0
      330 LOADN                            R29 1
      331 CALL                             R27 2 1
      332 SETTABLEKS                       R27 R26 K99 ["CanvasSize"]
      334 GETUPVAL                         R27 19
      335 GETTABLEKS                       R27 R27 K111 ["Auto"]
      337 SETTABLEKS                       R27 R26 K100 ["scrollBarVisibility"]
      339 GETIMPORT                        R27 K114 [Enum.ScrollBarInset.Always]
      341 SETTABLEKS                       R27 R26 K101 ["VerticalScrollBarInset"]
      343 SETTABLEKS                       R26 R25 K93 ["scroll"]
      345 DUPTABLE                         R26 K116 [{"MaxSize"}]
      346 GETIMPORT                        R27 K118 [Vector2.new]
      348 LOADK                            R28 K119 [Infinity]
      349 MOVE                             R29 R7
      350 CALL                             R27 2 1
      351 SETTABLEKS                       R27 R26 K115 ["MaxSize"]
      353 SETTABLEKS                       R26 R25 K94 ["sizeConstraint"]
      355 DUPTABLE                         R26 K122 [{"SortOrder", "FillDirection"}]
      356 GETIMPORT                        R27 K123 [Enum.SortOrder.LayoutOrder]
      358 SETTABLEKS                       R27 R26 K120 ["SortOrder"]
      360 GETIMPORT                        R27 K125 [Enum.FillDirection.Vertical]
      362 SETTABLEKS                       R27 R26 K121 ["FillDirection"]
      364 SETTABLEKS                       R26 R25 K95 ["layout"]
      366 NAMECALL                         R26 R3 K32 ["getNextOrder"]
      368 CALL                             R26 1 1
      369 SETTABLEKS                       R26 R25 K30 ["LayoutOrder"]
      371 GETUPVAL                         R26 20
      372 MOVE                             R27 R5
      373 GETTABLEKS                       R28 R0 K126 ["onRemoveItem"]
      375 CALL                             R26 2 1
      376 CALL                             R23 3 1
      377 SETTABLEKS                       R23 R22 K36 ["ItemRows"]
      379 GETUPVAL                         R23 3
      380 GETTABLEKS                       R23 R23 K10 ["createElement"]
      382 GETUPVAL                         R24 9
      383 DUPTABLE                         R25 K128 [{["tag"] = "row align-x-right gap-small size-full-0 auto-y", ["LayoutOrder"]}]
      384 NAMECALL                         R26 R3 K32 ["getNextOrder"]
      386 CALL                             R26 1 1
      387 SETTABLEKS                       R26 R25 K30 ["LayoutOrder"]
      389 DUPTABLE                         R26 K131 [{"AddItemsButton", "CancelButton"}]
      390 GETUPVAL                         R27 3
      391 GETTABLEKS                       R27 R27 K10 ["createElement"]
      393 GETUPVAL                         R28 21
      394 DUPTABLE                         R29 K133 [{"text", "variant", "onActivated", "isDisabled", "width", "size", "LayoutOrder"}]
      395 LOADK                            R32 K43 ["MarketplaceImport"]
      396 LOADK                            R33 K134 ["AddButtonLabel"]
      397 NAMECALL                         R30 R2 K45 ["getText"]
      399 CALL                             R30 3 1
      400 SETTABLEKS                       R30 R29 K51 ["text"]
      402 GETUPVAL                         R30 17
      403 GETTABLEKS                       R30 R30 K135 ["Emphasis"]
      405 SETTABLEKS                       R30 R29 K73 ["variant"]
      407 GETTABLEKS                       R30 R0 K136 ["onAddItems"]
      409 SETTABLEKS                       R30 R29 K86 ["onActivated"]
      411 SETTABLEKS                       R14 R29 K132 ["isDisabled"]
      413 GETIMPORT                        R30 K64 [UDim.new]
      415 LOADK                            R31 K137 [0.25]
      416 LOADN                            R32 0
      417 CALL                             R30 2 1
      418 SETTABLEKS                       R30 R29 K57 ["width"]
      420 GETUPVAL                         R30 12
      421 GETTABLEKS                       R30 R30 K62 ["XSmall"]
      423 SETTABLEKS                       R30 R29 K56 ["size"]
      425 NAMECALL                         R30 R3 K32 ["getNextOrder"]
      427 CALL                             R30 1 1
      428 SETTABLEKS                       R30 R29 K30 ["LayoutOrder"]
      430 CALL                             R27 2 1
      431 SETTABLEKS                       R27 R26 K129 ["AddItemsButton"]
      433 GETUPVAL                         R27 3
      434 GETTABLEKS                       R27 R27 K10 ["createElement"]
      436 GETUPVAL                         R28 21
      437 DUPTABLE                         R29 K139 [{["text"], ["variant"], ["onActivated"], ["isDisabled"] = False, ["width"], ["size"], ["LayoutOrder"]}]
      438 LOADK                            R32 K43 ["MarketplaceImport"]
      439 LOADK                            R33 K140 ["CancelButtonLabel"]
      440 NAMECALL                         R30 R2 K45 ["getText"]
      442 CALL                             R30 3 1
      443 SETTABLEKS                       R30 R29 K51 ["text"]
      445 GETUPVAL                         R30 17
      446 GETTABLEKS                       R30 R30 K77 ["Standard"]
      448 SETTABLEKS                       R30 R29 K73 ["variant"]
      450 GETTABLEKS                       R30 R0 K21 ["onClose"]
      452 SETTABLEKS                       R30 R29 K86 ["onActivated"]
      454 GETIMPORT                        R30 K64 [UDim.new]
      456 LOADK                            R31 K137 [0.25]
      457 LOADN                            R32 0
      458 CALL                             R30 2 1
      459 SETTABLEKS                       R30 R29 K57 ["width"]
      461 GETUPVAL                         R30 12
      462 GETTABLEKS                       R30 R30 K62 ["XSmall"]
      464 SETTABLEKS                       R30 R29 K56 ["size"]
      466 NAMECALL                         R30 R3 K32 ["getNextOrder"]
      468 CALL                             R30 1 1
      469 SETTABLEKS                       R30 R29 K30 ["LayoutOrder"]
      471 CALL                             R27 2 1
      472 SETTABLEKS                       R27 R26 K130 ["CancelButton"]
      474 CALL                             R23 3 1
      475 SETTABLEKS                       R23 R22 K37 ["Footer"]
      477 GETTABLEKS                       R24 R12 K141 ["enabled"]
      479 JUMPIFNOT                        R24 ; [+13]
      480 GETUPVAL                         R23 3
      481 GETTABLEKS                       R23 R23 K10 ["createElement"]
      483 GETUPVAL                         R24 22
      484 DUPTABLE                         R25 K142 [{"errors", "onClose"}]
      485 SETTABLEKS                       R4 R25 K3 ["errors"]
      487 GETTABLEKS                       R26 R12 K143 ["disable"]
      489 SETTABLEKS                       R26 R25 K21 ["onClose"]
      491 CALL                             R23 2 1
      492 JUMP                             ; [+1]
      493 LOADNIL                          R23
      494 SETTABLEKS                       R23 R22 K38 ["ErrorDialog"]
      496 CALL                             R19 3 1
      497 SETTABLEKS                       R19 R18 K23 ["Content"]
      499 CALL                             R15 3 -1
      500 RETURN                           R15 -1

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
      145 GETIMPORT                        R31 K46 [Vector2.new]
      147 LOADN                            R32 400
      148 LOADN                            R33 116
      149 CALL                             R31 2 1
      150 DUPCLOSURE                       R32 K47 [PROTO_0]
      151 DUPCLOSURE                       R33 K48 [PROTO_2]
      152 CAPTURE                          VAL R23
      153 CAPTURE                          VAL R2
      154 CAPTURE                          VAL R19
      155 CAPTURE                          VAL R14
      156 CAPTURE                          VAL R27
      157 CAPTURE                          VAL R28
      158 CAPTURE                          VAL R17
      159 CAPTURE                          VAL R13
      160 CAPTURE                          VAL R7
      161 CAPTURE                          VAL R8
      162 CAPTURE                          VAL R9
      163 CAPTURE                          VAL R12
      164 CAPTURE                          VAL R10
      165 CAPTURE                          VAL R6
      166 DUPCLOSURE                       R34 K49 [PROTO_8]
      167 CAPTURE                          VAL R25
      168 CAPTURE                          VAL R24
      169 CAPTURE                          VAL R23
      170 CAPTURE                          VAL R2
      171 CAPTURE                          VAL R1
      172 CAPTURE                          VAL R31
      173 CAPTURE                          VAL R26
      174 CAPTURE                          VAL R22
      175 CAPTURE                          VAL R21
      176 CAPTURE                          VAL R19
      177 CAPTURE                          VAL R17
      178 CAPTURE                          VAL R18
      179 CAPTURE                          VAL R10
      180 CAPTURE                          VAL R32
      181 CAPTURE                          VAL R16
      182 CAPTURE                          VAL R4
      183 CAPTURE                          VAL R5
      184 CAPTURE                          VAL R6
      185 CAPTURE                          VAL R15
      186 CAPTURE                          VAL R11
      187 CAPTURE                          VAL R33
      188 CAPTURE                          VAL R12
      189 CAPTURE                          VAL R30
      190 RETURN                           R34 1
