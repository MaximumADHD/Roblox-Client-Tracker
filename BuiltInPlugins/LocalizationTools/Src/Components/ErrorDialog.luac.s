PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["OkCallback"]
        8 GETTABLEKS                       R5 R1 K4 ["Text"]
       10 GETUPVAL                         R6 0
       11 GETTABLEKS                       R6 R6 K5 ["createElement"]
       13 GETUPVAL                         R7 1
       14 DUPTABLE                         R8 K15 [{["AutomaticSize"], ["Layout"], ["HorizontalAlignment"], ["BackgroundTransparency"] = 0, ["BackgroundColor3"], ["Size"], ["Spacing"] = 15}]
       15 GETIMPORT                        R9 K18 [Enum.AutomaticSize.Y]
       17 SETTABLEKS                       R9 R8 K6 ["AutomaticSize"]
       19 GETIMPORT                        R9 K21 [Enum.FillDirection.Vertical]
       21 SETTABLEKS                       R9 R8 K7 ["Layout"]
       23 GETIMPORT                        R9 K23 [Enum.HorizontalAlignment.Center]
       25 SETTABLEKS                       R9 R8 K8 ["HorizontalAlignment"]
       27 GETTABLEKS                       R9 R2 K24 ["MainBackground"]
       29 SETTABLEKS                       R9 R8 K11 ["BackgroundColor3"]
       31 GETIMPORT                        R9 K27 [UDim2.fromScale]
       33 LOADN                            R10 1
       34 LOADN                            R11 1
       35 CALL                             R9 2 1
       36 SETTABLEKS                       R9 R8 K12 ["Size"]
       38 DUPTABLE                         R9 K30 [{"Message", "Confirm"}]
       39 GETUPVAL                         R10 0
       40 GETTABLEKS                       R10 R10 K5 ["createElement"]
       42 GETUPVAL                         R11 2
       43 DUPTABLE                         R12 K37 [{["TextXAlignment"], ["BackgroundTransparency"] = 1, ["Text"], ["Size"], ["AutomaticSize"], ["TextWrapped"] = True, ["TextColor3"], ["LayoutOrder"] = 1}]
       44 GETIMPORT                        R13 K39 [Enum.TextXAlignment.Left]
       46 SETTABLEKS                       R13 R12 K31 ["TextXAlignment"]
       48 SETTABLEKS                       R5 R12 K4 ["Text"]
       50 GETIMPORT                        R13 K41 [UDim2.fromOffset]
       52 LOADN                            R14 400
       53 LOADN                            R15 0
       54 CALL                             R13 2 1
       55 SETTABLEKS                       R13 R12 K12 ["Size"]
       57 GETIMPORT                        R13 K18 [Enum.AutomaticSize.Y]
       59 SETTABLEKS                       R13 R12 K6 ["AutomaticSize"]
       61 GETTABLEKS                       R13 R2 K42 ["ErrorText"]
       63 SETTABLEKS                       R13 R12 K35 ["TextColor3"]
       65 CALL                             R10 2 1
       66 SETTABLEKS                       R10 R9 K28 ["Message"]
       68 GETUPVAL                         R10 0
       69 GETTABLEKS                       R10 R10 K5 ["createElement"]
       71 GETUPVAL                         R11 3
       72 DUPTABLE                         R12 K48 [{["LayoutOrder"] = 2, ["OnClick"], ["Position"], ["Size"], ["Style"] = "PrimeTextButton", ["Text"]}]
       73 SETTABLEKS                       R4 R12 K44 ["OnClick"]
       75 GETIMPORT                        R13 K50 [UDim2.new]
       77 LOADK                            R14 K51 [0.5]
       78 LOADK                            R15 K51 [0.5]
       79 LOADN                            R16 0
       80 LOADN                            R17 0
       81 CALL                             R13 4 1
       82 SETTABLEKS                       R13 R12 K45 ["Position"]
       84 GETIMPORT                        R13 K41 [UDim2.fromOffset]
       86 GETTABLEKS                       R14 R2 K52 ["ButtonWidth"]
       88 GETTABLEKS                       R15 R2 K53 ["ButtonHeight"]
       90 CALL                             R13 2 1
       91 SETTABLEKS                       R13 R12 K12 ["Size"]
       93 LOADK                            R15 K54 ["UploadDialogContent"]
       94 LOADK                            R16 K55 ["ConfirmButton"]
       95 NAMECALL                         R13 R3 K56 ["getText"]
       97 CALL                             R13 3 1
       98 SETTABLEKS                       R13 R12 K4 ["Text"]
      100 NEWTABLE                         R13 0 1
      102 GETUPVAL                         R14 0
      103 GETTABLEKS                       R14 R14 K5 ["createElement"]
      105 GETUPVAL                         R15 4
      106 DUPTABLE                         R16 K59 [{["Cursor"] = "PointingHand"}]
      107 CALL                             R14 2 -1
      108 SETLIST                          R13 R14 -1 [1]
      110 CALL                             R10 3 1
      111 SETTABLEKS                       R10 R9 K29 ["Confirm"]
      113 CALL                             R6 3 -1
      114 RETURN                           R6 -1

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
       39 LOADK                            R12 K16 ["ErrorDialog"]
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
