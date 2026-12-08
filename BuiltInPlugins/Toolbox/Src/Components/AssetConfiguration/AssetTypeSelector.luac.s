PROTO_0:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"dropDownIndex"}]
        2 SETTABLEKS                       R0 R3 K0 ["dropDownIndex"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K3 ["props"]
       10 GETTABLEKS                       R1 R1 K4 ["assetTypeEnum"]
       12 GETIMPORT                        R2 K8 [Enum.AssetType.Plugin]
       14 JUMPIFEQ                         R1 R2 ; [+10]
       16 GETUPVAL                         R1 0
       17 GETTABLEKS                       R1 R1 K3 ["props"]
       19 GETTABLEKS                       R1 R1 K4 ["assetTypeEnum"]
       21 GETIMPORT                        R2 K10 [Enum.AssetType.Animation]
       23 JUMPIFNOTEQ                      R1 R2 ; [+19]
       25 GETUPVAL                         R1 0
       26 GETTABLEKS                       R1 R1 K3 ["props"]
       28 GETTABLEKS                       R1 R1 K11 ["onAssetTypeSelected"]
       30 JUMPIFNOT                        R1 ; [+36]
       31 GETUPVAL                         R1 0
       32 GETTABLEKS                       R1 R1 K3 ["props"]
       34 GETTABLEKS                       R1 R1 K11 ["onAssetTypeSelected"]
       36 GETUPVAL                         R2 0
       37 GETTABLEKS                       R2 R2 K3 ["props"]
       39 GETTABLEKS                       R2 R2 K4 ["assetTypeEnum"]
       41 CALL                             R1 1 0
       42 RETURN                           R0 0
       43 GETUPVAL                         R1 0
       44 GETTABLEKS                       R1 R1 K3 ["props"]
       46 GETTABLEKS                       R1 R1 K11 ["onAssetTypeSelected"]
       48 JUMPIFNOT                        R1 ; [+18]
       49 GETUPVAL                         R2 0
       50 GETTABLEKS                       R2 R2 K3 ["props"]
       52 GETTABLEKS                       R2 R2 K12 ["items"]
       54 GETTABLE                         R1 R2 R0
       55 JUMPIFNOT                        R1 ; [+11]
       56 GETTABLEKS                       R2 R1 K13 ["type"]
       58 JUMPIFNOT                        R2 ; [+8]
       59 GETUPVAL                         R2 0
       60 GETTABLEKS                       R2 R2 K3 ["props"]
       62 GETTABLEKS                       R2 R2 K11 ["onAssetTypeSelected"]
       64 GETTABLEKS                       R3 R1 K13 ["type"]
       66 CALL                             R2 1 0
       67 RETURN                           R0 0

PROTO_1:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 SETTABLEKS                       R2 R0 K0 ["onItemClicked"]
        4 GETTABLEKS                       R2 R0 K0 ["onItemClicked"]
        6 NAMECALL                         R3 R0 K1 ["getFirstSelectableIndex"]
        8 CALL                             R3 1 -1
        9 CALL                             R2 -1 0
       10 RETURN                           R0 0

PROTO_2:
        0 LOADN                            R3 1
        1 GETTABLEKS                       R4 R0 K0 ["props"]
        3 GETTABLEKS                       R4 R4 K1 ["items"]
        5 LENGTH                           R1 R4
        6 LOADN                            R2 1
        7 FORNPREP                         R1
        8 GETTABLEKS                       R5 R0 K0 ["props"]
       10 GETTABLEKS                       R5 R5 K1 ["items"]
       12 GETTABLE                         R4 R5 R3
       13 GETTABLEKS                       R4 R4 K2 ["selectable"]
       15 JUMPIFNOT                        R4 ; [+1]
       16 RETURN                           R3 1
       17 FORNLOOP                         R1
       18 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Stylizer"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K3 ["createElement"]
        9 LOADK                            R5 K4 ["Frame"]
       10 DUPTABLE                         R6 K11 [{["BackgroundTransparency"] = 1, ["Size"], ["Position"], ["Active"] = True}]
       11 GETIMPORT                        R7 K14 [UDim2.fromOffset]
       13 GETTABLEKS                       R8 R1 K15 ["width"]
       15 GETTABLEKS                       R9 R1 K16 ["height"]
       17 CALL                             R7 2 1
       18 SETTABLEKS                       R7 R6 K7 ["Size"]
       20 GETTABLEKS                       R7 R1 K8 ["Position"]
       22 SETTABLEKS                       R7 R6 K8 ["Position"]
       24 DUPTABLE                         R7 K20 [{"Title", "Dropdown", "Description"}]
       25 GETUPVAL                         R8 0
       26 GETTABLEKS                       R8 R8 K3 ["createElement"]
       28 LOADK                            R9 K21 ["TextLabel"]
       29 DUPTABLE                         R10 K29 [{["BackgroundTransparency"] = 1, ["Position"], ["Size"], ["TextColor3"], ["TextSize"] = 16, ["Font"], ["Text"] = "Choose asset type", ["TextXAlignment"]}]
       30 GETIMPORT                        R11 K14 [UDim2.fromOffset]
       32 LOADN                            R12 0
       33 LOADN                            R13 -28
       34 CALL                             R11 2 1
       35 SETTABLEKS                       R11 R10 K8 ["Position"]
       37 GETIMPORT                        R11 K31 [UDim2.new]
       39 LOADN                            R12 1
       40 LOADN                            R13 0
       41 LOADN                            R14 0
       42 LOADN                            R15 24
       43 CALL                             R11 4 1
       44 SETTABLEKS                       R11 R10 K7 ["Size"]
       46 GETTABLEKS                       R11 R3 K32 ["typeSelection"]
       48 GETTABLEKS                       R11 R11 K33 ["selector"]
       50 GETTABLEKS                       R11 R11 K34 ["title"]
       52 SETTABLEKS                       R11 R10 K22 ["TextColor3"]
       54 GETUPVAL                         R11 1
       55 GETTABLEKS                       R11 R11 K35 ["FONT"]
       57 SETTABLEKS                       R11 R10 K25 ["Font"]
       59 GETIMPORT                        R11 K38 [Enum.TextXAlignment.Left]
       61 SETTABLEKS                       R11 R10 K28 ["TextXAlignment"]
       63 CALL                             R8 2 1
       64 SETTABLEKS                       R8 R7 K17 ["Title"]
       66 GETUPVAL                         R8 0
       67 GETTABLEKS                       R8 R8 K3 ["createElement"]
       69 GETUPVAL                         R9 2
       70 DUPTABLE                         R10 K48 [{["Position"], ["Size"], ["selectedDropDownIndex"], ["visibleDropDOwnCount"] = 5, ["items"], ["rowHeight"] = 24, ["fontSize"] = 20, ["onItemClicked"]}]
       71 GETIMPORT                        R11 K31 [UDim2.new]
       73 LOADK                            R12 K49 [0.5]
       74 GETTABLEKS                       R15 R1 K15 ["width"]
       76 MINUS                            R14 R15
       77 DIVK                             R13 R14 K50 [2]
       78 LOADN                            R14 0
       79 LOADN                            R15 0
       80 CALL                             R11 4 1
       81 SETTABLEKS                       R11 R10 K8 ["Position"]
       83 GETIMPORT                        R11 K52 [UDim2.fromScale]
       85 LOADN                            R12 1
       86 LOADN                            R13 1
       87 CALL                             R11 2 1
       88 SETTABLEKS                       R11 R10 K7 ["Size"]
       90 GETTABLEKS                       R11 R2 K53 ["dropDownIndex"]
       92 SETTABLEKS                       R11 R10 K39 ["selectedDropDownIndex"]
       94 GETTABLEKS                       R11 R0 K0 ["props"]
       96 GETTABLEKS                       R11 R11 K42 ["items"]
       98 SETTABLEKS                       R11 R10 K42 ["items"]
      100 GETTABLEKS                       R11 R0 K47 ["onItemClicked"]
      102 SETTABLEKS                       R11 R10 K47 ["onItemClicked"]
      104 CALL                             R8 2 1
      105 SETTABLEKS                       R8 R7 K18 ["Dropdown"]
      107 GETUPVAL                         R8 0
      108 GETTABLEKS                       R8 R8 K3 ["createElement"]
      110 LOADK                            R9 K21 ["TextLabel"]
      111 DUPTABLE                         R10 K56 [{["BackgroundTransparency"] = 1, ["Position"], ["Size"], ["TextColor3"], ["TextSize"] = 12, ["Font"], ["Text"] = "Once published, this model can be shared in Marketplace", ["TextXAlignment"]}]
      112 GETIMPORT                        R11 K52 [UDim2.fromScale]
      114 LOADN                            R12 0
      115 LOADN                            R13 1
      116 CALL                             R11 2 1
      117 SETTABLEKS                       R11 R10 K8 ["Position"]
      119 GETIMPORT                        R11 K31 [UDim2.new]
      121 LOADN                            R12 1
      122 LOADN                            R13 0
      123 LOADN                            R14 0
      124 LOADN                            R15 18
      125 CALL                             R11 4 1
      126 SETTABLEKS                       R11 R10 K7 ["Size"]
      128 GETTABLEKS                       R11 R3 K32 ["typeSelection"]
      130 GETTABLEKS                       R11 R11 K33 ["selector"]
      132 GETTABLEKS                       R11 R11 K57 ["description"]
      134 SETTABLEKS                       R11 R10 K22 ["TextColor3"]
      136 GETUPVAL                         R11 1
      137 GETTABLEKS                       R11 R11 K35 ["FONT"]
      139 SETTABLEKS                       R11 R10 K25 ["Font"]
      141 GETIMPORT                        R11 K38 [Enum.TextXAlignment.Left]
      143 SETTABLEKS                       R11 R10 K28 ["TextXAlignment"]
      145 CALL                             R8 2 1
      146 SETTABLEKS                       R8 R7 K19 ["Description"]
      148 CALL                             R4 3 -1
      149 RETURN                           R4 -1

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
       23 GETTABLEKS                       R4 R0 K8 ["Src"]
       25 GETTABLEKS                       R4 R4 K9 ["Util"]
       27 GETIMPORT                        R5 K5 [require]
       29 GETTABLEKS                       R6 R4 K10 ["Constants"]
       31 CALL                             R5 1 1
       32 GETTABLEKS                       R6 R3 K11 ["ContextServices"]
       34 GETTABLEKS                       R7 R6 K12 ["withContext"]
       36 GETTABLEKS                       R8 R0 K8 ["Src"]
       38 GETTABLEKS                       R8 R8 K13 ["Components"]
       40 GETIMPORT                        R9 K5 [require]
       42 GETTABLEKS                       R10 R8 K14 ["DropdownMenu"]
       44 CALL                             R9 1 1
       45 GETTABLEKS                       R10 R2 K15 ["PureComponent"]
       47 LOADK                            R12 K16 ["AssetTypeSelector"]
       48 NAMECALL                         R10 R10 K17 ["extend"]
       50 CALL                             R10 2 1
       51 DUPCLOSURE                       R11 K18 [PROTO_1]
       52 SETTABLEKS                       R11 R10 K19 ["init"]
       54 DUPCLOSURE                       R11 K20 [PROTO_2]
       55 SETTABLEKS                       R11 R10 K21 ["getFirstSelectableIndex"]
       57 DUPCLOSURE                       R11 K22 [PROTO_3]
       58 CAPTURE                          VAL R2
       59 CAPTURE                          VAL R5
       60 CAPTURE                          VAL R9
       61 SETTABLEKS                       R11 R10 K23 ["render"]
       63 MOVE                             R11 R7
       64 DUPTABLE                         R12 K25 [{"Stylizer"}]
       65 GETTABLEKS                       R13 R6 K24 ["Stylizer"]
       67 SETTABLEKS                       R13 R12 K24 ["Stylizer"]
       69 CALL                             R11 1 1
       70 MOVE                             R12 R10
       71 CALL                             R11 1 1
       72 MOVE                             R10 R11
       73 RETURN                           R10 1
