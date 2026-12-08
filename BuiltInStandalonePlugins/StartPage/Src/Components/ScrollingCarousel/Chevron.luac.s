PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnClick"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["PointingHand"]
        2 CALL                             R1 1 2
        3 GETUPVAL                         R3 1
        4 CALL                             R3 0 1
        5 GETUPVAL                         R4 2
        6 GETTABLEKS                       R4 R4 K1 ["createElement"]
        8 LOADK                            R5 K2 ["Frame"]
        9 NEWTABLE                         R6 8 0
       11 GETTABLEKS                       R8 R0 K3 ["IsArrowRight"]
       13 JUMPIFNOT                        R8 ; [+2]
       14 LOADN                            R7 0
       15 JUMP                             ; [+1]
       16 LOADN                            R7 180
       17 SETTABLEKS                       R7 R6 K4 ["Rotation"]
       19 GETTABLEKS                       R7 R0 K5 ["Size"]
       21 SETTABLEKS                       R7 R6 K5 ["Size"]
       23 GETTABLEKS                       R7 R0 K6 ["Position"]
       25 SETTABLEKS                       R7 R6 K6 ["Position"]
       27 LOADK                            R7 K7 [999999]
       28 SETTABLEKS                       R7 R6 K8 ["ZIndex"]
       30 GETUPVAL                         R7 2
       31 GETTABLEKS                       R7 R7 K9 ["Tag"]
       33 LOADK                            R8 K10 ["X-Transparent data-testid=--start-page-Chevron"]
       34 SETTABLE                         R8 R6 R7
       35 DUPTABLE                         R7 K13 [{"UIGradientFrame", "Chevron"}]
       36 GETUPVAL                         R8 2
       37 GETTABLEKS                       R8 R8 K1 ["createElement"]
       39 LOADK                            R9 K2 ["Frame"]
       40 NEWTABLE                         R10 4 0
       42 GETIMPORT                        R11 K16 [UDim2.fromScale]
       44 LOADN                            R12 1
       45 LOADN                            R13 1
       46 CALL                             R11 2 1
       47 SETTABLEKS                       R11 R10 K5 ["Size"]
       49 LOADK                            R11 K17 [0.4]
       50 SETTABLEKS                       R11 R10 K18 ["BackgroundTransparency"]
       52 LOADN                            R11 100
       53 SETTABLEKS                       R11 R10 K8 ["ZIndex"]
       55 GETUPVAL                         R11 2
       56 GETTABLEKS                       R11 R11 K9 ["Tag"]
       58 LOADK                            R12 K19 ["StartPage-PageBackground StartPage-NoBorder"]
       59 SETTABLE                         R12 R10 R11
       60 DUPTABLE                         R11 K21 [{"UIGradient"}]
       61 GETUPVAL                         R12 2
       62 GETTABLEKS                       R12 R12 K1 ["createElement"]
       64 LOADK                            R13 K20 ["UIGradient"]
       65 DUPTABLE                         R14 K23 [{"Transparency"}]
       66 GETIMPORT                        R15 K26 [NumberSequence.new]
       68 NEWTABLE                         R16 0 2
       70 GETIMPORT                        R17 K28 [NumberSequenceKeypoint.new]
       72 LOADN                            R18 0
       73 LOADN                            R19 1
       74 CALL                             R17 2 1
       75 GETIMPORT                        R18 K28 [NumberSequenceKeypoint.new]
       77 LOADN                            R19 1
       78 LOADN                            R20 0
       79 CALL                             R18 2 -1
       80 SETLIST                          R16 R17 -1 [1]
       82 CALL                             R15 1 1
       83 SETTABLEKS                       R15 R14 K22 ["Transparency"]
       85 CALL                             R12 2 1
       86 SETTABLEKS                       R12 R11 K20 ["UIGradient"]
       88 CALL                             R8 3 1
       89 SETTABLEKS                       R8 R7 K11 ["UIGradientFrame"]
       91 GETUPVAL                         R8 2
       92 GETTABLEKS                       R8 R8 K1 ["createElement"]
       94 LOADK                            R9 K29 ["ImageButton"]
       95 NEWTABLE                         R10 8 0
       97 GETIMPORT                        R11 K31 [UDim2.fromOffset]
       99 LOADN                            R12 36
      100 LOADN                            R13 36
      101 CALL                             R11 2 1
      102 SETTABLEKS                       R11 R10 K5 ["Size"]
      104 GETIMPORT                        R11 K32 [UDim2.new]
      106 LOADK                            R12 K33 [0.5]
      107 LOADN                            R13 -18
      108 LOADK                            R14 K33 [0.5]
      109 LOADN                            R15 -18
      110 CALL                             R11 4 1
      111 SETTABLEKS                       R11 R10 K6 ["Position"]
      113 GETUPVAL                         R11 2
      114 GETTABLEKS                       R11 R11 K34 ["Event"]
      116 GETTABLEKS                       R11 R11 K35 ["Activated"]
      118 NEWCLOSURE                       R12 P0
      119 CAPTURE                          VAL R0
      120 SETTABLE                         R12 R10 R11
      121 GETUPVAL                         R11 2
      122 GETTABLEKS                       R11 R11 K34 ["Event"]
      124 GETTABLEKS                       R11 R11 K36 ["MouseEnter"]
      126 SETTABLE                         R1 R10 R11
      127 GETUPVAL                         R11 2
      128 GETTABLEKS                       R11 R11 K34 ["Event"]
      130 GETTABLEKS                       R11 R11 K37 ["MouseLeave"]
      132 SETTABLE                         R2 R10 R11
      133 LOADN                            R11 101
      134 SETTABLEKS                       R11 R10 K8 ["ZIndex"]
      136 GETUPVAL                         R11 2
      137 GETTABLEKS                       R11 R11 K9 ["Tag"]
      139 LOADK                            R12 K38 ["X-Middle X-Center StartPage-Circular StartPage-Contrast"]
      140 SETTABLE                         R12 R10 R11
      141 GETUPVAL                         R11 2
      142 GETTABLEKS                       R11 R11 K1 ["createElement"]
      144 GETUPVAL                         R12 3
      145 DUPTABLE                         R13 K43 [{"name", "variant", "size", "style"}]
      146 GETUPVAL                         R14 4
      147 GETTABLEKS                       R14 R14 K44 ["ChevronSmallRight"]
      149 SETTABLEKS                       R14 R13 K39 ["name"]
      151 GETUPVAL                         R14 5
      152 GETTABLEKS                       R14 R14 K45 ["Filled"]
      154 SETTABLEKS                       R14 R13 K40 ["variant"]
      156 GETUPVAL                         R14 6
      157 GETTABLEKS                       R14 R14 K46 ["Medium"]
      159 SETTABLEKS                       R14 R13 K41 ["size"]
      161 GETTABLEKS                       R14 R3 K47 ["Color"]
      163 GETTABLEKS                       R14 R14 K48 ["Content"]
      165 GETTABLEKS                       R14 R14 K49 ["Emphasis"]
      167 SETTABLEKS                       R14 R13 K42 ["style"]
      169 CALL                             R11 2 -1
      170 CALL                             R8 -1 1
      171 SETTABLEKS                       R8 R7 K12 ["Chevron"]
      173 CALL                             R4 3 -1
      174 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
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
       21 GETTABLEKS                       R3 R2 K9 ["Icon"]
       23 GETTABLEKS                       R4 R2 K10 ["Enums"]
       25 GETTABLEKS                       R4 R4 K11 ["IconName"]
       27 GETTABLEKS                       R5 R2 K10 ["Enums"]
       29 GETTABLEKS                       R5 R5 K12 ["IconSize"]
       31 GETTABLEKS                       R6 R2 K10 ["Enums"]
       33 GETTABLEKS                       R6 R6 K13 ["IconVariant"]
       35 GETTABLEKS                       R7 R2 K14 ["Hooks"]
       37 GETTABLEKS                       R7 R7 K15 ["useTokens"]
       39 GETIMPORT                        R8 K5 [require]
       41 GETTABLEKS                       R9 R0 K16 ["Src"]
       43 GETTABLEKS                       R9 R9 K14 ["Hooks"]
       45 GETTABLEKS                       R9 R9 K17 ["useCursor"]
       47 CALL                             R8 1 1
       48 DUPCLOSURE                       R9 K18 [PROTO_1]
       49 CAPTURE                          VAL R8
       50 CAPTURE                          VAL R7
       51 CAPTURE                          VAL R1
       52 CAPTURE                          VAL R3
       53 CAPTURE                          VAL R4
       54 CAPTURE                          VAL R6
       55 CAPTURE                          VAL R5
       56 RETURN                           R9 1
