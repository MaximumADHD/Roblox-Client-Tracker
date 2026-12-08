PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 CALL                             R1 0 1
        4 GETTABLEKS                       R2 R0 K1 ["props"]
        6 GETTABLEKS                       R3 R2 K2 ["Stylizer"]
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K3 ["createElement"]
       11 LOADK                            R5 K4 ["Frame"]
       12 DUPTABLE                         R6 K8 [{"Size", "BackgroundColor3", "Position"}]
       13 GETIMPORT                        R7 K11 [UDim2.fromScale]
       15 LOADN                            R8 1
       16 LOADN                            R9 1
       17 CALL                             R7 2 1
       18 SETTABLEKS                       R7 R6 K5 ["Size"]
       20 GETTABLEKS                       R7 R3 K12 ["BackgroundColor"]
       22 SETTABLEKS                       R7 R6 K6 ["BackgroundColor3"]
       24 GETIMPORT                        R7 K13 [UDim2.new]
       26 LOADN                            R8 0
       27 LOADN                            R9 0
       28 LOADN                            R10 0
       29 LOADN                            R11 0
       30 CALL                             R7 4 1
       31 SETTABLEKS                       R7 R6 K7 ["Position"]
       33 DUPTABLE                         R7 K25 [{"Padding", "Layout", "PrerollAdSection", "PrerollAdSeparator", "MainSwitchSection", "Separator", "LanguageSection", "PseudolocalizationSection", "CountryRegionSection", "CustomPolicySwitchSection", "PolicySection"}]
       34 GETUPVAL                         R8 1
       35 GETTABLEKS                       R8 R8 K3 ["createElement"]
       37 LOADK                            R9 K26 ["UIPadding"]
       38 DUPTABLE                         R10 K30 [{"PaddingTop", "PaddingLeft", "PaddingRight"}]
       39 GETTABLEKS                       R11 R3 K31 ["MAINVIEW_PADDING_TOP"]
       41 SETTABLEKS                       R11 R10 K27 ["PaddingTop"]
       43 GETTABLEKS                       R11 R3 K32 ["MAINVIEW_PADDING_LEFT"]
       45 SETTABLEKS                       R11 R10 K28 ["PaddingLeft"]
       47 GETTABLEKS                       R11 R3 K32 ["MAINVIEW_PADDING_LEFT"]
       49 SETTABLEKS                       R11 R10 K29 ["PaddingRight"]
       51 CALL                             R8 2 1
       52 SETTABLEKS                       R8 R7 K14 ["Padding"]
       54 GETUPVAL                         R8 1
       55 GETTABLEKS                       R8 R8 K3 ["createElement"]
       57 LOADK                            R9 K33 ["UIListLayout"]
       58 DUPTABLE                         R10 K36 [{"SortOrder", "FillDirection", "Padding"}]
       59 GETIMPORT                        R11 K39 [Enum.SortOrder.LayoutOrder]
       61 SETTABLEKS                       R11 R10 K34 ["SortOrder"]
       63 GETIMPORT                        R11 K41 [Enum.FillDirection.Vertical]
       65 SETTABLEKS                       R11 R10 K35 ["FillDirection"]
       67 GETTABLEKS                       R11 R3 K42 ["HORIZONTAL_LISTLAYOUT_PADDING"]
       69 SETTABLEKS                       R11 R10 K14 ["Padding"]
       71 CALL                             R8 2 1
       72 SETTABLEKS                       R8 R7 K15 ["Layout"]
       74 GETUPVAL                         R9 2
       75 CALL                             R9 0 1
       76 JUMPIFNOT                        R9 ; [+12]
       77 GETUPVAL                         R8 1
       78 GETTABLEKS                       R8 R8 K3 ["createElement"]
       80 GETUPVAL                         R9 3
       81 DUPTABLE                         R10 K43 [{"LayoutOrder"}]
       82 NAMECALL                         R11 R1 K44 ["getNextOrder"]
       84 CALL                             R11 1 1
       85 SETTABLEKS                       R11 R10 K38 ["LayoutOrder"]
       87 CALL                             R8 2 1
       88 JUMP                             ; [+1]
       89 LOADNIL                          R8
       90 SETTABLEKS                       R8 R7 K16 ["PrerollAdSection"]
       92 GETUPVAL                         R9 2
       93 CALL                             R9 0 1
       94 JUMPIFNOT                        R9 ; [+12]
       95 GETUPVAL                         R8 1
       96 GETTABLEKS                       R8 R8 K3 ["createElement"]
       98 GETUPVAL                         R9 4
       99 DUPTABLE                         R10 K43 [{"LayoutOrder"}]
      100 NAMECALL                         R11 R1 K44 ["getNextOrder"]
      102 CALL                             R11 1 1
      103 SETTABLEKS                       R11 R10 K38 ["LayoutOrder"]
      105 CALL                             R8 2 1
      106 JUMP                             ; [+1]
      107 LOADNIL                          R8
      108 SETTABLEKS                       R8 R7 K17 ["PrerollAdSeparator"]
      110 GETUPVAL                         R8 1
      111 GETTABLEKS                       R8 R8 K3 ["createElement"]
      113 GETUPVAL                         R9 5
      114 DUPTABLE                         R10 K43 [{"LayoutOrder"}]
      115 NAMECALL                         R11 R1 K44 ["getNextOrder"]
      117 CALL                             R11 1 1
      118 SETTABLEKS                       R11 R10 K38 ["LayoutOrder"]
      120 CALL                             R8 2 1
      121 SETTABLEKS                       R8 R7 K18 ["MainSwitchSection"]
      123 GETUPVAL                         R8 1
      124 GETTABLEKS                       R8 R8 K3 ["createElement"]
      126 GETUPVAL                         R9 4
      127 DUPTABLE                         R10 K43 [{"LayoutOrder"}]
      128 NAMECALL                         R11 R1 K44 ["getNextOrder"]
      130 CALL                             R11 1 1
      131 SETTABLEKS                       R11 R10 K38 ["LayoutOrder"]
      133 CALL                             R8 2 1
      134 SETTABLEKS                       R8 R7 K19 ["Separator"]
      136 GETUPVAL                         R8 1
      137 GETTABLEKS                       R8 R8 K3 ["createElement"]
      139 GETUPVAL                         R9 6
      140 DUPTABLE                         R10 K43 [{"LayoutOrder"}]
      141 NAMECALL                         R11 R1 K44 ["getNextOrder"]
      143 CALL                             R11 1 1
      144 SETTABLEKS                       R11 R10 K38 ["LayoutOrder"]
      146 CALL                             R8 2 1
      147 SETTABLEKS                       R8 R7 K20 ["LanguageSection"]
      149 GETUPVAL                         R8 1
      150 GETTABLEKS                       R8 R8 K3 ["createElement"]
      152 GETUPVAL                         R9 7
      153 DUPTABLE                         R10 K43 [{"LayoutOrder"}]
      154 NAMECALL                         R11 R1 K44 ["getNextOrder"]
      156 CALL                             R11 1 1
      157 SETTABLEKS                       R11 R10 K38 ["LayoutOrder"]
      159 CALL                             R8 2 1
      160 SETTABLEKS                       R8 R7 K21 ["PseudolocalizationSection"]
      162 GETUPVAL                         R8 1
      163 GETTABLEKS                       R8 R8 K3 ["createElement"]
      165 GETUPVAL                         R9 8
      166 DUPTABLE                         R10 K43 [{"LayoutOrder"}]
      167 NAMECALL                         R11 R1 K44 ["getNextOrder"]
      169 CALL                             R11 1 1
      170 SETTABLEKS                       R11 R10 K38 ["LayoutOrder"]
      172 CALL                             R8 2 1
      173 SETTABLEKS                       R8 R7 K22 ["CountryRegionSection"]
      175 GETUPVAL                         R8 1
      176 GETTABLEKS                       R8 R8 K3 ["createElement"]
      178 GETUPVAL                         R9 9
      179 DUPTABLE                         R10 K43 [{"LayoutOrder"}]
      180 NAMECALL                         R11 R1 K44 ["getNextOrder"]
      182 CALL                             R11 1 1
      183 SETTABLEKS                       R11 R10 K38 ["LayoutOrder"]
      185 CALL                             R8 2 1
      186 SETTABLEKS                       R8 R7 K23 ["CustomPolicySwitchSection"]
      188 GETUPVAL                         R8 1
      189 GETTABLEKS                       R8 R8 K3 ["createElement"]
      191 GETUPVAL                         R9 10
      192 DUPTABLE                         R10 K43 [{"LayoutOrder"}]
      193 NAMECALL                         R11 R1 K44 ["getNextOrder"]
      195 CALL                             R11 1 1
      196 SETTABLEKS                       R11 R10 K38 ["LayoutOrder"]
      198 CALL                             R8 2 1
      199 SETTABLEKS                       R8 R7 K24 ["PolicySection"]
      201 CALL                             R4 3 -1
      202 RETURN                           R4 -1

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
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Framework"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K8 ["ContextServices"]
       25 GETTABLEKS                       R4 R3 K9 ["withContext"]
       27 GETTABLEKS                       R5 R2 K10 ["UI"]
       29 GETTABLEKS                       R5 R5 K11 ["Separator"]
       31 GETTABLEKS                       R6 R2 K12 ["Util"]
       33 GETTABLEKS                       R6 R6 K13 ["LayoutOrderIterator"]
       35 GETIMPORT                        R7 K4 [require]
       37 GETTABLEKS                       R8 R0 K14 ["Src"]
       39 GETTABLEKS                       R8 R8 K15 ["Components"]
       41 GETTABLEKS                       R8 R8 K16 ["MainSwitchSection"]
       43 CALL                             R7 1 1
       44 GETIMPORT                        R8 K4 [require]
       46 GETTABLEKS                       R9 R0 K14 ["Src"]
       48 GETTABLEKS                       R9 R9 K15 ["Components"]
       50 GETTABLEKS                       R9 R9 K17 ["CustomPolicySwitchSection"]
       52 CALL                             R8 1 1
       53 GETIMPORT                        R9 K4 [require]
       55 GETTABLEKS                       R10 R0 K14 ["Src"]
       57 GETTABLEKS                       R10 R10 K15 ["Components"]
       59 GETTABLEKS                       R10 R10 K18 ["LanguageSection"]
       61 CALL                             R9 1 1
       62 GETIMPORT                        R10 K4 [require]
       64 GETTABLEKS                       R11 R0 K14 ["Src"]
       66 GETTABLEKS                       R11 R11 K15 ["Components"]
       68 GETTABLEKS                       R11 R11 K19 ["PseudolocalizationSection"]
       70 CALL                             R10 1 1
       71 GETIMPORT                        R11 K4 [require]
       73 GETTABLEKS                       R12 R0 K14 ["Src"]
       75 GETTABLEKS                       R12 R12 K15 ["Components"]
       77 GETTABLEKS                       R12 R12 K20 ["CountryRegionSection"]
       79 CALL                             R11 1 1
       80 GETIMPORT                        R12 K4 [require]
       82 GETTABLEKS                       R13 R0 K14 ["Src"]
       84 GETTABLEKS                       R13 R13 K15 ["Components"]
       86 GETTABLEKS                       R13 R13 K21 ["PolicySection"]
       88 CALL                             R12 1 1
       89 GETIMPORT                        R13 K4 [require]
       91 GETTABLEKS                       R14 R0 K14 ["Src"]
       93 GETTABLEKS                       R14 R14 K15 ["Components"]
       95 GETTABLEKS                       R14 R14 K22 ["PrerollAdSection"]
       97 CALL                             R13 1 1
       98 GETIMPORT                        R14 K4 [require]
      100 GETTABLEKS                       R15 R0 K14 ["Src"]
      102 GETTABLEKS                       R15 R15 K23 ["Flags"]
      104 GETTABLEKS                       R15 R15 K24 ["getEngineFeatureStudioPrerollAdSimulation"]
      106 CALL                             R14 1 1
      107 GETTABLEKS                       R15 R1 K25 ["PureComponent"]
      109 LOADK                            R17 K26 ["MainView"]
      110 NAMECALL                         R15 R15 K27 ["extend"]
      112 CALL                             R15 2 1
      113 DUPCLOSURE                       R16 K28 [PROTO_0]
      114 CAPTURE                          VAL R6
      115 CAPTURE                          VAL R1
      116 CAPTURE                          VAL R14
      117 CAPTURE                          VAL R13
      118 CAPTURE                          VAL R5
      119 CAPTURE                          VAL R7
      120 CAPTURE                          VAL R9
      121 CAPTURE                          VAL R10
      122 CAPTURE                          VAL R11
      123 CAPTURE                          VAL R8
      124 CAPTURE                          VAL R12
      125 SETTABLEKS                       R16 R15 K29 ["render"]
      127 MOVE                             R16 R4
      128 DUPTABLE                         R17 K31 [{"Stylizer"}]
      129 GETTABLEKS                       R18 R3 K30 ["Stylizer"]
      131 SETTABLEKS                       R18 R17 K30 ["Stylizer"]
      133 CALL                             R16 1 1
      134 MOVE                             R17 R15
      135 CALL                             R16 1 1
      136 MOVE                             R15 R16
      137 RETURN                           R15 1
