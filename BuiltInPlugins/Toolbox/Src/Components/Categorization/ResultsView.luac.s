PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["pageInfo"]
        2 JUMPIF                           R1 ; [+2]
        3 NEWTABLE                         R1 0 0
        5 RETURN                           R1 1

PROTO_1:
        0 LOADK                            R1 K0 ["< "]
        1 GETUPVAL                         R2 0
        2 LOADK                            R4 K1 ["General"]
        3 LOADK                            R5 K2 ["BackToHome"]
        4 DUPTABLE                         R6 K4 [{"assetType"}]
        5 GETUPVAL                         R8 1
        6 GETUPVAL                         R9 0
        7 CALL                             R8 1 1
        8 GETUPVAL                         R9 2
        9 GETTABLEKS                       R9 R9 K5 ["CategoryName"]
       11 GETTABLE                         R7 R8 R9
       12 SETTABLEKS                       R7 R6 K3 ["assetType"]
       14 NAMECALL                         R2 R2 K6 ["getText"]
       16 CALL                             R2 4 1
       17 CONCAT                           R0 R1 R2
       18 GETUPVAL                         R1 3
       19 GETTABLEKS                       R1 R1 K7 ["createElement"]
       21 GETUPVAL                         R2 4
       22 DUPTABLE                         R3 K14 [{["LayoutOrder"] = 1, ["OnClick"], ["Style"] = "Unobtrusive", ["Text"]}]
       23 GETUPVAL                         R4 2
       24 GETTABLEKS                       R4 R4 K15 ["OnClickBack"]
       26 SETTABLEKS                       R4 R3 K10 ["OnClick"]
       28 SETTABLEKS                       R0 R3 K13 ["Text"]
       30 CALL                             R1 2 -1
       31 RETURN                           R1 -1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["loading"]
        2 JUMPIFNOT                        R1 ; [+55]
        3 GETTABLEKS                       R2 R0 K1 ["assetIds"]
        5 LENGTH                           R1 R2
        6 JUMPIFNOTEQKN                    R1 K2 [0] ; [+51]
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K3 ["createElement"]
       11 LOADK                            R2 K4 ["Frame"]
       12 DUPTABLE                         R3 K9 [{"BackgroundColor3", "LayoutOrder", "Position", "Size"}]
       13 GETUPVAL                         R4 1
       14 GETTABLEKS                       R4 R4 K10 ["backgroundColor"]
       16 SETTABLEKS                       R4 R3 K5 ["BackgroundColor3"]
       18 GETUPVAL                         R4 2
       19 GETTABLEKS                       R4 R4 K6 ["LayoutOrder"]
       21 SETTABLEKS                       R4 R3 K6 ["LayoutOrder"]
       23 GETUPVAL                         R4 2
       24 GETTABLEKS                       R4 R4 K7 ["Position"]
       26 SETTABLEKS                       R4 R3 K7 ["Position"]
       28 GETUPVAL                         R4 2
       29 GETTABLEKS                       R4 R4 K8 ["Size"]
       31 SETTABLEKS                       R4 R3 K8 ["Size"]
       33 DUPTABLE                         R4 K12 [{"LoadingIndicator"}]
       34 GETUPVAL                         R5 0
       35 GETTABLEKS                       R5 R5 K3 ["createElement"]
       37 GETUPVAL                         R6 3
       38 DUPTABLE                         R7 K14 [{"AnchorPoint", "Position"}]
       39 GETIMPORT                        R8 K17 [Vector2.new]
       41 LOADK                            R9 K18 [0.5]
       42 LOADK                            R10 K18 [0.5]
       43 CALL                             R8 2 1
       44 SETTABLEKS                       R8 R7 K13 ["AnchorPoint"]
       46 GETIMPORT                        R8 K21 [UDim2.fromScale]
       48 LOADK                            R9 K18 [0.5]
       49 LOADK                            R10 K18 [0.5]
       50 CALL                             R8 2 1
       51 SETTABLEKS                       R8 R7 K7 ["Position"]
       53 CALL                             R5 2 1
       54 SETTABLEKS                       R5 R4 K11 ["LoadingIndicator"]
       56 CALL                             R1 3 -1
       57 RETURN                           R1 -1
       58 GETUPVAL                         R1 4
       59 GETTABLEKS                       R1 R1 K22 ["categoryIsAudio"]
       61 GETUPVAL                         R2 2
       62 GETTABLEKS                       R2 R2 K23 ["CategoryName"]
       64 CALL                             R1 1 1
       65 JUMPIFNOT                        R1 ; [+48]
       66 GETUPVAL                         R1 0
       67 GETTABLEKS                       R1 R1 K3 ["createElement"]
       69 GETUPVAL                         R2 5
       70 DUPTABLE                         R3 K29 [{"ResultsState", "PageSize", "RenderTopContent", "SwimlaneName", "AssetLogicWrapperProps"}]
       71 SETTABLEKS                       R0 R3 K24 ["ResultsState"]
       73 GETUPVAL                         R4 6
       74 SETTABLEKS                       R4 R3 K25 ["PageSize"]
       76 GETUPVAL                         R4 7
       77 SETTABLEKS                       R4 R3 K26 ["RenderTopContent"]
       79 GETUPVAL                         R4 2
       80 GETTABLEKS                       R4 R4 K27 ["SwimlaneName"]
       82 SETTABLEKS                       R4 R3 K27 ["SwimlaneName"]
       84 DUPTABLE                         R4 K35 [{"CanInsertAsset", "LogAssetImpression", "OnAssetPreviewButtonClicked", "TryInsert", "TryOpenAssetConfig"}]
       85 GETUPVAL                         R5 2
       86 GETTABLEKS                       R5 R5 K30 ["CanInsertAsset"]
       88 SETTABLEKS                       R5 R4 K30 ["CanInsertAsset"]
       90 GETUPVAL                         R5 2
       91 GETTABLEKS                       R5 R5 K31 ["LogAssetImpression"]
       93 SETTABLEKS                       R5 R4 K31 ["LogAssetImpression"]
       95 GETUPVAL                         R5 2
       96 GETTABLEKS                       R5 R5 K32 ["OnAssetPreviewButtonClicked"]
       98 SETTABLEKS                       R5 R4 K32 ["OnAssetPreviewButtonClicked"]
      100 GETUPVAL                         R5 2
      101 GETTABLEKS                       R5 R5 K33 ["TryInsert"]
      103 SETTABLEKS                       R5 R4 K33 ["TryInsert"]
      105 GETUPVAL                         R5 2
      106 GETTABLEKS                       R5 R5 K34 ["TryOpenAssetConfig"]
      108 SETTABLEKS                       R5 R4 K34 ["TryOpenAssetConfig"]
      110 SETTABLEKS                       R4 R3 K28 ["AssetLogicWrapperProps"]
      112 CALL                             R1 2 -1
      113 RETURN                           R1 -1
      114 GETUPVAL                         R1 8
      115 DUPTABLE                         R2 K40 [{"AssetIds", "AssetMap", "LayoutOrder", "Position", "RenderTopContent", "RequestNextPage", "Size", "CanInsertAsset", "LogAssetImpression", "OnAssetPreviewButtonClicked", "OnSearchByCreator", "TryInsert", "TryOpenAssetConfig"}]
      116 GETTABLEKS                       R3 R0 K1 ["assetIds"]
      118 SETTABLEKS                       R3 R2 K36 ["AssetIds"]
      120 GETTABLEKS                       R3 R0 K41 ["assetMap"]
      122 SETTABLEKS                       R3 R2 K37 ["AssetMap"]
      124 GETUPVAL                         R3 2
      125 GETTABLEKS                       R3 R3 K6 ["LayoutOrder"]
      127 SETTABLEKS                       R3 R2 K6 ["LayoutOrder"]
      129 GETUPVAL                         R3 2
      130 GETTABLEKS                       R3 R3 K7 ["Position"]
      132 SETTABLEKS                       R3 R2 K7 ["Position"]
      134 GETUPVAL                         R3 7
      135 SETTABLEKS                       R3 R2 K26 ["RenderTopContent"]
      137 GETTABLEKS                       R3 R0 K42 ["fetchNextPage"]
      139 SETTABLEKS                       R3 R2 K38 ["RequestNextPage"]
      141 GETUPVAL                         R3 2
      142 GETTABLEKS                       R3 R3 K8 ["Size"]
      144 SETTABLEKS                       R3 R2 K8 ["Size"]
      146 GETUPVAL                         R3 2
      147 GETTABLEKS                       R3 R3 K30 ["CanInsertAsset"]
      149 SETTABLEKS                       R3 R2 K30 ["CanInsertAsset"]
      151 GETUPVAL                         R3 2
      152 GETTABLEKS                       R3 R3 K31 ["LogAssetImpression"]
      154 SETTABLEKS                       R3 R2 K31 ["LogAssetImpression"]
      156 GETUPVAL                         R3 2
      157 GETTABLEKS                       R3 R3 K32 ["OnAssetPreviewButtonClicked"]
      159 SETTABLEKS                       R3 R2 K32 ["OnAssetPreviewButtonClicked"]
      161 GETUPVAL                         R4 9
      162 CALL                             R4 0 1
      163 JUMPIFNOT                        R4 ; [+4]
      164 GETUPVAL                         R3 2
      165 GETTABLEKS                       R3 R3 K39 ["OnSearchByCreator"]
      167 JUMP                             ; [+1]
      168 LOADNIL                          R3
      169 SETTABLEKS                       R3 R2 K39 ["OnSearchByCreator"]
      171 GETUPVAL                         R3 2
      172 GETTABLEKS                       R3 R3 K33 ["TryInsert"]
      174 SETTABLEKS                       R3 R2 K33 ["TryInsert"]
      176 GETUPVAL                         R3 2
      177 GETTABLEKS                       R3 R3 K34 ["TryOpenAssetConfig"]
      179 SETTABLEKS                       R3 R2 K34 ["TryOpenAssetConfig"]
      181 CALL                             R1 1 -1
      182 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["join"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R1 2 1
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K1 ["ContextServices"]
        9 GETTABLEKS                       R2 R2 K2 ["Localization"]
       11 NAMECALL                         R2 R2 K3 ["use"]
       13 CALL                             R2 1 1
       14 GETUPVAL                         R3 2
       15 GETTABLEKS                       R3 R3 K1 ["ContextServices"]
       17 GETTABLEKS                       R3 R3 K4 ["Stylizer"]
       19 NAMECALL                         R3 R3 K3 ["use"]
       21 CALL                             R3 1 1
       22 GETUPVAL                         R4 3
       23 NAMECALL                         R4 R4 K3 ["use"]
       25 CALL                             R4 1 1
       26 GETUPVAL                         R5 4
       27 GETUPVAL                         R6 5
       28 CALL                             R5 1 1
       29 GETUPVAL                         R6 6
       30 NEWCLOSURE                       R7 P0
       31 CAPTURE                          VAL R2
       32 CAPTURE                          UPVAL U7
       33 CAPTURE                          VAL R1
       34 CAPTURE                          UPVAL U8
       35 CAPTURE                          UPVAL U9
       36 NEWTABLE                         R8 0 3
       38 MOVE                             R9 R2
       39 GETTABLEKS                       R10 R1 K5 ["CategoryName"]
       41 GETTABLEKS                       R11 R1 K6 ["OnClickBack"]
       43 SETLIST                          R8 R9 3 [1]
       45 CALL                             R6 2 1
       46 GETUPVAL                         R7 6
       47 NEWCLOSURE                       R8 P1
       48 CAPTURE                          UPVAL U8
       49 CAPTURE                          VAL R3
       50 CAPTURE                          VAL R1
       51 CAPTURE                          UPVAL U10
       52 CAPTURE                          UPVAL U11
       53 CAPTURE                          UPVAL U12
       54 CAPTURE                          UPVAL U13
       55 CAPTURE                          VAL R6
       56 CAPTURE                          UPVAL U14
       57 CAPTURE                          UPVAL U15
       58 NEWTABLE                         R9 0 0
       60 CALL                             R7 2 1
       61 GETUPVAL                         R8 16
       62 GETTABLEKS                       R8 R8 K7 ["Generator"]
       64 DUPTABLE                         R9 K18 [{"networkInterface", "categoryName", "sectionName", "sortName", "searchTerm", "queryParams", "initialPageSize", "includeUnverifiedCreators", "searchSource", "render"}]
       65 GETTABLEKS                       R10 R4 K8 ["networkInterface"]
       67 SETTABLEKS                       R10 R9 K8 ["networkInterface"]
       69 GETTABLEKS                       R10 R1 K5 ["CategoryName"]
       71 SETTABLEKS                       R10 R9 K9 ["categoryName"]
       73 GETTABLEKS                       R10 R1 K19 ["SectionName"]
       75 SETTABLEKS                       R10 R9 K10 ["sectionName"]
       77 GETTABLEKS                       R10 R1 K20 ["SortName"]
       79 SETTABLEKS                       R10 R9 K11 ["sortName"]
       81 GETTABLEKS                       R10 R1 K21 ["SearchTerm"]
       83 SETTABLEKS                       R10 R9 K12 ["searchTerm"]
       85 GETTABLEKS                       R10 R1 K22 ["QueryParams"]
       87 SETTABLEKS                       R10 R9 K13 ["queryParams"]
       89 GETUPVAL                         R10 13
       90 SETTABLEKS                       R10 R9 K14 ["initialPageSize"]
       92 GETTABLEKS                       R10 R5 K15 ["includeUnverifiedCreators"]
       94 SETTABLEKS                       R10 R9 K15 ["includeUnverifiedCreators"]
       96 GETTABLEKS                       R10 R1 K23 ["SearchSource"]
       98 SETTABLEKS                       R10 R9 K16 ["searchSource"]
      100 SETTABLEKS                       R7 R9 K17 ["render"]
      102 CALL                             R8 1 -1
      103 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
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
       25 GETTABLEKS                       R4 R4 K9 ["Dash"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Components"]
       34 GETTABLEKS                       R5 R5 K12 ["AssetGrid"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K10 ["Src"]
       41 GETTABLEKS                       R6 R6 K11 ["Components"]
       43 GETTABLEKS                       R6 R6 K13 ["AssetLogicWrapper"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K10 ["Src"]
       50 GETTABLEKS                       R7 R7 K11 ["Components"]
       52 GETTABLEKS                       R7 R7 K14 ["Audio"]
       54 GETTABLEKS                       R7 R7 K15 ["AudioScrollerWrapper"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K5 [require]
       59 GETTABLEKS                       R8 R0 K10 ["Src"]
       61 GETTABLEKS                       R8 R8 K16 ["Types"]
       63 GETTABLEKS                       R8 R8 K17 ["Category"]
       65 CALL                             R7 1 1
       66 GETIMPORT                        R8 K5 [require]
       68 GETTABLEKS                       R9 R0 K10 ["Src"]
       70 GETTABLEKS                       R9 R9 K18 ["Util"]
       72 GETTABLEKS                       R9 R9 K19 ["Constants"]
       74 CALL                             R8 1 1
       75 GETIMPORT                        R9 K5 [require]
       77 GETTABLEKS                       R10 R0 K10 ["Src"]
       79 GETTABLEKS                       R10 R10 K20 ["Localization"]
       81 GETTABLEKS                       R10 R10 K21 ["getLocalizedCategoryMap"]
       83 CALL                             R9 1 1
       84 GETIMPORT                        R10 K5 [require]
       86 GETTABLEKS                       R11 R0 K10 ["Src"]
       88 GETTABLEKS                       R11 R11 K16 ["Types"]
       90 GETTABLEKS                       R11 R11 K22 ["HomeTypes"]
       92 CALL                             R10 1 1
       93 GETIMPORT                        R11 K5 [require]
       95 GETTABLEKS                       R12 R0 K10 ["Src"]
       97 GETTABLEKS                       R12 R12 K23 ["ContextServices"]
       99 GETTABLEKS                       R12 R12 K24 ["NetworkContext"]
      101 CALL                             R11 1 1
      102 GETIMPORT                        R12 K5 [require]
      104 GETTABLEKS                       R13 R0 K10 ["Src"]
      106 GETTABLEKS                       R13 R13 K11 ["Components"]
      108 GETTABLEKS                       R13 R13 K25 ["ResultsFetcher"]
      110 CALL                             R12 1 1
      111 GETIMPORT                        R13 K5 [require]
      113 GETTABLEKS                       R14 R0 K10 ["Src"]
      115 GETTABLEKS                       R14 R14 K16 ["Types"]
      117 GETTABLEKS                       R14 R14 K26 ["Sort"]
      119 CALL                             R13 1 1
      120 GETIMPORT                        R14 K5 [require]
      122 GETTABLEKS                       R15 R0 K10 ["Src"]
      124 GETTABLEKS                       R15 R15 K27 ["Hooks"]
      126 GETTABLEKS                       R15 R15 K28 ["useSelector"]
      128 CALL                             R14 1 1
      129 GETIMPORT                        R15 K5 [require]
      131 GETTABLEKS                       R16 R0 K10 ["Src"]
      133 GETTABLEKS                       R16 R16 K18 ["Util"]
      135 GETTABLEKS                       R16 R16 K29 ["SharedFlags"]
      137 GETTABLEKS                       R16 R16 K30 ["getFFlagToolboxFixInventoryGridSearch"]
      139 CALL                             R15 1 1
      140 GETTABLEKS                       R16 R2 K31 ["UI"]
      142 GETTABLEKS                       R16 R16 K32 ["LoadingIndicator"]
      144 GETTABLEKS                       R17 R2 K31 ["UI"]
      146 GETTABLEKS                       R17 R17 K33 ["LinkText"]
      148 GETTABLEKS                       R18 R1 K34 ["useCallback"]
      150 GETTABLEKS                       R19 R8 K35 ["TOOLBOX_ITEM_SEARCH_LIMIT"]
      152 DUPTABLE                         R20 K41 [{["Size"], ["Category"], ["SearchTerm"] = , ["SectionName"] = , ["SortName"]}]
      153 GETIMPORT                        R21 K44 [UDim2.fromScale]
      155 LOADN                            R22 1
      156 LOADN                            R23 0
      157 CALL                             R21 2 1
      158 SETTABLEKS                       R21 R20 K36 ["Size"]
      160 GETTABLEKS                       R21 R7 K45 ["FREE_MODELS"]
      162 GETTABLEKS                       R21 R21 K46 ["name"]
      164 SETTABLEKS                       R21 R20 K17 ["Category"]
      166 GETTABLEKS                       R21 R13 K47 ["getDefaultSortNameForCategory"]
      168 GETTABLEKS                       R22 R7 K45 ["FREE_MODELS"]
      170 GETTABLEKS                       R22 R22 K46 ["name"]
      172 CALL                             R21 1 1
      173 SETTABLEKS                       R21 R20 K40 ["SortName"]
      175 DUPCLOSURE                       R21 K48 [PROTO_0]
      176 DUPCLOSURE                       R22 K49 [PROTO_3]
      177 CAPTURE                          VAL R3
      178 CAPTURE                          VAL R20
      179 CAPTURE                          VAL R2
      180 CAPTURE                          VAL R11
      181 CAPTURE                          VAL R14
      182 CAPTURE                          VAL R21
      183 CAPTURE                          VAL R18
      184 CAPTURE                          VAL R9
      185 CAPTURE                          VAL R1
      186 CAPTURE                          VAL R17
      187 CAPTURE                          VAL R16
      188 CAPTURE                          VAL R7
      189 CAPTURE                          VAL R6
      190 CAPTURE                          VAL R19
      191 CAPTURE                          VAL R4
      192 CAPTURE                          VAL R15
      193 CAPTURE                          VAL R12
      194 RETURN                           R22 1
