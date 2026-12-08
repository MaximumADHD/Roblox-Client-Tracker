PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Localization"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["createElement"]
        7 LOADK                            R4 K3 ["Frame"]
        8 DUPTABLE                         R5 K6 [{"BackgroundColor3", "Size"}]
        9 GETTABLEKS                       R7 R1 K7 ["Stylizer"]
       11 GETUPVAL                         R8 1
       12 GETTABLEKS                       R8 R8 K8 ["MainBackground"]
       14 GETTABLE                         R6 R7 R8
       15 SETTABLEKS                       R6 R5 K4 ["BackgroundColor3"]
       17 GETIMPORT                        R6 K11 [UDim2.fromScale]
       19 LOADN                            R7 1
       20 LOADN                            R8 1
       21 CALL                             R6 2 1
       22 SETTABLEKS                       R6 R5 K5 ["Size"]
       24 DUPTABLE                         R6 K15 [{"UIPadding", "Form", "Button"}]
       25 GETUPVAL                         R7 0
       26 GETTABLEKS                       R7 R7 K2 ["createElement"]
       28 LOADK                            R8 K12 ["UIPadding"]
       29 DUPTABLE                         R9 K20 [{"PaddingBottom", "PaddingLeft", "PaddingRight", "PaddingTop"}]
       30 GETIMPORT                        R10 K23 [UDim.new]
       32 LOADN                            R11 0
       33 GETUPVAL                         R12 2
       34 GETTABLEKS                       R12 R12 K24 ["Padding"]
       36 CALL                             R10 2 1
       37 SETTABLEKS                       R10 R9 K16 ["PaddingBottom"]
       39 GETIMPORT                        R10 K23 [UDim.new]
       41 LOADN                            R11 0
       42 GETUPVAL                         R12 2
       43 GETTABLEKS                       R12 R12 K24 ["Padding"]
       45 CALL                             R10 2 1
       46 SETTABLEKS                       R10 R9 K17 ["PaddingLeft"]
       48 GETIMPORT                        R10 K23 [UDim.new]
       50 LOADN                            R11 0
       51 GETUPVAL                         R12 2
       52 GETTABLEKS                       R12 R12 K24 ["Padding"]
       54 CALL                             R10 2 1
       55 SETTABLEKS                       R10 R9 K18 ["PaddingRight"]
       57 GETIMPORT                        R10 K23 [UDim.new]
       59 LOADN                            R11 0
       60 GETUPVAL                         R12 2
       61 GETTABLEKS                       R12 R12 K24 ["Padding"]
       63 CALL                             R10 2 1
       64 SETTABLEKS                       R10 R9 K19 ["PaddingTop"]
       66 CALL                             R7 2 1
       67 SETTABLEKS                       R7 R6 K12 ["UIPadding"]
       69 GETUPVAL                         R7 0
       70 GETTABLEKS                       R7 R7 K2 ["createElement"]
       72 GETUPVAL                         R8 3
       73 DUPTABLE                         R9 K34 [{["Expansion"], ["ExpandByDefault"] = True, ["Items"], ["LabelWidth"], ["LabelHeight"] = 32, ["OnExpansionChange"], ["OnChange"], ["Size"]}]
       74 GETTABLEKS                       R10 R1 K25 ["Expansion"]
       76 SETTABLEKS                       R10 R9 K25 ["Expansion"]
       78 GETTABLEKS                       R10 R1 K28 ["Items"]
       80 SETTABLEKS                       R10 R9 K28 ["Items"]
       82 GETIMPORT                        R10 K23 [UDim.new]
       84 LOADN                            R11 0
       85 LOADN                            R12 150
       86 CALL                             R10 2 1
       87 SETTABLEKS                       R10 R9 K29 ["LabelWidth"]
       89 GETTABLEKS                       R10 R1 K35 ["onExpansionChange"]
       91 SETTABLEKS                       R10 R9 K32 ["OnExpansionChange"]
       93 GETTABLEKS                       R10 R1 K36 ["onChange"]
       95 SETTABLEKS                       R10 R9 K33 ["OnChange"]
       97 GETIMPORT                        R10 K37 [UDim2.new]
       99 LOADN                            R11 1
      100 LOADN                            R12 0
      101 LOADN                            R13 1
      102 LOADN                            R16 30
      103 GETUPVAL                         R17 2
      104 GETTABLEKS                       R17 R17 K24 ["Padding"]
      106 ADD                              R15 R16 R17
      107 MINUS                            R14 R15
      108 CALL                             R10 4 1
      109 SETTABLEKS                       R10 R9 K5 ["Size"]
      111 CALL                             R7 2 1
      112 SETTABLEKS                       R7 R6 K13 ["Form"]
      114 GETUPVAL                         R7 0
      115 GETTABLEKS                       R7 R7 K2 ["createElement"]
      117 GETUPVAL                         R8 4
      118 DUPTABLE                         R9 K45 [{["Text"], ["Style"] = "RoundPrimary", ["TextSize"] = 24, ["Size"], ["Position"], ["OnClick"]}]
      119 LOADK                            R12 K46 ["Plugin"]
      120 LOADK                            R13 K47 ["NextButton"]
      121 NAMECALL                         R10 R2 K48 ["getText"]
      123 CALL                             R10 3 1
      124 SETTABLEKS                       R10 R9 K38 ["Text"]
      126 GETIMPORT                        R10 K37 [UDim2.new]
      128 LOADN                            R11 1
      129 LOADN                            R12 0
      130 LOADN                            R13 0
      131 LOADN                            R14 30
      132 CALL                             R10 4 1
      133 SETTABLEKS                       R10 R9 K5 ["Size"]
      135 GETIMPORT                        R10 K37 [UDim2.new]
      137 LOADN                            R11 0
      138 LOADN                            R12 0
      139 LOADN                            R13 1
      140 LOADN                            R14 -30
      141 CALL                             R10 4 1
      142 SETTABLEKS                       R10 R9 K43 ["Position"]
      144 GETTABLEKS                       R10 R1 K49 ["onSubmit"]
      146 SETTABLEKS                       R10 R9 K44 ["OnClick"]
      148 CALL                             R7 2 1
      149 SETTABLEKS                       R7 R6 K14 ["Button"]
      151 CALL                             R3 3 -1
      152 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["DynamicHeadExportTool"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["ContextServices"]
       23 GETTABLEKS                       R4 R2 K10 ["UI"]
       25 GETTABLEKS                       R4 R4 K11 ["Button"]
       27 GETTABLEKS                       R5 R2 K10 ["UI"]
       29 GETTABLEKS                       R5 R5 K12 ["Form"]
       31 GETTABLEKS                       R6 R2 K13 ["Style"]
       33 GETTABLEKS                       R6 R6 K14 ["StyleKey"]
       35 GETIMPORT                        R7 K5 [require]
       37 GETTABLEKS                       R8 R0 K15 ["Src"]
       39 GETTABLEKS                       R8 R8 K16 ["Constants"]
       41 CALL                             R7 1 1
       42 GETTABLEKS                       R8 R1 K17 ["PureComponent"]
       44 LOADK                            R10 K18 ["FormScreen"]
       45 NAMECALL                         R8 R8 K19 ["extend"]
       47 CALL                             R8 2 1
       48 DUPCLOSURE                       R9 K20 [PROTO_0]
       49 CAPTURE                          VAL R1
       50 CAPTURE                          VAL R6
       51 CAPTURE                          VAL R7
       52 CAPTURE                          VAL R5
       53 CAPTURE                          VAL R4
       54 SETTABLEKS                       R9 R8 K21 ["render"]
       56 GETTABLEKS                       R9 R3 K22 ["withContext"]
       58 DUPTABLE                         R10 K25 [{"Localization", "Stylizer"}]
       59 GETTABLEKS                       R11 R3 K23 ["Localization"]
       61 SETTABLEKS                       R11 R10 K23 ["Localization"]
       63 GETTABLEKS                       R11 R3 K24 ["Stylizer"]
       65 SETTABLEKS                       R11 R10 K24 ["Stylizer"]
       67 CALL                             R9 1 1
       68 MOVE                             R10 R8
       69 CALL                             R9 1 1
       70 MOVE                             R8 R9
       71 RETURN                           R8 1
