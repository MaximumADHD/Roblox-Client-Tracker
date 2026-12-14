PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["OnButtonClicked"]
        4 GETTABLEKS                       R3 R1 K2 ["OnClose"]
        6 GETTABLEKS                       R4 R1 K3 ["Thumbnail"]
        8 GETTABLEKS                       R5 R1 K4 ["Name"]
       10 GETTABLEKS                       R6 R1 K5 ["Creator"]
       12 GETTABLEKS                       R7 R1 K6 ["Cost"]
       14 GETTABLEKS                       R8 R1 K7 ["Balance"]
       16 SUB                              R9 R7 R8
       17 GETUPVAL                         R11 0
       18 CALL                             R11 0 1
       19 JUMPIFNOT                        R11 ; [+20]
       20 DUPTABLE                         R10 K10 [{"DialogComponent", "DialogUri"}]
       21 GETUPVAL                         R11 1
       22 SETTABLEKS                       R11 R10 K8 ["DialogComponent"]
       24 GETUPVAL                         R11 2
       25 GETTABLEKS                       R11 R11 K11 ["join"]
       27 GETTABLEKS                       R12 R1 K12 ["Plugin"]
       29 NAMECALL                         R12 R12 K13 ["get"]
       31 CALL                             R12 1 1
       32 NAMECALL                         R12 R12 K14 ["GetUri"]
       34 CALL                             R12 1 1
       35 DUPTABLE                         R13 K19 [{["Category"] = "Widget", ["ItemId"] = "Dialog/BuyRobuxDialog"}]
       36 CALL                             R11 2 1
       37 SETTABLEKS                       R11 R10 K9 ["DialogUri"]
       39 JUMP                             ; [+1]
       40 LOADNIL                          R10
       41 GETUPVAL                         R11 3
       42 GETTABLEKS                       R11 R11 K20 ["createElement"]
       44 GETUPVAL                         R12 4
       45 DUPTABLE                         R13 K25 [{"Buttons", "OnButtonClicked", "OnClose", "Title", "Prompt", "Thumbnail", "Balance", "MigrateToStudioFoundation"}]
       46 NEWTABLE                         R14 0 2
       48 DUPTABLE                         R15 K29 [{["Key"] = False, ["Text"]}]
       49 GETTABLEKS                       R16 R1 K30 ["Localization"]
       51 LOADK                            R18 K31 ["Purchase"]
       52 LOADK                            R19 K32 ["Cancel"]
       53 NAMECALL                         R16 R16 K33 ["getText"]
       55 CALL                             R16 3 1
       56 SETTABLEKS                       R16 R15 K28 ["Text"]
       58 DUPTABLE                         R16 K37 [{["Key"] = True, ["Text"], ["Style"] = "RoundPrimary"}]
       59 GETTABLEKS                       R17 R1 K30 ["Localization"]
       61 LOADK                            R19 K31 ["Purchase"]
       62 LOADK                            R20 K38 ["BuyRobux"]
       63 NAMECALL                         R17 R17 K33 ["getText"]
       65 CALL                             R17 3 1
       66 SETTABLEKS                       R17 R16 K28 ["Text"]
       68 SETLIST                          R14 R15 2 [1]
       70 SETTABLEKS                       R14 R13 K21 ["Buttons"]
       72 SETTABLEKS                       R2 R13 K1 ["OnButtonClicked"]
       74 SETTABLEKS                       R3 R13 K2 ["OnClose"]
       76 GETTABLEKS                       R14 R1 K30 ["Localization"]
       78 LOADK                            R16 K31 ["Purchase"]
       79 LOADK                            R17 K39 ["InsufficientTitle"]
       80 NAMECALL                         R14 R14 K33 ["getText"]
       82 CALL                             R14 3 1
       83 SETTABLEKS                       R14 R13 K22 ["Title"]
       85 GETTABLEKS                       R14 R1 K30 ["Localization"]
       87 LOADK                            R16 K31 ["Purchase"]
       88 LOADK                            R17 K40 ["InsufficientPrompt"]
       89 DUPTABLE                         R18 K44 [{"robux", "name", "creator"}]
       90 SETTABLEKS                       R9 R18 K41 ["robux"]
       92 SETTABLEKS                       R5 R18 K42 ["name"]
       94 SETTABLEKS                       R6 R18 K43 ["creator"]
       96 NAMECALL                         R14 R14 K33 ["getText"]
       98 CALL                             R14 4 1
       99 SETTABLEKS                       R14 R13 K23 ["Prompt"]
      101 SETTABLEKS                       R4 R13 K3 ["Thumbnail"]
      103 SETTABLEKS                       R8 R13 K7 ["Balance"]
      105 SETTABLEKS                       R10 R13 K24 ["MigrateToStudioFoundation"]
      107 CALL                             R11 2 -1
      108 RETURN                           R11 -1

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
       62 LOADK                            R13 K21 ["BuyRobuxDialog"]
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
