PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["descriptionRef"]
        3 GETTABLEKS                       R0 R0 K1 ["current"]
        5 JUMPIF                           R0 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R1 0
        8 DUPTABLE                         R3 K3 [{"descriptionWidth"}]
        9 GETTABLEKS                       R4 R0 K4 ["AbsoluteSize"]
       11 GETTABLEKS                       R4 R4 K5 ["X"]
       13 SETTABLEKS                       R4 R3 K2 ["descriptionWidth"]
       15 NAMECALL                         R1 R1 K6 ["setState"]
       17 CALL                             R1 2 0
       18 RETURN                           R0 0

PROTO_1:
        0 DUPTABLE                         R1 K2 [{[1] = 0}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K4 ["createRef"]
        6 CALL                             R1 0 1
        7 SETTABLEKS                       R1 R0 K5 ["descriptionRef"]
        9 NEWCLOSURE                       R1 P0
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R1 R0 K6 ["onResize"]
       13 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETUPVAL                         R4 0
        5 GETTABLEKS                       R4 R4 K2 ["Children"]
        7 GETTABLE                         R3 R1 R4
        8 GETTABLEKS                       R3 R3 K3 ["TeachingCallout"]
       10 GETTABLEKS                       R4 R0 K4 ["state"]
       12 GETTABLEKS                       R4 R4 K5 ["descriptionWidth"]
       14 GETTABLEKS                       R5 R1 K6 ["Description"]
       16 GETTABLEKS                       R6 R1 K7 ["Disabled"]
       18 GETTABLEKS                       R7 R1 K8 ["LayoutOrder"]
       20 GETTABLEKS                       R8 R1 K9 ["Selected"]
       22 GETTABLEKS                       R9 R1 K10 ["Title"]
       24 GETTABLEKS                       R10 R1 K11 ["OnClick"]
       26 GETTABLEKS                       R11 R1 K12 ["LinkProps"]
       28 GETUPVAL                         R12 1
       29 GETTABLEKS                       R12 R12 K13 ["new"]
       31 CALL                             R12 0 1
       32 GETUPVAL                         R13 0
       33 GETTABLEKS                       R13 R13 K14 ["createElement"]
       35 GETUPVAL                         R14 2
       36 DUPTABLE                         R15 K15 [{"LayoutOrder", "Title"}]
       37 SETTABLEKS                       R7 R15 K8 ["LayoutOrder"]
       39 SETTABLEKS                       R9 R15 K10 ["Title"]
       41 DUPTABLE                         R16 K19 [{"ToggleButton", "Description", "LinkText", "DescriptionWidth"}]
       42 GETUPVAL                         R17 0
       43 GETTABLEKS                       R17 R17 K14 ["createElement"]
       45 GETUPVAL                         R18 3
       46 DUPTABLE                         R19 K21 [{"Disabled", "Selected", "LayoutOrder", "OnClick", "Size"}]
       47 SETTABLEKS                       R6 R19 K7 ["Disabled"]
       49 SETTABLEKS                       R8 R19 K9 ["Selected"]
       51 NAMECALL                         R20 R12 K22 ["getNextOrder"]
       53 CALL                             R20 1 1
       54 SETTABLEKS                       R20 R19 K8 ["LayoutOrder"]
       56 SETTABLEKS                       R10 R19 K11 ["OnClick"]
       58 GETIMPORT                        R20 K25 [UDim2.fromOffset]
       60 LOADN                            R21 40
       61 LOADN                            R22 24
       62 CALL                             R20 2 1
       63 SETTABLEKS                       R20 R19 K20 ["Size"]
       65 DUPTABLE                         R20 K26 [{"TeachingCallout"}]
       66 SETTABLEKS                       R3 R20 K3 ["TeachingCallout"]
       68 CALL                             R17 3 1
       69 SETTABLEKS                       R17 R16 K16 ["ToggleButton"]
       71 GETTABLEKS                       R17 R1 K6 ["Description"]
       73 JUMPIFNOT                        R17 ; [+44]
       74 GETUPVAL                         R17 0
       75 GETTABLEKS                       R17 R17 K14 ["createElement"]
       77 GETUPVAL                         R18 4
       78 DUPTABLE                         R19 K40 [{["BackgroundTransparency"] = 1, ["LayoutOrder"], ["TextTransparency"], ["TextXAlignment"], ["TextYAlignment"], ["Text"], ["TextWrapped"] = True, ["width"], ["Font"], ["TextSize"] = 16, ["TextColor3"]}]
       79 NAMECALL                         R20 R12 K22 ["getNextOrder"]
       81 CALL                             R20 1 1
       82 SETTABLEKS                       R20 R19 K8 ["LayoutOrder"]
       84 GETTABLEKS                       R21 R1 K7 ["Disabled"]
       86 JUMPIFNOT                        R21 ; [+2]
       87 LOADK                            R20 K41 [0.5]
       88 JUMP                             ; [+1]
       89 LOADN                            R20 0
       90 SETTABLEKS                       R20 R19 K29 ["TextTransparency"]
       92 GETIMPORT                        R20 K44 [Enum.TextXAlignment.Left]
       94 SETTABLEKS                       R20 R19 K30 ["TextXAlignment"]
       96 GETIMPORT                        R20 K46 [Enum.TextYAlignment.Top]
       98 SETTABLEKS                       R20 R19 K31 ["TextYAlignment"]
      100 SETTABLEKS                       R5 R19 K32 ["Text"]
      102 GETIMPORT                        R20 K48 [UDim.new]
      104 LOADN                            R21 0
      105 MOVE                             R22 R4
      106 CALL                             R20 2 1
      107 SETTABLEKS                       R20 R19 K35 ["width"]
      109 GETIMPORT                        R20 K50 [Enum.Font.SourceSans]
      111 SETTABLEKS                       R20 R19 K36 ["Font"]
      113 GETTABLEKS                       R20 R2 K51 ["dimmerTextColor"]
      115 SETTABLEKS                       R20 R19 K39 ["TextColor3"]
      117 CALL                             R17 2 1
      118 SETTABLEKS                       R17 R16 K6 ["Description"]
      120 GETTABLEKS                       R17 R1 K12 ["LinkProps"]
      122 JUMPIFNOT                        R17 ; [+62]
      123 GETUPVAL                         R17 0
      124 GETTABLEKS                       R17 R17 K14 ["createElement"]
      126 GETUPVAL                         R18 5
      127 GETUPVAL                         R19 6
      128 GETTABLEKS                       R19 R19 K52 ["Dictionary"]
      130 GETTABLEKS                       R19 R19 K53 ["join"]
      132 MOVE                             R20 R11
      133 DUPTABLE                         R21 K59 [{["LinkPlaceholder"] = "[link]", ["MaxWidth"], ["LayoutOrder"], ["TextProps"], ["HorizontalAlignment"]}]
      134 GETUPVAL                         R23 7
      135 CALL                             R23 0 1
      136 JUMPIFNOT                        R23 ; [+8]
      137 LOADN                            R23 1
      138 FASTCALL2                        MATH_MAX R23 R4 ; [+4]
      140 MOVE                             R24 R4
      141 GETIMPORT                        R22 K62 [math.max]
      143 CALL                             R22 2 1
      144 JUMP                             ; [+10]
      145 GETTABLEKS                       R24 R2 K63 ["textWithInlineLink"]
      147 GETTABLEKS                       R24 R24 K64 ["maxWidth"]
      149 FASTCALL2                        MATH_MAX R4 R24 ; [+4]
      151 MOVE                             R23 R4
      152 GETIMPORT                        R22 K62 [math.max]
      154 CALL                             R22 2 1
      155 SETTABLEKS                       R22 R21 K56 ["MaxWidth"]
      157 NAMECALL                         R22 R12 K22 ["getNextOrder"]
      159 CALL                             R22 1 1
      160 SETTABLEKS                       R22 R21 K8 ["LayoutOrder"]
      162 GETUPVAL                         R22 6
      163 GETTABLEKS                       R22 R22 K52 ["Dictionary"]
      165 GETTABLEKS                       R22 R22 K53 ["join"]
      167 GETTABLEKS                       R23 R2 K65 ["fontStyle"]
      169 GETTABLEKS                       R23 R23 K66 ["Subtext"]
      171 DUPTABLE                         R24 K67 [{["BackgroundTransparency"] = 1, ["TextXAlignment"]}]
      172 GETIMPORT                        R25 K44 [Enum.TextXAlignment.Left]
      174 SETTABLEKS                       R25 R24 K30 ["TextXAlignment"]
      176 CALL                             R22 2 1
      177 SETTABLEKS                       R22 R21 K57 ["TextProps"]
      179 GETIMPORT                        R22 K68 [Enum.HorizontalAlignment.Left]
      181 SETTABLEKS                       R22 R21 K58 ["HorizontalAlignment"]
      183 CALL                             R19 2 -1
      184 CALL                             R17 -1 1
      185 SETTABLEKS                       R17 R16 K17 ["LinkText"]
      187 GETUPVAL                         R17 0
      188 GETTABLEKS                       R17 R17 K14 ["createElement"]
      190 LOADK                            R18 K69 ["Frame"]
      191 NEWTABLE                         R19 8 0
      193 LOADN                            R20 1
      194 SETTABLEKS                       R20 R19 K27 ["BackgroundTransparency"]
      196 NAMECALL                         R20 R12 K22 ["getNextOrder"]
      198 CALL                             R20 1 1
      199 SETTABLEKS                       R20 R19 K8 ["LayoutOrder"]
      201 GETIMPORT                        R20 K71 [UDim2.fromScale]
      203 LOADN                            R21 1
      204 LOADN                            R22 0
      205 CALL                             R20 2 1
      206 SETTABLEKS                       R20 R19 K20 ["Size"]
      208 GETUPVAL                         R20 0
      209 GETTABLEKS                       R20 R20 K72 ["Ref"]
      211 GETTABLEKS                       R21 R0 K73 ["descriptionRef"]
      213 SETTABLE                         R21 R19 R20
      214 GETUPVAL                         R20 0
      215 GETTABLEKS                       R20 R20 K74 ["Change"]
      217 GETTABLEKS                       R20 R20 K75 ["AbsoluteSize"]
      219 GETTABLEKS                       R21 R0 K76 ["onResize"]
      221 SETTABLE                         R21 R19 R20
      222 CALL                             R17 2 1
      223 SETTABLEKS                       R17 R16 K18 ["DescriptionWidth"]
      225 CALL                             R13 3 -1
      226 RETURN                           R13 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K7 ["Src"]
       20 GETTABLEKS                       R3 R3 K8 ["Flags"]
       22 GETTABLEKS                       R3 R3 K9 ["getFFlagSTUDIOPLAT45990FixCompactPublishLayout"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K5 ["Packages"]
       29 GETTABLEKS                       R4 R4 K10 ["Cryo"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K4 [require]
       34 GETTABLEKS                       R5 R0 K5 ["Packages"]
       36 GETTABLEKS                       R5 R5 K11 ["FitFrame"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K4 [require]
       41 GETTABLEKS                       R6 R0 K5 ["Packages"]
       43 GETTABLEKS                       R6 R6 K12 ["Framework"]
       45 CALL                             R5 1 1
       46 GETTABLEKS                       R6 R5 K13 ["ContextServices"]
       48 GETTABLEKS                       R7 R6 K14 ["withContext"]
       50 GETTABLEKS                       R8 R5 K15 ["UI"]
       52 GETTABLEKS                       R9 R8 K16 ["TitledFrame"]
       54 GETTABLEKS                       R10 R8 K17 ["ToggleButton"]
       56 GETTABLEKS                       R11 R8 K18 ["TextWithInlineLink"]
       58 GETTABLEKS                       R12 R4 K19 ["FitTextLabel"]
       60 GETTABLEKS                       R13 R5 K20 ["Util"]
       62 GETTABLEKS                       R13 R13 K21 ["LayoutOrderIterator"]
       64 GETTABLEKS                       R14 R1 K22 ["PureComponent"]
       66 LOADK                            R16 K23 ["ToggleButtonWithTitle"]
       67 NAMECALL                         R14 R14 K24 ["extend"]
       69 CALL                             R14 2 1
       70 DUPCLOSURE                       R15 K25 [PROTO_1]
       71 CAPTURE                          VAL R1
       72 SETTABLEKS                       R15 R14 K26 ["init"]
       74 DUPCLOSURE                       R15 K27 [PROTO_2]
       75 CAPTURE                          VAL R1
       76 CAPTURE                          VAL R13
       77 CAPTURE                          VAL R9
       78 CAPTURE                          VAL R10
       79 CAPTURE                          VAL R12
       80 CAPTURE                          VAL R11
       81 CAPTURE                          VAL R3
       82 CAPTURE                          VAL R2
       83 SETTABLEKS                       R15 R14 K28 ["render"]
       85 MOVE                             R15 R7
       86 DUPTABLE                         R16 K30 [{"Stylizer"}]
       87 GETTABLEKS                       R17 R6 K29 ["Stylizer"]
       89 SETTABLEKS                       R17 R16 K29 ["Stylizer"]
       91 CALL                             R15 1 1
       92 MOVE                             R16 R14
       93 CALL                             R15 1 1
       94 MOVE                             R14 R15
       95 RETURN                           R14 1
