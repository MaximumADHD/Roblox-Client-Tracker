PROTO_0:
        0 GETUPVAL                         R3 0
        1 DUPTABLE                         R5 K2 [{[1] = True}]
        2 NAMECALL                         R3 R3 K3 ["setState"]
        4 CALL                             R3 2 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R3 0
        1 DUPTABLE                         R5 K2 [{[1] = False}]
        2 NAMECALL                         R3 R3 K3 ["setState"]
        4 CALL                             R3 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 DUPTABLE                         R2 K3 [{[1] = False, ["voteDownButtonHovered"] = False}]
        1 SETTABLEKS                       R2 R0 K4 ["state"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 SETTABLEKS                       R2 R0 K5 ["onMouseEntered"]
        7 NEWCLOSURE                       R2 P1
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R2 R0 K6 ["onMouseLeft"]
       11 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Stylizer"]
        6 GETTABLEKS                       R4 R3 K3 ["asset"]
        8 GETTABLEKS                       R4 R4 K4 ["voting"]
       10 GETTABLEKS                       R5 R1 K5 ["hasVoted"]
       12 GETTABLEKS                       R6 R1 K6 ["userVote"]
       14 GETTABLEKS                       R7 R1 K7 ["isVoteUp"]
       16 JUMPIF                           R7 ; [+1]
       17 NOT                              R6 R6
       18 GETTABLEKS                       R8 R2 K8 ["isHovered"]
       20 GETTABLEKS                       R9 R1 K9 ["onClicked"]
       22 GETTABLEKS                       R10 R3 K3 ["asset"]
       24 GETTABLEKS                       R10 R10 K4 ["voting"]
       26 GETTABLEKS                       R11 R10 K10 ["votingButtonImage"]
       28 GETTABLEKS                       R12 R10 K11 ["voteThumb"]
       30 LOADN                            R13 0
       31 GETIMPORT                        R14 K14 [UDim2.new]
       33 LOADN                            R15 1
       34 LOADN                            R16 -2
       35 LOADN                            R17 1
       36 LOADN                            R18 -2
       37 CALL                             R14 4 1
       38 JUMPIFNOT                        R5 ; [+13]
       39 JUMPIFNOT                        R6 ; [+12]
       40 JUMPIFNOT                        R7 ; [+6]
       41 GETTABLEKS                       R12 R10 K15 ["votedUpThumb"]
       43 GETUPVAL                         R15 0
       44 GETTABLEKS                       R11 R15 K16 ["THUMB_UP_GREEN"]
       46 JUMP                             ; [+5]
       47 GETTABLEKS                       R12 R10 K17 ["votedDownThumb"]
       49 GETUPVAL                         R15 0
       50 GETTABLEKS                       R11 R15 K18 ["THUMB_UP_RED"]
       52 JUMPIF                           R7 ; [+1]
       53 LOADN                            R13 180
       54 GETUPVAL                         R15 1
       55 GETTABLEKS                       R15 R15 K19 ["createElement"]
       57 LOADK                            R16 K20 ["ImageButton"]
       58 NEWTABLE                         R17 8 0
       60 LOADN                            R18 1
       61 SETTABLEKS                       R18 R17 K21 ["BackgroundTransparency"]
       63 JUMPIFNOT                        R7 ; [+2]
       64 LOADN                            R18 1
       65 JUMP                             ; [+1]
       66 LOADN                            R18 2
       67 SETTABLEKS                       R18 R17 K22 ["LayoutOrder"]
       69 GETIMPORT                        R18 K24 [UDim2.fromOffset]
       71 GETUPVAL                         R19 2
       72 GETTABLEKS                       R19 R19 K25 ["THUMB_ICON_WIDTH"]
       74 GETUPVAL                         R20 2
       75 GETTABLEKS                       R20 R20 K26 ["THUMB_ICON_HEIGHT"]
       77 CALL                             R18 2 1
       78 SETTABLEKS                       R18 R17 K27 ["Size"]
       80 LOADB                            R18 0
       81 SETTABLEKS                       R18 R17 K28 ["AutoButtonColor"]
       83 GETUPVAL                         R18 1
       84 GETTABLEKS                       R18 R18 K29 ["Event"]
       86 GETTABLEKS                       R18 R18 K30 ["MouseEnter"]
       88 GETTABLEKS                       R19 R0 K31 ["onMouseEntered"]
       90 SETTABLE                         R19 R17 R18
       91 GETUPVAL                         R18 1
       92 GETTABLEKS                       R18 R18 K29 ["Event"]
       94 GETTABLEKS                       R18 R18 K32 ["MouseLeave"]
       96 GETTABLEKS                       R19 R0 K33 ["onMouseLeft"]
       98 SETTABLE                         R19 R17 R18
       99 GETUPVAL                         R18 1
      100 GETTABLEKS                       R18 R18 K29 ["Event"]
      102 GETTABLEKS                       R18 R18 K34 ["MouseButton1Click"]
      104 SETTABLE                         R9 R17 R18
      105 DUPTABLE                         R18 K36 [{"Thumb"}]
      106 GETUPVAL                         R19 1
      107 GETTABLEKS                       R19 R19 K19 ["createElement"]
      109 LOADK                            R20 K37 ["ImageLabel"]
      110 DUPTABLE                         R21 K44 [{["AnchorPoint"], ["Position"], ["Size"], ["Rotation"], ["BackgroundTransparency"] = 1, ["Image"], ["ImageTransparency"]}]
      111 GETIMPORT                        R22 K46 [Vector2.new]
      113 LOADK                            R23 K47 [0.5]
      114 LOADK                            R24 K47 [0.5]
      115 CALL                             R22 2 1
      116 SETTABLEKS                       R22 R21 K38 ["AnchorPoint"]
      118 GETIMPORT                        R22 K49 [UDim2.fromScale]
      120 LOADK                            R23 K47 [0.5]
      121 LOADK                            R24 K47 [0.5]
      122 CALL                             R22 2 1
      123 SETTABLEKS                       R22 R21 K39 ["Position"]
      125 SETTABLEKS                       R14 R21 K27 ["Size"]
      127 SETTABLEKS                       R13 R21 K40 ["Rotation"]
      129 SETTABLEKS                       R11 R21 K42 ["Image"]
      131 JUMPIFNOT                        R8 ; [+2]
      132 LOADN                            R22 0
      133 JUMP                             ; [+1]
      134 LOADK                            R22 K50 [0.2]
      135 SETTABLEKS                       R22 R21 K43 ["ImageTransparency"]
      137 CALL                             R19 2 1
      138 SETTABLEKS                       R19 R18 K35 ["Thumb"]
      140 CALL                             R15 3 -1
      141 RETURN                           R15 -1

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
       22 GETTABLEKS                       R4 R0 K7 ["Src"]
       24 GETTABLEKS                       R4 R4 K8 ["Util"]
       26 GETTABLEKS                       R4 R4 K9 ["Constants"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K5 [require]
       31 GETTABLEKS                       R5 R0 K7 ["Src"]
       33 GETTABLEKS                       R5 R5 K8 ["Util"]
       35 GETTABLEKS                       R5 R5 K10 ["Images"]
       37 CALL                             R4 1 1
       38 GETIMPORT                        R5 K5 [require]
       40 GETTABLEKS                       R6 R1 K11 ["Framework"]
       42 CALL                             R5 1 1
       43 GETTABLEKS                       R5 R5 K12 ["ContextServices"]
       45 GETTABLEKS                       R6 R5 K13 ["withContext"]
       47 GETTABLEKS                       R7 R2 K14 ["PureComponent"]
       49 LOADK                            R9 K15 ["VoteButton"]
       50 NAMECALL                         R7 R7 K16 ["extend"]
       52 CALL                             R7 2 1
       53 DUPCLOSURE                       R8 K17 [PROTO_2]
       54 SETTABLEKS                       R8 R7 K18 ["init"]
       56 DUPCLOSURE                       R8 K19 [PROTO_3]
       57 CAPTURE                          VAL R4
       58 CAPTURE                          VAL R2
       59 CAPTURE                          VAL R3
       60 SETTABLEKS                       R8 R7 K20 ["render"]
       62 MOVE                             R8 R6
       63 DUPTABLE                         R9 K22 [{"Stylizer"}]
       64 GETTABLEKS                       R10 R5 K21 ["Stylizer"]
       66 SETTABLEKS                       R10 R9 K21 ["Stylizer"]
       68 CALL                             R8 1 1
       69 MOVE                             R9 R7
       70 CALL                             R8 1 1
       71 MOVE                             R7 R8
       72 RETURN                           R7 1
