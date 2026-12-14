PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["searchGeneration"]
        4 JUMPIFEQ                         R1 R2 ; [+2]
        6 LOADB                            R0 0 +1
        7 LOADB                            R0 1
        8 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["searchGeneration"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U0
        6 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isUnmounted"]
        3 JUMPIFNOT                        R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 0
        6 SETTABLEKS                       R0 R1 K1 ["searchQuery"]
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R2 R1 K2 ["searchGeneration"]
       11 ADDK                             R2 R2 K3 [1]
       12 SETTABLEKS                       R2 R1 K2 ["searchGeneration"]
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K4 ["props"]
       17 GETTABLEKS                       R1 R1 K5 ["updateStore"]
       19 DUPTABLE                         R2 K12 [{["fetchedAll"] = False, ["loadingPage"] = 0, ["overrideCursor"] = ""}]
       20 CALL                             R1 1 0
       21 GETUPVAL                         R1 0
       22 GETTABLEKS                       R1 R1 K13 ["state"]
       24 GETTABLEKS                       R1 R1 K14 ["selectItem"]
       26 GETUPVAL                         R2 0
       27 GETTABLEKS                       R2 R2 K4 ["props"]
       29 GETTABLEKS                       R2 R2 K15 ["getOverrideAssets"]
       31 GETUPVAL                         R3 0
       32 GETTABLEKS                       R3 R3 K4 ["props"]
       34 GETTABLEKS                       R3 R3 K16 ["Network"]
       36 GETTABLEKS                       R3 R3 K17 ["networkInterface"]
       38 GETUPVAL                         R4 0
       39 GETTABLEKS                       R4 R4 K4 ["props"]
       41 GETTABLEKS                       R4 R4 K18 ["assetTypeEnum"]
       43 GETUPVAL                         R5 0
       44 GETTABLEKS                       R5 R5 K4 ["props"]
       46 GETTABLEKS                       R5 R5 K19 ["assetSubType"]
       48 GETTABLEKS                       R6 R1 K20 ["creatorType"]
       50 GETTABLEKS                       R7 R1 K21 ["creatorId"]
       52 LOADN                            R8 1
       53 MOVE                             R9 R0
       54 GETUPVAL                         R10 0
       55 GETTABLEKS                       R10 R10 K22 ["createIsCurrentRequest"]
       57 CALL                             R10 0 -1
       58 CALL                             R2 -1 0
       59 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"filterID"}]
        2 SETTABLEKS                       R0 R3 K0 ["filterID"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 1
        8 CALL                             R1 0 1
        9 JUMPIFNOT                        R1 ; [+31]
       10 GETUPVAL                         R1 2
       11 MOVE                             R2 R0
       12 CALL                             R1 1 1
       13 JUMPIFNOTEQKNIL                  R1 ; [+8]
       15 GETIMPORT                        R2 K5 [string.gsub]
       17 MOVE                             R3 R0
       18 LOADK                            R4 K6 ["%D"]
       19 LOADK                            R5 K7 [""]
       20 CALL                             R2 3 1
       21 JUMP                             ; [+1]
       22 MOVE                             R2 R1
       23 GETUPVAL                         R3 0
       24 GETTABLEKS                       R3 R3 K8 ["props"]
       26 GETTABLEKS                       R3 R3 K9 ["onOverrideAssetSelected"]
       28 LOADNIL                          R4
       29 CALL                             R3 1 0
       30 GETUPVAL                         R3 0
       31 GETTABLEKS                       R3 R3 K8 ["props"]
       33 GETTABLEKS                       R3 R3 K10 ["clearOverrideAssetChange"]
       35 CALL                             R3 0 0
       36 GETUPVAL                         R3 0
       37 GETTABLEKS                       R3 R3 K11 ["debouncedSearch"]
       39 MOVE                             R4 R2
       40 CALL                             R3 1 0
       41 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["dropdownContent"]
        3 GETTABLE                         R1 R2 R0
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K1 ["props"]
        7 GETTABLEKS                       R2 R2 K2 ["updateStore"]
        9 DUPTABLE                         R3 K9 [{["fetchedAll"] = False, ["loadingPage"] = 0, ["overrideCursor"] = ""}]
       10 CALL                             R2 1 0
       11 GETUPVAL                         R2 1
       12 CALL                             R2 0 1
       13 JUMPIFNOT                        R2 ; [+6]
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R3 R2 K10 ["searchGeneration"]
       17 ADDK                             R3 R3 K11 [1]
       18 SETTABLEKS                       R3 R2 K10 ["searchGeneration"]
       20 GETUPVAL                         R2 0
       21 GETTABLEKS                       R2 R2 K1 ["props"]
       23 GETTABLEKS                       R2 R2 K12 ["getOverrideAssets"]
       25 GETUPVAL                         R3 0
       26 GETTABLEKS                       R3 R3 K1 ["props"]
       28 GETTABLEKS                       R3 R3 K13 ["Network"]
       30 GETTABLEKS                       R3 R3 K14 ["networkInterface"]
       32 GETUPVAL                         R4 0
       33 GETTABLEKS                       R4 R4 K1 ["props"]
       35 GETTABLEKS                       R4 R4 K15 ["assetTypeEnum"]
       37 GETUPVAL                         R5 0
       38 GETTABLEKS                       R5 R5 K1 ["props"]
       40 GETTABLEKS                       R5 R5 K16 ["assetSubType"]
       42 GETTABLEKS                       R6 R1 K17 ["creatorType"]
       44 GETTABLEKS                       R7 R1 K18 ["creatorId"]
       46 LOADN                            R8 1
       47 GETUPVAL                         R10 1
       48 CALL                             R10 0 1
       49 JUMPIFNOT                        R10 ; [+4]
       50 GETUPVAL                         R9 0
       51 GETTABLEKS                       R9 R9 K19 ["searchQuery"]
       53 JUMP                             ; [+1]
       54 LOADNIL                          R9
       55 GETUPVAL                         R11 1
       56 CALL                             R11 0 1
       57 JUMPIFNOT                        R11 ; [+5]
       58 GETUPVAL                         R10 0
       59 GETTABLEKS                       R10 R10 K20 ["createIsCurrentRequest"]
       61 CALL                             R10 0 1
       62 JUMP                             ; [+1]
       63 LOADNIL                          R10
       64 CALL                             R2 8 0
       65 GETUPVAL                         R2 0
       66 DUPTABLE                         R4 K23 [{"selectIndex", "selectItem"}]
       67 SETTABLEKS                       R0 R4 K21 ["selectIndex"]
       69 SETTABLEKS                       R1 R4 K22 ["selectItem"]
       71 NAMECALL                         R2 R2 K24 ["setState"]
       73 CALL                             R2 2 0
       74 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["state"]
        3 GETTABLEKS                       R1 R1 K1 ["selectItem"]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K2 ["props"]
        8 GETTABLEKS                       R2 R2 K3 ["getOverrideAssets"]
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K2 ["props"]
       13 GETTABLEKS                       R3 R3 K4 ["Network"]
       15 GETTABLEKS                       R3 R3 K5 ["networkInterface"]
       17 GETUPVAL                         R4 0
       18 GETTABLEKS                       R4 R4 K2 ["props"]
       20 GETTABLEKS                       R4 R4 K6 ["assetTypeEnum"]
       22 GETUPVAL                         R5 0
       23 GETTABLEKS                       R5 R5 K2 ["props"]
       25 GETTABLEKS                       R5 R5 K7 ["assetSubType"]
       27 GETTABLEKS                       R6 R1 K8 ["creatorType"]
       29 GETTABLEKS                       R7 R1 K9 ["creatorId"]
       31 MOVE                             R8 R0
       32 GETUPVAL                         R10 1
       33 CALL                             R10 0 1
       34 JUMPIFNOT                        R10 ; [+4]
       35 GETUPVAL                         R9 0
       36 GETTABLEKS                       R9 R9 K10 ["searchQuery"]
       38 JUMP                             ; [+1]
       39 LOADNIL                          R9
       40 GETUPVAL                         R11 1
       41 CALL                             R11 0 1
       42 JUMPIFNOT                        R11 ; [+5]
       43 GETUPVAL                         R10 0
       44 GETTABLEKS                       R10 R10 K11 ["createIsCurrentRequest"]
       46 CALL                             R10 0 1
       47 JUMP                             ; [+1]
       48 LOADNIL                          R10
       49 CALL                             R2 8 0
       50 RETURN                           R0 0

PROTO_6:
        0 NEWTABLE                         R2 0 1
        2 DUPTABLE                         R3 K5 [{[1] = "Me", ["creatorType"] = "User", ["creatorId"]}]
        3 GETUPVAL                         R4 0
        4 CALL                             R4 0 1
        5 SETTABLEKS                       R4 R3 K4 ["creatorId"]
        7 SETLIST                          R2 R3 1 [1]
        9 SETTABLEKS                       R2 R0 K6 ["dropdownContent"]
       11 LOADB                            R2 0
       12 SETTABLEKS                       R2 R0 K7 ["groupAdded"]
       14 DUPTABLE                         R2 K13 [{["selectIndex"] = 1, ["selectItem"], ["filterID"] = ""}]
       15 GETTABLEKS                       R4 R0 K6 ["dropdownContent"]
       17 GETTABLEN                        R3 R4 1
       18 SETTABLEKS                       R3 R2 K10 ["selectItem"]
       20 SETTABLEKS                       R2 R0 K14 ["state"]
       22 GETUPVAL                         R2 1
       23 CALL                             R2 0 1
       24 JUMPIFNOT                        R2 ; [+20]
       25 LOADK                            R2 K12 [""]
       26 SETTABLEKS                       R2 R0 K15 ["searchQuery"]
       28 LOADN                            R2 0
       29 SETTABLEKS                       R2 R0 K16 ["searchGeneration"]
       31 LOADB                            R2 0
       32 SETTABLEKS                       R2 R0 K17 ["isUnmounted"]
       34 NEWCLOSURE                       R2 P0
       35 CAPTURE                          VAL R0
       36 SETTABLEKS                       R2 R0 K18 ["createIsCurrentRequest"]
       38 GETUPVAL                         R2 2
       39 NEWCLOSURE                       R3 P1
       40 CAPTURE                          VAL R0
       41 GETUPVAL                         R4 3
       42 CALL                             R2 2 1
       43 SETTABLEKS                       R2 R0 K19 ["debouncedSearch"]
       45 NEWCLOSURE                       R2 P2
       46 CAPTURE                          VAL R0
       47 CAPTURE                          UPVAL U1
       48 CAPTURE                          UPVAL U4
       49 SETTABLEKS                       R2 R0 K20 ["onFilterIDChanged"]
       51 NEWCLOSURE                       R2 P3
       52 CAPTURE                          VAL R0
       53 CAPTURE                          UPVAL U1
       54 SETTABLEKS                       R2 R0 K21 ["onDropDownSelect"]
       56 NEWCLOSURE                       R2 P4
       57 CAPTURE                          VAL R0
       58 CAPTURE                          UPVAL U1
       59 SETTABLEKS                       R2 R0 K22 ["getOverrideAssetsFunc"]
       61 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R2 R0 K0 ["dropdownContent"]
        2 GETTABLEN                        R1 R2 1
        3 GETUPVAL                         R2 0
        4 CALL                             R2 0 1
        5 JUMPIFNOT                        R2 ; [+6]
        6 GETTABLEKS                       R2 R0 K1 ["props"]
        8 GETTABLEKS                       R2 R2 K2 ["updateStore"]
       10 DUPTABLE                         R3 K9 [{["fetchedAll"] = False, ["loadingPage"] = 0, ["overrideCursor"] = ""}]
       11 CALL                             R2 1 0
       12 GETTABLEKS                       R2 R0 K1 ["props"]
       14 GETTABLEKS                       R2 R2 K10 ["getOverrideAssets"]
       16 GETTABLEKS                       R3 R0 K1 ["props"]
       18 GETTABLEKS                       R3 R3 K11 ["Network"]
       20 GETTABLEKS                       R3 R3 K12 ["networkInterface"]
       22 GETTABLEKS                       R4 R0 K1 ["props"]
       24 GETTABLEKS                       R4 R4 K13 ["assetTypeEnum"]
       26 GETTABLEKS                       R5 R0 K1 ["props"]
       28 GETTABLEKS                       R5 R5 K14 ["assetSubType"]
       30 GETTABLEKS                       R6 R1 K15 ["creatorType"]
       32 GETTABLEKS                       R7 R1 K16 ["creatorId"]
       34 LOADN                            R8 1
       35 GETUPVAL                         R10 0
       36 CALL                             R10 0 1
       37 JUMPIFNOT                        R10 ; [+3]
       38 GETTABLEKS                       R9 R0 K17 ["searchQuery"]
       40 JUMP                             ; [+1]
       41 LOADNIL                          R9
       42 GETUPVAL                         R11 0
       43 CALL                             R11 0 1
       44 JUMPIFNOT                        R11 ; [+4]
       45 GETTABLEKS                       R10 R0 K18 ["createIsCurrentRequest"]
       47 CALL                             R10 0 1
       48 JUMP                             ; [+1]
       49 LOADNIL                          R10
       50 CALL                             R2 8 0
       51 GETTABLEKS                       R2 R0 K1 ["props"]
       53 GETTABLEKS                       R2 R2 K19 ["getManageableGroups"]
       55 GETTABLEKS                       R3 R0 K1 ["props"]
       57 GETTABLEKS                       R3 R3 K11 ["Network"]
       59 GETTABLEKS                       R3 R3 K12 ["networkInterface"]
       61 CALL                             R2 1 0
       62 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+8]
        3 LOADB                            R1 1
        4 SETTABLEKS                       R1 R0 K0 ["isUnmounted"]
        6 GETTABLEKS                       R1 R0 K1 ["searchGeneration"]
        8 ADDK                             R1 R1 K2 [1]
        9 SETTABLEKS                       R1 R0 K1 ["searchGeneration"]
       11 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Stylizer"]
        6 GETTABLEKS                       R4 R3 K3 ["assetConfig"]
        8 GETTABLEKS                       R5 R1 K4 ["LayoutOrder"]
       10 GETTABLEKS                       R6 R1 K5 ["Size"]
       12 GETTABLEKS                       R7 R1 K6 ["assetTypeEnum"]
       14 GETTABLEKS                       R8 R1 K7 ["instances"]
       16 GETTABLEKS                       R9 R1 K8 ["onOverrideAssetSelected"]
       18 GETTABLEKS                       R10 R1 K9 ["resultsArray"]
       20 GETTABLEKS                       R11 R2 K10 ["selectIndex"]
       22 GETUPVAL                         R12 0
       23 GETTABLEKS                       R12 R12 K11 ["getOwnerDropDownContent"]
       25 GETTABLEKS                       R13 R1 K12 ["manageableGroups"]
       27 GETTABLEKS                       R14 R1 K13 ["Localization"]
       29 CALL                             R12 2 1
       30 SETTABLEKS                       R12 R0 K14 ["dropdownContent"]
       32 GETIMPORT                        R13 K18 [Enum.AssetType.Animation]
       34 JUMPIFEQ                         R7 R13 ; [+2]
       36 LOADB                            R12 0 +1
       37 LOADB                            R12 1
       38 MOVE                             R13 R12
       39 JUMPIFNOT                        R13 ; [+11]
       40 GETUPVAL                         R14 1
       41 GETTABLEKS                       R14 R14 K19 ["FLOW_TYPE"]
       43 GETTABLEKS                       R14 R14 K20 ["DOWNLOAD_FLOW"]
       45 GETTABLEKS                       R15 R1 K21 ["screenFlowType"]
       47 JUMPIFEQ                         R14 R15 ; [+2]
       49 LOADB                            R13 0 +1
       50 LOADB                            R13 1
       51 GETTABLEKS                       R14 R2 K22 ["filterID"]
       53 LOADB                            R15 0
       54 JUMPIFNOT                        R14 ; [+9]
       55 GETIMPORT                        R16 K25 [utf8.len]
       57 MOVE                             R17 R14
       58 CALL                             R16 1 1
       59 LOADN                            R17 10
       60 JUMPIFLT                         R17 R16 ; [+2]
       62 LOADB                            R15 0 +1
       63 LOADB                            R15 1
       64 GETUPVAL                         R16 2
       65 GETTABLEKS                       R16 R16 K26 ["createElement"]
       67 LOADK                            R17 K27 ["Frame"]
       68 DUPTABLE                         R18 K32 [{["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"]}]
       69 SETTABLEKS                       R6 R18 K5 ["Size"]
       71 SETTABLEKS                       R5 R18 K4 ["LayoutOrder"]
       73 DUPTABLE                         R19 K39 [{"UIPadding", "UIListLayout", "Title", "DropdownAndAnimationIdContainer", "DropdownMenu", "ScrollingItems"}]
       74 GETUPVAL                         R20 2
       75 GETTABLEKS                       R20 R20 K26 ["createElement"]
       77 LOADK                            R21 K33 ["UIPadding"]
       78 DUPTABLE                         R22 K44 [{"PaddingBottom", "PaddingLeft", "PaddingRight", "PaddingTop"}]
       79 GETIMPORT                        R23 K47 [UDim.new]
       81 LOADN                            R24 0
       82 LOADN                            R25 46
       83 CALL                             R23 2 1
       84 SETTABLEKS                       R23 R22 K40 ["PaddingBottom"]
       86 GETIMPORT                        R23 K47 [UDim.new]
       88 LOADN                            R24 0
       89 LOADN                            R25 24
       90 CALL                             R23 2 1
       91 SETTABLEKS                       R23 R22 K41 ["PaddingLeft"]
       93 GETIMPORT                        R23 K47 [UDim.new]
       95 LOADN                            R24 0
       96 LOADN                            R25 24
       97 CALL                             R23 2 1
       98 SETTABLEKS                       R23 R22 K42 ["PaddingRight"]
      100 GETIMPORT                        R23 K47 [UDim.new]
      102 LOADN                            R24 0
      103 LOADN                            R25 46
      104 CALL                             R23 2 1
      105 SETTABLEKS                       R23 R22 K43 ["PaddingTop"]
      107 CALL                             R20 2 1
      108 SETTABLEKS                       R20 R19 K33 ["UIPadding"]
      110 GETUPVAL                         R20 2
      111 GETTABLEKS                       R20 R20 K26 ["createElement"]
      113 LOADK                            R21 K34 ["UIListLayout"]
      114 DUPTABLE                         R22 K53 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder", "Padding"}]
      115 GETIMPORT                        R23 K55 [Enum.FillDirection.Vertical]
      117 SETTABLEKS                       R23 R22 K48 ["FillDirection"]
      119 GETIMPORT                        R23 K57 [Enum.HorizontalAlignment.Left]
      121 SETTABLEKS                       R23 R22 K49 ["HorizontalAlignment"]
      123 GETIMPORT                        R23 K59 [Enum.VerticalAlignment.Top]
      125 SETTABLEKS                       R23 R22 K50 ["VerticalAlignment"]
      127 GETIMPORT                        R23 K60 [Enum.SortOrder.LayoutOrder]
      129 SETTABLEKS                       R23 R22 K51 ["SortOrder"]
      131 GETIMPORT                        R23 K47 [UDim.new]
      133 LOADN                            R24 0
      134 LOADN                            R25 20
      135 CALL                             R23 2 1
      136 SETTABLEKS                       R23 R22 K52 ["Padding"]
      138 CALL                             R20 2 1
      139 SETTABLEKS                       R20 R19 K34 ["UIListLayout"]
      141 GETUPVAL                         R20 2
      142 GETTABLEKS                       R20 R20 K26 ["createElement"]
      144 LOADK                            R21 K61 ["TextLabel"]
      145 DUPTABLE                         R22 K68 [{["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["Text"], ["Font"], ["TextSize"], ["TextColor3"], ["TextXAlignment"], ["TextYAlignment"], ["LayoutOrder"] = 1}]
      146 GETIMPORT                        R23 K70 [UDim2.new]
      148 LOADN                            R24 1
      149 LOADN                            R25 0
      150 LOADN                            R26 0
      151 LOADN                            R27 30
      152 CALL                             R23 4 1
      153 SETTABLEKS                       R23 R22 K5 ["Size"]
      155 JUMPIFNOT                        R13 ; [+8]
      156 GETTABLEKS                       R23 R1 K13 ["Localization"]
      158 LOADK                            R25 K71 ["AssetConfigFooter"]
      159 LOADK                            R26 K72 ["ImportTitle"]
      160 NAMECALL                         R23 R23 K73 ["getText"]
      162 CALL                             R23 3 1
      163 JUMP                             ; [+7]
      164 GETTABLEKS                       R23 R1 K13 ["Localization"]
      166 LOADK                            R25 K71 ["AssetConfigFooter"]
      167 LOADK                            R26 K74 ["OverrideTitle"]
      168 NAMECALL                         R23 R23 K73 ["getText"]
      170 CALL                             R23 3 1
      171 SETTABLEKS                       R23 R22 K62 ["Text"]
      173 GETUPVAL                         R23 3
      174 GETTABLEKS                       R23 R23 K75 ["FONT"]
      176 SETTABLEKS                       R23 R22 K63 ["Font"]
      178 GETUPVAL                         R23 3
      179 GETTABLEKS                       R23 R23 K76 ["FONT_SIZE_LARGE"]
      181 SETTABLEKS                       R23 R22 K64 ["TextSize"]
      183 GETTABLEKS                       R23 R4 K77 ["textColor"]
      185 SETTABLEKS                       R23 R22 K65 ["TextColor3"]
      187 GETIMPORT                        R23 K78 [Enum.TextXAlignment.Left]
      189 SETTABLEKS                       R23 R22 K66 ["TextXAlignment"]
      191 GETIMPORT                        R23 K80 [Enum.TextYAlignment.Center]
      193 SETTABLEKS                       R23 R22 K67 ["TextYAlignment"]
      195 CALL                             R20 2 1
      196 SETTABLEKS                       R20 R19 K35 ["Title"]
      198 MOVE                             R20 R12
      199 JUMPIFNOT                        R20 ; [+133]
      200 GETUPVAL                         R20 2
      201 GETTABLEKS                       R20 R20 K26 ["createElement"]
      203 LOADK                            R21 K27 ["Frame"]
      204 DUPTABLE                         R22 K82 [{["LayoutOrder"] = 2, ["BackgroundTransparency"] = 1, ["Size"]}]
      205 GETIMPORT                        R23 K70 [UDim2.new]
      207 LOADN                            R24 1
      208 LOADN                            R25 -20
      209 LOADN                            R26 0
      210 LOADN                            R27 40
      211 CALL                             R23 4 1
      212 SETTABLEKS                       R23 R22 K5 ["Size"]
      214 DUPTABLE                         R23 K84 [{"UIListLayout", "DropdownMenu", "AnimationIdFilter"}]
      215 GETUPVAL                         R24 2
      216 GETTABLEKS                       R24 R24 K26 ["createElement"]
      218 LOADK                            R25 K34 ["UIListLayout"]
      219 DUPTABLE                         R26 K53 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder", "Padding"}]
      220 GETIMPORT                        R27 K86 [Enum.FillDirection.Horizontal]
      222 SETTABLEKS                       R27 R26 K48 ["FillDirection"]
      224 GETIMPORT                        R27 K57 [Enum.HorizontalAlignment.Left]
      226 SETTABLEKS                       R27 R26 K49 ["HorizontalAlignment"]
      228 GETIMPORT                        R27 K59 [Enum.VerticalAlignment.Top]
      230 SETTABLEKS                       R27 R26 K50 ["VerticalAlignment"]
      232 GETIMPORT                        R27 K60 [Enum.SortOrder.LayoutOrder]
      234 SETTABLEKS                       R27 R26 K51 ["SortOrder"]
      236 GETIMPORT                        R27 K47 [UDim.new]
      238 LOADN                            R28 0
      239 LOADN                            R29 20
      240 CALL                             R27 2 1
      241 SETTABLEKS                       R27 R26 K52 ["Padding"]
      243 CALL                             R24 2 1
      244 SETTABLEKS                       R24 R23 K34 ["UIListLayout"]
      246 GETUPVAL                         R24 2
      247 GETTABLEKS                       R24 R24 K26 ["createElement"]
      249 GETUPVAL                         R25 4
      250 DUPTABLE                         R26 K92 [{["Size"], ["selectedDropDownIndex"], ["rowHeight"] = 40, ["items"], ["onItemClicked"], ["LayoutOrder"] = 1}]
      251 GETIMPORT                        R27 K94 [UDim2.fromOffset]
      253 LOADN                            R28 336
      254 LOADN                            R29 40
      255 CALL                             R27 2 1
      256 SETTABLEKS                       R27 R26 K5 ["Size"]
      258 SETTABLEKS                       R11 R26 K87 ["selectedDropDownIndex"]
      260 GETTABLEKS                       R27 R0 K14 ["dropdownContent"]
      262 SETTABLEKS                       R27 R26 K90 ["items"]
      264 GETTABLEKS                       R27 R0 K95 ["onDropDownSelect"]
      266 SETTABLEKS                       R27 R26 K91 ["onItemClicked"]
      268 CALL                             R24 2 1
      269 SETTABLEKS                       R24 R23 K37 ["DropdownMenu"]
      271 NOT                              R24 R13
      272 JUMPIFNOT                        R24 ; [+57]
      273 GETUPVAL                         R24 2
      274 GETTABLEKS                       R24 R24 K26 ["createElement"]
      276 LOADK                            R25 K27 ["Frame"]
      277 DUPTABLE                         R26 K96 [{["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"] = 2}]
      278 GETIMPORT                        R27 K70 [UDim2.new]
      280 LOADN                            R28 1
      281 LOADN                            R29 -336
      282 LOADN                            R30 0
      283 LOADN                            R31 90
      284 CALL                             R27 4 1
      285 SETTABLEKS                       R27 R26 K5 ["Size"]
      287 DUPTABLE                         R27 K98 [{"TextField"}]
      288 GETUPVAL                         R28 2
      289 GETTABLEKS                       R28 R28 K26 ["createElement"]
      291 GETUPVAL                         R29 5
      292 DUPTABLE                         R30 K102 [{"OnTextChanged", "PlaceholderText", "Size", "Style", "Text"}]
      293 GETTABLEKS                       R31 R0 K103 ["onFilterIDChanged"]
      295 SETTABLEKS                       R31 R30 K99 ["OnTextChanged"]
      297 GETTABLEKS                       R31 R1 K13 ["Localization"]
      299 LOADK                            R33 K104 ["AssetConfigAnimation"]
      300 LOADK                            R34 K105 ["FilterID"]
      301 NAMECALL                         R31 R31 K73 ["getText"]
      303 CALL                             R31 3 1
      304 SETTABLEKS                       R31 R30 K100 ["PlaceholderText"]
      306 GETIMPORT                        R31 K70 [UDim2.new]
      308 LOADN                            R32 1
      309 GETUPVAL                         R34 1
      310 GETTABLEKS                       R34 R34 K106 ["TITLE_GUTTER_WIDTH"]
      312 MINUS                            R33 R34
      313 LOADN                            R34 0
      314 LOADN                            R35 40
      315 CALL                             R31 4 1
      316 SETTABLEKS                       R31 R30 K5 ["Size"]
      318 JUMPIFNOT                        R15 ; [+2]
      319 LOADK                            R31 K107 ["FilledRoundedRedBorder"]
      320 JUMP                             ; [+1]
      321 LOADK                            R31 K108 ["FilledRoundedBorder"]
      322 SETTABLEKS                       R31 R30 K101 ["Style"]
      324 SETTABLEKS                       R14 R30 K62 ["Text"]
      326 CALL                             R28 2 1
      327 SETTABLEKS                       R28 R27 K97 ["TextField"]
      329 CALL                             R24 3 1
      330 SETTABLEKS                       R24 R23 K83 ["AnimationIdFilter"]
      332 CALL                             R20 3 1
      333 SETTABLEKS                       R20 R19 K36 ["DropdownAndAnimationIdContainer"]
      335 NOT                              R20 R12
      336 JUMPIFNOT                        R20 ; [+23]
      337 GETUPVAL                         R20 2
      338 GETTABLEKS                       R20 R20 K26 ["createElement"]
      340 GETUPVAL                         R21 4
      341 DUPTABLE                         R22 K109 [{["Size"], ["selectedDropDownIndex"], ["rowHeight"] = 40, ["items"], ["onItemClicked"], ["LayoutOrder"] = 2}]
      342 GETIMPORT                        R23 K94 [UDim2.fromOffset]
      344 LOADN                            R24 336
      345 LOADN                            R25 40
      346 CALL                             R23 2 1
      347 SETTABLEKS                       R23 R22 K5 ["Size"]
      349 SETTABLEKS                       R11 R22 K87 ["selectedDropDownIndex"]
      351 GETTABLEKS                       R23 R0 K14 ["dropdownContent"]
      353 SETTABLEKS                       R23 R22 K90 ["items"]
      355 GETTABLEKS                       R23 R0 K95 ["onDropDownSelect"]
      357 SETTABLEKS                       R23 R22 K91 ["onItemClicked"]
      359 CALL                             R20 2 1
      360 SETTABLEKS                       R20 R19 K37 ["DropdownMenu"]
      362 GETTABLEKS                       R21 R1 K110 ["loadingPage"]
      364 JUMPIFNOTEQKN                    R21 K29 [1] ; [+42]
      366 GETUPVAL                         R20 2
      367 GETTABLEKS                       R20 R20 K26 ["createElement"]
      369 LOADK                            R21 K27 ["Frame"]
      370 DUPTABLE                         R22 K112 [{["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"] = 3}]
      371 GETIMPORT                        R23 K70 [UDim2.new]
      373 LOADN                            R24 1
      374 LOADN                            R25 0
      375 LOADN                            R26 1
      376 LOADN                            R27 -70
      377 CALL                             R23 4 1
      378 SETTABLEKS                       R23 R22 K5 ["Size"]
      380 DUPTABLE                         R23 K114 [{"LoadingIndicator"}]
      381 GETUPVAL                         R24 6
      382 GETTABLEKS                       R24 R24 K26 ["createElement"]
      384 GETUPVAL                         R25 7
      385 GETTABLEKS                       R25 R25 K115 ["Loading"]
      387 DUPTABLE                         R26 K118 [{"AnchorPoint", "Position"}]
      388 GETIMPORT                        R27 K120 [Vector2.new]
      390 LOADK                            R28 K121 [0.5]
      391 LOADK                            R29 K121 [0.5]
      392 CALL                             R27 2 1
      393 SETTABLEKS                       R27 R26 K116 ["AnchorPoint"]
      395 GETIMPORT                        R27 K123 [UDim2.fromScale]
      397 LOADK                            R28 K121 [0.5]
      398 LOADK                            R29 K121 [0.5]
      399 CALL                             R27 2 1
      400 SETTABLEKS                       R27 R26 K117 ["Position"]
      402 CALL                             R24 2 1
      403 SETTABLEKS                       R24 R23 K113 ["LoadingIndicator"]
      405 CALL                             R20 3 1
      406 JUMP                             ; [+36]
      407 GETUPVAL                         R20 2
      408 GETTABLEKS                       R20 R20 K26 ["createElement"]
      410 GETUPVAL                         R21 8
      411 DUPTABLE                         R22 K125 [{["Size"], ["assetTypeEnum"], ["instances"], ["resultsArray"], ["onOverrideAssetSelected"], ["getOverrideAssets"], ["filterID"], ["LayoutOrder"] = 3}]
      412 GETIMPORT                        R23 K70 [UDim2.new]
      414 LOADN                            R24 1
      415 LOADN                            R25 0
      416 LOADN                            R26 1
      417 LOADN                            R27 -70
      418 CALL                             R23 4 1
      419 SETTABLEKS                       R23 R22 K5 ["Size"]
      421 SETTABLEKS                       R7 R22 K6 ["assetTypeEnum"]
      423 SETTABLEKS                       R8 R22 K7 ["instances"]
      425 SETTABLEKS                       R10 R22 K9 ["resultsArray"]
      427 SETTABLEKS                       R9 R22 K8 ["onOverrideAssetSelected"]
      429 GETTABLEKS                       R23 R0 K126 ["getOverrideAssetsFunc"]
      431 SETTABLEKS                       R23 R22 K124 ["getOverrideAssets"]
      433 GETUPVAL                         R24 9
      434 CALL                             R24 0 1
      435 JUMPIFNOT                        R24 ; [+2]
      436 LOADK                            R23 K127 [""]
      437 JUMP                             ; [+2]
      438 GETTABLEKS                       R23 R2 K22 ["filterID"]
      440 SETTABLEKS                       R23 R22 K22 ["filterID"]
      442 CALL                             R20 2 1
      443 SETTABLEKS                       R20 R19 K38 ["ScrollingItems"]
      445 CALL                             R16 3 -1
      446 RETURN                           R16 -1

PROTO_10:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R0 R2
        5 DUPTABLE                         R2 K6 [{"totalResults", "resultsArray", "manageableGroups", "assetTypeEnum", "assetSubType", "loadingPage"}]
        6 GETTABLEKS                       R3 R0 K0 ["totalResults"]
        8 SETTABLEKS                       R3 R2 K0 ["totalResults"]
       10 GETTABLEKS                       R3 R0 K1 ["resultsArray"]
       12 SETTABLEKS                       R3 R2 K1 ["resultsArray"]
       14 GETTABLEKS                       R3 R0 K2 ["manageableGroups"]
       16 JUMPIF                           R3 ; [+2]
       17 NEWTABLE                         R3 0 0
       19 SETTABLEKS                       R3 R2 K2 ["manageableGroups"]
       21 GETTABLEKS                       R3 R0 K3 ["assetTypeEnum"]
       23 SETTABLEKS                       R3 R2 K3 ["assetTypeEnum"]
       25 GETTABLEKS                       R3 R0 K4 ["assetSubType"]
       27 SETTABLEKS                       R3 R2 K4 ["assetSubType"]
       29 GETTABLEKS                       R4 R0 K5 ["loadingPage"]
       31 ORK                              R3 R4 K7 [0]
       32 SETTABLEKS                       R3 R2 K5 ["loadingPage"]
       34 GETTABLEKS                       R3 R0 K8 ["screenFlowType"]
       36 SETTABLEKS                       R3 R2 K8 ["screenFlowType"]
       38 RETURN                           R2 1

PROTO_11:
        0 GETUPVAL                         R8 0
        1 GETUPVAL                         R9 1
        2 MOVE                             R10 R0
        3 MOVE                             R11 R1
        4 MOVE                             R12 R2
        5 MOVE                             R13 R3
        6 MOVE                             R14 R4
        7 MOVE                             R15 R5
        8 MOVE                             R16 R6
        9 MOVE                             R17 R7
       10 CALL                             R9 8 -1
       11 CALL                             R8 -1 0
       12 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETTABLEKS                       R2 R2 K0 ["OVERRIDE_ASSET_ID"]
        5 CALL                             R1 1 -1
        6 CALL                             R0 -1 0
        7 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_15:
        0 DUPTABLE                         R1 K4 [{"getOverrideAssets", "clearOverrideAssetChange", "getManageableGroups", "updateStore"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["getOverrideAssets"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          UPVAL U2
       10 SETTABLEKS                       R2 R1 K1 ["clearOverrideAssetChange"]
       12 NEWCLOSURE                       R2 P2
       13 CAPTURE                          VAL R0
       14 CAPTURE                          UPVAL U3
       15 SETTABLEKS                       R2 R1 K2 ["getManageableGroups"]
       17 NEWCLOSURE                       R2 P3
       18 CAPTURE                          VAL R0
       19 CAPTURE                          UPVAL U4
       20 SETTABLEKS                       R2 R1 K3 ["updateStore"]
       22 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETTABLEKS                       R1 R0 K3 ["Packages"]
       13 GETIMPORT                        R2 K5 [require]
       15 GETTABLEKS                       R3 R1 K6 ["React"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R1 K7 ["Roact"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R1 K8 ["RoactRodux"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K5 [require]
       30 GETTABLEKS                       R6 R1 K9 ["Foundation"]
       32 CALL                             R5 1 1
       33 GETTABLEKS                       R6 R0 K10 ["Src"]
       35 GETTABLEKS                       R6 R6 K11 ["Components"]
       37 GETTABLEKS                       R6 R6 K12 ["AssetConfiguration"]
       39 GETIMPORT                        R7 K5 [require]
       41 GETTABLEKS                       R8 R6 K13 ["OverrideAssetView"]
       43 CALL                             R7 1 1
       44 GETIMPORT                        R8 K5 [require]
       46 GETTABLEKS                       R9 R0 K10 ["Src"]
       48 GETTABLEKS                       R9 R9 K11 ["Components"]
       50 GETTABLEKS                       R9 R9 K14 ["DropdownMenu"]
       52 CALL                             R8 1 1
       53 GETTABLEKS                       R9 R0 K10 ["Src"]
       55 GETTABLEKS                       R9 R9 K15 ["Util"]
       57 GETIMPORT                        R10 K5 [require]
       59 GETTABLEKS                       R11 R9 K16 ["Constants"]
       61 CALL                             R10 1 1
       62 GETIMPORT                        R11 K5 [require]
       64 GETTABLEKS                       R12 R9 K17 ["AssetConfigUtil"]
       66 CALL                             R11 1 1
       67 GETIMPORT                        R12 K5 [require]
       69 GETTABLEKS                       R13 R9 K18 ["getUserId"]
       71 CALL                             R12 1 1
       72 GETIMPORT                        R13 K5 [require]
       74 GETTABLEKS                       R14 R9 K19 ["AssetConfigConstants"]
       76 CALL                             R13 1 1
       77 GETIMPORT                        R14 K5 [require]
       79 GETTABLEKS                       R15 R9 K20 ["debounce"]
       81 CALL                             R14 1 1
       82 GETIMPORT                        R15 K5 [require]
       84 GETTABLEKS                       R16 R9 K21 ["parseAssetIdStringFromUrl"]
       86 CALL                             R15 1 1
       87 GETIMPORT                        R16 K5 [require]
       89 GETTABLEKS                       R17 R0 K10 ["Src"]
       91 GETTABLEKS                       R17 R17 K22 ["Flags"]
       93 GETTABLEKS                       R17 R17 K23 ["getFFlagToolboxOverrideAssetServerSearch"]
       95 CALL                             R16 1 1
       96 GETIMPORT                        R17 K5 [require]
       98 GETTABLEKS                       R18 R1 K24 ["Framework"]
      100 CALL                             R17 1 1
      101 GETTABLEKS                       R18 R17 K25 ["UI"]
      103 GETTABLEKS                       R19 R18 K26 ["DEPRECATED_TextInput"]
      105 GETTABLEKS                       R20 R17 K27 ["ContextServices"]
      107 GETTABLEKS                       R21 R20 K28 ["withContext"]
      109 GETIMPORT                        R22 K5 [require]
      111 GETTABLEKS                       R23 R0 K10 ["Src"]
      113 GETTABLEKS                       R23 R23 K27 ["ContextServices"]
      115 GETTABLEKS                       R23 R23 K29 ["NetworkContext"]
      117 CALL                             R22 1 1
      118 GETTABLEKS                       R23 R0 K10 ["Src"]
      120 GETTABLEKS                       R23 R23 K30 ["Networking"]
      122 GETTABLEKS                       R23 R23 K31 ["Requests"]
      124 GETIMPORT                        R24 K5 [require]
      126 GETTABLEKS                       R25 R23 K32 ["GetOverrideAssetRequest"]
      128 CALL                             R24 1 1
      129 GETIMPORT                        R25 K5 [require]
      131 GETTABLEKS                       R26 R23 K33 ["GetAssetConfigManageableGroupsRequest"]
      133 CALL                             R25 1 1
      134 GETIMPORT                        R26 K5 [require]
      136 GETTABLEKS                       R27 R0 K10 ["Src"]
      138 GETTABLEKS                       R27 R27 K34 ["Actions"]
      140 GETTABLEKS                       R27 R27 K35 ["UpdateAssetConfigStore"]
      142 CALL                             R26 1 1
      143 GETIMPORT                        R27 K5 [require]
      145 GETTABLEKS                       R28 R0 K10 ["Src"]
      147 GETTABLEKS                       R28 R28 K34 ["Actions"]
      149 GETTABLEKS                       R28 R28 K36 ["ClearChange"]
      151 CALL                             R27 1 1
      152 GETIMPORT                        R28 K38 [game]
      154 LOADK                            R30 K39 ["ToolboxLiveSearchDebounceWait"]
      155 NAMECALL                         R28 R28 K40 ["GetFastInt"]
      157 CALL                             R28 2 1
      158 GETTABLEKS                       R29 R3 K41 ["PureComponent"]
      160 LOADK                            R31 K42 ["OverrideAsset"]
      161 NAMECALL                         R29 R29 K43 ["extend"]
      163 CALL                             R29 2 1
      164 DUPCLOSURE                       R30 K44 [PROTO_6]
      165 CAPTURE                          VAL R12
      166 CAPTURE                          VAL R16
      167 CAPTURE                          VAL R14
      168 CAPTURE                          VAL R28
      169 CAPTURE                          VAL R15
      170 SETTABLEKS                       R30 R29 K45 ["init"]
      172 DUPCLOSURE                       R30 K46 [PROTO_7]
      173 CAPTURE                          VAL R16
      174 SETTABLEKS                       R30 R29 K47 ["didMount"]
      176 DUPCLOSURE                       R30 K48 [PROTO_8]
      177 CAPTURE                          VAL R16
      178 SETTABLEKS                       R30 R29 K49 ["willUnmount"]
      180 DUPCLOSURE                       R30 K50 [PROTO_9]
      181 CAPTURE                          VAL R11
      182 CAPTURE                          VAL R13
      183 CAPTURE                          VAL R3
      184 CAPTURE                          VAL R10
      185 CAPTURE                          VAL R8
      186 CAPTURE                          VAL R19
      187 CAPTURE                          VAL R2
      188 CAPTURE                          VAL R5
      189 CAPTURE                          VAL R7
      190 CAPTURE                          VAL R16
      191 SETTABLEKS                       R30 R29 K51 ["render"]
      193 DUPCLOSURE                       R30 K52 [PROTO_10]
      194 DUPCLOSURE                       R31 K53 [PROTO_15]
      195 CAPTURE                          VAL R24
      196 CAPTURE                          VAL R27
      197 CAPTURE                          VAL R13
      198 CAPTURE                          VAL R25
      199 CAPTURE                          VAL R26
      200 MOVE                             R32 R21
      201 DUPTABLE                         R33 K57 [{"Stylizer", "Localization", "Network"}]
      202 GETTABLEKS                       R34 R20 K54 ["Stylizer"]
      204 SETTABLEKS                       R34 R33 K54 ["Stylizer"]
      206 GETTABLEKS                       R34 R20 K55 ["Localization"]
      208 SETTABLEKS                       R34 R33 K55 ["Localization"]
      210 SETTABLEKS                       R22 R33 K56 ["Network"]
      212 CALL                             R32 1 1
      213 MOVE                             R33 R29
      214 CALL                             R32 1 1
      215 MOVE                             R29 R32
      216 GETTABLEKS                       R32 R4 K58 ["connect"]
      218 MOVE                             R33 R30
      219 MOVE                             R34 R31
      220 CALL                             R32 2 1
      221 MOVE                             R33 R29
      222 CALL                             R32 1 -1
      223 RETURN                           R32 -1
