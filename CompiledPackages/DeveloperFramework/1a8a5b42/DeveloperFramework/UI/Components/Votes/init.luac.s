PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Voting"]
        4 LOADN                            R3 0
        5 GETTABLEKS                       R5 R2 K2 ["VoteCount"]
        7 JUMPIFEQKNIL                     R5 ; [+4]
        9 GETTABLEKS                       R4 R2 K2 ["VoteCount"]
       11 JUMP                             ; [+1]
       12 LOADN                            R4 0
       13 GETTABLEKS                       R5 R2 K4 ["UpVotePercent"]
       15 ORK                              R3 R5 K3 [0]
       16 GETTABLEKS                       R5 R0 K0 ["props"]
       18 GETTABLEKS                       R5 R5 K5 ["Stylizer"]
       20 GETUPVAL                         R6 0
       21 GETTABLEKS                       R7 R1 K6 ["Size"]
       23 GETTABLEKS                       R8 R5 K6 ["Size"]
       25 CALL                             R6 2 1
       26 GETUPVAL                         R7 0
       27 GETTABLEKS                       R8 R1 K7 ["Font"]
       29 GETTABLEKS                       R9 R5 K7 ["Font"]
       31 CALL                             R7 2 1
       32 LOADNIL                          R8
       33 GETTABLEKS                       R9 R1 K8 ["VoteCountHeight"]
       35 JUMPIFNOT                        R9 ; [+8]
       36 GETIMPORT                        R9 K11 [UDim2.fromOffset]
       38 LOADN                            R10 0
       39 GETTABLEKS                       R11 R1 K8 ["VoteCountHeight"]
       41 CALL                             R9 2 1
       42 MOVE                             R8 R9
       43 JUMP                             ; [+6]
       44 GETIMPORT                        R9 K13 [UDim2.fromScale]
       46 LOADN                            R10 0
       47 LOADN                            R11 1
       48 CALL                             R9 2 1
       49 MOVE                             R8 R9
       50 LOADNIL                          R9
       51 LOADNIL                          R10
       52 JUMPIFEQKNIL                     R4 ; [+46]
       54 LOADN                            R11 20
       55 JUMPIFNOTLT                      R4 R11 ; [+8]
       57 GETTABLEKS                       R11 R5 K14 ["ThumbUp"]
       59 GETTABLEKS                       R11 R11 K15 ["Colors"]
       61 GETTABLEKS                       R9 R11 K16 ["Gray"]
       63 JUMP                             ; [+35]
       64 LOADN                            R11 70
       65 JUMPIFNOTLE                      R11 R3 ; [+10]
       67 GETTABLEKS                       R11 R5 K14 ["ThumbUp"]
       69 GETTABLEKS                       R11 R11 K15 ["Colors"]
       71 GETTABLEKS                       R9 R11 K17 ["Green"]
       73 GETTABLEKS                       R10 R5 K18 ["GoodRatingColor"]
       75 JUMP                             ; [+23]
       76 LOADN                            R11 70
       77 JUMPIFNOTLT                      R3 R11 ; [+13]
       79 LOADN                            R11 40
       80 JUMPIFNOTLE                      R11 R3 ; [+10]
       82 GETTABLEKS                       R11 R5 K14 ["ThumbUp"]
       84 GETTABLEKS                       R11 R11 K15 ["Colors"]
       86 GETTABLEKS                       R9 R11 K19 ["Yellow"]
       88 GETTABLEKS                       R10 R5 K20 ["OkayRatingColor"]
       90 JUMP                             ; [+8]
       91 GETTABLEKS                       R11 R5 K14 ["ThumbUp"]
       93 GETTABLEKS                       R11 R11 K15 ["Colors"]
       95 GETTABLEKS                       R9 R11 K21 ["Red"]
       97 GETTABLEKS                       R10 R5 K22 ["PoorRatingColor"]
       99 GETUPVAL                         R11 1
      100 GETTABLEKS                       R11 R11 K23 ["createElement"]
      102 LOADK                            R12 K24 ["Frame"]
      103 DUPTABLE                         R13 K30 [{["LayoutOrder"], ["Position"], ["AutomaticSize"], ["Size"], ["BackgroundTransparency"] = 1}]
      104 GETTABLEKS                       R14 R1 K25 ["LayoutOrder"]
      106 SETTABLEKS                       R14 R13 K25 ["LayoutOrder"]
      108 GETTABLEKS                       R14 R1 K26 ["Position"]
      110 SETTABLEKS                       R14 R13 K26 ["Position"]
      112 GETIMPORT                        R14 K33 [Enum.AutomaticSize.XY]
      114 SETTABLEKS                       R14 R13 K27 ["AutomaticSize"]
      116 SETTABLEKS                       R6 R13 K6 ["Size"]
      118 DUPTABLE                         R14 K37 [{"Layout", "Icon", "Text", "VoteCount"}]
      119 GETUPVAL                         R15 1
      120 GETTABLEKS                       R15 R15 K23 ["createElement"]
      122 LOADK                            R16 K38 ["UIListLayout"]
      123 DUPTABLE                         R17 K44 [{"Padding", "FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder"}]
      124 GETTABLEKS                       R19 R1 K39 ["Padding"]
      126 JUMPIFEQKNIL                     R19 ; [+8]
      128 GETIMPORT                        R18 K47 [UDim.new]
      130 LOADN                            R19 0
      131 GETTABLEKS                       R20 R1 K39 ["Padding"]
      133 CALL                             R18 2 1
      134 JUMP                             ; [+5]
      135 GETIMPORT                        R18 K47 [UDim.new]
      137 LOADN                            R19 0
      138 LOADN                            R20 5
      139 CALL                             R18 2 1
      140 SETTABLEKS                       R18 R17 K39 ["Padding"]
      142 GETIMPORT                        R18 K49 [Enum.FillDirection.Horizontal]
      144 SETTABLEKS                       R18 R17 K40 ["FillDirection"]
      146 GETIMPORT                        R18 K51 [Enum.HorizontalAlignment.Left]
      148 SETTABLEKS                       R18 R17 K41 ["HorizontalAlignment"]
      150 GETTABLEKS                       R19 R1 K42 ["VerticalAlignment"]
      152 JUMPIFEQKNIL                     R19 ; [+4]
      154 GETTABLEKS                       R18 R1 K42 ["VerticalAlignment"]
      156 JUMP                             ; [+2]
      157 GETIMPORT                        R18 K53 [Enum.VerticalAlignment.Center]
      159 SETTABLEKS                       R18 R17 K42 ["VerticalAlignment"]
      161 GETIMPORT                        R18 K54 [Enum.SortOrder.LayoutOrder]
      163 SETTABLEKS                       R18 R17 K43 ["SortOrder"]
      165 CALL                             R15 2 1
      166 SETTABLEKS                       R15 R14 K34 ["Layout"]
      168 GETUPVAL                         R15 1
      169 GETTABLEKS                       R15 R15 K23 ["createElement"]
      171 GETUPVAL                         R16 2
      172 DUPTABLE                         R17 K59 [{["ImageColor3"], ["Image"], ["LayoutOrder"] = 10, ["Style"]}]
      173 SETTABLEKS                       R9 R17 K55 ["ImageColor3"]
      175 GETTABLEKS                       R18 R5 K14 ["ThumbUp"]
      177 GETTABLEKS                       R18 R18 K35 ["Icon"]
      179 SETTABLEKS                       R18 R17 K56 ["Image"]
      181 GETTABLEKS                       R18 R5 K35 ["Icon"]
      183 SETTABLEKS                       R18 R17 K58 ["Style"]
      185 CALL                             R15 2 1
      186 SETTABLEKS                       R15 R14 K35 ["Icon"]
      188 GETUPVAL                         R15 1
      189 GETTABLEKS                       R15 R15 K23 ["createElement"]
      191 GETUPVAL                         R16 3
      192 DUPTABLE                         R17 K63 [{["LayoutOrder"] = 20, ["AutomaticSize"], ["Text"], ["TextColor"], ["Style"], ["TextSize"]}]
      193 GETIMPORT                        R18 K33 [Enum.AutomaticSize.XY]
      195 SETTABLEKS                       R18 R17 K27 ["AutomaticSize"]
      197 GETIMPORT                        R18 K66 [string.format]
      199 LOADK                            R19 K67 ["%d%%"]
      200 MOVE                             R20 R3
      201 CALL                             R18 2 1
      202 SETTABLEKS                       R18 R17 K36 ["Text"]
      204 SETTABLEKS                       R10 R17 K61 ["TextColor"]
      206 GETTABLEKS                       R18 R5 K36 ["Text"]
      208 SETTABLEKS                       R18 R17 K58 ["Style"]
      210 GETTABLEKS                       R18 R1 K62 ["TextSize"]
      212 SETTABLEKS                       R18 R17 K62 ["TextSize"]
      214 CALL                             R15 2 1
      215 SETTABLEKS                       R15 R14 K36 ["Text"]
      217 GETTABLEKS                       R16 R1 K68 ["IncludeVoteCount"]
      219 JUMPIFNOT                        R16 ; [+42]
      220 GETUPVAL                         R15 1
      221 GETTABLEKS                       R15 R15 K23 ["createElement"]
      223 GETUPVAL                         R16 3
      224 DUPTABLE                         R17 K72 [{["LayoutOrder"] = 30, ["AutomaticSize"], ["Size"], ["Text"], ["TextTruncate"], ["Style"], ["Font"], ["TextSize"], ["TextXAlignment"]}]
      225 GETIMPORT                        R18 K74 [Enum.AutomaticSize.X]
      227 SETTABLEKS                       R18 R17 K27 ["AutomaticSize"]
      229 SETTABLEKS                       R8 R17 K6 ["Size"]
      231 GETUPVAL                         R18 4
      232 GETTABLEKS                       R18 R18 K75 ["getFormattedVoteNumberAndText"]
      234 MOVE                             R19 R4
      235 GETTABLEKS                       R20 R1 K76 ["Localization"]
      237 LOADB                            R21 1
      238 LOADB                            R22 0
      239 CALL                             R18 4 1
      240 SETTABLEKS                       R18 R17 K36 ["Text"]
      242 GETIMPORT                        R18 K78 [Enum.TextTruncate.AtEnd]
      244 SETTABLEKS                       R18 R17 K70 ["TextTruncate"]
      246 GETTABLEKS                       R18 R5 K2 ["VoteCount"]
      248 SETTABLEKS                       R18 R17 K58 ["Style"]
      250 SETTABLEKS                       R7 R17 K7 ["Font"]
      252 GETTABLEKS                       R18 R1 K62 ["TextSize"]
      254 SETTABLEKS                       R18 R17 K62 ["TextSize"]
      256 GETIMPORT                        R18 K79 [Enum.TextXAlignment.Left]
      258 SETTABLEKS                       R18 R17 K71 ["TextXAlignment"]
      260 CALL                             R15 2 1
      261 JUMP                             ; [+1]
      262 LOADNIL                          R15
      263 SETTABLEKS                       R15 R14 K2 ["VoteCount"]
      265 CALL                             R11 3 -1
      266 RETURN                           R11 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["UI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETIMPORT                        R1 K6 [require]
       11 GETTABLEKS                       R2 R0 K4 ["Parent"]
       13 GETTABLEKS                       R2 R2 K7 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K6 [require]
       18 GETTABLEKS                       R3 R0 K2 ["UI"]
       20 GETTABLEKS                       R3 R3 K8 ["ContextServices"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K9 ["withContext"]
       25 GETIMPORT                        R4 K6 [require]
       27 GETTABLEKS                       R5 R0 K10 ["Util"]
       29 CALL                             R4 1 1
       30 GETTABLEKS                       R5 R4 K11 ["formatVoteNumber"]
       32 GETIMPORT                        R6 K6 [require]
       34 GETTABLEKS                       R7 R0 K10 ["Util"]
       36 GETTABLEKS                       R7 R7 K12 ["Typecheck"]
       38 CALL                             R6 1 1
       39 GETTABLEKS                       R7 R4 K13 ["prioritize"]
       41 GETIMPORT                        R8 K6 [require]
       43 GETTABLEKS                       R9 R0 K2 ["UI"]
       45 GETTABLEKS                       R9 R9 K14 ["Components"]
       47 GETTABLEKS                       R9 R9 K15 ["Image"]
       49 CALL                             R8 1 1
       50 GETIMPORT                        R9 K6 [require]
       52 GETTABLEKS                       R10 R0 K2 ["UI"]
       54 GETTABLEKS                       R10 R10 K14 ["Components"]
       56 GETTABLEKS                       R10 R10 K16 ["TextLabel"]
       58 CALL                             R9 1 1
       59 GETTABLEKS                       R10 R1 K17 ["PureComponent"]
       61 LOADK                            R12 K18 ["Votes"]
       62 NAMECALL                         R10 R10 K19 ["extend"]
       64 CALL                             R10 2 1
       65 GETTABLEKS                       R11 R6 K20 ["wrap"]
       67 MOVE                             R12 R10
       68 GETIMPORT                        R13 K1 [script]
       70 CALL                             R11 2 0
       71 DUPCLOSURE                       R11 K21 [PROTO_0]
       72 CAPTURE                          VAL R7
       73 CAPTURE                          VAL R1
       74 CAPTURE                          VAL R8
       75 CAPTURE                          VAL R9
       76 CAPTURE                          VAL R5
       77 SETTABLEKS                       R11 R10 K22 ["render"]
       79 MOVE                             R11 R3
       80 DUPTABLE                         R12 K25 [{"Stylizer", "Localization"}]
       81 GETTABLEKS                       R13 R2 K23 ["Stylizer"]
       83 SETTABLEKS                       R13 R12 K23 ["Stylizer"]
       85 GETTABLEKS                       R13 R2 K24 ["Localization"]
       87 SETTABLEKS                       R13 R12 K24 ["Localization"]
       89 CALL                             R11 1 1
       90 MOVE                             R12 R10
       91 CALL                             R11 1 1
       92 MOVE                             R10 R11
       93 RETURN                           R10 1
