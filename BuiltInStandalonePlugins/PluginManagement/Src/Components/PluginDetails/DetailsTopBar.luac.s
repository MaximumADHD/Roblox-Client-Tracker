PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Navigation"]
        5 NAMECALL                         R0 R0 K2 ["get"]
        7 CALL                             R0 1 1
        8 GETTABLEKS                       R1 R0 K3 ["navigation"]
       10 GETTABLEKS                       R1 R1 K4 ["goBack"]
       12 CALL                             R1 0 0
       13 RETURN                           R0 0

PROTO_1:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 SETTABLEKS                       R1 R0 K0 ["onBackButtonActivated"]
        4 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["assetId"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["LayoutOrder"]
        8 GETTABLEKS                       R3 R0 K0 ["props"]
       10 GETTABLEKS                       R3 R3 K3 ["name"]
       12 GETTABLEKS                       R4 R0 K0 ["props"]
       14 GETTABLEKS                       R4 R4 K4 ["Stylizer"]
       16 GETTABLEKS                       R5 R0 K0 ["props"]
       18 GETTABLEKS                       R5 R5 K5 ["API"]
       20 NAMECALL                         R5 R5 K6 ["get"]
       22 CALL                             R5 1 1
       23 GETUPVAL                         R7 0
       24 CALL                             R7 0 1
       25 NOT                              R6 R7
       26 JUMPIF                           R6 ; [+4]
       27 JUMPIFNOTEQKNIL                  R1 ; [+2]
       29 LOADB                            R6 0 +1
       30 LOADB                            R6 1
       31 JUMPIFNOT                        R6 ; [+12]
       32 GETTABLEKS                       R7 R5 K7 ["AssetGame"]
       34 GETTABLEKS                       R7 R7 K8 ["AssetThumbnail"]
       36 GETTABLEKS                       R7 R7 K9 ["image"]
       38 MOVE                             R8 R1
       39 CALL                             R7 1 1
       40 NAMECALL                         R7 R7 K10 ["getUrl"]
       42 CALL                             R7 1 1
       43 JUMP                             ; [+1]
       44 LOADNIL                          R7
       45 JUMPIFNOT                        R6 ; [+8]
       46 GETUPVAL                         R9 1
       47 GETTABLEKS                       R9 R9 K11 ["THUMBNAIL_SIZE"]
       49 GETUPVAL                         R10 1
       50 GETTABLEKS                       R10 R10 K12 ["PLUGIN_HORIZONTAL_PADDING"]
       52 ADD                              R8 R9 R10
       53 JUMP                             ; [+1]
       54 LOADN                            R8 1
       55 GETUPVAL                         R9 2
       56 GETTABLEKS                       R9 R9 K13 ["createElement"]
       58 GETUPVAL                         R10 3
       59 DUPTABLE                         R11 K22 [{["BackgroundColor3"], ["BorderSizePixel"] = 0, ["contentPadding"], ["FillDirection"], ["LayoutOrder"], ["VerticalAlignment"], ["width"], ["margin"]}]
       60 GETTABLEKS                       R12 R4 K23 ["BackgroundColor"]
       62 SETTABLEKS                       R12 R11 K14 ["BackgroundColor3"]
       64 GETIMPORT                        R12 K26 [UDim.new]
       66 LOADN                            R13 0
       67 LOADN                            R14 18
       68 CALL                             R12 2 1
       69 SETTABLEKS                       R12 R11 K17 ["contentPadding"]
       71 GETIMPORT                        R12 K29 [Enum.FillDirection.Horizontal]
       73 SETTABLEKS                       R12 R11 K18 ["FillDirection"]
       75 SETTABLEKS                       R2 R11 K2 ["LayoutOrder"]
       77 GETIMPORT                        R12 K31 [Enum.VerticalAlignment.Center]
       79 SETTABLEKS                       R12 R11 K19 ["VerticalAlignment"]
       81 GETIMPORT                        R12 K26 [UDim.new]
       83 LOADN                            R13 1
       84 LOADN                            R14 0
       85 CALL                             R12 2 1
       86 SETTABLEKS                       R12 R11 K20 ["width"]
       88 DUPTABLE                         R12 K37 [{["top"] = 18, ["bottom"] = 18, ["left"] = 0, ["right"] = 0}]
       89 SETTABLEKS                       R12 R11 K21 ["margin"]
       91 DUPTABLE                         R12 K42 [{"BackButton", "Border", "Thumbnail", "Name"}]
       92 GETUPVAL                         R13 2
       93 GETTABLEKS                       R13 R13 K13 ["createElement"]
       95 LOADK                            R14 K43 ["ImageButton"]
       96 NEWTABLE                         R15 8 0
       98 LOADN                            R16 1
       99 SETTABLEKS                       R16 R15 K44 ["BackgroundTransparency"]
      101 LOADN                            R16 0
      102 SETTABLEKS                       R16 R15 K2 ["LayoutOrder"]
      104 LOADK                            R16 K45 ["rbxasset://textures/PluginManagement/back.png"]
      105 SETTABLEKS                       R16 R15 K46 ["Image"]
      107 GETTABLEKS                       R16 R4 K47 ["TextColor"]
      109 SETTABLEKS                       R16 R15 K48 ["ImageColor3"]
      111 GETIMPORT                        R16 K51 [UDim2.fromOffset]
      113 LOADN                            R17 32
      114 LOADN                            R18 32
      115 CALL                             R16 2 1
      116 SETTABLEKS                       R16 R15 K52 ["Size"]
      118 GETUPVAL                         R16 2
      119 GETTABLEKS                       R16 R16 K53 ["Event"]
      121 GETTABLEKS                       R16 R16 K54 ["Activated"]
      123 GETTABLEKS                       R17 R0 K55 ["onBackButtonActivated"]
      125 SETTABLE                         R17 R15 R16
      126 CALL                             R13 2 1
      127 SETTABLEKS                       R13 R12 K38 ["BackButton"]
      129 GETUPVAL                         R13 2
      130 GETTABLEKS                       R13 R13 K13 ["createElement"]
      132 LOADK                            R14 K56 ["Frame"]
      133 DUPTABLE                         R15 K58 [{["BorderSizePixel"] = 0, ["BackgroundColor3"], ["LayoutOrder"] = 1, ["Size"]}]
      134 GETTABLEKS                       R16 R4 K59 ["BorderColor"]
      136 SETTABLEKS                       R16 R15 K14 ["BackgroundColor3"]
      138 GETIMPORT                        R16 K51 [UDim2.fromOffset]
      140 LOADN                            R17 1
      141 GETUPVAL                         R18 1
      142 GETTABLEKS                       R18 R18 K60 ["DETAILS_THUMBNAIL_SIZE"]
      144 CALL                             R16 2 1
      145 SETTABLEKS                       R16 R15 K52 ["Size"]
      147 CALL                             R13 2 1
      148 SETTABLEKS                       R13 R12 K39 ["Border"]
      150 MOVE                             R13 R6
      151 JUMPIFNOT                        R13 ; [+19]
      152 GETUPVAL                         R13 2
      153 GETTABLEKS                       R13 R13 K13 ["createElement"]
      155 LOADK                            R14 K61 ["ImageLabel"]
      156 DUPTABLE                         R15 K63 [{["BackgroundTransparency"] = 1, ["Image"], ["LayoutOrder"] = 2, ["Size"]}]
      157 SETTABLEKS                       R7 R15 K46 ["Image"]
      159 GETIMPORT                        R16 K51 [UDim2.fromOffset]
      161 GETUPVAL                         R17 1
      162 GETTABLEKS                       R17 R17 K60 ["DETAILS_THUMBNAIL_SIZE"]
      164 GETUPVAL                         R18 1
      165 GETTABLEKS                       R18 R18 K60 ["DETAILS_THUMBNAIL_SIZE"]
      167 CALL                             R16 2 1
      168 SETTABLEKS                       R16 R15 K52 ["Size"]
      170 CALL                             R13 2 1
      171 SETTABLEKS                       R13 R12 K40 ["Thumbnail"]
      173 GETUPVAL                         R13 2
      174 GETTABLEKS                       R13 R13 K13 ["createElement"]
      176 LOADK                            R14 K64 ["TextLabel"]
      177 DUPTABLE                         R15 K73 [{["BackgroundTransparency"] = 1, ["Font"], ["LayoutOrder"] = 3, ["Size"], ["Text"], ["TextColor3"], ["TextSize"] = 18, ["TextWrapped"] = True, ["TextXAlignment"]}]
      178 GETTABLEKS                       R16 R4 K74 ["FontBold"]
      180 SETTABLEKS                       R16 R15 K65 ["Font"]
      182 GETIMPORT                        R16 K75 [UDim2.new]
      184 LOADK                            R17 K76 [0.5]
      185 MINUS                            R18 R8
      186 LOADN                            R19 0
      187 LOADN                            R20 20
      188 CALL                             R16 4 1
      189 SETTABLEKS                       R16 R15 K52 ["Size"]
      191 SETTABLEKS                       R3 R15 K67 ["Text"]
      193 GETTABLEKS                       R16 R4 K47 ["TextColor"]
      195 SETTABLEKS                       R16 R15 K68 ["TextColor3"]
      197 GETIMPORT                        R16 K78 [Enum.TextXAlignment.Left]
      199 SETTABLEKS                       R16 R15 K72 ["TextXAlignment"]
      201 CALL                             R13 2 1
      202 SETTABLEKS                       R13 R12 K41 ["Name"]
      204 CALL                             R9 3 -1
      205 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K1 [script]
       13 LOADK                            R3 K3 ["PluginManagement"]
       14 NAMECALL                         R1 R1 K4 ["FindFirstAncestor"]
       16 CALL                             R1 2 1
       17 GETIMPORT                        R2 K6 [require]
       19 GETTABLEKS                       R3 R0 K7 ["Packages"]
       21 GETTABLEKS                       R3 R3 K8 ["Roact"]
       23 CALL                             R2 1 1
       24 GETIMPORT                        R3 K6 [require]
       26 GETTABLEKS                       R4 R0 K7 ["Packages"]
       28 GETTABLEKS                       R4 R4 K9 ["FitFrame"]
       30 CALL                             R3 1 1
       31 GETIMPORT                        R4 K6 [require]
       33 GETTABLEKS                       R5 R0 K7 ["Packages"]
       35 GETTABLEKS                       R5 R5 K10 ["Framework"]
       37 CALL                             R4 1 1
       38 GETTABLEKS                       R4 R4 K11 ["ContextServices"]
       40 GETTABLEKS                       R5 R4 K12 ["withContext"]
       42 GETIMPORT                        R6 K6 [require]
       44 GETTABLEKS                       R7 R0 K13 ["Src"]
       46 GETTABLEKS                       R7 R7 K14 ["Util"]
       48 GETTABLEKS                       R7 R7 K15 ["Constants"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K6 [require]
       53 GETTABLEKS                       R8 R0 K13 ["Src"]
       55 GETTABLEKS                       R8 R8 K11 ["ContextServices"]
       57 GETTABLEKS                       R8 R8 K16 ["Navigation"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K6 [require]
       62 GETTABLEKS                       R9 R1 K13 ["Src"]
       64 GETTABLEKS                       R9 R9 K17 ["Flags"]
       66 GETTABLEKS                       R9 R9 K18 ["getFFlagVirtualFileSystem"]
       68 CALL                             R8 1 1
       69 GETTABLEKS                       R9 R3 K19 ["FitFrameVertical"]
       71 GETTABLEKS                       R10 R2 K20 ["Component"]
       73 LOADK                            R12 K21 ["DetailsTopBar"]
       74 NAMECALL                         R10 R10 K22 ["extend"]
       76 CALL                             R10 2 1
       77 DUPTABLE                         R11 K25 [{["name"] = ""}]
       78 SETTABLEKS                       R11 R10 K26 ["defaultProps"]
       80 DUPCLOSURE                       R11 K27 [PROTO_1]
       81 SETTABLEKS                       R11 R10 K28 ["init"]
       83 DUPCLOSURE                       R11 K29 [PROTO_2]
       84 CAPTURE                          VAL R8
       85 CAPTURE                          VAL R6
       86 CAPTURE                          VAL R2
       87 CAPTURE                          VAL R9
       88 SETTABLEKS                       R11 R10 K30 ["render"]
       90 MOVE                             R11 R5
       91 DUPTABLE                         R12 K33 [{"Navigation", "Stylizer", "API"}]
       92 SETTABLEKS                       R7 R12 K16 ["Navigation"]
       94 GETTABLEKS                       R13 R4 K31 ["Stylizer"]
       96 SETTABLEKS                       R13 R12 K31 ["Stylizer"]
       98 GETTABLEKS                       R13 R4 K32 ["API"]
      100 SETTABLEKS                       R13 R12 K32 ["API"]
      102 CALL                             R11 1 1
      103 MOVE                             R12 R10
      104 CALL                             R11 1 1
      105 MOVE                             R10 R11
      106 RETURN                           R10 1
