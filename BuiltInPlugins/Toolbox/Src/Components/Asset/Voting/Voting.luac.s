PROTO_0:
        0 GETTABLEKS                       R2 R0 K1 ["LayoutOrder"]
        2 ORK                              R1 R2 K0 [0]
        3 GETTABLEKS                       R2 R0 K2 ["voting"]
        5 GETTABLEKS                       R2 R2 K3 ["ShowVotes"]
        7 GETTABLEKS                       R4 R0 K2 ["voting"]
        9 GETTABLEKS                       R4 R4 K5 ["showVoteButtons"]
       11 ORK                              R3 R4 K4 [False]
       12 GETTABLEKS                       R4 R0 K2 ["voting"]
       14 GETTABLEKS                       R4 R4 K6 ["VoteLoading"]
       16 NEWTABLE                         R5 4 0
       18 JUMPIFNOT                        R2 ; [+51]
       19 JUMPIFNOT                        R4 ; [+32]
       20 GETUPVAL                         R6 0
       21 GETTABLEKS                       R6 R6 K7 ["createElement"]
       23 GETUPVAL                         R7 1
       24 DUPTABLE                         R8 K9 [{"Size"}]
       25 GETIMPORT                        R9 K12 [UDim2.fromScale]
       27 LOADK                            R10 K13 [0.333]
       28 LOADK                            R11 K13 [0.333]
       29 CALL                             R9 2 1
       30 SETTABLEKS                       R9 R8 K8 ["Size"]
       32 CALL                             R6 2 1
       33 SETTABLEKS                       R6 R5 K6 ["VoteLoading"]
       35 GETUPVAL                         R6 0
       36 GETTABLEKS                       R6 R6 K7 ["createElement"]
       38 LOADK                            R7 K14 ["UIListLayout"]
       39 DUPTABLE                         R8 K17 [{"HorizontalAlignment", "VerticalAlignment"}]
       40 GETIMPORT                        R9 K20 [Enum.HorizontalAlignment.Center]
       42 SETTABLEKS                       R9 R8 K15 ["HorizontalAlignment"]
       44 GETIMPORT                        R9 K21 [Enum.VerticalAlignment.Center]
       46 SETTABLEKS                       R9 R8 K16 ["VerticalAlignment"]
       48 CALL                             R6 2 1
       49 SETTABLEKS                       R6 R5 K14 ["UIListLayout"]
       51 JUMP                             ; [+18]
       52 JUMPIFNOT                        R3 ; [+9]
       53 GETUPVAL                         R6 0
       54 GETTABLEKS                       R6 R6 K7 ["createElement"]
       56 GETUPVAL                         R7 2
       57 MOVE                             R8 R0
       58 CALL                             R6 2 1
       59 SETTABLEKS                       R6 R5 K22 ["VoteButtons"]
       61 JUMP                             ; [+8]
       62 GETUPVAL                         R6 0
       63 GETTABLEKS                       R6 R6 K7 ["createElement"]
       65 GETUPVAL                         R7 3
       66 MOVE                             R8 R0
       67 CALL                             R6 2 1
       68 SETTABLEKS                       R6 R5 K23 ["VoteBar"]
       70 JUMPIFNOT                        R3 ; [+4]
       71 GETUPVAL                         R6 4
       72 GETTABLEKS                       R6 R6 K24 ["ASSET_VOTING_BUTTONS_HEIGHT"]
       74 JUMP                             ; [+3]
       75 GETUPVAL                         R6 4
       76 GETTABLEKS                       R6 R6 K25 ["ASSET_VOTE_COUNT_HEIGHT"]
       78 GETUPVAL                         R7 0
       79 GETTABLEKS                       R7 R7 K7 ["createElement"]
       81 LOADK                            R8 K26 ["Frame"]
       82 DUPTABLE                         R9 K29 [{["BackgroundTransparency"] = 1, ["LayoutOrder"], ["Size"]}]
       83 SETTABLEKS                       R1 R9 K1 ["LayoutOrder"]
       85 GETIMPORT                        R10 K31 [UDim2.new]
       87 LOADN                            R11 1
       88 LOADN                            R12 0
       89 LOADN                            R13 0
       90 MOVE                             R14 R6
       91 CALL                             R10 4 1
       92 SETTABLEKS                       R10 R9 K8 ["Size"]
       94 MOVE                             R10 R5
       95 CALL                             R7 3 -1
       96 RETURN                           R7 -1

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
       17 GETTABLEKS                       R3 R1 K6 ["Framework"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K5 [require]
       22 GETTABLEKS                       R4 R1 K7 ["Roact"]
       24 CALL                             R3 1 1
       25 GETIMPORT                        R4 K5 [require]
       27 GETTABLEKS                       R5 R0 K8 ["Src"]
       29 GETTABLEKS                       R5 R5 K9 ["Util"]
       31 GETTABLEKS                       R5 R5 K10 ["Constants"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K5 [require]
       36 GETTABLEKS                       R6 R0 K8 ["Src"]
       38 GETTABLEKS                       R6 R6 K11 ["Components"]
       40 GETTABLEKS                       R6 R6 K12 ["Asset"]
       42 GETTABLEKS                       R6 R6 K13 ["Voting"]
       44 GETTABLEKS                       R6 R6 K14 ["VoteBar"]
       46 CALL                             R5 1 1
       47 GETIMPORT                        R6 K5 [require]
       49 GETTABLEKS                       R7 R0 K8 ["Src"]
       51 GETTABLEKS                       R7 R7 K11 ["Components"]
       53 GETTABLEKS                       R7 R7 K12 ["Asset"]
       55 GETTABLEKS                       R7 R7 K13 ["Voting"]
       57 GETTABLEKS                       R7 R7 K15 ["VoteButtons"]
       59 CALL                             R6 1 1
       60 GETTABLEKS                       R7 R2 K16 ["UI"]
       62 GETTABLEKS                       R7 R7 K17 ["LoadingIndicator"]
       64 DUPCLOSURE                       R8 K18 [PROTO_0]
       65 CAPTURE                          VAL R3
       66 CAPTURE                          VAL R7
       67 CAPTURE                          VAL R6
       68 CAPTURE                          VAL R5
       69 CAPTURE                          VAL R4
       70 RETURN                           R8 1
