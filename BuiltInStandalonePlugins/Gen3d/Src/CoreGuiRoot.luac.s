PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Util"]
        3 GETTABLEKS                       R0 R0 K1 ["createFoundationDesignBinding"]
        5 CALL                             R0 0 2
        6 GETUPVAL                         R2 1
        7 GETUPVAL                         R3 2
        8 LOADNIL                          R4
        9 LOADNIL                          R5
       10 NEWTABLE                         R6 0 1
       12 MOVE                             R7 R0
       13 SETLIST                          R6 R7 1 [1]
       15 CALL                             R2 4 1
       16 MOVE                             R3 R1
       17 RETURN                           R2 2

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["Plugin"]
        2 NAMECALL                         R2 R1 K1 ["GetMouse"]
        4 CALL                             R2 1 1
        5 GETIMPORT                        R3 K3 [game]
        7 LOADK                            R5 K4 ["CoreGui"]
        8 NAMECALL                         R3 R3 K5 ["GetService"]
       10 CALL                             R3 2 1
       11 LOADK                            R5 K6 ["Gen3d"]
       12 NAMECALL                         R3 R3 K7 ["FindFirstChild"]
       14 CALL                             R3 2 1
       15 JUMPIFNOT                        R3 ; [+5]
       16 LOADK                            R6 K8 ["Gen3dGui"]
       17 NAMECALL                         R4 R3 K7 ["FindFirstChild"]
       19 CALL                             R4 2 1
       20 JUMP                             ; [+1]
       21 LOADNIL                          R4
       22 GETUPVAL                         R5 0
       23 GETTABLEKS                       R5 R5 K9 ["useMemo"]
       25 NEWCLOSURE                       R6 P0
       26 CAPTURE                          UPVAL U1
       27 CAPTURE                          UPVAL U2
       28 CAPTURE                          VAL R1
       29 NEWTABLE                         R7 0 1
       31 MOVE                             R8 R1
       32 SETLIST                          R7 R8 1 [1]
       34 CALL                             R5 2 2
       35 JUMPIF                           R4 ; [+2]
       36 LOADNIL                          R7
       37 RETURN                           R7 1
       38 GETUPVAL                         R7 3
       39 GETTABLEKS                       R7 R7 K10 ["provide"]
       41 NEWTABLE                         R8 0 5
       43 GETUPVAL                         R9 4
       44 GETTABLEKS                       R9 R9 K11 ["new"]
       46 MOVE                             R10 R1
       47 CALL                             R9 1 1
       48 GETUPVAL                         R10 5
       49 GETTABLEKS                       R10 R10 K11 ["new"]
       51 MOVE                             R11 R2
       52 CALL                             R10 1 1
       53 GETUPVAL                         R11 6
       54 GETTABLEKS                       R11 R11 K11 ["new"]
       56 MOVE                             R12 R5
       57 CALL                             R11 1 1
       58 GETUPVAL                         R12 7
       59 GETUPVAL                         R13 8
       60 GETTABLEKS                       R13 R13 K11 ["new"]
       62 MOVE                             R14 R4
       63 CALL                             R13 1 -1
       64 SETLIST                          R8 R9 -1 [1]
       66 DUPTABLE                         R9 K13 [{"FoundationProvider"}]
       67 GETUPVAL                         R10 0
       68 GETTABLEKS                       R10 R10 K14 ["createElement"]
       70 GETUPVAL                         R11 9
       71 DUPTABLE                         R12 K16 [{"onStyleSheetChange"}]
       72 SETTABLEKS                       R6 R12 K15 ["onStyleSheetChange"]
       74 DUPTABLE                         R13 K18 [{"LocalizationProvider"}]
       75 GETUPVAL                         R14 0
       76 GETTABLEKS                       R14 R14 K14 ["createElement"]
       78 GETUPVAL                         R15 10
       79 GETTABLEKS                       R15 R15 K19 ["Provider"]
       81 DUPTABLE                         R16 K21 [{"localization"}]
       82 GETUPVAL                         R17 11
       83 SETTABLEKS                       R17 R16 K20 ["localization"]
       85 DUPTABLE                         R17 K23 [{"GenToolPopups"}]
       86 GETUPVAL                         R18 0
       87 GETTABLEKS                       R18 R18 K14 ["createElement"]
       89 GETUPVAL                         R19 12
       90 DUPTABLE                         R20 K26 [{"Plugin", "EditSessionId", "Boxes"}]
       91 SETTABLEKS                       R1 R20 K0 ["Plugin"]
       93 GETTABLEKS                       R21 R0 K24 ["EditSessionId"]
       95 SETTABLEKS                       R21 R20 K24 ["EditSessionId"]
       97 GETTABLEKS                       R21 R0 K25 ["Boxes"]
       99 SETTABLEKS                       R21 R20 K25 ["Boxes"]
      101 CALL                             R18 2 1
      102 SETTABLEKS                       R18 R17 K22 ["GenToolPopups"]
      104 CALL                             R14 3 1
      105 SETTABLEKS                       R14 R13 K17 ["LocalizationProvider"]
      107 CALL                             R10 3 1
      108 SETTABLEKS                       R10 R9 K12 ["FoundationProvider"]
      110 CALL                             R7 2 -1
      111 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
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
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["Components"]
       30 GETTABLEKS                       R4 R4 K11 ["FoundationProviderAdapter"]
       32 GETTABLEKS                       R5 R3 K12 ["Contexts"]
       34 GETTABLEKS                       R5 R5 K13 ["Localization"]
       36 GETTABLEKS                       R6 R2 K14 ["ContextServices"]
       38 GETTABLEKS                       R7 R6 K15 ["Plugin"]
       40 GETTABLEKS                       R8 R6 K16 ["Mouse"]
       42 GETTABLEKS                       R9 R6 K17 ["Design"]
       44 GETTABLEKS                       R10 R6 K18 ["Focus"]
       46 GETTABLEKS                       R11 R2 K19 ["Styling"]
       48 GETTABLEKS                       R11 R11 K20 ["registerPluginStyles"]
       50 GETTABLEKS                       R12 R0 K21 ["Src"]
       52 GETTABLEKS                       R12 R12 K22 ["Resources"]
       54 GETTABLEKS                       R12 R12 K13 ["Localization"]
       56 GETTABLEKS                       R12 R12 K23 ["SourceStrings"]
       58 GETTABLEKS                       R13 R0 K21 ["Src"]
       60 GETTABLEKS                       R13 R13 K22 ["Resources"]
       62 GETTABLEKS                       R13 R13 K13 ["Localization"]
       64 GETTABLEKS                       R13 R13 K24 ["LocalizedStrings"]
       66 GETIMPORT                        R14 K5 [require]
       68 GETTABLEKS                       R15 R0 K21 ["Src"]
       70 GETTABLEKS                       R15 R15 K25 ["CoreGuiComponents"]
       72 GETTABLEKS                       R15 R15 K26 ["GenToolPopups"]
       74 CALL                             R14 1 1
       75 GETTABLEKS                       R15 R6 K13 ["Localization"]
       77 GETTABLEKS                       R15 R15 K27 ["new"]
       79 DUPTABLE                         R16 K31 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "Gen3d"}]
       80 SETTABLEKS                       R12 R16 K28 ["stringResourceTable"]
       82 SETTABLEKS                       R13 R16 K29 ["translationResourceTable"]
       84 CALL                             R15 1 1
       85 GETTABLEKS                       R16 R5 K13 ["Localization"]
       87 GETTABLEKS                       R16 R16 K27 ["new"]
       89 DUPTABLE                         R17 K31 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "Gen3d"}]
       90 SETTABLEKS                       R12 R17 K28 ["stringResourceTable"]
       92 SETTABLEKS                       R13 R17 K29 ["translationResourceTable"]
       94 CALL                             R16 1 1
       95 DUPCLOSURE                       R17 K32 [PROTO_1]
       96 CAPTURE                          VAL R1
       97 CAPTURE                          VAL R3
       98 CAPTURE                          VAL R11
       99 CAPTURE                          VAL R6
      100 CAPTURE                          VAL R7
      101 CAPTURE                          VAL R8
      102 CAPTURE                          VAL R9
      103 CAPTURE                          VAL R15
      104 CAPTURE                          VAL R10
      105 CAPTURE                          VAL R4
      106 CAPTURE                          VAL R5
      107 CAPTURE                          VAL R16
      108 CAPTURE                          VAL R14
      109 RETURN                           R17 1
