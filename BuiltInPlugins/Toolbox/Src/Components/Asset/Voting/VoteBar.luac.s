PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["voting"]
        6 GETTABLEKS                       R3 R3 K3 ["UpVotes"]
        8 GETTABLEKS                       R4 R1 K2 ["voting"]
       10 GETTABLEKS                       R4 R4 K4 ["DownVotes"]
       12 GETTABLEKS                       R5 R1 K2 ["voting"]
       14 GETTABLEKS                       R5 R5 K5 ["VoteCount"]
       16 GETTABLEKS                       R6 R1 K2 ["voting"]
       18 GETTABLEKS                       R6 R6 K6 ["UpVotePercent"]
       20 GETUPVAL                         R7 0
       21 GETTABLEKS                       R7 R7 K7 ["createElement"]
       23 LOADK                            R8 K8 ["Frame"]
       24 DUPTABLE                         R9 K12 [{["BackgroundTransparency"] = 1, ["Size"]}]
       25 GETIMPORT                        R10 K15 [UDim2.fromScale]
       27 LOADN                            R11 1
       28 LOADN                            R12 1
       29 CALL                             R10 2 1
       30 JUMPIF                           R10 ; [+9]
       31 GETIMPORT                        R10 K17 [UDim2.new]
       33 LOADN                            R11 1
       34 LOADN                            R12 0
       35 LOADN                            R13 0
       36 GETUPVAL                         R14 1
       37 GETTABLEKS                       R14 R14 K18 ["ASSET_VOTING_HEIGHT"]
       39 CALL                             R10 4 1
       40 SETTABLEKS                       R10 R9 K11 ["Size"]
       42 DUPTABLE                         R10 K21 [{"UIListLayout", "Votes"}]
       43 GETUPVAL                         R11 0
       44 GETTABLEKS                       R11 R11 K7 ["createElement"]
       46 LOADK                            R12 K19 ["UIListLayout"]
       47 DUPTABLE                         R13 K26 [{"SortOrder", "HorizontalAlignment", "FillDirection", "Padding"}]
       48 GETIMPORT                        R14 K29 [Enum.SortOrder.LayoutOrder]
       50 SETTABLEKS                       R14 R13 K22 ["SortOrder"]
       52 GETIMPORT                        R14 K31 [Enum.HorizontalAlignment.Left]
       54 SETTABLEKS                       R14 R13 K23 ["HorizontalAlignment"]
       56 GETIMPORT                        R14 K33 [Enum.FillDirection.Horizontal]
       58 SETTABLEKS                       R14 R13 K24 ["FillDirection"]
       60 GETIMPORT                        R14 K35 [UDim.new]
       62 LOADN                            R15 0
       63 GETUPVAL                         R16 1
       64 GETTABLEKS                       R16 R16 K36 ["ASSET_INNER_PADDING"]
       66 CALL                             R14 2 1
       67 SETTABLEKS                       R14 R13 K25 ["Padding"]
       69 CALL                             R11 2 1
       70 SETTABLEKS                       R11 R10 K19 ["UIListLayout"]
       72 GETUPVAL                         R11 0
       73 GETTABLEKS                       R11 R11 K7 ["createElement"]
       75 GETUPVAL                         R12 2
       76 DUPTABLE                         R13 K45 [{["Voting"], ["TextSize"], ["AutomaticSize"], ["Font"], ["Size"], ["VerticalAlignment"], ["Padding"], ["IncludeVoteCount"] = True, ["VoteCountHeight"]}]
       77 DUPTABLE                         R14 K46 [{"UpVotes", "DownVotes", "VoteCount", "UpVotePercent"}]
       78 SETTABLEKS                       R3 R14 K3 ["UpVotes"]
       80 SETTABLEKS                       R4 R14 K4 ["DownVotes"]
       82 SETTABLEKS                       R5 R14 K5 ["VoteCount"]
       84 SETTABLEKS                       R6 R14 K6 ["UpVotePercent"]
       86 SETTABLEKS                       R14 R13 K37 ["Voting"]
       88 GETUPVAL                         R14 1
       89 GETTABLEKS                       R14 R14 K47 ["ASSET_VOTE_COUNT_FONT_SIZE"]
       91 SETTABLEKS                       R14 R13 K38 ["TextSize"]
       93 GETIMPORT                        R14 K49 [Enum.AutomaticSize.X]
       95 SETTABLEKS                       R14 R13 K39 ["AutomaticSize"]
       97 GETUPVAL                         R14 1
       98 GETTABLEKS                       R14 R14 K50 ["FONT"]
      100 SETTABLEKS                       R14 R13 K40 ["Font"]
      102 GETIMPORT                        R14 K17 [UDim2.new]
      104 LOADN                            R15 0
      105 LOADN                            R16 0
      106 LOADN                            R17 0
      107 LOADN                            R18 0
      108 CALL                             R14 4 1
      109 SETTABLEKS                       R14 R13 K11 ["Size"]
      111 GETIMPORT                        R14 K52 [Enum.VerticalAlignment.Center]
      113 SETTABLEKS                       R14 R13 K41 ["VerticalAlignment"]
      115 GETUPVAL                         R14 1
      116 GETTABLEKS                       R14 R14 K53 ["ASSET_VOTE_COUNT_HORIZONTAL_PADDING"]
      118 SETTABLEKS                       R14 R13 K25 ["Padding"]
      120 GETUPVAL                         R14 1
      121 GETTABLEKS                       R14 R14 K54 ["ASSET_VOTE_COUNT_HEIGHT"]
      123 SETTABLEKS                       R14 R13 K44 ["VoteCountHeight"]
      125 CALL                             R11 2 1
      126 SETTABLEKS                       R11 R10 K20 ["Votes"]
      128 CALL                             R7 3 -1
      129 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETTABLEKS                       R0 R0 K2 ["Parent"]
       13 GETTABLEKS                       R1 R0 K3 ["Packages"]
       15 GETIMPORT                        R2 K5 [require]
       17 GETTABLEKS                       R3 R1 K6 ["Roact"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K5 [require]
       22 GETTABLEKS                       R4 R1 K7 ["Framework"]
       24 CALL                             R3 1 1
       25 GETIMPORT                        R4 K5 [require]
       27 GETTABLEKS                       R5 R0 K8 ["Src"]
       29 GETTABLEKS                       R5 R5 K9 ["Util"]
       31 GETTABLEKS                       R5 R5 K10 ["Constants"]
       33 CALL                             R4 1 1
       34 GETTABLEKS                       R5 R3 K11 ["UI"]
       36 GETTABLEKS                       R6 R5 K12 ["Votes"]
       38 GETIMPORT                        R7 K5 [require]
       40 GETTABLEKS                       R8 R1 K7 ["Framework"]
       42 CALL                             R7 1 1
       43 GETTABLEKS                       R7 R7 K13 ["ContextServices"]
       45 GETTABLEKS                       R8 R7 K14 ["withContext"]
       47 GETTABLEKS                       R9 R2 K15 ["PureComponent"]
       49 LOADK                            R11 K16 ["VoteBar"]
       50 NAMECALL                         R9 R9 K17 ["extend"]
       52 CALL                             R9 2 1
       53 DUPCLOSURE                       R10 K18 [PROTO_0]
       54 CAPTURE                          VAL R2
       55 CAPTURE                          VAL R4
       56 CAPTURE                          VAL R6
       57 SETTABLEKS                       R10 R9 K19 ["render"]
       59 MOVE                             R10 R8
       60 DUPTABLE                         R11 K21 [{"Stylizer"}]
       61 GETTABLEKS                       R12 R7 K20 ["Stylizer"]
       63 SETTABLEKS                       R12 R11 K20 ["Stylizer"]
       65 CALL                             R10 1 1
       66 MOVE                             R11 R9
       67 CALL                             R10 1 1
       68 MOVE                             R9 R10
       69 RETURN                           R9 1
