PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["OnButtonClicked"]
        4 GETTABLEKS                       R3 R1 K2 ["OnClose"]
        6 GETTABLEKS                       R4 R1 K3 ["Thumbnail"]
        8 GETTABLEKS                       R5 R1 K4 ["Name"]
       10 GETTABLEKS                       R6 R1 K5 ["Creator"]
       12 GETTABLEKS                       R7 R1 K6 ["Cost"]
       14 GETTABLEKS                       R8 R1 K7 ["Balance"]
       16 GETUPVAL                         R10 0
       17 CALL                             R10 0 1
       18 JUMPIFNOT                        R10 ; [+20]
       19 DUPTABLE                         R9 K10 [{"DialogComponent", "DialogUri"}]
       20 GETUPVAL                         R10 1
       21 SETTABLEKS                       R10 R9 K8 ["DialogComponent"]
       23 GETUPVAL                         R10 2
       24 GETTABLEKS                       R10 R10 K11 ["join"]
       26 GETTABLEKS                       R11 R1 K12 ["Plugin"]
       28 NAMECALL                         R11 R11 K13 ["get"]
       30 CALL                             R11 1 1
       31 NAMECALL                         R11 R11 K14 ["GetUri"]
       33 CALL                             R11 1 1
       34 DUPTABLE                         R12 K19 [{["Category"] = "Widget", ["ItemId"] = "Dialog/BuyPluginDialog"}]
       35 CALL                             R10 2 1
       36 SETTABLEKS                       R10 R9 K9 ["DialogUri"]
       38 JUMP                             ; [+1]
       39 LOADNIL                          R9
       40 GETUPVAL                         R10 3
       41 GETTABLEKS                       R10 R10 K20 ["createElement"]
       43 GETUPVAL                         R11 4
       44 DUPTABLE                         R12 K25 [{"Buttons", "OnButtonClicked", "OnClose", "Title", "Prompt", "Thumbnail", "Balance", "MigrateToStudioFoundation"}]
       45 NEWTABLE                         R13 0 2
       47 DUPTABLE                         R14 K29 [{["Key"] = False, ["Text"]}]
       48 GETTABLEKS                       R15 R1 K30 ["Localization"]
       50 LOADK                            R17 K31 ["Purchase"]
       51 LOADK                            R18 K32 ["Cancel"]
       52 NAMECALL                         R15 R15 K33 ["getText"]
       54 CALL                             R15 3 1
       55 SETTABLEKS                       R15 R14 K28 ["Text"]
       57 DUPTABLE                         R15 K37 [{["Key"] = True, ["Text"], ["Style"] = "RoundPrimary"}]
       58 GETTABLEKS                       R16 R1 K30 ["Localization"]
       60 LOADK                            R18 K31 ["Purchase"]
       61 LOADK                            R19 K38 ["Buy"]
       62 NAMECALL                         R16 R16 K33 ["getText"]
       64 CALL                             R16 3 1
       65 SETTABLEKS                       R16 R15 K28 ["Text"]
       67 SETLIST                          R13 R14 2 [1]
       69 SETTABLEKS                       R13 R12 K21 ["Buttons"]
       71 SETTABLEKS                       R2 R12 K1 ["OnButtonClicked"]
       73 SETTABLEKS                       R3 R12 K2 ["OnClose"]
       75 GETTABLEKS                       R13 R1 K30 ["Localization"]
       77 LOADK                            R15 K31 ["Purchase"]
       78 LOADK                            R16 K39 ["BuyTitle"]
       79 NAMECALL                         R13 R13 K33 ["getText"]
       81 CALL                             R13 3 1
       82 SETTABLEKS                       R13 R12 K22 ["Title"]
       84 GETTABLEKS                       R13 R1 K30 ["Localization"]
       86 LOADK                            R15 K31 ["Purchase"]
       87 LOADK                            R16 K40 ["BuyPrompt"]
       88 DUPTABLE                         R17 K44 [{"name", "creator", "robux"}]
       89 SETTABLEKS                       R5 R17 K41 ["name"]
       91 SETTABLEKS                       R6 R17 K42 ["creator"]
       93 SETTABLEKS                       R7 R17 K43 ["robux"]
       95 NAMECALL                         R13 R13 K33 ["getText"]
       97 CALL                             R13 4 1
       98 SETTABLEKS                       R13 R12 K23 ["Prompt"]
      100 SETTABLEKS                       R4 R12 K3 ["Thumbnail"]
      102 SETTABLEKS                       R8 R12 K7 ["Balance"]
      104 SETTABLEKS                       R9 R12 K24 ["MigrateToStudioFoundation"]
      106 CALL                             R10 2 -1
      107 RETURN                           R10 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETTABLEKS                       R1 R0 K3 ["Packages"]
       13 GETIMPORT                        R2 K5 [require]
       15 GETTABLEKS                       R3 R1 K6 ["Roact"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R1 K7 ["Framework"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R1 K8 ["StudioFoundation"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K5 [require]
       30 GETTABLEKS                       R6 R0 K9 ["Src"]
       32 GETTABLEKS                       R6 R6 K10 ["Components"]
       34 GETTABLEKS                       R6 R6 K11 ["PurchaseFlow"]
       36 GETTABLEKS                       R6 R6 K12 ["PurchaseDialog"]
       38 CALL                             R5 1 1
       39 GETTABLEKS                       R6 R4 K10 ["Components"]
       41 GETTABLEKS                       R6 R6 K13 ["Dialog"]
       43 GETTABLEKS                       R7 R4 K14 ["Util"]
       45 GETTABLEKS                       R7 R7 K15 ["StudioUri"]
       47 GETTABLEKS                       R8 R3 K16 ["ContextServices"]
       49 GETTABLEKS                       R9 R8 K17 ["withContext"]
       51 GETIMPORT                        R10 K5 [require]
       53 GETTABLEKS                       R11 R0 K9 ["Src"]
       55 GETTABLEKS                       R11 R11 K18 ["Flags"]
       57 GETTABLEKS                       R11 R11 K19 ["getFFlagToolboxMigrateStyledDialog"]
       59 CALL                             R10 1 1
       60 GETTABLEKS                       R11 R2 K20 ["PureComponent"]
       62 LOADK                            R13 K21 ["BuyPluginDialog"]
       63 NAMECALL                         R11 R11 K22 ["extend"]
       65 CALL                             R11 2 1
       66 DUPCLOSURE                       R12 K23 [PROTO_0]
       67 CAPTURE                          VAL R10
       68 CAPTURE                          VAL R6
       69 CAPTURE                          VAL R7
       70 CAPTURE                          VAL R2
       71 CAPTURE                          VAL R5
       72 SETTABLEKS                       R12 R11 K24 ["render"]
       74 MOVE                             R12 R9
       75 DUPTABLE                         R13 K27 [{"Localization", "Plugin"}]
       76 GETTABLEKS                       R14 R8 K25 ["Localization"]
       78 SETTABLEKS                       R14 R13 K25 ["Localization"]
       80 GETTABLEKS                       R14 R8 K26 ["Plugin"]
       82 SETTABLEKS                       R14 R13 K26 ["Plugin"]
       84 CALL                             R12 1 1
       85 MOVE                             R13 R11
       86 CALL                             R12 1 1
       87 MOVE                             R11 R12
       88 RETURN                           R11 1
