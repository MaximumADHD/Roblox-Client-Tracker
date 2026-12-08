PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["CancelCallback"]
        8 GETTABLEKS                       R5 R1 K4 ["OkCallback"]
       10 GETTABLEKS                       R6 R1 K5 ["Text"]
       12 GETUPVAL                         R7 0
       13 GETTABLEKS                       R7 R7 K6 ["createElement"]
       15 GETUPVAL                         R8 1
       16 DUPTABLE                         R9 K16 [{["AutomaticSize"], ["Layout"], ["HorizontalAlignment"], ["BackgroundTransparency"] = 0, ["BackgroundColor3"], ["Size"], ["Spacing"] = 15}]
       17 GETIMPORT                        R10 K19 [Enum.AutomaticSize.Y]
       19 SETTABLEKS                       R10 R9 K7 ["AutomaticSize"]
       21 GETIMPORT                        R10 K22 [Enum.FillDirection.Vertical]
       23 SETTABLEKS                       R10 R9 K8 ["Layout"]
       25 GETIMPORT                        R10 K24 [Enum.HorizontalAlignment.Center]
       27 SETTABLEKS                       R10 R9 K9 ["HorizontalAlignment"]
       29 GETTABLEKS                       R10 R2 K25 ["MainBackground"]
       31 SETTABLEKS                       R10 R9 K12 ["BackgroundColor3"]
       33 GETIMPORT                        R10 K28 [UDim2.fromScale]
       35 LOADN                            R11 1
       36 LOADN                            R12 1
       37 CALL                             R10 2 1
       38 SETTABLEKS                       R10 R9 K13 ["Size"]
       40 DUPTABLE                         R10 K31 [{"Message", "Buttons"}]
       41 GETUPVAL                         R11 0
       42 GETTABLEKS                       R11 R11 K6 ["createElement"]
       44 GETUPVAL                         R12 2
       45 DUPTABLE                         R13 K38 [{["TextXAlignment"], ["BackgroundTransparency"] = 1, ["Text"], ["Size"], ["AutomaticSize"], ["TextWrapped"] = True, ["TextColor3"], ["LayoutOrder"] = 1}]
       46 GETIMPORT                        R14 K40 [Enum.TextXAlignment.Left]
       48 SETTABLEKS                       R14 R13 K32 ["TextXAlignment"]
       50 SETTABLEKS                       R6 R13 K5 ["Text"]
       52 GETIMPORT                        R14 K42 [UDim2.fromOffset]
       54 LOADN                            R15 400
       55 LOADN                            R16 0
       56 CALL                             R14 2 1
       57 SETTABLEKS                       R14 R13 K13 ["Size"]
       59 GETIMPORT                        R14 K19 [Enum.AutomaticSize.Y]
       61 SETTABLEKS                       R14 R13 K7 ["AutomaticSize"]
       63 GETTABLEKS                       R14 R2 K43 ["WarningText"]
       65 SETTABLEKS                       R14 R13 K36 ["TextColor3"]
       67 CALL                             R11 2 1
       68 SETTABLEKS                       R11 R10 K29 ["Message"]
       70 GETUPVAL                         R11 0
       71 GETTABLEKS                       R11 R11 K6 ["createElement"]
       73 GETUPVAL                         R12 1
       74 DUPTABLE                         R13 K46 [{["AutomaticSize"], ["Layout"], ["HorizontalAlignment"], ["BackgroundTransparency"] = 0, ["BackgroundColor3"], ["Size"], ["Spacing"] = 40, ["LayoutOrder"] = 2}]
       75 GETIMPORT                        R14 K19 [Enum.AutomaticSize.Y]
       77 SETTABLEKS                       R14 R13 K7 ["AutomaticSize"]
       79 GETIMPORT                        R14 K48 [Enum.FillDirection.Horizontal]
       81 SETTABLEKS                       R14 R13 K8 ["Layout"]
       83 GETIMPORT                        R14 K24 [Enum.HorizontalAlignment.Center]
       85 SETTABLEKS                       R14 R13 K9 ["HorizontalAlignment"]
       87 GETTABLEKS                       R14 R2 K25 ["MainBackground"]
       89 SETTABLEKS                       R14 R13 K12 ["BackgroundColor3"]
       91 GETIMPORT                        R14 K28 [UDim2.fromScale]
       93 LOADN                            R15 1
       94 LOADN                            R16 0
       95 CALL                             R14 2 1
       96 SETTABLEKS                       R14 R13 K13 ["Size"]
       98 DUPTABLE                         R14 K51 [{"Confirm", "Cancel"}]
       99 GETUPVAL                         R15 0
      100 GETTABLEKS                       R15 R15 K6 ["createElement"]
      102 GETUPVAL                         R16 3
      103 DUPTABLE                         R17 K55 [{["LayoutOrder"] = 1, ["OnClick"], ["Size"], ["Style"] = "PrimeTextButton", ["Text"]}]
      104 SETTABLEKS                       R5 R17 K52 ["OnClick"]
      106 GETIMPORT                        R18 K42 [UDim2.fromOffset]
      108 GETTABLEKS                       R19 R2 K56 ["ButtonWidth"]
      110 GETTABLEKS                       R20 R2 K57 ["ButtonHeight"]
      112 CALL                             R18 2 1
      113 SETTABLEKS                       R18 R17 K13 ["Size"]
      115 LOADK                            R20 K58 ["UploadDialogContent"]
      116 LOADK                            R21 K59 ["ConfirmButton"]
      117 NAMECALL                         R18 R3 K60 ["getText"]
      119 CALL                             R18 3 1
      120 SETTABLEKS                       R18 R17 K5 ["Text"]
      122 NEWTABLE                         R18 0 1
      124 GETUPVAL                         R19 0
      125 GETTABLEKS                       R19 R19 K6 ["createElement"]
      127 GETUPVAL                         R20 4
      128 DUPTABLE                         R21 K63 [{["Cursor"] = "PointingHand"}]
      129 CALL                             R19 2 -1
      130 SETLIST                          R18 R19 -1 [1]
      132 CALL                             R15 3 1
      133 SETTABLEKS                       R15 R14 K49 ["Confirm"]
      135 GETUPVAL                         R15 0
      136 GETTABLEKS                       R15 R15 K6 ["createElement"]
      138 GETUPVAL                         R16 3
      139 DUPTABLE                         R17 K65 [{["LayoutOrder"] = 2, ["OnClick"], ["Size"], ["Style"] = "TextButton", ["Text"]}]
      140 SETTABLEKS                       R4 R17 K52 ["OnClick"]
      142 GETIMPORT                        R18 K42 [UDim2.fromOffset]
      144 GETTABLEKS                       R19 R2 K56 ["ButtonWidth"]
      146 GETTABLEKS                       R20 R2 K57 ["ButtonHeight"]
      148 CALL                             R18 2 1
      149 SETTABLEKS                       R18 R17 K13 ["Size"]
      151 LOADK                            R20 K58 ["UploadDialogContent"]
      152 LOADK                            R21 K66 ["CancelButton"]
      153 NAMECALL                         R18 R3 K60 ["getText"]
      155 CALL                             R18 3 1
      156 SETTABLEKS                       R18 R17 K5 ["Text"]
      158 NEWTABLE                         R18 0 1
      160 GETUPVAL                         R19 0
      161 GETTABLEKS                       R19 R19 K6 ["createElement"]
      163 GETUPVAL                         R20 4
      164 DUPTABLE                         R21 K63 [{["Cursor"] = "PointingHand"}]
      165 CALL                             R19 2 -1
      166 SETLIST                          R18 R19 -1 [1]
      168 CALL                             R15 3 1
      169 SETTABLEKS                       R15 R14 K50 ["Cancel"]
      171 CALL                             R11 3 1
      172 SETTABLEKS                       R11 R10 K30 ["Buttons"]
      174 CALL                             R7 3 -1
      175 RETURN                           R7 -1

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
       29 GETTABLEKS                       R6 R5 K11 ["Button"]
       31 GETTABLEKS                       R7 R5 K12 ["HoverArea"]
       33 GETTABLEKS                       R8 R5 K13 ["TextLabel"]
       35 GETTABLEKS                       R9 R5 K14 ["Pane"]
       37 GETTABLEKS                       R10 R1 K15 ["PureComponent"]
       39 LOADK                            R12 K16 ["WarningDialog"]
       40 NAMECALL                         R10 R10 K17 ["extend"]
       42 CALL                             R10 2 1
       43 DUPCLOSURE                       R11 K18 [PROTO_0]
       44 CAPTURE                          VAL R1
       45 CAPTURE                          VAL R9
       46 CAPTURE                          VAL R8
       47 CAPTURE                          VAL R6
       48 CAPTURE                          VAL R7
       49 SETTABLEKS                       R11 R10 K19 ["render"]
       51 MOVE                             R11 R4
       52 DUPTABLE                         R12 K22 [{"Stylizer", "Localization"}]
       53 GETTABLEKS                       R13 R3 K20 ["Stylizer"]
       55 SETTABLEKS                       R13 R12 K20 ["Stylizer"]
       57 GETTABLEKS                       R13 R3 K21 ["Localization"]
       59 SETTABLEKS                       R13 R12 K21 ["Localization"]
       61 CALL                             R11 1 1
       62 MOVE                             R12 R10
       63 CALL                             R11 1 1
       64 MOVE                             R10 R11
       65 RETURN                           R10 1
