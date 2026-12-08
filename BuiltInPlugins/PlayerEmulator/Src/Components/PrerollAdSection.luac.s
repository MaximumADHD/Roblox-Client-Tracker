PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["get"]
        3 CALL                             R1 0 1
        4 DUPTABLE                         R4 K2 [{"prerollAdEnabled"}]
        5 SETTABLEKS                       R1 R4 K1 ["prerollAdEnabled"]
        7 NAMECALL                         R2 R0 K3 ["setState"]
        9 CALL                             R2 2 0
       10 GETUPVAL                         R2 1
       11 CALL                             R2 0 1
       12 JUMPIF                           R2 ; [+14]
       13 GETTABLEKS                       R2 R0 K4 ["props"]
       15 GETTABLEKS                       R2 R2 K5 ["Plugin"]
       17 NAMECALL                         R2 R2 K0 ["get"]
       19 CALL                             R2 1 1
       20 GETUPVAL                         R5 2
       21 GETTABLEKS                       R5 R5 K6 ["PREROLL_AD_ENABLED_SETTING_KEY"]
       23 MOVE                             R6 R1
       24 NAMECALL                         R3 R2 K7 ["SetSetting"]
       26 CALL                             R3 3 0
       27 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["choose"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 MOVE                             R4 R0
        6 CALL                             R1 3 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Plugin"]
        4 NAMECALL                         R1 R1 K2 ["get"]
        6 CALL                             R1 1 1
        7 DUPTABLE                         R2 K4 [{"prerollAdEnabled"}]
        8 GETUPVAL                         R4 0
        9 CALL                             R4 0 1
       10 JUMPIFNOT                        R4 ; [+5]
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K2 ["get"]
       14 CALL                             R3 0 1
       15 JUMP                             ; [+10]
       16 GETUPVAL                         R6 2
       17 GETTABLEKS                       R6 R6 K5 ["PREROLL_AD_ENABLED_SETTING_KEY"]
       19 NAMECALL                         R4 R1 K6 ["GetSetting"]
       21 CALL                             R4 2 1
       22 JUMPIFEQKB                       R4 TRUE ; [+2]
       24 LOADB                            R3 0 +1
       25 LOADB                            R3 1
       26 SETTABLEKS                       R3 R2 K3 ["prerollAdEnabled"]
       28 SETTABLEKS                       R2 R0 K7 ["state"]
       30 NEWTABLE                         R2 0 0
       32 SETTABLEKS                       R2 R0 K8 ["signalTokens"]
       34 GETUPVAL                         R2 0
       35 CALL                             R2 0 1
       36 JUMPIFNOT                        R2 ; [+6]
       37 NEWCLOSURE                       R2 P0
       38 CAPTURE                          UPVAL U3
       39 CAPTURE                          VAL R1
       40 CAPTURE                          UPVAL U1
       41 SETTABLEKS                       R2 R0 K9 ["onToggleClicked"]
       43 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["onPrerollAdEnabledChanged"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getChangedSignal"]
        3 CALL                             R1 0 1
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          VAL R0
        6 NAMECALL                         R1 R1 K1 ["Connect"]
        8 CALL                             R1 2 1
        9 GETTABLEKS                       R3 R0 K2 ["signalTokens"]
       11 FASTCALL2                        TABLE_INSERT R3 R1 ; [+4]
       13 MOVE                             R4 R1
       14 GETIMPORT                        R2 K5 [table.insert]
       16 CALL                             R2 2 0
       17 GETUPVAL                         R2 1
       18 CALL                             R2 0 1
       19 JUMPIF                           R2 ; [+8]
       20 GETUPVAL                         R2 0
       21 GETTABLEKS                       R2 R2 K6 ["set"]
       23 GETTABLEKS                       R3 R0 K7 ["state"]
       25 GETTABLEKS                       R3 R3 K8 ["prerollAdEnabled"]
       27 CALL                             R2 1 0
       28 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["signalTokens"]
        2 LOADNIL                          R2
        3 LOADNIL                          R3
        4 FORGPREP                         R1
        5 NAMECALL                         R6 R5 K1 ["Disconnect"]
        7 CALL                             R6 1 0
        8 FORGLOOP                         R1 2 ; [-4]
       10 NEWTABLE                         R1 0 0
       12 SETTABLEKS                       R1 R0 K0 ["signalTokens"]
       14 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K3 ["createElement"]
        9 LOADK                            R5 K4 ["Frame"]
       10 DUPTABLE                         R6 K12 [{["AutomaticSize"], ["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"]}]
       11 GETIMPORT                        R7 K15 [Enum.AutomaticSize.Y]
       13 SETTABLEKS                       R7 R6 K5 ["AutomaticSize"]
       15 GETIMPORT                        R7 K18 [UDim2.new]
       17 LOADN                            R8 1
       18 LOADN                            R9 0
       19 LOADN                            R10 0
       20 GETTABLEKS                       R11 R2 K19 ["TOGGLE_BUTTON_HEIGHT"]
       22 CALL                             R7 4 1
       23 SETTABLEKS                       R7 R6 K6 ["Size"]
       25 GETTABLEKS                       R7 R1 K11 ["LayoutOrder"]
       27 SETTABLEKS                       R7 R6 K11 ["LayoutOrder"]
       29 DUPTABLE                         R7 K23 [{"Layout", "Label", "Toggle"}]
       30 GETUPVAL                         R8 0
       31 GETTABLEKS                       R8 R8 K3 ["createElement"]
       33 LOADK                            R9 K24 ["UIListLayout"]
       34 DUPTABLE                         R10 K29 [{"HorizontalFlex", "SortOrder", "FillDirection", "VerticalAlignment"}]
       35 GETIMPORT                        R11 K32 [Enum.UIFlexAlignment.SpaceBetween]
       37 SETTABLEKS                       R11 R10 K25 ["HorizontalFlex"]
       39 GETIMPORT                        R11 K33 [Enum.SortOrder.LayoutOrder]
       41 SETTABLEKS                       R11 R10 K26 ["SortOrder"]
       43 GETIMPORT                        R11 K35 [Enum.FillDirection.Horizontal]
       45 SETTABLEKS                       R11 R10 K27 ["FillDirection"]
       47 GETIMPORT                        R11 K37 [Enum.VerticalAlignment.Center]
       49 SETTABLEKS                       R11 R10 K28 ["VerticalAlignment"]
       51 CALL                             R8 2 1
       52 SETTABLEKS                       R8 R7 K20 ["Layout"]
       54 GETUPVAL                         R8 0
       55 GETTABLEKS                       R8 R8 K3 ["createElement"]
       57 GETUPVAL                         R9 1
       58 DUPTABLE                         R10 K43 [{["AutomaticSize"], ["Text"], ["TextXAlignment"], ["TextWrapped"] = True, ["TextTruncate"], ["LayoutOrder"] = 1}]
       59 GETIMPORT                        R11 K45 [Enum.AutomaticSize.XY]
       61 SETTABLEKS                       R11 R10 K5 ["AutomaticSize"]
       63 LOADK                            R13 K46 ["PrerollAdSection"]
       64 LOADK                            R14 K47 ["LabelText"]
       65 NAMECALL                         R11 R3 K48 ["getText"]
       67 CALL                             R11 3 1
       68 SETTABLEKS                       R11 R10 K38 ["Text"]
       70 GETIMPORT                        R11 K50 [Enum.TextXAlignment.Left]
       72 SETTABLEKS                       R11 R10 K39 ["TextXAlignment"]
       74 GETIMPORT                        R11 K52 [Enum.TextTruncate.SplitWord]
       76 SETTABLEKS                       R11 R10 K42 ["TextTruncate"]
       78 DUPTABLE                         R11 K54 [{"FlexItem"}]
       79 GETUPVAL                         R12 0
       80 GETTABLEKS                       R12 R12 K3 ["createElement"]
       82 LOADK                            R13 K55 ["UIFlexItem"]
       83 DUPTABLE                         R14 K57 [{"FlexMode"}]
       84 GETIMPORT                        R15 K60 [Enum.UIFlexMode.Shrink]
       86 SETTABLEKS                       R15 R14 K56 ["FlexMode"]
       88 CALL                             R12 2 1
       89 SETTABLEKS                       R12 R11 K53 ["FlexItem"]
       91 CALL                             R8 3 1
       92 SETTABLEKS                       R8 R7 K21 ["Label"]
       94 GETUPVAL                         R8 0
       95 GETTABLEKS                       R8 R8 K3 ["createElement"]
       97 GETUPVAL                         R9 2
       98 DUPTABLE                         R10 K64 [{["OnClick"], ["Selected"], ["LayoutOrder"] = 2}]
       99 GETUPVAL                         R12 3
      100 CALL                             R12 0 1
      101 JUMPIFNOT                        R12 ; [+3]
      102 GETTABLEKS                       R11 R0 K65 ["onToggleClicked"]
      104 JUMP                             ; [+3]
      105 GETUPVAL                         R11 4
      106 GETTABLEKS                       R11 R11 K66 ["set"]
      108 SETTABLEKS                       R11 R10 K61 ["OnClick"]
      110 GETTABLEKS                       R11 R0 K67 ["state"]
      112 GETTABLEKS                       R11 R11 K68 ["prerollAdEnabled"]
      114 SETTABLEKS                       R11 R10 K62 ["Selected"]
      116 CALL                             R8 2 1
      117 SETTABLEKS                       R8 R7 K22 ["Toggle"]
      119 CALL                             R4 3 -1
      120 RETURN                           R4 -1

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
       27 GETIMPORT                        R5 K4 [require]
       29 GETTABLEKS                       R6 R0 K10 ["Src"]
       31 GETTABLEKS                       R6 R6 K11 ["Util"]
       33 GETTABLEKS                       R6 R6 K12 ["Constants"]
       35 CALL                             R5 1 1
       36 GETIMPORT                        R6 K4 [require]
       38 GETTABLEKS                       R7 R0 K10 ["Src"]
       40 GETTABLEKS                       R7 R7 K11 ["Util"]
       42 GETTABLEKS                       R7 R7 K13 ["PrerollAdEnabledProperty"]
       44 CALL                             R6 1 1
       45 GETIMPORT                        R7 K4 [require]
       47 GETTABLEKS                       R8 R0 K10 ["Src"]
       49 GETTABLEKS                       R8 R8 K11 ["Util"]
       51 GETTABLEKS                       R8 R8 K14 ["PrerollAdPreference"]
       53 CALL                             R7 1 1
       54 GETIMPORT                        R8 K4 [require]
       56 GETTABLEKS                       R9 R0 K10 ["Src"]
       58 GETTABLEKS                       R9 R9 K15 ["Flags"]
       60 GETTABLEKS                       R9 R9 K16 ["getFFlagPlayerEmulatorPrerollAdDefaultOn"]
       62 CALL                             R8 1 1
       63 GETTABLEKS                       R9 R2 K17 ["UI"]
       65 GETTABLEKS                       R10 R9 K18 ["ToggleButton"]
       67 GETTABLEKS                       R11 R9 K19 ["TextLabel"]
       69 GETTABLEKS                       R12 R1 K20 ["PureComponent"]
       71 LOADK                            R14 K21 ["PrerollAdSection"]
       72 NAMECALL                         R12 R12 K22 ["extend"]
       74 CALL                             R12 2 1
       75 DUPCLOSURE                       R13 K23 [PROTO_0]
       76 CAPTURE                          VAL R6
       77 CAPTURE                          VAL R8
       78 CAPTURE                          VAL R5
       79 SETTABLEKS                       R13 R12 K24 ["onPrerollAdEnabledChanged"]
       81 DUPCLOSURE                       R13 K25 [PROTO_2]
       82 CAPTURE                          VAL R8
       83 CAPTURE                          VAL R6
       84 CAPTURE                          VAL R5
       85 CAPTURE                          VAL R7
       86 SETTABLEKS                       R13 R12 K26 ["init"]
       88 DUPCLOSURE                       R13 K27 [PROTO_4]
       89 CAPTURE                          VAL R6
       90 CAPTURE                          VAL R8
       91 SETTABLEKS                       R13 R12 K28 ["didMount"]
       93 DUPCLOSURE                       R13 K29 [PROTO_5]
       94 SETTABLEKS                       R13 R12 K30 ["willUnmount"]
       96 DUPCLOSURE                       R13 K31 [PROTO_6]
       97 CAPTURE                          VAL R1
       98 CAPTURE                          VAL R11
       99 CAPTURE                          VAL R10
      100 CAPTURE                          VAL R8
      101 CAPTURE                          VAL R6
      102 SETTABLEKS                       R13 R12 K32 ["render"]
      104 MOVE                             R13 R4
      105 DUPTABLE                         R14 K36 [{"Stylizer", "Localization", "Plugin"}]
      106 GETTABLEKS                       R15 R3 K33 ["Stylizer"]
      108 SETTABLEKS                       R15 R14 K33 ["Stylizer"]
      110 GETTABLEKS                       R15 R3 K34 ["Localization"]
      112 SETTABLEKS                       R15 R14 K34 ["Localization"]
      114 GETTABLEKS                       R15 R3 K35 ["Plugin"]
      116 SETTABLEKS                       R15 R14 K35 ["Plugin"]
      118 CALL                             R13 1 1
      119 MOVE                             R14 R12
      120 CALL                             R13 1 1
      121 MOVE                             R12 R13
      122 RETURN                           R12 1
