PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onWebViewRetryShown"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["analyticsContext"]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K1 ["props"]
       11 GETTABLEKS                       R3 R3 K3 ["reason"]
       13 GETTABLEKS                       R4 R0 K4 ["AbsoluteSize"]
       15 CALL                             R1 3 0
       16 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnRetryClicked"]
        3 JUMPIFNOT                        R0 ; [+4]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["OnRetryClicked"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnSecondaryActionClicked"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 CALL                             R1 0 1
        4 GETTABLEKS                       R2 R0 K1 ["props"]
        6 NEWCLOSURE                       R3 P0
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          VAL R0
        9 NEWCLOSURE                       R4 P1
       10 CAPTURE                          VAL R2
       11 DUPTABLE                         R5 K3 [{"Text"}]
       12 GETUPVAL                         R6 2
       13 GETTABLEKS                       R6 R6 K4 ["createElement"]
       15 GETUPVAL                         R7 3
       16 DUPTABLE                         R8 K12 [{["AutomaticSize"], ["Font"], ["LayoutOrder"], ["Size"], ["Text"], ["TextWrapped"] = True, ["TextXAlignment"]}]
       17 GETIMPORT                        R9 K15 [Enum.AutomaticSize.Y]
       19 SETTABLEKS                       R9 R8 K5 ["AutomaticSize"]
       21 GETIMPORT                        R9 K17 [Enum.Font.SourceSansSemibold]
       23 SETTABLEKS                       R9 R8 K6 ["Font"]
       25 NAMECALL                         R9 R1 K18 ["getNextOrder"]
       27 CALL                             R9 1 1
       28 SETTABLEKS                       R9 R8 K7 ["LayoutOrder"]
       30 GETIMPORT                        R9 K21 [UDim2.fromScale]
       32 LOADN                            R10 1
       33 LOADN                            R11 0
       34 CALL                             R9 2 1
       35 SETTABLEKS                       R9 R8 K8 ["Size"]
       37 GETTABLEKS                       R9 R2 K22 ["title"]
       39 SETTABLEKS                       R9 R8 K2 ["Text"]
       41 GETIMPORT                        R9 K24 [Enum.TextXAlignment.Center]
       43 SETTABLEKS                       R9 R8 K11 ["TextXAlignment"]
       45 CALL                             R6 2 1
       46 SETTABLEKS                       R6 R5 K2 ["Text"]
       48 GETUPVAL                         R6 4
       49 CALL                             R6 0 1
       50 JUMPIFNOT                        R6 ; [+79]
       51 GETTABLEKS                       R7 R2 K25 ["OnRetryClicked"]
       53 JUMPIFNOT                        R7 ; [+28]
       54 GETTABLEKS                       R7 R2 K26 ["buttonText"]
       56 JUMPIFNOT                        R7 ; [+25]
       57 GETUPVAL                         R6 2
       58 GETTABLEKS                       R6 R6 K4 ["createElement"]
       60 GETUPVAL                         R7 5
       61 DUPTABLE                         R8 K30 [{["LayoutOrder"], ["Size"], ["Style"] = "RoundPrimary", ["Text"], ["OnClick"]}]
       62 NAMECALL                         R9 R1 K18 ["getNextOrder"]
       64 CALL                             R9 1 1
       65 SETTABLEKS                       R9 R8 K7 ["LayoutOrder"]
       67 GETIMPORT                        R9 K32 [UDim2.fromOffset]
       69 LOADN                            R10 120
       70 LOADN                            R11 32
       71 CALL                             R9 2 1
       72 SETTABLEKS                       R9 R8 K8 ["Size"]
       74 GETTABLEKS                       R9 R2 K26 ["buttonText"]
       76 SETTABLEKS                       R9 R8 K2 ["Text"]
       78 SETTABLEKS                       R4 R8 K29 ["OnClick"]
       80 CALL                             R6 2 1
       81 JUMP                             ; [+1]
       82 LOADNIL                          R6
       83 SETTABLEKS                       R6 R5 K33 ["Button"]
       85 GETTABLEKS                       R7 R2 K34 ["OnSecondaryActionClicked"]
       87 JUMPIFNOT                        R7 ; [+38]
       88 GETTABLEKS                       R7 R2 K35 ["secondaryActionText"]
       90 JUMPIFNOT                        R7 ; [+35]
       91 GETUPVAL                         R6 2
       92 GETTABLEKS                       R6 R6 K4 ["createElement"]
       94 GETUPVAL                         R7 5
       95 DUPTABLE                         R8 K36 [{"LayoutOrder", "Size", "Style", "Text", "OnClick"}]
       96 NAMECALL                         R9 R1 K18 ["getNextOrder"]
       98 CALL                             R9 1 1
       99 SETTABLEKS                       R9 R8 K7 ["LayoutOrder"]
      101 GETIMPORT                        R9 K32 [UDim2.fromOffset]
      103 LOADN                            R10 160
      104 LOADN                            R11 32
      105 CALL                             R9 2 1
      106 SETTABLEKS                       R9 R8 K8 ["Size"]
      108 GETTABLEKS                       R10 R2 K25 ["OnRetryClicked"]
      110 JUMPIFNOT                        R10 ; [+2]
      111 LOADK                            R9 K37 ["Round"]
      112 JUMP                             ; [+1]
      113 LOADK                            R9 K28 ["RoundPrimary"]
      114 SETTABLEKS                       R9 R8 K27 ["Style"]
      116 GETTABLEKS                       R9 R2 K35 ["secondaryActionText"]
      118 SETTABLEKS                       R9 R8 K2 ["Text"]
      120 NEWCLOSURE                       R9 P2
      121 CAPTURE                          VAL R2
      122 SETTABLEKS                       R9 R8 K29 ["OnClick"]
      124 CALL                             R6 2 1
      125 JUMP                             ; [+1]
      126 LOADNIL                          R6
      127 SETTABLEKS                       R6 R5 K38 ["SecondaryAction"]
      129 JUMP                             ; [+26]
      130 GETUPVAL                         R6 2
      131 GETTABLEKS                       R6 R6 K4 ["createElement"]
      133 GETUPVAL                         R7 5
      134 DUPTABLE                         R8 K30 [{["LayoutOrder"], ["Size"], ["Style"] = "RoundPrimary", ["Text"], ["OnClick"]}]
      135 NAMECALL                         R9 R1 K18 ["getNextOrder"]
      137 CALL                             R9 1 1
      138 SETTABLEKS                       R9 R8 K7 ["LayoutOrder"]
      140 GETIMPORT                        R9 K32 [UDim2.fromOffset]
      142 LOADN                            R10 120
      143 LOADN                            R11 32
      144 CALL                             R9 2 1
      145 SETTABLEKS                       R9 R8 K8 ["Size"]
      147 GETTABLEKS                       R9 R2 K26 ["buttonText"]
      149 SETTABLEKS                       R9 R8 K2 ["Text"]
      151 SETTABLEKS                       R4 R8 K29 ["OnClick"]
      153 CALL                             R6 2 1
      154 SETTABLEKS                       R6 R5 K33 ["Button"]
      156 GETUPVAL                         R6 2
      157 GETTABLEKS                       R6 R6 K4 ["createElement"]
      159 GETUPVAL                         R7 6
      160 NEWTABLE                         R8 8 0
      162 GETIMPORT                        R9 K39 [UDim2.new]
      164 LOADN                            R10 0
      165 LOADN                            R11 0
      166 LOADN                            R12 0
      167 LOADN                            R13 0
      168 CALL                             R9 4 1
      169 SETTABLEKS                       R9 R8 K40 ["Position"]
      171 GETIMPORT                        R9 K21 [UDim2.fromScale]
      173 LOADN                            R10 1
      174 LOADN                            R11 1
      175 CALL                             R9 2 1
      176 SETTABLEKS                       R9 R8 K8 ["Size"]
      178 LOADN                            R9 8
      179 SETTABLEKS                       R9 R8 K41 ["Spacing"]
      181 GETIMPORT                        R9 K43 [Enum.HorizontalAlignment.Center]
      183 SETTABLEKS                       R9 R8 K42 ["HorizontalAlignment"]
      185 GETIMPORT                        R9 K45 [Enum.VerticalAlignment.Center]
      187 SETTABLEKS                       R9 R8 K44 ["VerticalAlignment"]
      189 GETIMPORT                        R9 K48 [Enum.FillDirection.Vertical]
      191 SETTABLEKS                       R9 R8 K49 ["Layout"]
      193 GETUPVAL                         R9 2
      194 GETTABLEKS                       R9 R9 K50 ["Change"]
      196 GETTABLEKS                       R9 R9 K51 ["AbsoluteSize"]
      198 SETTABLE                         R3 R8 R9
      199 MOVE                             R9 R5
      200 CALL                             R6 3 -1
      201 RETURN                           R6 -1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["createElement"]
        3 GETUPVAL                         R3 1
        4 MOVE                             R4 R0
        5 MOVE                             R5 R1
        6 CALL                             R2 3 -1
        7 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["WebView"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [script]
        9 LOADK                            R3 K4 ["Packages"]
       10 NAMECALL                         R1 R1 K3 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K6 [require]
       15 GETTABLEKS                       R3 R1 K7 ["Roact"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K6 [require]
       20 GETTABLEKS                       R4 R1 K8 ["Framework"]
       22 CALL                             R3 1 1
       23 GETTABLEKS                       R4 R3 K9 ["UI"]
       25 GETTABLEKS                       R5 R4 K10 ["Button"]
       27 GETTABLEKS                       R6 R4 K11 ["Pane"]
       29 GETTABLEKS                       R7 R4 K12 ["TextLabel"]
       31 GETTABLEKS                       R8 R3 K13 ["Util"]
       33 GETTABLEKS                       R8 R8 K14 ["LayoutOrderIterator"]
       35 GETIMPORT                        R9 K6 [require]
       37 GETTABLEKS                       R10 R0 K15 ["Analytics"]
       39 CALL                             R9 1 1
       40 GETIMPORT                        R10 K6 [require]
       42 GETTABLEKS                       R11 R0 K13 ["Util"]
       44 GETTABLEKS                       R11 R11 K16 ["SharedFlags"]
       46 GETTABLEKS                       R11 R11 K17 ["getFFlagWebViewImprovedErrorHandling"]
       48 CALL                             R10 1 1
       49 GETTABLEKS                       R11 R2 K18 ["PureComponent"]
       51 LOADK                            R13 K19 ["WebViewError"]
       52 NAMECALL                         R11 R11 K20 ["extend"]
       54 CALL                             R11 2 1
       55 DUPCLOSURE                       R12 K21 [PROTO_3]
       56 CAPTURE                          VAL R8
       57 CAPTURE                          VAL R9
       58 CAPTURE                          VAL R2
       59 CAPTURE                          VAL R7
       60 CAPTURE                          VAL R10
       61 CAPTURE                          VAL R5
       62 CAPTURE                          VAL R6
       63 SETTABLEKS                       R12 R11 K22 ["render"]
       65 DUPCLOSURE                       R12 K23 [PROTO_4]
       66 CAPTURE                          VAL R2
       67 CAPTURE                          VAL R11
       68 SETGLOBAL                        R12 K24 ["TypedComponent"]
       70 GETGLOBAL                        R12 K24 ["TypedComponent"]
       72 RETURN                           R12 1
