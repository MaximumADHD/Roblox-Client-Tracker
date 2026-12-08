PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["Localization"]
        2 GETTABLEKS                       R2 R0 K1 ["Stylizer"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["createElement"]
        7 GETUPVAL                         R4 1
        8 GETTABLEKS                       R4 R4 K3 ["View"]
       10 DUPTABLE                         R5 K8 [{["tag"] = "col align-x-center align-y-top gap-small", ["Position"], ["Size"]}]
       11 GETIMPORT                        R6 K11 [UDim2.fromOffset]
       13 LOADN                            R7 0
       14 LOADN                            R8 279
       15 CALL                             R6 2 1
       16 SETTABLEKS                       R6 R5 K6 ["Position"]
       18 GETIMPORT                        R6 K13 [UDim2.new]
       20 LOADN                            R7 1
       21 LOADN                            R8 0
       22 LOADN                            R9 1
       23 LOADN                            R10 -279
       24 CALL                             R6 4 1
       25 SETTABLEKS                       R6 R5 K7 ["Size"]
       27 DUPTABLE                         R6 K16 [{"Title", "ReasonWithDashboardLink"}]
       28 GETUPVAL                         R7 0
       29 GETTABLEKS                       R7 R7 K2 ["createElement"]
       31 GETUPVAL                         R8 1
       32 GETTABLEKS                       R8 R8 K17 ["Text"]
       34 DUPTABLE                         R9 K19 [{["tag"] = "auto-xy text-title-large text-align-x-center content-system-alert", ["Text"]}]
       35 LOADK                            R12 K20 ["AssetUploadResult"]
       36 LOADK                            R13 K21 ["SubmissionFailed"]
       37 NAMECALL                         R10 R1 K22 ["getText"]
       39 CALL                             R10 3 1
       40 SETTABLEKS                       R10 R9 K17 ["Text"]
       42 CALL                             R7 2 1
       43 SETTABLEKS                       R7 R6 K14 ["Title"]
       45 GETUPVAL                         R7 0
       46 GETTABLEKS                       R7 R7 K2 ["createElement"]
       48 GETUPVAL                         R8 2
       49 DUPTABLE                         R9 K31 [{["AutomaticSize"], ["HorizontalAlignment"], ["LinkPlaceholder"], ["LinkText"], ["MaxWidth"] = 400, ["OnLinkClicked"], ["Text"], ["TextProps"]}]
       50 GETIMPORT                        R10 K34 [Enum.AutomaticSize.Y]
       52 SETTABLEKS                       R10 R9 K23 ["AutomaticSize"]
       54 GETIMPORT                        R10 K36 [Enum.HorizontalAlignment.Center]
       56 SETTABLEKS                       R10 R9 K24 ["HorizontalAlignment"]
       58 GETUPVAL                         R10 3
       59 GETTABLEKS                       R10 R10 K37 ["CREATOR_DASHBOARD_LINK_PLACEHOLDER"]
       61 SETTABLEKS                       R10 R9 K25 ["LinkPlaceholder"]
       63 LOADK                            R12 K38 ["General"]
       64 LOADK                            R13 K39 ["CreatorDashboard"]
       65 NAMECALL                         R10 R1 K22 ["getText"]
       67 CALL                             R10 3 1
       68 SETTABLEKS                       R10 R9 K26 ["LinkText"]
       70 GETTABLEKS                       R10 R0 K40 ["onDashboardLinkClicked"]
       72 SETTABLEKS                       R10 R9 K29 ["OnLinkClicked"]
       74 GETTABLEKS                       R11 R0 K41 ["networkError"]
       76 JUMPIFNOT                        R11 ; [+5]
       77 GETTABLEKS                       R10 R0 K41 ["networkError"]
       79 GETTABLEKS                       R10 R10 K42 ["responseBody"]
       81 JUMPIF                           R10 ; [+1]
       82 LOADK                            R10 K43 [""]
       83 SETTABLEKS                       R10 R9 K17 ["Text"]
       85 DUPTABLE                         R10 K51 [{["Font"], ["TextColor"], ["TextSelectable"] = True, ["TextSize"], ["TextXAlignment"], ["TextYAlignment"]}]
       86 GETUPVAL                         R11 3
       87 GETTABLEKS                       R11 R11 K52 ["FONT"]
       89 SETTABLEKS                       R11 R10 K44 ["Font"]
       91 GETTABLEKS                       R11 R2 K53 ["uploadResult"]
       93 GETTABLEKS                       R11 R11 K54 ["text"]
       95 SETTABLEKS                       R11 R10 K45 ["TextColor"]
       97 GETUPVAL                         R11 3
       98 GETTABLEKS                       R11 R11 K55 ["FONT_SIZE_MEDIUM"]
      100 SETTABLEKS                       R11 R10 K48 ["TextSize"]
      102 GETIMPORT                        R11 K56 [Enum.TextXAlignment.Center]
      104 SETTABLEKS                       R11 R10 K49 ["TextXAlignment"]
      106 GETIMPORT                        R11 K58 [Enum.TextYAlignment.Top]
      108 SETTABLEKS                       R11 R10 K50 ["TextYAlignment"]
      110 SETTABLEKS                       R10 R9 K30 ["TextProps"]
      112 CALL                             R7 2 1
      113 SETTABLEKS                       R7 R6 K15 ["ReasonWithDashboardLink"]
      115 CALL                             R3 3 -1
      116 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETTABLEKS                       R1 R0 K3 ["Packages"]
       13 GETIMPORT                        R2 K5 [require]
       15 GETTABLEKS                       R3 R1 K6 ["React"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R1 K7 ["Foundation"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R1 K8 ["Framework"]
       27 CALL                             R4 1 1
       28 GETTABLEKS                       R5 R4 K9 ["UI"]
       30 GETTABLEKS                       R5 R5 K10 ["TextWithInlineLink"]
       32 GETTABLEKS                       R6 R0 K11 ["Src"]
       34 GETTABLEKS                       R6 R6 K12 ["Util"]
       36 GETIMPORT                        R7 K5 [require]
       38 GETTABLEKS                       R8 R6 K13 ["Constants"]
       40 CALL                             R7 1 1
       41 DUPCLOSURE                       R8 K14 [PROTO_0]
       42 CAPTURE                          VAL R2
       43 CAPTURE                          VAL R3
       44 CAPTURE                          VAL R5
       45 CAPTURE                          VAL R7
       46 RETURN                           R8 1
