PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["ToggleCallback"]
        3 GETUPVAL                         R2 1
        4 NOT                              R1 R2
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Title"]
        4 GETTABLEKS                       R3 R1 K2 ["LayoutOrder"]
        6 GETTABLEKS                       R4 R1 K3 ["DeleteLocal"]
        8 GETTABLEKS                       R5 R1 K4 ["Localization"]
       10 GETUPVAL                         R6 0
       11 GETTABLEKS                       R6 R6 K5 ["new"]
       13 CALL                             R6 0 1
       14 GETUPVAL                         R7 0
       15 GETTABLEKS                       R7 R7 K5 ["new"]
       17 CALL                             R7 0 1
       18 GETUPVAL                         R8 1
       19 GETTABLEKS                       R8 R8 K6 ["createElement"]
       21 GETUPVAL                         R9 2
       22 GETTABLEKS                       R9 R9 K7 ["View"]
       24 DUPTABLE                         R10 K10 [{["tag"] = "row align-x-left align-y-top auto-xy", ["LayoutOrder"]}]
       25 SETTABLEKS                       R3 R10 K2 ["LayoutOrder"]
       27 DUPTABLE                         R11 K13 [{"TitleLabel", "RightColumn"}]
       28 GETUPVAL                         R12 1
       29 GETTABLEKS                       R12 R12 K6 ["createElement"]
       31 GETUPVAL                         R13 2
       32 GETTABLEKS                       R13 R13 K14 ["Text"]
       34 DUPTABLE                         R14 K17 [{["tag"] = "text-title-small text-align-x-left text-align-y-top content-emphasis", ["Text"], ["Size"], ["LayoutOrder"]}]
       35 SETTABLEKS                       R2 R14 K14 ["Text"]
       37 GETIMPORT                        R15 K20 [UDim2.fromOffset]
       39 GETUPVAL                         R16 3
       40 GETTABLEKS                       R16 R16 K21 ["TITLE_GUTTER_WIDTH"]
       42 LOADN                            R17 0
       43 CALL                             R15 2 1
       44 SETTABLEKS                       R15 R14 K16 ["Size"]
       46 NAMECALL                         R15 R6 K22 ["getNextOrder"]
       48 CALL                             R15 1 1
       49 SETTABLEKS                       R15 R14 K2 ["LayoutOrder"]
       51 CALL                             R12 2 1
       52 SETTABLEKS                       R12 R11 K11 ["TitleLabel"]
       54 GETUPVAL                         R12 1
       55 GETTABLEKS                       R12 R12 K6 ["createElement"]
       57 GETUPVAL                         R13 2
       58 GETTABLEKS                       R13 R13 K7 ["View"]
       60 DUPTABLE                         R14 K24 [{["tag"] = "col align-x-left align-y-top gap-small size-full-0 auto-y", ["LayoutOrder"], ["Size"]}]
       61 NAMECALL                         R15 R6 K22 ["getNextOrder"]
       63 CALL                             R15 1 1
       64 SETTABLEKS                       R15 R14 K2 ["LayoutOrder"]
       66 GETIMPORT                        R15 K25 [UDim2.new]
       68 LOADN                            R16 1
       69 GETUPVAL                         R18 3
       70 GETTABLEKS                       R18 R18 K21 ["TITLE_GUTTER_WIDTH"]
       72 MINUS                            R17 R18
       73 LOADN                            R18 0
       74 LOADN                            R19 0
       75 CALL                             R15 4 1
       76 SETTABLEKS                       R15 R14 K16 ["Size"]
       78 DUPTABLE                         R15 K28 [{"Toggle", "TipsLabel"}]
       79 GETUPVAL                         R16 1
       80 GETTABLEKS                       R16 R16 K6 ["createElement"]
       82 GETUPVAL                         R17 2
       83 GETTABLEKS                       R17 R17 K26 ["Toggle"]
       85 DUPTABLE                         R18 K34 [{["label"] = "", ["isChecked"], ["onActivated"], ["LayoutOrder"], ["size"]}]
       86 SETTABLEKS                       R4 R18 K31 ["isChecked"]
       88 NEWCLOSURE                       R19 P0
       89 CAPTURE                          VAL R1
       90 CAPTURE                          VAL R4
       91 SETTABLEKS                       R19 R18 K32 ["onActivated"]
       93 NAMECALL                         R19 R7 K22 ["getNextOrder"]
       95 CALL                             R19 1 1
       96 SETTABLEKS                       R19 R18 K2 ["LayoutOrder"]
       98 GETUPVAL                         R19 2
       99 GETTABLEKS                       R19 R19 K35 ["Enums"]
      101 GETTABLEKS                       R19 R19 K36 ["InputSize"]
      103 GETTABLEKS                       R19 R19 K37 ["Medium"]
      105 SETTABLEKS                       R19 R18 K33 ["size"]
      107 CALL                             R16 2 1
      108 SETTABLEKS                       R16 R15 K26 ["Toggle"]
      110 GETUPVAL                         R16 1
      111 GETTABLEKS                       R16 R16 K6 ["createElement"]
      113 GETUPVAL                         R17 2
      114 GETTABLEKS                       R17 R17 K14 ["Text"]
      116 DUPTABLE                         R18 K39 [{["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted", ["Text"], ["LayoutOrder"]}]
      117 LOADK                            R21 K40 ["AssetConfigDeleteLocal"]
      118 LOADK                            R22 K41 ["InformationText"]
      119 NAMECALL                         R19 R5 K42 ["getText"]
      121 CALL                             R19 3 1
      122 SETTABLEKS                       R19 R18 K14 ["Text"]
      124 NAMECALL                         R19 R7 K22 ["getNextOrder"]
      126 CALL                             R19 1 1
      127 SETTABLEKS                       R19 R18 K2 ["LayoutOrder"]
      129 CALL                             R16 2 1
      130 SETTABLEKS                       R16 R15 K27 ["TipsLabel"]
      132 CALL                             R12 3 1
      133 SETTABLEKS                       R12 R11 K12 ["RightColumn"]
      135 CALL                             R8 3 -1
      136 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["React"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Roact"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["Framework"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETTABLEKS                       R6 R1 K10 ["Foundation"]
       28 CALL                             R5 1 1
       29 GETTABLEKS                       R6 R4 K11 ["ContextServices"]
       31 GETTABLEKS                       R7 R6 K12 ["withContext"]
       33 GETTABLEKS                       R8 R0 K13 ["Src"]
       35 GETTABLEKS                       R8 R8 K14 ["Util"]
       37 GETIMPORT                        R9 K6 [require]
       39 GETTABLEKS                       R10 R8 K15 ["AssetConfigConstants"]
       41 CALL                             R9 1 1
       42 GETIMPORT                        R10 K6 [require]
       44 GETTABLEKS                       R11 R8 K16 ["LayoutOrderIterator"]
       46 CALL                             R10 1 1
       47 GETTABLEKS                       R11 R3 K17 ["PureComponent"]
       49 LOADK                            R13 K18 ["ConfigDeleteLocal"]
       50 NAMECALL                         R11 R11 K19 ["extend"]
       52 CALL                             R11 2 1
       53 DUPCLOSURE                       R12 K20 [PROTO_1]
       54 CAPTURE                          VAL R10
       55 CAPTURE                          VAL R2
       56 CAPTURE                          VAL R5
       57 CAPTURE                          VAL R9
       58 SETTABLEKS                       R12 R11 K21 ["render"]
       60 MOVE                             R12 R7
       61 DUPTABLE                         R13 K24 [{"Stylizer", "Localization"}]
       62 GETTABLEKS                       R14 R6 K22 ["Stylizer"]
       64 SETTABLEKS                       R14 R13 K22 ["Stylizer"]
       66 GETTABLEKS                       R14 R6 K23 ["Localization"]
       68 SETTABLEKS                       R14 R13 K23 ["Localization"]
       70 CALL                             R12 1 1
       71 MOVE                             R13 R11
       72 CALL                             R12 1 1
       73 MOVE                             R11 R12
       74 RETURN                           R11 1
