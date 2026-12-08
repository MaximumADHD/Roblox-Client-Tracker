PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["AbsoluteSize"]
        2 GETTABLEKS                       R1 R1 K1 ["X"]
        4 GETUPVAL                         R2 0
        5 DUPTABLE                         R4 K3 [{"maxChildWidth"}]
        6 SETTABLEKS                       R1 R4 K2 ["maxChildWidth"]
        8 NAMECALL                         R2 R2 K4 ["setState"]
       10 CALL                             R2 2 0
       11 RETURN                           R0 0

PROTO_1:
        0 DUPTABLE                         R1 K2 [{[1] = 0}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          VAL R0
        5 SETTABLEKS                       R1 R0 K4 ["updateSize"]
        7 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["interface"]
        5 DUPTABLE                         R4 K4 [{"content", "onLinkClicked"}]
        6 GETUPVAL                         R5 0
        7 GETTABLEKS                       R5 R5 K1 ["interface"]
        9 DUPTABLE                         R6 K8 [{"TextLine1", "TextLine2", "LinkText"}]
       10 GETUPVAL                         R7 0
       11 GETTABLEKS                       R7 R7 K9 ["string"]
       13 SETTABLEKS                       R7 R6 K5 ["TextLine1"]
       15 GETUPVAL                         R7 0
       16 GETTABLEKS                       R7 R7 K9 ["string"]
       18 SETTABLEKS                       R7 R6 K6 ["TextLine2"]
       20 GETUPVAL                         R7 0
       21 GETTABLEKS                       R7 R7 K9 ["string"]
       23 SETTABLEKS                       R7 R6 K7 ["LinkText"]
       25 CALL                             R5 1 1
       26 SETTABLEKS                       R5 R4 K2 ["content"]
       28 GETUPVAL                         R5 0
       29 GETTABLEKS                       R5 R5 K10 ["callback"]
       31 SETTABLEKS                       R5 R4 K3 ["onLinkClicked"]
       33 CALL                             R3 1 1
       34 MOVE                             R4 R1
       35 CALL                             R3 1 -1
       36 FASTCALL                         ASSERT ; [+2]
       37 GETIMPORT                        R2 K12 [assert]
       39 CALL                             R2 -1 0
       40 GETTABLEKS                       R2 R1 K13 ["Stylizer"]
       42 GETUPVAL                         R3 1
       43 GETTABLEKS                       R3 R3 K14 ["FONT_SIZE_MEDIUM"]
       45 GETTABLEKS                       R4 R1 K2 ["content"]
       47 GETTABLEKS                       R5 R1 K15 ["Position"]
       49 JUMPIF                           R5 ; [+7]
       50 GETIMPORT                        R5 K18 [UDim2.new]
       52 LOADN                            R6 0
       53 LOADN                            R7 0
       54 LOADN                            R8 0
       55 LOADN                            R9 0
       56 CALL                             R5 4 1
       57 GETTABLEKS                       R7 R1 K20 ["ZIndex"]
       59 ORK                              R6 R7 K19 [0]
       60 GETTABLEKS                       R8 R1 K21 ["Visible"]
       62 JUMPIFEQKNIL                     R8 ; [+4]
       64 GETTABLEKS                       R7 R1 K21 ["Visible"]
       66 JUMPIF                           R7 ; [+6]
       67 GETTABLEKS                       R8 R1 K21 ["Visible"]
       69 JUMPIFEQKNIL                     R8 ; [+2]
       71 LOADB                            R7 0 +1
       72 LOADB                            R7 1
       73 GETTABLEKS                       R8 R2 K22 ["infoBanner"]
       75 DUPTABLE                         R9 K28 [{["TextProps"], ["LinkPlaceholder"] = "{link}", ["LinkText"], ["OnLinkClicked"], ["MaxWidth"]}]
       76 DUPTABLE                         R10 K39 [{["TextColor"], ["BackgroundTransparency"] = 1, ["Font"], ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["TextWrapped"] = True, ["ClipsDescendants"] = True}]
       77 GETTABLEKS                       R11 R8 K40 ["textColor"]
       79 SETTABLEKS                       R11 R10 K29 ["TextColor"]
       81 GETUPVAL                         R11 1
       82 GETTABLEKS                       R11 R11 K41 ["FONT"]
       84 SETTABLEKS                       R11 R10 K32 ["Font"]
       86 SETTABLEKS                       R3 R10 K33 ["TextSize"]
       88 GETIMPORT                        R11 K44 [Enum.TextXAlignment.Center]
       90 SETTABLEKS                       R11 R10 K34 ["TextXAlignment"]
       92 GETIMPORT                        R11 K45 [Enum.TextYAlignment.Center]
       94 SETTABLEKS                       R11 R10 K35 ["TextYAlignment"]
       96 SETTABLEKS                       R10 R9 K23 ["TextProps"]
       98 GETTABLEKS                       R10 R4 K7 ["LinkText"]
      100 SETTABLEKS                       R10 R9 K7 ["LinkText"]
      102 GETTABLEKS                       R10 R1 K3 ["onLinkClicked"]
      104 SETTABLEKS                       R10 R9 K26 ["OnLinkClicked"]
      106 GETTABLEKS                       R10 R0 K46 ["state"]
      108 GETTABLEKS                       R10 R10 K47 ["maxChildWidth"]
      110 SETTABLEKS                       R10 R9 K27 ["MaxWidth"]
      112 GETUPVAL                         R10 2
      113 GETTABLEKS                       R10 R10 K48 ["createElement"]
      115 LOADK                            R11 K49 ["Frame"]
      116 NEWTABLE                         R12 8 0
      118 SETTABLEKS                       R5 R12 K15 ["Position"]
      120 GETIMPORT                        R13 K51 [UDim2.fromScale]
      122 LOADN                            R14 1
      123 LOADN                            R15 1
      124 CALL                             R13 2 1
      125 SETTABLEKS                       R13 R12 K52 ["Size"]
      127 LOADN                            R13 1
      128 SETTABLEKS                       R13 R12 K30 ["BackgroundTransparency"]
      130 SETTABLEKS                       R6 R12 K20 ["ZIndex"]
      132 SETTABLEKS                       R7 R12 K21 ["Visible"]
      134 GETUPVAL                         R13 2
      135 GETTABLEKS                       R13 R13 K53 ["Change"]
      137 GETTABLEKS                       R13 R13 K54 ["AbsoluteSize"]
      139 GETTABLEKS                       R14 R0 K55 ["updateSize"]
      141 SETTABLE                         R14 R12 R13
      142 DUPTABLE                         R13 K57 [{"Layout", "TextLine1", "TextLine2"}]
      143 GETUPVAL                         R14 2
      144 GETTABLEKS                       R14 R14 K48 ["createElement"]
      146 LOADK                            R15 K58 ["UIListLayout"]
      147 DUPTABLE                         R16 K62 [{"SortOrder", "FillDirection", "HorizontalAlignment"}]
      148 GETIMPORT                        R17 K64 [Enum.SortOrder.LayoutOrder]
      150 SETTABLEKS                       R17 R16 K59 ["SortOrder"]
      152 GETIMPORT                        R17 K66 [Enum.FillDirection.Vertical]
      154 SETTABLEKS                       R17 R16 K60 ["FillDirection"]
      156 GETIMPORT                        R17 K67 [Enum.HorizontalAlignment.Center]
      158 SETTABLEKS                       R17 R16 K61 ["HorizontalAlignment"]
      160 CALL                             R14 2 1
      161 SETTABLEKS                       R14 R13 K56 ["Layout"]
      163 GETUPVAL                         R14 2
      164 GETTABLEKS                       R14 R14 K48 ["createElement"]
      166 GETUPVAL                         R15 3
      167 GETUPVAL                         R16 4
      168 GETTABLEKS                       R16 R16 K68 ["Dictionary"]
      170 GETTABLEKS                       R16 R16 K69 ["join"]
      172 DUPTABLE                         R17 K71 [{["Text"], ["LayoutOrder"] = 1}]
      173 GETTABLEKS                       R18 R4 K5 ["TextLine1"]
      175 SETTABLEKS                       R18 R17 K70 ["Text"]
      177 MOVE                             R18 R9
      178 CALL                             R16 2 -1
      179 CALL                             R14 -1 1
      180 SETTABLEKS                       R14 R13 K5 ["TextLine1"]
      182 GETUPVAL                         R14 2
      183 GETTABLEKS                       R14 R14 K48 ["createElement"]
      185 GETUPVAL                         R15 3
      186 GETUPVAL                         R16 4
      187 GETTABLEKS                       R16 R16 K68 ["Dictionary"]
      189 GETTABLEKS                       R16 R16 K69 ["join"]
      191 DUPTABLE                         R17 K73 [{["Text"], ["LayoutOrder"] = 2}]
      192 GETTABLEKS                       R18 R4 K6 ["TextLine2"]
      194 SETTABLEKS                       R18 R17 K70 ["Text"]
      196 MOVE                             R18 R9
      197 CALL                             R16 2 -1
      198 CALL                             R14 -1 1
      199 SETTABLEKS                       R14 R13 K6 ["TextLine2"]
      201 CALL                             R10 3 -1
      202 RETURN                           R10 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R1 R0 K3 ["Packages"]
       11 GETIMPORT                        R2 K5 [require]
       13 GETTABLEKS                       R3 R1 K6 ["Roact"]
       15 CALL                             R2 1 1
       16 GETIMPORT                        R3 K5 [require]
       18 GETTABLEKS                       R4 R1 K7 ["Cryo"]
       20 CALL                             R3 1 1
       21 GETIMPORT                        R4 K5 [require]
       23 GETTABLEKS                       R5 R1 K8 ["Framework"]
       25 CALL                             R4 1 1
       26 GETTABLEKS                       R4 R4 K9 ["Util"]
       28 GETTABLEKS                       R4 R4 K10 ["Typecheck"]
       30 GETTABLEKS                       R4 R4 K11 ["t"]
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R0 K12 ["Src"]
       36 GETTABLEKS                       R6 R6 K9 ["Util"]
       38 GETTABLEKS                       R6 R6 K13 ["Constants"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K5 [require]
       43 GETTABLEKS                       R7 R1 K8 ["Framework"]
       45 CALL                             R6 1 1
       46 GETTABLEKS                       R6 R6 K14 ["UI"]
       48 GETTABLEKS                       R6 R6 K15 ["TextWithInlineLink"]
       50 GETIMPORT                        R7 K5 [require]
       52 GETTABLEKS                       R8 R1 K8 ["Framework"]
       54 CALL                             R7 1 1
       55 GETTABLEKS                       R8 R7 K16 ["ContextServices"]
       57 GETTABLEKS                       R9 R8 K17 ["withContext"]
       59 GETTABLEKS                       R10 R2 K18 ["PureComponent"]
       61 LOADK                            R12 K19 ["NoResultsDetail"]
       62 NAMECALL                         R10 R10 K20 ["extend"]
       64 CALL                             R10 2 1
       65 DUPCLOSURE                       R11 K21 [PROTO_1]
       66 SETTABLEKS                       R11 R10 K22 ["init"]
       68 DUPCLOSURE                       R11 K23 [PROTO_2]
       69 CAPTURE                          VAL R4
       70 CAPTURE                          VAL R5
       71 CAPTURE                          VAL R2
       72 CAPTURE                          VAL R6
       73 CAPTURE                          VAL R3
       74 SETTABLEKS                       R11 R10 K24 ["render"]
       76 MOVE                             R11 R9
       77 DUPTABLE                         R12 K26 [{"Stylizer"}]
       78 GETTABLEKS                       R13 R8 K25 ["Stylizer"]
       80 SETTABLEKS                       R13 R12 K25 ["Stylizer"]
       82 CALL                             R11 1 1
       83 MOVE                             R12 R10
       84 CALL                             R11 1 1
       85 MOVE                             R10 R11
       86 RETURN                           R10 1
