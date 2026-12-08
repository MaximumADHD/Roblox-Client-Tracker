PROTO_0:
        0 DUPTABLE                         R4 K5 [{"TextSize", "Font", "Icon", "onButtonClicked", "onClose"}]
        1 GETUPVAL                         R5 0
        2 GETTABLEKS                       R5 R5 K6 ["FONT_SIZE_MEDIUM"]
        4 SETTABLEKS                       R5 R4 K0 ["TextSize"]
        6 GETUPVAL                         R5 0
        7 GETTABLEKS                       R5 R5 K7 ["FONT"]
        9 SETTABLEKS                       R5 R4 K1 ["Font"]
       11 GETUPVAL                         R5 1
       12 GETTABLEKS                       R5 R5 K8 ["INFO_ICON"]
       14 SETTABLEKS                       R5 R4 K2 ["Icon"]
       16 SETTABLEKS                       R2 R4 K3 ["onButtonClicked"]
       18 SETTABLEKS                       R3 R4 K4 ["onClose"]
       20 JUMPIFNOT                        R1 ; [+39]
       21 LOADK                            R7 K9 ["AssetConfig"]
       22 LOADK                            R8 K10 ["Error"]
       23 NAMECALL                         R5 R0 K11 ["getText"]
       25 CALL                             R5 3 1
       26 SETTABLEKS                       R5 R4 K12 ["Title"]
       28 LOADK                            R7 K9 ["AssetConfig"]
       29 LOADK                            R8 K13 ["GetAssetFailed"]
       30 NAMECALL                         R5 R0 K11 ["getText"]
       32 CALL                             R5 3 1
       33 SETTABLEKS                       R5 R4 K14 ["Text"]
       35 NEWTABLE                         R5 0 1
       37 DUPTABLE                         R6 K17 [{["Text"], ["Font"], [3], ["action"] = "yes"}]
       38 LOADK                            R9 K18 ["Common"]
       39 LOADK                            R10 K19 ["Close"]
       40 NAMECALL                         R7 R0 K11 ["getText"]
       42 CALL                             R7 3 1
       43 SETTABLEKS                       R7 R6 K14 ["Text"]
       45 GETUPVAL                         R7 0
       46 GETTABLEKS                       R7 R7 K7 ["FONT"]
       48 SETTABLEKS                       R7 R6 K1 ["Font"]
       50 GETUPVAL                         R7 0
       51 GETTABLEKS                       R7 R7 K6 ["FONT_SIZE_MEDIUM"]
       53 SETTABLEKS                       R7 R6 K0 ["TextSize"]
       55 SETLIST                          R5 R6 1 [1]
       57 SETTABLEKS                       R5 R4 K20 ["buttons"]
       59 RETURN                           R4 1
       60 LOADK                            R7 K21 ["General"]
       61 LOADK                            R8 K22 ["Discard"]
       62 NAMECALL                         R5 R0 K11 ["getText"]
       64 CALL                             R5 3 1
       65 SETTABLEKS                       R5 R4 K12 ["Title"]
       67 LOADK                            R7 K21 ["General"]
       68 LOADK                            R8 K23 ["DiscardMessage"]
       69 NAMECALL                         R5 R0 K11 ["getText"]
       71 CALL                             R5 3 1
       72 SETTABLEKS                       R5 R4 K14 ["Text"]
       74 NEWTABLE                         R5 0 2
       76 DUPTABLE                         R6 K25 [{["Text"], ["Font"], [3], ["action"] = "no"}]
       77 LOADK                            R9 K21 ["General"]
       78 LOADK                            R10 K26 ["SearchOptionsCancel"]
       79 NAMECALL                         R7 R0 K11 ["getText"]
       81 CALL                             R7 3 1
       82 SETTABLEKS                       R7 R6 K14 ["Text"]
       84 GETUPVAL                         R7 0
       85 GETTABLEKS                       R7 R7 K7 ["FONT"]
       87 SETTABLEKS                       R7 R6 K1 ["Font"]
       89 GETUPVAL                         R7 0
       90 GETTABLEKS                       R7 R7 K6 ["FONT_SIZE_MEDIUM"]
       92 SETTABLEKS                       R7 R6 K0 ["TextSize"]
       94 DUPTABLE                         R7 K17 [{["Text"], ["Font"], [3], ["action"] = "yes"}]
       95 LOADK                            R10 K21 ["General"]
       96 LOADK                            R11 K22 ["Discard"]
       97 NAMECALL                         R8 R0 K11 ["getText"]
       99 CALL                             R8 3 1
      100 SETTABLEKS                       R8 R7 K14 ["Text"]
      102 GETUPVAL                         R8 0
      103 GETTABLEKS                       R8 R8 K7 ["FONT"]
      105 SETTABLEKS                       R8 R7 K1 ["Font"]
      107 GETUPVAL                         R8 0
      108 GETTABLEKS                       R8 R8 K6 ["FONT_SIZE_MEDIUM"]
      110 SETTABLEKS                       R8 R7 K0 ["TextSize"]
      112 SETLIST                          R5 R6 2 [1]
      114 SETTABLEKS                       R5 R4 K20 ["buttons"]
      116 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R1 R0 K3 ["Src"]
       11 GETTABLEKS                       R1 R1 K4 ["Util"]
       13 GETIMPORT                        R2 K6 [require]
       15 GETTABLEKS                       R3 R1 K7 ["Constants"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K6 [require]
       20 GETTABLEKS                       R4 R1 K8 ["Images"]
       22 CALL                             R3 1 1
       23 NEWTABLE                         R4 1 0
       25 DUPCLOSURE                       R5 K9 [PROTO_0]
       26 CAPTURE                          VAL R2
       27 CAPTURE                          VAL R3
       28 SETTABLEKS                       R5 R4 K10 ["getMessageBoxProps"]
       30 RETURN                           R4 1
