PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Background"]
        4 GETTABLEKS                       R3 R1 K2 ["BackgroundStyle"]
        6 GETTABLEKS                       R4 R1 K3 ["BackgroundStyleModifier"]
        8 GETTABLEKS                       R5 R1 K4 ["Active"]
       10 GETTABLEKS                       R6 R1 K5 ["AutomaticSize"]
       12 GETTABLEKS                       R7 R1 K6 ["Padding"]
       14 GETTABLEKS                       R8 R1 K7 ["Margin"]
       16 GETTABLEKS                       R9 R1 K8 ["Size"]
       18 JUMPIF                           R9 ; [+5]
       19 GETIMPORT                        R9 K11 [UDim2.fromScale]
       21 LOADN                            R10 1
       22 LOADN                            R11 1
       23 CALL                             R9 2 1
       24 GETTABLEKS                       R10 R1 K12 ["Position"]
       26 GETTABLEKS                       R11 R1 K13 ["AnchorPoint"]
       28 GETTABLEKS                       R12 R1 K14 ["ZIndex"]
       30 GETTABLEKS                       R13 R1 K15 ["LayoutOrder"]
       32 GETTABLEKS                       R14 R1 K16 ["Visible"]
       34 GETTABLEKS                       R15 R1 K17 ["ElementOverride"]
       36 GETTABLEKS                       R16 R1 K18 ["ForwardRef"]
       38 GETTABLEKS                       R18 R1 K20 ["ClipsDescendants"]
       40 ORK                              R17 R18 K19 [False]
       41 GETUPVAL                         R19 0
       42 GETTABLEKS                       R19 R19 K21 ["Children"]
       44 GETTABLE                         R18 R1 R19
       45 JUMPIF                           R18 ; [+2]
       46 NEWTABLE                         R18 0 0
       48 FASTCALL1                        TYPE R7 ; [+3]
       49 MOVE                             R20 R7
       50 GETIMPORT                        R19 K23 [type]
       52 CALL                             R19 1 1
       53 JUMPIFNOTEQKS                    R19 K24 ["number"] ; [+45]
       55 GETUPVAL                         R19 1
       56 GETTABLEKS                       R19 R19 K25 ["JoinDictionaries"]
       58 MOVE                             R20 R18
       59 DUPTABLE                         R21 K26 [{"Padding"}]
       60 GETUPVAL                         R22 0
       61 GETTABLEKS                       R22 R22 K27 ["createElement"]
       63 LOADK                            R23 K28 ["UIPadding"]
       64 DUPTABLE                         R24 K33 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
       65 GETIMPORT                        R25 K36 [UDim.new]
       67 LOADN                            R26 0
       68 MOVE                             R27 R7
       69 CALL                             R25 2 1
       70 SETTABLEKS                       R25 R24 K29 ["PaddingTop"]
       72 GETIMPORT                        R25 K36 [UDim.new]
       74 LOADN                            R26 0
       75 MOVE                             R27 R7
       76 CALL                             R25 2 1
       77 SETTABLEKS                       R25 R24 K30 ["PaddingBottom"]
       79 GETIMPORT                        R25 K36 [UDim.new]
       81 LOADN                            R26 0
       82 MOVE                             R27 R7
       83 CALL                             R25 2 1
       84 SETTABLEKS                       R25 R24 K31 ["PaddingLeft"]
       86 GETIMPORT                        R25 K36 [UDim.new]
       88 LOADN                            R26 0
       89 MOVE                             R27 R7
       90 CALL                             R25 2 1
       91 SETTABLEKS                       R25 R24 K32 ["PaddingRight"]
       93 CALL                             R22 2 1
       94 SETTABLEKS                       R22 R21 K6 ["Padding"]
       96 CALL                             R19 2 1
       97 MOVE                             R18 R19
       98 JUMP                             ; [+54]
       99 FASTCALL1                        TYPE R7 ; [+3]
      100 MOVE                             R20 R7
      101 GETIMPORT                        R19 K23 [type]
      103 CALL                             R19 1 1
      104 JUMPIFNOTEQKS                    R19 K37 ["table"] ; [+48]
      106 GETUPVAL                         R19 1
      107 GETTABLEKS                       R19 R19 K25 ["JoinDictionaries"]
      109 MOVE                             R20 R18
      110 DUPTABLE                         R21 K26 [{"Padding"}]
      111 GETUPVAL                         R22 0
      112 GETTABLEKS                       R22 R22 K27 ["createElement"]
      114 LOADK                            R23 K28 ["UIPadding"]
      115 DUPTABLE                         R24 K33 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      116 GETIMPORT                        R25 K36 [UDim.new]
      118 LOADN                            R26 0
      119 GETTABLEKS                       R27 R7 K38 ["Top"]
      121 CALL                             R25 2 1
      122 SETTABLEKS                       R25 R24 K29 ["PaddingTop"]
      124 GETIMPORT                        R25 K36 [UDim.new]
      126 LOADN                            R26 0
      127 GETTABLEKS                       R27 R7 K39 ["Bottom"]
      129 CALL                             R25 2 1
      130 SETTABLEKS                       R25 R24 K30 ["PaddingBottom"]
      132 GETIMPORT                        R25 K36 [UDim.new]
      134 LOADN                            R26 0
      135 GETTABLEKS                       R27 R7 K40 ["Left"]
      137 CALL                             R25 2 1
      138 SETTABLEKS                       R25 R24 K31 ["PaddingLeft"]
      140 GETIMPORT                        R25 K36 [UDim.new]
      142 LOADN                            R26 0
      143 GETTABLEKS                       R27 R7 K41 ["Right"]
      145 CALL                             R25 2 1
      146 SETTABLEKS                       R25 R24 K32 ["PaddingRight"]
      148 CALL                             R22 2 1
      149 SETTABLEKS                       R22 R21 K6 ["Padding"]
      151 CALL                             R19 2 1
      152 MOVE                             R18 R19
      153 LOADNIL                          R19
      154 JUMPIFNOT                        R8 ; [+89]
      155 FASTCALL1                        TYPE R8 ; [+3]
      156 MOVE                             R21 R8
      157 GETIMPORT                        R20 K23 [type]
      159 CALL                             R20 1 1
      160 JUMPIFNOTEQKS                    R20 K24 ["number"] ; [+37]
      162 GETUPVAL                         R20 0
      163 GETTABLEKS                       R20 R20 K27 ["createElement"]
      165 LOADK                            R21 K28 ["UIPadding"]
      166 DUPTABLE                         R22 K33 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      167 GETIMPORT                        R23 K36 [UDim.new]
      169 LOADN                            R24 0
      170 MOVE                             R25 R8
      171 CALL                             R23 2 1
      172 SETTABLEKS                       R23 R22 K29 ["PaddingTop"]
      174 GETIMPORT                        R23 K36 [UDim.new]
      176 LOADN                            R24 0
      177 MOVE                             R25 R8
      178 CALL                             R23 2 1
      179 SETTABLEKS                       R23 R22 K30 ["PaddingBottom"]
      181 GETIMPORT                        R23 K36 [UDim.new]
      183 LOADN                            R24 0
      184 MOVE                             R25 R8
      185 CALL                             R23 2 1
      186 SETTABLEKS                       R23 R22 K31 ["PaddingLeft"]
      188 GETIMPORT                        R23 K36 [UDim.new]
      190 LOADN                            R24 0
      191 MOVE                             R25 R8
      192 CALL                             R23 2 1
      193 SETTABLEKS                       R23 R22 K32 ["PaddingRight"]
      195 CALL                             R20 2 1
      196 MOVE                             R19 R20
      197 JUMP                             ; [+46]
      198 FASTCALL1                        TYPE R8 ; [+3]
      199 MOVE                             R21 R8
      200 GETIMPORT                        R20 K23 [type]
      202 CALL                             R20 1 1
      203 JUMPIFNOTEQKS                    R20 K37 ["table"] ; [+40]
      205 GETUPVAL                         R20 0
      206 GETTABLEKS                       R20 R20 K27 ["createElement"]
      208 LOADK                            R21 K28 ["UIPadding"]
      209 DUPTABLE                         R22 K33 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      210 GETIMPORT                        R23 K36 [UDim.new]
      212 LOADN                            R24 0
      213 GETTABLEKS                       R25 R8 K38 ["Top"]
      215 CALL                             R23 2 1
      216 SETTABLEKS                       R23 R22 K29 ["PaddingTop"]
      218 GETIMPORT                        R23 K36 [UDim.new]
      220 LOADN                            R24 0
      221 GETTABLEKS                       R25 R8 K39 ["Bottom"]
      223 CALL                             R23 2 1
      224 SETTABLEKS                       R23 R22 K30 ["PaddingBottom"]
      226 GETIMPORT                        R23 K36 [UDim.new]
      228 LOADN                            R24 0
      229 GETTABLEKS                       R25 R8 K40 ["Left"]
      231 CALL                             R23 2 1
      232 SETTABLEKS                       R23 R22 K31 ["PaddingLeft"]
      234 GETIMPORT                        R23 K36 [UDim.new]
      236 LOADN                            R24 0
      237 GETTABLEKS                       R25 R8 K41 ["Right"]
      239 CALL                             R23 2 1
      240 SETTABLEKS                       R23 R22 K32 ["PaddingRight"]
      242 CALL                             R20 2 1
      243 MOVE                             R19 R20
      244 GETIMPORT                        R20 K11 [UDim2.fromScale]
      246 LOADN                            R21 1
      247 LOADN                            R22 1
      248 CALL                             R20 2 1
      249 JUMPIFNOT                        R6 ; [+1]
      250 MOVE                             R20 R9
      251 GETUPVAL                         R21 0
      252 GETTABLEKS                       R21 R21 K27 ["createElement"]
      254 ORK                              R22 R15 K42 ["Frame"]
      255 NEWTABLE                         R23 16 0
      257 SETTABLEKS                       R5 R23 K4 ["Active"]
      259 SETTABLEKS                       R6 R23 K5 ["AutomaticSize"]
      261 LOADN                            R24 1
      262 SETTABLEKS                       R24 R23 K43 ["BackgroundTransparency"]
      264 SETTABLEKS                       R9 R23 K8 ["Size"]
      266 GETTABLEKS                       R24 R1 K44 ["SizeConstraint"]
      268 SETTABLEKS                       R24 R23 K44 ["SizeConstraint"]
      270 SETTABLEKS                       R10 R23 K12 ["Position"]
      272 SETTABLEKS                       R13 R23 K15 ["LayoutOrder"]
      274 SETTABLEKS                       R11 R23 K13 ["AnchorPoint"]
      276 SETTABLEKS                       R12 R23 K14 ["ZIndex"]
      278 SETTABLEKS                       R14 R23 K16 ["Visible"]
      280 GETUPVAL                         R24 0
      281 GETTABLEKS                       R24 R24 K45 ["Ref"]
      283 SETTABLE                         R16 R23 R24
      284 GETUPVAL                         R24 0
      285 GETTABLEKS                       R24 R24 K46 ["Change"]
      287 GETTABLEKS                       R24 R24 K47 ["AbsoluteSize"]
      289 GETUPVAL                         R26 0
      290 GETTABLEKS                       R26 R26 K46 ["Change"]
      292 GETTABLEKS                       R26 R26 K47 ["AbsoluteSize"]
      294 GETTABLE                         R25 R1 R26
      295 SETTABLE                         R25 R23 R24
      296 GETUPVAL                         R24 0
      297 GETTABLEKS                       R24 R24 K46 ["Change"]
      299 GETTABLEKS                       R24 R24 K48 ["AbsolutePosition"]
      301 GETUPVAL                         R26 0
      302 GETTABLEKS                       R26 R26 K46 ["Change"]
      304 GETTABLEKS                       R26 R26 K48 ["AbsolutePosition"]
      306 GETTABLE                         R25 R1 R26
      307 SETTABLE                         R25 R23 R24
      308 DUPTABLE                         R24 K51 [{"Margin", "Decoration", "Contents"}]
      309 SETTABLEKS                       R19 R24 K7 ["Margin"]
      311 MOVE                             R25 R2
      312 JUMPIFNOT                        R25 ; [+14]
      313 GETUPVAL                         R25 0
      314 GETTABLEKS                       R25 R25 K27 ["createElement"]
      316 MOVE                             R26 R2
      317 DUPTABLE                         R27 K55 [{"Style", "StyleModifier", "ImageColor3"}]
      318 SETTABLEKS                       R3 R27 K52 ["Style"]
      320 SETTABLEKS                       R4 R27 K53 ["StyleModifier"]
      322 GETTABLEKS                       R28 R1 K54 ["ImageColor3"]
      324 SETTABLEKS                       R28 R27 K54 ["ImageColor3"]
      326 CALL                             R25 2 1
      327 SETTABLEKS                       R25 R24 K49 ["Decoration"]
      329 GETUPVAL                         R25 0
      330 GETTABLEKS                       R25 R25 K27 ["createElement"]
      332 LOADK                            R26 K42 ["Frame"]
      333 DUPTABLE                         R27 K58 [{["ClipsDescendants"], ["BackgroundTransparency"] = 1, ["Size"], ["ZIndex"] = 2}]
      334 SETTABLEKS                       R17 R27 K20 ["ClipsDescendants"]
      336 SETTABLEKS                       R20 R27 K8 ["Size"]
      338 MOVE                             R28 R18
      339 CALL                             R25 3 1
      340 SETTABLEKS                       R25 R24 K50 ["Contents"]
      342 CALL                             R21 3 -1
      343 RETURN                           R21 -1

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
       18 GETTABLEKS                       R3 R0 K8 ["Util"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["Immutable"]
       23 GETIMPORT                        R4 K6 [require]
       25 GETTABLEKS                       R5 R0 K8 ["Util"]
       27 GETTABLEKS                       R5 R5 K10 ["Typecheck"]
       29 CALL                             R4 1 1
       30 GETIMPORT                        R5 K6 [require]
       32 GETTABLEKS                       R6 R0 K11 ["Wrappers"]
       34 GETTABLEKS                       R6 R6 K12 ["withForwardRef"]
       36 CALL                             R5 1 1
       37 GETTABLEKS                       R6 R1 K13 ["PureComponent"]
       39 LOADK                            R8 K14 ["Container"]
       40 NAMECALL                         R6 R6 K15 ["extend"]
       42 CALL                             R6 2 1
       43 GETTABLEKS                       R7 R4 K16 ["wrap"]
       45 MOVE                             R8 R6
       46 GETIMPORT                        R9 K1 [script]
       48 CALL                             R7 2 0
       49 DUPCLOSURE                       R7 K17 [PROTO_0]
       50 CAPTURE                          VAL R1
       51 CAPTURE                          VAL R3
       52 SETTABLEKS                       R7 R6 K18 ["render"]
       54 MOVE                             R7 R5
       55 MOVE                             R8 R6
       56 CALL                             R7 1 -1
       57 RETURN                           R7 -1
