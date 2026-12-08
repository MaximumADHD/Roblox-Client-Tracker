PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+14]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["state"]
        6 GETTABLEKS                       R1 R1 K1 ["permissionOverviewHeight"]
        8 JUMPIFEQ                         R1 R0 ; [+8]
       10 GETUPVAL                         R1 1
       11 DUPTABLE                         R3 K2 [{"permissionOverviewHeight"}]
       12 SETTABLEKS                       R0 R3 K1 ["permissionOverviewHeight"]
       14 NAMECALL                         R1 R1 K3 ["setState"]
       16 CALL                             R1 2 0
       17 RETURN                           R0 0

PROTO_1:
        0 DUPTABLE                         R1 K1 [{"permissionOverviewHeight"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K2 ["PLUGIN_HTTP_REQUEST_OVERVIEW_HEIGHT"]
        4 SETTABLEKS                       R2 R1 K0 ["permissionOverviewHeight"]
        6 SETTABLEKS                       R1 R0 K3 ["state"]
        8 NEWCLOSURE                       R1 P0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R1 R0 K4 ["onPermissionOverviewHeightChanged"]
       13 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["data"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["Stylizer"]
        8 GETUPVAL                         R3 0
        9 GETTABLEKS                       R3 R3 K3 ["LOCAL_PLUGIN_ENTRY_HEIGHT"]
       11 GETUPVAL                         R4 1
       12 CALL                             R4 0 1
       13 JUMPIFNOT                        R4 ; [+9]
       14 GETUPVAL                         R5 0
       15 GETTABLEKS                       R5 R5 K4 ["PLUGIN_HTTP_REQUEST_OVERVIEW_HEIGHT"]
       17 SUB                              R4 R3 R5
       18 GETTABLEKS                       R5 R0 K5 ["state"]
       20 GETTABLEKS                       R5 R5 K6 ["permissionOverviewHeight"]
       22 ADD                              R3 R4 R5
       23 GETUPVAL                         R4 2
       24 GETTABLEKS                       R4 R4 K7 ["createElement"]
       26 LOADK                            R5 K8 ["Frame"]
       27 DUPTABLE                         R6 K14 [{["BackgroundColor3"], ["BorderSizePixel"] = 0, ["LayoutOrder"], ["Size"]}]
       28 GETTABLEKS                       R7 R2 K15 ["BackgroundColor"]
       30 SETTABLEKS                       R7 R6 K9 ["BackgroundColor3"]
       32 GETTABLEKS                       R7 R0 K0 ["props"]
       34 GETTABLEKS                       R7 R7 K12 ["LayoutOrder"]
       36 SETTABLEKS                       R7 R6 K12 ["LayoutOrder"]
       38 GETIMPORT                        R7 K18 [UDim2.new]
       40 LOADN                            R8 1
       41 GETUPVAL                         R9 0
       42 GETTABLEKS                       R9 R9 K19 ["SCROLLBAR_WIDTH_ADJUSTMENT"]
       44 LOADN                            R10 0
       45 MOVE                             R11 R3
       46 CALL                             R7 4 1
       47 SETTABLEKS                       R7 R6 K13 ["Size"]
       49 DUPTABLE                         R7 K22 [{"Padding", "Contents"}]
       50 GETUPVAL                         R8 2
       51 GETTABLEKS                       R8 R8 K7 ["createElement"]
       53 LOADK                            R9 K23 ["UIPadding"]
       54 DUPTABLE                         R10 K28 [{"PaddingBottom", "PaddingLeft", "PaddingRight", "PaddingTop"}]
       55 GETIMPORT                        R11 K30 [UDim.new]
       57 LOADN                            R12 0
       58 GETUPVAL                         R13 0
       59 GETTABLEKS                       R13 R13 K31 ["PLUGIN_ENTRY_PADDING"]
       61 CALL                             R11 2 1
       62 SETTABLEKS                       R11 R10 K24 ["PaddingBottom"]
       64 GETIMPORT                        R11 K30 [UDim.new]
       66 LOADN                            R12 0
       67 GETUPVAL                         R13 0
       68 GETTABLEKS                       R13 R13 K32 ["PLUGIN_HORIZONTAL_PADDING"]
       70 CALL                             R11 2 1
       71 SETTABLEKS                       R11 R10 K25 ["PaddingLeft"]
       73 GETIMPORT                        R11 K30 [UDim.new]
       75 LOADN                            R12 0
       76 GETUPVAL                         R13 0
       77 GETTABLEKS                       R13 R13 K32 ["PLUGIN_HORIZONTAL_PADDING"]
       79 CALL                             R11 2 1
       80 SETTABLEKS                       R11 R10 K26 ["PaddingRight"]
       82 GETIMPORT                        R11 K30 [UDim.new]
       84 LOADN                            R12 0
       85 GETUPVAL                         R13 0
       86 GETTABLEKS                       R13 R13 K31 ["PLUGIN_ENTRY_PADDING"]
       88 CALL                             R11 2 1
       89 SETTABLEKS                       R11 R10 K27 ["PaddingTop"]
       91 CALL                             R8 2 1
       92 SETTABLEKS                       R8 R7 K20 ["Padding"]
       94 GETUPVAL                         R8 2
       95 GETTABLEKS                       R8 R8 K7 ["createElement"]
       97 LOADK                            R9 K8 ["Frame"]
       98 DUPTABLE                         R10 K35 [{["BackgroundTransparency"] = 1, ["Size"]}]
       99 GETIMPORT                        R11 K37 [UDim2.fromScale]
      101 LOADN                            R12 1
      102 LOADN                            R13 1
      103 CALL                             R11 2 1
      104 SETTABLEKS                       R11 R10 K13 ["Size"]
      106 DUPTABLE                         R11 K41 [{"Layout", "Name", "PermissionOverview"}]
      107 GETUPVAL                         R12 2
      108 GETTABLEKS                       R12 R12 K7 ["createElement"]
      110 LOADK                            R13 K42 ["UIListLayout"]
      111 DUPTABLE                         R14 K45 [{"FillDirection", "Padding", "SortOrder"}]
      112 GETIMPORT                        R15 K48 [Enum.FillDirection.Vertical]
      114 SETTABLEKS                       R15 R14 K43 ["FillDirection"]
      116 GETIMPORT                        R15 K30 [UDim.new]
      118 LOADN                            R16 0
      119 GETUPVAL                         R17 0
      120 GETTABLEKS                       R17 R17 K49 ["PLUGIN_ENTRY_INNER_VERTICAL_PADDING"]
      122 CALL                             R15 2 1
      123 SETTABLEKS                       R15 R14 K20 ["Padding"]
      125 GETIMPORT                        R15 K50 [Enum.SortOrder.LayoutOrder]
      127 SETTABLEKS                       R15 R14 K44 ["SortOrder"]
      129 CALL                             R12 2 1
      130 SETTABLEKS                       R12 R11 K38 ["Layout"]
      132 GETUPVAL                         R12 2
      133 GETTABLEKS                       R12 R12 K7 ["createElement"]
      135 LOADK                            R13 K51 ["TextLabel"]
      136 DUPTABLE                         R14 K60 [{["BackgroundTransparency"] = 1, ["Font"], ["LayoutOrder"] = 0, ["Size"], ["Text"], ["TextColor3"], ["TextSize"] = 22, ["TextWrapped"] = True, ["TextXAlignment"]}]
      137 GETIMPORT                        R15 K62 [Enum.Font.SourceSans]
      139 SETTABLEKS                       R15 R14 K52 ["Font"]
      141 GETIMPORT                        R15 K18 [UDim2.new]
      143 LOADN                            R16 1
      144 LOADN                            R17 0
      145 LOADN                            R18 0
      146 GETUPVAL                         R19 0
      147 GETTABLEKS                       R19 R19 K63 ["PLUGIN_NAME_HEIGHT"]
      149 CALL                             R15 4 1
      150 SETTABLEKS                       R15 R14 K13 ["Size"]
      152 GETTABLEKS                       R15 R1 K64 ["name"]
      154 SETTABLEKS                       R15 R14 K53 ["Text"]
      156 GETTABLEKS                       R15 R2 K65 ["EmphasisTextColor"]
      158 SETTABLEKS                       R15 R14 K54 ["TextColor3"]
      160 GETIMPORT                        R15 K67 [Enum.TextXAlignment.Left]
      162 SETTABLEKS                       R15 R14 K59 ["TextXAlignment"]
      164 CALL                             R12 2 1
      165 SETTABLEKS                       R12 R11 K39 ["Name"]
      167 GETUPVAL                         R12 2
      168 GETTABLEKS                       R12 R12 K7 ["createElement"]
      170 GETUPVAL                         R13 3
      171 DUPTABLE                         R14 K70 [{["LayoutOrder"] = 1, ["onHeightChanged"], ["pluginId"]}]
      172 GETUPVAL                         R16 1
      173 CALL                             R16 0 1
      174 JUMPIFNOT                        R16 ; [+3]
      175 GETTABLEKS                       R15 R0 K71 ["onPermissionOverviewHeightChanged"]
      177 JUMP                             ; [+1]
      178 LOADNIL                          R15
      179 SETTABLEKS                       R15 R14 K68 ["onHeightChanged"]
      181 GETTABLEKS                       R15 R1 K69 ["pluginId"]
      183 SETTABLEKS                       R15 R14 K69 ["pluginId"]
      185 CALL                             R12 2 1
      186 SETTABLEKS                       R12 R11 K40 ["PermissionOverview"]
      188 CALL                             R8 3 1
      189 SETTABLEKS                       R8 R7 K21 ["Contents"]
      191 CALL                             R4 3 -1
      192 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K1 [script]
       11 LOADK                            R3 K3 ["PluginManagement"]
       12 NAMECALL                         R1 R1 K4 ["FindFirstAncestor"]
       14 CALL                             R1 2 1
       15 GETIMPORT                        R2 K6 [require]
       17 GETTABLEKS                       R3 R0 K7 ["Packages"]
       19 GETTABLEKS                       R3 R3 K8 ["Roact"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K6 [require]
       24 GETTABLEKS                       R4 R0 K7 ["Packages"]
       26 GETTABLEKS                       R4 R4 K9 ["Framework"]
       28 CALL                             R3 1 1
       29 GETTABLEKS                       R3 R3 K10 ["ContextServices"]
       31 GETTABLEKS                       R4 R3 K11 ["withContext"]
       33 GETIMPORT                        R5 K6 [require]
       35 GETTABLEKS                       R6 R0 K12 ["Src"]
       37 GETTABLEKS                       R6 R6 K13 ["Components"]
       39 GETTABLEKS                       R6 R6 K14 ["HttpRequestOverview"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K6 [require]
       44 GETTABLEKS                       R7 R0 K12 ["Src"]
       46 GETTABLEKS                       R7 R7 K15 ["Util"]
       48 GETTABLEKS                       R7 R7 K16 ["Constants"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K6 [require]
       53 GETTABLEKS                       R8 R1 K12 ["Src"]
       55 GETTABLEKS                       R8 R8 K17 ["Flags"]
       57 GETTABLEKS                       R8 R8 K18 ["getFFlagVirtualFileSystem"]
       59 CALL                             R7 1 1
       60 GETTABLEKS                       R8 R2 K19 ["Component"]
       62 LOADK                            R10 K20 ["LocalPluginEntry"]
       63 NAMECALL                         R8 R8 K21 ["extend"]
       65 CALL                             R8 2 1
       66 DUPCLOSURE                       R9 K22 [PROTO_1]
       67 CAPTURE                          VAL R6
       68 CAPTURE                          VAL R7
       69 SETTABLEKS                       R9 R8 K23 ["init"]
       71 DUPCLOSURE                       R9 K24 [PROTO_2]
       72 CAPTURE                          VAL R6
       73 CAPTURE                          VAL R7
       74 CAPTURE                          VAL R2
       75 CAPTURE                          VAL R5
       76 SETTABLEKS                       R9 R8 K25 ["render"]
       78 MOVE                             R9 R4
       79 DUPTABLE                         R10 K27 [{"Stylizer"}]
       80 GETTABLEKS                       R11 R3 K26 ["Stylizer"]
       82 SETTABLEKS                       R11 R10 K26 ["Stylizer"]
       84 CALL                             R9 1 1
       85 MOVE                             R10 R8
       86 CALL                             R9 1 -1
       87 RETURN                           R9 -1
