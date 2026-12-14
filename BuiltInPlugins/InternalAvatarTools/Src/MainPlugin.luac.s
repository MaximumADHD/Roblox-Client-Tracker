PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Localization"]
        3 GETTABLEKS                       R2 R2 K1 ["new"]
        5 DUPTABLE                         R3 K6 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "InternalAvatarTools"}]
        6 GETUPVAL                         R4 1
        7 SETTABLEKS                       R4 R3 K2 ["stringResourceTable"]
        9 GETUPVAL                         R4 2
       10 SETTABLEKS                       R4 R3 K3 ["translationResourceTable"]
       12 CALL                             R2 1 1
       13 SETTABLEKS                       R2 R0 K7 ["localization"]
       15 DUPTABLE                         R2 K10 [{["promptExportNonAccessoryOpen"] = False}]
       16 SETTABLEKS                       R2 R0 K11 ["state"]
       18 GETUPVAL                         R3 3
       19 CALL                             R3 0 1
       20 JUMPIFNOT                        R3 ; [+12]
       21 GETUPVAL                         R2 0
       22 GETTABLEKS                       R2 R2 K12 ["Design"]
       24 GETTABLEKS                       R2 R2 K1 ["new"]
       26 GETUPVAL                         R3 4
       27 GETTABLEKS                       R4 R1 K13 ["Plugin"]
       29 GETUPVAL                         R5 5
       30 CALL                             R3 2 -1
       31 CALL                             R2 -1 1
       32 JUMP                             ; [+1]
       33 LOADNIL                          R2
       34 SETTABLEKS                       R2 R0 K14 ["design"]
       36 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+6]
        3 GETUPVAL                         R0 1
        4 DUPTABLE                         R2 K2 [{[1] = True}]
        5 NAMECALL                         R0 R0 K3 ["setState"]
        7 CALL                             R0 2 0
        8 RETURN                           R0 0
        9 GETUPVAL                         R0 2
       10 GETUPVAL                         R1 3
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 2
        4 DUPTABLE                         R2 K2 [{[1] = False}]
        5 NAMECALL                         R0 R0 K3 ["setState"]
        7 CALL                             R0 2 0
        8 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Plugin"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["provide"]
        7 NEWTABLE                         R4 0 5
        9 GETUPVAL                         R5 1
       10 GETTABLEKS                       R5 R5 K3 ["new"]
       12 MOVE                             R6 R2
       13 CALL                             R5 1 1
       14 GETUPVAL                         R6 2
       15 GETTABLEKS                       R6 R6 K3 ["new"]
       17 NAMECALL                         R7 R2 K4 ["getMouse"]
       19 CALL                             R7 1 -1
       20 CALL                             R6 -1 1
       21 GETUPVAL                         R7 3
       22 CALL                             R7 0 1
       23 GETTABLEKS                       R8 R0 K5 ["localization"]
       25 GETTABLEKS                       R9 R0 K6 ["design"]
       27 SETLIST                          R4 R5 5 [1]
       29 DUPTABLE                         R5 K9 [{"Toolbar", "PromptExportNonAccessory"}]
       30 GETUPVAL                         R6 4
       31 GETTABLEKS                       R6 R6 K10 ["createElement"]
       33 GETUPVAL                         R7 5
       34 DUPTABLE                         R8 K12 [{"onExportClicked"}]
       35 NEWCLOSURE                       R9 P0
       36 CAPTURE                          UPVAL U6
       37 CAPTURE                          VAL R0
       38 CAPTURE                          UPVAL U7
       39 CAPTURE                          VAL R2
       40 SETTABLEKS                       R9 R8 K11 ["onExportClicked"]
       42 CALL                             R6 2 1
       43 SETTABLEKS                       R6 R5 K7 ["Toolbar"]
       45 GETTABLEKS                       R6 R0 K13 ["state"]
       47 GETTABLEKS                       R6 R6 K14 ["promptExportNonAccessoryOpen"]
       49 JUMPIFNOT                        R6 ; [+16]
       50 GETUPVAL                         R6 4
       51 GETTABLEKS                       R6 R6 K10 ["createElement"]
       53 GETUPVAL                         R7 8
       54 DUPTABLE                         R8 K17 [{"onConfirm", "onCancel"}]
       55 NEWCLOSURE                       R9 P1
       56 CAPTURE                          UPVAL U7
       57 CAPTURE                          VAL R2
       58 CAPTURE                          VAL R0
       59 SETTABLEKS                       R9 R8 K15 ["onConfirm"]
       61 NEWCLOSURE                       R9 P2
       62 CAPTURE                          VAL R0
       63 SETTABLEKS                       R9 R8 K16 ["onCancel"]
       65 CALL                             R6 2 1
       66 SETTABLEKS                       R6 R5 K8 ["PromptExportNonAccessory"]
       68 CALL                             R3 2 -1
       69 RETURN                           R3 -1

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["design"]
        2 JUMPIFNOT                        R1 ; [+8]
        3 GETTABLEKS                       R1 R0 K0 ["design"]
        5 NAMECALL                         R1 R1 K1 ["destroy"]
        7 CALL                             R1 1 0
        8 LOADNIL                          R1
        9 SETTABLEKS                       R1 R0 K0 ["design"]
       11 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["Packages"]
       11 GETTABLEKS                       R2 R2 K6 ["Roact"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K4 [require]
       16 GETTABLEKS                       R3 R0 K5 ["Packages"]
       18 GETTABLEKS                       R3 R3 K7 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K8 ["ContextServices"]
       23 GETTABLEKS                       R4 R3 K9 ["Plugin"]
       25 GETTABLEKS                       R5 R3 K10 ["Mouse"]
       27 GETIMPORT                        R6 K4 [require]
       29 GETTABLEKS                       R7 R0 K11 ["Src"]
       31 GETTABLEKS                       R7 R7 K12 ["Resources"]
       33 GETTABLEKS                       R7 R7 K13 ["MakeTheme"]
       35 CALL                             R6 1 1
       36 GETIMPORT                        R7 K4 [require]
       38 GETTABLEKS                       R8 R0 K11 ["Src"]
       40 GETTABLEKS                       R8 R8 K14 ["Flags"]
       42 GETTABLEKS                       R8 R8 K15 ["getFFlagInternalAvatarToolsMigrateStyledDialog"]
       44 CALL                             R7 1 1
       45 GETTABLEKS                       R8 R2 K16 ["Styling"]
       47 GETTABLEKS                       R8 R8 K17 ["registerPluginStyles"]
       49 GETIMPORT                        R9 K4 [require]
       51 GETTABLEKS                       R10 R0 K11 ["Src"]
       53 GETTABLEKS                       R10 R10 K18 ["Components"]
       55 GETTABLEKS                       R10 R10 K19 ["Toolbar"]
       57 CALL                             R9 1 1
       58 GETIMPORT                        R10 K4 [require]
       60 GETTABLEKS                       R11 R0 K11 ["Src"]
       62 GETTABLEKS                       R11 R11 K18 ["Components"]
       64 GETTABLEKS                       R11 R11 K20 ["PromptExportNonAccessory"]
       66 CALL                             R10 1 1
       67 GETTABLEKS                       R11 R0 K11 ["Src"]
       69 GETTABLEKS                       R11 R11 K12 ["Resources"]
       71 GETTABLEKS                       R11 R11 K21 ["Localization"]
       73 GETTABLEKS                       R11 R11 K22 ["SourceStrings"]
       75 GETTABLEKS                       R12 R0 K11 ["Src"]
       77 GETTABLEKS                       R12 R12 K12 ["Resources"]
       79 GETTABLEKS                       R12 R12 K21 ["Localization"]
       81 GETTABLEKS                       R12 R12 K23 ["LocalizedStrings"]
       83 GETIMPORT                        R13 K4 [require]
       85 GETTABLEKS                       R14 R0 K11 ["Src"]
       87 GETTABLEKS                       R14 R14 K24 ["Functions"]
       89 GETTABLEKS                       R14 R14 K25 ["NonAccessoriesSelected"]
       91 CALL                             R13 1 1
       92 GETIMPORT                        R14 K4 [require]
       94 GETTABLEKS                       R15 R0 K11 ["Src"]
       96 GETTABLEKS                       R15 R15 K24 ["Functions"]
       98 GETTABLEKS                       R15 R15 K26 ["Export"]
      100 CALL                             R14 1 1
      101 GETTABLEKS                       R15 R1 K27 ["PureComponent"]
      103 LOADK                            R17 K28 ["MainPlugin"]
      104 NAMECALL                         R15 R15 K29 ["extend"]
      106 CALL                             R15 2 1
      107 DUPCLOSURE                       R16 K30 [PROTO_0]
      108 CAPTURE                          VAL R3
      109 CAPTURE                          VAL R11
      110 CAPTURE                          VAL R12
      111 CAPTURE                          VAL R7
      112 CAPTURE                          VAL R8
      113 CAPTURE                          VAL R0
      114 SETTABLEKS                       R16 R15 K31 ["init"]
      116 DUPCLOSURE                       R16 K32 [PROTO_4]
      117 CAPTURE                          VAL R3
      118 CAPTURE                          VAL R4
      119 CAPTURE                          VAL R5
      120 CAPTURE                          VAL R6
      121 CAPTURE                          VAL R1
      122 CAPTURE                          VAL R9
      123 CAPTURE                          VAL R13
      124 CAPTURE                          VAL R14
      125 CAPTURE                          VAL R10
      126 SETTABLEKS                       R16 R15 K33 ["render"]
      128 DUPCLOSURE                       R16 K34 [PROTO_5]
      129 SETTABLEKS                       R16 R15 K35 ["willUnmount"]
      131 RETURN                           R15 1
