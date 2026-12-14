PROTO_0:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+2]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["findEligibilityCheck"]
        8 GETUPVAL                         R1 2
        9 GETTABLEKS                       R1 R1 K1 ["eligibilityChecks"]
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K2 ["MARKETPLACE_DISCOVERABILITY_CHECK"]
       14 CALL                             R0 2 -1
       15 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R2 R0 K1 ["name"]
        6 FASTCALL1                        STRING_LEN R2 ; [+3]
        7 MOVE                             R4 R2
        8 GETIMPORT                        R3 K4 [string.len]
       10 CALL                             R3 1 1
       11 GETTABLEKS                       R4 R0 K5 ["description"]
       13 FASTCALL1                        STRING_LEN R4 ; [+3]
       14 MOVE                             R6 R4
       15 GETIMPORT                        R5 K4 [string.len]
       17 CALL                             R5 1 1
       18 GETTABLEKS                       R6 R0 K6 ["onNameChanged"]
       20 GETTABLEKS                       R7 R0 K7 ["onDescriptionChanged"]
       22 LOADN                            R9 50
       23 JUMPIFLT                         R9 R3 ; [+2]
       25 LOADB                            R8 0 +1
       26 LOADB                            R8 1
       27 LOADN                            R10 1000
       28 JUMPIFLT                         R10 R5 ; [+2]
       30 LOADB                            R9 0 +1
       31 LOADB                            R9 1
       32 GETUPVAL                         R10 1
       33 GETTABLEKS                       R10 R10 K8 ["useMemo"]
       35 NEWCLOSURE                       R11 P0
       36 CAPTURE                          UPVAL U2
       37 CAPTURE                          UPVAL U3
       38 CAPTURE                          VAL R0
       39 NEWTABLE                         R12 0 1
       41 GETTABLEKS                       R13 R0 K9 ["eligibilityChecks"]
       43 SETLIST                          R12 R13 1 [1]
       45 CALL                             R10 2 1
       46 GETUPVAL                         R11 4
       47 GETTABLEKS                       R11 R11 K10 ["new"]
       49 CALL                             R11 0 1
       50 GETUPVAL                         R12 1
       51 GETTABLEKS                       R12 R12 K11 ["createElement"]
       53 GETUPVAL                         R13 5
       54 DUPTABLE                         R14 K14 [{["tag"] = "col gap-medium size-full-0 auto-y padding-large"}]
       55 DUPTABLE                         R15 K16 [{"Content"}]
       56 GETUPVAL                         R16 1
       57 GETTABLEKS                       R16 R16 K11 ["createElement"]
       59 GETUPVAL                         R17 5
       60 DUPTABLE                         R18 K20 [{["tag"] = "row align-y-top gap-large", ["Size"], ["AutomaticSize"]}]
       61 GETIMPORT                        R19 K23 [UDim2.fromScale]
       63 LOADK                            R20 K24 [0.5]
       64 LOADN                            R21 0
       65 CALL                             R19 2 1
       66 SETTABLEKS                       R19 R18 K18 ["Size"]
       68 GETIMPORT                        R19 K27 [Enum.AutomaticSize.Y]
       70 SETTABLEKS                       R19 R18 K19 ["AutomaticSize"]
       72 DUPTABLE                         R19 K30 [{"Preview", "InfoColumn"}]
       73 GETUPVAL                         R20 1
       74 GETTABLEKS                       R20 R20 K11 ["createElement"]
       76 GETUPVAL                         R21 5
       77 DUPTABLE                         R22 K32 [{"LayoutOrder", "AutomaticSize"}]
       78 NAMECALL                         R23 R11 K33 ["getNextOrder"]
       80 CALL                             R23 1 1
       81 SETTABLEKS                       R23 R22 K31 ["LayoutOrder"]
       83 GETIMPORT                        R23 K35 [Enum.AutomaticSize.XY]
       85 SETTABLEKS                       R23 R22 K19 ["AutomaticSize"]
       87 DUPTABLE                         R23 K37 [{"Thumbnail"}]
       88 GETTABLEKS                       R24 R0 K38 ["lookPreview"]
       90 SETTABLEKS                       R24 R23 K36 ["Thumbnail"]
       92 CALL                             R20 3 1
       93 SETTABLEKS                       R20 R19 K28 ["Preview"]
       95 GETUPVAL                         R20 1
       96 GETTABLEKS                       R20 R20 K11 ["createElement"]
       98 GETUPVAL                         R21 5
       99 DUPTABLE                         R22 K40 [{["tag"] = "col grow gap-large auto-y", ["LayoutOrder"]}]
      100 NAMECALL                         R23 R11 K33 ["getNextOrder"]
      102 CALL                             R23 1 1
      103 SETTABLEKS                       R23 R22 K31 ["LayoutOrder"]
      105 DUPTABLE                         R23 K44 [{"Name", "Description", "MarketplaceDiscoverability"}]
      106 GETUPVAL                         R24 1
      107 GETTABLEKS                       R24 R24 K11 ["createElement"]
      109 GETUPVAL                         R25 6
      110 DUPTABLE                         R26 K55 [{["text"], ["width"], ["onChanged"], ["hint"], ["placeholder"] = "", ["label"], ["hasError"], ["numLines"] = 1, ["LayoutOrder"]}]
      111 SETTABLEKS                       R2 R26 K45 ["text"]
      113 GETUPVAL                         R28 7
      114 CALL                             R28 0 1
      115 JUMPIFNOT                        R28 ; [+8]
      116 GETIMPORT                        R27 K57 [UDim.new]
      118 GETUPVAL                         R28 8
      119 GETTABLEKS                       R28 R28 K58 ["LOOK_COMPOSER_INPUT_WIDTH_SCALE"]
      121 LOADN                            R29 0
      122 CALL                             R27 2 1
      123 JUMP                             ; [+5]
      124 GETIMPORT                        R27 K57 [UDim.new]
      126 LOADN                            R28 1
      127 LOADN                            R29 0
      128 CALL                             R27 2 1
      129 SETTABLEKS                       R27 R26 K46 ["width"]
      131 SETTABLEKS                       R6 R26 K47 ["onChanged"]
      133 GETIMPORT                        R27 K60 [string.format]
      135 LOADK                            R28 K61 ["%d/%d"]
      136 MOVE                             R29 R3
      137 LOADN                            R30 50
      138 CALL                             R27 3 1
      139 SETTABLEKS                       R27 R26 K48 ["hint"]
      141 LOADK                            R29 K62 ["LookComposerDialog"]
      142 LOADK                            R30 K41 ["Name"]
      143 NAMECALL                         R27 R1 K63 ["getText"]
      145 CALL                             R27 3 1
      146 SETTABLEKS                       R27 R26 K51 ["label"]
      148 SETTABLEKS                       R8 R26 K52 ["hasError"]
      150 NAMECALL                         R27 R11 K33 ["getNextOrder"]
      152 CALL                             R27 1 1
      153 SETTABLEKS                       R27 R26 K31 ["LayoutOrder"]
      155 CALL                             R24 2 1
      156 SETTABLEKS                       R24 R23 K41 ["Name"]
      158 GETUPVAL                         R24 1
      159 GETTABLEKS                       R24 R24 K11 ["createElement"]
      161 GETUPVAL                         R25 6
      162 DUPTABLE                         R26 K65 [{["text"], ["width"], ["onChanged"], ["hint"], ["placeholder"] = "", ["label"], ["hasError"], ["numLines"] = 2, ["LayoutOrder"]}]
      163 SETTABLEKS                       R4 R26 K45 ["text"]
      165 GETIMPORT                        R27 K57 [UDim.new]
      167 GETUPVAL                         R28 8
      168 GETTABLEKS                       R28 R28 K58 ["LOOK_COMPOSER_INPUT_WIDTH_SCALE"]
      170 LOADN                            R29 0
      171 CALL                             R27 2 1
      172 SETTABLEKS                       R27 R26 K46 ["width"]
      174 SETTABLEKS                       R7 R26 K47 ["onChanged"]
      176 GETIMPORT                        R27 K60 [string.format]
      178 LOADK                            R28 K61 ["%d/%d"]
      179 MOVE                             R29 R5
      180 LOADN                            R30 1000
      181 CALL                             R27 3 1
      182 SETTABLEKS                       R27 R26 K48 ["hint"]
      184 LOADK                            R29 K62 ["LookComposerDialog"]
      185 LOADK                            R30 K42 ["Description"]
      186 NAMECALL                         R27 R1 K63 ["getText"]
      188 CALL                             R27 3 1
      189 SETTABLEKS                       R27 R26 K51 ["label"]
      191 SETTABLEKS                       R9 R26 K52 ["hasError"]
      193 NAMECALL                         R27 R11 K33 ["getNextOrder"]
      195 CALL                             R27 1 1
      196 SETTABLEKS                       R27 R26 K31 ["LayoutOrder"]
      198 CALL                             R24 2 1
      199 SETTABLEKS                       R24 R23 K42 ["Description"]
      201 JUMPIFEQKNIL                     R10 ; [+17]
      203 GETUPVAL                         R24 1
      204 GETTABLEKS                       R24 R24 K11 ["createElement"]
      206 GETUPVAL                         R25 9
      207 DUPTABLE                         R26 K67 [{"isDiscoverable", "LayoutOrder"}]
      208 GETTABLEKS                       R27 R10 K66 ["isDiscoverable"]
      210 SETTABLEKS                       R27 R26 K66 ["isDiscoverable"]
      212 NAMECALL                         R27 R11 K33 ["getNextOrder"]
      214 CALL                             R27 1 1
      215 SETTABLEKS                       R27 R26 K31 ["LayoutOrder"]
      217 CALL                             R24 2 1
      218 JUMP                             ; [+1]
      219 LOADNIL                          R24
      220 SETTABLEKS                       R24 R23 K43 ["MarketplaceDiscoverability"]
      222 CALL                             R20 3 1
      223 SETTABLEKS                       R20 R19 K29 ["InfoColumn"]
      225 CALL                             R16 3 1
      226 SETTABLEKS                       R16 R15 K15 ["Content"]
      228 CALL                             R12 3 -1
      229 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["View"]
       23 GETTABLEKS                       R4 R2 K10 ["TextArea"]
       25 GETIMPORT                        R5 K5 [require]
       27 GETTABLEKS                       R6 R0 K6 ["Packages"]
       29 GETTABLEKS                       R6 R6 K11 ["Framework"]
       31 CALL                             R5 1 1
       32 GETTABLEKS                       R6 R5 K12 ["ContextServices"]
       34 GETTABLEKS                       R6 R6 K13 ["Localization"]
       36 GETTABLEKS                       R7 R5 K14 ["Util"]
       38 GETTABLEKS                       R7 R7 K15 ["LayoutOrderIterator"]
       40 GETIMPORT                        R8 K5 [require]
       42 GETTABLEKS                       R9 R0 K16 ["Src"]
       44 GETTABLEKS                       R9 R9 K17 ["Components"]
       46 GETTABLEKS                       R9 R9 K18 ["LookComposerDialog"]
       48 GETTABLEKS                       R9 R9 K19 ["MarketplaceDiscoverabilityRow"]
       50 CALL                             R8 1 1
       51 GETIMPORT                        R9 K5 [require]
       53 GETTABLEKS                       R10 R0 K16 ["Src"]
       55 GETTABLEKS                       R10 R10 K14 ["Util"]
       57 GETTABLEKS                       R10 R10 K20 ["Constants"]
       59 CALL                             R9 1 1
       60 GETIMPORT                        R10 K5 [require]
       62 GETTABLEKS                       R11 R0 K16 ["Src"]
       64 GETTABLEKS                       R11 R11 K14 ["Util"]
       66 GETTABLEKS                       R11 R11 K21 ["LookComposerUtils"]
       68 CALL                             R10 1 1
       69 GETIMPORT                        R11 K5 [require]
       71 GETTABLEKS                       R12 R0 K16 ["Src"]
       73 GETTABLEKS                       R12 R12 K22 ["Flags"]
       75 GETTABLEKS                       R12 R12 K23 ["getFFlagAvatarPreviewerEligibilityChecks"]
       77 CALL                             R11 1 1
       78 GETIMPORT                        R12 K5 [require]
       80 GETTABLEKS                       R13 R0 K16 ["Src"]
       82 GETTABLEKS                       R13 R13 K22 ["Flags"]
       84 GETTABLEKS                       R13 R13 K24 ["getFFlagAvatarPreviewerLookComposerEqualInputWidth"]
       86 CALL                             R12 1 1
       87 GETIMPORT                        R13 K5 [require]
       89 GETTABLEKS                       R14 R0 K16 ["Src"]
       91 GETTABLEKS                       R14 R14 K25 ["Types"]
       93 CALL                             R13 1 1
       94 DUPCLOSURE                       R14 K26 [PROTO_1]
       95 CAPTURE                          VAL R6
       96 CAPTURE                          VAL R1
       97 CAPTURE                          VAL R11
       98 CAPTURE                          VAL R10
       99 CAPTURE                          VAL R7
      100 CAPTURE                          VAL R3
      101 CAPTURE                          VAL R4
      102 CAPTURE                          VAL R12
      103 CAPTURE                          VAL R9
      104 CAPTURE                          VAL R8
      105 RETURN                           R14 1
