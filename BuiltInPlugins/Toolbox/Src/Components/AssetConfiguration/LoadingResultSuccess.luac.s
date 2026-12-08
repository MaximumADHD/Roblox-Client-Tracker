PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["creatorStoreConfigurationUrl"]
        4 NAMECALL                         R0 R0 K1 ["OpenBrowserWindow"]
        6 CALL                             R0 2 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["url"]
        4 NAMECALL                         R0 R0 K1 ["OpenBrowserWindow"]
        6 CALL                             R0 2 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["Localization"]
        2 GETTABLEKS                       R2 R0 K1 ["Stylizer"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["new"]
        7 CALL                             R3 0 1
        8 LOADK                            R6 K3 ["AssetUploadResult"]
        9 LOADK                            R7 K4 ["SubmissionSucceeded"]
       10 NAMECALL                         R4 R1 K5 ["getText"]
       12 CALL                             R4 3 1
       13 GETTABLEKS                       R6 R0 K7 ["resultYPos"]
       15 ORK                              R5 R6 K6 [279]
       16 GETUPVAL                         R6 1
       17 GETTABLEKS                       R6 R6 K8 ["createElement"]
       19 GETUPVAL                         R7 2
       20 GETTABLEKS                       R7 R7 K9 ["View"]
       22 DUPTABLE                         R8 K14 [{["tag"] = "col align-x-center align-y-top gap-small", ["Position"], ["Size"]}]
       23 GETIMPORT                        R9 K17 [UDim2.fromOffset]
       25 LOADN                            R10 0
       26 MOVE                             R11 R5
       27 CALL                             R9 2 1
       28 SETTABLEKS                       R9 R8 K12 ["Position"]
       30 GETIMPORT                        R9 K18 [UDim2.new]
       32 LOADN                            R10 1
       33 LOADN                            R11 0
       34 LOADN                            R12 1
       35 MINUS                            R13 R5
       36 CALL                             R9 4 1
       37 SETTABLEKS                       R9 R8 K13 ["Size"]
       39 DUPTABLE                         R9 K21 [{"Title", "Rows"}]
       40 GETUPVAL                         R10 1
       41 GETTABLEKS                       R10 R10 K8 ["createElement"]
       43 GETUPVAL                         R11 2
       44 GETTABLEKS                       R11 R11 K22 ["Text"]
       46 DUPTABLE                         R12 K26 [{["tag"] = "auto-xy text-title-medium text-align-x-center", ["Text"], ["textStyle"], ["LayoutOrder"]}]
       47 SETTABLEKS                       R4 R12 K22 ["Text"]
       49 DUPTABLE                         R13 K28 [{"Color3"}]
       50 GETTABLEKS                       R14 R2 K29 ["uploadResult"]
       52 GETTABLEKS                       R14 R14 K30 ["greenText"]
       54 SETTABLEKS                       R14 R13 K27 ["Color3"]
       56 SETTABLEKS                       R13 R12 K24 ["textStyle"]
       58 NAMECALL                         R13 R3 K31 ["getNextOrder"]
       60 CALL                             R13 1 1
       61 SETTABLEKS                       R13 R12 K25 ["LayoutOrder"]
       63 CALL                             R10 2 1
       64 SETTABLEKS                       R10 R9 K19 ["Title"]
       66 GETUPVAL                         R10 1
       67 GETTABLEKS                       R10 R10 K8 ["createElement"]
       69 GETUPVAL                         R11 2
       70 GETTABLEKS                       R11 R11 K9 ["View"]
       72 DUPTABLE                         R12 K34 [{["tag"] = "col align-x-center gap-small", ["Size"], ["AutomaticSize"], ["LayoutOrder"]}]
       73 GETIMPORT                        R13 K36 [UDim2.fromScale]
       75 LOADN                            R14 1
       76 LOADN                            R15 0
       77 CALL                             R13 2 1
       78 SETTABLEKS                       R13 R12 K13 ["Size"]
       80 GETIMPORT                        R13 K39 [Enum.AutomaticSize.Y]
       82 SETTABLEKS                       R13 R12 K33 ["AutomaticSize"]
       84 NAMECALL                         R13 R3 K31 ["getNextOrder"]
       86 CALL                             R13 1 1
       87 SETTABLEKS                       R13 R12 K25 ["LayoutOrder"]
       89 DUPTABLE                         R13 K46 [{"ModerationMessage", "CreatorStoreConfigurationText", "CreatorStoreConfigurationLink", "ToolboxText", "ToolboxLink", "CreatorDashboardMsg"}]
       90 GETTABLEKS                       R15 R0 K47 ["showModeration"]
       92 JUMPIFNOT                        R15 ; [+39]
       93 GETUPVAL                         R14 1
       94 GETTABLEKS                       R14 R14 K8 ["createElement"]
       96 GETUPVAL                         R15 2
       97 GETTABLEKS                       R15 R15 K22 ["Text"]
       99 DUPTABLE                         R16 K49 [{["tag"], ["Size"], ["Text"], ["LayoutOrder"] = 0}]
      100 GETTABLEKS                       R18 R0 K50 ["moderationMessageOverride"]
      102 JUMPIFNOT                        R18 ; [+2]
      103 LOADK                            R17 K51 ["auto-y text-wrap text-body-large text-align-x-center"]
      104 JUMP                             ; [+1]
      105 LOADK                            R17 K52 ["auto-y text-body-medium text-align-x-center"]
      106 SETTABLEKS                       R17 R16 K10 ["tag"]
      108 GETTABLEKS                       R18 R0 K50 ["moderationMessageOverride"]
      110 JUMPIFNOT                        R18 ; [+6]
      111 GETIMPORT                        R17 K17 [UDim2.fromOffset]
      113 LOADN                            R18 400
      114 LOADN                            R19 0
      115 CALL                             R17 2 1
      116 JUMP                             ; [+1]
      117 LOADNIL                          R17
      118 SETTABLEKS                       R17 R16 K13 ["Size"]
      120 GETTABLEKS                       R17 R0 K50 ["moderationMessageOverride"]
      122 JUMPIF                           R17 ; [+5]
      123 LOADK                            R19 K3 ["AssetUploadResult"]
      124 LOADK                            R20 K53 ["AddedToModerationQueueMessage"]
      125 NAMECALL                         R17 R1 K5 ["getText"]
      127 CALL                             R17 3 1
      128 SETTABLEKS                       R17 R16 K22 ["Text"]
      130 CALL                             R14 2 1
      131 JUMPIF                           R14 ; [+1]
      132 LOADNIL                          R14
      133 SETTABLEKS                       R14 R13 K40 ["ModerationMessage"]
      135 GETTABLEKS                       R15 R0 K54 ["showCreatorStoreConfigurationLink"]
      137 JUMPIFNOT                        R15 ; [+16]
      138 GETUPVAL                         R14 1
      139 GETTABLEKS                       R14 R14 K8 ["createElement"]
      141 GETUPVAL                         R15 2
      142 GETTABLEKS                       R15 R15 K22 ["Text"]
      144 DUPTABLE                         R16 K56 [{["tag"] = "auto-y text-body-medium text-align-x-center", ["Text"], ["LayoutOrder"] = 1}]
      145 LOADK                            R19 K3 ["AssetUploadResult"]
      146 LOADK                            R20 K57 ["CreatorStoreConfigurationMessage"]
      147 NAMECALL                         R17 R1 K5 ["getText"]
      149 CALL                             R17 3 1
      150 SETTABLEKS                       R17 R16 K22 ["Text"]
      152 CALL                             R14 2 1
      153 JUMPIF                           R14 ; [+1]
      154 LOADNIL                          R14
      155 SETTABLEKS                       R14 R13 K41 ["CreatorStoreConfigurationText"]
      157 GETTABLEKS                       R15 R0 K54 ["showCreatorStoreConfigurationLink"]
      159 JUMPIFNOT                        R15 ; [+32]
      160 GETUPVAL                         R14 1
      161 GETTABLEKS                       R14 R14 K8 ["createElement"]
      163 GETUPVAL                         R15 2
      164 GETTABLEKS                       R15 R15 K58 ["Button"]
      166 DUPTABLE                         R16 K64 [{["text"], ["variant"], ["onActivated"], ["size"], ["LayoutOrder"] = 2}]
      167 GETTABLEKS                       R17 R0 K65 ["creatorStoreConfigurationUrl"]
      169 SETTABLEKS                       R17 R16 K59 ["text"]
      171 GETUPVAL                         R17 3
      172 GETTABLEKS                       R17 R17 K66 ["ButtonVariant"]
      174 GETTABLEKS                       R17 R17 K67 ["Link"]
      176 SETTABLEKS                       R17 R16 K60 ["variant"]
      178 NEWCLOSURE                       R17 P0
      179 CAPTURE                          UPVAL U4
      180 CAPTURE                          VAL R0
      181 SETTABLEKS                       R17 R16 K61 ["onActivated"]
      183 GETUPVAL                         R17 3
      184 GETTABLEKS                       R17 R17 K68 ["InputSize"]
      186 GETTABLEKS                       R17 R17 K69 ["Small"]
      188 SETTABLEKS                       R17 R16 K62 ["size"]
      190 CALL                             R14 2 1
      191 JUMPIF                           R14 ; [+1]
      192 LOADNIL                          R14
      193 SETTABLEKS                       R14 R13 K42 ["CreatorStoreConfigurationLink"]
      195 GETTABLEKS                       R15 R0 K70 ["displayCreatorDashboardMessage"]
      197 JUMPIF                           R15 ; [+16]
      198 GETUPVAL                         R14 1
      199 GETTABLEKS                       R14 R14 K8 ["createElement"]
      201 GETUPVAL                         R15 2
      202 GETTABLEKS                       R15 R15 K22 ["Text"]
      204 DUPTABLE                         R16 K72 [{["tag"] = "auto-y text-body-medium text-align-x-center", ["Text"], ["LayoutOrder"] = 3}]
      205 LOADK                            R19 K3 ["AssetUploadResult"]
      206 LOADK                            R20 K73 ["WebsiteUrlNoticeMessage"]
      207 NAMECALL                         R17 R1 K5 ["getText"]
      209 CALL                             R17 3 1
      210 SETTABLEKS                       R17 R16 K22 ["Text"]
      212 CALL                             R14 2 1
      213 JUMPIF                           R14 ; [+1]
      214 LOADNIL                          R14
      215 SETTABLEKS                       R14 R13 K43 ["ToolboxText"]
      217 GETTABLEKS                       R15 R0 K70 ["displayCreatorDashboardMessage"]
      219 JUMPIF                           R15 ; [+32]
      220 GETUPVAL                         R14 1
      221 GETTABLEKS                       R14 R14 K8 ["createElement"]
      223 GETUPVAL                         R15 2
      224 GETTABLEKS                       R15 R15 K58 ["Button"]
      226 DUPTABLE                         R16 K75 [{["text"], ["variant"], ["onActivated"], ["size"], ["LayoutOrder"] = 4}]
      227 GETTABLEKS                       R17 R0 K76 ["url"]
      229 SETTABLEKS                       R17 R16 K59 ["text"]
      231 GETUPVAL                         R17 3
      232 GETTABLEKS                       R17 R17 K66 ["ButtonVariant"]
      234 GETTABLEKS                       R17 R17 K67 ["Link"]
      236 SETTABLEKS                       R17 R16 K60 ["variant"]
      238 NEWCLOSURE                       R17 P1
      239 CAPTURE                          UPVAL U4
      240 CAPTURE                          VAL R0
      241 SETTABLEKS                       R17 R16 K61 ["onActivated"]
      243 GETUPVAL                         R17 3
      244 GETTABLEKS                       R17 R17 K68 ["InputSize"]
      246 GETTABLEKS                       R17 R17 K69 ["Small"]
      248 SETTABLEKS                       R17 R16 K62 ["size"]
      250 CALL                             R14 2 1
      251 JUMPIF                           R14 ; [+1]
      252 LOADNIL                          R14
      253 SETTABLEKS                       R14 R13 K44 ["ToolboxLink"]
      255 GETTABLEKS                       R15 R0 K70 ["displayCreatorDashboardMessage"]
      257 JUMPIFNOT                        R15 ; [+61]
      258 GETUPVAL                         R14 1
      259 GETTABLEKS                       R14 R14 K8 ["createElement"]
      261 GETUPVAL                         R15 5
      262 DUPTABLE                         R16 K86 [{["OnLinkClicked"], ["Text"], ["LinkText"], ["LinkPlaceholder"], ["AutomaticSize"], ["TextXAlignment"], ["HorizontalAlignment"], ["MaxWidth"] = 400, ["TextProps"], ["LayoutOrder"] = 5}]
      263 GETTABLEKS                       R17 R0 K87 ["onDashboardLinkClicked"]
      265 SETTABLEKS                       R17 R16 K77 ["OnLinkClicked"]
      267 LOADK                            R19 K3 ["AssetUploadResult"]
      268 LOADK                            R20 K88 ["CreatorDashboardMessage"]
      269 DUPTABLE                         R21 K90 [{"creatorDashboardLink"}]
      270 GETUPVAL                         R22 6
      271 GETTABLEKS                       R22 R22 K91 ["CREATOR_DASHBOARD_LINK_PLACEHOLDER"]
      273 SETTABLEKS                       R22 R21 K89 ["creatorDashboardLink"]
      275 NAMECALL                         R17 R1 K5 ["getText"]
      277 CALL                             R17 4 1
      278 SETTABLEKS                       R17 R16 K22 ["Text"]
      280 LOADK                            R19 K92 ["General"]
      281 LOADK                            R20 K93 ["CreatorDashboard"]
      282 NAMECALL                         R17 R1 K5 ["getText"]
      284 CALL                             R17 3 1
      285 SETTABLEKS                       R17 R16 K78 ["LinkText"]
      287 GETUPVAL                         R17 6
      288 GETTABLEKS                       R17 R17 K91 ["CREATOR_DASHBOARD_LINK_PLACEHOLDER"]
      290 SETTABLEKS                       R17 R16 K79 ["LinkPlaceholder"]
      292 GETIMPORT                        R17 K39 [Enum.AutomaticSize.Y]
      294 SETTABLEKS                       R17 R16 K33 ["AutomaticSize"]
      296 GETIMPORT                        R17 K95 [Enum.TextXAlignment.Center]
      298 SETTABLEKS                       R17 R16 K80 ["TextXAlignment"]
      300 GETIMPORT                        R17 K96 [Enum.HorizontalAlignment.Center]
      302 SETTABLEKS                       R17 R16 K81 ["HorizontalAlignment"]
      304 DUPTABLE                         R17 K99 [{"Font", "TextSize"}]
      305 GETUPVAL                         R18 6
      306 GETTABLEKS                       R18 R18 K100 ["FONT"]
      308 SETTABLEKS                       R18 R17 K97 ["Font"]
      310 GETUPVAL                         R18 6
      311 GETTABLEKS                       R18 R18 K101 ["FONT_SIZE_TITLE"]
      313 SETTABLEKS                       R18 R17 K98 ["TextSize"]
      315 SETTABLEKS                       R17 R16 K84 ["TextProps"]
      317 CALL                             R14 2 1
      318 JUMPIF                           R14 ; [+1]
      319 LOADNIL                          R14
      320 SETTABLEKS                       R14 R13 K45 ["CreatorDashboardMsg"]
      322 CALL                             R10 3 1
      323 SETTABLEKS                       R10 R9 K20 ["Rows"]
      325 CALL                             R6 3 -1
      326 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["GuiService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 GETTABLEKS                       R1 R1 K6 ["Parent"]
       11 GETTABLEKS                       R1 R1 K6 ["Parent"]
       13 GETTABLEKS                       R1 R1 K6 ["Parent"]
       15 GETTABLEKS                       R1 R1 K6 ["Parent"]
       17 GETTABLEKS                       R2 R1 K7 ["Packages"]
       19 GETIMPORT                        R3 K9 [require]
       21 GETTABLEKS                       R4 R2 K10 ["React"]
       23 CALL                             R3 1 1
       24 GETIMPORT                        R4 K9 [require]
       26 GETTABLEKS                       R5 R2 K11 ["Foundation"]
       28 CALL                             R4 1 1
       29 GETTABLEKS                       R5 R4 K12 ["Enums"]
       31 GETIMPORT                        R6 K9 [require]
       33 GETTABLEKS                       R7 R2 K13 ["Framework"]
       35 CALL                             R6 1 1
       36 GETTABLEKS                       R7 R6 K14 ["UI"]
       38 GETTABLEKS                       R7 R7 K15 ["TextWithInlineLink"]
       40 GETTABLEKS                       R8 R6 K16 ["Util"]
       42 GETTABLEKS                       R8 R8 K17 ["LayoutOrderIterator"]
       44 GETTABLEKS                       R9 R1 K18 ["Src"]
       46 GETTABLEKS                       R9 R9 K16 ["Util"]
       48 GETIMPORT                        R10 K9 [require]
       50 GETTABLEKS                       R11 R9 K19 ["Constants"]
       52 CALL                             R10 1 1
       53 DUPCLOSURE                       R11 K20 [PROTO_2]
       54 CAPTURE                          VAL R8
       55 CAPTURE                          VAL R3
       56 CAPTURE                          VAL R4
       57 CAPTURE                          VAL R5
       58 CAPTURE                          VAL R0
       59 CAPTURE                          VAL R7
       60 CAPTURE                          VAL R10
       61 RETURN                           R11 1
