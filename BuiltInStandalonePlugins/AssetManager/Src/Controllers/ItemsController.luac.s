PROTO_0:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+8]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K0 ["Networking"]
        6 GETTABLEKS                       R2 R2 K1 ["fetchToolboxTechnicalDetailsAsync"]
        8 MOVE                             R3 R1
        9 CALL                             R2 1 -1
       10 RETURN                           R2 -1
       11 MOVE                             R4 R1
       12 NAMECALL                         R2 R0 K1 ["fetchToolboxTechnicalDetailsAsync"]
       14 CALL                             R2 2 -1
       15 RETURN                           R2 -1

PROTO_1:
        0 NEWTABLE                         R3 0 0
        2 NEWTABLE                         R4 0 0
        4 NEWTABLE                         R5 0 0
        6 NEWTABLE                         R6 0 0
        8 NEWTABLE                         R7 0 0
       10 NEWTABLE                         R8 0 0
       12 GETUPVAL                         R10 0
       13 CALL                             R10 0 1
       14 JUMPIFNOT                        R10 ; [+6]
       15 GETUPVAL                         R10 1
       16 CALL                             R10 0 1
       17 JUMPIFNOT                        R10 ; [+3]
       18 NEWTABLE                         R9 0 0
       20 JUMP                             ; [+1]
       21 LOADNIL                          R9
       22 MOVE                             R10 R0
       23 LOADNIL                          R11
       24 LOADNIL                          R12
       25 FORGPREP                         R10
       26 GETTABLEKS                       R17 R1 K0 ["Uid"]
       28 MOVE                             R18 R13
       29 NAMECALL                         R15 R2 K1 ["getItem"]
       31 CALL                             R15 3 1
       32 JUMPIF                           R15 ; [+8]
       33 GETUPVAL                         R16 2
       34 LOADK                            R17 K2 ["AssetInfo not found in cache for path: %*"]
       35 MOVE                             R19 R13
       36 NAMECALL                         R17 R17 K3 ["format"]
       38 CALL                             R17 2 1
       39 CALL                             R16 1 0
       40 JUMP                             ; [+93]
       41 GETUPVAL                         R16 3
       42 GETTABLEKS                       R17 R15 K4 ["AssetType"]
       44 CALL                             R16 1 1
       45 JUMPIFNOT                        R16 ; [+88]
       46 GETTABLEKS                       R18 R15 K5 ["AssetId"]
       48 FASTCALL2                        TABLE_INSERT R3 R18 ; [+4]
       50 MOVE                             R17 R3
       51 GETIMPORT                        R16 K8 [table.insert]
       53 CALL                             R16 2 0
       54 GETUPVAL                         R16 4
       55 CALL                             R16 0 1
       56 JUMPIFNOT                        R16 ; [+11]
       57 GETTABLEKS                       R17 R15 K4 ["AssetType"]
       59 GETUPVAL                         R18 5
       60 GETTABLEKS                       R18 R18 K4 ["AssetType"]
       62 GETTABLEKS                       R18 R18 K9 ["TextDocument"]
       64 JUMPIFEQ                         R17 R18 ; [+2]
       66 LOADB                            R16 0 +1
       67 LOADB                            R16 1
       68 GETUPVAL                         R17 6
       69 CALL                             R17 0 1
       70 JUMPIF                           R17 ; [+1]
       71 JUMPIFNOT                        R16 ; [+4]
       72 LENGTH                           R17 R3
       73 GETTABLEKS                       R18 R15 K10 ["VersionNumber"]
       75 SETTABLE                         R18 R4 R17
       76 MOVE                             R18 R5
       77 GETUPVAL                         R19 7
       78 GETTABLEKS                       R20 R15 K4 ["AssetType"]
       80 CALL                             R19 1 -1
       81 FASTCALL                         TABLE_INSERT ; [+2]
       82 GETIMPORT                        R17 K8 [table.insert]
       84 CALL                             R17 -1 0
       85 GETTABLEKS                       R19 R15 K11 ["DisplayName"]
       87 FASTCALL2                        TABLE_INSERT R6 R19 ; [+4]
       89 MOVE                             R18 R6
       90 GETIMPORT                        R17 K8 [table.insert]
       92 CALL                             R17 2 0
       93 GETTABLEKS                       R20 R15 K13 ["IsPackage"]
       95 ORK                              R19 R20 K12 [False]
       96 FASTCALL2                        TABLE_INSERT R7 R19 ; [+4]
       98 MOVE                             R18 R7
       99 GETIMPORT                        R17 K8 [table.insert]
      101 CALL                             R17 2 0
      102 GETUPVAL                         R17 0
      103 CALL                             R17 0 1
      104 JUMPIFNOT                        R17 ; [+8]
      105 GETTABLEKS                       R19 R15 K14 ["Creator"]
      107 FASTCALL2                        TABLE_INSERT R8 R19 ; [+4]
      109 MOVE                             R18 R8
      110 GETIMPORT                        R17 K8 [table.insert]
      112 CALL                             R17 2 0
      113 JUMPIFEQKNIL                     R9 ; [+20]
      115 LENGTH                           R17 R3
      116 DUPTABLE                         R18 K17 [{"Creator", "DraftStatus", "VersionNumber", "ModerationStatus"}]
      117 GETTABLEKS                       R19 R15 K14 ["Creator"]
      119 SETTABLEKS                       R19 R18 K14 ["Creator"]
      121 GETTABLEKS                       R19 R15 K15 ["DraftStatus"]
      123 SETTABLEKS                       R19 R18 K15 ["DraftStatus"]
      125 GETTABLEKS                       R19 R15 K10 ["VersionNumber"]
      127 SETTABLEKS                       R19 R18 K10 ["VersionNumber"]
      129 GETTABLEKS                       R19 R15 K16 ["ModerationStatus"]
      131 SETTABLEKS                       R19 R18 K16 ["ModerationStatus"]
      133 SETTABLE                         R18 R9 R17
      134 FORGLOOP                         R10 2 ; [-109]
      136 DUPTABLE                         R10 K24 [{"Ids", "VersionNumbers", "Types", "Names", "IsPackage", "Creators", "InventoryPublishStates"}]
      137 SETTABLEKS                       R3 R10 K18 ["Ids"]
      139 SETTABLEKS                       R4 R10 K19 ["VersionNumbers"]
      141 SETTABLEKS                       R5 R10 K20 ["Types"]
      143 SETTABLEKS                       R6 R10 K21 ["Names"]
      145 SETTABLEKS                       R7 R10 K13 ["IsPackage"]
      147 GETUPVAL                         R12 0
      148 CALL                             R12 0 1
      149 JUMPIFNOT                        R12 ; [+2]
      150 MOVE                             R11 R8
      151 JUMP                             ; [+1]
      152 LOADNIL                          R11
      153 SETTABLEKS                       R11 R10 K22 ["Creators"]
      155 SETTABLEKS                       R9 R10 K23 ["InventoryPublishStates"]
      157 RETURN                           R10 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_pluginController"]
        3 NAMECALL                         R0 R0 K1 ["getPlugin"]
        5 CALL                             R0 1 1
        6 LOADK                            R2 K2 ["PlaceManager"]
        7 NAMECALL                         R0 R0 K3 ["GetPluginComponent"]
        9 CALL                             R0 2 -1
       10 RETURN                           R0 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_audioPreviewManager"]
        3 NAMECALL                         R0 R0 K1 ["stop"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["invalidateAssetSharing"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 LOADK                            R3 K0 ["Error fetching assets: %*. Status code: %*"]
        2 GETUPVAL                         R5 1
        3 GETTABLEKS                       R5 R5 K1 ["pretty"]
        5 MOVE                             R6 R0
        6 CALL                             R5 1 1
        7 MOVE                             R6 R1
        8 NAMECALL                         R3 R3 K2 ["format"]
       10 CALL                             R3 3 1
       11 CALL                             R2 1 0
       12 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_pluginController"]
        3 NAMECALL                         R1 R1 K1 ["getCurrentScope"]
        5 CALL                             R1 1 1
        6 GETUPVAL                         R2 1
        7 CALL                             R2 0 1
        8 JUMPIFNOT                        R2 ; [+19]
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K2 ["_pendingRevealPath"]
       12 JUMPIFNOT                        R2 ; [+15]
       13 GETUPVAL                         R2 0
       14 GETTABLEKS                       R2 R2 K3 ["_pendingRevealScopeUid"]
       16 GETTABLEKS                       R3 R1 K4 ["Uid"]
       18 JUMPIFEQ                         R2 R3 ; [+9]
       20 GETUPVAL                         R2 0
       21 LOADNIL                          R3
       22 SETTABLEKS                       R3 R2 K2 ["_pendingRevealPath"]
       24 GETUPVAL                         R2 0
       25 LOADNIL                          R3
       26 SETTABLEKS                       R3 R2 K3 ["_pendingRevealScopeUid"]
       28 GETUPVAL                         R2 0
       29 GETTABLEKS                       R2 R2 K5 ["_itemsCache"]
       31 GETTABLEKS                       R4 R1 K4 ["Uid"]
       33 NAMECALL                         R2 R2 K6 ["hasScope"]
       35 CALL                             R2 2 1
       36 JUMPIF                           R2 ; [+3]
       37 GETUPVAL                         R3 2
       38 CALL                             R3 0 1
       39 JUMPIFNOT                        R3 ; [+19]
       40 GETUPVAL                         R3 0
       41 NEWTABLE                         R4 0 0
       43 SETTABLEKS                       R4 R3 K7 ["_selection"]
       45 GETUPVAL                         R3 0
       46 LOADN                            R5 1
       47 NAMECALL                         R3 R3 K8 ["syncSelectionIndices"]
       49 CALL                             R3 2 0
       50 GETUPVAL                         R3 0
       51 GETTABLEKS                       R3 R3 K9 ["OnItemSelectionChanged"]
       53 GETUPVAL                         R5 0
       54 GETTABLEKS                       R5 R5 K7 ["_selection"]
       56 NAMECALL                         R3 R3 K10 ["Fire"]
       58 CALL                             R3 2 0
       59 JUMPIFNOT                        R2 ; [+21]
       60 GETUPVAL                         R3 0
       61 GETTABLEKS                       R3 R3 K5 ["_itemsCache"]
       63 GETTABLEKS                       R5 R1 K4 ["Uid"]
       65 NAMECALL                         R3 R3 K11 ["getScope"]
       67 CALL                             R3 2 1
       68 GETUPVAL                         R4 0
       69 GETTABLEKS                       R4 R4 K12 ["OnScopeFetchProgressChanged"]
       71 GETTABLEKS                       R6 R3 K13 ["FetchProgress"]
       73 GETTABLEKS                       R7 R3 K14 ["Loading"]
       75 GETTABLEKS                       R8 R1 K4 ["Uid"]
       77 NAMECALL                         R4 R4 K10 ["Fire"]
       79 CALL                             R4 4 0
       80 JUMP                             ; [+18]
       81 GETUPVAL                         R3 3
       82 GETTABLEKS                       R3 R3 K15 ["eventStart"]
       84 GETUPVAL                         R4 4
       85 GETTABLEKS                       R4 R4 K16 ["BenchmarkingEvent"]
       87 GETTABLEKS                       R4 R4 K17 ["LoadNewScope"]
       89 DUPTABLE                         R5 K20 [{["isBackgroundFetch"] = False}]
       90 GETTABLEKS                       R6 R1 K4 ["Uid"]
       92 CALL                             R3 3 0
       93 GETUPVAL                         R3 0
       94 MOVE                             R5 R1
       95 LOADB                            R6 1
       96 NAMECALL                         R3 R3 K21 ["_startNewScopeFetch"]
       98 CALL                             R3 3 0
       99 GETUPVAL                         R3 0
      100 NAMECALL                         R3 R3 K22 ["_createRenderItems"]
      102 CALL                             R3 1 0
      103 GETTABLEKS                       R3 R1 K23 ["Parent"]
      105 JUMPIFNOT                        R3 ; [+24]
      106 GETUPVAL                         R3 0
      107 GETTABLEKS                       R3 R3 K5 ["_itemsCache"]
      109 GETTABLEKS                       R5 R1 K23 ["Parent"]
      111 NAMECALL                         R3 R3 K6 ["hasScope"]
      113 CALL                             R3 2 1
      114 JUMPIF                           R3 ; [+15]
      115 GETUPVAL                         R3 0
      116 GETTABLEKS                       R3 R3 K24 ["_explorerController"]
      118 GETTABLEKS                       R5 R1 K23 ["Parent"]
      120 NAMECALL                         R3 R3 K25 ["getScopeWithUid"]
      122 CALL                             R3 2 1
      123 JUMPIFNOT                        R3 ; [+6]
      124 GETUPVAL                         R4 0
      125 MOVE                             R6 R3
      126 LOADB                            R7 0
      127 NAMECALL                         R4 R4 K21 ["_startNewScopeFetch"]
      129 CALL                             R4 3 0
      130 GETTABLEKS                       R3 R1 K26 ["Type"]
      132 GETUPVAL                         R4 5
      133 GETTABLEKS                       R4 R4 K27 ["ScopeType"]
      135 GETTABLEKS                       R4 R4 K28 ["ProjectPlaces"]
      137 JUMPIFNOTEQ                      R3 R4 ; [+5]
      139 GETUPVAL                         R3 0
      140 NAMECALL                         R3 R3 K29 ["_clearAssetTypeFilter"]
      142 CALL                             R3 1 0
      143 GETUPVAL                         R3 0
      144 GETTABLEKS                       R3 R3 K30 ["_lastUsedFolderRootUid"]
      146 JUMPIFEQKNIL                     R3 ; [+25]
      148 GETUPVAL                         R3 0
      149 GETTABLEKS                       R3 R3 K24 ["_explorerController"]
      151 MOVE                             R5 R1
      152 NAMECALL                         R3 R3 K31 ["getScopeRoot"]
      154 CALL                             R3 2 1
      155 JUMPIFEQKNIL                     R3 ; [+8]
      157 GETTABLEKS                       R4 R3 K4 ["Uid"]
      159 GETUPVAL                         R5 0
      160 GETTABLEKS                       R5 R5 K30 ["_lastUsedFolderRootUid"]
      162 JUMPIFEQ                         R4 R5 ; [+9]
      164 GETUPVAL                         R4 0
      165 LOADNIL                          R5
      166 SETTABLEKS                       R5 R4 K32 ["_lastUsedFolderName"]
      168 GETUPVAL                         R4 0
      169 LOADNIL                          R5
      170 SETTABLEKS                       R5 R4 K30 ["_lastUsedFolderRootUid"]
      172 GETUPVAL                         R3 0
      173 GETTABLEKS                       R3 R3 K33 ["_audioPreviewManager"]
      175 NAMECALL                         R3 R3 K34 ["stop"]
      177 CALL                             R3 1 0
      178 GETUPVAL                         R3 0
      179 GETTABLEKS                       R3 R3 K35 ["_analyticsState"]
      181 LOADK                            R4 K36 ["browse"]
      182 SETTABLEKS                       R4 R3 K37 ["Source"]
      184 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R3 0
        1 MOVE                             R5 R0
        2 MOVE                             R6 R1
        3 MOVE                             R7 R2
        4 NAMECALL                         R3 R3 K0 ["_handleOnAddToGame"]
        6 CALL                             R3 4 0
        7 RETURN                           R0 0

PROTO_8:
        0 JUMPIFNOT                        R1 ; [+3]
        1 GETTABLEKS                       R2 R1 K0 ["Uid"]
        3 JUMP                             ; [+4]
        4 GETTABLEKS                       R2 R0 K1 ["Creator"]
        6 GETTABLEKS                       R2 R2 K0 ["Uid"]
        8 GETUPVAL                         R3 0
        9 GETTABLEKS                       R3 R3 K2 ["_itemsCache"]
       11 MOVE                             R5 R0
       12 NAMECALL                         R3 R3 K3 ["addRecent"]
       14 CALL                             R3 2 0
       15 GETUPVAL                         R3 0
       16 NAMECALL                         R3 R3 K4 ["getCurrentShownScope"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R3 R3 K0 ["Uid"]
       21 GETUPVAL                         R4 1
       22 GETTABLEKS                       R4 R4 K5 ["RecentUploads"]
       24 GETTABLEKS                       R4 R4 K0 ["Uid"]
       26 JUMPIFNOTEQ                      R3 R4 ; [+28]
       28 GETUPVAL                         R3 0
       29 NAMECALL                         R3 R3 K6 ["_createRenderItems"]
       31 CALL                             R3 1 0
       32 LOADN                            R3 1
       33 GETUPVAL                         R4 0
       34 GETTABLEKS                       R4 R4 K7 ["_renderItems"]
       36 LOADNIL                          R5
       37 LOADNIL                          R6
       38 FORGPREP                         R4
       39 GETTABLEKS                       R9 R0 K8 ["Path"]
       41 JUMPIFNOTEQ                      R8 R9 ; [+3]
       43 MOVE                             R3 R7
       44 JUMP                             ; [+2]
       45 FORGLOOP                         R4 2 ; [-7]
       47 GETUPVAL                         R4 0
       48 GETTABLEKS                       R4 R4 K9 ["_layoutController"]
       50 MOVE                             R6 R3
       51 NAMECALL                         R4 R4 K10 ["scrollToItem"]
       53 CALL                             R4 2 0
       54 RETURN                           R0 0
       55 GETUPVAL                         R3 0
       56 NAMECALL                         R3 R3 K11 ["_getIsSearchActive"]
       58 CALL                             R3 1 1
       59 JUMPIFNOT                        R3 ; [+1]
       60 RETURN                           R0 0
       61 GETUPVAL                         R4 0
       62 GETTABLEKS                       R4 R4 K12 ["_pluginController"]
       64 NAMECALL                         R4 R4 K13 ["getCurrentScope"]
       66 CALL                             R4 1 1
       67 GETTABLEKS                       R4 R4 K0 ["Uid"]
       69 JUMPIFEQ                         R2 R4 ; [+2]
       71 LOADB                            R3 0 +1
       72 LOADB                            R3 1
       73 JUMPIF                           R3 ; [+1]
       74 RETURN                           R0 0
       75 GETUPVAL                         R4 0
       76 GETTABLEKS                       R4 R4 K2 ["_itemsCache"]
       78 MOVE                             R6 R2
       79 NAMECALL                         R4 R4 K14 ["hasScope"]
       81 CALL                             R4 2 1
       82 JUMPIFNOT                        R4 ; [+31]
       83 GETUPVAL                         R4 0
       84 GETTABLEKS                       R4 R4 K2 ["_itemsCache"]
       86 MOVE                             R6 R0
       87 MOVE                             R7 R2
       88 NAMECALL                         R4 R4 K15 ["addItem"]
       90 CALL                             R4 3 0
       91 GETUPVAL                         R4 0
       92 GETTABLEKS                       R4 R4 K12 ["_pluginController"]
       94 NAMECALL                         R4 R4 K13 ["getCurrentScope"]
       96 CALL                             R4 1 1
       97 GETTABLEKS                       R4 R4 K0 ["Uid"]
       99 JUMPIFNOTEQ                      R4 R2 ; [+14]
      101 GETUPVAL                         R4 0
      102 NEWTABLE                         R6 0 1
      104 GETTABLEKS                       R7 R0 K8 ["Path"]
      106 SETLIST                          R6 R7 1 [1]
      108 NEWTABLE                         R7 0 0
      110 MOVE                             R8 R2
      111 NAMECALL                         R4 R4 K16 ["_updateRenderItems"]
      113 CALL                             R4 4 0
      114 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_analyticsState"]
        3 LOADK                            R1 K1 ["search"]
        4 SETTABLEKS                       R1 R0 K2 ["Source"]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K3 ["_searchController"]
        9 NAMECALL                         R0 R0 K4 ["getSearchOptions"]
       11 CALL                             R0 1 1
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K5 ["sendSearchEvent"]
       15 DUPTABLE                         R2 K9 [{"searchAssetType", "searchKeywords", "searchId"}]
       16 GETTABLEKS                       R3 R0 K10 ["AssetType"]
       18 SETTABLEKS                       R3 R2 K6 ["searchAssetType"]
       20 GETUPVAL                         R3 0
       21 GETTABLEKS                       R3 R3 K3 ["_searchController"]
       23 NAMECALL                         R3 R3 K11 ["getActiveSearchTerm"]
       25 CALL                             R3 1 1
       26 SETTABLEKS                       R3 R2 K7 ["searchKeywords"]
       28 GETUPVAL                         R3 0
       29 GETTABLEKS                       R3 R3 K3 ["_searchController"]
       31 NAMECALL                         R3 R3 K12 ["getSearchId"]
       33 CALL                             R3 1 1
       34 SETTABLEKS                       R3 R2 K8 ["searchId"]
       36 DUPTABLE                         R3 K17 [{"ExplorerController", "LayoutController", "ItemsController", "SearchController"}]
       37 GETUPVAL                         R4 0
       38 GETTABLEKS                       R4 R4 K18 ["_explorerController"]
       40 SETTABLEKS                       R4 R3 K13 ["ExplorerController"]
       42 GETUPVAL                         R4 0
       43 GETTABLEKS                       R4 R4 K19 ["_layoutController"]
       45 SETTABLEKS                       R4 R3 K14 ["LayoutController"]
       47 GETUPVAL                         R4 0
       48 SETTABLEKS                       R4 R3 K15 ["ItemsController"]
       50 GETUPVAL                         R4 0
       51 GETTABLEKS                       R4 R4 K3 ["_searchController"]
       53 SETTABLEKS                       R4 R3 K16 ["SearchController"]
       55 CALL                             R1 2 0
       56 GETUPVAL                         R1 0
       57 NAMECALL                         R1 R1 K20 ["_clearAndFetchSearchItems"]
       59 CALL                             R1 1 0
       60 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["_handleOnIsSearchInitiatedChanged"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["_handleOnIsSearchRequestedChanged"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["_isOmnisearchEnabled"]
        3 CALL                             R0 1 1
        4 JUMPIF                           R0 ; [+4]
        5 GETUPVAL                         R0 0
        6 NAMECALL                         R0 R0 K1 ["_clearItems"]
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["_getIsSearchActive"]
        3 CALL                             R0 1 1
        4 JUMPIFNOT                        R0 ; [+10]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K1 ["_renderItems"]
        8 LENGTH                           R0 R1
        9 JUMPIFNOT                        R0 ; [+5]
       10 GETUPVAL                         R0 0
       11 NAMECALL                         R0 R0 K2 ["_createRenderItems"]
       13 CALL                             R0 1 0
       14 RETURN                           R0 0
       15 GETUPVAL                         R0 0
       16 GETUPVAL                         R2 0
       17 NAMECALL                         R2 R2 K3 ["getCurrentShownScope"]
       19 CALL                             R2 1 -1
       20 NAMECALL                         R0 R0 K4 ["_isPlaceBranchScope"]
       22 CALL                             R0 -1 1
       23 JUMPIFNOT                        R0 ; [+13]
       24 GETUPVAL                         R0 0
       25 NAMECALL                         R0 R0 K5 ["_isGridView"]
       27 CALL                             R0 1 1
       28 GETUPVAL                         R1 0
       29 GETTABLEKS                       R1 R1 K6 ["_isPlaceTreeForGridView"]
       31 JUMPIFEQ                         R0 R1 ; [+5]
       33 GETUPVAL                         R0 0
       34 NAMECALL                         R0 R0 K7 ["_regroupPlaceRows"]
       36 CALL                             R0 1 0
       37 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["_getIsSearchActive"]
        3 CALL                             R0 1 1
        4 JUMPIFNOT                        R0 ; [+9]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K1 ["_renderItems"]
        8 LENGTH                           R0 R1
        9 JUMPIFNOT                        R0 ; [+4]
       10 GETUPVAL                         R0 0
       11 NAMECALL                         R0 R0 K2 ["_createRenderItems"]
       13 CALL                             R0 1 0
       14 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_pluginController"]
        3 NAMECALL                         R0 R0 K1 ["getPlugin"]
        5 CALL                             R0 1 1
        6 LOADK                            R2 K2 ["AssetManagementController"]
        7 NAMECALL                         R0 R0 K3 ["GetPluginComponent"]
        9 CALL                             R0 2 -1
       10 RETURN                           R0 -1

PROTO_16:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["JSONDecode"]
        4 CALL                             R1 2 1
        5 GETUPVAL                         R2 1
        6 MOVE                             R4 R1
        7 NAMECALL                         R2 R2 K1 ["_handleCreatorInventoryRefresh"]
        9 CALL                             R2 2 0
       10 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_pluginController"]
        3 NAMECALL                         R0 R0 K1 ["getPlugin"]
        5 CALL                             R0 1 1
        6 LOADK                            R2 K2 ["AssetManagementController"]
        7 NAMECALL                         R0 R0 K3 ["GetPluginComponent"]
        9 CALL                             R0 2 1
       10 GETTABLEKS                       R0 R0 K4 ["AssetVersionChangedReceived"]
       12 RETURN                           R0 1

PROTO_18:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["HttpService"]
        3 NAMECALL                         R1 R1 K3 ["GetService"]
        5 CALL                             R1 2 1
        6 MOVE                             R3 R0
        7 NAMECALL                         R1 R1 K4 ["JSONDecode"]
        9 CALL                             R1 2 1
       10 GETUPVAL                         R2 0
       11 MOVE                             R4 R1
       12 NAMECALL                         R2 R2 K5 ["_handleAssetVersionChanged"]
       14 CALL                             R2 2 0
       15 RETURN                           R0 0

PROTO_19:
        0 NEWTABLE                         R2 64 0
        2 SETTABLEKS                       R1 R2 K0 ["_isMock"]
        4 LOADB                            R3 0
        5 SETTABLEKS                       R3 R2 K1 ["_destroyed"]
        7 GETTABLEKS                       R3 R0 K2 ["PluginController"]
        9 SETTABLEKS                       R3 R2 K3 ["_pluginController"]
       11 GETTABLEKS                       R3 R0 K4 ["ExplorerController"]
       13 SETTABLEKS                       R3 R2 K5 ["_explorerController"]
       15 GETTABLEKS                       R3 R0 K6 ["SearchController"]
       17 SETTABLEKS                       R3 R2 K7 ["_searchController"]
       19 GETTABLEKS                       R3 R0 K8 ["LayoutController"]
       21 SETTABLEKS                       R3 R2 K9 ["_layoutController"]
       23 GETTABLEKS                       R3 R0 K10 ["Networking"]
       25 SETTABLEKS                       R3 R2 K11 ["_networking"]
       27 GETTABLEKS                       R3 R0 K12 ["IxpController"]
       29 SETTABLEKS                       R3 R2 K13 ["_ixpController"]
       31 NEWTABLE                         R3 0 0
       33 SETTABLEKS                       R3 R2 K14 ["_columnWidths"]
       35 GETUPVAL                         R3 0
       36 GETTABLEKS                       R3 R3 K15 ["new"]
       38 GETTABLEKS                       R4 R0 K2 ["PluginController"]
       40 NAMECALL                         R4 R4 K16 ["getPlugin"]
       42 CALL                             R4 1 1
       43 MOVE                             R5 R1
       44 CALL                             R3 2 1
       45 SETTABLEKS                       R3 R2 K17 ["_audioPreviewManager"]
       47 GETUPVAL                         R3 1
       48 GETTABLEKS                       R3 R3 K15 ["new"]
       50 LOADN                            R4 10
       51 CALL                             R3 1 1
       52 SETTABLEKS                       R3 R2 K18 ["_itemsCache"]
       54 NEWTABLE                         R3 0 0
       56 SETTABLEKS                       R3 R2 K19 ["_renderItems"]
       58 NEWTABLE                         R3 0 0
       60 SETTABLEKS                       R3 R2 K20 ["_creators"]
       62 NEWTABLE                         R3 1 0
       64 GETUPVAL                         R4 2
       65 GETTABLEKS                       R4 R4 K21 ["AssetInfoField"]
       67 GETTABLEKS                       R4 R4 K22 ["Archived"]
       69 LOADB                            R5 0
       70 SETTABLE                         R5 R3 R4
       71 SETTABLEKS                       R3 R2 K23 ["_filters"]
       73 GETUPVAL                         R3 3
       74 GETTABLEKS                       R3 R3 K24 ["get"]
       76 CALL                             R3 0 1
       77 SETTABLEKS                       R3 R2 K25 ["_sorts"]
       79 NEWTABLE                         R3 0 0
       81 SETTABLEKS                       R3 R2 K26 ["_selection"]
       83 LOADB                            R3 0
       84 SETTABLEKS                       R3 R2 K27 ["_rightClickChangedSelection"]
       86 LOADNIL                          R3
       87 SETTABLEKS                       R3 R2 K28 ["_stagedEditItemPath"]
       89 LOADB                            R3 0
       90 SETTABLEKS                       R3 R2 K29 ["_moveSelectionToNewFolder"]
       92 LOADN                            R3 1
       93 SETTABLEKS                       R3 R2 K30 ["_selectStartIndex"]
       95 LOADN                            R3 1
       96 SETTABLEKS                       R3 R2 K31 ["_selectEndIndex"]
       98 DUPTABLE                         R3 K35 [{["modsPressed"], ["targetAssetId"] = -1}]
       99 DUPTABLE                         R4 K39 [{["Shift"] = False, ["Ctrl"] = False}]
      100 SETTABLEKS                       R4 R3 K32 ["modsPressed"]
      102 SETTABLEKS                       R3 R2 K40 ["_clickState"]
      104 LOADB                            R3 0
      105 SETTABLEKS                       R3 R2 K41 ["_isDragging"]
      107 LOADK                            R3 K42 [""]
      108 SETTABLEKS                       R3 R2 K43 ["_lastItemPathClicked"]
      110 LOADNIL                          R3
      111 SETTABLEKS                       R3 R2 K44 ["_lastUsedFolderName"]
      113 LOADNIL                          R3
      114 SETTABLEKS                       R3 R2 K45 ["_lastUsedFolderRootUid"]
      116 LOADNIL                          R3
      117 SETTABLEKS                       R3 R2 K46 ["_pendingRevealPath"]
      119 LOADNIL                          R3
      120 SETTABLEKS                       R3 R2 K47 ["_pendingRevealScopeUid"]
      122 LOADB                            R3 0
      123 SETTABLEKS                       R3 R2 K48 ["_showAllSearchFolders"]
      125 LOADN                            R3 0
      126 SETTABLEKS                       R3 R2 K49 ["_searchFolderCount"]
      128 LOADNIL                          R3
      129 SETTABLEKS                       R3 R2 K50 ["_savedSorts"]
      131 LOADNIL                          R3
      132 SETTABLEKS                       R3 R2 K51 ["_savedFilters"]
      134 DUPTABLE                         R3 K58 [{["Action"] = "double_click", ["Source"] = "browse", ["Position"] = 0}]
      135 SETTABLEKS                       R3 R2 K59 ["_analyticsState"]
      137 NEWTABLE                         R3 0 0
      139 SETTABLEKS                       R3 R2 K60 ["_connections"]
      141 NEWTABLE                         R3 0 0
      143 SETTABLEKS                       R3 R2 K61 ["_refreshDebounceTimers"]
      145 NEWTABLE                         R3 0 0
      147 SETTABLEKS                       R3 R2 K62 ["_assetTechnicalDetails"]
      149 NEWTABLE                         R3 0 0
      151 SETTABLEKS                       R3 R2 K63 ["_assetTechnicalDetailsVersions"]
      153 NEWTABLE                         R3 0 0
      155 SETTABLEKS                       R3 R2 K64 ["_assetSharing"]
      157 LOADN                            R3 0
      158 SETTABLEKS                       R3 R2 K65 ["_assetSharingEpoch"]
      160 NEWTABLE                         R3 0 0
      162 SETTABLEKS                       R3 R2 K66 ["_expandedPlacePaths"]
      164 NEWTABLE                         R3 0 0
      166 SETTABLEKS                       R3 R2 K67 ["_placeTreeInfoByPath"]
      168 LOADB                            R3 0
      169 SETTABLEKS                       R3 R2 K68 ["_isPlaceTreeForGridView"]
      171 GETUPVAL                         R3 4
      172 GETTABLEKS                       R3 R3 K15 ["new"]
      174 CALL                             R3 0 1
      175 SETTABLEKS                       R3 R2 K69 ["OnVisiblePropertiesChanged"]
      177 GETUPVAL                         R3 4
      178 GETTABLEKS                       R3 R3 K15 ["new"]
      180 CALL                             R3 0 1
      181 SETTABLEKS                       R3 R2 K70 ["OnItemsChanged"]
      183 GETUPVAL                         R3 4
      184 GETTABLEKS                       R3 R3 K15 ["new"]
      186 CALL                             R3 0 1
      187 SETTABLEKS                       R3 R2 K71 ["OnItemSelectionChanged"]
      189 GETUPVAL                         R3 4
      190 GETTABLEKS                       R3 R3 K15 ["new"]
      192 CALL                             R3 0 1
      193 SETTABLEKS                       R3 R2 K72 ["OnSortFilterChanged"]
      195 GETUPVAL                         R3 4
      196 GETTABLEKS                       R3 R3 K15 ["new"]
      198 CALL                             R3 0 1
      199 SETTABLEKS                       R3 R2 K73 ["OnCreatorsChanged"]
      201 GETUPVAL                         R3 4
      202 GETTABLEKS                       R3 R3 K15 ["new"]
      204 CALL                             R3 0 1
      205 SETTABLEKS                       R3 R2 K74 ["OnScopeFetchProgressChanged"]
      207 GETUPVAL                         R3 4
      208 GETTABLEKS                       R3 R3 K15 ["new"]
      210 CALL                             R3 0 1
      211 SETTABLEKS                       R3 R2 K75 ["OnSearchFolderCountChanged"]
      213 GETUPVAL                         R3 4
      214 GETTABLEKS                       R3 R3 K15 ["new"]
      216 CALL                             R3 0 1
      217 SETTABLEKS                       R3 R2 K76 ["OnStagedEditItemPathChanged"]
      219 GETUPVAL                         R3 4
      220 GETTABLEKS                       R3 R3 K15 ["new"]
      222 CALL                             R3 0 1
      223 SETTABLEKS                       R3 R2 K77 ["OnAssetSharingChanged"]
      225 GETUPVAL                         R5 5
      226 FASTCALL2                        SETMETATABLE R2 R5 ; [+4]
      228 MOVE                             R4 R2
      229 GETIMPORT                        R3 K79 [setmetatable]
      231 CALL                             R3 2 0
      232 NEWCLOSURE                       R4 P0
      233 CAPTURE                          VAL R2
      234 FASTPCALL                        pcall 1 ; [+2]
      235 GETIMPORT                        R3 K81 [pcall]
      237 CALL                             R3 1 2
      238 JUMPIFNOT                        R3 ; [+14]
      239 JUMPIFNOT                        R4 ; [+13]
      240 GETTABLEKS                       R6 R2 K60 ["_connections"]
      242 GETTABLEKS                       R7 R4 K82 ["PlaceDocPanelClosed"]
      244 NEWCLOSURE                       R9 P1
      245 CAPTURE                          VAL R2
      246 NAMECALL                         R7 R7 K83 ["Connect"]
      248 CALL                             R7 2 -1
      249 FASTCALL                         TABLE_INSERT ; [+2]
      250 GETIMPORT                        R5 K86 [table.insert]
      252 CALL                             R5 -1 0
      253 GETUPVAL                         R5 6
      254 CALL                             R5 0 1
      255 JUMPIFNOT                        R5 ; [+15]
      256 GETTABLEKS                       R6 R2 K60 ["_connections"]
      258 GETTABLEKS                       R7 R2 K11 ["_networking"]
      260 GETTABLEKS                       R7 R7 K87 ["OnAssetPermissionsChanged"]
      262 NEWCLOSURE                       R9 P2
      263 CAPTURE                          VAL R2
      264 NAMECALL                         R7 R7 K83 ["Connect"]
      266 CALL                             R7 2 -1
      267 FASTCALL                         TABLE_INSERT ; [+2]
      268 GETIMPORT                        R5 K86 [table.insert]
      270 CALL                             R5 -1 0
      271 DUPCLOSURE                       R5 K88 [PROTO_5]
      272 CAPTURE                          UPVAL U7
      273 CAPTURE                          UPVAL U8
      274 SETTABLEKS                       R5 R2 K89 ["_fetchAssetsErrorCallback"]
      276 GETTABLEKS                       R5 R2 K3 ["_pluginController"]
      278 NAMECALL                         R5 R5 K90 ["getCurrentScope"]
      280 CALL                             R5 1 1
      281 GETUPVAL                         R6 9
      282 GETTABLEKS                       R6 R6 K91 ["eventStart"]
      284 GETUPVAL                         R7 10
      285 GETTABLEKS                       R7 R7 K92 ["BenchmarkingEvent"]
      287 GETTABLEKS                       R7 R7 K93 ["LoadNewScope"]
      289 DUPTABLE                         R8 K95 [{["isBackgroundFetch"] = False}]
      290 GETTABLEKS                       R9 R5 K96 ["Uid"]
      292 CALL                             R6 3 0
      293 MOVE                             R8 R5
      294 NAMECALL                         R6 R2 K97 ["_startNewScopeFetch"]
      296 CALL                             R6 2 0
      297 GETTABLEKS                       R6 R2 K3 ["_pluginController"]
      299 NAMECALL                         R6 R6 K16 ["getPlugin"]
      301 CALL                             R6 1 1
      302 GETTABLEKS                       R8 R2 K60 ["_connections"]
      304 GETTABLEKS                       R9 R2 K3 ["_pluginController"]
      306 GETTABLEKS                       R9 R9 K98 ["OnCurrentScopeChanged"]
      308 NEWCLOSURE                       R11 P4
      309 CAPTURE                          VAL R2
      310 CAPTURE                          UPVAL U11
      311 CAPTURE                          UPVAL U6
      312 CAPTURE                          UPVAL U9
      313 CAPTURE                          UPVAL U10
      314 CAPTURE                          UPVAL U2
      315 NAMECALL                         R9 R9 K83 ["Connect"]
      317 CALL                             R9 2 -1
      318 FASTCALL                         TABLE_INSERT ; [+2]
      319 GETIMPORT                        R7 K86 [table.insert]
      321 CALL                             R7 -1 0
      322 GETUPVAL                         R7 12
      323 CALL                             R7 0 1
      324 JUMPIFNOT                        R7 ; [+12]
      325 GETTABLEKS                       R8 R2 K60 ["_connections"]
      327 LOADK                            R11 K99 ["OnAddToExperienceFinished"]
      328 NEWCLOSURE                       R12 P5
      329 CAPTURE                          VAL R2
      330 NAMECALL                         R9 R6 K100 ["OnInvoke"]
      332 CALL                             R9 3 -1
      333 FASTCALL                         TABLE_INSERT ; [+2]
      334 GETIMPORT                        R7 K86 [table.insert]
      336 CALL                             R7 -1 0
      337 GETTABLEKS                       R8 R2 K60 ["_connections"]
      339 GETTABLEKS                       R9 R2 K3 ["_pluginController"]
      341 GETTABLEKS                       R9 R9 K101 ["OnNewAssetFetched"]
      343 NEWCLOSURE                       R11 P6
      344 CAPTURE                          VAL R2
      345 CAPTURE                          UPVAL U13
      346 NAMECALL                         R9 R9 K83 ["Connect"]
      348 CALL                             R9 2 -1
      349 FASTCALL                         TABLE_INSERT ; [+2]
      350 GETIMPORT                        R7 K86 [table.insert]
      352 CALL                             R7 -1 0
      353 GETTABLEKS                       R8 R2 K60 ["_connections"]
      355 GETTABLEKS                       R9 R2 K7 ["_searchController"]
      357 GETTABLEKS                       R9 R9 K102 ["OnSearchRequested"]
      359 NEWCLOSURE                       R11 P7
      360 CAPTURE                          VAL R2
      361 CAPTURE                          UPVAL U14
      362 NAMECALL                         R9 R9 K83 ["Connect"]
      364 CALL                             R9 2 -1
      365 FASTCALL                         TABLE_INSERT ; [+2]
      366 GETIMPORT                        R7 K86 [table.insert]
      368 CALL                             R7 -1 0
      369 GETTABLEKS                       R8 R2 K60 ["_connections"]
      371 GETTABLEKS                       R9 R2 K7 ["_searchController"]
      373 GETTABLEKS                       R9 R9 K103 ["OnIsSearchInitiatedChanged"]
      375 NEWCLOSURE                       R11 P8
      376 CAPTURE                          VAL R2
      377 NAMECALL                         R9 R9 K83 ["Connect"]
      379 CALL                             R9 2 -1
      380 FASTCALL                         TABLE_INSERT ; [+2]
      381 GETIMPORT                        R7 K86 [table.insert]
      383 CALL                             R7 -1 0
      384 GETTABLEKS                       R8 R2 K60 ["_connections"]
      386 GETTABLEKS                       R9 R2 K7 ["_searchController"]
      388 GETTABLEKS                       R9 R9 K104 ["OnIsSearchRequestedChanged"]
      390 NEWCLOSURE                       R11 P9
      391 CAPTURE                          VAL R2
      392 NAMECALL                         R9 R9 K83 ["Connect"]
      394 CALL                             R9 2 -1
      395 FASTCALL                         TABLE_INSERT ; [+2]
      396 GETIMPORT                        R7 K86 [table.insert]
      398 CALL                             R7 -1 0
      399 GETTABLEKS                       R8 R2 K60 ["_connections"]
      401 GETTABLEKS                       R9 R2 K7 ["_searchController"]
      403 GETTABLEKS                       R9 R9 K105 ["OnIsDefaultSearchStateChanged"]
      405 NEWCLOSURE                       R11 P10
      406 CAPTURE                          VAL R2
      407 NAMECALL                         R9 R9 K83 ["Connect"]
      409 CALL                             R9 2 -1
      410 FASTCALL                         TABLE_INSERT ; [+2]
      411 GETIMPORT                        R7 K86 [table.insert]
      413 CALL                             R7 -1 0
      414 GETTABLEKS                       R8 R2 K60 ["_connections"]
      416 GETTABLEKS                       R9 R2 K9 ["_layoutController"]
      418 GETTABLEKS                       R9 R9 K106 ["OnBrowserLayoutChanged"]
      420 NEWCLOSURE                       R11 P11
      421 CAPTURE                          VAL R2
      422 NAMECALL                         R9 R9 K83 ["Connect"]
      424 CALL                             R9 2 -1
      425 FASTCALL                         TABLE_INSERT ; [+2]
      426 GETIMPORT                        R7 K86 [table.insert]
      428 CALL                             R7 -1 0
      429 GETTABLEKS                       R8 R2 K60 ["_connections"]
      431 GETTABLEKS                       R9 R2 K9 ["_layoutController"]
      433 GETTABLEKS                       R9 R9 K107 ["OnGridStateUpdated"]
      435 NEWCLOSURE                       R11 P12
      436 CAPTURE                          VAL R2
      437 NAMECALL                         R9 R9 K83 ["Connect"]
      439 CALL                             R9 2 -1
      440 FASTCALL                         TABLE_INSERT ; [+2]
      441 GETIMPORT                        R7 K86 [table.insert]
      443 CALL                             R7 -1 0
      444 GETUPVAL                         R7 15
      445 CALL                             R7 0 1
      446 JUMPIF                           R7 ; [+3]
      447 GETUPVAL                         R7 16
      448 CALL                             R7 0 1
      449 JUMPIFNOT                        R7 ; [+22]
      450 NEWCLOSURE                       R8 P13
      451 CAPTURE                          VAL R2
      452 FASTPCALL                        pcall 1 ; [+2]
      453 GETIMPORT                        R7 K81 [pcall]
      455 CALL                             R7 1 2
      456 JUMPIFNOT                        R7 ; [+15]
      457 JUMPIFNOT                        R8 ; [+14]
      458 GETTABLEKS                       R10 R2 K60 ["_connections"]
      460 GETTABLEKS                       R11 R8 K108 ["InventoryRefreshReceived"]
      462 NEWCLOSURE                       R13 P14
      463 CAPTURE                          UPVAL U17
      464 CAPTURE                          VAL R2
      465 NAMECALL                         R11 R11 K83 ["Connect"]
      467 CALL                             R11 2 -1
      468 FASTCALL                         TABLE_INSERT ; [+2]
      469 GETIMPORT                        R9 K86 [table.insert]
      471 CALL                             R9 -1 0
      472 GETUPVAL                         R7 18
      473 CALL                             R7 0 1
      474 JUMPIFNOT                        R7 ; [+19]
      475 NEWCLOSURE                       R8 P15
      476 CAPTURE                          VAL R2
      477 FASTPCALL                        pcall 1 ; [+2]
      478 GETIMPORT                        R7 K81 [pcall]
      480 CALL                             R7 1 2
      481 JUMPIFNOT                        R7 ; [+12]
      482 JUMPIFNOT                        R8 ; [+11]
      483 GETTABLEKS                       R10 R2 K60 ["_connections"]
      485 NEWCLOSURE                       R13 P16
      486 CAPTURE                          VAL R2
      487 NAMECALL                         R11 R8 K83 ["Connect"]
      489 CALL                             R11 2 -1
      490 FASTCALL                         TABLE_INSERT ; [+2]
      491 GETIMPORT                        R9 K86 [table.insert]
      493 CALL                             R9 -1 0
      494 RETURN                           R2 1

PROTO_20:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 MOVE                             R2 R0
        4 LOADB                            R3 1
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_21:
        0 GETTABLEKS                       R1 R0 K0 ["_isMock"]
        2 RETURN                           R1 1

PROTO_22:
        0 LOADB                            R1 1
        1 SETTABLEKS                       R1 R0 K0 ["_destroyed"]
        3 NAMECALL                         R1 R0 K1 ["_cancelCreatorScopeWait"]
        5 CALL                             R1 1 0
        6 GETTABLEKS                       R1 R0 K2 ["_audioPreviewManager"]
        8 NAMECALL                         R1 R1 K3 ["teardownAudioPlayer"]
       10 CALL                             R1 1 0
       11 GETTABLEKS                       R1 R0 K4 ["_refreshDebounceTimers"]
       13 LOADNIL                          R2
       14 LOADNIL                          R3
       15 FORGPREP                         R1
       16 GETIMPORT                        R6 K7 [task.cancel]
       18 MOVE                             R7 R5
       19 CALL                             R6 1 0
       20 FORGLOOP                         R1 2 ; [-5]
       22 GETUPVAL                         R1 0
       23 GETTABLEKS                       R2 R0 K8 ["_connections"]
       25 CALL                             R1 1 0
       26 RETURN                           R0 0

PROTO_23:
        0 GETTABLEKS                       R2 R0 K0 ["_ixpController"]
        2 GETUPVAL                         R4 0
        3 GETTABLEKS                       R4 R4 K1 ["IxpVariable"]
        5 GETTABLEKS                       R4 R4 K2 ["Omnisearch"]
        7 NAMECALL                         R2 R2 K3 ["getValue"]
        9 CALL                             R2 2 1
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K4 ["IxpValue"]
       13 GETTABLEKS                       R3 R3 K5 ["Experiment"]
       15 JUMPIFEQ                         R2 R3 ; [+2]
       17 LOADB                            R1 0 +1
       18 LOADB                            R1 1
       19 RETURN                           R1 1

PROTO_24:
        0 NAMECALL                         R1 R0 K0 ["_isOmnisearchEnabled"]
        2 CALL                             R1 1 1
        3 JUMPIFNOT                        R1 ; [+6]
        4 GETTABLEKS                       R1 R0 K1 ["_searchController"]
        6 NAMECALL                         R1 R1 K2 ["getIsSearchRequested"]
        8 CALL                             R1 1 -1
        9 RETURN                           R1 -1
       10 GETTABLEKS                       R1 R0 K1 ["_searchController"]
       12 NAMECALL                         R1 R1 K3 ["getIsSearchInitiated"]
       14 CALL                             R1 1 -1
       15 RETURN                           R1 -1

PROTO_25:
        0 NAMECALL                         R2 R0 K0 ["_isOmnisearchEnabled"]
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+12]
        4 GETTABLEKS                       R3 R1 K1 ["Type"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K2 ["ScopeType"]
        9 GETTABLEKS                       R4 R4 K3 ["ProjectPlaces"]
       11 JUMPIFEQ                         R3 R4 ; [+2]
       13 LOADB                            R2 0 +1
       14 LOADB                            R2 1
       15 RETURN                           R2 1
       16 GETTABLEKS                       R2 R0 K4 ["_searchController"]
       18 NAMECALL                         R2 R2 K5 ["getSearchOptions"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R2 R2 K6 ["AssetType"]
       23 LOADB                            R3 0
       24 GETTABLEKS                       R4 R1 K1 ["Type"]
       26 GETUPVAL                         R5 0
       27 GETTABLEKS                       R5 R5 K2 ["ScopeType"]
       29 GETTABLEKS                       R5 R5 K7 ["Universe"]
       31 JUMPIFNOTEQ                      R4 R5 ; [+10]
       33 GETUPVAL                         R4 0
       34 GETTABLEKS                       R4 R4 K6 ["AssetType"]
       36 GETTABLEKS                       R4 R4 K8 ["Place"]
       38 JUMPIFEQ                         R2 R4 ; [+2]
       40 LOADB                            R3 0 +1
       41 LOADB                            R3 1
       42 RETURN                           R3 1

PROTO_26:
        0 NAMECALL                         R2 R0 K0 ["_isOmnisearchEnabled"]
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+1]
        4 RETURN                           R1 1
        5 DUPTABLE                         R2 K5 [{"Type", "Uid", "Name", "Id"}]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K6 ["ScopeType"]
        9 GETTABLEKS                       R3 R3 K7 ["ProjectPlaces"]
       11 SETTABLEKS                       R3 R2 K1 ["Type"]
       13 GETUPVAL                         R3 1
       14 GETUPVAL                         R4 0
       15 GETTABLEKS                       R4 R4 K6 ["ScopeType"]
       17 GETTABLEKS                       R4 R4 K7 ["ProjectPlaces"]
       19 GETTABLEKS                       R5 R1 K4 ["Id"]
       21 CALL                             R3 2 1
       22 SETTABLEKS                       R3 R2 K2 ["Uid"]
       24 GETTABLEKS                       R3 R1 K3 ["Name"]
       26 SETTABLEKS                       R3 R2 K3 ["Name"]
       28 GETTABLEKS                       R3 R1 K4 ["Id"]
       30 SETTABLEKS                       R3 R2 K4 ["Id"]
       32 RETURN                           R2 1

PROTO_27:
        0 GETTABLEKS                       R4 R0 K0 ["_destroyed"]
        2 JUMPIFNOT                        R4 ; [+1]
        3 RETURN                           R0 0
        4 GETTABLEKS                       R5 R1 K1 ["assetIds"]
        6 LENGTH                           R4 R5
        7 JUMPIFNOTEQKN                    R4 K2 [0] ; [+2]
        9 RETURN                           R0 0
       10 GETTABLEKS                       R4 R0 K3 ["_pluginController"]
       12 NAMECALL                         R4 R4 K4 ["getGameInfo"]
       14 CALL                             R4 1 1
       15 GETTABLEKS                       R5 R4 K5 ["Uid"]
       17 GETTABLEKS                       R6 R0 K6 ["_itemsCache"]
       19 MOVE                             R8 R5
       20 NAMECALL                         R6 R6 K7 ["hasScope"]
       22 CALL                             R6 2 1
       23 JUMPIF                           R6 ; [+5]
       24 MOVE                             R8 R4
       25 LOADB                            R9 0
       26 NAMECALL                         R6 R0 K8 ["_startNewScopeFetch"]
       28 CALL                             R6 3 0
       29 GETTABLEKS                       R6 R1 K1 ["assetIds"]
       31 LOADNIL                          R7
       32 LOADNIL                          R8
       33 FORGPREP                         R6
       34 GETTABLE                         R11 R2 R10
       35 JUMPIF                           R11 ; [+36]
       36 GETUPVAL                         R12 0
       37 CALL                             R12 0 1
       38 JUMPIFNOT                        R12 ; [+4]
       39 GETTABLEKS                       R12 R1 K9 ["itemPaths"]
       41 GETTABLE                         R11 R12 R9
       42 JUMP                             ; [+4]
       43 GETUPVAL                         R11 1
       44 MOVE                             R12 R3
       45 MOVE                             R13 R10
       46 CALL                             R11 2 1
       47 GETTABLEKS                       R12 R0 K6 ["_itemsCache"]
       49 GETTABLEKS                       R14 R3 K5 ["Uid"]
       51 MOVE                             R15 R11
       52 NAMECALL                         R12 R12 K10 ["getItem"]
       54 CALL                             R12 3 1
       55 JUMPIFNOT                        R12 ; [+16]
       56 GETUPVAL                         R13 1
       57 MOVE                             R14 R4
       58 MOVE                             R15 R10
       59 CALL                             R13 2 1
       60 GETTABLEKS                       R14 R0 K6 ["_itemsCache"]
       62 GETUPVAL                         R16 2
       63 MOVE                             R17 R12
       64 DUPTABLE                         R18 K12 [{"Path"}]
       65 SETTABLEKS                       R13 R18 K11 ["Path"]
       67 CALL                             R16 2 1
       68 MOVE                             R17 R5
       69 NAMECALL                         R14 R14 K13 ["addItem"]
       71 CALL                             R14 3 0
       72 FORGLOOP                         R6 2 ; [-39]
       74 NAMECALL                         R6 R0 K14 ["getCurrentShownScope"]
       76 CALL                             R6 1 1
       77 GETTABLEKS                       R6 R6 K5 ["Uid"]
       79 JUMPIFNOTEQ                      R6 R5 ; [+5]
       81 NAMECALL                         R6 R0 K15 ["_createRenderItems"]
       83 CALL                             R6 1 0
       84 JUMP                             ; [+6]
       85 GETTABLEKS                       R6 R0 K16 ["_explorerController"]
       87 MOVE                             R8 R5
       88 NAMECALL                         R6 R6 K17 ["notifyNewItemsInScope"]
       90 CALL                             R6 2 0
       91 GETIMPORT                        R6 K19 [next]
       93 MOVE                             R7 R2
       94 CALL                             R6 1 1
       95 JUMPIFEQKNIL                     R6 ; [+27]
       97 GETUPVAL                         R6 3
       98 CALL                             R6 0 1
       99 JUMPIFNOT                        R6 ; [+16]
      100 GETUPVAL                         R6 4
      101 GETTABLEKS                       R6 R6 K20 ["showSnackbar"]
      103 DUPTABLE                         R7 K23 [{"LocalizableMessage", "Type"}]
      104 DUPTABLE                         R8 K28 [{["Key"] = "Toast", ["SubKey"] = "AddToExperienceFailed"}]
      105 SETTABLEKS                       R8 R7 K21 ["LocalizableMessage"]
      107 GETUPVAL                         R8 4
      108 GETTABLEKS                       R8 R8 K29 ["SnackbarType"]
      110 GETTABLEKS                       R8 R8 K30 ["Error"]
      112 SETTABLEKS                       R8 R7 K22 ["Type"]
      114 CALL                             R6 1 0
      115 RETURN                           R0 0
      116 GETTABLEKS                       R6 R0 K3 ["_pluginController"]
      118 DUPTABLE                         R8 K28 [{["Key"] = "Toast", ["SubKey"] = "AddToExperienceFailed"}]
      119 NAMECALL                         R6 R6 K31 ["showToast"]
      121 CALL                             R6 2 0
      122 RETURN                           R0 0
      123 GETUPVAL                         R6 3
      124 CALL                             R6 0 1
      125 JUMPIFNOT                        R6 ; [+16]
      126 GETUPVAL                         R6 4
      127 GETTABLEKS                       R6 R6 K20 ["showSnackbar"]
      129 DUPTABLE                         R7 K23 [{"LocalizableMessage", "Type"}]
      130 DUPTABLE                         R8 K33 [{["Key"] = "Toast", ["SubKey"] = "AddToExperienceSuccess"}]
      131 SETTABLEKS                       R8 R7 K21 ["LocalizableMessage"]
      133 GETUPVAL                         R8 4
      134 GETTABLEKS                       R8 R8 K29 ["SnackbarType"]
      136 GETTABLEKS                       R8 R8 K34 ["Info"]
      138 SETTABLEKS                       R8 R7 K22 ["Type"]
      140 CALL                             R6 1 0
      141 RETURN                           R0 0
      142 GETTABLEKS                       R6 R0 K3 ["_pluginController"]
      144 DUPTABLE                         R8 K33 [{["Key"] = "Toast", ["SubKey"] = "AddToExperienceSuccess"}]
      145 NAMECALL                         R6 R6 K31 ["showToast"]
      147 CALL                             R6 2 0
      148 RETURN                           R0 0

PROTO_28:
        0 GETUPVAL                         R5 0
        1 GETTABLEKS                       R5 R5 K0 ["_destroyed"]
        3 JUMPIFNOT                        R5 ; [+2]
        4 LOADB                            R5 0
        5 RETURN                           R5 1
        6 GETUPVAL                         R5 0
        7 GETTABLEKS                       R5 R5 K1 ["_itemsCache"]
        9 GETUPVAL                         R7 1
       10 GETTABLEKS                       R7 R7 K2 ["Uid"]
       12 NAMECALL                         R5 R5 K3 ["getScope"]
       14 CALL                             R5 2 1
       15 JUMPIF                           R5 ; [+2]
       16 LOADB                            R6 0
       17 RETURN                           R6 1
       18 GETUPVAL                         R6 0
       19 GETTABLEKS                       R6 R6 K4 ["_networking"]
       21 NAMECALL                         R6 R6 K5 ["getFetchEpochId"]
       23 CALL                             R6 1 1
       24 JUMPIFEQ                         R2 R6 ; [+3]
       26 LOADB                            R6 0
       27 RETURN                           R6 1
       28 NEWTABLE                         R6 0 0
       30 MOVE                             R7 R0
       31 LOADNIL                          R8
       32 LOADNIL                          R9
       33 FORGPREP                         R7
       34 GETUPVAL                         R12 0
       35 GETTABLEKS                       R12 R12 K1 ["_itemsCache"]
       37 MOVE                             R14 R11
       38 GETUPVAL                         R15 1
       39 GETTABLEKS                       R15 R15 K2 ["Uid"]
       41 NAMECALL                         R12 R12 K6 ["addItem"]
       43 CALL                             R12 3 0
       44 GETTABLEKS                       R14 R11 K7 ["Path"]
       46 FASTCALL2                        TABLE_INSERT R6 R14 ; [+4]
       48 MOVE                             R13 R6
       49 GETIMPORT                        R12 K10 [table.insert]
       51 CALL                             R12 2 0
       52 GETUPVAL                         R12 2
       53 JUMPIFNOT                        R12 ; [+5]
       54 GETUPVAL                         R12 2
       55 GETTABLEKS                       R13 R11 K7 ["Path"]
       57 LOADNIL                          R14
       58 SETTABLE                         R14 R12 R13
       59 FORGLOOP                         R7 2 ; [-26]
       61 LOADB                            R7 0
       62 MOVE                             R8 R1
       63 LOADNIL                          R9
       64 LOADNIL                          R10
       65 FORGPREP                         R8
       66 GETUPVAL                         R14 0
       67 GETTABLEKS                       R14 R14 K11 ["_creators"]
       69 GETTABLE                         R13 R14 R11
       70 JUMPIF                           R13 ; [+5]
       71 GETUPVAL                         R13 0
       72 GETTABLEKS                       R13 R13 K11 ["_creators"]
       74 SETTABLE                         R12 R13 R11
       75 LOADB                            R7 1
       76 FORGLOOP                         R8 2 ; [-11]
       78 JUMPIFNOT                        R7 ; [+10]
       79 GETUPVAL                         R8 0
       80 GETTABLEKS                       R8 R8 K12 ["OnCreatorsChanged"]
       82 GETUPVAL                         R10 0
       83 NAMECALL                         R10 R10 K13 ["getCreators"]
       85 CALL                             R10 1 -1
       86 NAMECALL                         R8 R8 K14 ["Fire"]
       88 CALL                             R8 -1 0
       89 GETUPVAL                         R8 0
       90 NAMECALL                         R8 R8 K15 ["getCurrentShownScope"]
       92 CALL                             R8 1 1
       93 GETTABLEKS                       R9 R8 K2 ["Uid"]
       95 GETUPVAL                         R10 1
       96 GETTABLEKS                       R10 R10 K2 ["Uid"]
       98 JUMPIFNOTEQ                      R9 R10 ; [+30]
      100 GETUPVAL                         R9 0
      101 NAMECALL                         R9 R9 K16 ["_getIsSearchActive"]
      103 CALL                             R9 1 1
      104 JUMPIFNOT                        R9 ; [+5]
      105 GETUPVAL                         R10 0
      106 NAMECALL                         R10 R10 K17 ["_createRenderItems"]
      108 CALL                             R10 1 0
      109 JUMP                             ; [+19]
      110 GETUPVAL                         R10 0
      111 MOVE                             R12 R6
      112 NEWTABLE                         R13 0 0
      114 GETUPVAL                         R14 1
      115 GETTABLEKS                       R14 R14 K2 ["Uid"]
      117 NAMECALL                         R10 R10 K18 ["_updateRenderItems"]
      119 CALL                             R10 4 0
      120 GETUPVAL                         R10 3
      121 GETTABLEKS                       R10 R10 K19 ["eventEnd"]
      123 GETUPVAL                         R11 4
      124 GETTABLEKS                       R11 R11 K20 ["BenchmarkingEvent"]
      126 GETTABLEKS                       R11 R11 K21 ["FirstLoad"]
      128 CALL                             R10 1 0
      129 JUMPIFNOT                        R3 ; [+7]
      130 GETUPVAL                         R9 0
      131 GETTABLEKS                       R9 R9 K22 ["_pluginController"]
      133 MOVE                             R11 R3
      134 NAMECALL                         R9 R9 K23 ["setRootPlace"]
      136 CALL                             R9 2 0
      137 SETTABLEKS                       R4 R5 K24 ["NextPageToken"]
      139 LOADB                            R9 1
      140 JUMPIFEQKNIL                     R4 ; [+5]
      142 JUMPIFEQKS                       R4 K25 [""] ; [+2]
      144 LOADB                            R9 0 +1
      145 LOADB                            R9 1
      146 GETUPVAL                         R11 2
      147 JUMPIFNOTEQKNIL                  R11 ; [+2]
      149 LOADB                            R10 0 +1
      150 LOADB                            R10 1
      151 NOT                              R11 R10
      152 JUMPIFNOT                        R11 ; [+16]
      153 GETUPVAL                         R12 0
      154 GETTABLEKS                       R12 R12 K1 ["_itemsCache"]
      156 NAMECALL                         R12 R12 K26 ["getTotalItemCount"]
      158 CALL                             R12 1 1
      159 GETUPVAL                         R13 0
      160 GETTABLEKS                       R13 R13 K1 ["_itemsCache"]
      162 NAMECALL                         R13 R13 K27 ["getMaxItems"]
      164 CALL                             R13 1 1
      165 JUMPIFLT                         R13 R12 ; [+2]
      167 LOADB                            R11 0 +1
      168 LOADB                            R11 1
      169 NOT                              R12 R10
      170 JUMPIFNOT                        R12 ; [+16]
      171 GETUPVAL                         R13 0
      172 GETTABLEKS                       R13 R13 K1 ["_itemsCache"]
      174 GETUPVAL                         R15 1
      175 GETTABLEKS                       R15 R15 K2 ["Uid"]
      177 NAMECALL                         R13 R13 K28 ["getScopeItemCount"]
      179 CALL                             R13 2 1
      180 GETUPVAL                         R14 5
      181 GETTABLEKS                       R14 R14 K29 ["InitialScopeFetchLimit"]
      183 JUMPIFLE                         R14 R13 ; [+2]
      185 LOADB                            R12 0 +1
      186 LOADB                            R12 1
      187 GETUPVAL                         R13 0
      188 GETTABLEKS                       R13 R13 K1 ["_itemsCache"]
      190 GETUPVAL                         R15 1
      191 GETTABLEKS                       R15 R15 K2 ["Uid"]
      193 NAMECALL                         R13 R13 K30 ["getScopeCacheFetchProgress"]
      195 CALL                             R13 2 1
      196 MOVE                             R14 R9
      197 JUMPIF                           R14 ; [+3]
      198 MOVE                             R14 R11
      199 JUMPIF                           R14 ; [+1]
      200 MOVE                             R14 R12
      201 JUMPIFNOT                        R14 ; [+67]
      202 LOADN                            R15 0
      203 SETTABLEKS                       R15 R5 K31 ["FetchProgress"]
      205 LOADN                            R16 0
      206 GETTABLEKS                       R18 R5 K33 ["PendingRequestChains"]
      208 SUBK                             R17 R18 K32 [1]
      209 FASTCALL2                        MATH_MAX R16 R17 ; [+3]
      211 GETIMPORT                        R15 K36 [math.max]
      213 CALL                             R15 2 1
      214 SETTABLEKS                       R15 R5 K33 ["PendingRequestChains"]
      216 GETTABLEKS                       R16 R5 K33 ["PendingRequestChains"]
      218 LOADN                            R17 0
      219 JUMPIFLT                         R17 R16 ; [+2]
      221 LOADB                            R15 0 +1
      222 LOADB                            R15 1
      223 SETTABLEKS                       R15 R5 K37 ["Loading"]
      225 GETUPVAL                         R15 2
      226 JUMPIFNOT                        R15 ; [+25]
      227 GETIMPORT                        R15 K39 [next]
      229 GETUPVAL                         R16 2
      230 CALL                             R15 1 1
      231 JUMPIFNOT                        R15 ; [+20]
      232 GETUPVAL                         R15 2
      233 LOADNIL                          R16
      234 LOADNIL                          R17
      235 FORGPREP                         R15
      236 GETUPVAL                         R20 0
      237 GETTABLEKS                       R20 R20 K1 ["_itemsCache"]
      239 MOVE                             R22 R18
      240 GETUPVAL                         R23 1
      241 GETTABLEKS                       R23 R23 K2 ["Uid"]
      243 NAMECALL                         R20 R20 K40 ["removeItem"]
      245 CALL                             R20 3 0
      246 FORGLOOP                         R15 2 ; [-11]
      248 GETUPVAL                         R15 0
      249 NAMECALL                         R15 R15 K17 ["_createRenderItems"]
      251 CALL                             R15 1 0
      252 GETUPVAL                         R15 0
      253 NAMECALL                         R15 R15 K41 ["_tryRevealPendingItem"]
      255 CALL                             R15 1 0
      256 GETUPVAL                         R15 3
      257 GETTABLEKS                       R15 R15 K19 ["eventEnd"]
      259 GETUPVAL                         R16 4
      260 GETTABLEKS                       R16 R16 K20 ["BenchmarkingEvent"]
      262 GETTABLEKS                       R16 R16 K42 ["LoadNewScope"]
      264 GETUPVAL                         R17 1
      265 GETTABLEKS                       R17 R17 K2 ["Uid"]
      267 CALL                             R15 2 0
      268 JUMP                             ; [+5]
      269 LOADB                            R15 1
      270 SETTABLEKS                       R15 R5 K37 ["Loading"]
      272 SETTABLEKS                       R13 R5 K31 ["FetchProgress"]
      274 JUMPIF                           R10 ; [+12]
      275 GETUPVAL                         R15 0
      276 GETTABLEKS                       R15 R15 K43 ["OnScopeFetchProgressChanged"]
      278 MOVE                             R17 R13
      279 GETTABLEKS                       R18 R5 K37 ["Loading"]
      281 GETUPVAL                         R19 1
      282 GETTABLEKS                       R19 R19 K2 ["Uid"]
      284 NAMECALL                         R15 R15 K14 ["Fire"]
      286 CALL                             R15 4 0
      287 NOT                              R15 R14
      288 RETURN                           R15 1

PROTO_29:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          VAL R1
        3 CAPTURE                          VAL R2
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 RETURN                           R3 1

PROTO_30:
        0 GETTABLEKS                       R2 R1 K0 ["Uid"]
        2 GETTABLEKS                       R3 R0 K1 ["_itemsCache"]
        4 MOVE                             R5 R2
        5 NAMECALL                         R3 R3 K2 ["getScope"]
        7 CALL                             R3 2 1
        8 JUMPIF                           R3 ; [+1]
        9 RETURN                           R0 0
       10 NEWTABLE                         R4 0 0
       12 GETTABLEKS                       R5 R3 K3 ["PathIndexMap"]
       14 LOADNIL                          R6
       15 LOADNIL                          R7
       16 FORGPREP                         R5
       17 LOADB                            R10 1
       18 SETTABLE                         R10 R4 R8
       19 FORGLOOP                         R5 2 ; [-3]
       21 LOADK                            R5 K4 [""]
       22 SETTABLEKS                       R5 R3 K5 ["NextPageToken"]
       24 LOADB                            R5 1
       25 SETTABLEKS                       R5 R3 K6 ["Loading"]
       27 LOADN                            R5 0
       28 SETTABLEKS                       R5 R3 K7 ["FetchProgress"]
       30 LOADN                            R5 1
       31 SETTABLEKS                       R5 R3 K8 ["PendingRequestChains"]
       33 MOVE                             R7 R1
       34 MOVE                             R8 R4
       35 NAMECALL                         R5 R0 K9 ["_getNewItemsHandler"]
       37 CALL                             R5 3 1
       38 NAMECALL                         R6 R0 K10 ["_getFetchErrorCallback"]
       40 CALL                             R6 1 1
       41 GETTABLEKS                       R7 R0 K11 ["_networking"]
       43 MOVE                             R9 R1
       44 LOADNIL                          R10
       45 MOVE                             R11 R5
       46 MOVE                             R12 R6
       47 GETTABLEKS                       R13 R0 K12 ["_explorerController"]
       49 MOVE                             R15 R1
       50 NAMECALL                         R13 R13 K13 ["getScopeRoot"]
       52 CALL                             R13 2 -1
       53 NAMECALL                         R7 R7 K14 ["fetchAssetsAsync"]
       55 CALL                             R7 -1 0
       56 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_destroyed"]
        3 JUMPIFNOT                        R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K1 ["_refreshDebounceTimers"]
        8 GETUPVAL                         R1 1
        9 LOADNIL                          R2
       10 SETTABLE                         R2 R0 R1
       11 GETUPVAL                         R0 0
       12 NAMECALL                         R0 R0 K2 ["getCurrentShownScope"]
       14 CALL                             R0 1 1
       15 GETTABLEKS                       R1 R0 K3 ["Uid"]
       17 GETUPVAL                         R2 1
       18 JUMPIFNOTEQ                      R1 R2 ; [+7]
       20 GETUPVAL                         R1 0
       21 MOVE                             R3 R0
       22 NAMECALL                         R1 R1 K4 ["_refreshScopeInPlace"]
       24 CALL                             R1 2 0
       25 RETURN                           R0 0
       26 GETUPVAL                         R1 0
       27 GETTABLEKS                       R1 R1 K5 ["_itemsCache"]
       29 GETUPVAL                         R3 1
       30 NAMECALL                         R1 R1 K6 ["removeScope"]
       32 CALL                             R1 2 0
       33 RETURN                           R0 0

PROTO_32:
        0 GETTABLEKS                       R3 R0 K0 ["_refreshDebounceTimers"]
        2 GETTABLE                         R2 R3 R1
        3 JUMPIFNOT                        R2 ; [+6]
        4 GETIMPORT                        R2 K3 [task.cancel]
        6 GETTABLEKS                       R4 R0 K0 ["_refreshDebounceTimers"]
        8 GETTABLE                         R3 R4 R1
        9 CALL                             R2 1 0
       10 GETTABLEKS                       R2 R0 K0 ["_refreshDebounceTimers"]
       12 GETIMPORT                        R3 K5 [task.delay]
       14 LOADK                            R4 K6 [0.5]
       15 NEWCLOSURE                       R5 P0
       16 CAPTURE                          VAL R0
       17 CAPTURE                          VAL R1
       18 CALL                             R3 2 1
       19 SETTABLE                         R3 R2 R1
       20 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIF                           R1 ; [+4]
        4 GETUPVAL                         R2 1
        5 MOVE                             R3 R0
        6 CALL                             R2 1 1
        7 MOVE                             R1 R2
        8 RETURN                           R1 1

PROTO_34:
        0 GETTABLEKS                       R2 R1 K0 ["sessionId"]
        2 GETTABLEKS                       R3 R0 K1 ["_pluginController"]
        4 NAMECALL                         R3 R3 K2 ["getPluginSessionId"]
        6 CALL                             R3 1 1
        7 JUMPIFNOTEQ                      R2 R3 ; [+2]
        9 RETURN                           R0 0
       10 GETTABLEKS                       R2 R1 K3 ["paths"]
       12 LOADNIL                          R3
       13 LOADNIL                          R4
       14 FORGPREP                         R2
       15 GETUPVAL                         R7 0
       16 MOVE                             R8 R6
       17 CALL                             R7 1 1
       18 JUMPIF                           R7 ; [+4]
       19 GETUPVAL                         R8 1
       20 MOVE                             R9 R6
       21 CALL                             R8 1 1
       22 MOVE                             R7 R8
       23 JUMPIFNOT                        R7 ; [+25]
       24 GETTABLEKS                       R8 R0 K4 ["_itemsCache"]
       26 MOVE                             R10 R7
       27 NAMECALL                         R8 R8 K5 ["hasScope"]
       29 CALL                             R8 2 1
       30 JUMPIFNOT                        R8 ; [+18]
       31 NAMECALL                         R8 R0 K6 ["getCurrentShownScope"]
       33 CALL                             R8 1 1
       34 GETTABLEKS                       R8 R8 K7 ["Uid"]
       36 JUMPIFNOTEQ                      R8 R7 ; [+6]
       38 MOVE                             R10 R7
       39 NAMECALL                         R8 R0 K8 ["_scheduleDebouncedRefresh"]
       41 CALL                             R8 2 0
       42 JUMP                             ; [+6]
       43 GETTABLEKS                       R8 R0 K4 ["_itemsCache"]
       45 MOVE                             R10 R7
       46 NAMECALL                         R8 R8 K9 ["removeScope"]
       48 CALL                             R8 2 0
       49 FORGLOOP                         R2 2 ; [-35]
       51 RETURN                           R0 0

PROTO_35:
        0 GETTABLEKS                       R2 R0 K0 ["_itemsCache"]
        2 NAMECALL                         R3 R0 K1 ["getCurrentShownScope"]
        4 CALL                             R3 1 1
        5 GETTABLEKS                       R3 R3 K2 ["Uid"]
        7 LOADB                            R4 0
        8 GETUPVAL                         R7 0
        9 GETTABLEKS                       R7 R7 K3 ["AssetInfoField"]
       11 GETTABLEKS                       R7 R7 K4 ["AssetId"]
       13 GETTABLEKS                       R8 R1 K4 ["AssetId"]
       15 NAMECALL                         R5 R2 K5 ["findPathsWithFieldValue"]
       17 CALL                             R5 3 1
       18 MOVE                             R6 R5
       19 LOADNIL                          R7
       20 LOADNIL                          R8
       21 FORGPREP                         R6
       22 MOVE                             R11 R10
       23 LOADNIL                          R12
       24 LOADNIL                          R13
       25 FORGPREP                         R11
       26 MOVE                             R18 R9
       27 MOVE                             R19 R15
       28 GETUPVAL                         R20 0
       29 GETTABLEKS                       R20 R20 K3 ["AssetInfoField"]
       31 GETTABLEKS                       R20 R20 K6 ["AssetType"]
       33 NAMECALL                         R16 R2 K7 ["getItemField"]
       35 CALL                             R16 4 1
       36 GETUPVAL                         R17 0
       37 GETTABLEKS                       R17 R17 K6 ["AssetType"]
       39 GETTABLEKS                       R17 R17 K8 ["Folder"]
       41 JUMPIFEQ                         R16 R17 ; [+72]
       43 MOVE                             R18 R9
       44 MOVE                             R19 R15
       45 GETUPVAL                         R20 0
       46 GETTABLEKS                       R20 R20 K3 ["AssetInfoField"]
       48 GETTABLEKS                       R20 R20 K9 ["VersionNumber"]
       50 NAMECALL                         R16 R2 K7 ["getItemField"]
       52 CALL                             R16 4 1
       53 JUMPIFNOT                        R16 ; [+4]
       54 GETTABLEKS                       R17 R1 K9 ["VersionNumber"]
       56 JUMPIFLT                         R17 R16 ; [+57]
       58 MOVE                             R19 R9
       59 MOVE                             R20 R15
       60 GETUPVAL                         R21 0
       61 GETTABLEKS                       R21 R21 K3 ["AssetInfoField"]
       63 GETTABLEKS                       R21 R21 K9 ["VersionNumber"]
       65 GETTABLEKS                       R22 R1 K9 ["VersionNumber"]
       67 NAMECALL                         R17 R2 K10 ["updateItemField"]
       69 CALL                             R17 5 0
       70 GETUPVAL                         R17 1
       71 CALL                             R17 0 1
       72 JUMPIFNOT                        R17 ; [+12]
       73 MOVE                             R19 R9
       74 MOVE                             R20 R15
       75 GETUPVAL                         R21 0
       76 GETTABLEKS                       R21 R21 K3 ["AssetInfoField"]
       78 GETTABLEKS                       R21 R21 K11 ["DraftStatus"]
       80 GETTABLEKS                       R22 R1 K12 ["VersionStatus"]
       82 NAMECALL                         R17 R2 K10 ["updateItemField"]
       84 CALL                             R17 5 0
       85 MOVE                             R19 R9
       86 MOVE                             R20 R15
       87 GETUPVAL                         R21 0
       88 GETTABLEKS                       R21 R21 K3 ["AssetInfoField"]
       90 GETTABLEKS                       R21 R21 K13 ["ModerationStatus"]
       92 NAMECALL                         R17 R2 K7 ["getItemField"]
       94 CALL                             R17 4 1
       95 GETTABLEKS                       R18 R1 K14 ["OldModerationStatus"]
       97 JUMPIFNOTEQ                      R17 R18 ; [+13]
       99 MOVE                             R20 R9
      100 MOVE                             R21 R15
      101 GETUPVAL                         R22 0
      102 GETTABLEKS                       R22 R22 K3 ["AssetInfoField"]
      104 GETTABLEKS                       R22 R22 K13 ["ModerationStatus"]
      106 GETTABLEKS                       R23 R1 K15 ["NewModerationStatus"]
      108 NAMECALL                         R18 R2 K10 ["updateItemField"]
      110 CALL                             R18 5 0
      111 JUMPIFNOTEQ                      R9 R3 ; [+2]
      113 LOADB                            R4 1
      114 FORGLOOP                         R11 2 ; [-89]
      116 FORGLOOP                         R6 2 ; [-95]
      118 JUMPIFNOT                        R4 ; [+3]
      119 NAMECALL                         R6 R0 K16 ["_createRenderItems"]
      121 CALL                             R6 1 0
      122 RETURN                           R0 0

PROTO_36:
        0 NAMECALL                         R2 R0 K0 ["_isOmnisearchEnabled"]
        2 CALL                             R2 1 1
        3 JUMPIF                           R2 ; [+12]
        4 NEWTABLE                         R2 0 1
        6 GETTABLEKS                       R3 R0 K1 ["_searchController"]
        8 NAMECALL                         R3 R3 K2 ["getSearchOptions"]
       10 CALL                             R3 1 1
       11 GETTABLEKS                       R3 R3 K3 ["AssetType"]
       13 SETLIST                          R2 R3 1 [1]
       15 RETURN                           R2 1
       16 GETTABLEKS                       R2 R1 K4 ["Type"]
       18 GETUPVAL                         R3 0
       19 GETTABLEKS                       R3 R3 K5 ["ScopeType"]
       21 GETTABLEKS                       R3 R3 K6 ["ProjectPlaces"]
       23 JUMPIFNOTEQ                      R2 R3 ; [+11]
       25 NEWTABLE                         R2 0 1
       27 GETUPVAL                         R3 0
       28 GETTABLEKS                       R3 R3 K3 ["AssetType"]
       30 GETTABLEKS                       R3 R3 K7 ["Place"]
       32 SETLIST                          R2 R3 1 [1]
       34 RETURN                           R2 1
       35 GETTABLEKS                       R3 R0 K8 ["_filters"]
       37 GETUPVAL                         R4 0
       38 GETTABLEKS                       R4 R4 K9 ["AssetInfoField"]
       40 GETTABLEKS                       R4 R4 K3 ["AssetType"]
       42 GETTABLE                         R2 R3 R4
       43 JUMPIFEQKNIL                     R2 ; [+7]
       45 GETIMPORT                        R3 K11 [next]
       47 MOVE                             R4 R2
       48 CALL                             R3 1 1
       49 JUMPIFNOTEQKNIL                  R3 ; [+4]
       51 NEWTABLE                         R3 0 0
       53 RETURN                           R3 1
       54 NEWTABLE                         R3 0 0
       56 GETUPVAL                         R4 0
       57 GETTABLEKS                       R4 R4 K12 ["asSortedList"]
       59 GETUPVAL                         R5 0
       60 GETTABLEKS                       R5 R5 K3 ["AssetType"]
       62 CALL                             R4 1 3
       63 FORGPREP                         R4
       64 GETUPVAL                         R9 0
       65 GETTABLEKS                       R9 R9 K3 ["AssetType"]
       67 GETTABLEKS                       R9 R9 K13 ["Folder"]
       69 JUMPIFEQ                         R8 R9 ; [+17]
       71 GETUPVAL                         R9 0
       72 GETTABLEKS                       R9 R9 K3 ["AssetType"]
       74 GETTABLEKS                       R9 R9 K7 ["Place"]
       76 JUMPIFEQ                         R8 R9 ; [+10]
       78 GETTABLE                         R9 R2 R8
       79 JUMPIFNOT                        R9 ; [+7]
       80 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       82 MOVE                             R10 R3
       83 MOVE                             R11 R8
       84 GETIMPORT                        R9 K16 [table.insert]
       86 CALL                             R9 2 0
       87 FORGLOOP                         R4 2 ; [-24]
       89 RETURN                           R3 1

PROTO_37:
        0 NEWTABLE                         R1 0 0
        2 LOADN                            R2 0
        3 NAMECALL                         R3 R0 K0 ["getCurrentShownScope"]
        5 CALL                             R3 1 1
        6 GETTABLEKS                       R4 R3 K1 ["Uid"]
        8 NAMECALL                         R5 R0 K2 ["_getIsSearchActive"]
       10 CALL                             R5 1 1
       11 JUMPIFNOT                        R5 ; [+41]
       12 GETTABLEKS                       R6 R0 K3 ["_layoutController"]
       14 NAMECALL                         R6 R6 K4 ["getFolderLimit"]
       16 CALL                             R6 1 1
       17 DUPTABLE                         R7 K8 [{"AssetTypes", "SearchTerm", "FolderCount"}]
       18 MOVE                             R10 R3
       19 NAMECALL                         R8 R0 K9 ["_getSearchAssetTypes"]
       21 CALL                             R8 2 1
       22 SETTABLEKS                       R8 R7 K5 ["AssetTypes"]
       24 GETTABLEKS                       R8 R0 K10 ["_searchController"]
       26 NAMECALL                         R8 R8 K11 ["getActiveSearchTerm"]
       28 CALL                             R8 1 1
       29 SETTABLEKS                       R8 R7 K6 ["SearchTerm"]
       31 GETTABLEKS                       R9 R0 K12 ["_showAllSearchFolders"]
       33 JUMPIFNOT                        R9 ; [+2]
       34 LOADNIL                          R8
       35 JUMP                             ; [+1]
       36 MOVE                             R8 R6
       37 SETTABLEKS                       R8 R7 K7 ["FolderCount"]
       39 GETTABLEKS                       R8 R0 K13 ["_itemsCache"]
       41 MOVE                             R10 R4
       42 GETTABLEKS                       R11 R0 K14 ["_filters"]
       44 GETTABLEKS                       R12 R0 K15 ["_sorts"]
       46 MOVE                             R13 R7
       47 NAMECALL                         R8 R8 K16 ["getSortedFilteredPathsForSearch"]
       49 CALL                             R8 5 2
       50 MOVE                             R1 R8
       51 MOVE                             R2 R9
       52 JUMP                             ; [+11]
       53 GETTABLEKS                       R6 R0 K13 ["_itemsCache"]
       55 MOVE                             R8 R4
       56 GETTABLEKS                       R9 R0 K14 ["_filters"]
       58 GETTABLEKS                       R10 R0 K15 ["_sorts"]
       60 NAMECALL                         R6 R6 K17 ["getSortedFilteredPaths"]
       62 CALL                             R6 4 1
       63 MOVE                             R1 R6
       64 NEWTABLE                         R6 0 0
       66 SETTABLEKS                       R6 R0 K18 ["_placeTreeInfoByPath"]
       68 NAMECALL                         R8 R0 K0 ["getCurrentShownScope"]
       70 CALL                             R8 1 -1
       71 NAMECALL                         R6 R0 K19 ["_isPlaceBranchScope"]
       73 CALL                             R6 -1 1
       74 JUMPIFNOT                        R6 ; [+7]
       75 MOVE                             R8 R4
       76 MOVE                             R9 R1
       77 MOVE                             R10 R5
       78 NAMECALL                         R6 R0 K20 ["_applyPlaceTree"]
       80 CALL                             R6 4 1
       81 MOVE                             R1 R6
       82 SETTABLEKS                       R1 R0 K21 ["_renderItems"]
       84 GETTABLEKS                       R6 R0 K22 ["OnItemsChanged"]
       86 GETTABLEKS                       R8 R0 K21 ["_renderItems"]
       88 NAMECALL                         R6 R6 K23 ["Fire"]
       90 CALL                             R6 2 0
       91 JUMPIFNOT                        R5 ; [+11]
       92 GETTABLEKS                       R6 R0 K24 ["_searchFolderCount"]
       94 JUMPIFEQ                         R2 R6 ; [+8]
       96 SETTABLEKS                       R2 R0 K24 ["_searchFolderCount"]
       98 GETTABLEKS                       R6 R0 K25 ["OnSearchFolderCountChanged"]
      100 NAMECALL                         R6 R6 K23 ["Fire"]
      102 CALL                             R6 1 0
      103 NAMECALL                         R6 R0 K26 ["_tryRevealPendingItem"]
      105 CALL                             R6 1 0
      106 RETURN                           R0 0

PROTO_38:
        0 NAMECALL                         R6 R0 K0 ["getCurrentShownScope"]
        2 CALL                             R6 1 -1
        3 NAMECALL                         R4 R0 K1 ["_isPlaceBranchScope"]
        5 CALL                             R4 -1 1
        6 JUMPIFNOT                        R4 ; [+4]
        7 NAMECALL                         R4 R0 K2 ["_regroupPlaceRows"]
        9 CALL                             R4 1 0
       10 RETURN                           R0 0
       11 GETTABLEKS                       R4 R0 K3 ["_itemsCache"]
       13 MOVE                             R6 R1
       14 MOVE                             R7 R2
       15 GETTABLEKS                       R8 R0 K4 ["_renderItems"]
       17 MOVE                             R9 R3
       18 GETTABLEKS                       R10 R0 K5 ["_filters"]
       20 GETTABLEKS                       R11 R0 K6 ["_sorts"]
       22 NAMECALL                         R4 R4 K7 ["updateSortedFilteredPaths"]
       24 CALL                             R4 7 0
       25 GETIMPORT                        R4 K10 [table.clone]
       27 GETTABLEKS                       R5 R0 K4 ["_renderItems"]
       29 CALL                             R4 1 1
       30 SETTABLEKS                       R4 R0 K4 ["_renderItems"]
       32 GETTABLEKS                       R4 R0 K11 ["OnItemsChanged"]
       34 GETTABLEKS                       R6 R0 K4 ["_renderItems"]
       36 NAMECALL                         R4 R4 K12 ["Fire"]
       38 CALL                             R4 2 0
       39 NAMECALL                         R4 R0 K13 ["_tryRevealPendingItem"]
       41 CALL                             R4 1 0
       42 RETURN                           R0 0

PROTO_39:
        0 GETTABLEKS                       R1 R0 K0 ["_pendingRevealPath"]
        2 JUMPIF                           R1 ; [+1]
        3 RETURN                           R0 0
        4 NAMECALL                         R1 R0 K1 ["getCurrentShownScope"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["Uid"]
        9 GETTABLEKS                       R2 R0 K3 ["_pendingRevealScopeUid"]
       11 JUMPIFEQ                         R1 R2 ; [+2]
       13 RETURN                           R0 0
       14 GETTABLEKS                       R1 R0 K4 ["_itemsCache"]
       16 GETTABLEKS                       R3 R0 K3 ["_pendingRevealScopeUid"]
       18 NAMECALL                         R1 R1 K5 ["getScope"]
       20 CALL                             R1 2 1
       21 JUMPIFNOT                        R1 ; [+4]
       22 GETTABLEKS                       R2 R1 K6 ["Loading"]
       24 JUMPIFNOT                        R2 ; [+1]
       25 RETURN                           R0 0
       26 LOADNIL                          R2
       27 GETTABLEKS                       R3 R0 K7 ["_renderItems"]
       29 LOADNIL                          R4
       30 LOADNIL                          R5
       31 FORGPREP                         R3
       32 GETTABLEKS                       R8 R0 K0 ["_pendingRevealPath"]
       34 JUMPIFNOTEQ                      R7 R8 ; [+3]
       36 MOVE                             R2 R6
       37 JUMP                             ; [+2]
       38 FORGLOOP                         R3 2 ; [-7]
       40 JUMPIFNOT                        R2 ; [+20]
       41 NEWTABLE                         R5 0 1
       43 GETTABLEKS                       R6 R0 K0 ["_pendingRevealPath"]
       45 SETLIST                          R5 R6 1 [1]
       47 NAMECALL                         R3 R0 K8 ["setSelection"]
       49 CALL                             R3 2 0
       50 MOVE                             R5 R2
       51 NAMECALL                         R3 R0 K9 ["syncSelectionIndices"]
       53 CALL                             R3 2 0
       54 GETTABLEKS                       R3 R0 K10 ["_layoutController"]
       56 MOVE                             R5 R2
       57 NAMECALL                         R3 R3 K11 ["scrollToItemWhenReady"]
       59 CALL                             R3 2 0
       60 JUMP                             ; [+14]
       61 JUMPIFNOT                        R1 ; [+13]
       62 GETTABLEKS                       R3 R1 K12 ["NextPageToken"]
       64 JUMPIFEQKNIL                     R3 ; [+10]
       66 GETTABLEKS                       R3 R1 K12 ["NextPageToken"]
       68 JUMPIFEQKS                       R3 K13 [""] ; [+6]
       70 LOADN                            R5 0
       71 NAMECALL                         R3 R0 K14 ["requestNextPage"]
       73 CALL                             R3 2 0
       74 RETURN                           R0 0
       75 LOADNIL                          R3
       76 SETTABLEKS                       R3 R0 K0 ["_pendingRevealPath"]
       78 LOADNIL                          R3
       79 SETTABLEKS                       R3 R0 K3 ["_pendingRevealScopeUid"]
       81 RETURN                           R0 0

PROTO_40:
        0 GETTABLEKS                       R1 R0 K0 ["_itemsCache"]
        2 NAMECALL                         R1 R1 K1 ["clearRecent"]
        4 CALL                             R1 1 0
        5 NAMECALL                         R1 R0 K2 ["getCurrentShownScope"]
        7 CALL                             R1 1 1
        8 GETTABLEKS                       R1 R1 K3 ["Uid"]
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K4 ["RecentUploads"]
       13 GETTABLEKS                       R2 R2 K3 ["Uid"]
       15 JUMPIFNOTEQ                      R1 R2 ; [+4]
       17 NAMECALL                         R1 R0 K5 ["_createRenderItems"]
       19 CALL                             R1 1 0
       20 RETURN                           R0 0

PROTO_41:
        0 LOADK                            R1 K0 ["GetItemsFailed"]
        1 GETTABLEKS                       R2 R0 K1 ["code"]
        3 JUMPIFNOT                        R2 ; [+9]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["ErrorTypeLookup"]
        7 GETTABLEKS                       R3 R3 K3 ["GetItems"]
        9 GETTABLEKS                       R4 R0 K1 ["code"]
       11 GETTABLE                         R2 R3 R4
       12 OR                               R1 R2 R1
       13 GETUPVAL                         R2 1
       14 CALL                             R2 0 1
       15 JUMPIFNOT                        R2 ; [+18]
       16 GETUPVAL                         R2 2
       17 GETTABLEKS                       R2 R2 K4 ["showSnackbar"]
       19 DUPTABLE                         R3 K7 [{"LocalizableMessage", "Type"}]
       20 DUPTABLE                         R4 K11 [{["Key"] = "Toast", ["SubKey"]}]
       21 SETTABLEKS                       R1 R4 K10 ["SubKey"]
       23 SETTABLEKS                       R4 R3 K5 ["LocalizableMessage"]
       25 GETUPVAL                         R4 2
       26 GETTABLEKS                       R4 R4 K12 ["SnackbarType"]
       28 GETTABLEKS                       R4 R4 K13 ["Error"]
       30 SETTABLEKS                       R4 R3 K6 ["Type"]
       32 CALL                             R2 1 0
       33 RETURN                           R0 0
       34 GETUPVAL                         R2 3
       35 GETTABLEKS                       R2 R2 K14 ["_pluginController"]
       37 DUPTABLE                         R4 K11 [{["Key"] = "Toast", ["SubKey"]}]
       38 SETTABLEKS                       R1 R4 K10 ["SubKey"]
       40 NAMECALL                         R2 R2 K15 ["showToast"]
       42 CALL                             R2 2 0
       43 RETURN                           R0 0

PROTO_42:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          VAL R0
        5 RETURN                           R1 1

PROTO_43:
        0 GETTABLEKS                       R3 R0 K0 ["_itemsCache"]
        2 GETTABLEKS                       R5 R1 K1 ["Uid"]
        4 NAMECALL                         R3 R3 K2 ["addScope"]
        6 CALL                             R3 2 1
        7 LOADB                            R4 1
        8 SETTABLEKS                       R4 R3 K3 ["Loading"]
       10 LOADN                            R4 1
       11 SETTABLEKS                       R4 R3 K4 ["PendingRequestChains"]
       13 JUMPIFNOT                        R2 ; [+11]
       14 GETTABLEKS                       R5 R0 K5 ["_sorts"]
       16 LENGTH                           R4 R5
       17 JUMPIFNOTEQKN                    R4 K6 [0] ; [+7]
       19 GETUPVAL                         R4 0
       20 GETTABLEKS                       R4 R4 K7 ["get"]
       22 CALL                             R4 0 1
       23 SETTABLEKS                       R4 R0 K5 ["_sorts"]
       25 MOVE                             R6 R1
       26 NAMECALL                         R4 R0 K8 ["_getNewItemsHandler"]
       28 CALL                             R4 2 1
       29 NAMECALL                         R5 R0 K9 ["_getFetchErrorCallback"]
       31 CALL                             R5 1 1
       32 GETTABLEKS                       R6 R0 K10 ["_networking"]
       34 MOVE                             R8 R1
       35 GETTABLEKS                       R9 R3 K11 ["NextPageToken"]
       37 MOVE                             R10 R4
       38 MOVE                             R11 R5
       39 GETTABLEKS                       R12 R0 K12 ["_explorerController"]
       41 MOVE                             R14 R1
       42 NAMECALL                         R12 R12 K13 ["getScopeRoot"]
       44 CALL                             R12 2 -1
       45 NAMECALL                         R6 R6 K14 ["fetchAssetsAsync"]
       47 CALL                             R6 -1 0
       48 GETTABLEKS                       R6 R0 K15 ["OnScopeFetchProgressChanged"]
       50 LOADN                            R8 0
       51 LOADB                            R9 1
       52 GETTABLEKS                       R10 R1 K1 ["Uid"]
       54 NAMECALL                         R6 R6 K16 ["Fire"]
       56 CALL                             R6 4 0
       57 RETURN                           R0 0

PROTO_44:
        0 GETTABLEKS                       R1 R0 K0 ["_audioPreviewManager"]
        2 NAMECALL                         R1 R1 K1 ["stop"]
        4 CALL                             R1 1 0
        5 GETTABLEKS                       R1 R0 K2 ["_networking"]
        7 NAMECALL                         R1 R1 K3 ["makeFetchRequestsStale"]
        9 CALL                             R1 1 0
       10 GETTABLEKS                       R1 R0 K4 ["OnScopeFetchProgressChanged"]
       12 LOADN                            R3 0
       13 LOADB                            R4 0
       14 NAMECALL                         R5 R0 K5 ["getCurrentShownScope"]
       16 CALL                             R5 1 1
       17 GETTABLEKS                       R5 R5 K6 ["Uid"]
       19 NAMECALL                         R1 R1 K7 ["Fire"]
       21 CALL                             R1 4 0
       22 GETTABLEKS                       R1 R0 K8 ["_itemsCache"]
       24 NAMECALL                         R1 R1 K9 ["reset"]
       26 CALL                             R1 1 0
       27 NEWTABLE                         R1 0 0
       29 SETTABLEKS                       R1 R0 K10 ["_renderItems"]
       31 GETTABLEKS                       R1 R0 K11 ["OnItemsChanged"]
       33 GETTABLEKS                       R3 R0 K10 ["_renderItems"]
       35 NAMECALL                         R1 R1 K7 ["Fire"]
       37 CALL                             R1 2 0
       38 NEWTABLE                         R1 0 0
       40 SETTABLEKS                       R1 R0 K12 ["_selection"]
       42 LOADN                            R3 1
       43 NAMECALL                         R1 R0 K13 ["syncSelectionIndices"]
       45 CALL                             R1 2 0
       46 GETTABLEKS                       R1 R0 K14 ["OnItemSelectionChanged"]
       48 GETTABLEKS                       R3 R0 K12 ["_selection"]
       50 NAMECALL                         R1 R1 K7 ["Fire"]
       52 CALL                             R1 2 0
       53 NEWTABLE                         R1 0 0
       55 SETTABLEKS                       R1 R0 K15 ["_creators"]
       57 NEWTABLE                         R1 0 0
       59 SETTABLEKS                       R1 R0 K16 ["_assetTechnicalDetails"]
       61 NEWTABLE                         R1 0 0
       63 SETTABLEKS                       R1 R0 K17 ["_assetTechnicalDetailsVersions"]
       65 NEWTABLE                         R1 0 0
       67 SETTABLEKS                       R1 R0 K18 ["_assetSharing"]
       69 GETTABLEKS                       R1 R0 K19 ["_assetSharingEpoch"]
       71 ADDK                             R1 R1 K20 [1]
       72 SETTABLEKS                       R1 R0 K19 ["_assetSharingEpoch"]
       74 RETURN                           R0 0

PROTO_45:
        0 GETTABLEKS                       R1 R0 K0 ["_searchFolderCount"]
        2 RETURN                           R1 1

PROTO_46:
        0 GETTABLEKS                       R2 R0 K0 ["_showAllSearchFolders"]
        2 JUMPIFNOTEQ                      R1 R2 ; [+2]
        4 RETURN                           R0 0
        5 SETTABLEKS                       R1 R0 K0 ["_showAllSearchFolders"]
        7 NAMECALL                         R2 R0 K1 ["_getIsSearchActive"]
        9 CALL                             R2 1 1
       10 JUMPIFNOT                        R2 ; [+3]
       11 NAMECALL                         R2 R0 K2 ["_createRenderItems"]
       13 CALL                             R2 1 0
       14 RETURN                           R0 0

PROTO_47:
        0 GETTABLEKS                       R1 R0 K0 ["_showAllSearchFolders"]
        2 RETURN                           R1 1

PROTO_48:
        0 NAMECALL                         R2 R0 K0 ["_isOmnisearchEnabled"]
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+1]
        4 RETURN                           R0 0
        5 JUMPIFNOT                        R1 ; [+21]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R3 R0 K1 ["_sorts"]
        9 CALL                             R2 1 1
       10 SETTABLEKS                       R2 R0 K2 ["_savedSorts"]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R3 R0 K3 ["_filters"]
       15 CALL                             R2 1 1
       16 SETTABLEKS                       R2 R0 K4 ["_savedFilters"]
       18 NAMECALL                         R2 R0 K5 ["_clearItems"]
       20 CALL                             R2 1 0
       21 GETTABLEKS                       R2 R0 K6 ["_analyticsState"]
       23 LOADK                            R3 K7 ["search"]
       24 SETTABLEKS                       R3 R2 K8 ["Source"]
       26 RETURN                           R0 0
       27 GETTABLEKS                       R3 R0 K2 ["_savedSorts"]
       29 JUMPIFEQKNIL                     R3 ; [+4]
       31 GETTABLEKS                       R2 R0 K2 ["_savedSorts"]
       33 JUMP                             ; [+4]
       34 GETUPVAL                         R2 1
       35 GETTABLEKS                       R2 R2 K9 ["get"]
       37 CALL                             R2 0 1
       38 SETTABLEKS                       R2 R0 K1 ["_sorts"]
       40 GETTABLEKS                       R2 R0 K4 ["_savedFilters"]
       42 JUMPIFEQKNIL                     R2 ; [+6]
       44 GETTABLEKS                       R2 R0 K4 ["_savedFilters"]
       46 SETTABLEKS                       R2 R0 K3 ["_filters"]
       48 JUMP                             ; [+3]
       49 NAMECALL                         R2 R0 K10 ["clearFilters"]
       51 CALL                             R2 1 0
       52 LOADNIL                          R2
       53 SETTABLEKS                       R2 R0 K2 ["_savedSorts"]
       55 LOADNIL                          R2
       56 SETTABLEKS                       R2 R0 K4 ["_savedFilters"]
       58 GETTABLEKS                       R2 R0 K11 ["OnSortFilterChanged"]
       60 GETUPVAL                         R4 0
       61 GETTABLEKS                       R5 R0 K1 ["_sorts"]
       63 CALL                             R4 1 1
       64 GETUPVAL                         R5 0
       65 GETTABLEKS                       R6 R0 K3 ["_filters"]
       67 CALL                             R5 1 -1
       68 NAMECALL                         R2 R2 K12 ["Fire"]
       70 CALL                             R2 -1 0
       71 NAMECALL                         R2 R0 K13 ["refreshItems"]
       73 CALL                             R2 1 0
       74 LOADB                            R4 0
       75 NAMECALL                         R2 R0 K14 ["setShowAllSearchFolders"]
       77 CALL                             R2 2 0
       78 RETURN                           R0 0

PROTO_49:
        0 NAMECALL                         R2 R0 K0 ["_isOmnisearchEnabled"]
        2 CALL                             R2 1 1
        3 JUMPIF                           R2 ; [+1]
        4 RETURN                           R0 0
        5 JUMPIFNOT                        R1 ; [+10]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R3 R0 K1 ["_sorts"]
        9 CALL                             R2 1 1
       10 SETTABLEKS                       R2 R0 K2 ["_savedSorts"]
       12 NAMECALL                         R2 R0 K3 ["_clearItems"]
       14 CALL                             R2 1 0
       15 RETURN                           R0 0
       16 GETTABLEKS                       R3 R0 K2 ["_savedSorts"]
       18 JUMPIFEQKNIL                     R3 ; [+4]
       20 GETTABLEKS                       R2 R0 K2 ["_savedSorts"]
       22 JUMP                             ; [+4]
       23 GETUPVAL                         R2 1
       24 GETTABLEKS                       R2 R2 K4 ["get"]
       26 CALL                             R2 0 1
       27 SETTABLEKS                       R2 R0 K1 ["_sorts"]
       29 LOADNIL                          R2
       30 SETTABLEKS                       R2 R0 K2 ["_savedSorts"]
       32 GETTABLEKS                       R2 R0 K5 ["_analyticsState"]
       34 LOADK                            R3 K6 ["browse"]
       35 SETTABLEKS                       R3 R2 K7 ["Source"]
       37 GETTABLEKS                       R2 R0 K8 ["OnSortFilterChanged"]
       39 GETUPVAL                         R4 0
       40 GETTABLEKS                       R5 R0 K1 ["_sorts"]
       42 CALL                             R4 1 1
       43 GETUPVAL                         R5 0
       44 GETTABLEKS                       R6 R0 K9 ["_filters"]
       46 CALL                             R5 1 -1
       47 NAMECALL                         R2 R2 K10 ["Fire"]
       49 CALL                             R2 -1 0
       50 NAMECALL                         R2 R0 K11 ["refreshItems"]
       52 CALL                             R2 1 0
       53 LOADB                            R4 0
       54 NAMECALL                         R2 R0 K12 ["setShowAllSearchFolders"]
       56 CALL                             R2 2 0
       57 RETURN                           R0 0

PROTO_50:
        0 NAMECALL                         R1 R0 K0 ["_isOmnisearchEnabled"]
        2 CALL                             R1 1 1
        3 GETTABLEKS                       R2 R0 K1 ["_searchController"]
        5 NAMECALL                         R2 R2 K2 ["getActiveSearchTerm"]
        7 CALL                             R2 1 1
        8 NAMECALL                         R3 R0 K3 ["_clearItems"]
       10 CALL                             R3 1 0
       11 NEWTABLE                         R3 0 0
       13 SETTABLEKS                       R3 R0 K4 ["_sorts"]
       15 JUMPIF                           R1 ; [+3]
       16 NAMECALL                         R3 R0 K5 ["clearFilters"]
       18 CALL                             R3 1 0
       19 GETTABLEKS                       R3 R0 K6 ["OnSortFilterChanged"]
       21 GETUPVAL                         R5 0
       22 GETTABLEKS                       R6 R0 K4 ["_sorts"]
       24 CALL                             R5 1 1
       25 GETUPVAL                         R6 0
       26 GETTABLEKS                       R7 R0 K7 ["_filters"]
       28 CALL                             R6 1 -1
       29 NAMECALL                         R3 R3 K8 ["Fire"]
       31 CALL                             R3 -1 0
       32 GETTABLEKS                       R3 R0 K1 ["_searchController"]
       34 NAMECALL                         R3 R3 K9 ["getSearchOptions"]
       36 CALL                             R3 1 1
       37 GETTABLEKS                       R4 R3 K10 ["ScopeInfo"]
       39 MOVE                             R7 R4
       40 NAMECALL                         R5 R0 K11 ["_isPlacesSearch"]
       42 CALL                             R5 2 1
       43 JUMPIFNOT                        R5 ; [+58]
       44 JUMPIF                           R1 ; [+14]
       45 GETUPVAL                         R7 1
       46 GETTABLEKS                       R7 R7 K12 ["AssetInfoField"]
       48 GETTABLEKS                       R7 R7 K13 ["AssetType"]
       50 NEWTABLE                         R8 1 0
       52 GETTABLEKS                       R9 R3 K13 ["AssetType"]
       54 LOADB                            R10 1
       55 SETTABLE                         R10 R8 R9
       56 NAMECALL                         R5 R0 K14 ["_addFilter"]
       58 CALL                             R5 3 0
       59 GETTABLEKS                       R5 R0 K15 ["_itemsCache"]
       61 GETTABLEKS                       R7 R4 K16 ["Uid"]
       63 NAMECALL                         R5 R5 K17 ["addScope"]
       65 CALL                             R5 2 1
       66 LOADB                            R6 1
       67 SETTABLEKS                       R6 R5 K18 ["Loading"]
       69 LOADN                            R6 1
       70 SETTABLEKS                       R6 R5 K19 ["PendingRequestChains"]
       72 MOVE                             R8 R4
       73 NAMECALL                         R6 R0 K20 ["_getNewItemsHandler"]
       75 CALL                             R6 2 1
       76 NAMECALL                         R7 R0 K21 ["_getFetchErrorCallback"]
       78 CALL                             R7 1 1
       79 GETTABLEKS                       R8 R0 K22 ["_networking"]
       81 MOVE                             R12 R4
       82 NAMECALL                         R10 R0 K23 ["_getPlacesRequestScope"]
       84 CALL                             R10 2 1
       85 GETTABLEKS                       R11 R5 K24 ["NextPageToken"]
       87 MOVE                             R12 R6
       88 MOVE                             R13 R7
       89 NAMECALL                         R8 R8 K25 ["fetchAssetsAsync"]
       91 CALL                             R8 5 0
       92 GETTABLEKS                       R8 R0 K26 ["OnScopeFetchProgressChanged"]
       94 LOADN                            R10 0
       95 LOADB                            R11 1
       96 GETTABLEKS                       R12 R4 K16 ["Uid"]
       98 NAMECALL                         R8 R8 K8 ["Fire"]
      100 CALL                             R8 4 0
      101 RETURN                           R0 0
      102 DUPTABLE                         R5 K29 [{"SearchTerm", "AssetTypes", "ScopeInfo"}]
      103 SETTABLEKS                       R2 R5 K27 ["SearchTerm"]
      105 MOVE                             R8 R4
      106 NAMECALL                         R6 R0 K30 ["_getSearchAssetTypes"]
      108 CALL                             R6 2 1
      109 SETTABLEKS                       R6 R5 K28 ["AssetTypes"]
      111 SETTABLEKS                       R4 R5 K10 ["ScopeInfo"]
      113 GETTABLEKS                       R6 R0 K15 ["_itemsCache"]
      115 GETTABLEKS                       R8 R4 K16 ["Uid"]
      117 NAMECALL                         R6 R6 K17 ["addScope"]
      119 CALL                             R6 2 1
      120 LOADB                            R7 1
      121 SETTABLEKS                       R7 R6 K18 ["Loading"]
      123 LOADN                            R7 2
      124 SETTABLEKS                       R7 R6 K19 ["PendingRequestChains"]
      126 MOVE                             R9 R4
      127 NAMECALL                         R7 R0 K20 ["_getNewItemsHandler"]
      129 CALL                             R7 2 1
      130 GETTABLEKS                       R8 R0 K22 ["_networking"]
      132 MOVE                             R10 R5
      133 GETTABLEKS                       R11 R6 K24 ["NextPageToken"]
      135 MOVE                             R12 R7
      136 GETTABLEKS                       R13 R0 K31 ["_fetchAssetsErrorCallback"]
      138 NAMECALL                         R8 R8 K32 ["searchAssetsAsync"]
      140 CALL                             R8 5 0
      141 DUPTABLE                         R8 K35 [{["SearchTerm"], ["IncludeFolders"] = True, ["ScopeInfo"]}]
      142 SETTABLEKS                       R2 R8 K27 ["SearchTerm"]
      144 SETTABLEKS                       R4 R8 K10 ["ScopeInfo"]
      146 MOVE                             R5 R8
      147 GETTABLEKS                       R8 R0 K22 ["_networking"]
      149 MOVE                             R10 R5
      150 GETTABLEKS                       R11 R6 K24 ["NextPageToken"]
      152 MOVE                             R12 R7
      153 GETTABLEKS                       R13 R0 K31 ["_fetchAssetsErrorCallback"]
      155 NAMECALL                         R8 R8 K32 ["searchAssetsAsync"]
      157 CALL                             R8 5 0
      158 GETTABLEKS                       R8 R0 K26 ["OnScopeFetchProgressChanged"]
      160 LOADN                            R10 0
      161 LOADB                            R11 1
      162 GETTABLEKS                       R12 R4 K16 ["Uid"]
      164 NAMECALL                         R8 R8 K8 ["Fire"]
      166 CALL                             R8 4 0
      167 RETURN                           R0 0

PROTO_51:
        0 GETTABLEKS                       R2 R0 K0 ["_sorts"]
        2 LENGTH                           R1 R2
        3 JUMPIFNOTEQKN                    R1 K1 [0] ; [+7]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K2 ["get"]
        8 CALL                             R1 0 1
        9 SETTABLEKS                       R1 R0 K0 ["_sorts"]
       11 NAMECALL                         R1 R0 K3 ["_clearItems"]
       13 CALL                             R1 1 0
       14 GETTABLEKS                       R1 R0 K4 ["_pluginController"]
       16 NAMECALL                         R1 R1 K5 ["getCurrentScope"]
       18 CALL                             R1 1 1
       19 GETTABLEKS                       R2 R1 K6 ["Type"]
       21 GETUPVAL                         R3 1
       22 GETTABLEKS                       R3 R3 K7 ["ScopeType"]
       24 GETTABLEKS                       R3 R3 K8 ["RecentUploads"]
       26 JUMPIFNOTEQ                      R2 R3 ; [+23]
       28 GETTABLEKS                       R2 R0 K9 ["_itemsCache"]
       30 GETTABLEKS                       R4 R1 K10 ["Uid"]
       32 NAMECALL                         R2 R2 K11 ["getScope"]
       34 CALL                             R2 2 1
       35 GETTABLEKS                       R3 R0 K12 ["OnScopeFetchProgressChanged"]
       37 GETTABLEKS                       R5 R2 K13 ["FetchProgress"]
       39 GETTABLEKS                       R6 R2 K14 ["Loading"]
       41 GETTABLEKS                       R7 R1 K10 ["Uid"]
       43 NAMECALL                         R3 R3 K15 ["Fire"]
       45 CALL                             R3 4 0
       46 NAMECALL                         R3 R0 K16 ["_createRenderItems"]
       48 CALL                             R3 1 0
       49 RETURN                           R0 0
       50 GETUPVAL                         R2 2
       51 GETTABLEKS                       R2 R2 K17 ["eventStart"]
       53 GETUPVAL                         R3 3
       54 GETTABLEKS                       R3 R3 K18 ["BenchmarkingEvent"]
       56 GETTABLEKS                       R3 R3 K19 ["LoadNewScope"]
       58 DUPTABLE                         R4 K22 [{["isBackgroundFetch"] = False}]
       59 GETTABLEKS                       R5 R1 K10 ["Uid"]
       61 CALL                             R2 3 0
       62 MOVE                             R4 R1
       63 LOADB                            R5 0
       64 NAMECALL                         R2 R0 K23 ["_startNewScopeFetch"]
       66 CALL                             R2 3 0
       67 RETURN                           R0 0

PROTO_52:
        0 NAMECALL                         R1 R0 K0 ["refreshItems"]
        2 CALL                             R1 1 0
        3 GETTABLEKS                       R1 R0 K1 ["_pluginController"]
        5 NAMECALL                         R1 R1 K2 ["refreshUniverseInfo"]
        7 CALL                             R1 1 0
        8 GETTABLEKS                       R1 R0 K3 ["_explorerController"]
       10 NAMECALL                         R1 R1 K4 ["refreshScopes"]
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_53:
        0 GETTABLEKS                       R3 R0 K0 ["_itemsCache"]
        2 MOVE                             R5 R1
        3 MOVE                             R6 R2
        4 NAMECALL                         R3 R3 K1 ["removeItem"]
        6 CALL                             R3 3 0
        7 NAMECALL                         R3 R0 K2 ["getCurrentShownScope"]
        9 CALL                             R3 1 1
       10 GETTABLEKS                       R3 R3 K3 ["Uid"]
       12 JUMPIFNOTEQ                      R2 R3 ; [+27]
       14 NAMECALL                         R3 R0 K2 ["getCurrentShownScope"]
       16 CALL                             R3 1 1
       17 GETTABLEKS                       R3 R3 K3 ["Uid"]
       19 JUMPIFNOTEQ                      R3 R2 ; [+20]
       21 NAMECALL                         R3 R0 K4 ["_getIsSearchActive"]
       23 CALL                             R3 1 1
       24 JUMPIFNOT                        R3 ; [+4]
       25 NAMECALL                         R4 R0 K5 ["_createRenderItems"]
       27 CALL                             R4 1 0
       28 RETURN                           R0 0
       29 NEWTABLE                         R6 0 0
       31 NEWTABLE                         R7 0 1
       33 MOVE                             R8 R1
       34 SETLIST                          R7 R8 1 [1]
       36 MOVE                             R8 R2
       37 NAMECALL                         R4 R0 K6 ["_updateRenderItems"]
       39 CALL                             R4 4 0
       40 RETURN                           R0 0

PROTO_54:
        0 GETTABLEKS                       R4 R0 K0 ["_itemsCache"]
        2 MOVE                             R6 R1
        3 MOVE                             R7 R2
        4 GETUPVAL                         R8 0
        5 GETTABLEKS                       R8 R8 K1 ["AssetInfoField"]
        7 GETTABLEKS                       R8 R8 K2 ["DisplayName"]
        9 MOVE                             R9 R3
       10 NAMECALL                         R4 R4 K3 ["updateItemField"]
       12 CALL                             R4 5 0
       13 NAMECALL                         R4 R0 K4 ["getCurrentShownScope"]
       15 CALL                             R4 1 1
       16 GETTABLEKS                       R4 R4 K5 ["Uid"]
       18 JUMPIFNOTEQ                      R1 R4 ; [+4]
       20 NAMECALL                         R4 R0 K6 ["_createRenderItems"]
       22 CALL                             R4 1 0
       23 RETURN                           R0 0

PROTO_55:
        0 GETTABLEKS                       R2 R0 K0 ["_selection"]
        2 GETTABLEKS                       R3 R0 K1 ["_lastItemPathClicked"]
        4 GETTABLE                         R1 R2 R3
        5 JUMPIF                           R1 ; [+7]
        6 NEWTABLE                         R1 0 1
        8 GETTABLEKS                       R2 R0 K1 ["_lastItemPathClicked"]
       10 SETLIST                          R1 R2 1 [1]
       12 RETURN                           R1 1
       13 GETUPVAL                         R1 0
       14 GETTABLEKS                       R1 R1 K2 ["keys"]
       16 GETTABLEKS                       R2 R0 K0 ["_selection"]
       18 CALL                             R1 1 -1
       19 RETURN                           R1 -1

PROTO_56:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+6]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["_searchController"]
        5 NAMECALL                         R1 R1 K1 ["endSearchSession"]
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K2 ["_pluginController"]
       11 MOVE                             R3 R0
       12 NAMECALL                         R1 R1 K3 ["setCurrentScope"]
       14 CALL                             R1 2 0
       15 RETURN                           R0 0

PROTO_57:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIF                           R2 ; [+5]
        3 MOVE                             R4 R1
        4 NAMECALL                         R2 R0 K0 ["DEPRECATED_goToFolder"]
        6 CALL                             R2 2 -1
        7 RETURN                           R2 -1
        8 GETTABLEKS                       R2 R0 K1 ["_explorerController"]
       10 GETUPVAL                         R4 1
       11 MOVE                             R5 R1
       12 CALL                             R4 1 -1
       13 NAMECALL                         R2 R2 K2 ["getScopeWithUid"]
       15 CALL                             R2 -1 1
       16 NAMECALL                         R3 R0 K3 ["_getIsSearchActive"]
       18 CALL                             R3 1 1
       19 NEWCLOSURE                       R4 P0
       20 CAPTURE                          VAL R3
       21 CAPTURE                          VAL R0
       22 JUMPIFNOT                        R2 ; [+16]
       23 GETTABLEKS                       R5 R2 K4 ["Parent"]
       25 JUMPIFNOT                        R5 ; [+13]
       26 JUMPIFNOT                        R3 ; [+5]
       27 GETTABLEKS                       R5 R0 K5 ["_searchController"]
       29 NAMECALL                         R5 R5 K6 ["endSearchSession"]
       31 CALL                             R5 1 0
       32 GETTABLEKS                       R5 R0 K7 ["_pluginController"]
       34 MOVE                             R7 R2
       35 NAMECALL                         R5 R5 K8 ["setCurrentScope"]
       37 CALL                             R5 2 0
       38 RETURN                           R0 0
       39 GETUPVAL                         R5 2
       40 LOADK                            R6 K9 ["Folder %* from browser is not in the sidebar, placing it."]
       41 MOVE                             R8 R1
       42 NAMECALL                         R6 R6 K10 ["format"]
       44 CALL                             R6 2 1
       45 CALL                             R5 1 0
       46 NAMECALL                         R5 R0 K11 ["getCurrentShownScope"]
       48 CALL                             R5 1 1
       49 GETTABLEKS                       R5 R5 K12 ["Uid"]
       51 GETTABLEKS                       R6 R0 K13 ["_itemsCache"]
       53 MOVE                             R8 R5
       54 MOVE                             R9 R1
       55 NAMECALL                         R6 R6 K14 ["getItem"]
       57 CALL                             R6 3 1
       58 JUMPIF                           R6 ; [+14]
       59 JUMPIFNOT                        R2 ; [+12]
       60 JUMPIFNOT                        R3 ; [+5]
       61 GETTABLEKS                       R7 R0 K5 ["_searchController"]
       63 NAMECALL                         R7 R7 K6 ["endSearchSession"]
       65 CALL                             R7 1 0
       66 GETTABLEKS                       R7 R0 K7 ["_pluginController"]
       68 MOVE                             R9 R2
       69 NAMECALL                         R7 R7 K8 ["setCurrentScope"]
       71 CALL                             R7 2 0
       72 RETURN                           R0 0
       73 JUMPIF                           R3 ; [+22]
       74 GETTABLEKS                       R7 R0 K1 ["_explorerController"]
       76 GETUPVAL                         R9 3
       77 MOVE                             R10 R6
       78 MOVE                             R11 R5
       79 CALL                             R9 2 -1
       80 NAMECALL                         R7 R7 K15 ["placeScope"]
       82 CALL                             R7 -1 1
       83 JUMPIFNOT                        R3 ; [+5]
       84 GETTABLEKS                       R8 R0 K5 ["_searchController"]
       86 NAMECALL                         R8 R8 K6 ["endSearchSession"]
       88 CALL                             R8 1 0
       89 GETTABLEKS                       R8 R0 K7 ["_pluginController"]
       91 MOVE                             R10 R7
       92 NAMECALL                         R8 R8 K8 ["setCurrentScope"]
       94 CALL                             R8 2 0
       95 RETURN                           R0 0
       96 MOVE                             R7 R2
       97 JUMPIF                           R7 ; [+4]
       98 GETUPVAL                         R7 3
       99 MOVE                             R8 R6
      100 LOADNIL                          R9
      101 CALL                             R7 2 1
      102 JUMPIFNOT                        R3 ; [+5]
      103 GETTABLEKS                       R8 R0 K5 ["_searchController"]
      105 NAMECALL                         R8 R8 K6 ["endSearchSession"]
      107 CALL                             R8 1 0
      108 GETTABLEKS                       R8 R0 K7 ["_pluginController"]
      110 MOVE                             R10 R7
      111 NAMECALL                         R8 R8 K8 ["setCurrentScope"]
      113 CALL                             R8 2 0
      114 MOVE                             R10 R6
      115 GETTABLEKS                       R11 R0 K1 ["_explorerController"]
      117 MOVE                             R13 R7
      118 NAMECALL                         R11 R11 K16 ["getScopeRoot"]
      120 CALL                             R11 2 1
      121 LOADNIL                          R12
      122 NAMECALL                         R8 R0 K17 ["_placeFolderInSidebar"]
      124 CALL                             R8 4 0
      125 RETURN                           R0 0

PROTO_58:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 1
        3 GETTABLEKS                       R3 R0 K0 ["_explorerController"]
        5 MOVE                             R5 R2
        6 NAMECALL                         R3 R3 K1 ["getScopeWithUid"]
        8 CALL                             R3 2 1
        9 NAMECALL                         R4 R0 K2 ["_getIsSearchActive"]
       11 CALL                             R4 1 1
       12 JUMPIF                           R3 ; [+24]
       13 GETUPVAL                         R5 1
       14 LOADK                            R6 K3 ["Could not find folder scope for asset %* from browser, adding."]
       15 MOVE                             R8 R1
       16 NAMECALL                         R6 R6 K4 ["format"]
       18 CALL                             R6 2 1
       19 CALL                             R5 1 0
       20 NAMECALL                         R5 R0 K5 ["getCurrentShownScope"]
       22 CALL                             R5 1 1
       23 GETTABLEKS                       R5 R5 K6 ["Uid"]
       25 GETTABLEKS                       R6 R0 K7 ["_itemsCache"]
       27 MOVE                             R8 R5
       28 MOVE                             R9 R1
       29 NAMECALL                         R6 R6 K8 ["getItem"]
       31 CALL                             R6 3 1
       32 GETUPVAL                         R7 2
       33 MOVE                             R8 R6
       34 MOVE                             R9 R5
       35 CALL                             R7 2 1
       36 MOVE                             R3 R7
       37 JUMPIFNOT                        R4 ; [+5]
       38 GETTABLEKS                       R5 R0 K9 ["_searchController"]
       40 NAMECALL                         R5 R5 K10 ["endSearchSession"]
       42 CALL                             R5 1 0
       43 GETTABLEKS                       R5 R0 K11 ["_pluginController"]
       45 MOVE                             R7 R3
       46 NAMECALL                         R5 R5 K12 ["setCurrentScope"]
       48 CALL                             R5 2 0
       49 RETURN                           R0 0

PROTO_59:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_destroyed"]
        3 JUMPIF                           R0 ; [+12]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K1 ["_explorerController"]
        7 GETUPVAL                         R3 1
        8 NAMECALL                         R1 R1 K2 ["getScopeWithUid"]
       10 CALL                             R1 2 1
       11 GETUPVAL                         R2 2
       12 JUMPIFNOTEQ                      R1 R2 ; [+2]
       14 LOADB                            R0 0 +1
       15 LOADB                            R0 1
       16 RETURN                           R0 1

PROTO_60:
        0 MOVE                             R1 R0
        1 GETUPVAL                         R5 0
        2 LENGTH                           R4 R5
        3 LOADN                            R2 1
        4 LOADN                            R3 -1
        5 FORNPREP                         R2
        6 GETUPVAL                         R5 1
        7 GETUPVAL                         R7 0
        8 GETTABLE                         R6 R7 R4
        9 MOVE                             R7 R1
       10 CALL                             R5 2 1
       11 GETUPVAL                         R6 2
       12 GETTABLEKS                       R6 R6 K0 ["_explorerController"]
       14 MOVE                             R8 R5
       15 NAMECALL                         R6 R6 K1 ["placeScope"]
       17 CALL                             R6 2 0
       18 GETTABLEKS                       R1 R5 K2 ["Uid"]
       20 FORNLOOP                         R2
       21 GETUPVAL                         R2 2
       22 GETTABLEKS                       R2 R2 K3 ["_pluginController"]
       24 NAMECALL                         R2 R2 K4 ["getCurrentScope"]
       26 CALL                             R2 1 1
       27 GETTABLEKS                       R2 R2 K2 ["Uid"]
       29 LOADB                            R3 1
       30 JUMPIFEQ                         R2 R1 ; [+9]
       32 GETUPVAL                         R3 2
       33 GETTABLEKS                       R3 R3 K0 ["_explorerController"]
       35 MOVE                             R5 R1
       36 MOVE                             R6 R2
       37 NAMECALL                         R3 R3 K5 ["isAncestor"]
       39 CALL                             R3 3 1
       40 GETUPVAL                         R4 2
       41 GETTABLEKS                       R4 R4 K0 ["_explorerController"]
       43 MOVE                             R6 R0
       44 NAMECALL                         R4 R4 K6 ["getScopeWithUid"]
       46 CALL                             R4 2 1
       47 LOADB                            R5 0
       48 JUMPIFEQKNIL                     R4 ; [+16]
       50 LOADB                            R5 0
       51 GETTABLEKS                       R6 R4 K7 ["Parent"]
       53 JUMPIFEQKNIL                     R6 ; [+11]
       55 GETUPVAL                         R7 2
       56 GETTABLEKS                       R7 R7 K0 ["_explorerController"]
       58 NAMECALL                         R7 R7 K8 ["getExpansion"]
       60 CALL                             R7 1 1
       61 GETTABLEKS                       R8 R4 K7 ["Parent"]
       63 GETTABLE                         R6 R7 R8
       64 NOT                              R5 R6
       65 GETUPVAL                         R7 2
       66 GETTABLEKS                       R7 R7 K0 ["_explorerController"]
       68 MOVE                             R9 R0
       69 NAMECALL                         R7 R7 K9 ["hasCompleteChildren"]
       71 CALL                             R7 2 1
       72 NOT                              R6 R7
       73 JUMPIFNOT                        R6 ; [+2]
       74 AND                              R7 R3 R5
       75 NOT                              R6 R7
       76 JUMPIFNOT                        R3 ; [+8]
       77 GETUPVAL                         R7 2
       78 GETTABLEKS                       R7 R7 K0 ["_explorerController"]
       80 MOVE                             R9 R2
       81 LOADB                            R10 1
       82 NAMECALL                         R7 R7 K10 ["revealScope"]
       84 CALL                             R7 3 0
       85 JUMPIFNOT                        R6 ; [+12]
       86 GETUPVAL                         R7 2
       87 GETTABLEKS                       R7 R7 K0 ["_explorerController"]
       89 NEWTABLE                         R9 0 1
       91 MOVE                             R10 R0
       92 SETLIST                          R9 R10 1 [1]
       94 LOADB                            R10 1
       95 NAMECALL                         R7 R7 K11 ["fetchFolders"]
       97 CALL                             R7 3 0
       98 RETURN                           R0 0

PROTO_61:
        0 JUMPIFNOTEQKN                    R0 K0 [0] ; [+7]
        2 GETUPVAL                         R1 0
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Uid"]
        6 CALL                             R1 1 0
        7 RETURN                           R0 0
        8 GETUPVAL                         R1 2
        9 GETTABLEKS                       R1 R1 K2 ["_explorerController"]
       11 GETUPVAL                         R3 3
       12 GETUPVAL                         R4 4
       13 GETTABLEKS                       R4 R4 K3 ["ScopeType"]
       15 GETTABLEKS                       R4 R4 K4 ["Folder"]
       17 MOVE                             R5 R0
       18 CALL                             R3 2 -1
       19 NAMECALL                         R1 R1 K5 ["getScopeWithUid"]
       21 CALL                             R1 -1 1
       22 JUMPIFNOT                        R1 ; [+8]
       23 GETTABLEKS                       R2 R1 K6 ["Parent"]
       25 JUMPIFNOT                        R2 ; [+5]
       26 GETUPVAL                         R2 0
       27 GETTABLEKS                       R3 R1 K1 ["Uid"]
       29 CALL                             R2 1 0
       30 RETURN                           R0 0
       31 GETUPVAL                         R3 5
       32 LENGTH                           R2 R3
       33 GETUPVAL                         R3 6
       34 GETTABLEKS                       R3 R3 K7 ["FolderDepthMax"]
       36 JUMPIFNOTLE                      R2 R3 ; [+10]
       38 GETUPVAL                         R2 7
       39 LOADK                            R3 K8 ["%*%*"]
       40 GETUPVAL                         R5 8
       41 MOVE                             R6 R0
       42 NAMECALL                         R3 R3 K9 ["format"]
       44 CALL                             R3 3 1
       45 LOADB                            R4 1
       46 CALL                             R2 2 0
       47 RETURN                           R0 0

PROTO_62:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_destroyed"]
        3 JUMPIF                           R1 ; [+12]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K1 ["_explorerController"]
        7 GETUPVAL                         R4 1
        8 NAMECALL                         R2 R2 K2 ["getScopeWithUid"]
       10 CALL                             R2 2 1
       11 GETUPVAL                         R3 2
       12 JUMPIFNOTEQ                      R2 R3 ; [+2]
       14 LOADB                            R1 0 +1
       15 LOADB                            R1 1
       16 JUMPIF                           R1 ; [+4]
       17 JUMPIFNOT                        R0 ; [+3]
       18 GETTABLEKS                       R1 R0 K3 ["folderItem"]
       20 JUMPIF                           R1 ; [+1]
       21 RETURN                           R0 0
       22 GETUPVAL                         R1 3
       23 JUMPIFNOT                        R1 ; [+11]
       24 GETUPVAL                         R2 4
       25 GETUPVAL                         R3 5
       26 GETTABLEKS                       R4 R0 K3 ["folderItem"]
       28 GETUPVAL                         R5 6
       29 GETUPVAL                         R6 7
       30 CALL                             R3 3 -1
       31 FASTCALL                         TABLE_INSERT ; [+2]
       32 GETIMPORT                        R1 K6 [table.insert]
       34 CALL                             R1 -1 0
       35 GETUPVAL                         R1 8
       36 GETTABLEKS                       R3 R0 K3 ["folderItem"]
       38 GETTABLEKS                       R3 R3 K8 ["folder"]
       40 GETTABLEKS                       R3 R3 K9 ["parentFolderId"]
       42 ORK                              R2 R3 K7 [0]
       43 CALL                             R1 1 0
       44 RETURN                           R0 0

PROTO_63:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Could not place folder %* in the sidebar: %*"]
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["Path"]
        5 GETUPVAL                         R5 2
        6 GETTABLEKS                       R5 R5 K2 ["pretty"]
        8 MOVE                             R6 R0
        9 CALL                             R5 1 1
       10 NAMECALL                         R2 R2 K3 ["format"]
       12 CALL                             R2 3 1
       13 LOADK                            R3 K4 ["WARN"]
       14 CALL                             R1 2 0
       15 RETURN                           R0 0

PROTO_64:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["_networking"]
        3 MOVE                             R4 R0
        4 NAMECALL                         R2 R2 K1 ["getFolderMetadataAsync"]
        6 CALL                             R2 2 1
        7 NEWCLOSURE                       R4 P0
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          VAL R1
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          UPVAL U4
       14 CAPTURE                          UPVAL U5
       15 CAPTURE                          VAL R0
       16 CAPTURE                          UPVAL U6
       17 NAMECALL                         R2 R2 K2 ["andThen"]
       19 CALL                             R2 2 1
       20 NEWCLOSURE                       R4 P1
       21 CAPTURE                          UPVAL U7
       22 CAPTURE                          UPVAL U8
       23 CAPTURE                          UPVAL U9
       24 NAMECALL                         R2 R2 K3 ["catch"]
       26 CALL                             R2 2 0
       27 RETURN                           R0 0

PROTO_65:
        0 GETUPVAL                         R4 0
        1 GETUPVAL                         R5 1
        2 GETTABLEKS                       R5 R5 K0 ["ScopeType"]
        4 GETTABLEKS                       R5 R5 K1 ["Folder"]
        6 GETTABLEKS                       R6 R1 K2 ["AssetId"]
        8 CALL                             R4 2 1
        9 GETTABLEKS                       R5 R0 K3 ["_explorerController"]
       11 MOVE                             R7 R4
       12 NAMECALL                         R5 R5 K4 ["getScopeWithUid"]
       14 CALL                             R5 2 1
       15 GETIMPORT                        R6 K7 [string.match]
       17 GETTABLEKS                       R7 R1 K8 ["Path"]
       19 LOADK                            R8 K9 ["^(.*/folder%-)%d+$"]
       20 CALL                             R6 2 1
       21 JUMPIFNOT                        R2 ; [+2]
       22 JUMPIFNOT                        R5 ; [+1]
       23 JUMPIF                           R6 ; [+1]
       24 RETURN                           R0 0
       25 NEWCLOSURE                       R7 P0
       26 CAPTURE                          VAL R0
       27 CAPTURE                          VAL R4
       28 CAPTURE                          VAL R5
       29 NEWTABLE                         R8 0 1
       31 MOVE                             R9 R1
       32 SETLIST                          R8 R9 1 [1]
       34 NEWCLOSURE                       R9 P1
       35 CAPTURE                          VAL R8
       36 CAPTURE                          UPVAL U2
       37 CAPTURE                          VAL R0
       38 LOADNIL                          R10
       39 NEWCLOSURE                       R11 P2
       40 CAPTURE                          VAL R9
       41 CAPTURE                          VAL R2
       42 CAPTURE                          VAL R0
       43 CAPTURE                          UPVAL U0
       44 CAPTURE                          UPVAL U1
       45 CAPTURE                          VAL R8
       46 CAPTURE                          UPVAL U3
       47 CAPTURE                          REF R10
       48 CAPTURE                          VAL R6
       49 NEWCLOSURE                       R10 P3
       50 CAPTURE                          VAL R0
       51 CAPTURE                          VAL R4
       52 CAPTURE                          VAL R5
       53 CAPTURE                          VAL R8
       54 CAPTURE                          UPVAL U4
       55 CAPTURE                          VAL R2
       56 CAPTURE                          VAL R11
       57 CAPTURE                          UPVAL U5
       58 CAPTURE                          VAL R1
       59 CAPTURE                          UPVAL U6
       60 JUMPIFEQKNIL                     R3 ; [+5]
       62 MOVE                             R12 R11
       63 MOVE                             R13 R3
       64 CALL                             R12 1 0
       65 JUMP                             ; [+5]
       66 MOVE                             R12 R10
       67 GETTABLEKS                       R13 R1 K8 ["Path"]
       69 LOADB                            R14 0
       70 CALL                             R12 2 0
       71 CLOSEUPVALS                      R10
       72 RETURN                           R0 0

PROTO_66:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+16]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["showSnackbar"]
        6 DUPTABLE                         R2 K3 [{"LocalizableMessage", "Type"}]
        7 DUPTABLE                         R3 K8 [{["Key"] = "Toast", ["SubKey"] = "ShowInFolderFailed"}]
        8 SETTABLEKS                       R3 R2 K1 ["LocalizableMessage"]
       10 GETUPVAL                         R3 1
       11 GETTABLEKS                       R3 R3 K9 ["SnackbarType"]
       13 GETTABLEKS                       R3 R3 K10 ["Error"]
       15 SETTABLEKS                       R3 R2 K2 ["Type"]
       17 CALL                             R1 1 0
       18 RETURN                           R0 0
       19 GETTABLEKS                       R1 R0 K11 ["_pluginController"]
       21 DUPTABLE                         R3 K8 [{["Key"] = "Toast", ["SubKey"] = "ShowInFolderFailed"}]
       22 NAMECALL                         R1 R1 K12 ["showToast"]
       24 CALL                             R1 2 0
       25 RETURN                           R0 0

PROTO_67:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["_destroyed"]
        3 JUMPIF                           R2 ; [+5]
        4 GETUPVAL                         R2 1
        5 JUMPIFNOT                        R2 ; [+4]
        6 GETUPVAL                         R2 1
        7 CALL                             R2 0 1
        8 JUMPIF                           R2 ; [+1]
        9 RETURN                           R0 0
       10 GETTABLEKS                       R2 R1 K1 ["results"]
       12 JUMPIFNOT                        R2 ; [+3]
       13 GETTABLEKS                       R3 R1 K1 ["results"]
       15 GETTABLEN                        R2 R3 1
       16 JUMPIFNOT                        R2 ; [+4]
       17 GETTABLEKS                       R3 R2 K2 ["error"]
       19 JUMPIFEQKNIL                     R3 ; [+14]
       21 GETUPVAL                         R3 2
       22 LOADK                            R4 K3 ["Could not resolve parent folder for item %*"]
       23 GETUPVAL                         R6 3
       24 NAMECALL                         R4 R4 K4 ["format"]
       26 CALL                             R4 2 1
       27 LOADK                            R5 K5 ["WARN"]
       28 CALL                             R3 2 0
       29 GETUPVAL                         R3 0
       30 NAMECALL                         R3 R3 K6 ["_showShowInFolderFailedToast"]
       32 CALL                             R3 1 0
       33 RETURN                           R0 0
       34 GETTABLEKS                       R3 R2 K7 ["item"]
       36 JUMPIFNOT                        R3 ; [+10]
       37 GETTABLEKS                       R5 R3 K8 ["folderItem"]
       39 JUMPIFNOT                        R5 ; [+7]
       40 GETTABLEKS                       R4 R3 K8 ["folderItem"]
       42 GETTABLEKS                       R4 R4 K9 ["folder"]
       44 GETTABLEKS                       R4 R4 K10 ["folderId"]
       46 JUMP                             ; [+1]
       47 LOADN                            R4 0
       48 JUMPIFNOT                        R3 ; [+2]
       49 JUMPIFNOTEQKN                    R4 K11 [0] ; [+8]
       51 GETUPVAL                         R5 0
       52 GETUPVAL                         R7 4
       53 GETUPVAL                         R8 3
       54 NAMECALL                         R5 R5 K12 ["_revealItemInScope"]
       56 CALL                             R5 3 0
       57 RETURN                           R0 0
       58 GETUPVAL                         R5 5
       59 GETUPVAL                         R6 6
       60 GETTABLEKS                       R6 R6 K13 ["ScopeType"]
       62 GETTABLEKS                       R6 R6 K14 ["Folder"]
       64 MOVE                             R7 R4
       65 CALL                             R5 2 1
       66 GETUPVAL                         R6 0
       67 GETTABLEKS                       R6 R6 K15 ["_explorerController"]
       69 MOVE                             R8 R5
       70 NAMECALL                         R6 R6 K16 ["getScopeWithUid"]
       72 CALL                             R6 2 1
       73 JUMPIFNOT                        R6 ; [+13]
       74 GETTABLEKS                       R7 R6 K17 ["Parent"]
       76 JUMPIF                           R7 ; [+3]
       77 GETUPVAL                         R7 7
       78 CALL                             R7 0 1
       79 JUMPIF                           R7 ; [+7]
       80 GETUPVAL                         R7 0
       81 MOVE                             R9 R6
       82 GETUPVAL                         R10 3
       83 NAMECALL                         R7 R7 K12 ["_revealItemInScope"]
       85 CALL                             R7 3 0
       86 RETURN                           R0 0
       87 GETTABLEKS                       R7 R3 K18 ["path"]
       89 GETUPVAL                         R8 8
       90 GETTABLEKS                       R9 R3 K8 ["folderItem"]
       92 GETUPVAL                         R10 4
       93 MOVE                             R11 R7
       94 CALL                             R8 3 1
       95 GETUPVAL                         R9 7
       96 CALL                             R9 0 1
       97 JUMPIFNOT                        R9 ; [+25]
       98 GETUPVAL                         R9 0
       99 MOVE                             R11 R6
      100 JUMPIF                           R11 ; [+4]
      101 GETUPVAL                         R11 9
      102 MOVE                             R12 R8
      103 LOADNIL                          R13
      104 CALL                             R11 2 1
      105 GETUPVAL                         R12 3
      106 NAMECALL                         R9 R9 K12 ["_revealItemInScope"]
      108 CALL                             R9 3 0
      109 GETUPVAL                         R9 0
      110 MOVE                             R11 R8
      111 GETUPVAL                         R12 4
      112 GETTABLEKS                       R14 R3 K8 ["folderItem"]
      114 GETTABLEKS                       R14 R14 K9 ["folder"]
      116 GETTABLEKS                       R14 R14 K19 ["parentFolderId"]
      118 ORK                              R13 R14 K11 [0]
      119 NAMECALL                         R9 R9 K20 ["_placeFolderInSidebar"]
      121 CALL                             R9 4 0
      122 RETURN                           R0 0
      123 GETUPVAL                         R9 10
      124 MOVE                             R10 R7
      125 CALL                             R9 1 1
      126 JUMPIF                           R9 ; [+3]
      127 GETUPVAL                         R9 4
      128 GETTABLEKS                       R9 R9 K21 ["Uid"]
      130 GETUPVAL                         R10 0
      131 GETUPVAL                         R12 9
      132 MOVE                             R13 R8
      133 MOVE                             R14 R9
      134 CALL                             R12 2 1
      135 GETUPVAL                         R13 3
      136 NAMECALL                         R10 R10 K12 ["_revealItemInScope"]
      138 CALL                             R10 3 0
      139 RETURN                           R0 0

PROTO_68:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_destroyed"]
        3 JUMPIF                           R1 ; [+5]
        4 GETUPVAL                         R1 1
        5 JUMPIFNOT                        R1 ; [+4]
        6 GETUPVAL                         R1 1
        7 CALL                             R1 0 1
        8 JUMPIF                           R1 ; [+1]
        9 RETURN                           R0 0
       10 GETUPVAL                         R1 2
       11 LOADK                            R2 K1 ["Failed to get parent folder for item %*: %*"]
       12 GETUPVAL                         R4 3
       13 GETUPVAL                         R5 4
       14 GETTABLEKS                       R5 R5 K2 ["pretty"]
       16 MOVE                             R6 R0
       17 CALL                             R5 1 1
       18 NAMECALL                         R2 R2 K3 ["format"]
       20 CALL                             R2 3 1
       21 LOADK                            R3 K4 ["WARN"]
       22 CALL                             R1 2 0
       23 GETUPVAL                         R1 0
       24 NAMECALL                         R1 R1 K5 ["_showShowInFolderFailedToast"]
       26 CALL                             R1 1 0
       27 RETURN                           R0 0

PROTO_69:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R1
        2 CALL                             R3 1 1
        3 MOVE                             R4 R3
        4 JUMPIFNOT                        R4 ; [+6]
        5 GETTABLEKS                       R4 R0 K0 ["_explorerController"]
        7 MOVE                             R6 R3
        8 NAMECALL                         R4 R4 K1 ["getScopeWithUid"]
       10 CALL                             R4 2 1
       11 JUMPIF                           R4 ; [+12]
       12 GETUPVAL                         R5 1
       13 LOADK                            R6 K2 ["Cannot show item %* in folder, could not resolve its account"]
       14 MOVE                             R8 R1
       15 NAMECALL                         R6 R6 K3 ["format"]
       17 CALL                             R6 2 1
       18 LOADK                            R7 K4 ["WARN"]
       19 CALL                             R5 2 0
       20 NAMECALL                         R5 R0 K5 ["_showShowInFolderFailedToast"]
       22 CALL                             R5 1 0
       23 RETURN                           R0 0
       24 GETUPVAL                         R6 2
       25 CALL                             R6 0 1
       26 JUMPIFNOT                        R6 ; [+13]
       27 GETUPVAL                         R5 3
       28 GETTABLEKS                       R5 R5 K6 ["Networking"]
       30 GETTABLEKS                       R5 R5 K7 ["getItemParentsAsync"]
       32 MOVE                             R6 R4
       33 NEWTABLE                         R7 0 1
       35 MOVE                             R8 R1
       36 SETLIST                          R7 R8 1 [1]
       38 CALL                             R5 2 1
       39 JUMP                             ; [+11]
       40 GETTABLEKS                       R5 R0 K8 ["_networking"]
       42 MOVE                             R7 R4
       43 NEWTABLE                         R8 0 1
       45 MOVE                             R9 R1
       46 SETLIST                          R8 R9 1 [1]
       48 NAMECALL                         R5 R5 K7 ["getItemParentsAsync"]
       50 CALL                             R5 3 1
       51 NEWCLOSURE                       R8 P0
       52 CAPTURE                          VAL R0
       53 CAPTURE                          VAL R2
       54 CAPTURE                          UPVAL U1
       55 CAPTURE                          VAL R1
       56 CAPTURE                          VAL R4
       57 CAPTURE                          UPVAL U4
       58 CAPTURE                          UPVAL U5
       59 CAPTURE                          UPVAL U6
       60 CAPTURE                          UPVAL U7
       61 CAPTURE                          UPVAL U8
       62 CAPTURE                          UPVAL U0
       63 NAMECALL                         R6 R5 K9 ["andThen"]
       65 CALL                             R6 2 1
       66 NEWCLOSURE                       R8 P1
       67 CAPTURE                          VAL R0
       68 CAPTURE                          VAL R2
       69 CAPTURE                          UPVAL U1
       70 CAPTURE                          VAL R1
       71 CAPTURE                          UPVAL U9
       72 NAMECALL                         R6 R6 K10 ["catch"]
       74 CALL                             R6 2 0
       75 RETURN                           R0 0

PROTO_70:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_destroyed"]
        3 NOT                              R0 R1
        4 JUMPIFNOT                        R0 ; [+8]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K1 ["_showAssetGeneration"]
        8 GETUPVAL                         R2 1
        9 JUMPIFEQ                         R1 R2 ; [+2]
       11 LOADB                            R0 0 +1
       12 LOADB                            R0 1
       13 RETURN                           R0 1

PROTO_71:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["Path"]
        4 GETUPVAL                         R3 2
        5 NAMECALL                         R0 R0 K1 ["showItemInFolder"]
        7 CALL                             R0 3 0
        8 RETURN                           R0 0

PROTO_72:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["_destroyed"]
        3 NOT                              R1 R2
        4 JUMPIFNOT                        R1 ; [+8]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["_showAssetGeneration"]
        8 GETUPVAL                         R3 1
        9 JUMPIFEQ                         R2 R3 ; [+2]
       11 LOADB                            R1 0 +1
       12 LOADB                            R1 1
       13 JUMPIF                           R1 ; [+1]
       14 RETURN                           R0 0
       15 GETUPVAL                         R1 0
       16 MOVE                             R3 R0
       17 NEWCLOSURE                       R4 P0
       18 CAPTURE                          UPVAL U0
       19 CAPTURE                          VAL R0
       20 CAPTURE                          UPVAL U2
       21 NAMECALL                         R1 R1 K2 ["_whenCreatorScopeKnown"]
       23 CALL                             R1 3 0
       24 RETURN                           R0 0

PROTO_73:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["_destroyed"]
        3 NOT                              R1 R2
        4 JUMPIFNOT                        R1 ; [+8]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["_showAssetGeneration"]
        8 GETUPVAL                         R3 1
        9 JUMPIFEQ                         R2 R3 ; [+2]
       11 LOADB                            R1 0 +1
       12 LOADB                            R1 1
       13 JUMPIF                           R1 ; [+1]
       14 RETURN                           R0 0
       15 GETUPVAL                         R1 2
       16 LOADK                            R2 K2 ["Cannot show asset %*, fetching its info failed: %*"]
       17 GETUPVAL                         R4 3
       18 GETUPVAL                         R5 4
       19 GETTABLEKS                       R5 R5 K3 ["pretty"]
       21 MOVE                             R6 R0
       22 CALL                             R5 1 1
       23 NAMECALL                         R2 R2 K4 ["format"]
       25 CALL                             R2 3 1
       26 LOADK                            R3 K5 ["WARN"]
       27 CALL                             R1 2 0
       28 GETUPVAL                         R1 0
       29 NAMECALL                         R1 R1 K6 ["_showShowInFolderFailedToast"]
       31 CALL                             R1 1 0
       32 RETURN                           R0 0

PROTO_74:
        0 GETTABLEKS                       R1 R0 K0 ["AssetInfos"]
        2 LOADNIL                          R2
        3 LOADNIL                          R3
        4 FORGPREP                         R1
        5 GETUPVAL                         R7 0
        6 GETTABLEKS                       R7 R7 K1 ["_destroyed"]
        8 NOT                              R6 R7
        9 JUMPIFNOT                        R6 ; [+8]
       10 GETUPVAL                         R7 0
       11 GETTABLEKS                       R7 R7 K2 ["_showAssetGeneration"]
       13 GETUPVAL                         R8 1
       14 JUMPIFEQ                         R7 R8 ; [+2]
       16 LOADB                            R6 0 +1
       17 LOADB                            R6 1
       18 JUMPIF                           R6 ; [+1]
       19 JUMP                             ; [+9]
       20 GETUPVAL                         R6 0
       21 MOVE                             R8 R5
       22 NEWCLOSURE                       R9 P0
       23 CAPTURE                          UPVAL U0
       24 CAPTURE                          VAL R5
       25 CAPTURE                          UPVAL U2
       26 NAMECALL                         R6 R6 K3 ["_whenCreatorScopeKnown"]
       28 CALL                             R6 3 0
       29 FORGLOOP                         R1 2 ; [-25]
       31 RETURN                           R0 0

PROTO_75:
        0 NAMECALL                         R2 R0 K0 ["_cancelCreatorScopeWait"]
        2 CALL                             R2 1 0
        3 GETTABLEKS                       R4 R0 K3 ["_showAssetGeneration"]
        5 ORK                              R3 R4 K2 [0]
        6 ADDK                             R2 R3 K1 [1]
        7 SETTABLEKS                       R2 R0 K3 ["_showAssetGeneration"]
        9 NEWCLOSURE                       R3 P0
       10 CAPTURE                          VAL R0
       11 CAPTURE                          VAL R2
       12 NEWCLOSURE                       R4 P1
       13 CAPTURE                          VAL R0
       14 CAPTURE                          VAL R2
       15 CAPTURE                          VAL R3
       16 NEWCLOSURE                       R5 P2
       17 CAPTURE                          VAL R0
       18 CAPTURE                          VAL R2
       19 CAPTURE                          UPVAL U0
       20 CAPTURE                          VAL R1
       21 CAPTURE                          UPVAL U1
       22 GETTABLEKS                       R6 R0 K4 ["_pluginController"]
       24 NAMECALL                         R6 R6 K5 ["getUser"]
       26 CALL                             R6 1 1
       27 GETUPVAL                         R7 2
       28 CALL                             R7 0 1
       29 JUMPIFNOT                        R7 ; [+18]
       30 GETUPVAL                         R7 3
       31 GETTABLEKS                       R7 R7 K6 ["Networking"]
       33 GETTABLEKS                       R7 R7 K7 ["fetchAssetInfoAsync"]
       35 MOVE                             R8 R1
       36 MOVE                             R9 R6
       37 LOADB                            R10 0
       38 CALL                             R7 3 1
       39 NEWCLOSURE                       R9 P3
       40 CAPTURE                          VAL R0
       41 CAPTURE                          VAL R2
       42 CAPTURE                          VAL R3
       43 MOVE                             R10 R5
       44 NAMECALL                         R7 R7 K8 ["andThen"]
       46 CALL                             R7 3 0
       47 RETURN                           R0 0
       48 GETTABLEKS                       R7 R0 K9 ["_networking"]
       50 MOVE                             R9 R1
       51 MOVE                             R10 R6
       52 LOADB                            R11 0
       53 MOVE                             R12 R4
       54 MOVE                             R13 R5
       55 NAMECALL                         R7 R7 K7 ["fetchAssetInfoAsync"]
       57 CALL                             R7 6 0
       58 RETURN                           R0 0

PROTO_76:
        0 LOADB                            R0 1
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["Type"]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["ScopeType"]
        7 GETTABLEKS                       R2 R2 K2 ["Group"]
        9 JUMPIFNOTEQ                      R1 R2 ; [+21]
       11 GETUPVAL                         R0 2
       12 GETTABLEKS                       R0 R0 K3 ["_explorerController"]
       14 NAMECALL                         R0 R0 K4 ["hasLoadedGroups"]
       16 CALL                             R0 1 1
       17 JUMPIF                           R0 ; [+13]
       18 GETUPVAL                         R1 2
       19 GETTABLEKS                       R1 R1 K3 ["_explorerController"]
       21 GETUPVAL                         R3 0
       22 GETTABLEKS                       R3 R3 K5 ["Uid"]
       24 NAMECALL                         R1 R1 K6 ["getScopeWithUid"]
       26 CALL                             R1 2 1
       27 JUMPIFNOTEQKNIL                  R1 ; [+2]
       29 LOADB                            R0 0 +1
       30 LOADB                            R0 1
       31 RETURN                           R0 1

PROTO_77:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["_cancelCreatorScopeWait"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_78:
        0 LOADB                            R0 1
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["Type"]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["ScopeType"]
        7 GETTABLEKS                       R2 R2 K2 ["Group"]
        9 JUMPIFNOTEQ                      R1 R2 ; [+21]
       11 GETUPVAL                         R0 2
       12 GETTABLEKS                       R0 R0 K3 ["_explorerController"]
       14 NAMECALL                         R0 R0 K4 ["hasLoadedGroups"]
       16 CALL                             R0 1 1
       17 JUMPIF                           R0 ; [+13]
       18 GETUPVAL                         R1 2
       19 GETTABLEKS                       R1 R1 K3 ["_explorerController"]
       21 GETUPVAL                         R3 0
       22 GETTABLEKS                       R3 R3 K5 ["Uid"]
       24 NAMECALL                         R1 R1 K6 ["getScopeWithUid"]
       26 CALL                             R1 2 1
       27 JUMPIFNOTEQKNIL                  R1 ; [+2]
       29 LOADB                            R0 0 +1
       30 LOADB                            R0 1
       31 JUMPIFNOT                        R0 ; [+6]
       32 GETUPVAL                         R0 2
       33 NAMECALL                         R0 R0 K7 ["_cancelCreatorScopeWait"]
       35 CALL                             R0 1 0
       36 GETUPVAL                         R0 3
       37 CALL                             R0 0 0
       38 RETURN                           R0 0

PROTO_79:
        0 GETTABLEKS                       R3 R1 K0 ["Creator"]
        2 NEWCLOSURE                       R4 P0
        3 CAPTURE                          VAL R3
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          VAL R0
        6 LOADB                            R5 1
        7 GETTABLEKS                       R6 R3 K1 ["Type"]
        9 GETUPVAL                         R7 0
       10 GETTABLEKS                       R7 R7 K2 ["ScopeType"]
       12 GETTABLEKS                       R7 R7 K3 ["Group"]
       14 JUMPIFNOTEQ                      R6 R7 ; [+18]
       16 GETTABLEKS                       R5 R0 K4 ["_explorerController"]
       18 NAMECALL                         R5 R5 K5 ["hasLoadedGroups"]
       20 CALL                             R5 1 1
       21 JUMPIF                           R5 ; [+11]
       22 GETTABLEKS                       R6 R0 K4 ["_explorerController"]
       24 GETTABLEKS                       R8 R3 K6 ["Uid"]
       26 NAMECALL                         R6 R6 K7 ["getScopeWithUid"]
       28 CALL                             R6 2 1
       29 JUMPIFNOTEQKNIL                  R6 ; [+2]
       31 LOADB                            R5 0 +1
       32 LOADB                            R5 1
       33 JUMPIFNOT                        R5 ; [+3]
       34 MOVE                             R5 R2
       35 CALL                             R5 0 0
       36 RETURN                           R0 0
       37 NEWCLOSURE                       R5 P1
       38 CAPTURE                          VAL R0
       39 CAPTURE                          VAL R2
       40 DUPTABLE                         R6 K10 [{"connection", "timeout"}]
       41 GETTABLEKS                       R7 R0 K4 ["_explorerController"]
       43 GETTABLEKS                       R7 R7 K11 ["OnExplorerItemsChanged"]
       45 NEWCLOSURE                       R9 P2
       46 CAPTURE                          VAL R3
       47 CAPTURE                          UPVAL U0
       48 CAPTURE                          VAL R0
       49 CAPTURE                          VAL R2
       50 NAMECALL                         R7 R7 K12 ["Connect"]
       52 CALL                             R7 2 1
       53 SETTABLEKS                       R7 R6 K8 ["connection"]
       55 GETIMPORT                        R7 K15 [task.delay]
       57 LOADN                            R8 10
       58 MOVE                             R9 R5
       59 CALL                             R7 2 1
       60 SETTABLEKS                       R7 R6 K9 ["timeout"]
       62 SETTABLEKS                       R6 R0 K16 ["_creatorScopeWait"]
       64 RETURN                           R0 0

PROTO_80:
        0 GETTABLEKS                       R1 R0 K0 ["_creatorScopeWait"]
        2 JUMPIF                           R1 ; [+1]
        3 RETURN                           R0 0
        4 LOADNIL                          R2
        5 SETTABLEKS                       R2 R0 K0 ["_creatorScopeWait"]
        7 GETTABLEKS                       R2 R1 K1 ["connection"]
        9 NAMECALL                         R2 R2 K2 ["Disconnect"]
       11 CALL                             R2 1 0
       12 GETIMPORT                        R2 K5 [coroutine.running]
       14 CALL                             R2 0 1
       15 GETTABLEKS                       R3 R1 K6 ["timeout"]
       17 JUMPIFEQ                         R2 R3 ; [+6]
       19 GETIMPORT                        R2 K9 [task.cancel]
       21 GETTABLEKS                       R3 R1 K6 ["timeout"]
       23 CALL                             R2 1 0
       24 RETURN                           R0 0

PROTO_81:
        0 GETTABLEKS                       R3 R0 K0 ["_searchController"]
        2 NAMECALL                         R3 R3 K1 ["getIsSearchInitiated"]
        4 CALL                             R3 1 1
        5 JUMPIFNOT                        R3 ; [+5]
        6 GETTABLEKS                       R4 R0 K0 ["_searchController"]
        8 NAMECALL                         R4 R4 K2 ["endSearchSession"]
       10 CALL                             R4 1 0
       11 NAMECALL                         R4 R0 K3 ["_isOmnisearchEnabled"]
       13 CALL                             R4 1 1
       14 JUMPIFNOT                        R4 ; [+1]
       15 JUMPIF                           R3 ; [+3]
       16 NAMECALL                         R4 R0 K4 ["clearFilters"]
       18 CALL                             R4 1 0
       19 SETTABLEKS                       R2 R0 K5 ["_pendingRevealPath"]
       21 GETTABLEKS                       R4 R1 K6 ["Uid"]
       23 SETTABLEKS                       R4 R0 K7 ["_pendingRevealScopeUid"]
       25 GETTABLEKS                       R4 R0 K8 ["_explorerController"]
       27 GETTABLEKS                       R6 R1 K6 ["Uid"]
       29 NAMECALL                         R4 R4 K9 ["revealScope"]
       31 CALL                             R4 2 0
       32 GETTABLEKS                       R4 R0 K10 ["_pluginController"]
       34 MOVE                             R6 R1
       35 NAMECALL                         R4 R4 K11 ["setCurrentScope"]
       37 CALL                             R4 2 0
       38 NAMECALL                         R4 R0 K12 ["_tryRevealPendingItem"]
       40 CALL                             R4 1 0
       41 RETURN                           R0 0

PROTO_82:
        0 GETTABLEKS                       R1 R0 K0 ["_lastUsedFolderName"]
        2 RETURN                           R1 1

PROTO_83:
        0 GETTABLEKS                       R1 R0 K0 ["SourceZone"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["UiZone"]
        5 GETTABLEKS                       R2 R2 K2 ["Sidebar"]
        7 JUMPIFNOTEQ                      R1 R2 ; [+20]
        9 GETTABLEKS                       R1 R0 K3 ["DraggedItems"]
       11 GETTABLEKS                       R2 R1 K4 ["Path"]
       13 JUMPIF                           R2 ; [+7]
       14 GETUPVAL                         R2 1
       15 LOADK                            R3 K5 ["Dragged folder scope is missing path information, cannot move items"]
       16 LOADK                            R4 K6 ["WARN"]
       17 CALL                             R2 2 0
       18 NEWTABLE                         R2 0 0
       20 RETURN                           R2 1
       21 NEWTABLE                         R2 0 1
       23 GETTABLEKS                       R3 R1 K4 ["Path"]
       25 SETLIST                          R2 R3 1 [1]
       27 RETURN                           R2 1
       28 GETTABLEKS                       R1 R0 K3 ["DraggedItems"]
       30 RETURN                           R1 1

PROTO_84:
        0 LOADNIL                          R5
        1 SETTABLEKS                       R5 R0 K0 ["_lastUsedFolderName"]
        3 GETTABLEKS                       R5 R0 K1 ["_explorerController"]
        5 MOVE                             R7 R3
        6 NAMECALL                         R5 R5 K2 ["getScopeWithUid"]
        8 CALL                             R5 2 1
        9 JUMPIFNOT                        R5 ; [+5]
       10 GETTABLEKS                       R6 R5 K3 ["Name"]
       12 SETTABLEKS                       R6 R0 K0 ["_lastUsedFolderName"]
       14 JUMP                             ; [+14]
       15 JUMPIFNOT                        R4 ; [+13]
       16 GETTABLEKS                       R6 R0 K4 ["_itemsCache"]
       18 GETTABLEKS                       R8 R2 K5 ["Uid"]
       20 MOVE                             R9 R4
       21 NAMECALL                         R6 R6 K6 ["getItem"]
       23 CALL                             R6 3 1
       24 JUMPIFNOT                        R6 ; [+4]
       25 GETTABLEKS                       R7 R6 K7 ["DisplayName"]
       27 SETTABLEKS                       R7 R0 K0 ["_lastUsedFolderName"]
       29 GETTABLEKS                       R6 R0 K1 ["_explorerController"]
       31 MOVE                             R8 R1
       32 NAMECALL                         R6 R6 K8 ["getScopeRoot"]
       34 CALL                             R6 2 1
       35 JUMPIFNOT                        R6 ; [+3]
       36 GETTABLEKS                       R7 R6 K5 ["Uid"]
       38 JUMP                             ; [+1]
       39 LOADNIL                          R7
       40 SETTABLEKS                       R7 R0 K9 ["_lastUsedFolderRootUid"]
       42 RETURN                           R0 0

PROTO_85:
        0 GETUPVAL                         R4 0
        1 MOVE                             R5 R1
        2 CALL                             R4 1 1
        3 LENGTH                           R5 R4
        4 JUMPIFNOTEQKN                    R5 K0 [0] ; [+2]
        6 RETURN                           R0 0
        7 NAMECALL                         R5 R0 K1 ["_getIsSearchActive"]
        9 CALL                             R5 1 1
       10 JUMPIFNOT                        R5 ; [+6]
       11 MOVE                             R7 R4
       12 MOVE                             R8 R2
       13 NAMECALL                         R5 R0 K2 ["_requestMoveFromSearch"]
       15 CALL                             R5 3 0
       16 RETURN                           R0 0
       17 NAMECALL                         R5 R0 K3 ["getCurrentShownScope"]
       19 CALL                             R5 1 1
       20 OR                               R6 R3 R5
       21 GETTABLEKS                       R8 R6 K4 ["Type"]
       23 GETUPVAL                         R9 1
       24 GETTABLEKS                       R9 R9 K5 ["ScopeType"]
       26 GETTABLEKS                       R9 R9 K6 ["Folder"]
       28 JUMPIFNOTEQ                      R8 R9 ; [+4]
       30 GETTABLEKS                       R7 R6 K7 ["Id"]
       32 JUMP                             ; [+1]
       33 LOADNIL                          R7
       34 GETTABLEKS                       R9 R6 K4 ["Type"]
       36 GETUPVAL                         R10 1
       37 GETTABLEKS                       R10 R10 K5 ["ScopeType"]
       39 GETTABLEKS                       R10 R10 K6 ["Folder"]
       41 JUMPIFNOTEQ                      R9 R10 ; [+8]
       43 GETTABLEKS                       R8 R0 K8 ["_explorerController"]
       45 MOVE                             R10 R6
       46 NAMECALL                         R8 R8 K9 ["getScopeRoot"]
       48 CALL                             R8 2 1
       49 JUMP                             ; [+1]
       50 MOVE                             R8 R6
       51 MOVE                             R11 R4
       52 GETTABLEKS                       R12 R6 K10 ["Uid"]
       54 MOVE                             R13 R7
       55 MOVE                             R14 R8
       56 MOVE                             R15 R6
       57 MOVE                             R16 R2
       58 LOADB                            R17 0
       59 NAMECALL                         R9 R0 K11 ["_requestMoveItems"]
       61 CALL                             R9 8 0
       62 RETURN                           R0 0

PROTO_86:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["_destroyed"]
        3 JUMPIFNOT                        R2 ; [+1]
        4 RETURN                           R0 0
        5 LOADN                            R4 1
        6 GETTABLEKS                       R5 R1 K1 ["results"]
        8 LENGTH                           R2 R5
        9 LOADN                            R3 1
       10 FORNPREP                         R2
       11 GETTABLEKS                       R6 R1 K1 ["results"]
       13 GETTABLE                         R5 R6 R4
       14 GETTABLEKS                       R6 R5 K2 ["error"]
       16 JUMPIFEQKNIL                     R6 ; [+4]
       18 LOADB                            R6 1
       19 SETUPVAL                         R6 1
       20 JUMP                             ; [+53]
       21 GETTABLEKS                       R6 R5 K3 ["item"]
       23 GETTABLE                         R7 R0 R4
       24 GETTABLEKS                       R7 R7 K4 ["path"]
       26 JUMPIFNOT                        R6 ; [+7]
       27 GETTABLEKS                       R8 R6 K5 ["folderItem"]
       29 GETTABLEKS                       R8 R8 K6 ["folder"]
       31 GETTABLEKS                       R8 R8 K7 ["folderId"]
       33 JUMPIF                           R8 ; [+1]
       34 LOADN                            R8 0
       35 JUMPIFNOTEQKN                    R8 K8 [0] ; [+5]
       37 GETUPVAL                         R9 2
       38 GETTABLEKS                       R9 R9 K9 ["Uid"]
       40 JUMP                             ; [+11]
       41 GETUPVAL                         R9 3
       42 JUMPIFNOT                        R6 ; [+3]
       43 GETTABLEKS                       R10 R6 K4 ["path"]
       45 JUMPIF                           R10 ; [+1]
       46 LOADK                            R10 K10 [""]
       47 CALL                             R9 1 1
       48 JUMPIF                           R9 ; [+3]
       49 GETUPVAL                         R9 2
       50 GETTABLEKS                       R9 R9 K9 ["Uid"]
       52 GETUPVAL                         R10 4
       53 GETUPVAL                         R12 4
       54 GETTABLE                         R11 R12 R8
       55 JUMPIF                           R11 ; [+7]
       56 DUPTABLE                         R11 K13 [{"PathsToMove", "ParentUid"}]
       57 NEWTABLE                         R12 0 0
       59 SETTABLEKS                       R12 R11 K11 ["PathsToMove"]
       61 SETTABLEKS                       R9 R11 K12 ["ParentUid"]
       63 SETTABLE                         R11 R10 R8
       64 GETUPVAL                         R12 4
       65 GETTABLE                         R11 R12 R8
       66 GETTABLEKS                       R11 R11 K11 ["PathsToMove"]
       68 FASTCALL2                        TABLE_INSERT R11 R7 ; [+4]
       70 MOVE                             R12 R7
       71 GETIMPORT                        R10 K16 [table.insert]
       73 CALL                             R10 2 0
       74 FORNLOOP                         R2
       75 RETURN                           R0 0

PROTO_87:
        0 LOADB                            R1 1
        1 SETUPVAL                         R1 0
        2 RETURN                           R0 0

PROTO_88:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_destroyed"]
        3 JUMPIFNOT                        R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 1
        6 LOADNIL                          R1
        7 LOADNIL                          R2
        8 FORGPREP                         R0
        9 GETUPVAL                         R5 0
       10 GETTABLEKS                       R7 R4 K1 ["PathsToMove"]
       12 GETTABLEKS                       R8 R4 K2 ["ParentUid"]
       14 JUMPIFNOTEQKN                    R3 K3 [0] ; [+3]
       16 LOADNIL                          R9
       17 JUMP                             ; [+1]
       18 MOVE                             R9 R3
       19 GETUPVAL                         R10 2
       20 GETUPVAL                         R11 3
       21 GETUPVAL                         R12 4
       22 LOADB                            R13 1
       23 NAMECALL                         R5 R5 K4 ["_requestMoveItems"]
       25 CALL                             R5 8 0
       26 FORGLOOP                         R0 2 ; [-18]
       28 GETUPVAL                         R0 5
       29 JUMPIFNOT                        R0 ; [+26]
       30 GETUPVAL                         R0 6
       31 CALL                             R0 0 1
       32 JUMPIFNOT                        R0 ; [+16]
       33 GETUPVAL                         R0 7
       34 GETTABLEKS                       R0 R0 K5 ["showSnackbar"]
       36 DUPTABLE                         R1 K8 [{"LocalizableMessage", "Type"}]
       37 DUPTABLE                         R2 K13 [{["Key"] = "Toast", ["SubKey"] = "PartialMoveFailure"}]
       38 SETTABLEKS                       R2 R1 K6 ["LocalizableMessage"]
       40 GETUPVAL                         R2 7
       41 GETTABLEKS                       R2 R2 K14 ["SnackbarType"]
       43 GETTABLEKS                       R2 R2 K15 ["Error"]
       45 SETTABLEKS                       R2 R1 K7 ["Type"]
       47 CALL                             R0 1 0
       48 RETURN                           R0 0
       49 GETUPVAL                         R0 0
       50 GETTABLEKS                       R0 R0 K16 ["_pluginController"]
       52 DUPTABLE                         R2 K13 [{["Key"] = "Toast", ["SubKey"] = "PartialMoveFailure"}]
       53 NAMECALL                         R0 R0 K17 ["showToast"]
       55 CALL                             R0 2 0
       56 RETURN                           R0 0

PROTO_89:
        0 GETTABLEKS                       R3 R0 K0 ["_searchController"]
        2 NAMECALL                         R3 R3 K1 ["getSearchOptions"]
        4 CALL                             R3 1 1
        5 GETTABLEKS                       R3 R3 K2 ["ScopeInfo"]
        7 GETTABLEKS                       R4 R0 K3 ["_explorerController"]
        9 MOVE                             R6 R3
       10 NAMECALL                         R4 R4 K4 ["getScopeRoot"]
       12 CALL                             R4 2 1
       13 LOADB                            R5 0
       14 NEWTABLE                         R6 0 0
       16 NEWTABLE                         R7 0 0
       18 NEWTABLE                         R8 0 0
       20 LOADN                            R11 1
       21 LENGTH                           R9 R1
       22 LOADN                            R10 1
       23 FORNPREP                         R9
       24 GETTABLE                         R14 R1 R11
       25 FASTCALL2                        TABLE_INSERT R8 R14 ; [+4]
       27 MOVE                             R13 R8
       28 GETIMPORT                        R12 K7 [table.insert]
       30 CALL                             R12 2 0
       31 LENGTH                           R12 R8
       32 GETUPVAL                         R13 0
       33 GETTABLEKS                       R13 R13 K8 ["GetAssetParentsBatchMax"]
       35 JUMPIFNOTLT                      R12 R13 ; [+4]
       37 LENGTH                           R12 R1
       38 JUMPIFNOTEQ                      R11 R12 ; [+43]
       40 GETUPVAL                         R13 1
       41 CALL                             R13 0 1
       42 JUMPIFNOT                        R13 ; [+9]
       43 GETUPVAL                         R12 2
       44 GETTABLEKS                       R12 R12 K9 ["Networking"]
       46 GETTABLEKS                       R12 R12 K10 ["getItemParentsAsync"]
       48 MOVE                             R13 R3
       49 MOVE                             R14 R8
       50 CALL                             R12 2 1
       51 JUMP                             ; [+7]
       52 GETTABLEKS                       R12 R0 K11 ["_networking"]
       54 MOVE                             R14 R3
       55 MOVE                             R15 R8
       56 NAMECALL                         R12 R12 K10 ["getItemParentsAsync"]
       58 CALL                             R12 3 1
       59 NEWCLOSURE                       R15 P0
       60 CAPTURE                          VAL R0
       61 CAPTURE                          REF R5
       62 CAPTURE                          VAL R4
       63 CAPTURE                          UPVAL U3
       64 CAPTURE                          VAL R6
       65 NAMECALL                         R13 R12 K12 ["andThen"]
       67 CALL                             R13 2 1
       68 NEWCLOSURE                       R15 P1
       69 CAPTURE                          REF R5
       70 NAMECALL                         R13 R13 K13 ["catch"]
       72 CALL                             R13 2 1
       73 FASTCALL2                        TABLE_INSERT R7 R13 ; [+5]
       75 MOVE                             R15 R7
       76 MOVE                             R16 R13
       77 GETIMPORT                        R14 K7 [table.insert]
       79 CALL                             R14 2 0
       80 NEWTABLE                         R8 0 0
       82 FORNLOOP                         R9
       83 GETUPVAL                         R9 4
       84 GETTABLEKS                       R9 R9 K14 ["all"]
       86 MOVE                             R10 R7
       87 CALL                             R9 1 1
       88 NEWCLOSURE                       R11 P2
       89 CAPTURE                          VAL R0
       90 CAPTURE                          VAL R6
       91 CAPTURE                          VAL R4
       92 CAPTURE                          VAL R3
       93 CAPTURE                          VAL R2
       94 CAPTURE                          REF R5
       95 CAPTURE                          UPVAL U5
       96 CAPTURE                          UPVAL U6
       97 NAMECALL                         R9 R9 K12 ["andThen"]
       99 CALL                             R9 2 0
      100 CLOSEUPVALS                      R5
      101 RETURN                           R0 0

PROTO_90:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_destroyed"]
        3 JUMPIFNOT                        R1 ; [+1]
        4 RETURN                           R0 0
        5 NEWTABLE                         R1 0 0
        7 GETTABLEKS                       R2 R0 K1 ["errors"]
        9 LOADNIL                          R3
       10 LOADNIL                          R4
       11 FORGPREP                         R2
       12 GETTABLEKS                       R7 R6 K2 ["item"]
       14 GETTABLEKS                       R7 R7 K3 ["path"]
       16 LOADB                            R8 1
       17 SETTABLE                         R8 R1 R7
       18 FORGLOOP                         R2 2 ; [-7]
       20 GETTABLEKS                       R3 R0 K1 ["errors"]
       22 LENGTH                           R2 R3
       23 LOADN                            R3 0
       24 JUMPIFNOTLT                      R3 R2 ; [+27]
       26 GETUPVAL                         R2 1
       27 CALL                             R2 0 1
       28 JUMPIFNOT                        R2 ; [+16]
       29 GETUPVAL                         R2 2
       30 GETTABLEKS                       R2 R2 K4 ["showSnackbar"]
       32 DUPTABLE                         R3 K7 [{"LocalizableMessage", "Type"}]
       33 DUPTABLE                         R4 K12 [{["Key"] = "Toast", ["SubKey"] = "PartialMoveFailure"}]
       34 SETTABLEKS                       R4 R3 K5 ["LocalizableMessage"]
       36 GETUPVAL                         R4 2
       37 GETTABLEKS                       R4 R4 K13 ["SnackbarType"]
       39 GETTABLEKS                       R4 R4 K14 ["Error"]
       41 SETTABLEKS                       R4 R3 K6 ["Type"]
       43 CALL                             R2 1 0
       44 JUMP                             ; [+7]
       45 GETUPVAL                         R2 0
       46 GETTABLEKS                       R2 R2 K15 ["_pluginController"]
       48 DUPTABLE                         R4 K12 [{["Key"] = "Toast", ["SubKey"] = "PartialMoveFailure"}]
       49 NAMECALL                         R2 R2 K16 ["showToast"]
       51 CALL                             R2 2 0
       52 GETUPVAL                         R3 3
       53 JUMPIFNOT                        R3 ; [+4]
       54 GETUPVAL                         R2 4
       55 GETUPVAL                         R3 3
       56 CALL                             R2 1 1
       57 JUMP                             ; [+3]
       58 GETUPVAL                         R2 5
       59 GETTABLEKS                       R2 R2 K17 ["Uid"]
       61 GETUPVAL                         R3 0
       62 GETTABLEKS                       R3 R3 K18 ["_itemsCache"]
       64 MOVE                             R5 R2
       65 NAMECALL                         R3 R3 K19 ["hasScope"]
       67 CALL                             R3 2 1
       68 JUMPIF                           R3 ; [+39]
       69 GETUPVAL                         R3 0
       70 GETTABLEKS                       R3 R3 K20 ["_explorerController"]
       72 MOVE                             R5 R2
       73 NAMECALL                         R3 R3 K21 ["getScopeWithUid"]
       75 CALL                             R3 2 1
       76 JUMPIF                           R3 ; [+15]
       77 GETUPVAL                         R3 6
       78 GETUPVAL                         R4 0
       79 GETTABLEKS                       R4 R4 K18 ["_itemsCache"]
       81 GETUPVAL                         R6 7
       82 GETTABLEKS                       R6 R6 K17 ["Uid"]
       84 GETUPVAL                         R7 3
       85 NAMECALL                         R4 R4 K22 ["getItem"]
       87 CALL                             R4 3 1
       88 GETUPVAL                         R5 7
       89 GETTABLEKS                       R5 R5 K17 ["Uid"]
       91 CALL                             R3 2 1
       92 JUMPIF                           R3 ; [+9]
       93 GETUPVAL                         R4 8
       94 LOADK                            R5 K23 ["Couldn't get folder scope for target %*, cannot move items"]
       95 GETUPVAL                         R7 3
       96 NAMECALL                         R5 R5 K24 ["format"]
       98 CALL                             R5 2 1
       99 LOADK                            R6 K25 ["WARN"]
      100 CALL                             R4 2 0
      101 RETURN                           R0 0
      102 GETUPVAL                         R4 0
      103 MOVE                             R6 R3
      104 LOADB                            R7 0
      105 NAMECALL                         R4 R4 K26 ["_startNewScopeFetch"]
      107 CALL                             R4 3 0
      108 LOADB                            R3 0
      109 GETUPVAL                         R4 0
      110 NAMECALL                         R4 R4 K27 ["_getIsSearchActive"]
      112 CALL                             R4 1 1
      113 JUMPIF                           R4 ; [+18]
      114 GETUPVAL                         R4 9
      115 LOADNIL                          R5
      116 LOADNIL                          R6
      117 FORGPREP                         R4
      118 GETTABLE                         R9 R1 R8
      119 JUMPIF                           R9 ; [+10]
      120 GETUPVAL                         R9 0
      121 GETTABLEKS                       R9 R9 K18 ["_itemsCache"]
      123 GETUPVAL                         R11 10
      124 MOVE                             R12 R2
      125 MOVE                             R13 R8
      126 NAMECALL                         R9 R9 K28 ["moveItem"]
      128 CALL                             R9 4 0
      129 LOADB                            R3 1
      130 FORGLOOP                         R4 2 ; [-13]
      132 JUMPIFNOT                        R3 ; [+4]
      133 GETUPVAL                         R4 0
      134 NAMECALL                         R4 R4 K29 ["_createRenderItems"]
      136 CALL                             R4 1 0
      137 GETUPVAL                         R4 0
      138 GETTABLEKS                       R4 R4 K20 ["_explorerController"]
      140 GETUPVAL                         R6 10
      141 MOVE                             R7 R2
      142 GETUPVAL                         R8 9
      143 MOVE                             R9 R1
      144 NAMECALL                         R4 R4 K30 ["moveScopes"]
      146 CALL                             R4 5 0
      147 JUMPIFNOT                        R3 ; [+8]
      148 GETUPVAL                         R4 0
      149 GETUPVAL                         R6 5
      150 GETUPVAL                         R7 7
      151 MOVE                             R8 R2
      152 GETUPVAL                         R9 3
      153 NAMECALL                         R4 R4 K31 ["_updateLastUsedFolder"]
      155 CALL                             R4 5 0
      156 GETUPVAL                         R4 11
      157 ADDK                             R4 R4 K32 [1]
      158 SETUPVAL                         R4 11
      159 GETUPVAL                         R4 11
      160 GETUPVAL                         R6 12
      161 LENGTH                           R5 R6
      162 JUMPIFNOTEQ                      R4 R5 ; [+27]
      164 GETUPVAL                         R4 1
      165 CALL                             R4 0 1
      166 JUMPIFNOT                        R4 ; [+16]
      167 GETUPVAL                         R4 2
      168 GETTABLEKS                       R4 R4 K4 ["showSnackbar"]
      170 DUPTABLE                         R5 K7 [{"LocalizableMessage", "Type"}]
      171 DUPTABLE                         R6 K35 [{["Key"] = "FolderMove", ["SubKey"] = "Success"}]
      172 SETTABLEKS                       R6 R5 K5 ["LocalizableMessage"]
      174 GETUPVAL                         R6 2
      175 GETTABLEKS                       R6 R6 K13 ["SnackbarType"]
      177 GETTABLEKS                       R6 R6 K36 ["Info"]
      179 SETTABLEKS                       R6 R5 K6 ["Type"]
      181 CALL                             R4 1 0
      182 JUMP                             ; [+7]
      183 GETUPVAL                         R4 0
      184 GETTABLEKS                       R4 R4 K15 ["_pluginController"]
      186 DUPTABLE                         R6 K35 [{["Key"] = "FolderMove", ["SubKey"] = "Success"}]
      187 NAMECALL                         R4 R4 K16 ["showToast"]
      189 CALL                             R4 2 0
      190 GETUPVAL                         R4 13
      191 GETTABLEKS                       R4 R4 K37 ["sendMoveFolderEvent"]
      193 DUPTABLE                         R5 K40 [{"folderMoveCount", "assetMoveCount"}]
      194 GETUPVAL                         R6 14
      195 SETTABLEKS                       R6 R5 K38 ["folderMoveCount"]
      197 GETUPVAL                         R6 15
      198 SETTABLEKS                       R6 R5 K39 ["assetMoveCount"]
      200 DUPTABLE                         R6 K45 [{"ExplorerController", "LayoutController", "ItemsController", "SearchController"}]
      201 GETUPVAL                         R7 0
      202 GETTABLEKS                       R7 R7 K20 ["_explorerController"]
      204 SETTABLEKS                       R7 R6 K41 ["ExplorerController"]
      206 GETUPVAL                         R7 0
      207 GETTABLEKS                       R7 R7 K46 ["_layoutController"]
      209 SETTABLEKS                       R7 R6 K42 ["LayoutController"]
      211 GETUPVAL                         R7 0
      212 SETTABLEKS                       R7 R6 K43 ["ItemsController"]
      214 GETUPVAL                         R7 0
      215 GETTABLEKS                       R7 R7 K47 ["_searchController"]
      217 SETTABLEKS                       R7 R6 K44 ["SearchController"]
      219 CALL                             R4 2 0
      220 RETURN                           R0 0

PROTO_91:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_destroyed"]
        3 JUMPIFNOT                        R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R2 1
        6 CALL                             R2 0 1
        7 JUMPIFNOT                        R2 ; [+6]
        8 GETTABLEKS                       R1 R0 K1 ["responseBody"]
       10 JUMPIF                           R1 ; [+4]
       11 NEWTABLE                         R1 0 0
       13 JUMP                             ; [+1]
       14 MOVE                             R1 R0
       15 GETUPVAL                         R2 2
       16 GETTABLEKS                       R4 R1 K3 ["message"]
       18 ORK                              R3 R4 K2 [""]
       19 LOADK                            R4 K4 ["Move"]
       20 CALL                             R2 2 3
       21 GETUPVAL                         R5 3
       22 CALL                             R5 0 1
       23 JUMPIFNOT                        R5 ; [+22]
       24 GETUPVAL                         R5 4
       25 GETTABLEKS                       R5 R5 K5 ["showSnackbar"]
       27 DUPTABLE                         R6 K8 [{"LocalizableMessage", "Type"}]
       28 DUPTABLE                         R7 K12 [{"Key", "SubKey", "Args"}]
       29 SETTABLEKS                       R2 R7 K9 ["Key"]
       31 SETTABLEKS                       R3 R7 K10 ["SubKey"]
       33 SETTABLEKS                       R4 R7 K11 ["Args"]
       35 SETTABLEKS                       R7 R6 K6 ["LocalizableMessage"]
       37 GETUPVAL                         R7 4
       38 GETTABLEKS                       R7 R7 K13 ["SnackbarType"]
       40 GETTABLEKS                       R7 R7 K14 ["Error"]
       42 SETTABLEKS                       R7 R6 K7 ["Type"]
       44 CALL                             R5 1 0
       45 RETURN                           R0 0
       46 GETUPVAL                         R5 0
       47 GETTABLEKS                       R5 R5 K15 ["_pluginController"]
       49 DUPTABLE                         R7 K12 [{"Key", "SubKey", "Args"}]
       50 SETTABLEKS                       R2 R7 K9 ["Key"]
       52 SETTABLEKS                       R3 R7 K10 ["SubKey"]
       54 SETTABLEKS                       R4 R7 K11 ["Args"]
       56 NAMECALL                         R5 R5 K16 ["showToast"]
       58 CALL                             R5 2 0
       59 RETURN                           R0 0

PROTO_92:
        0 NAMECALL                         R8 R0 K0 ["getCurrentShownScope"]
        2 CALL                             R8 1 1
        3 JUMPIFNOT                        R6 ; [+11]
        4 GETIMPORT                        R11 K4 [string.match]
        6 MOVE                             R12 R6
        7 LOADK                            R13 K5 ["(%d+)$"]
        8 CALL                             R11 2 1
        9 ORK                              R10 R11 K1 [""]
       10 FASTCALL1                        TONUMBER R10 ; [+2]
       11 GETIMPORT                        R9 K7 [tonumber]
       13 CALL                             R9 1 1
       14 JUMP                             ; [+1]
       15 LOADNIL                          R9
       16 LOADN                            R10 0
       17 LOADN                            R11 0
       18 JUMPIF                           R7 ; [+29]
       19 MOVE                             R12 R1
       20 LOADNIL                          R13
       21 LOADNIL                          R14
       22 FORGPREP                         R12
       23 GETTABLEKS                       R17 R0 K8 ["_itemsCache"]
       25 MOVE                             R19 R2
       26 MOVE                             R20 R16
       27 GETUPVAL                         R21 0
       28 GETTABLEKS                       R21 R21 K9 ["AssetInfoField"]
       30 GETTABLEKS                       R21 R21 K10 ["AssetType"]
       32 NAMECALL                         R17 R17 K11 ["getItemField"]
       34 CALL                             R17 4 1
       35 GETUPVAL                         R18 0
       36 GETTABLEKS                       R18 R18 K10 ["AssetType"]
       38 GETTABLEKS                       R18 R18 K12 ["Folder"]
       40 JUMPIFNOTEQ                      R17 R18 ; [+3]
       42 ADDK                             R10 R10 K13 [1]
       43 JUMP                             ; [+1]
       44 ADDK                             R11 R11 K13 [1]
       45 FORGLOOP                         R12 2 ; [-23]
       47 JUMP                             ; [+1]
       48 LENGTH                           R11 R1
       49 LOADN                            R12 0
       50 GETTABLEKS                       R13 R0 K14 ["_pluginController"]
       52 NAMECALL                         R13 R13 K15 ["getPluginSessionId"]
       54 CALL                             R13 1 1
       55 GETUPVAL                         R14 1
       56 MOVE                             R15 R1
       57 GETTABLEKS                       R16 R5 K16 ["Uid"]
       59 GETTABLEKS                       R17 R0 K8 ["_itemsCache"]
       61 CALL                             R14 3 1
       62 MOVE                             R15 R14
       63 LOADNIL                          R16
       64 LOADNIL                          R17
       65 FORGPREP                         R15
       66 DUPTABLE                         R20 K22 [{"Account", "Paths", "Origin", "Destination", "PluginSessionId"}]
       67 SETTABLEKS                       R4 R20 K17 ["Account"]
       69 SETTABLEKS                       R19 R20 K18 ["Paths"]
       71 SETTABLEKS                       R3 R20 K19 ["Origin"]
       73 SETTABLEKS                       R9 R20 K20 ["Destination"]
       75 SETTABLEKS                       R13 R20 K21 ["PluginSessionId"]
       77 GETUPVAL                         R22 2
       78 CALL                             R22 0 1
       79 JUMPIFNOT                        R22 ; [+8]
       80 GETUPVAL                         R21 3
       81 GETTABLEKS                       R21 R21 K23 ["Networking"]
       83 GETTABLEKS                       R21 R21 K24 ["moveItemsAsync"]
       85 MOVE                             R22 R20
       86 CALL                             R21 1 1
       87 JUMP                             ; [+6]
       88 GETTABLEKS                       R21 R0 K25 ["_networking"]
       90 MOVE                             R23 R20
       91 NAMECALL                         R21 R21 K24 ["moveItemsAsync"]
       93 CALL                             R21 2 1
       94 NEWCLOSURE                       R24 P0
       95 CAPTURE                          VAL R0
       96 CAPTURE                          UPVAL U4
       97 CAPTURE                          UPVAL U5
       98 CAPTURE                          VAL R6
       99 CAPTURE                          UPVAL U6
      100 CAPTURE                          VAL R4
      101 CAPTURE                          UPVAL U7
      102 CAPTURE                          VAL R8
      103 CAPTURE                          UPVAL U8
      104 CAPTURE                          VAL R1
      105 CAPTURE                          VAL R2
      106 CAPTURE                          REF R12
      107 CAPTURE                          VAL R14
      108 CAPTURE                          UPVAL U9
      109 CAPTURE                          REF R10
      110 CAPTURE                          REF R11
      111 NAMECALL                         R22 R21 K26 ["andThen"]
      113 CALL                             R22 2 1
      114 NEWCLOSURE                       R24 P1
      115 CAPTURE                          VAL R0
      116 CAPTURE                          UPVAL U2
      117 CAPTURE                          UPVAL U10
      118 CAPTURE                          UPVAL U4
      119 CAPTURE                          UPVAL U5
      120 NAMECALL                         R22 R22 K27 ["catch"]
      122 CALL                             R22 2 0
      123 FORGLOOP                         R15 2 ; [-58]
      125 CLOSEUPVALS                      R10
      126 RETURN                           R0 0

PROTO_93:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_destroyed"]
        3 JUMPIFNOT                        R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["Uid"]
        8 GETUPVAL                         R2 0
        9 NAMECALL                         R2 R2 K2 ["getCurrentShownScope"]
       11 CALL                             R2 1 1
       12 GETTABLEKS                       R2 R2 K1 ["Uid"]
       14 JUMPIFNOTEQ                      R1 R2 ; [+11]
       16 GETUPVAL                         R1 0
       17 GETTABLEKS                       R1 R1 K3 ["_itemsCache"]
       19 MOVE                             R3 R0
       20 GETUPVAL                         R4 1
       21 GETTABLEKS                       R4 R4 K1 ["Uid"]
       23 NAMECALL                         R1 R1 K4 ["addItem"]
       25 CALL                             R1 3 0
       26 GETUPVAL                         R1 2
       27 MOVE                             R2 R0
       28 GETUPVAL                         R3 1
       29 GETTABLEKS                       R3 R3 K1 ["Uid"]
       31 CALL                             R1 2 1
       32 GETUPVAL                         R2 0
       33 GETTABLEKS                       R2 R2 K5 ["_explorerController"]
       35 MOVE                             R4 R1
       36 NAMECALL                         R2 R2 K6 ["handleCreatedFolder"]
       38 CALL                             R2 2 0
       39 GETUPVAL                         R2 0
       40 GETTABLEKS                       R2 R2 K7 ["_moveSelectionToNewFolder"]
       42 JUMPIFNOT                        R2 ; [+31]
       43 GETUPVAL                         R2 0
       44 LOADB                            R3 0
       45 SETTABLEKS                       R3 R2 K7 ["_moveSelectionToNewFolder"]
       47 GETUPVAL                         R2 0
       48 DUPTABLE                         R4 K10 [{"SourceZone", "DraggedItems"}]
       49 GETUPVAL                         R5 3
       50 GETTABLEKS                       R5 R5 K11 ["UiZone"]
       52 GETTABLEKS                       R5 R5 K12 ["Browser"]
       54 SETTABLEKS                       R5 R4 K8 ["SourceZone"]
       56 GETUPVAL                         R5 4
       57 GETTABLEKS                       R5 R5 K13 ["keys"]
       59 GETUPVAL                         R6 0
       60 GETTABLEKS                       R6 R6 K14 ["_selection"]
       62 CALL                             R5 1 1
       63 SETTABLEKS                       R5 R4 K9 ["DraggedItems"]
       65 GETTABLEKS                       R5 R0 K15 ["Path"]
       67 GETUPVAL                         R6 0
       68 NAMECALL                         R6 R6 K2 ["getCurrentShownScope"]
       70 CALL                             R6 1 -1
       71 NAMECALL                         R2 R2 K16 ["requestMoveSelectionToItem"]
       73 CALL                             R2 -1 0
       74 GETUPVAL                         R2 5
       75 GETTABLEKS                       R2 R2 K17 ["sendCreateFolderEvent"]
       77 NEWTABLE                         R3 0 0
       79 DUPTABLE                         R4 K22 [{"ExplorerController", "LayoutController", "ItemsController", "SearchController"}]
       80 GETUPVAL                         R5 0
       81 GETTABLEKS                       R5 R5 K5 ["_explorerController"]
       83 SETTABLEKS                       R5 R4 K18 ["ExplorerController"]
       85 GETUPVAL                         R5 0
       86 GETTABLEKS                       R5 R5 K23 ["_layoutController"]
       88 SETTABLEKS                       R5 R4 K19 ["LayoutController"]
       90 GETUPVAL                         R5 0
       91 SETTABLEKS                       R5 R4 K20 ["ItemsController"]
       93 GETUPVAL                         R5 0
       94 GETTABLEKS                       R5 R5 K24 ["_searchController"]
       96 SETTABLEKS                       R5 R4 K21 ["SearchController"]
       98 CALL                             R2 2 0
       99 RETURN                           R0 0

PROTO_94:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_destroyed"]
        3 JUMPIFNOT                        R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R2 1
        6 CALL                             R2 0 1
        7 JUMPIFNOT                        R2 ; [+6]
        8 GETTABLEKS                       R1 R0 K1 ["responseBody"]
       10 JUMPIF                           R1 ; [+4]
       11 NEWTABLE                         R1 0 0
       13 JUMP                             ; [+1]
       14 MOVE                             R1 R0
       15 GETUPVAL                         R2 2
       16 LOADK                            R3 K2 ["Error creating folder: %*"]
       17 GETUPVAL                         R5 3
       18 GETTABLEKS                       R5 R5 K3 ["pretty"]
       20 MOVE                             R6 R1
       21 CALL                             R5 1 1
       22 NAMECALL                         R3 R3 K4 ["format"]
       24 CALL                             R3 2 1
       25 LOADK                            R4 K5 ["WARN"]
       26 CALL                             R2 2 0
       27 GETUPVAL                         R2 4
       28 GETTABLEKS                       R4 R1 K7 ["message"]
       30 ORK                              R3 R4 K6 [""]
       31 LOADK                            R4 K8 ["Create"]
       32 CALL                             R2 2 3
       33 GETUPVAL                         R5 5
       34 CALL                             R5 0 1
       35 JUMPIFNOT                        R5 ; [+22]
       36 GETUPVAL                         R5 6
       37 GETTABLEKS                       R5 R5 K9 ["showSnackbar"]
       39 DUPTABLE                         R6 K12 [{"LocalizableMessage", "Type"}]
       40 DUPTABLE                         R7 K16 [{"Key", "SubKey", "Args"}]
       41 SETTABLEKS                       R2 R7 K13 ["Key"]
       43 SETTABLEKS                       R3 R7 K14 ["SubKey"]
       45 SETTABLEKS                       R4 R7 K15 ["Args"]
       47 SETTABLEKS                       R7 R6 K10 ["LocalizableMessage"]
       49 GETUPVAL                         R7 6
       50 GETTABLEKS                       R7 R7 K17 ["SnackbarType"]
       52 GETTABLEKS                       R7 R7 K18 ["Error"]
       54 SETTABLEKS                       R7 R6 K11 ["Type"]
       56 CALL                             R5 1 0
       57 JUMP                             ; [+13]
       58 GETUPVAL                         R5 0
       59 GETTABLEKS                       R5 R5 K19 ["_pluginController"]
       61 DUPTABLE                         R7 K16 [{"Key", "SubKey", "Args"}]
       62 SETTABLEKS                       R2 R7 K13 ["Key"]
       64 SETTABLEKS                       R3 R7 K14 ["SubKey"]
       66 SETTABLEKS                       R4 R7 K15 ["Args"]
       68 NAMECALL                         R5 R5 K20 ["showToast"]
       70 CALL                             R5 2 0
       71 GETUPVAL                         R5 0
       72 LOADB                            R6 0
       73 SETTABLEKS                       R6 R5 K21 ["_moveSelectionToNewFolder"]
       75 RETURN                           R0 0

PROTO_95:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_destroyed"]
        3 JUMPIFNOT                        R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["Uid"]
        8 GETUPVAL                         R1 0
        9 NAMECALL                         R1 R1 K2 ["getCurrentShownScope"]
       11 CALL                             R1 1 1
       12 GETTABLEKS                       R1 R1 K1 ["Uid"]
       14 JUMPIFNOTEQ                      R0 R1 ; [+15]
       16 GETUPVAL                         R0 0
       17 GETTABLEKS                       R0 R0 K3 ["_itemsCache"]
       19 LOADK                            R2 K4 [""]
       20 GETUPVAL                         R3 1
       21 GETTABLEKS                       R3 R3 K1 ["Uid"]
       23 NAMECALL                         R0 R0 K5 ["removeItem"]
       25 CALL                             R0 3 0
       26 GETUPVAL                         R0 0
       27 NAMECALL                         R0 R0 K6 ["_createRenderItems"]
       29 CALL                             R0 1 0
       30 RETURN                           R0 0

PROTO_96:
        0 GETTABLEKS                       R3 R2 K0 ["Parent"]
        2 JUMPIFNOTEQKNIL                  R3 ; [+6]
        4 GETUPVAL                         R3 0
        5 LOADK                            R4 K1 ["Staged folder scope is missing parent information, cannot finalize folder creation"]
        6 LOADK                            R5 K2 ["WARN"]
        7 CALL                             R3 2 0
        8 RETURN                           R0 0
        9 GETTABLEKS                       R3 R0 K3 ["_explorerController"]
       11 GETTABLEKS                       R5 R2 K0 ["Parent"]
       13 NAMECALL                         R3 R3 K4 ["getScopeWithUid"]
       15 CALL                             R3 2 1
       16 JUMPIFNOTEQKNIL                  R3 ; [+6]
       18 GETUPVAL                         R4 0
       19 LOADK                            R5 K5 ["Parent scope for staged folder does not exist locally, cannot finalize folder creation"]
       20 LOADK                            R6 K2 ["WARN"]
       21 CALL                             R4 2 0
       22 RETURN                           R0 0
       23 GETTABLEKS                       R4 R0 K3 ["_explorerController"]
       25 MOVE                             R6 R3
       26 NAMECALL                         R4 R4 K6 ["getScopeRoot"]
       28 CALL                             R4 2 1
       29 JUMPIFNOTEQKNIL                  R4 ; [+6]
       31 GETUPVAL                         R5 0
       32 LOADK                            R6 K7 ["Root scope for staged folder does not exist locally, cannot finalize folder creation"]
       33 LOADK                            R7 K2 ["WARN"]
       34 CALL                             R5 2 0
       35 RETURN                           R0 0
       36 LOADNIL                          R7
       37 NAMECALL                         R5 R0 K8 ["setStagedEditItemPath"]
       39 CALL                             R5 2 0
       40 GETTABLEKS                       R5 R0 K3 ["_explorerController"]
       42 NAMECALL                         R5 R5 K9 ["removeStagedFolder"]
       44 CALL                             R5 1 0
       45 DUPTABLE                         R5 K14 [{"ParentScope", "RootScope", "FolderName", "PluginSessionId"}]
       46 SETTABLEKS                       R3 R5 K10 ["ParentScope"]
       48 SETTABLEKS                       R4 R5 K11 ["RootScope"]
       50 SETTABLEKS                       R1 R5 K12 ["FolderName"]
       52 GETTABLEKS                       R6 R0 K15 ["_pluginController"]
       54 NAMECALL                         R6 R6 K16 ["getPluginSessionId"]
       56 CALL                             R6 1 1
       57 SETTABLEKS                       R6 R5 K13 ["PluginSessionId"]
       59 GETUPVAL                         R7 1
       60 CALL                             R7 0 1
       61 JUMPIFNOT                        R7 ; [+8]
       62 GETUPVAL                         R6 2
       63 GETTABLEKS                       R6 R6 K17 ["Networking"]
       65 GETTABLEKS                       R6 R6 K18 ["createFolderAsync"]
       67 MOVE                             R7 R5
       68 CALL                             R6 1 1
       69 JUMP                             ; [+6]
       70 GETTABLEKS                       R6 R0 K19 ["_networking"]
       72 MOVE                             R8 R5
       73 NAMECALL                         R6 R6 K18 ["createFolderAsync"]
       75 CALL                             R6 2 1
       76 NEWCLOSURE                       R9 P0
       77 CAPTURE                          VAL R0
       78 CAPTURE                          VAL R3
       79 CAPTURE                          UPVAL U3
       80 CAPTURE                          UPVAL U4
       81 CAPTURE                          UPVAL U5
       82 CAPTURE                          UPVAL U6
       83 NAMECALL                         R7 R6 K20 ["andThen"]
       85 CALL                             R7 2 1
       86 NEWCLOSURE                       R9 P1
       87 CAPTURE                          VAL R0
       88 CAPTURE                          UPVAL U1
       89 CAPTURE                          UPVAL U0
       90 CAPTURE                          UPVAL U5
       91 CAPTURE                          UPVAL U7
       92 CAPTURE                          UPVAL U8
       93 CAPTURE                          UPVAL U9
       94 NAMECALL                         R7 R7 K21 ["catch"]
       96 CALL                             R7 2 1
       97 NEWCLOSURE                       R9 P2
       98 CAPTURE                          VAL R0
       99 CAPTURE                          VAL R3
      100 NAMECALL                         R7 R7 K22 ["finally"]
      102 CALL                             R7 2 0
      103 RETURN                           R0 0

PROTO_97:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_destroyed"]
        3 JUMPIFNOT                        R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["Parent"]
        8 GETTABLEKS                       R2 R0 K2 ["folderItem"]
       10 GETTABLEKS                       R2 R2 K3 ["folder"]
       12 GETTABLEKS                       R2 R2 K4 ["updateTime"]
       14 GETIMPORT                        R3 K7 [DateTime.fromIsoDate]
       16 MOVE                             R4 R2
       17 CALL                             R3 1 1
       18 GETTABLEKS                       R3 R3 K8 ["UnixTimestampMillis"]
       20 GETUPVAL                         R4 0
       21 GETTABLEKS                       R4 R4 K9 ["_itemsCache"]
       23 MOVE                             R6 R1
       24 GETUPVAL                         R7 2
       25 GETUPVAL                         R8 3
       26 GETTABLEKS                       R8 R8 K10 ["AssetInfoField"]
       28 GETTABLEKS                       R8 R8 K11 ["DisplayName"]
       30 GETUPVAL                         R9 4
       31 NAMECALL                         R4 R4 K12 ["updateItemField"]
       33 CALL                             R4 5 0
       34 GETUPVAL                         R4 0
       35 GETTABLEKS                       R4 R4 K9 ["_itemsCache"]
       37 MOVE                             R6 R1
       38 GETUPVAL                         R7 2
       39 GETUPVAL                         R8 3
       40 GETTABLEKS                       R8 R8 K10 ["AssetInfoField"]
       42 GETTABLEKS                       R8 R8 K13 ["Modified"]
       44 MOVE                             R9 R3
       45 NAMECALL                         R4 R4 K12 ["updateItemField"]
       47 CALL                             R4 5 0
       48 GETUPVAL                         R4 0
       49 NAMECALL                         R4 R4 K14 ["getCurrentShownScope"]
       51 CALL                             R4 1 1
       52 GETTABLEKS                       R4 R4 K15 ["Uid"]
       54 JUMPIFNOTEQ                      R1 R4 ; [+5]
       56 GETUPVAL                         R4 0
       57 NAMECALL                         R4 R4 K16 ["_createRenderItems"]
       59 CALL                             R4 1 0
       60 GETUPVAL                         R4 1
       61 GETUPVAL                         R5 4
       62 SETTABLEKS                       R5 R4 K17 ["Name"]
       64 GETUPVAL                         R4 0
       65 GETTABLEKS                       R4 R4 K18 ["_explorerController"]
       67 GETUPVAL                         R6 1
       68 NAMECALL                         R4 R4 K19 ["handleRenamedFolder"]
       70 CALL                             R4 2 0
       71 GETUPVAL                         R4 5
       72 GETTABLEKS                       R4 R4 K20 ["sendUpdateFolderEvent"]
       74 NEWTABLE                         R5 0 0
       76 DUPTABLE                         R6 K25 [{"ExplorerController", "LayoutController", "ItemsController", "SearchController"}]
       77 GETUPVAL                         R7 0
       78 GETTABLEKS                       R7 R7 K18 ["_explorerController"]
       80 SETTABLEKS                       R7 R6 K21 ["ExplorerController"]
       82 GETUPVAL                         R7 0
       83 GETTABLEKS                       R7 R7 K26 ["_layoutController"]
       85 SETTABLEKS                       R7 R6 K22 ["LayoutController"]
       87 GETUPVAL                         R7 0
       88 SETTABLEKS                       R7 R6 K23 ["ItemsController"]
       90 GETUPVAL                         R7 0
       91 GETTABLEKS                       R7 R7 K27 ["_searchController"]
       93 SETTABLEKS                       R7 R6 K24 ["SearchController"]
       95 CALL                             R4 2 0
       96 RETURN                           R0 0

PROTO_98:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_destroyed"]
        3 JUMPIFNOT                        R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 1
        6 CALL                             R1 0 1
        7 JUMPIFNOT                        R1 ; [+16]
        8 GETUPVAL                         R1 2
        9 GETTABLEKS                       R1 R1 K1 ["showSnackbar"]
       11 DUPTABLE                         R2 K4 [{"LocalizableMessage", "Type"}]
       12 DUPTABLE                         R3 K9 [{["Key"] = "Toast", ["SubKey"] = "RenameFolderFailed"}]
       13 SETTABLEKS                       R3 R2 K2 ["LocalizableMessage"]
       15 GETUPVAL                         R3 2
       16 GETTABLEKS                       R3 R3 K10 ["SnackbarType"]
       18 GETTABLEKS                       R3 R3 K11 ["Error"]
       20 SETTABLEKS                       R3 R2 K3 ["Type"]
       22 CALL                             R1 1 0
       23 JUMP                             ; [+7]
       24 GETUPVAL                         R1 0
       25 GETTABLEKS                       R1 R1 K12 ["_pluginController"]
       27 DUPTABLE                         R3 K9 [{["Key"] = "Toast", ["SubKey"] = "RenameFolderFailed"}]
       28 NAMECALL                         R1 R1 K13 ["showToast"]
       30 CALL                             R1 2 0
       31 GETUPVAL                         R1 0
       32 LOADB                            R2 0
       33 SETTABLEKS                       R2 R1 K14 ["_moveSelectionToNewFolder"]
       35 GETUPVAL                         R1 0
       36 GETTABLEKS                       R1 R1 K15 ["_explorerController"]
       38 NAMECALL                         R1 R1 K16 ["removeStagedFolder"]
       40 CALL                             R1 1 0
       41 RETURN                           R0 0

PROTO_99:
        0 GETTABLEKS                       R5 R2 K0 ["Path"]
        2 JUMPIFNOTEQKNIL                  R5 ; [+2]
        4 LOADB                            R4 0 +1
        5 LOADB                            R4 1
        6 FASTCALL2K                       ASSERT R4 K1 ; [+4]
        8 LOADK                            R5 K1 ["Can only call rename for an existing folder"]
        9 GETIMPORT                        R3 K3 [assert]
       11 CALL                             R3 2 0
       12 GETTABLEKS                       R3 R2 K0 ["Path"]
       14 NAMECALL                         R4 R0 K4 ["removeStagedItem"]
       16 CALL                             R4 1 0
       17 GETTABLEKS                       R4 R0 K5 ["_explorerController"]
       19 NAMECALL                         R4 R4 K6 ["removeStagedFolder"]
       21 CALL                             R4 1 0
       22 GETTABLEKS                       R4 R0 K7 ["_pluginController"]
       24 NAMECALL                         R4 R4 K8 ["getPluginSessionId"]
       26 CALL                             R4 1 1
       27 GETUPVAL                         R6 0
       28 CALL                             R6 0 1
       29 JUMPIFNOT                        R6 ; [+10]
       30 GETUPVAL                         R5 1
       31 GETTABLEKS                       R5 R5 K9 ["Networking"]
       33 GETTABLEKS                       R5 R5 K10 ["updateFolderMetadataAsync"]
       35 MOVE                             R6 R3
       36 MOVE                             R7 R1
       37 MOVE                             R8 R4
       38 CALL                             R5 3 1
       39 JUMP                             ; [+8]
       40 GETTABLEKS                       R5 R0 K11 ["_networking"]
       42 MOVE                             R7 R3
       43 MOVE                             R8 R1
       44 MOVE                             R9 R4
       45 NAMECALL                         R5 R5 K10 ["updateFolderMetadataAsync"]
       47 CALL                             R5 4 1
       48 NEWCLOSURE                       R8 P0
       49 CAPTURE                          VAL R0
       50 CAPTURE                          VAL R2
       51 CAPTURE                          VAL R3
       52 CAPTURE                          UPVAL U2
       53 CAPTURE                          VAL R1
       54 CAPTURE                          UPVAL U3
       55 NAMECALL                         R6 R5 K12 ["andThen"]
       57 CALL                             R6 2 1
       58 NEWCLOSURE                       R8 P1
       59 CAPTURE                          VAL R0
       60 CAPTURE                          UPVAL U4
       61 CAPTURE                          UPVAL U5
       62 NAMECALL                         R6 R6 K13 ["catch"]
       64 CALL                             R6 2 0
       65 RETURN                           R0 0

PROTO_100:
        0 GETTABLEKS                       R3 R2 K0 ["Path"]
        2 JUMPIFNOTEQKS                    R3 K1 [""] ; [+7]
        4 MOVE                             R6 R1
        5 MOVE                             R7 R2
        6 NAMECALL                         R4 R0 K2 ["_requestCreateFolder"]
        8 CALL                             R4 3 0
        9 RETURN                           R0 0
       10 MOVE                             R6 R1
       11 MOVE                             R7 R2
       12 NAMECALL                         R4 R0 K3 ["_requestRenameFolder"]
       14 CALL                             R4 3 0
       15 RETURN                           R0 0

PROTO_101:
        0 NAMECALL                         R3 R0 K0 ["getCurrentShownScope"]
        2 CALL                             R3 1 1
        3 GETTABLEKS                       R4 R0 K1 ["_itemsCache"]
        5 GETTABLEKS                       R6 R3 K2 ["Uid"]
        7 MOVE                             R7 R2
        8 NAMECALL                         R4 R4 K3 ["getItem"]
       10 CALL                             R4 3 1
       11 GETUPVAL                         R5 0
       12 MOVE                             R6 R4
       13 GETTABLEKS                       R7 R3 K2 ["Uid"]
       15 CALL                             R5 2 1
       16 MOVE                             R8 R1
       17 MOVE                             R9 R5
       18 NAMECALL                         R6 R0 K4 ["uploadStagedFolder"]
       20 CALL                             R6 3 0
       21 RETURN                           R0 0

PROTO_102:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_destroyed"]
        3 JUMPIFNOT                        R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 1
        6 JUMPIF                           R1 ; [+4]
        7 GETUPVAL                         R1 0
        8 NAMECALL                         R1 R1 K1 ["getCurrentShownScope"]
       10 CALL                             R1 1 1
       11 GETUPVAL                         R2 0
       12 GETUPVAL                         R4 2
       13 GETTABLEKS                       R5 R1 K2 ["Uid"]
       15 NAMECALL                         R2 R2 K3 ["removeItemAndUpdateRender"]
       17 CALL                             R2 3 0
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K4 ["_itemsCache"]
       21 GETUPVAL                         R4 3
       22 GETUPVAL                         R5 2
       23 CALL                             R4 1 -1
       24 NAMECALL                         R2 R2 K5 ["removeScope"]
       26 CALL                             R2 -1 0
       27 GETUPVAL                         R2 0
       28 GETTABLEKS                       R2 R2 K6 ["_explorerController"]
       30 GETUPVAL                         R4 2
       31 NAMECALL                         R2 R2 K7 ["handleDeletedFolder"]
       33 CALL                             R2 2 0
       34 GETUPVAL                         R2 4
       35 GETTABLEKS                       R2 R2 K8 ["sendDeleteFolderEvent"]
       37 NEWTABLE                         R3 0 0
       39 DUPTABLE                         R4 K13 [{"ExplorerController", "LayoutController", "ItemsController", "SearchController"}]
       40 GETUPVAL                         R5 0
       41 GETTABLEKS                       R5 R5 K6 ["_explorerController"]
       43 SETTABLEKS                       R5 R4 K9 ["ExplorerController"]
       45 GETUPVAL                         R5 0
       46 GETTABLEKS                       R5 R5 K14 ["_layoutController"]
       48 SETTABLEKS                       R5 R4 K10 ["LayoutController"]
       50 GETUPVAL                         R5 0
       51 SETTABLEKS                       R5 R4 K11 ["ItemsController"]
       53 GETUPVAL                         R5 0
       54 GETTABLEKS                       R5 R5 K15 ["_searchController"]
       56 SETTABLEKS                       R5 R4 K12 ["SearchController"]
       58 CALL                             R2 2 0
       59 RETURN                           R0 0

PROTO_103:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_destroyed"]
        3 JUMPIFNOT                        R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R2 1
        6 CALL                             R2 0 1
        7 JUMPIFNOT                        R2 ; [+6]
        8 GETTABLEKS                       R1 R0 K1 ["responseBody"]
       10 JUMPIF                           R1 ; [+4]
       11 NEWTABLE                         R1 0 0
       13 JUMP                             ; [+1]
       14 MOVE                             R1 R0
       15 GETIMPORT                        R3 K4 [string.find]
       17 GETTABLEKS                       R5 R1 K6 ["message"]
       19 ORK                              R4 R5 K5 [""]
       20 LOADK                            R5 K7 ["must be empty"]
       21 CALL                             R3 2 1
       22 JUMPIFNOT                        R3 ; [+2]
       23 LOADN                            R2 1
       24 JUMP                             ; [+2]
       25 GETTABLEKS                       R2 R1 K8 ["code"]
       27 LOADK                            R3 K9 ["DeleteFolderFailed"]
       28 JUMPIFNOT                        R2 ; [+7]
       29 GETUPVAL                         R5 2
       30 GETTABLEKS                       R5 R5 K10 ["ErrorTypeLookup"]
       32 GETTABLEKS                       R5 R5 K11 ["DeleteFolder"]
       34 GETTABLE                         R4 R5 R2
       35 OR                               R3 R4 R3
       36 GETUPVAL                         R4 3
       37 CALL                             R4 0 1
       38 JUMPIFNOT                        R4 ; [+18]
       39 GETUPVAL                         R4 4
       40 GETTABLEKS                       R4 R4 K12 ["showSnackbar"]
       42 DUPTABLE                         R5 K15 [{"LocalizableMessage", "Type"}]
       43 DUPTABLE                         R6 K19 [{["Key"] = "Toast", ["SubKey"]}]
       44 SETTABLEKS                       R3 R6 K18 ["SubKey"]
       46 SETTABLEKS                       R6 R5 K13 ["LocalizableMessage"]
       48 GETUPVAL                         R6 4
       49 GETTABLEKS                       R6 R6 K20 ["SnackbarType"]
       51 GETTABLEKS                       R6 R6 K21 ["Error"]
       53 SETTABLEKS                       R6 R5 K14 ["Type"]
       55 CALL                             R4 1 0
       56 RETURN                           R0 0
       57 GETUPVAL                         R4 0
       58 GETTABLEKS                       R4 R4 K22 ["_pluginController"]
       60 DUPTABLE                         R6 K19 [{["Key"] = "Toast", ["SubKey"]}]
       61 SETTABLEKS                       R3 R6 K18 ["SubKey"]
       63 NAMECALL                         R4 R4 K23 ["showToast"]
       65 CALL                             R4 2 0
       66 RETURN                           R0 0

PROTO_104:
        0 GETTABLEKS                       R3 R0 K0 ["_pluginController"]
        2 NAMECALL                         R3 R3 K1 ["getPluginSessionId"]
        4 CALL                             R3 1 1
        5 GETUPVAL                         R5 0
        6 CALL                             R5 0 1
        7 JUMPIFNOT                        R5 ; [+9]
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K2 ["Networking"]
       11 GETTABLEKS                       R4 R4 K3 ["deleteFolderAsync"]
       13 MOVE                             R5 R1
       14 MOVE                             R6 R3
       15 CALL                             R4 2 1
       16 JUMP                             ; [+7]
       17 GETTABLEKS                       R4 R0 K4 ["_networking"]
       19 MOVE                             R6 R1
       20 MOVE                             R7 R3
       21 NAMECALL                         R4 R4 K3 ["deleteFolderAsync"]
       23 CALL                             R4 3 1
       24 NEWCLOSURE                       R7 P0
       25 CAPTURE                          VAL R0
       26 CAPTURE                          VAL R2
       27 CAPTURE                          VAL R1
       28 CAPTURE                          UPVAL U2
       29 CAPTURE                          UPVAL U3
       30 NAMECALL                         R5 R4 K5 ["andThen"]
       32 CALL                             R5 2 1
       33 NEWCLOSURE                       R7 P1
       34 CAPTURE                          VAL R0
       35 CAPTURE                          UPVAL U0
       36 CAPTURE                          UPVAL U4
       37 CAPTURE                          UPVAL U5
       38 CAPTURE                          UPVAL U6
       39 NAMECALL                         R5 R5 K6 ["catch"]
       41 CALL                             R5 2 0
       42 RETURN                           R0 0

PROTO_105:
        0 NAMECALL                         R2 R0 K0 ["getCurrentShownScope"]
        2 CALL                             R2 1 1
        3 GETTABLEKS                       R4 R0 K1 ["_renderItems"]
        5 GETTABLE                         R3 R4 R1
        6 GETTABLEKS                       R4 R0 K2 ["_itemsCache"]
        8 GETTABLEKS                       R6 R2 K3 ["Uid"]
       10 MOVE                             R7 R3
       11 GETUPVAL                         R8 0
       12 GETTABLEKS                       R8 R8 K4 ["AssetInfoField"]
       14 GETTABLEKS                       R8 R8 K5 ["AssetType"]
       16 NAMECALL                         R4 R4 K6 ["getItemField"]
       18 CALL                             R4 4 1
       19 GETUPVAL                         R5 1
       20 GETTABLEKS                       R5 R5 K7 ["count"]
       22 GETTABLEKS                       R6 R0 K8 ["_selection"]
       24 CALL                             R5 1 1
       25 JUMPIFNOTEQKN                    R5 K9 [1] ; [+30]
       27 GETUPVAL                         R6 0
       28 GETTABLEKS                       R6 R6 K5 ["AssetType"]
       30 GETTABLEKS                       R6 R6 K10 ["Place"]
       32 JUMPIFNOTEQ                      R4 R6 ; [+23]
       34 GETTABLEKS                       R6 R0 K2 ["_itemsCache"]
       36 GETTABLEKS                       R8 R2 K3 ["Uid"]
       38 MOVE                             R9 R3
       39 GETUPVAL                         R10 0
       40 GETTABLEKS                       R10 R10 K4 ["AssetInfoField"]
       42 GETTABLEKS                       R10 R10 K11 ["AssetId"]
       44 NAMECALL                         R6 R6 K6 ["getItemField"]
       46 CALL                             R6 4 1
       47 NAMECALL                         R7 R0 K12 ["getPlugin"]
       49 CALL                             R7 1 1
       50 LOADK                            R9 K13 ["OnOpenPlace"]
       51 MOVE                             R10 R6
       52 NAMECALL                         R7 R7 K14 ["Invoke"]
       54 CALL                             R7 3 0
       55 RETURN                           R0 0
       56 JUMPIFNOTEQKN                    R5 K9 [1] ; [+13]
       58 GETUPVAL                         R6 0
       59 GETTABLEKS                       R6 R6 K5 ["AssetType"]
       61 GETTABLEKS                       R6 R6 K15 ["Folder"]
       63 JUMPIFNOTEQ                      R4 R6 ; [+6]
       65 MOVE                             R8 R3
       66 NAMECALL                         R6 R0 K16 ["_goToFolder"]
       68 CALL                             R6 2 0
       69 RETURN                           R0 0
       70 GETUPVAL                         R6 2
       71 CALL                             R6 0 1
       72 JUMPIFNOT                        R6 ; [+9]
       73 GETUPVAL                         R6 3
       74 MOVE                             R7 R4
       75 CALL                             R6 1 1
       76 JUMPIF                           R6 ; [+5]
       77 NAMECALL                         R6 R0 K17 ["selectionHasInsertableAssets"]
       79 CALL                             R6 1 1
       80 JUMPIF                           R6 ; [+1]
       81 RETURN                           R0 0
       82 GETTABLEKS                       R6 R0 K18 ["_analyticsState"]
       84 SETTABLEKS                       R1 R6 K19 ["Position"]
       86 GETTABLEKS                       R6 R0 K18 ["_analyticsState"]
       88 LOADK                            R7 K20 ["double_click"]
       89 SETTABLEKS                       R7 R6 K21 ["Action"]
       91 GETUPVAL                         R6 4
       92 CALL                             R6 0 1
       93 JUMPIFNOT                        R6 ; [+16]
       94 GETUPVAL                         R6 5
       95 GETTABLEKS                       R6 R6 K22 ["showSnackbar"]
       97 DUPTABLE                         R7 K25 [{"LocalizableMessage", "Type"}]
       98 DUPTABLE                         R8 K30 [{["Key"] = "Toast", ["SubKey"] = "InsertingAssets"}]
       99 SETTABLEKS                       R8 R7 K23 ["LocalizableMessage"]
      101 GETUPVAL                         R8 5
      102 GETTABLEKS                       R8 R8 K31 ["SnackbarType"]
      104 GETTABLEKS                       R8 R8 K32 ["Info"]
      106 SETTABLEKS                       R8 R7 K24 ["Type"]
      108 CALL                             R6 1 0
      109 JUMP                             ; [+7]
      110 DUPTABLE                         R6 K30 [{["Key"] = "Toast", ["SubKey"] = "InsertingAssets"}]
      111 GETTABLEKS                       R7 R0 K33 ["_pluginController"]
      113 MOVE                             R9 R6
      114 NAMECALL                         R7 R7 K34 ["showToast"]
      116 CALL                             R7 2 0
      117 GETUPVAL                         R6 6
      118 MOVE                             R7 R0
      119 CALL                             R6 1 0
      120 RETURN                           R0 0

PROTO_106:
        0 GETTABLEKS                       R3 R0 K0 ["_renderItems"]
        2 GETTABLE                         R2 R3 R1
        3 SETTABLEKS                       R2 R0 K1 ["_lastItemPathClicked"]
        5 RETURN                           R0 0

PROTO_107:
        0 GETTABLEKS                       R6 R0 K0 ["_renderItems"]
        2 GETTABLE                         R5 R6 R3
        3 JUMPIF                           R5 ; [+1]
        4 RETURN                           R0 0
        5 JUMPIF                           R4 ; [+5]
        6 GETTABLEKS                       R6 R0 K1 ["_lastItemPathClicked"]
        8 JUMPIFEQ                         R6 R5 ; [+2]
       10 RETURN                           R0 0
       11 JUMPIFNOT                        R2 ; [+11]
       12 NEWTABLE                         R8 0 1
       14 MOVE                             R9 R5
       15 SETLIST                          R8 R9 1 [1]
       17 NAMECALL                         R6 R0 K2 ["modifySelection"]
       19 CALL                             R6 2 0
       20 SETTABLEKS                       R3 R0 K3 ["_selectStartIndex"]
       22 JUMP                             ; [+28]
       23 JUMPIFNOT                        R1 ; [+15]
       24 SETTABLEKS                       R3 R0 K4 ["_selectEndIndex"]
       26 GETUPVAL                         R6 0
       27 GETTABLEKS                       R7 R0 K0 ["_renderItems"]
       29 GETTABLEKS                       R8 R0 K3 ["_selectStartIndex"]
       31 GETTABLEKS                       R9 R0 K4 ["_selectEndIndex"]
       33 CALL                             R6 3 1
       34 MOVE                             R9 R6
       35 NAMECALL                         R7 R0 K5 ["setSelection"]
       37 CALL                             R7 2 0
       38 JUMP                             ; [+12]
       39 NEWTABLE                         R8 0 1
       41 MOVE                             R9 R5
       42 SETLIST                          R8 R9 1 [1]
       44 NAMECALL                         R6 R0 K5 ["setSelection"]
       46 CALL                             R6 2 0
       47 MOVE                             R8 R3
       48 NAMECALL                         R6 R0 K6 ["syncSelectionIndices"]
       50 CALL                             R6 2 0
       51 GETTABLEKS                       R6 R0 K7 ["_layoutController"]
       53 MOVE                             R8 R3
       54 NAMECALL                         R6 R6 K8 ["scrollToItem"]
       56 CALL                             R6 2 0
       57 RETURN                           R0 0

PROTO_108:
        0 GETTABLEKS                       R4 R0 K0 ["_selectEndIndex"]
        2 ADD                              R3 R4 R2
        3 MOVE                             R6 R1
        4 LOADB                            R7 0
        5 MOVE                             R8 R3
        6 LOADB                            R9 1
        7 NAMECALL                         R4 R0 K1 ["changeSelection"]
        9 CALL                             R4 5 0
       10 JUMPIF                           R1 ; [+3]
       11 NAMECALL                         R4 R0 K2 ["syncSelectionIndices"]
       13 CALL                             R4 1 0
       14 RETURN                           R0 0

PROTO_109:
        0 JUMPIFNOT                        R1 ; [+2]
        1 SETTABLEKS                       R1 R0 K0 ["_selectStartIndex"]
        3 GETTABLEKS                       R2 R0 K0 ["_selectStartIndex"]
        5 SETTABLEKS                       R2 R0 K1 ["_selectEndIndex"]
        7 RETURN                           R0 0

PROTO_110:
        0 NAMECALL                         R2 R0 K0 ["getItemsCache"]
        2 CALL                             R2 1 1
        3 NAMECALL                         R3 R0 K1 ["getCurrentShownScope"]
        5 CALL                             R3 1 1
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K2 ["keys"]
        9 NAMECALL                         R5 R0 K3 ["getSelection"]
       11 CALL                             R5 1 -1
       12 CALL                             R4 -1 1
       13 LENGTH                           R5 R4
       14 JUMPIFEQKN                       R5 K4 [1] ; [+3]
       16 LOADNIL                          R5
       17 RETURN                           R5 1
       18 GETTABLEKS                       R7 R3 K5 ["Uid"]
       20 GETTABLEN                        R8 R4 1
       21 NAMECALL                         R5 R2 K6 ["getItem"]
       23 CALL                             R5 3 1
       24 JUMPIFNOT                        R5 ; [+7]
       25 JUMPIFEQKNIL                     R1 ; [+5]
       27 GETTABLEKS                       R6 R5 K7 ["AssetType"]
       29 JUMPIFNOTEQ                      R6 R1 ; [+2]
       31 RETURN                           R5 1
       32 LOADNIL                          R6
       33 RETURN                           R6 1

PROTO_111:
        0 NAMECALL                         R2 R0 K0 ["getCurrentShownScope"]
        2 CALL                             R2 1 1
        3 GETTABLEKS                       R3 R0 K1 ["_itemsCache"]
        5 GETTABLEKS                       R5 R2 K2 ["Uid"]
        7 MOVE                             R6 R1
        8 NAMECALL                         R3 R3 K3 ["getItem"]
       10 CALL                             R3 3 -1
       11 RETURN                           R3 -1

PROTO_112:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+16]
        3 MOVE                             R4 R1
        4 NAMECALL                         R2 R0 K0 ["getItemInfo"]
        6 CALL                             R2 2 1
        7 JUMPIFNOT                        R2 ; [+3]
        8 GETTABLEKS                       R3 R2 K1 ["VersionNumber"]
       10 JUMP                             ; [+1]
       11 LOADNIL                          R3
       12 GETTABLEKS                       R5 R0 K2 ["_assetTechnicalDetailsVersions"]
       14 GETTABLE                         R4 R5 R1
       15 JUMPIFEQ                         R4 R3 ; [+3]
       17 LOADNIL                          R4
       18 RETURN                           R4 1
       19 GETTABLEKS                       R3 R0 K3 ["_assetTechnicalDetails"]
       21 GETTABLE                         R2 R3 R1
       22 RETURN                           R2 1

PROTO_113:
        0 MOVE                             R4 R1
        1 NAMECALL                         R2 R0 K0 ["getItemInfo"]
        3 CALL                             R2 2 1
        4 JUMPIFNOT                        R2 ; [+10]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R5 R2 K1 ["AssetType"]
        8 GETTABLE                         R3 R4 R5
        9 JUMPIFNOT                        R3 ; [+5]
       10 GETTABLEKS                       R3 R2 K2 ["AssetId"]
       12 JUMPIFEQKN                       R3 K3 [0] ; [+2]
       14 RETURN                           R2 1
       15 LOADNIL                          R3
       16 RETURN                           R3 1

PROTO_114:
        0 MOVE                             R5 R1
        1 NAMECALL                         R3 R0 K0 ["_getTechnicalDetailsItem"]
        3 CALL                             R3 2 1
        4 JUMPIFNOTEQKNIL                  R3 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_115:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_116:
        0 MOVE                             R1 R0
        1 GETUPVAL                         R2 0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_117:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_destroyed"]
        3 JUMPIFNOT                        R1 ; [+1]
        4 RETURN                           R0 0
        5 JUMPIF                           R0 ; [+1]
        6 RETURN                           R0 1
        7 GETUPVAL                         R1 1
        8 CALL                             R1 0 1
        9 JUMPIFNOT                        R1 ; [+23]
       10 GETUPVAL                         R1 0
       11 GETUPVAL                         R3 2
       12 NAMECALL                         R1 R1 K1 ["getItemInfo"]
       14 CALL                             R1 2 1
       15 JUMPIFNOT                        R1 ; [+9]
       16 GETTABLEKS                       R2 R1 K2 ["VersionNumber"]
       18 GETUPVAL                         R3 3
       19 GETTABLEKS                       R3 R3 K2 ["VersionNumber"]
       21 JUMPIFEQ                         R2 R3 ; [+3]
       23 LOADNIL                          R2
       24 RETURN                           R2 1
       25 GETUPVAL                         R2 0
       26 GETTABLEKS                       R2 R2 K3 ["_assetTechnicalDetailsVersions"]
       28 GETUPVAL                         R3 2
       29 GETUPVAL                         R4 3
       30 GETTABLEKS                       R4 R4 K2 ["VersionNumber"]
       32 SETTABLE                         R4 R2 R3
       33 GETUPVAL                         R1 0
       34 GETTABLEKS                       R1 R1 K4 ["_assetTechnicalDetails"]
       36 GETUPVAL                         R2 2
       37 SETTABLE                         R0 R1 R2
       38 RETURN                           R0 1

PROTO_118:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_destroyed"]
        3 JUMPIFNOT                        R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 1
        6 LOADK                            R2 K1 ["Error fetching asset technical details: %*"]
        7 GETUPVAL                         R4 2
        8 GETTABLEKS                       R4 R4 K2 ["pretty"]
       10 MOVE                             R5 R0
       11 CALL                             R4 1 1
       12 NAMECALL                         R2 R2 K3 ["format"]
       14 CALL                             R2 2 1
       15 LOADK                            R3 K4 ["WARN"]
       16 CALL                             R1 2 0
       17 RETURN                           R0 0

PROTO_119:
        0 MOVE                             R4 R1
        1 NAMECALL                         R2 R0 K0 ["_getTechnicalDetailsItem"]
        3 CALL                             R2 2 1
        4 JUMPIF                           R2 ; [+6]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["new"]
        8 DUPCLOSURE                       R4 K2 [PROTO_115]
        9 CALL                             R3 1 -1
       10 RETURN                           R3 -1
       11 MOVE                             R5 R1
       12 NAMECALL                         R3 R0 K3 ["getAssetTechnicalDetails"]
       14 CALL                             R3 2 1
       15 JUMPIFNOT                        R3 ; [+7]
       16 GETUPVAL                         R4 0
       17 GETTABLEKS                       R4 R4 K1 ["new"]
       19 NEWCLOSURE                       R5 P1
       20 CAPTURE                          VAL R3
       21 CALL                             R4 1 -1
       22 RETURN                           R4 -1
       23 GETUPVAL                         R5 1
       24 GETTABLEKS                       R6 R2 K4 ["AssetType"]
       26 GETTABLE                         R4 R5 R6
       27 GETTABLEKS                       R5 R0 K5 ["_networking"]
       29 GETTABLEKS                       R6 R2 K6 ["AssetId"]
       31 CALL                             R4 2 1
       32 NEWCLOSURE                       R6 P2
       33 CAPTURE                          VAL R0
       34 CAPTURE                          UPVAL U2
       35 CAPTURE                          VAL R1
       36 CAPTURE                          VAL R2
       37 NAMECALL                         R4 R4 K7 ["andThen"]
       39 CALL                             R4 2 1
       40 NEWCLOSURE                       R6 P3
       41 CAPTURE                          VAL R0
       42 CAPTURE                          UPVAL U3
       43 CAPTURE                          UPVAL U4
       44 NAMECALL                         R4 R4 K8 ["catch"]
       46 CALL                             R4 2 -1
       47 RETURN                           R4 -1

PROTO_120:
        0 GETTABLEKS                       R3 R0 K0 ["_assetSharing"]
        2 GETTABLE                         R2 R3 R1
        3 RETURN                           R2 1

PROTO_121:
        0 LOADB                            R2 1
        1 GETTABLEKS                       R3 R1 K0 ["Source"]
        3 GETUPVAL                         R4 0
        4 GETTABLEKS                       R4 R4 K1 ["AssetSource"]
        6 GETTABLEKS                       R4 R4 K2 ["Uploaded"]
        8 JUMPIFEQ                         R3 R4 ; [+14]
       10 GETTABLEKS                       R3 R0 K3 ["_explorerController"]
       12 GETTABLEKS                       R5 R1 K4 ["Creator"]
       14 GETTABLEKS                       R5 R5 K5 ["Uid"]
       16 NAMECALL                         R3 R3 K6 ["getScopeWithUid"]
       18 CALL                             R3 2 1
       19 JUMPIFNOTEQKNIL                  R3 ; [+2]
       21 LOADB                            R2 0 +1
       22 LOADB                            R2 1
       23 RETURN                           R2 1

PROTO_122:
        0 LOADB                            R2 0
        1 NAMECALL                         R3 R0 K0 ["getCurrentShownScope"]
        3 CALL                             R3 1 1
        4 GETTABLEKS                       R3 R3 K1 ["Type"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K2 ["ScopeType"]
        9 GETTABLEKS                       R4 R4 K3 ["ProjectPlaces"]
       11 JUMPIFEQ                         R3 R4 ; [+10]
       13 MOVE                             R4 R1
       14 NAMECALL                         R2 R0 K4 ["isOwnedItem"]
       16 CALL                             R2 2 1
       17 JUMPIFNOT                        R2 ; [+4]
       18 GETUPVAL                         R2 1
       19 GETTABLEKS                       R3 R1 K5 ["AssetType"]
       21 CALL                             R2 1 1
       22 RETURN                           R2 1

PROTO_123:
        0 MOVE                             R4 R1
        1 NAMECALL                         R2 R0 K0 ["getItemInfo"]
        3 CALL                             R2 2 1
        4 JUMPIFNOT                        R2 ; [+27]
        5 NAMECALL                         R3 R0 K1 ["getCurrentShownScope"]
        7 CALL                             R3 1 1
        8 GETTABLEKS                       R3 R3 K2 ["Type"]
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K3 ["ScopeType"]
       13 GETTABLEKS                       R4 R4 K4 ["ProjectPlaces"]
       15 JUMPIFEQ                         R3 R4 ; [+16]
       17 MOVE                             R5 R2
       18 NAMECALL                         R3 R0 K5 ["isOwnedItem"]
       20 CALL                             R3 2 1
       21 JUMPIFNOT                        R3 ; [+10]
       22 GETUPVAL                         R3 1
       23 GETTABLEKS                       R4 R2 K6 ["AssetType"]
       25 CALL                             R3 1 1
       26 JUMPIFNOT                        R3 ; [+5]
       27 GETTABLEKS                       R3 R2 K7 ["AssetId"]
       29 JUMPIFEQKN                       R3 K8 [0] ; [+2]
       31 RETURN                           R2 1
       32 LOADNIL                          R3
       33 RETURN                           R3 1

PROTO_124:
        0 MOVE                             R5 R1
        1 NAMECALL                         R3 R0 K0 ["_getSharingItem"]
        3 CALL                             R3 2 1
        4 JUMPIFNOTEQKNIL                  R3 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_125:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_126:
        0 MOVE                             R1 R0
        1 GETUPVAL                         R2 0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_127:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_destroyed"]
        3 JUMPIFNOT                        R1 ; [+2]
        4 LOADNIL                          R1
        5 RETURN                           R1 1
        6 GETUPVAL                         R1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K1 ["_assetSharingEpoch"]
       10 JUMPIFEQ                         R1 R2 ; [+7]
       12 GETUPVAL                         R1 0
       13 GETUPVAL                         R3 2
       14 NAMECALL                         R1 R1 K2 ["fetchAssetSharingAsync"]
       16 CALL                             R1 2 -1
       17 RETURN                           R1 -1
       18 GETUPVAL                         R1 0
       19 GETTABLEKS                       R1 R1 K3 ["_assetSharing"]
       21 GETUPVAL                         R2 2
       22 SETTABLE                         R0 R1 R2
       23 RETURN                           R0 1

PROTO_128:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_destroyed"]
        3 JUMPIFNOT                        R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 1
        6 LOADK                            R2 K1 ["Error fetching asset sharing: %*"]
        7 GETUPVAL                         R4 2
        8 GETTABLEKS                       R4 R4 K2 ["pretty"]
       10 MOVE                             R5 R0
       11 CALL                             R4 1 1
       12 NAMECALL                         R2 R2 K3 ["format"]
       14 CALL                             R2 2 1
       15 LOADK                            R3 K4 ["WARN"]
       16 CALL                             R1 2 0
       17 RETURN                           R0 0

PROTO_129:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_destroyed"]
        3 JUMPIFNOT                        R1 ; [+2]
        4 LOADNIL                          R1
        5 RETURN                           R1 1
        6 GETUPVAL                         R1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K1 ["_assetSharingEpoch"]
       10 JUMPIFEQ                         R1 R2 ; [+7]
       12 GETUPVAL                         R1 0
       13 GETUPVAL                         R3 2
       14 NAMECALL                         R1 R1 K2 ["fetchAssetSharingAsync"]
       16 CALL                             R1 2 -1
       17 RETURN                           R1 -1
       18 GETUPVAL                         R1 0
       19 GETTABLEKS                       R1 R1 K3 ["_assetSharing"]
       21 GETUPVAL                         R2 2
       22 SETTABLE                         R0 R1 R2
       23 RETURN                           R0 1

PROTO_130:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_destroyed"]
        3 JUMPIFNOT                        R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 1
        6 LOADK                            R2 K1 ["Error fetching asset sharing: %*"]
        7 GETUPVAL                         R4 2
        8 GETTABLEKS                       R4 R4 K2 ["pretty"]
       10 MOVE                             R5 R0
       11 CALL                             R4 1 1
       12 NAMECALL                         R2 R2 K3 ["format"]
       14 CALL                             R2 2 1
       15 LOADK                            R3 K4 ["WARN"]
       16 CALL                             R1 2 0
       17 RETURN                           R0 0

PROTO_131:
        0 MOVE                             R4 R1
        1 NAMECALL                         R2 R0 K0 ["_getSharingItem"]
        3 CALL                             R2 2 1
        4 JUMPIF                           R2 ; [+6]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["new"]
        8 DUPCLOSURE                       R4 K2 [PROTO_125]
        9 CALL                             R3 1 -1
       10 RETURN                           R3 -1
       11 GETTABLEKS                       R4 R0 K3 ["_assetSharing"]
       13 GETTABLE                         R3 R4 R1
       14 JUMPIFNOT                        R3 ; [+7]
       15 GETUPVAL                         R4 0
       16 GETTABLEKS                       R4 R4 K1 ["new"]
       18 NEWCLOSURE                       R5 P1
       19 CAPTURE                          VAL R3
       20 CALL                             R4 1 -1
       21 RETURN                           R4 -1
       22 GETTABLEKS                       R4 R0 K4 ["_assetSharingEpoch"]
       24 GETUPVAL                         R5 1
       25 CALL                             R5 0 1
       26 JUMPIFNOT                        R5 ; [+25]
       27 GETUPVAL                         R5 2
       28 GETTABLEKS                       R5 R5 K5 ["Networking"]
       30 GETTABLEKS                       R5 R5 K6 ["fetchAssetPermissionsAsync"]
       32 GETTABLEKS                       R6 R2 K7 ["AssetId"]
       34 GETTABLEKS                       R7 R2 K8 ["Creator"]
       36 CALL                             R5 2 1
       37 NEWCLOSURE                       R7 P2
       38 CAPTURE                          VAL R0
       39 CAPTURE                          VAL R4
       40 CAPTURE                          VAL R1
       41 NAMECALL                         R5 R5 K9 ["andThen"]
       43 CALL                             R5 2 1
       44 NEWCLOSURE                       R7 P3
       45 CAPTURE                          VAL R0
       46 CAPTURE                          UPVAL U3
       47 CAPTURE                          UPVAL U4
       48 NAMECALL                         R5 R5 K10 ["catch"]
       50 CALL                             R5 2 -1
       51 RETURN                           R5 -1
       52 GETTABLEKS                       R5 R0 K11 ["_networking"]
       54 GETTABLEKS                       R7 R2 K7 ["AssetId"]
       56 GETTABLEKS                       R8 R2 K8 ["Creator"]
       58 NAMECALL                         R5 R5 K6 ["fetchAssetPermissionsAsync"]
       60 CALL                             R5 3 1
       61 NEWCLOSURE                       R7 P4
       62 CAPTURE                          VAL R0
       63 CAPTURE                          VAL R4
       64 CAPTURE                          VAL R1
       65 NAMECALL                         R5 R5 K9 ["andThen"]
       67 CALL                             R5 2 1
       68 NEWCLOSURE                       R7 P5
       69 CAPTURE                          VAL R0
       70 CAPTURE                          UPVAL U3
       71 CAPTURE                          UPVAL U4
       72 NAMECALL                         R5 R5 K10 ["catch"]
       74 CALL                             R5 2 -1
       75 RETURN                           R5 -1

PROTO_132:
        0 NEWTABLE                         R1 0 0
        2 SETTABLEKS                       R1 R0 K0 ["_assetSharing"]
        4 GETTABLEKS                       R1 R0 K1 ["_assetSharingEpoch"]
        6 ADDK                             R1 R1 K2 [1]
        7 SETTABLEKS                       R1 R0 K1 ["_assetSharingEpoch"]
        9 GETTABLEKS                       R1 R0 K3 ["OnAssetSharingChanged"]
       11 NAMECALL                         R1 R1 K4 ["Fire"]
       13 CALL                             R1 1 0
       14 RETURN                           R0 0

PROTO_133:
        0 NAMECALL                         R1 R0 K0 ["getItemsCache"]
        2 CALL                             R1 1 1
        3 NAMECALL                         R2 R0 K1 ["getCurrentShownScope"]
        5 CALL                             R2 1 1
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K2 ["keys"]
        9 NAMECALL                         R4 R0 K3 ["getSelection"]
       11 CALL                             R4 1 -1
       12 CALL                             R3 -1 1
       13 GETTABLEKS                       R6 R2 K4 ["Uid"]
       15 MOVE                             R7 R3
       16 GETUPVAL                         R8 1
       17 GETTABLEKS                       R8 R8 K5 ["AssetInfoField"]
       19 GETTABLEKS                       R8 R8 K6 ["AssetId"]
       21 NAMECALL                         R4 R1 K7 ["getData"]
       23 CALL                             R4 4 1
       24 RETURN                           R4 1

PROTO_134:
        0 NAMECALL                         R1 R0 K0 ["getItemsCache"]
        2 CALL                             R1 1 1
        3 NAMECALL                         R2 R0 K1 ["getCurrentShownScope"]
        5 CALL                             R2 1 1
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K2 ["keys"]
        9 NAMECALL                         R4 R0 K3 ["getSelection"]
       11 CALL                             R4 1 -1
       12 CALL                             R3 -1 1
       13 GETTABLEKS                       R6 R2 K4 ["Uid"]
       15 MOVE                             R7 R3
       16 GETUPVAL                         R8 1
       17 GETTABLEKS                       R8 R8 K5 ["AssetInfoField"]
       19 GETTABLEKS                       R8 R8 K6 ["AssetId"]
       21 NAMECALL                         R4 R1 K7 ["getData"]
       23 CALL                             R4 4 1
       24 GETTABLEKS                       R7 R2 K4 ["Uid"]
       26 MOVE                             R8 R3
       27 GETUPVAL                         R9 1
       28 GETTABLEKS                       R9 R9 K5 ["AssetInfoField"]
       30 GETTABLEKS                       R9 R9 K8 ["VersionNumber"]
       32 NAMECALL                         R5 R1 K7 ["getData"]
       34 CALL                             R5 4 1
       35 NEWTABLE                         R6 0 0
       37 MOVE                             R7 R5
       38 LOADNIL                          R8
       39 LOADNIL                          R9
       40 FORGPREP                         R7
       41 GETUPVAL                         R12 0
       42 GETTABLEKS                       R12 R12 K9 ["None"]
       44 JUMPIFEQ                         R11 R12 ; [+2]
       46 SETTABLE                         R11 R6 R10
       47 FORGLOOP                         R7 2 ; [-7]
       49 MOVE                             R7 R4
       50 MOVE                             R8 R6
       51 RETURN                           R7 2

PROTO_135:
        0 GETTABLEKS                       R1 R0 K0 ["_audioPreviewManager"]
        2 RETURN                           R1 1

PROTO_136:
        0 GETTABLEKS                       R1 R0 K0 ["_itemsCache"]
        2 RETURN                           R1 1

PROTO_137:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIF                           R2 ; [+2]
        3 LOADB                            R2 0
        4 RETURN                           R2 1
        5 GETTABLEKS                       R2 R1 K0 ["Type"]
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K1 ["ScopeType"]
       10 GETTABLEKS                       R3 R3 K2 ["ProjectPlaces"]
       12 JUMPIFNOTEQ                      R2 R3 ; [+3]
       14 LOADB                            R2 1
       15 RETURN                           R2 1
       16 NAMECALL                         R2 R0 K3 ["_getIsSearchActive"]
       18 CALL                             R2 1 1
       19 JUMPIFNOT                        R2 ; [+4]
       20 MOVE                             R4 R1
       21 NAMECALL                         R2 R0 K4 ["_isPlacesSearch"]
       23 CALL                             R2 2 1
       24 RETURN                           R2 1

PROTO_138:
        0 GETTABLEKS                       R2 R0 K0 ["_layoutController"]
        2 NAMECALL                         R2 R2 K1 ["getBrowserLayout"]
        4 CALL                             R2 1 1
        5 GETTABLEKS                       R2 R2 K2 ["ViewType"]
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K2 ["ViewType"]
       10 GETTABLEKS                       R3 R3 K3 ["Grid"]
       12 JUMPIFEQ                         R2 R3 ; [+2]
       14 LOADB                            R1 0 +1
       15 LOADB                            R1 1
       16 RETURN                           R1 1

PROTO_139:
        0 NEWTABLE                         R4 0 0
        2 NEWTABLE                         R5 0 0
        4 NEWTABLE                         R6 0 0
        6 GETTABLEKS                       R7 R0 K0 ["_itemsCache"]
        8 MOVE                             R9 R1
        9 NAMECALL                         R7 R7 K1 ["getScope"]
       11 CALL                             R7 2 1
       12 JUMPIFEQKNIL                     R7 ; [+45]
       14 GETTABLEKS                       R8 R7 K2 ["PathIndexMap"]
       16 LOADNIL                          R9
       17 LOADNIL                          R10
       18 FORGPREP                         R8
       19 GETTABLEKS                       R13 R0 K0 ["_itemsCache"]
       21 MOVE                             R15 R1
       22 MOVE                             R16 R11
       23 GETUPVAL                         R17 0
       24 GETTABLEKS                       R17 R17 K3 ["AssetInfoField"]
       26 GETTABLEKS                       R17 R17 K4 ["AssetId"]
       28 NAMECALL                         R13 R13 K5 ["getItemField"]
       30 CALL                             R13 4 1
       31 JUMPIFEQKNIL                     R13 ; [+24]
       33 SETTABLE                         R13 R6 R11
       34 GETTABLEKS                       R14 R0 K0 ["_itemsCache"]
       36 MOVE                             R16 R1
       37 MOVE                             R17 R11
       38 GETUPVAL                         R18 0
       39 GETTABLEKS                       R18 R18 K3 ["AssetInfoField"]
       41 GETTABLEKS                       R18 R18 K6 ["BranchSourcePlaceId"]
       43 NAMECALL                         R14 R14 K5 ["getItemField"]
       45 CALL                             R14 4 1
       46 JUMPIFEQKNIL                     R14 ; [+9]
       48 DUPTABLE                         R15 K9 [{"branchPlaceId", "sourcePlaceId"}]
       49 SETTABLEKS                       R13 R15 K7 ["branchPlaceId"]
       51 SETTABLEKS                       R14 R15 K8 ["sourcePlaceId"]
       53 SETTABLE                         R15 R4 R13
       54 LOADB                            R15 1
       55 SETTABLE                         R15 R5 R14
       56 FORGLOOP                         R8 1 ; [-38]
       58 NEWTABLE                         R8 0 0
       60 NEWTABLE                         R9 0 0
       62 MOVE                             R10 R2
       63 LOADNIL                          R11
       64 LOADNIL                          R12
       65 FORGPREP                         R10
       66 GETTABLE                         R15 R6 R14
       67 JUMPIFEQKNIL                     R15 ; [+9]
       69 FASTCALL2                        TABLE_INSERT R8 R15 ; [+5]
       71 MOVE                             R17 R8
       72 MOVE                             R18 R15
       73 GETIMPORT                        R16 K12 [table.insert]
       75 CALL                             R16 2 0
       76 SETTABLE                         R14 R9 R15
       77 FORGLOOP                         R10 2 ; [-12]
       79 NAMECALL                         R10 R0 K13 ["_isGridView"]
       81 CALL                             R10 1 1
       82 SETTABLEKS                       R10 R0 K14 ["_isPlaceTreeForGridView"]
       84 JUMPIF                           R3 ; [+3]
       85 GETTABLEKS                       R10 R0 K14 ["_isPlaceTreeForGridView"]
       87 JUMPIFNOT                        R10 ; [+35]
       88 MOVE                             R10 R9
       89 LOADNIL                          R11
       90 LOADNIL                          R12
       91 FORGPREP                         R10
       92 GETTABLE                         R16 R4 R13
       93 JUMPIFEQKNIL                     R16 ; [+7]
       95 GETUPVAL                         R15 0
       96 GETTABLEKS                       R15 R15 K15 ["PlaceKind"]
       98 GETTABLEKS                       R15 R15 K16 ["Branch"]
      100 JUMP                             ; [+13]
      101 GETTABLE                         R16 R5 R13
      102 JUMPIFNOT                        R16 ; [+6]
      103 GETUPVAL                         R15 0
      104 GETTABLEKS                       R15 R15 K15 ["PlaceKind"]
      106 GETTABLEKS                       R15 R15 K17 ["Source"]
      108 JUMP                             ; [+5]
      109 GETUPVAL                         R15 0
      110 GETTABLEKS                       R15 R15 K15 ["PlaceKind"]
      112 GETTABLEKS                       R15 R15 K18 ["Plain"]
      114 GETTABLEKS                       R16 R0 K19 ["_placeTreeInfoByPath"]
      116 DUPTABLE                         R17 K24 [{["kind"], ["isExpanded"] = False, ["canExpand"] = False}]
      117 SETTABLEKS                       R15 R17 K20 ["kind"]
      119 SETTABLE                         R17 R16 R14
      120 FORGLOOP                         R10 2 ; [-29]
      122 RETURN                           R2 1
      123 NEWTABLE                         R10 0 0
      125 GETUPVAL                         R11 1
      126 GETTABLEKS                       R11 R11 K25 ["buildPlaceTree"]
      128 MOVE                             R12 R8
      129 MOVE                             R13 R4
      130 CALL                             R11 2 3
      131 FORGPREP                         R11
      132 GETTABLEKS                       R17 R15 K26 ["id"]
      134 GETTABLE                         R16 R9 R17
      135 GETTABLEKS                       R18 R15 K27 ["branches"]
      137 JUMPIFNOTEQKNIL                  R18 ; [+2]
      139 LOADB                            R17 0 +1
      140 LOADB                            R17 1
      141 MOVE                             R18 R17
      142 JUMPIFNOT                        R18 ; [+7]
      143 GETTABLEKS                       R20 R0 K28 ["_expandedPlacePaths"]
      145 GETTABLE                         R19 R20 R16
      146 JUMPIFEQKB                       R19 TRUE ; [+2]
      148 LOADB                            R18 0 +1
      149 LOADB                            R18 1
      150 GETTABLEKS                       R20 R15 K20 ["kind"]
      152 GETUPVAL                         R21 0
      153 GETTABLEKS                       R21 R21 K15 ["PlaceKind"]
      155 GETTABLEKS                       R21 R21 K18 ["Plain"]
      157 JUMPIFNOTEQ                      R20 R21 ; [+11]
      159 GETTABLEKS                       R21 R15 K26 ["id"]
      161 GETTABLE                         R20 R5 R21
      162 JUMPIFNOT                        R20 ; [+6]
      163 GETUPVAL                         R19 0
      164 GETTABLEKS                       R19 R19 K15 ["PlaceKind"]
      166 GETTABLEKS                       R19 R19 K17 ["Source"]
      168 JUMP                             ; [+2]
      169 GETTABLEKS                       R19 R15 K20 ["kind"]
      171 GETTABLEKS                       R20 R0 K19 ["_placeTreeInfoByPath"]
      173 DUPTABLE                         R21 K29 [{"kind", "isExpanded", "canExpand"}]
      174 SETTABLEKS                       R19 R21 K20 ["kind"]
      176 SETTABLEKS                       R18 R21 K21 ["isExpanded"]
      178 SETTABLEKS                       R17 R21 K23 ["canExpand"]
      180 SETTABLE                         R21 R20 R16
      181 FASTCALL2                        TABLE_INSERT R10 R16 ; [+5]
      183 MOVE                             R21 R10
      184 MOVE                             R22 R16
      185 GETIMPORT                        R20 K12 [table.insert]
      187 CALL                             R20 2 0
      188 JUMPIFNOT                        R18 ; [+31]
      189 GETTABLEKS                       R20 R15 K27 ["branches"]
      191 JUMPIFNOT                        R20 ; [+28]
      192 GETTABLEKS                       R20 R15 K27 ["branches"]
      194 LOADNIL                          R21
      195 LOADNIL                          R22
      196 FORGPREP                         R20
      197 GETTABLEKS                       R26 R24 K26 ["id"]
      199 GETTABLE                         R25 R9 R26
      200 GETTABLEKS                       R26 R0 K19 ["_placeTreeInfoByPath"]
      202 DUPTABLE                         R27 K24 [{["kind"], ["isExpanded"] = False, ["canExpand"] = False}]
      203 GETUPVAL                         R28 0
      204 GETTABLEKS                       R28 R28 K15 ["PlaceKind"]
      206 GETTABLEKS                       R28 R28 K16 ["Branch"]
      208 SETTABLEKS                       R28 R27 K20 ["kind"]
      210 SETTABLE                         R27 R26 R25
      211 FASTCALL2                        TABLE_INSERT R10 R25 ; [+5]
      213 MOVE                             R27 R10
      214 MOVE                             R28 R25
      215 GETIMPORT                        R26 K12 [table.insert]
      217 CALL                             R26 2 0
      218 FORGLOOP                         R20 2 ; [-22]
      220 FORGLOOP                         R11 2 ; [-89]
      222 RETURN                           R10 1

PROTO_140:
        0 GETTABLEKS                       R3 R0 K0 ["_placeTreeInfoByPath"]
        2 GETTABLE                         R2 R3 R1
        3 RETURN                           R2 1

PROTO_141:
        0 GETTABLEKS                       R3 R0 K0 ["_expandedPlacePaths"]
        2 GETTABLE                         R2 R3 R1
        3 JUMPIFNOT                        R2 ; [+5]
        4 GETTABLEKS                       R2 R0 K0 ["_expandedPlacePaths"]
        6 LOADNIL                          R3
        7 SETTABLE                         R3 R2 R1
        8 JUMP                             ; [+4]
        9 GETTABLEKS                       R2 R0 K0 ["_expandedPlacePaths"]
       11 LOADB                            R3 1
       12 SETTABLE                         R3 R2 R1
       13 NAMECALL                         R2 R0 K1 ["_regroupPlaceRows"]
       15 CALL                             R2 1 0
       16 RETURN                           R0 0

PROTO_142:
        0 GETTABLEKS                       R2 R0 K0 ["_renderItems"]
        2 GETTABLEKS                       R3 R0 K1 ["_selectStartIndex"]
        4 GETTABLE                         R1 R2 R3
        5 GETTABLEKS                       R3 R0 K0 ["_renderItems"]
        7 GETTABLEKS                       R4 R0 K2 ["_selectEndIndex"]
        9 GETTABLE                         R2 R3 R4
       10 NAMECALL                         R3 R0 K3 ["_createRenderItems"]
       12 CALL                             R3 1 0
       13 NEWTABLE                         R3 0 0
       15 GETTABLEKS                       R4 R0 K0 ["_renderItems"]
       17 LOADNIL                          R5
       18 LOADNIL                          R6
       19 FORGPREP                         R4
       20 LOADB                            R9 1
       21 SETTABLE                         R9 R3 R8
       22 FORGLOOP                         R4 2 ; [-3]
       24 NEWTABLE                         R4 0 0
       26 LOADB                            R5 0
       27 GETTABLEKS                       R6 R0 K4 ["_selection"]
       29 LOADNIL                          R7
       30 LOADNIL                          R8
       31 FORGPREP                         R6
       32 GETTABLE                         R11 R3 R9
       33 JUMPIFNOT                        R11 ; [+8]
       34 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       36 MOVE                             R12 R4
       37 MOVE                             R13 R9
       38 GETIMPORT                        R11 K7 [table.insert]
       40 CALL                             R11 2 0
       41 JUMP                             ; [+1]
       42 LOADB                            R5 1
       43 FORGLOOP                         R6 1 ; [-12]
       45 JUMPIFNOT                        R5 ; [+4]
       46 MOVE                             R8 R4
       47 NAMECALL                         R6 R0 K8 ["setSelection"]
       49 CALL                             R6 2 0
       50 JUMPIFEQKNIL                     R1 ; [+9]
       52 GETIMPORT                        R9 K11 [table.find]
       54 GETTABLEKS                       R10 R0 K0 ["_renderItems"]
       56 MOVE                             R11 R1
       57 CALL                             R9 2 1
       58 ORK                              R8 R9 K9 [1]
       59 JUMP                             ; [+1]
       60 LOADN                            R8 1
       61 NAMECALL                         R6 R0 K12 ["syncSelectionIndices"]
       63 CALL                             R6 2 0
       64 JUMPIFEQKNIL                     R2 ; [+8]
       66 GETIMPORT                        R6 K11 [table.find]
       68 GETTABLEKS                       R7 R0 K0 ["_renderItems"]
       70 MOVE                             R8 R2
       71 CALL                             R6 2 1
       72 JUMP                             ; [+1]
       73 LOADNIL                          R6
       74 JUMPIFEQKNIL                     R6 ; [+3]
       76 SETTABLEKS                       R6 R0 K2 ["_selectEndIndex"]
       78 RETURN                           R0 0

PROTO_143:
        0 GETTABLEKS                       R1 R0 K0 ["_renderItems"]
        2 RETURN                           R1 1

PROTO_144:
        0 NAMECALL                         R2 R0 K0 ["getCurrentShownScope"]
        2 CALL                             R2 1 1
        3 GETTABLEKS                       R3 R0 K1 ["_itemsCache"]
        5 GETTABLEKS                       R5 R2 K2 ["Uid"]
        7 NAMECALL                         R3 R3 K3 ["getScope"]
        9 CALL                             R3 2 1
       10 JUMPIFNOTEQKNIL                  R3 ; [+2]
       12 RETURN                           R0 0
       13 GETTABLEKS                       R3 R0 K1 ["_itemsCache"]
       15 GETTABLEKS                       R5 R2 K2 ["Uid"]
       17 NAMECALL                         R3 R3 K3 ["getScope"]
       19 CALL                             R3 2 1
       20 GETTABLEKS                       R4 R3 K4 ["NextPageToken"]
       22 JUMPIFNOTEQKNIL                  R4 ; [+2]
       24 RETURN                           R0 0
       25 MOVE                             R6 R2
       26 NAMECALL                         R4 R0 K5 ["_isPlaceBranchScope"]
       28 CALL                             R4 2 1
       29 JUMPIFNOT                        R4 ; [+6]
       30 GETTABLEKS                       R4 R3 K6 ["PendingRequestChains"]
       32 LOADN                            R5 0
       33 JUMPIFNOTLT                      R5 R4 ; [+2]
       35 RETURN                           R0 0
       36 GETTABLEKS                       R4 R2 K7 ["Type"]
       38 GETUPVAL                         R5 0
       39 GETTABLEKS                       R5 R5 K8 ["ScopeType"]
       41 GETTABLEKS                       R5 R5 K9 ["RecentUploads"]
       43 JUMPIFNOTEQ                      R4 R5 ; [+2]
       45 RETURN                           R0 0
       46 NAMECALL                         R4 R0 K10 ["_getIsSearchActive"]
       48 CALL                             R4 1 1
       49 JUMPIFNOT                        R4 ; [+75]
       50 GETTABLEKS                       R4 R0 K11 ["_searchController"]
       52 NAMECALL                         R4 R4 K12 ["getSearchOptions"]
       54 CALL                             R4 1 1
       55 GETTABLEKS                       R5 R4 K13 ["ScopeInfo"]
       57 GETTABLEKS                       R6 R0 K1 ["_itemsCache"]
       59 GETTABLEKS                       R8 R5 K2 ["Uid"]
       61 NAMECALL                         R6 R6 K3 ["getScope"]
       63 CALL                             R6 2 1
       64 LOADB                            R7 1
       65 SETTABLEKS                       R7 R6 K14 ["Loading"]
       67 GETTABLEKS                       R7 R6 K6 ["PendingRequestChains"]
       69 ADDK                             R7 R7 K15 [1]
       70 SETTABLEKS                       R7 R6 K6 ["PendingRequestChains"]
       72 MOVE                             R9 R5
       73 NAMECALL                         R7 R0 K16 ["_getNewItemsHandler"]
       75 CALL                             R7 2 1
       76 MOVE                             R10 R5
       77 NAMECALL                         R8 R0 K17 ["_isPlacesSearch"]
       79 CALL                             R8 2 1
       80 JUMPIFNOT                        R8 ; [+16]
       81 GETTABLEKS                       R8 R0 K18 ["_networking"]
       83 MOVE                             R12 R5
       84 NAMECALL                         R10 R0 K19 ["_getPlacesRequestScope"]
       86 CALL                             R10 2 1
       87 GETTABLEKS                       R11 R6 K4 ["NextPageToken"]
       89 MOVE                             R12 R7
       90 NAMECALL                         R13 R0 K20 ["_getFetchErrorCallback"]
       92 CALL                             R13 1 -1
       93 NAMECALL                         R8 R8 K21 ["fetchAssetsAsync"]
       95 CALL                             R8 -1 0
       96 RETURN                           R0 0
       97 DUPTABLE                         R8 K24 [{"SearchTerm", "AssetTypes", "ScopeInfo"}]
       98 GETTABLEKS                       R9 R0 K11 ["_searchController"]
      100 NAMECALL                         R9 R9 K25 ["getActiveSearchTerm"]
      102 CALL                             R9 1 1
      103 SETTABLEKS                       R9 R8 K22 ["SearchTerm"]
      105 MOVE                             R11 R5
      106 NAMECALL                         R9 R0 K26 ["_getSearchAssetTypes"]
      108 CALL                             R9 2 1
      109 SETTABLEKS                       R9 R8 K23 ["AssetTypes"]
      111 SETTABLEKS                       R5 R8 K13 ["ScopeInfo"]
      113 GETTABLEKS                       R9 R0 K18 ["_networking"]
      115 MOVE                             R11 R8
      116 GETTABLEKS                       R12 R6 K4 ["NextPageToken"]
      118 MOVE                             R13 R7
      119 GETTABLEKS                       R14 R0 K27 ["_fetchAssetsErrorCallback"]
      121 NAMECALL                         R9 R9 K28 ["searchAssetsAsync"]
      123 CALL                             R9 5 0
      124 RETURN                           R0 0
      125 GETTABLEKS                       R4 R0 K29 ["_pluginController"]
      127 NAMECALL                         R4 R4 K30 ["getCurrentScope"]
      129 CALL                             R4 1 1
      130 MOVE                             R7 R4
      131 NAMECALL                         R5 R0 K16 ["_getNewItemsHandler"]
      133 CALL                             R5 2 1
      134 GETTABLEKS                       R6 R0 K1 ["_itemsCache"]
      136 GETTABLEKS                       R8 R4 K2 ["Uid"]
      138 NAMECALL                         R6 R6 K3 ["getScope"]
      140 CALL                             R6 2 1
      141 JUMPIF                           R6 ; [+7]
      142 GETTABLEKS                       R6 R0 K1 ["_itemsCache"]
      144 GETTABLEKS                       R8 R4 K2 ["Uid"]
      146 NAMECALL                         R6 R6 K31 ["addScope"]
      148 CALL                             R6 2 1
      149 LOADB                            R7 1
      150 SETTABLEKS                       R7 R6 K14 ["Loading"]
      152 GETTABLEKS                       R7 R6 K6 ["PendingRequestChains"]
      154 ADDK                             R7 R7 K15 [1]
      155 SETTABLEKS                       R7 R6 K6 ["PendingRequestChains"]
      157 GETTABLEKS                       R7 R0 K18 ["_networking"]
      159 MOVE                             R9 R4
      160 GETTABLEKS                       R10 R6 K4 ["NextPageToken"]
      162 MOVE                             R11 R5
      163 GETTABLEKS                       R12 R0 K27 ["_fetchAssetsErrorCallback"]
      165 NAMECALL                         R7 R7 K21 ["fetchAssetsAsync"]
      167 CALL                             R7 5 0
      168 RETURN                           R0 0

PROTO_145:
        0 NAMECALL                         R1 R0 K0 ["getCurrentShownScope"]
        2 CALL                             R1 1 1
        3 GETTABLEKS                       R2 R1 K1 ["Type"]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K2 ["ScopeType"]
        8 GETTABLEKS                       R3 R3 K3 ["ProjectPlaces"]
       10 JUMPIFNOTEQ                      R2 R3 ; [+3]
       12 LOADB                            R2 0
       13 RETURN                           R2 1
       14 LOADB                            R2 0
       15 GETTABLEKS                       R3 R1 K4 ["Uid"]
       17 NAMECALL                         R4 R0 K5 ["getSelection"]
       19 CALL                             R4 1 3
       20 FORGPREP                         R4
       21 GETTABLEKS                       R9 R0 K6 ["_itemsCache"]
       23 MOVE                             R11 R3
       24 MOVE                             R12 R7
       25 GETUPVAL                         R13 0
       26 GETTABLEKS                       R13 R13 K7 ["AssetInfoField"]
       28 GETTABLEKS                       R13 R13 K8 ["AssetType"]
       30 NAMECALL                         R9 R9 K9 ["getItemField"]
       32 CALL                             R9 4 1
       33 GETUPVAL                         R10 1
       34 MOVE                             R11 R9
       35 CALL                             R10 1 1
       36 JUMPIFNOT                        R10 ; [+2]
       37 LOADB                            R2 1
       38 RETURN                           R2 1
       39 FORGLOOP                         R4 2 ; [-19]
       41 RETURN                           R2 1

PROTO_146:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["None"]
        3 JUMPIFNOTEQ                      R0 R1 ; [+3]
        5 LOADNIL                          R1
        6 RETURN                           R1 1
        7 RETURN                           R0 1

PROTO_147:
        0 GETTABLEKS                       R2 R0 K0 ["_pluginController"]
        2 NAMECALL                         R2 R2 K1 ["getGameInfo"]
        4 CALL                             R2 1 1
        5 GETTABLEKS                       R2 R2 K2 ["Id"]
        7 JUMPIFNOTEQKN                    R2 K3 [0] ; [+3]
        9 LOADB                            R2 0
       10 RETURN                           R2 1
       11 NAMECALL                         R2 R0 K4 ["getCurrentShownScope"]
       13 CALL                             R2 1 1
       14 GETTABLEKS                       R3 R0 K5 ["_explorerController"]
       16 MOVE                             R5 R2
       17 NAMECALL                         R3 R3 K6 ["getScopeRoot"]
       19 CALL                             R3 2 1
       20 JUMPIFNOT                        R3 ; [+18]
       21 GETTABLEKS                       R4 R3 K7 ["Type"]
       23 GETUPVAL                         R5 0
       24 GETTABLEKS                       R5 R5 K8 ["ScopeType"]
       26 GETTABLEKS                       R5 R5 K9 ["Universe"]
       28 JUMPIFEQ                         R4 R5 ; [+8]
       30 GETUPVAL                         R5 0
       31 GETTABLEKS                       R5 R5 K8 ["ScopeType"]
       33 GETTABLEKS                       R5 R5 K10 ["ProjectPlaces"]
       35 JUMPIFNOTEQ                      R4 R5 ; [+3]
       37 LOADB                            R5 0
       38 RETURN                           R5 1
       39 MOVE                             R4 R1
       40 LOADNIL                          R5
       41 LOADNIL                          R6
       42 FORGPREP                         R4
       43 GETTABLEKS                       R9 R0 K11 ["_itemsCache"]
       45 GETTABLEKS                       R11 R2 K12 ["Uid"]
       47 MOVE                             R12 R8
       48 GETUPVAL                         R13 0
       49 GETTABLEKS                       R13 R13 K13 ["AssetInfoField"]
       51 GETTABLEKS                       R13 R13 K14 ["AssetType"]
       53 NAMECALL                         R9 R9 K15 ["getItemField"]
       55 CALL                             R9 4 1
       56 GETUPVAL                         R10 1
       57 MOVE                             R11 R9
       58 CALL                             R10 1 1
       59 JUMPIFNOT                        R10 ; [+2]
       60 LOADB                            R10 1
       61 RETURN                           R10 1
       62 FORGLOOP                         R4 2 ; [-20]
       64 LOADB                            R4 0
       65 RETURN                           R4 1

PROTO_148:
        0 NAMECALL                         R2 R0 K0 ["getCurrentShownScope"]
        2 CALL                             R2 1 1
        3 GETTABLEKS                       R3 R2 K1 ["Uid"]
        5 GETTABLEKS                       R4 R0 K2 ["_itemsCache"]
        7 MOVE                             R7 R3
        8 MOVE                             R8 R1
        9 GETUPVAL                         R9 0
       10 GETTABLEKS                       R9 R9 K3 ["AssetInfoField"]
       12 GETTABLEKS                       R9 R9 K4 ["AssetId"]
       14 NAMECALL                         R5 R4 K5 ["getData"]
       16 CALL                             R5 4 1
       17 MOVE                             R8 R3
       18 MOVE                             R9 R1
       19 GETUPVAL                         R10 0
       20 GETTABLEKS                       R10 R10 K3 ["AssetInfoField"]
       22 GETTABLEKS                       R10 R10 K6 ["AssetType"]
       24 NAMECALL                         R6 R4 K5 ["getData"]
       26 CALL                             R6 4 1
       27 GETUPVAL                         R7 1
       28 CALL                             R7 0 1
       29 JUMPIFNOT                        R7 ; [+11]
       30 MOVE                             R10 R3
       31 MOVE                             R11 R1
       32 GETUPVAL                         R12 0
       33 GETTABLEKS                       R12 R12 K3 ["AssetInfoField"]
       35 GETTABLEKS                       R12 R12 K7 ["Creator"]
       37 NAMECALL                         R8 R4 K5 ["getData"]
       39 CALL                             R8 4 1
       40 JUMP                             ; [+1]
       41 LOADNIL                          R8
       42 MOVE                             R9 R7
       43 JUMPIFNOT                        R9 ; [+2]
       44 GETUPVAL                         R9 2
       45 CALL                             R9 0 1
       46 JUMPIFNOT                        R9 ; [+38]
       47 DUPTABLE                         R10 K11 [{"DraftStatus", "VersionNumber", "ModerationStatus"}]
       48 MOVE                             R13 R3
       49 MOVE                             R14 R1
       50 GETUPVAL                         R15 0
       51 GETTABLEKS                       R15 R15 K3 ["AssetInfoField"]
       53 GETTABLEKS                       R15 R15 K8 ["DraftStatus"]
       55 NAMECALL                         R11 R4 K5 ["getData"]
       57 CALL                             R11 4 1
       58 SETTABLEKS                       R11 R10 K8 ["DraftStatus"]
       60 MOVE                             R13 R3
       61 MOVE                             R14 R1
       62 GETUPVAL                         R15 0
       63 GETTABLEKS                       R15 R15 K3 ["AssetInfoField"]
       65 GETTABLEKS                       R15 R15 K9 ["VersionNumber"]
       67 NAMECALL                         R11 R4 K5 ["getData"]
       69 CALL                             R11 4 1
       70 SETTABLEKS                       R11 R10 K9 ["VersionNumber"]
       72 MOVE                             R13 R3
       73 MOVE                             R14 R1
       74 GETUPVAL                         R15 0
       75 GETTABLEKS                       R15 R15 K3 ["AssetInfoField"]
       77 GETTABLEKS                       R15 R15 K10 ["ModerationStatus"]
       79 NAMECALL                         R11 R4 K5 ["getData"]
       81 CALL                             R11 4 1
       82 SETTABLEKS                       R11 R10 K10 ["ModerationStatus"]
       84 JUMP                             ; [+1]
       85 LOADNIL                          R10
       86 JUMPIFNOT                        R9 ; [+3]
       87 NEWTABLE                         R11 0 0
       89 JUMP                             ; [+1]
       90 LOADNIL                          R11
       91 DUPTABLE                         R12 K17 [{"assetIds", "assetTypes", "itemPaths", "creators", "publishStates"}]
       92 NEWTABLE                         R13 0 0
       94 SETTABLEKS                       R13 R12 K12 ["assetIds"]
       96 NEWTABLE                         R13 0 0
       98 SETTABLEKS                       R13 R12 K13 ["assetTypes"]
      100 GETUPVAL                         R14 3
      101 CALL                             R14 0 1
      102 JUMPIFNOT                        R14 ; [+3]
      103 NEWTABLE                         R13 0 0
      105 JUMP                             ; [+1]
      106 LOADNIL                          R13
      107 SETTABLEKS                       R13 R12 K14 ["itemPaths"]
      109 JUMPIFNOT                        R7 ; [+3]
      110 NEWTABLE                         R13 0 0
      112 JUMP                             ; [+1]
      113 LOADNIL                          R13
      114 SETTABLEKS                       R13 R12 K15 ["creators"]
      116 SETTABLEKS                       R11 R12 K16 ["publishStates"]
      118 MOVE                             R13 R6
      119 LOADNIL                          R14
      120 LOADNIL                          R15
      121 FORGPREP                         R13
      122 GETUPVAL                         R18 4
      123 MOVE                             R19 R17
      124 CALL                             R18 1 1
      125 JUMPIFNOT                        R18 ; [+107]
      126 GETTABLEKS                       R19 R12 K12 ["assetIds"]
      128 GETTABLE                         R20 R5 R16
      129 FASTCALL2                        TABLE_INSERT R19 R20 ; [+3]
      131 GETIMPORT                        R18 K20 [table.insert]
      133 CALL                             R18 2 0
      134 GETTABLEKS                       R19 R12 K13 ["assetTypes"]
      136 FASTCALL2                        TABLE_INSERT R19 R17 ; [+4]
      138 MOVE                             R20 R17
      139 GETIMPORT                        R18 K20 [table.insert]
      141 CALL                             R18 2 0
      142 GETTABLEKS                       R18 R12 K14 ["itemPaths"]
      144 JUMPIFEQKNIL                     R18 ; [+9]
      146 GETTABLEKS                       R19 R12 K14 ["itemPaths"]
      148 GETTABLE                         R20 R1 R16
      149 FASTCALL2                        TABLE_INSERT R19 R20 ; [+3]
      151 GETIMPORT                        R18 K20 [table.insert]
      153 CALL                             R18 2 0
      154 JUMPIFEQKNIL                     R8 ; [+13]
      156 GETTABLEKS                       R18 R12 K15 ["creators"]
      158 JUMPIFEQKNIL                     R18 ; [+9]
      160 GETTABLEKS                       R19 R12 K15 ["creators"]
      162 GETTABLE                         R20 R8 R16
      163 FASTCALL2                        TABLE_INSERT R19 R20 ; [+3]
      165 GETIMPORT                        R18 K20 [table.insert]
      167 CALL                             R18 2 0
      168 JUMPIFEQKNIL                     R8 ; [+64]
      170 JUMPIFEQKNIL                     R10 ; [+62]
      172 GETTABLEKS                       R18 R12 K16 ["publishStates"]
      174 JUMPIFEQKNIL                     R18 ; [+58]
      176 GETTABLEKS                       R18 R12 K16 ["publishStates"]
      178 GETTABLEKS                       R20 R12 K12 ["assetIds"]
      180 LENGTH                           R19 R20
      181 DUPTABLE                         R20 K21 [{"Creator", "DraftStatus", "VersionNumber", "ModerationStatus"}]
      182 GETTABLE                         R22 R8 R16
      183 GETUPVAL                         R23 5
      184 GETTABLEKS                       R23 R23 K22 ["None"]
      186 JUMPIFNOTEQ                      R22 R23 ; [+3]
      188 LOADNIL                          R21
      189 JUMP                             ; [+1]
      190 MOVE                             R21 R22
      191 SETTABLEKS                       R21 R20 K7 ["Creator"]
      193 GETTABLEKS                       R23 R10 K8 ["DraftStatus"]
      195 GETTABLE                         R22 R23 R16
      196 GETUPVAL                         R23 5
      197 GETTABLEKS                       R23 R23 K22 ["None"]
      199 JUMPIFNOTEQ                      R22 R23 ; [+3]
      201 LOADNIL                          R21
      202 JUMP                             ; [+1]
      203 MOVE                             R21 R22
      204 SETTABLEKS                       R21 R20 K8 ["DraftStatus"]
      206 GETTABLEKS                       R23 R10 K9 ["VersionNumber"]
      208 GETTABLE                         R22 R23 R16
      209 GETUPVAL                         R23 5
      210 GETTABLEKS                       R23 R23 K22 ["None"]
      212 JUMPIFNOTEQ                      R22 R23 ; [+3]
      214 LOADNIL                          R21
      215 JUMP                             ; [+1]
      216 MOVE                             R21 R22
      217 SETTABLEKS                       R21 R20 K9 ["VersionNumber"]
      219 GETTABLEKS                       R23 R10 K10 ["ModerationStatus"]
      221 GETTABLE                         R22 R23 R16
      222 GETUPVAL                         R23 5
      223 GETTABLEKS                       R23 R23 K22 ["None"]
      225 JUMPIFNOTEQ                      R22 R23 ; [+3]
      227 LOADNIL                          R21
      228 JUMP                             ; [+1]
      229 MOVE                             R21 R22
      230 SETTABLEKS                       R21 R20 K10 ["ModerationStatus"]
      232 SETTABLE                         R20 R18 R19
      233 FORGLOOP                         R13 2 ; [-112]
      235 GETTABLEKS                       R14 R12 K12 ["assetIds"]
      237 LENGTH                           R13 R14
      238 JUMPIFNOTEQKN                    R13 K23 [0] ; [+2]
      240 RETURN                           R0 0
      241 GETTABLEKS                       R13 R0 K24 ["_pluginController"]
      243 NAMECALL                         R13 R13 K25 ["getPlugin"]
      245 CALL                             R13 1 1
      246 LOADK                            R15 K26 ["OnAddToExperience"]
      247 MOVE                             R16 R12
      248 MOVE                             R17 R2
      249 NAMECALL                         R13 R13 K27 ["Invoke"]
      251 CALL                             R13 4 0
      252 RETURN                           R0 0

PROTO_149:
        0 NAMECALL                         R1 R0 K0 ["getCurrentShownScope"]
        2 CALL                             R1 1 1
        3 GETTABLEKS                       R2 R1 K1 ["Type"]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K2 ["ScopeType"]
        8 GETTABLEKS                       R3 R3 K3 ["ProjectPlaces"]
       10 JUMPIFNOTEQ                      R2 R3 ; [+3]
       12 LOADB                            R2 0
       13 RETURN                           R2 1
       14 GETTABLEKS                       R2 R1 K4 ["Uid"]
       16 NAMECALL                         R3 R0 K5 ["getSelection"]
       18 CALL                             R3 1 3
       19 FORGPREP                         R3
       20 GETTABLEKS                       R8 R0 K6 ["_itemsCache"]
       22 MOVE                             R10 R2
       23 MOVE                             R11 R6
       24 GETUPVAL                         R12 0
       25 GETTABLEKS                       R12 R12 K7 ["AssetInfoField"]
       27 GETTABLEKS                       R12 R12 K8 ["AssetType"]
       29 NAMECALL                         R8 R8 K9 ["getItemField"]
       31 CALL                             R8 4 1
       32 GETUPVAL                         R9 1
       33 MOVE                             R10 R8
       34 CALL                             R9 1 1
       35 JUMPIFNOT                        R9 ; [+2]
       36 LOADB                            R9 1
       37 RETURN                           R9 1
       38 FORGLOOP                         R3 2 ; [-19]
       40 LOADB                            R3 0
       41 RETURN                           R3 1

PROTO_150:
        0 NAMECALL                         R1 R0 K0 ["getCurrentShownScope"]
        2 CALL                             R1 1 1
        3 GETTABLEKS                       R2 R1 K1 ["Type"]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K2 ["ScopeType"]
        8 GETTABLEKS                       R3 R3 K3 ["ProjectPlaces"]
       10 JUMPIFNOTEQ                      R2 R3 ; [+3]
       12 LOADN                            R2 0
       13 RETURN                           R2 1
       14 GETTABLEKS                       R2 R1 K4 ["Uid"]
       16 LOADN                            R3 0
       17 NAMECALL                         R4 R0 K5 ["getSelection"]
       19 CALL                             R4 1 3
       20 FORGPREP                         R4
       21 GETTABLEKS                       R9 R0 K6 ["_itemsCache"]
       23 MOVE                             R11 R2
       24 MOVE                             R12 R7
       25 GETUPVAL                         R13 0
       26 GETTABLEKS                       R13 R13 K7 ["AssetInfoField"]
       28 GETTABLEKS                       R13 R13 K8 ["ModerationStatus"]
       30 NAMECALL                         R9 R9 K9 ["getItemField"]
       32 CALL                             R9 4 1
       33 GETUPVAL                         R10 0
       34 GETTABLEKS                       R10 R10 K8 ["ModerationStatus"]
       36 GETTABLEKS                       R10 R10 K10 ["Rejected"]
       38 JUMPIFEQ                         R9 R10 ; [+21]
       40 GETTABLEKS                       R10 R0 K6 ["_itemsCache"]
       42 MOVE                             R12 R2
       43 MOVE                             R13 R7
       44 GETUPVAL                         R14 0
       45 GETTABLEKS                       R14 R14 K7 ["AssetInfoField"]
       47 GETTABLEKS                       R14 R14 K11 ["DraftStatus"]
       49 NAMECALL                         R10 R10 K9 ["getItemField"]
       51 CALL                             R10 4 1
       52 GETUPVAL                         R11 0
       53 GETTABLEKS                       R11 R11 K11 ["DraftStatus"]
       55 GETTABLEKS                       R11 R11 K12 ["Draft"]
       57 JUMPIFNOTEQ                      R10 R11 ; [+2]
       59 ADDK                             R3 R3 K13 [1]
       60 FORGLOOP                         R4 2 ; [-40]
       62 RETURN                           R3 1

PROTO_151:
        0 NAMECALL                         R1 R0 K0 ["getCurrentShownScope"]
        2 CALL                             R1 1 1
        3 GETTABLEKS                       R2 R1 K1 ["Type"]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K2 ["ScopeType"]
        8 GETTABLEKS                       R3 R3 K3 ["ProjectPlaces"]
       10 JUMPIFNOTEQ                      R2 R3 ; [+3]
       12 LOADB                            R2 0
       13 RETURN                           R2 1
       14 GETTABLEKS                       R2 R0 K4 ["_itemsCache"]
       16 GETTABLEKS                       R4 R1 K5 ["Uid"]
       18 GETUPVAL                         R5 0
       19 GETTABLEKS                       R5 R5 K6 ["AssetInfoField"]
       21 GETTABLEKS                       R5 R5 K7 ["DraftStatus"]
       23 GETUPVAL                         R6 0
       24 GETTABLEKS                       R6 R6 K7 ["DraftStatus"]
       26 GETTABLEKS                       R6 R6 K8 ["Draft"]
       28 NAMECALL                         R2 R2 K9 ["scopeHasFieldValue"]
       30 CALL                             R2 4 -1
       31 RETURN                           R2 -1

PROTO_152:
        0 NAMECALL                         R1 R0 K0 ["getDraggedItems"]
        2 CALL                             R1 1 1
        3 NEWTABLE                         R2 0 0
        5 MOVE                             R3 R1
        6 LOADNIL                          R4
        7 LOADNIL                          R5
        8 FORGPREP                         R3
        9 LOADB                            R8 1
       10 SETTABLE                         R8 R2 R7
       11 FORGLOOP                         R3 2 ; [-3]
       13 GETUPVAL                         R3 0
       14 MOVE                             R4 R2
       15 NAMECALL                         R5 R0 K1 ["getCurrentShownScope"]
       17 CALL                             R5 1 1
       18 NAMECALL                         R6 R0 K2 ["getItemsCache"]
       20 CALL                             R6 1 -1
       21 CALL                             R3 -1 1
       22 DUPTABLE                         R4 K10 [{"Ids", "VersionNumbers", "Types", "Names", "IsPackage", "Creators", "InventoryPublishStates"}]
       23 GETTABLEKS                       R5 R3 K3 ["Ids"]
       25 SETTABLEKS                       R5 R4 K3 ["Ids"]
       27 GETTABLEKS                       R5 R3 K4 ["VersionNumbers"]
       29 SETTABLEKS                       R5 R4 K4 ["VersionNumbers"]
       31 GETTABLEKS                       R5 R3 K5 ["Types"]
       33 SETTABLEKS                       R5 R4 K5 ["Types"]
       35 GETTABLEKS                       R5 R3 K6 ["Names"]
       37 SETTABLEKS                       R5 R4 K6 ["Names"]
       39 GETTABLEKS                       R5 R3 K7 ["IsPackage"]
       41 SETTABLEKS                       R5 R4 K7 ["IsPackage"]
       43 GETTABLEKS                       R5 R3 K8 ["Creators"]
       45 SETTABLEKS                       R5 R4 K8 ["Creators"]
       47 GETUPVAL                         R6 1
       48 CALL                             R6 0 1
       49 JUMPIFNOT                        R6 ; [+3]
       50 GETTABLEKS                       R5 R3 K9 ["InventoryPublishStates"]
       52 JUMP                             ; [+1]
       53 LOADNIL                          R5
       54 SETTABLEKS                       R5 R4 K9 ["InventoryPublishStates"]
       56 RETURN                           R4 1

PROTO_153:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R2 R0 K0 ["getSelection"]
        3 CALL                             R2 1 1
        4 NAMECALL                         R3 R0 K1 ["getCurrentShownScope"]
        6 CALL                             R3 1 1
        7 NAMECALL                         R4 R0 K2 ["getItemsCache"]
        9 CALL                             R4 1 -1
       10 CALL                             R1 -1 1
       11 RETURN                           R1 1

PROTO_154:
        0 NEWTABLE                         R2 0 0
        2 GETTABLEKS                       R3 R0 K0 ["_itemsCache"]
        4 NAMECALL                         R5 R0 K1 ["getCurrentShownScope"]
        6 CALL                             R5 1 1
        7 GETTABLEKS                       R5 R5 K2 ["Uid"]
        9 MOVE                             R6 R1
       10 GETUPVAL                         R7 0
       11 GETTABLEKS                       R7 R7 K3 ["AssetInfoField"]
       13 GETTABLEKS                       R7 R7 K4 ["AssetType"]
       15 NAMECALL                         R3 R3 K5 ["getData"]
       17 CALL                             R3 4 1
       18 MOVE                             R4 R3
       19 LOADNIL                          R5
       20 LOADNIL                          R6
       21 FORGPREP                         R4
       22 LOADB                            R9 1
       23 SETTABLE                         R9 R2 R8
       24 FORGLOOP                         R4 2 ; [-3]
       26 RETURN                           R2 1

PROTO_155:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["_creators"]
        3 CALL                             R1 1 1
        4 GETIMPORT                        R2 K3 [table.sort]
        6 MOVE                             R3 R1
        7 CALL                             R2 1 0
        8 RETURN                           R1 1

PROTO_156:
        0 NAMECALL                         R1 R0 K0 ["_createRenderItems"]
        2 CALL                             R1 1 0
        3 GETTABLEKS                       R1 R0 K1 ["OnSortFilterChanged"]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R4 R0 K2 ["_sorts"]
        8 CALL                             R3 1 1
        9 GETUPVAL                         R4 0
       10 GETTABLEKS                       R5 R0 K3 ["_filters"]
       12 CALL                             R4 1 -1
       13 NAMECALL                         R1 R1 K4 ["Fire"]
       15 CALL                             R1 -1 0
       16 RETURN                           R0 0

PROTO_157:
        0 NAMECALL                         R2 R0 K0 ["_isOmnisearchEnabled"]
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+19]
        4 NAMECALL                         R2 R0 K1 ["_getIsSearchActive"]
        6 CALL                             R2 1 1
        7 JUMPIFNOT                        R2 ; [+15]
        8 GETIMPORT                        R2 K4 [table.find]
       10 MOVE                             R3 R1
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K5 ["AssetInfoField"]
       14 GETTABLEKS                       R4 R4 K6 ["AssetType"]
       16 CALL                             R2 2 1
       17 JUMPIFEQKNIL                     R2 ; [+5]
       19 NAMECALL                         R2 R0 K7 ["_clearAndFetchSearchItems"]
       21 CALL                             R2 1 0
       22 RETURN                           R0 0
       23 NAMECALL                         R2 R0 K8 ["_createRenderItems"]
       25 CALL                             R2 1 0
       26 GETTABLEKS                       R2 R0 K9 ["OnSortFilterChanged"]
       28 GETUPVAL                         R4 1
       29 GETTABLEKS                       R5 R0 K10 ["_sorts"]
       31 CALL                             R4 1 1
       32 GETUPVAL                         R5 1
       33 GETTABLEKS                       R6 R0 K11 ["_filters"]
       35 CALL                             R5 1 -1
       36 NAMECALL                         R2 R2 K12 ["Fire"]
       38 CALL                             R2 -1 0
       39 RETURN                           R0 0

PROTO_158:
        0 GETTABLEKS                       R1 R0 K0 ["_filters"]
        2 RETURN                           R1 1

PROTO_159:
        0 GETTABLEKS                       R4 R0 K0 ["_filters"]
        2 GETTABLE                         R3 R4 R1
        3 JUMPIFNOT                        R3 ; [+10]
        4 GETTABLEKS                       R3 R0 K0 ["_filters"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R6 R0 K0 ["_filters"]
        9 GETTABLE                         R5 R6 R1
       10 MOVE                             R6 R2
       11 CALL                             R4 2 1
       12 SETTABLE                         R4 R3 R1
       13 RETURN                           R0 0
       14 GETTABLEKS                       R3 R0 K0 ["_filters"]
       16 SETTABLE                         R2 R3 R1
       17 RETURN                           R0 0

PROTO_160:
        0 MOVE                             R3 R2
        1 LOADNIL                          R4
        2 LOADNIL                          R5
        3 FORGPREP                         R3
        4 GETTABLEKS                       R9 R0 K0 ["_filters"]
        6 GETTABLE                         R8 R9 R1
        7 LOADNIL                          R9
        8 SETTABLE                         R9 R8 R7
        9 GETIMPORT                        R8 K2 [next]
       11 GETTABLEKS                       R10 R0 K0 ["_filters"]
       13 GETTABLE                         R9 R10 R1
       14 CALL                             R8 1 1
       15 JUMPIFNOTEQKNIL                  R8 ; [+5]
       17 GETTABLEKS                       R8 R0 K0 ["_filters"]
       19 LOADNIL                          R9
       20 SETTABLE                         R9 R8 R1
       21 FORGLOOP                         R3 2 ; [-18]
       23 RETURN                           R0 0

PROTO_161:
        0 GETTABLEKS                       R2 R0 K0 ["_filters"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["AssetInfoField"]
        5 GETTABLEKS                       R3 R3 K2 ["AssetType"]
        7 GETTABLE                         R1 R2 R3
        8 JUMPIF                           R1 ; [+1]
        9 RETURN                           R0 0
       10 GETTABLEKS                       R1 R0 K0 ["_filters"]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K1 ["AssetInfoField"]
       15 GETTABLEKS                       R2 R2 K2 ["AssetType"]
       17 LOADNIL                          R3
       18 SETTABLE                         R3 R1 R2
       19 NEWTABLE                         R3 0 1
       21 GETUPVAL                         R4 0
       22 GETTABLEKS                       R4 R4 K1 ["AssetInfoField"]
       24 GETTABLEKS                       R4 R4 K2 ["AssetType"]
       26 SETLIST                          R3 R4 1 [1]
       28 NAMECALL                         R1 R0 K3 ["_updateAfterFilterChanges"]
       30 CALL                             R1 2 0
       31 RETURN                           R0 0

PROTO_162:
        0 GETTABLEKS                       R4 R0 K0 ["_filters"]
        2 GETTABLE                         R3 R4 R1
        3 JUMPIFNOT                        R3 ; [+4]
        4 GETTABLEKS                       R5 R0 K0 ["_filters"]
        6 GETTABLE                         R4 R5 R1
        7 GETTABLE                         R3 R4 R2
        8 RETURN                           R3 1

PROTO_163:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 JUMPIF                           R3 ; [+1]
        3 RETURN                           R0 0
        4 JUMPIFNOT                        R2 ; [+6]
        5 MOVE                             R5 R1
        6 MOVE                             R6 R2
        7 NAMECALL                         R3 R0 K0 ["hasFilter"]
        9 CALL                             R3 3 1
       10 JUMP                             ; [+7]
       11 GETTABLEKS                       R5 R0 K1 ["_filters"]
       13 GETTABLE                         R4 R5 R1
       14 JUMPIFEQKB                       R4 TRUE ; [+2]
       16 LOADB                            R3 0 +1
       17 LOADB                            R3 1
       18 JUMPIF                           R3 ; [+1]
       19 RETURN                           R0 0
       20 GETUPVAL                         R4 1
       21 GETTABLEKS                       R4 R4 K2 ["sendFilterAppliedEvent"]
       23 DUPTABLE                         R5 K5 [{"filterField", "filterValue"}]
       24 SETTABLEKS                       R1 R5 K3 ["filterField"]
       26 GETUPVAL                         R7 2
       27 GETTABLEKS                       R7 R7 K6 ["AssetInfoField"]
       29 GETTABLEKS                       R7 R7 K7 ["Creator"]
       31 JUMPIFEQ                         R1 R7 ; [+3]
       33 MOVE                             R6 R2
       34 JUMP                             ; [+1]
       35 LOADNIL                          R6
       36 SETTABLEKS                       R6 R5 K4 ["filterValue"]
       38 DUPTABLE                         R6 K12 [{"ExplorerController", "LayoutController", "ItemsController", "SearchController"}]
       39 GETTABLEKS                       R7 R0 K13 ["_explorerController"]
       41 SETTABLEKS                       R7 R6 K8 ["ExplorerController"]
       43 GETTABLEKS                       R7 R0 K14 ["_layoutController"]
       45 SETTABLEKS                       R7 R6 K9 ["LayoutController"]
       47 SETTABLEKS                       R0 R6 K10 ["ItemsController"]
       49 GETTABLEKS                       R7 R0 K15 ["_searchController"]
       51 SETTABLEKS                       R7 R6 K11 ["SearchController"]
       53 CALL                             R4 2 0
       54 RETURN                           R0 0

PROTO_164:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["eventStart"]
        3 GETUPVAL                         R4 1
        4 GETTABLEKS                       R4 R4 K1 ["BenchmarkingEvent"]
        6 GETTABLEKS                       R4 R4 K2 ["Filter"]
        8 CALL                             R3 1 0
        9 MOVE                             R5 R1
       10 MOVE                             R6 R2
       11 NAMECALL                         R3 R0 K3 ["hasFilter"]
       13 CALL                             R3 3 1
       14 JUMPIFNOT                        R3 ; [+10]
       15 MOVE                             R5 R1
       16 NEWTABLE                         R6 0 1
       18 MOVE                             R7 R2
       19 SETLIST                          R6 R7 1 [1]
       21 NAMECALL                         R3 R0 K4 ["_removeFilter"]
       23 CALL                             R3 3 0
       24 JUMP                             ; [+8]
       25 MOVE                             R5 R1
       26 NEWTABLE                         R6 1 0
       28 LOADB                            R7 1
       29 SETTABLE                         R7 R6 R2
       30 NAMECALL                         R3 R0 K5 ["_addFilter"]
       32 CALL                             R3 3 0
       33 NEWTABLE                         R5 0 1
       35 MOVE                             R6 R1
       36 SETLIST                          R5 R6 1 [1]
       38 NAMECALL                         R3 R0 K6 ["_updateAfterFilterChanges"]
       40 CALL                             R3 2 0
       41 GETUPVAL                         R3 0
       42 GETTABLEKS                       R3 R3 K7 ["eventEnd"]
       44 GETUPVAL                         R4 1
       45 GETTABLEKS                       R4 R4 K1 ["BenchmarkingEvent"]
       47 GETTABLEKS                       R4 R4 K2 ["Filter"]
       49 CALL                             R3 1 0
       50 MOVE                             R5 R1
       51 MOVE                             R6 R2
       52 NAMECALL                         R3 R0 K8 ["_sendFilterAppliedEvent"]
       54 CALL                             R3 3 0
       55 RETURN                           R0 0

PROTO_165:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["eventStart"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["BenchmarkingEvent"]
        6 GETTABLEKS                       R2 R2 K2 ["Filter"]
        8 CALL                             R1 1 0
        9 GETTABLEKS                       R2 R0 K3 ["_filters"]
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K4 ["AssetInfoField"]
       14 GETTABLEKS                       R3 R3 K5 ["IsPackage"]
       16 GETTABLE                         R1 R2 R3
       17 JUMPIFNOT                        R1 ; [+10]
       18 GETTABLEKS                       R1 R0 K3 ["_filters"]
       20 GETUPVAL                         R2 2
       21 GETTABLEKS                       R2 R2 K4 ["AssetInfoField"]
       23 GETTABLEKS                       R2 R2 K5 ["IsPackage"]
       25 LOADNIL                          R3
       26 SETTABLE                         R3 R1 R2
       27 JUMP                             ; [+9]
       28 GETTABLEKS                       R1 R0 K3 ["_filters"]
       30 GETUPVAL                         R2 2
       31 GETTABLEKS                       R2 R2 K4 ["AssetInfoField"]
       33 GETTABLEKS                       R2 R2 K5 ["IsPackage"]
       35 LOADB                            R3 1
       36 SETTABLE                         R3 R1 R2
       37 NEWTABLE                         R3 0 1
       39 GETUPVAL                         R4 2
       40 GETTABLEKS                       R4 R4 K4 ["AssetInfoField"]
       42 GETTABLEKS                       R4 R4 K5 ["IsPackage"]
       44 SETLIST                          R3 R4 1 [1]
       46 NAMECALL                         R1 R0 K6 ["_updateAfterFilterChanges"]
       48 CALL                             R1 2 0
       49 GETUPVAL                         R1 0
       50 GETTABLEKS                       R1 R1 K7 ["eventEnd"]
       52 GETUPVAL                         R2 1
       53 GETTABLEKS                       R2 R2 K1 ["BenchmarkingEvent"]
       55 GETTABLEKS                       R2 R2 K2 ["Filter"]
       57 CALL                             R1 1 0
       58 GETUPVAL                         R3 2
       59 GETTABLEKS                       R3 R3 K4 ["AssetInfoField"]
       61 GETTABLEKS                       R3 R3 K5 ["IsPackage"]
       63 NAMECALL                         R1 R0 K8 ["_sendFilterAppliedEvent"]
       65 CALL                             R1 2 0
       66 RETURN                           R0 0

PROTO_166:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["eventStart"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["BenchmarkingEvent"]
        6 GETTABLEKS                       R2 R2 K2 ["Filter"]
        8 CALL                             R1 1 0
        9 GETTABLEKS                       R1 R0 K3 ["_filters"]
       11 GETUPVAL                         R2 2
       12 GETTABLEKS                       R2 R2 K4 ["AssetInfoField"]
       14 GETTABLEKS                       R2 R2 K5 ["Archived"]
       16 GETTABLEKS                       R5 R0 K3 ["_filters"]
       18 GETUPVAL                         R6 2
       19 GETTABLEKS                       R6 R6 K4 ["AssetInfoField"]
       21 GETTABLEKS                       R6 R6 K5 ["Archived"]
       23 GETTABLE                         R4 R5 R6
       24 NOT                              R3 R4
       25 SETTABLE                         R3 R1 R2
       26 NEWTABLE                         R3 0 1
       28 GETUPVAL                         R4 2
       29 GETTABLEKS                       R4 R4 K4 ["AssetInfoField"]
       31 GETTABLEKS                       R4 R4 K5 ["Archived"]
       33 SETLIST                          R3 R4 1 [1]
       35 NAMECALL                         R1 R0 K6 ["_updateAfterFilterChanges"]
       37 CALL                             R1 2 0
       38 GETUPVAL                         R1 0
       39 GETTABLEKS                       R1 R1 K7 ["eventEnd"]
       41 GETUPVAL                         R2 1
       42 GETTABLEKS                       R2 R2 K1 ["BenchmarkingEvent"]
       44 GETTABLEKS                       R2 R2 K2 ["Filter"]
       46 CALL                             R1 1 0
       47 GETUPVAL                         R3 2
       48 GETTABLEKS                       R3 R3 K4 ["AssetInfoField"]
       50 GETTABLEKS                       R3 R3 K5 ["Archived"]
       52 NAMECALL                         R1 R0 K8 ["_sendFilterAppliedEvent"]
       54 CALL                             R1 2 0
       55 RETURN                           R0 0

PROTO_167:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["_filters"]
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 GETUPVAL                         R7 0
        8 GETTABLEKS                       R7 R7 K1 ["AssetInfoField"]
       10 GETTABLEKS                       R7 R7 K2 ["Archived"]
       12 JUMPIFNOTEQ                      R5 R7 ; [+3]
       14 JUMPIFEQKB                       R6 FALSE ; [+8]
       16 FASTCALL2                        TABLE_INSERT R1 R5 ; [+5]
       18 MOVE                             R8 R1
       19 MOVE                             R9 R5
       20 GETIMPORT                        R7 K5 [table.insert]
       22 CALL                             R7 2 0
       23 FORGLOOP                         R2 2 ; [-17]
       25 NEWTABLE                         R2 1 0
       27 GETUPVAL                         R3 0
       28 GETTABLEKS                       R3 R3 K1 ["AssetInfoField"]
       30 GETTABLEKS                       R3 R3 K2 ["Archived"]
       32 LOADB                            R4 0
       33 SETTABLE                         R4 R2 R3
       34 SETTABLEKS                       R2 R0 K0 ["_filters"]
       36 MOVE                             R4 R1
       37 NAMECALL                         R2 R0 K6 ["_updateAfterFilterChanges"]
       39 CALL                             R2 2 0
       40 RETURN                           R0 0

PROTO_168:
        0 GETTABLEKS                       R1 R0 K0 ["_sorts"]
        2 RETURN                           R1 1

PROTO_169:
        0 SETTABLEKS                       R1 R0 K0 ["_sorts"]
        2 NAMECALL                         R2 R0 K1 ["_updateAfterSortChange"]
        4 CALL                             R2 1 0
        5 RETURN                           R0 0

PROTO_170:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["eventStart"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["BenchmarkingEvent"]
        6 GETTABLEKS                       R3 R3 K2 ["Sort"]
        8 CALL                             R2 1 0
        9 LOADB                            R2 0
       10 GETTABLEKS                       R3 R0 K3 ["_sorts"]
       12 LOADNIL                          R4
       13 LOADNIL                          R5
       14 FORGPREP                         R3
       15 GETTABLEKS                       R8 R7 K4 ["Key"]
       17 JUMPIFNOTEQ                      R8 R1 ; [+11]
       19 GETTABLEKS                       R8 R7 K5 ["IsAscending"]
       21 NOT                              R2 R8
       22 GETIMPORT                        R8 K8 [table.remove]
       24 GETTABLEKS                       R9 R0 K3 ["_sorts"]
       26 MOVE                             R10 R6
       27 CALL                             R8 2 0
       28 JUMP                             ; [+2]
       29 FORGLOOP                         R3 2 ; [-15]
       31 DUPTABLE                         R3 K9 [{"Key", "IsAscending"}]
       32 SETTABLEKS                       R1 R3 K4 ["Key"]
       34 SETTABLEKS                       R2 R3 K5 ["IsAscending"]
       36 GETTABLEKS                       R5 R0 K3 ["_sorts"]
       38 LOADN                            R6 1
       39 FASTCALL3                        TABLE_INSERT R5 R6 R3
       41 MOVE                             R7 R3
       42 GETIMPORT                        R4 K11 [table.insert]
       44 CALL                             R4 3 0
       45 NAMECALL                         R4 R0 K12 ["_updateAfterSortChange"]
       47 CALL                             R4 1 0
       48 GETUPVAL                         R4 0
       49 GETTABLEKS                       R4 R4 K13 ["eventEnd"]
       51 GETUPVAL                         R5 1
       52 GETTABLEKS                       R5 R5 K1 ["BenchmarkingEvent"]
       54 GETTABLEKS                       R5 R5 K2 ["Sort"]
       56 CALL                             R4 1 0
       57 RETURN                           R0 0

PROTO_171:
        0 GETTABLEKS                       R1 R0 K0 ["_selection"]
        2 RETURN                           R1 1

PROTO_172:
        0 NEWTABLE                         R2 0 0
        2 SETTABLEKS                       R2 R0 K0 ["_selection"]
        4 MOVE                             R2 R1
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 GETTABLEKS                       R7 R0 K0 ["_selection"]
       10 LOADB                            R8 1
       11 SETTABLE                         R8 R7 R6
       12 FORGLOOP                         R2 2 ; [-5]
       14 GETTABLEKS                       R2 R0 K1 ["OnItemSelectionChanged"]
       16 GETTABLEKS                       R4 R0 K0 ["_selection"]
       18 NAMECALL                         R2 R2 K2 ["Fire"]
       20 CALL                             R2 2 0
       21 RETURN                           R0 0

PROTO_173:
        0 MOVE                             R2 R1
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLEKS                       R8 R0 K0 ["_selection"]
        6 GETTABLE                         R7 R8 R6
        7 JUMPIFNOT                        R7 ; [+5]
        8 GETTABLEKS                       R7 R0 K0 ["_selection"]
       10 LOADNIL                          R8
       11 SETTABLE                         R8 R7 R6
       12 JUMP                             ; [+4]
       13 GETTABLEKS                       R7 R0 K0 ["_selection"]
       15 LOADB                            R8 1
       16 SETTABLE                         R8 R7 R6
       17 FORGLOOP                         R2 2 ; [-14]
       19 GETTABLEKS                       R2 R0 K1 ["OnItemSelectionChanged"]
       21 GETUPVAL                         R4 0
       22 GETTABLEKS                       R5 R0 K0 ["_selection"]
       24 CALL                             R4 1 -1
       25 NAMECALL                         R2 R2 K2 ["Fire"]
       27 CALL                             R2 -1 0
       28 RETURN                           R0 0

PROTO_174:
        0 GETTABLEKS                       R4 R0 K0 ["_selection"]
        2 JUMPIFNOT                        R1 ; [+1]
        3 JUMPIF                           R2 ; [+10]
        4 NEWTABLE                         R7 0 0
        6 NAMECALL                         R5 R0 K1 ["setSelection"]
        8 CALL                             R5 2 0
        9 LOADN                            R7 1
       10 NAMECALL                         R5 R0 K2 ["syncSelectionIndices"]
       12 CALL                             R5 2 0
       13 JUMP                             ; [+16]
       14 GETTABLEKS                       R6 R0 K0 ["_selection"]
       16 GETTABLE                         R5 R6 R1
       17 JUMPIF                           R5 ; [+12]
       18 NEWTABLE                         R7 0 1
       20 MOVE                             R8 R1
       21 SETLIST                          R7 R8 1 [1]
       23 NAMECALL                         R5 R0 K1 ["setSelection"]
       25 CALL                             R5 2 0
       26 MOVE                             R7 R2
       27 NAMECALL                         R5 R0 K2 ["syncSelectionIndices"]
       29 CALL                             R5 2 0
       30 GETTABLEKS                       R6 R0 K0 ["_selection"]
       32 JUMPIFNOTEQ                      R6 R4 ; [+2]
       34 LOADB                            R5 0 +1
       35 LOADB                            R5 1
       36 SETTABLEKS                       R5 R0 K3 ["_rightClickChangedSelection"]
       38 GETTABLEKS                       R5 R0 K4 ["_analyticsState"]
       40 SETTABLEKS                       R2 R5 K5 ["Position"]
       42 MOVE                             R5 R3
       43 CALL                             R5 0 0
       44 RETURN                           R0 0

PROTO_175:
        0 GETTABLEKS                       R1 R0 K0 ["_rightClickChangedSelection"]
        2 LOADB                            R2 0
        3 SETTABLEKS                       R2 R0 K0 ["_rightClickChangedSelection"]
        5 RETURN                           R1 1

PROTO_176:
        0 GETTABLEKS                       R1 R0 K0 ["_stagedEditItemPath"]
        2 RETURN                           R1 1

PROTO_177:
        0 GETTABLEKS                       R2 R0 K0 ["_stagedEditItemPath"]
        2 JUMPIFNOTEQ                      R2 R1 ; [+2]
        4 RETURN                           R0 0
        5 SETTABLEKS                       R1 R0 K0 ["_stagedEditItemPath"]
        7 NAMECALL                         R2 R0 K1 ["_createRenderItems"]
        9 CALL                             R2 1 0
       10 GETTABLEKS                       R2 R0 K2 ["OnStagedEditItemPathChanged"]
       12 MOVE                             R4 R1
       13 NAMECALL                         R2 R2 K3 ["Fire"]
       15 CALL                             R2 2 0
       16 RETURN                           R0 0

PROTO_178:
        0 GETTABLEKS                       R1 R0 K0 ["_stagedEditItemPath"]
        2 JUMPIFNOTEQKS                    R1 K1 [""] ; [+12]
        4 GETTABLEKS                       R1 R0 K2 ["_itemsCache"]
        6 LOADK                            R3 K1 [""]
        7 NAMECALL                         R4 R0 K3 ["getCurrentShownScope"]
        9 CALL                             R4 1 1
       10 GETTABLEKS                       R4 R4 K4 ["Uid"]
       12 NAMECALL                         R1 R1 K5 ["removeItem"]
       14 CALL                             R1 3 0
       15 LOADNIL                          R3
       16 NAMECALL                         R1 R0 K6 ["setStagedEditItemPath"]
       18 CALL                             R1 2 0
       19 RETURN                           R0 0

PROTO_179:
        0 NAMECALL                         R3 R0 K0 ["getCurrentShownScope"]
        2 CALL                             R3 1 1
        3 DUPTABLE                         R4 K14 [{["Path"] = "", ["AssetId"] = 0, ["AssetType"], ["DisplayName"], ["Created"], ["Modified"], ["ModerationStatus"], ["Creator"], ["Archived"] = False, ["Source"]}]
        4 GETUPVAL                         R5 0
        5 GETTABLEKS                       R5 R5 K5 ["AssetType"]
        7 GETTABLEKS                       R5 R5 K15 ["Folder"]
        9 SETTABLEKS                       R5 R4 K5 ["AssetType"]
       11 SETTABLEKS                       R1 R4 K6 ["DisplayName"]
       13 GETIMPORT                        R5 K18 [DateTime.now]
       15 CALL                             R5 0 1
       16 GETTABLEKS                       R5 R5 K19 ["UnixTimestampMillis"]
       18 SETTABLEKS                       R5 R4 K7 ["Created"]
       20 GETIMPORT                        R5 K18 [DateTime.now]
       22 CALL                             R5 0 1
       23 GETTABLEKS                       R5 R5 K19 ["UnixTimestampMillis"]
       25 SETTABLEKS                       R5 R4 K8 ["Modified"]
       27 GETUPVAL                         R5 0
       28 GETTABLEKS                       R5 R5 K9 ["ModerationStatus"]
       30 GETTABLEKS                       R5 R5 K20 ["Approved"]
       32 SETTABLEKS                       R5 R4 K9 ["ModerationStatus"]
       34 GETTABLEKS                       R5 R0 K21 ["_explorerController"]
       36 MOVE                             R7 R3
       37 NAMECALL                         R5 R5 K22 ["getScopeRoot"]
       39 CALL                             R5 2 1
       40 SETTABLEKS                       R5 R4 K10 ["Creator"]
       42 GETUPVAL                         R5 0
       43 GETTABLEKS                       R5 R5 K23 ["AssetSource"]
       45 GETTABLEKS                       R5 R5 K24 ["Uploaded"]
       47 SETTABLEKS                       R5 R4 K13 ["Source"]
       49 GETTABLEKS                       R5 R0 K25 ["_itemsCache"]
       51 MOVE                             R7 R4
       52 GETTABLEKS                       R8 R3 K26 ["Uid"]
       54 NAMECALL                         R5 R5 K27 ["addItem"]
       56 CALL                             R5 3 0
       57 LOADK                            R7 K2 [""]
       58 NAMECALL                         R5 R0 K28 ["setStagedEditItemPath"]
       60 CALL                             R5 2 0
       61 ORK                              R5 R2 K12 [False]
       62 SETTABLEKS                       R5 R0 K29 ["_moveSelectionToNewFolder"]
       64 GETTABLEKS                       R5 R0 K30 ["_renderItems"]
       66 LOADNIL                          R6
       67 LOADNIL                          R7
       68 FORGPREP                         R5
       69 JUMPIFNOTEQKS                    R9 K2 [""] ; [+8]
       71 GETTABLEKS                       R10 R0 K31 ["_layoutController"]
       73 MOVE                             R12 R8
       74 NAMECALL                         R10 R10 K32 ["scrollToItem"]
       76 CALL                             R10 2 0
       77 RETURN                           R0 0
       78 FORGLOOP                         R5 2 ; [-10]
       80 RETURN                           R0 0

PROTO_180:
        0 GETTABLEKS                       R2 R0 K0 ["_analyticsState"]
        2 SETTABLEKS                       R1 R2 K1 ["Action"]
        4 RETURN                           R0 0

PROTO_181:
        0 NEWTABLE                         R1 0 0
        2 NEWTABLE                         R2 0 0
        4 NAMECALL                         R3 R0 K0 ["getCurrentShownScope"]
        6 CALL                             R3 1 1
        7 GETTABLEKS                       R3 R3 K1 ["Uid"]
        9 GETTABLEKS                       R4 R0 K2 ["_selection"]
       11 LOADNIL                          R5
       12 LOADNIL                          R6
       13 FORGPREP                         R4
       14 GETTABLEKS                       R9 R0 K3 ["_itemsCache"]
       16 MOVE                             R11 R3
       17 MOVE                             R12 R7
       18 NAMECALL                         R9 R9 K4 ["getItem"]
       20 CALL                             R9 3 1
       21 JUMPIF                           R9 ; [+9]
       22 GETUPVAL                         R10 0
       23 LOADK                            R11 K5 ["Could not find asset info for %*, skipping analytics for this item"]
       24 MOVE                             R13 R7
       25 NAMECALL                         R11 R11 K6 ["format"]
       27 CALL                             R11 2 1
       28 LOADK                            R12 K7 ["WARN"]
       29 CALL                             R10 2 0
       30 JUMP                             ; [+16]
       31 GETTABLEKS                       R12 R9 K8 ["AssetId"]
       33 FASTCALL2                        TABLE_INSERT R2 R12 ; [+4]
       35 MOVE                             R11 R2
       36 GETIMPORT                        R10 K11 [table.insert]
       38 CALL                             R10 2 0
       39 GETTABLEKS                       R12 R9 K12 ["AssetType"]
       41 FASTCALL2                        TABLE_INSERT R1 R12 ; [+4]
       43 MOVE                             R11 R1
       44 GETIMPORT                        R10 K11 [table.insert]
       46 CALL                             R10 2 0
       47 FORGLOOP                         R4 2 ; [-34]
       49 GETTABLEKS                       R6 R0 K13 ["_sorts"]
       51 LENGTH                           R5 R6
       52 LOADN                            R6 0
       53 JUMPIFNOTLT                      R6 R5 ; [+7]
       55 GETTABLEKS                       R5 R0 K13 ["_sorts"]
       57 GETTABLEN                        R4 R5 1
       58 GETTABLEKS                       R4 R4 K14 ["Key"]
       60 JUMP                             ; [+9]
       61 GETTABLEKS                       R5 R0 K15 ["_analyticsState"]
       63 GETTABLEKS                       R5 R5 K16 ["Source"]
       65 JUMPIFNOTEQKS                    R5 K17 ["search"] ; [+3]
       67 LOADK                            R4 K18 ["SearchRank"]
       68 JUMP                             ; [+1]
       69 LOADK                            R4 K19 [""]
       70 GETUPVAL                         R5 1
       71 GETTABLEKS                       R5 R5 K20 ["sendInsertEvent"]
       73 DUPTABLE                         R6 K30 [{"assetIds", "assetTypes", "insertType", "insertSource", "searchKeywords", "searchId", "filterTypes", "sortType", "position"}]
       74 SETTABLEKS                       R2 R6 K21 ["assetIds"]
       76 SETTABLEKS                       R1 R6 K22 ["assetTypes"]
       78 GETTABLEKS                       R7 R0 K15 ["_analyticsState"]
       80 GETTABLEKS                       R7 R7 K31 ["Action"]
       82 SETTABLEKS                       R7 R6 K23 ["insertType"]
       84 GETTABLEKS                       R7 R0 K15 ["_analyticsState"]
       86 GETTABLEKS                       R7 R7 K16 ["Source"]
       88 SETTABLEKS                       R7 R6 K24 ["insertSource"]
       90 GETTABLEKS                       R7 R0 K32 ["_searchController"]
       92 NAMECALL                         R7 R7 K33 ["getActiveSearchTerm"]
       94 CALL                             R7 1 1
       95 SETTABLEKS                       R7 R6 K25 ["searchKeywords"]
       97 GETTABLEKS                       R7 R0 K32 ["_searchController"]
       99 NAMECALL                         R7 R7 K34 ["getSearchId"]
      101 CALL                             R7 1 1
      102 SETTABLEKS                       R7 R6 K26 ["searchId"]
      104 GETUPVAL                         R7 2
      105 GETTABLEKS                       R7 R7 K35 ["keys"]
      107 GETTABLEKS                       R8 R0 K36 ["_filters"]
      109 CALL                             R7 1 1
      110 SETTABLEKS                       R7 R6 K27 ["filterTypes"]
      112 SETTABLEKS                       R4 R6 K28 ["sortType"]
      114 GETTABLEKS                       R7 R0 K15 ["_analyticsState"]
      116 GETTABLEKS                       R7 R7 K37 ["Position"]
      118 SETTABLEKS                       R7 R6 K29 ["position"]
      120 DUPTABLE                         R7 K42 [{"ExplorerController", "LayoutController", "ItemsController", "SearchController"}]
      121 GETTABLEKS                       R8 R0 K43 ["_explorerController"]
      123 SETTABLEKS                       R8 R7 K38 ["ExplorerController"]
      125 GETTABLEKS                       R8 R0 K44 ["_layoutController"]
      127 SETTABLEKS                       R8 R7 K39 ["LayoutController"]
      129 SETTABLEKS                       R0 R7 K40 ["ItemsController"]
      131 GETTABLEKS                       R8 R0 K32 ["_searchController"]
      133 SETTABLEKS                       R8 R7 K41 ["SearchController"]
      135 CALL                             R5 2 0
      136 RETURN                           R0 0

PROTO_182:
        0 NAMECALL                         R2 R0 K0 ["_getIsSearchActive"]
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+8]
        4 GETTABLEKS                       R1 R0 K1 ["_searchController"]
        6 NAMECALL                         R1 R1 K2 ["getSearchOptions"]
        8 CALL                             R1 1 1
        9 GETTABLEKS                       R1 R1 K3 ["ScopeInfo"]
       11 RETURN                           R1 1
       12 GETTABLEKS                       R1 R0 K4 ["_pluginController"]
       14 NAMECALL                         R1 R1 K5 ["getCurrentScope"]
       16 CALL                             R1 1 1
       17 RETURN                           R1 1

PROTO_183:
        0 GETTABLEKS                       R1 R0 K0 ["_pluginController"]
        2 NAMECALL                         R1 R1 K1 ["getPlugin"]
        4 CALL                             R1 1 -1
        5 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AssetManager"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["AssetManagement"]
       19 CALL                             R2 1 1
       20 GETTABLEKS                       R3 R2 K12 ["Utils"]
       22 GETTABLEKS                       R3 R3 K13 ["createFolderUid"]
       24 GETTABLEKS                       R4 R2 K12 ["Utils"]
       26 GETTABLEKS                       R4 R4 K14 ["createScopeUid"]
       28 GETIMPORT                        R5 K9 [require]
       30 GETTABLEKS                       R6 R1 K15 ["Src"]
       32 GETTABLEKS                       R6 R6 K16 ["Analytics"]
       34 CALL                             R5 1 1
       35 GETIMPORT                        R6 K9 [require]
       37 GETTABLEKS                       R7 R1 K15 ["Src"]
       39 GETTABLEKS                       R7 R7 K16 ["Analytics"]
       41 GETTABLEKS                       R7 R7 K17 ["Types"]
       43 CALL                             R6 1 1
       44 GETIMPORT                        R7 K9 [require]
       46 GETTABLEKS                       R8 R1 K15 ["Src"]
       48 GETTABLEKS                       R8 R8 K16 ["Analytics"]
       50 GETTABLEKS                       R8 R8 K18 ["Benchmarking"]
       52 CALL                             R7 1 1
       53 GETIMPORT                        R8 K9 [require]
       55 GETTABLEKS                       R9 R1 K15 ["Src"]
       57 GETTABLEKS                       R9 R9 K19 ["Resources"]
       59 GETTABLEKS                       R9 R9 K20 ["Constants"]
       61 CALL                             R8 1 1
       62 GETIMPORT                        R9 K9 [require]
       64 GETTABLEKS                       R10 R1 K10 ["Packages"]
       66 GETTABLEKS                       R10 R10 K21 ["Framework"]
       68 CALL                             R9 1 1
       69 GETIMPORT                        R10 K9 [require]
       71 GETTABLEKS                       R11 R1 K15 ["Src"]
       73 GETTABLEKS                       R11 R11 K22 ["Util"]
       75 GETTABLEKS                       R11 R11 K23 ["Notifications"]
       77 CALL                             R10 1 1
       78 GETIMPORT                        R11 K9 [require]
       80 GETTABLEKS                       R12 R1 K10 ["Packages"]
       82 GETTABLEKS                       R12 R12 K24 ["PlaceBranches"]
       84 CALL                             R11 1 1
       85 GETIMPORT                        R12 K9 [require]
       87 GETTABLEKS                       R13 R1 K10 ["Packages"]
       89 GETTABLEKS                       R13 R13 K25 ["Promise"]
       91 CALL                             R12 1 1
       92 GETIMPORT                        R13 K9 [require]
       94 GETTABLEKS                       R14 R1 K15 ["Src"]
       96 GETTABLEKS                       R14 R14 K17 ["Types"]
       98 CALL                             R13 1 1
       99 GETTABLEKS                       R14 R9 K26 ["ContextServices"]
      101 GETTABLEKS                       R15 R14 K27 ["ContextItem"]
      103 GETIMPORT                        R16 K9 [require]
      105 GETTABLEKS                       R17 R1 K10 ["Packages"]
      107 GETTABLEKS                       R17 R17 K28 ["Dash"]
      109 CALL                             R16 1 1
      110 GETTABLEKS                       R17 R16 K29 ["copy"]
      112 GETTABLEKS                       R18 R16 K30 ["join"]
      114 GETTABLEKS                       R19 R16 K31 ["keys"]
      116 GETTABLEKS                       R20 R9 K22 ["Util"]
      118 GETTABLEKS                       R21 R20 K32 ["Signal"]
      120 GETIMPORT                        R22 K9 [require]
      122 GETTABLEKS                       R23 R1 K15 ["Src"]
      124 GETTABLEKS                       R23 R23 K33 ["Controllers"]
      126 GETTABLEKS                       R23 R23 K34 ["AudioPreviewManager"]
      128 CALL                             R22 1 1
      129 GETIMPORT                        R23 K9 [require]
      131 GETTABLEKS                       R24 R1 K15 ["Src"]
      133 GETTABLEKS                       R24 R24 K22 ["Util"]
      135 GETTABLEKS                       R24 R24 K35 ["DefaultSort"]
      137 CALL                             R23 1 1
      138 GETIMPORT                        R24 K9 [require]
      140 GETTABLEKS                       R25 R1 K15 ["Src"]
      142 GETTABLEKS                       R25 R25 K33 ["Controllers"]
      144 GETTABLEKS                       R25 R25 K36 ["ItemsCache"]
      146 CALL                             R24 1 1
      147 GETIMPORT                        R25 K9 [require]
      149 GETTABLEKS                       R26 R1 K15 ["Src"]
      151 GETTABLEKS                       R26 R26 K22 ["Util"]
      153 GETTABLEKS                       R26 R26 K37 ["cleanConnections"]
      155 CALL                             R25 1 1
      156 GETIMPORT                        R26 K9 [require]
      158 GETTABLEKS                       R27 R1 K15 ["Src"]
      160 GETTABLEKS                       R27 R27 K22 ["Util"]
      162 GETTABLEKS                       R27 R27 K38 ["constructItemPath"]
      164 CALL                             R26 1 1
      165 GETIMPORT                        R27 K9 [require]
      167 GETTABLEKS                       R28 R1 K15 ["Src"]
      169 GETTABLEKS                       R28 R28 K22 ["Util"]
      171 GETTABLEKS                       R28 R28 K39 ["convertFolderItemToScope"]
      173 CALL                             R27 1 1
      174 GETIMPORT                        R28 K9 [require]
      176 GETTABLEKS                       R29 R1 K15 ["Src"]
      178 GETTABLEKS                       R29 R29 K22 ["Util"]
      180 GETTABLEKS                       R29 R29 K40 ["convertFolderResponseToItem"]
      182 CALL                             R28 1 1
      183 GETIMPORT                        R29 K9 [require]
      185 GETTABLEKS                       R30 R1 K15 ["Src"]
      187 GETTABLEKS                       R30 R30 K22 ["Util"]
      189 GETTABLEKS                       R30 R30 K41 ["convertToEngineAssetTypeEnum"]
      191 CALL                             R29 1 1
      192 GETIMPORT                        R30 K9 [require]
      194 GETTABLEKS                       R31 R1 K15 ["Src"]
      196 GETTABLEKS                       R31 R31 K22 ["Util"]
      198 GETTABLEKS                       R31 R31 K42 ["createAccountUidFromPath"]
      200 CALL                             R30 1 1
      201 GETIMPORT                        R31 K9 [require]
      203 GETTABLEKS                       R32 R1 K15 ["Src"]
      205 GETTABLEKS                       R32 R32 K22 ["Util"]
      207 GETTABLEKS                       R32 R32 K43 ["getAssetInfosSlice"]
      209 CALL                             R31 1 1
      210 GETIMPORT                        R32 K9 [require]
      212 GETTABLEKS                       R33 R1 K15 ["Src"]
      214 GETTABLEKS                       R33 R33 K44 ["Flags"]
      216 GETTABLEKS                       R33 R33 K45 ["getEFAssetManagerInventoryRefreshFeature"]
      218 CALL                             R32 1 1
      219 GETIMPORT                        R33 K9 [require]
      221 GETTABLEKS                       R34 R1 K15 ["Src"]
      223 GETTABLEKS                       R34 R34 K44 ["Flags"]
      225 GETTABLEKS                       R34 R34 K46 ["getFFlagAmrAddToExperience"]
      227 CALL                             R33 1 1
      228 GETIMPORT                        R34 K9 [require]
      230 GETTABLEKS                       R35 R1 K15 ["Src"]
      232 GETTABLEKS                       R35 R35 K44 ["Flags"]
      234 GETTABLEKS                       R35 R35 K47 ["getFFlagAmrAssetDetailView"]
      236 CALL                             R34 1 1
      237 GETIMPORT                        R35 K9 [require]
      239 GETTABLEKS                       R36 R1 K15 ["Src"]
      241 GETTABLEKS                       R36 R36 K44 ["Flags"]
      243 GETTABLEKS                       R36 R36 K48 ["getFFlagAmrAssetVersionChanged"]
      245 CALL                             R35 1 1
      246 GETIMPORT                        R36 K9 [require]
      248 GETTABLEKS                       R37 R1 K15 ["Src"]
      250 GETTABLEKS                       R37 R37 K44 ["Flags"]
      252 GETTABLEKS                       R37 R37 K49 ["getFFlagAmrDragToAddToExperience"]
      254 CALL                             R36 1 1
      255 GETIMPORT                        R37 K9 [require]
      257 GETTABLEKS                       R38 R1 K15 ["Src"]
      259 GETTABLEKS                       R38 R38 K44 ["Flags"]
      261 GETTABLEKS                       R38 R38 K50 ["getFFlagAmrEnableDraftStatus"]
      263 CALL                             R37 1 1
      264 GETIMPORT                        R38 K9 [require]
      266 GETTABLEKS                       R39 R1 K15 ["Src"]
      268 GETTABLEKS                       R39 R39 K44 ["Flags"]
      270 GETTABLEKS                       R39 R39 K51 ["getFFlagAmrEnableTextDocuments"]
      272 CALL                             R38 1 1
      273 GETIMPORT                        R39 K9 [require]
      275 GETTABLEKS                       R40 R1 K15 ["Src"]
      277 GETTABLEKS                       R40 R40 K44 ["Flags"]
      279 GETTABLEKS                       R40 R40 K52 ["getFFlagAmrFixUnregisteredFolderScope"]
      281 CALL                             R39 1 1
      282 GETIMPORT                        R40 K9 [require]
      284 GETTABLEKS                       R41 R1 K15 ["Src"]
      286 GETTABLEKS                       R41 R41 K44 ["Flags"]
      288 GETTABLEKS                       R41 R41 K53 ["getFFlagAmrInsertPinned"]
      290 CALL                             R40 1 1
      291 GETIMPORT                        R41 K9 [require]
      293 GETTABLEKS                       R42 R1 K15 ["Src"]
      295 GETTABLEKS                       R42 R42 K44 ["Flags"]
      297 GETTABLEKS                       R42 R42 K54 ["getFFlagAmrPublishDraftAssetsOnInsert"]
      299 CALL                             R41 1 1
      300 GETIMPORT                        R42 K9 [require]
      302 GETTABLEKS                       R43 R1 K15 ["Src"]
      304 GETTABLEKS                       R43 R43 K44 ["Flags"]
      306 GETTABLEKS                       R43 R43 K55 ["getFFlagAmrPublishInsertUsesInventoryDraftState"]
      308 CALL                             R42 1 1
      309 GETIMPORT                        R43 K9 [require]
      311 GETTABLEKS                       R44 R1 K15 ["Src"]
      313 GETTABLEKS                       R44 R44 K44 ["Flags"]
      315 GETTABLEKS                       R44 R44 K56 ["getFFlagAmrShowInFolder"]
      317 CALL                             R43 1 1
      318 GETIMPORT                        R44 K9 [require]
      320 GETTABLEKS                       R45 R1 K15 ["Src"]
      322 GETTABLEKS                       R45 R45 K44 ["Flags"]
      324 GETTABLEKS                       R45 R45 K57 ["getFFlagAmrStudioToastsIntegration"]
      326 CALL                             R44 1 1
      327 GETIMPORT                        R45 K9 [require]
      329 GETTABLEKS                       R46 R1 K15 ["Src"]
      331 GETTABLEKS                       R46 R46 K44 ["Flags"]
      333 GETTABLEKS                       R46 R46 K58 ["getFFlagAmrUseAssetManagementNetworking"]
      335 CALL                             R45 1 1
      336 GETIMPORT                        R46 K9 [require]
      338 GETTABLEKS                       R47 R1 K15 ["Src"]
      340 GETTABLEKS                       R47 R47 K44 ["Flags"]
      342 GETTABLEKS                       R47 R47 K59 ["getFFlagAmrViolationAndFilterAnalytics"]
      344 CALL                             R46 1 1
      345 GETIMPORT                        R47 K9 [require]
      347 GETTABLEKS                       R48 R1 K15 ["Src"]
      349 GETTABLEKS                       R48 R48 K44 ["Flags"]
      351 GETTABLEKS                       R48 R48 K60 ["getFFlagDebugAmrAssetManagementControllerTest"]
      353 CALL                             R47 1 1
      354 GETIMPORT                        R48 K9 [require]
      356 GETTABLEKS                       R49 R1 K15 ["Src"]
      358 GETTABLEKS                       R49 R49 K44 ["Flags"]
      360 GETTABLEKS                       R49 R49 K61 ["getFFlagPlaceBranchUI"]
      362 CALL                             R48 1 1
      363 GETIMPORT                        R49 K9 [require]
      365 GETTABLEKS                       R50 R1 K15 ["Src"]
      367 GETTABLEKS                       R50 R50 K22 ["Util"]
      369 GETTABLEKS                       R50 R50 K62 ["getFolderErrorLocalizationKeys"]
      371 CALL                             R49 1 1
      372 GETIMPORT                        R50 K9 [require]
      374 GETTABLEKS                       R51 R1 K15 ["Src"]
      376 GETTABLEKS                       R51 R51 K22 ["Util"]
      378 GETTABLEKS                       R51 R51 K63 ["getItemMoveBatches"]
      380 CALL                             R50 1 1
      381 GETIMPORT                        R51 K9 [require]
      383 GETTABLEKS                       R52 R1 K15 ["Src"]
      385 GETTABLEKS                       R52 R52 K22 ["Util"]
      387 GETTABLEKS                       R52 R52 K64 ["insertItems"]
      389 CALL                             R51 1 1
      390 GETIMPORT                        R52 K9 [require]
      392 GETTABLEKS                       R53 R1 K15 ["Src"]
      394 GETTABLEKS                       R53 R53 K22 ["Util"]
      396 GETTABLEKS                       R53 R53 K65 ["isInsertable"]
      398 CALL                             R52 1 1
      399 GETIMPORT                        R53 K9 [require]
      401 GETTABLEKS                       R54 R1 K15 ["Src"]
      403 GETTABLEKS                       R54 R54 K22 ["Util"]
      405 GETTABLEKS                       R54 R54 K66 ["isShareableAsset"]
      407 CALL                             R53 1 1
      408 GETIMPORT                        R54 K9 [require]
      410 GETTABLEKS                       R55 R1 K15 ["Src"]
      412 GETTABLEKS                       R55 R55 K22 ["Util"]
      414 GETTABLEKS                       R55 R55 K67 ["logIfDebug"]
      416 CALL                             R54 1 1
      417 LOADK                            R57 K68 ["ItemsController"]
      418 NAMECALL                         R55 R15 K69 ["extend"]
      420 CALL                             R55 2 1
      421 DUPCLOSURE                       R56 K70 [PROTO_0]
      422 CAPTURE                          VAL R45
      423 CAPTURE                          VAL R2
      424 NEWTABLE                         R57 8 0
      426 GETTABLEKS                       R58 R13 K71 ["AssetType"]
      428 GETTABLEKS                       R58 R58 K72 ["Animation"]
      430 SETTABLE                         R56 R57 R58
      431 GETTABLEKS                       R58 R13 K71 ["AssetType"]
      433 GETTABLEKS                       R58 R58 K73 ["Audio"]
      435 SETTABLE                         R56 R57 R58
      436 GETTABLEKS                       R58 R13 K71 ["AssetType"]
      438 GETTABLEKS                       R58 R58 K74 ["Decal"]
      440 SETTABLE                         R56 R57 R58
      441 GETTABLEKS                       R58 R13 K71 ["AssetType"]
      443 GETTABLEKS                       R58 R58 K75 ["FontFamily"]
      445 SETTABLE                         R56 R57 R58
      446 GETTABLEKS                       R58 R13 K71 ["AssetType"]
      448 GETTABLEKS                       R58 R58 K76 ["MeshPart"]
      450 SETTABLE                         R56 R57 R58
      451 GETTABLEKS                       R58 R13 K71 ["AssetType"]
      453 GETTABLEKS                       R58 R58 K77 ["Model"]
      455 SETTABLE                         R56 R57 R58
      456 GETTABLEKS                       R58 R13 K71 ["AssetType"]
      458 GETTABLEKS                       R58 R58 K78 ["Plugin"]
      460 SETTABLE                         R56 R57 R58
      461 GETTABLEKS                       R58 R13 K71 ["AssetType"]
      463 GETTABLEKS                       R58 R58 K79 ["Video"]
      465 SETTABLE                         R56 R57 R58
      466 DUPCLOSURE                       R58 K80 [PROTO_1]
      467 CAPTURE                          VAL R41
      468 CAPTURE                          VAL R42
      469 CAPTURE                          VAL R54
      470 CAPTURE                          VAL R52
      471 CAPTURE                          VAL R38
      472 CAPTURE                          VAL R13
      473 CAPTURE                          VAL R40
      474 CAPTURE                          VAL R29
      475 DUPCLOSURE                       R59 K81 [PROTO_19]
      476 CAPTURE                          VAL R22
      477 CAPTURE                          VAL R24
      478 CAPTURE                          VAL R13
      479 CAPTURE                          VAL R23
      480 CAPTURE                          VAL R21
      481 CAPTURE                          VAL R55
      482 CAPTURE                          VAL R34
      483 CAPTURE                          VAL R54
      484 CAPTURE                          VAL R16
      485 CAPTURE                          VAL R7
      486 CAPTURE                          VAL R6
      487 CAPTURE                          VAL R43
      488 CAPTURE                          VAL R33
      489 CAPTURE                          VAL R8
      490 CAPTURE                          VAL R5
      491 CAPTURE                          VAL R32
      492 CAPTURE                          VAL R47
      493 CAPTURE                          VAL R0
      494 CAPTURE                          VAL R35
      495 SETTABLEKS                       R59 R55 K82 ["new"]
      497 DUPCLOSURE                       R59 K83 [PROTO_20]
      498 CAPTURE                          VAL R55
      499 SETTABLEKS                       R59 R55 K84 ["mock"]
      501 DUPCLOSURE                       R59 K85 [PROTO_21]
      502 SETTABLEKS                       R59 R55 K86 ["getIsMock"]
      504 DUPCLOSURE                       R59 K87 [PROTO_22]
      505 CAPTURE                          VAL R25
      506 SETTABLEKS                       R59 R55 K88 ["destroy"]
      508 DUPCLOSURE                       R59 K89 [PROTO_23]
      509 CAPTURE                          VAL R13
      510 SETTABLEKS                       R59 R55 K90 ["_isOmnisearchEnabled"]
      512 DUPCLOSURE                       R59 K91 [PROTO_24]
      513 SETTABLEKS                       R59 R55 K92 ["_getIsSearchActive"]
      515 DUPCLOSURE                       R59 K93 [PROTO_25]
      516 CAPTURE                          VAL R13
      517 SETTABLEKS                       R59 R55 K94 ["_isPlacesSearch"]
      519 DUPCLOSURE                       R59 K95 [PROTO_26]
      520 CAPTURE                          VAL R13
      521 CAPTURE                          VAL R4
      522 SETTABLEKS                       R59 R55 K96 ["_getPlacesRequestScope"]
      524 DUPCLOSURE                       R59 K97 [PROTO_27]
      525 CAPTURE                          VAL R36
      526 CAPTURE                          VAL R26
      527 CAPTURE                          VAL R18
      528 CAPTURE                          VAL R44
      529 CAPTURE                          VAL R10
      530 SETTABLEKS                       R59 R55 K98 ["_handleOnAddToGame"]
      532 DUPCLOSURE                       R59 K99 [PROTO_29]
      533 CAPTURE                          VAL R7
      534 CAPTURE                          VAL R6
      535 CAPTURE                          VAL R8
      536 SETTABLEKS                       R59 R55 K100 ["_getNewItemsHandler"]
      538 DUPCLOSURE                       R59 K101 [PROTO_30]
      539 SETTABLEKS                       R59 R55 K102 ["_refreshScopeInPlace"]
      541 DUPCLOSURE                       R59 K103 [PROTO_32]
      542 SETTABLEKS                       R59 R55 K104 ["_scheduleDebouncedRefresh"]
      544 DUPCLOSURE                       R59 K105 [PROTO_33]
      545 CAPTURE                          VAL R3
      546 CAPTURE                          VAL R30
      547 DUPCLOSURE                       R60 K106 [PROTO_34]
      548 CAPTURE                          VAL R3
      549 CAPTURE                          VAL R30
      550 SETTABLEKS                       R60 R55 K107 ["_handleCreatorInventoryRefresh"]
      552 DUPCLOSURE                       R60 K108 [PROTO_35]
      553 CAPTURE                          VAL R13
      554 CAPTURE                          VAL R37
      555 SETTABLEKS                       R60 R55 K109 ["_handleAssetVersionChanged"]
      557 DUPCLOSURE                       R60 K110 [PROTO_36]
      558 CAPTURE                          VAL R13
      559 SETTABLEKS                       R60 R55 K111 ["_getSearchAssetTypes"]
      561 DUPCLOSURE                       R60 K112 [PROTO_37]
      562 SETTABLEKS                       R60 R55 K113 ["_createRenderItems"]
      564 DUPCLOSURE                       R60 K114 [PROTO_38]
      565 SETTABLEKS                       R60 R55 K115 ["_updateRenderItems"]
      567 DUPCLOSURE                       R60 K116 [PROTO_39]
      568 SETTABLEKS                       R60 R55 K117 ["_tryRevealPendingItem"]
      570 DUPCLOSURE                       R60 K118 [PROTO_40]
      571 CAPTURE                          VAL R8
      572 SETTABLEKS                       R60 R55 K119 ["clearRecent"]
      574 DUPCLOSURE                       R60 K120 [PROTO_42]
      575 CAPTURE                          VAL R8
      576 CAPTURE                          VAL R44
      577 CAPTURE                          VAL R10
      578 SETTABLEKS                       R60 R55 K121 ["_getFetchErrorCallback"]
      580 DUPCLOSURE                       R60 K122 [PROTO_43]
      581 CAPTURE                          VAL R23
      582 SETTABLEKS                       R60 R55 K123 ["_startNewScopeFetch"]
      584 DUPCLOSURE                       R60 K124 [PROTO_44]
      585 SETTABLEKS                       R60 R55 K125 ["_clearItems"]
      587 DUPCLOSURE                       R60 K126 [PROTO_45]
      588 SETTABLEKS                       R60 R55 K127 ["getSearchFolderCount"]
      590 DUPCLOSURE                       R60 K128 [PROTO_46]
      591 SETTABLEKS                       R60 R55 K129 ["setShowAllSearchFolders"]
      593 DUPCLOSURE                       R60 K130 [PROTO_47]
      594 SETTABLEKS                       R60 R55 K131 ["getShowAllSearchFolders"]
      596 DUPCLOSURE                       R60 K132 [PROTO_48]
      597 CAPTURE                          VAL R17
      598 CAPTURE                          VAL R23
      599 SETTABLEKS                       R60 R55 K133 ["_handleOnIsSearchInitiatedChanged"]
      601 DUPCLOSURE                       R60 K134 [PROTO_49]
      602 CAPTURE                          VAL R17
      603 CAPTURE                          VAL R23
      604 SETTABLEKS                       R60 R55 K135 ["_handleOnIsSearchRequestedChanged"]
      606 DUPCLOSURE                       R60 K136 [PROTO_50]
      607 CAPTURE                          VAL R17
      608 CAPTURE                          VAL R13
      609 SETTABLEKS                       R60 R55 K137 ["_clearAndFetchSearchItems"]
      611 DUPCLOSURE                       R60 K138 [PROTO_51]
      612 CAPTURE                          VAL R23
      613 CAPTURE                          VAL R13
      614 CAPTURE                          VAL R7
      615 CAPTURE                          VAL R6
      616 SETTABLEKS                       R60 R55 K139 ["refreshItems"]
      618 DUPCLOSURE                       R60 K140 [PROTO_52]
      619 SETTABLEKS                       R60 R55 K141 ["refreshAll"]
      621 DUPCLOSURE                       R60 K142 [PROTO_53]
      622 SETTABLEKS                       R60 R55 K143 ["removeItemAndUpdateRender"]
      624 DUPCLOSURE                       R60 K144 [PROTO_54]
      625 CAPTURE                          VAL R13
      626 SETTABLEKS                       R60 R55 K145 ["renameItemAndUpdateRender"]
      628 DUPCLOSURE                       R60 K146 [PROTO_55]
      629 CAPTURE                          VAL R16
      630 SETTABLEKS                       R60 R55 K147 ["getDraggedItems"]
      632 DUPCLOSURE                       R60 K148 [PROTO_57]
      633 CAPTURE                          VAL R39
      634 CAPTURE                          VAL R3
      635 CAPTURE                          VAL R54
      636 CAPTURE                          VAL R27
      637 SETTABLEKS                       R60 R55 K149 ["_goToFolder"]
      639 DUPCLOSURE                       R60 K150 [PROTO_58]
      640 CAPTURE                          VAL R3
      641 CAPTURE                          VAL R54
      642 CAPTURE                          VAL R27
      643 SETTABLEKS                       R60 R55 K151 ["DEPRECATED_goToFolder"]
      645 DUPCLOSURE                       R60 K152 [PROTO_65]
      646 CAPTURE                          VAL R4
      647 CAPTURE                          VAL R13
      648 CAPTURE                          VAL R27
      649 CAPTURE                          VAL R8
      650 CAPTURE                          VAL R28
      651 CAPTURE                          VAL R54
      652 CAPTURE                          VAL R16
      653 SETTABLEKS                       R60 R55 K153 ["_placeFolderInSidebar"]
      655 DUPCLOSURE                       R60 K154 [PROTO_66]
      656 CAPTURE                          VAL R44
      657 CAPTURE                          VAL R10
      658 SETTABLEKS                       R60 R55 K155 ["_showShowInFolderFailedToast"]
      660 DUPCLOSURE                       R60 K156 [PROTO_69]
      661 CAPTURE                          VAL R30
      662 CAPTURE                          VAL R54
      663 CAPTURE                          VAL R45
      664 CAPTURE                          VAL R2
      665 CAPTURE                          VAL R4
      666 CAPTURE                          VAL R13
      667 CAPTURE                          VAL R39
      668 CAPTURE                          VAL R28
      669 CAPTURE                          VAL R27
      670 CAPTURE                          VAL R16
      671 SETTABLEKS                       R60 R55 K157 ["showItemInFolder"]
      673 DUPCLOSURE                       R60 K158 [PROTO_75]
      674 CAPTURE                          VAL R54
      675 CAPTURE                          VAL R16
      676 CAPTURE                          VAL R45
      677 CAPTURE                          VAL R2
      678 SETTABLEKS                       R60 R55 K159 ["showAsset"]
      680 DUPCLOSURE                       R60 K160 [PROTO_79]
      681 CAPTURE                          VAL R13
      682 SETTABLEKS                       R60 R55 K161 ["_whenCreatorScopeKnown"]
      684 DUPCLOSURE                       R60 K162 [PROTO_80]
      685 SETTABLEKS                       R60 R55 K163 ["_cancelCreatorScopeWait"]
      687 DUPCLOSURE                       R60 K164 [PROTO_81]
      688 SETTABLEKS                       R60 R55 K165 ["_revealItemInScope"]
      690 DUPCLOSURE                       R60 K166 [PROTO_82]
      691 SETTABLEKS                       R60 R55 K167 ["getLastUsedFolderName"]
      693 DUPCLOSURE                       R60 K168 [PROTO_83]
      694 CAPTURE                          VAL R13
      695 CAPTURE                          VAL R54
      696 DUPCLOSURE                       R61 K169 [PROTO_84]
      697 SETTABLEKS                       R61 R55 K170 ["_updateLastUsedFolder"]
      699 DUPCLOSURE                       R61 K171 [PROTO_85]
      700 CAPTURE                          VAL R60
      701 CAPTURE                          VAL R13
      702 SETTABLEKS                       R61 R55 K172 ["requestMoveSelectionToItem"]
      704 DUPCLOSURE                       R61 K173 [PROTO_89]
      705 CAPTURE                          VAL R8
      706 CAPTURE                          VAL R45
      707 CAPTURE                          VAL R2
      708 CAPTURE                          VAL R3
      709 CAPTURE                          VAL R12
      710 CAPTURE                          VAL R44
      711 CAPTURE                          VAL R10
      712 SETTABLEKS                       R61 R55 K174 ["_requestMoveFromSearch"]
      714 DUPCLOSURE                       R61 K175 [PROTO_92]
      715 CAPTURE                          VAL R13
      716 CAPTURE                          VAL R50
      717 CAPTURE                          VAL R45
      718 CAPTURE                          VAL R2
      719 CAPTURE                          VAL R44
      720 CAPTURE                          VAL R10
      721 CAPTURE                          VAL R3
      722 CAPTURE                          VAL R27
      723 CAPTURE                          VAL R54
      724 CAPTURE                          VAL R5
      725 CAPTURE                          VAL R49
      726 SETTABLEKS                       R61 R55 K176 ["_requestMoveItems"]
      728 DUPCLOSURE                       R61 K177 [PROTO_96]
      729 CAPTURE                          VAL R54
      730 CAPTURE                          VAL R45
      731 CAPTURE                          VAL R2
      732 CAPTURE                          VAL R27
      733 CAPTURE                          VAL R13
      734 CAPTURE                          VAL R16
      735 CAPTURE                          VAL R5
      736 CAPTURE                          VAL R49
      737 CAPTURE                          VAL R44
      738 CAPTURE                          VAL R10
      739 SETTABLEKS                       R61 R55 K178 ["_requestCreateFolder"]
      741 DUPCLOSURE                       R61 K179 [PROTO_99]
      742 CAPTURE                          VAL R45
      743 CAPTURE                          VAL R2
      744 CAPTURE                          VAL R13
      745 CAPTURE                          VAL R5
      746 CAPTURE                          VAL R44
      747 CAPTURE                          VAL R10
      748 SETTABLEKS                       R61 R55 K180 ["_requestRenameFolder"]
      750 DUPCLOSURE                       R61 K181 [PROTO_100]
      751 SETTABLEKS                       R61 R55 K182 ["uploadStagedFolder"]
      753 DUPCLOSURE                       R61 K183 [PROTO_101]
      754 CAPTURE                          VAL R27
      755 SETTABLEKS                       R61 R55 K184 ["uploadStagedFolderPath"]
      757 DUPCLOSURE                       R61 K185 [PROTO_104]
      758 CAPTURE                          VAL R45
      759 CAPTURE                          VAL R2
      760 CAPTURE                          VAL R3
      761 CAPTURE                          VAL R5
      762 CAPTURE                          VAL R8
      763 CAPTURE                          VAL R44
      764 CAPTURE                          VAL R10
      765 SETTABLEKS                       R61 R55 K186 ["requestDeleteFolder"]
      767 DUPCLOSURE                       R61 K187 [PROTO_105]
      768 CAPTURE                          VAL R13
      769 CAPTURE                          VAL R16
      770 CAPTURE                          VAL R38
      771 CAPTURE                          VAL R52
      772 CAPTURE                          VAL R44
      773 CAPTURE                          VAL R10
      774 CAPTURE                          VAL R51
      775 SETTABLEKS                       R61 R55 K188 ["handleDoubleClick"]
      777 DUPCLOSURE                       R61 K189 [PROTO_106]
      778 SETTABLEKS                       R61 R55 K190 ["setLastItemClicked"]
      780 DUPCLOSURE                       R61 K191 [PROTO_107]
      781 CAPTURE                          VAL R31
      782 SETTABLEKS                       R61 R55 K192 ["changeSelection"]
      784 DUPCLOSURE                       R61 K193 [PROTO_108]
      785 SETTABLEKS                       R61 R55 K194 ["moveSelection"]
      787 DUPCLOSURE                       R61 K195 [PROTO_109]
      788 SETTABLEKS                       R61 R55 K196 ["syncSelectionIndices"]
      790 DUPCLOSURE                       R61 K197 [PROTO_110]
      791 CAPTURE                          VAL R16
      792 SETTABLEKS                       R61 R55 K198 ["getSingleItemSelected"]
      794 DUPCLOSURE                       R61 K199 [PROTO_111]
      795 SETTABLEKS                       R61 R55 K200 ["getItemInfo"]
      797 DUPCLOSURE                       R61 K201 [PROTO_112]
      798 CAPTURE                          VAL R35
      799 SETTABLEKS                       R61 R55 K202 ["getAssetTechnicalDetails"]
      801 DUPCLOSURE                       R61 K203 [PROTO_113]
      802 CAPTURE                          VAL R57
      803 SETTABLEKS                       R61 R55 K204 ["_getTechnicalDetailsItem"]
      805 DUPCLOSURE                       R61 K205 [PROTO_114]
      806 SETTABLEKS                       R61 R55 K206 ["canFetchAssetTechnicalDetails"]
      808 DUPCLOSURE                       R61 K207 [PROTO_119]
      809 CAPTURE                          VAL R12
      810 CAPTURE                          VAL R57
      811 CAPTURE                          VAL R35
      812 CAPTURE                          VAL R54
      813 CAPTURE                          VAL R16
      814 SETTABLEKS                       R61 R55 K208 ["fetchAssetTechnicalDetailsAsync"]
      816 DUPCLOSURE                       R61 K209 [PROTO_120]
      817 SETTABLEKS                       R61 R55 K210 ["getAssetSharing"]
      819 DUPCLOSURE                       R61 K211 [PROTO_121]
      820 CAPTURE                          VAL R13
      821 SETTABLEKS                       R61 R55 K212 ["isOwnedItem"]
      823 DUPCLOSURE                       R61 K213 [PROTO_122]
      824 CAPTURE                          VAL R13
      825 CAPTURE                          VAL R52
      826 SETTABLEKS                       R61 R55 K214 ["canEditItem"]
      828 DUPCLOSURE                       R61 K215 [PROTO_123]
      829 CAPTURE                          VAL R13
      830 CAPTURE                          VAL R53
      831 SETTABLEKS                       R61 R55 K216 ["_getSharingItem"]
      833 DUPCLOSURE                       R61 K217 [PROTO_124]
      834 SETTABLEKS                       R61 R55 K218 ["canFetchAssetSharing"]
      836 DUPCLOSURE                       R61 K219 [PROTO_131]
      837 CAPTURE                          VAL R12
      838 CAPTURE                          VAL R45
      839 CAPTURE                          VAL R2
      840 CAPTURE                          VAL R54
      841 CAPTURE                          VAL R16
      842 SETTABLEKS                       R61 R55 K220 ["fetchAssetSharingAsync"]
      844 DUPCLOSURE                       R61 K221 [PROTO_132]
      845 SETTABLEKS                       R61 R55 K222 ["invalidateAssetSharing"]
      847 DUPCLOSURE                       R61 K223 [PROTO_133]
      848 CAPTURE                          VAL R16
      849 CAPTURE                          VAL R13
      850 SETTABLEKS                       R61 R55 K224 ["DEPRECATED_getSelectionIdsHelper"]
      852 DUPCLOSURE                       R61 K225 [PROTO_134]
      853 CAPTURE                          VAL R16
      854 CAPTURE                          VAL R13
      855 SETTABLEKS                       R61 R55 K226 ["getSelectionIdsAndVersions"]
      857 DUPCLOSURE                       R61 K227 [PROTO_135]
      858 SETTABLEKS                       R61 R55 K228 ["getAudioPreviewManager"]
      860 DUPCLOSURE                       R61 K229 [PROTO_136]
      861 SETTABLEKS                       R61 R55 K230 ["getItemsCache"]
      863 DUPCLOSURE                       R61 K231 [PROTO_137]
      864 CAPTURE                          VAL R48
      865 CAPTURE                          VAL R13
      866 SETTABLEKS                       R61 R55 K232 ["_isPlaceBranchScope"]
      868 DUPCLOSURE                       R61 K233 [PROTO_138]
      869 CAPTURE                          VAL R13
      870 SETTABLEKS                       R61 R55 K234 ["_isGridView"]
      872 DUPCLOSURE                       R61 K235 [PROTO_139]
      873 CAPTURE                          VAL R13
      874 CAPTURE                          VAL R11
      875 SETTABLEKS                       R61 R55 K236 ["_applyPlaceTree"]
      877 DUPCLOSURE                       R61 K237 [PROTO_140]
      878 SETTABLEKS                       R61 R55 K238 ["getPlaceTreeInfo"]
      880 DUPCLOSURE                       R61 K239 [PROTO_141]
      881 SETTABLEKS                       R61 R55 K240 ["togglePlaceExpansion"]
      883 DUPCLOSURE                       R61 K241 [PROTO_142]
      884 SETTABLEKS                       R61 R55 K242 ["_regroupPlaceRows"]
      886 DUPCLOSURE                       R61 K243 [PROTO_143]
      887 SETTABLEKS                       R61 R55 K244 ["getRenderItems"]
      889 DUPCLOSURE                       R61 K245 [PROTO_144]
      890 CAPTURE                          VAL R13
      891 SETTABLEKS                       R61 R55 K246 ["requestNextPage"]
      893 DUPCLOSURE                       R61 K247 [PROTO_145]
      894 CAPTURE                          VAL R13
      895 CAPTURE                          VAL R52
      896 SETTABLEKS                       R61 R55 K248 ["selectionHasInsertableAssets"]
      898 DUPCLOSURE                       R61 K249 [PROTO_146]
      899 CAPTURE                          VAL R16
      900 DUPCLOSURE                       R62 K250 [PROTO_147]
      901 CAPTURE                          VAL R13
      902 CAPTURE                          VAL R52
      903 SETTABLEKS                       R62 R55 K251 ["canAddItemsToExperience"]
      905 DUPCLOSURE                       R62 K252 [PROTO_148]
      906 CAPTURE                          VAL R13
      907 CAPTURE                          VAL R41
      908 CAPTURE                          VAL R42
      909 CAPTURE                          VAL R36
      910 CAPTURE                          VAL R52
      911 CAPTURE                          VAL R16
      912 SETTABLEKS                       R62 R55 K253 ["requestAddItemsToExperience"]
      914 DUPCLOSURE                       R62 K254 [PROTO_149]
      915 CAPTURE                          VAL R13
      916 CAPTURE                          VAL R53
      917 SETTABLEKS                       R62 R55 K255 ["selectionHasShareableAssets"]
      919 DUPCLOSURE                       R62 K256 [PROTO_150]
      920 CAPTURE                          VAL R13
      921 SETTABLEKS                       R62 R55 K257 ["getSelectionDraftCount"]
      923 DUPCLOSURE                       R62 K258 [PROTO_151]
      924 CAPTURE                          VAL R13
      925 SETTABLEKS                       R62 R55 K259 ["currentScopeHasDraftAssets"]
      927 DUPCLOSURE                       R62 K260 [PROTO_152]
      928 CAPTURE                          VAL R58
      929 CAPTURE                          VAL R42
      930 SETTABLEKS                       R62 R55 K261 ["getInsertDataForDrag"]
      932 DUPCLOSURE                       R62 K262 [PROTO_153]
      933 CAPTURE                          VAL R58
      934 SETTABLEKS                       R62 R55 K263 ["getInsertData"]
      936 DUPCLOSURE                       R62 K264 [PROTO_154]
      937 CAPTURE                          VAL R13
      938 SETTABLEKS                       R62 R55 K265 ["getAssetTypes"]
      940 DUPCLOSURE                       R62 K266 [PROTO_155]
      941 CAPTURE                          VAL R19
      942 SETTABLEKS                       R62 R55 K267 ["getCreators"]
      944 DUPCLOSURE                       R62 K268 [PROTO_156]
      945 CAPTURE                          VAL R17
      946 SETTABLEKS                       R62 R55 K269 ["_updateAfterSortChange"]
      948 DUPCLOSURE                       R62 K270 [PROTO_157]
      949 CAPTURE                          VAL R13
      950 CAPTURE                          VAL R17
      951 SETTABLEKS                       R62 R55 K271 ["_updateAfterFilterChanges"]
      953 DUPCLOSURE                       R62 K272 [PROTO_158]
      954 SETTABLEKS                       R62 R55 K273 ["getFilters"]
      956 DUPCLOSURE                       R62 K274 [PROTO_159]
      957 CAPTURE                          VAL R18
      958 SETTABLEKS                       R62 R55 K275 ["_addFilter"]
      960 DUPCLOSURE                       R62 K276 [PROTO_160]
      961 SETTABLEKS                       R62 R55 K277 ["_removeFilter"]
      963 DUPCLOSURE                       R62 K278 [PROTO_161]
      964 CAPTURE                          VAL R13
      965 SETTABLEKS                       R62 R55 K279 ["_clearAssetTypeFilter"]
      967 DUPCLOSURE                       R62 K280 [PROTO_162]
      968 SETTABLEKS                       R62 R55 K281 ["hasFilter"]
      970 DUPCLOSURE                       R62 K282 [PROTO_163]
      971 CAPTURE                          VAL R46
      972 CAPTURE                          VAL R5
      973 CAPTURE                          VAL R13
      974 SETTABLEKS                       R62 R55 K283 ["_sendFilterAppliedEvent"]
      976 DUPCLOSURE                       R62 K284 [PROTO_164]
      977 CAPTURE                          VAL R7
      978 CAPTURE                          VAL R6
      979 SETTABLEKS                       R62 R55 K285 ["toggleFilter"]
      981 DUPCLOSURE                       R62 K286 [PROTO_165]
      982 CAPTURE                          VAL R7
      983 CAPTURE                          VAL R6
      984 CAPTURE                          VAL R13
      985 SETTABLEKS                       R62 R55 K287 ["togglePackagesFilter"]
      987 DUPCLOSURE                       R62 K288 [PROTO_166]
      988 CAPTURE                          VAL R7
      989 CAPTURE                          VAL R6
      990 CAPTURE                          VAL R13
      991 SETTABLEKS                       R62 R55 K289 ["toggleArchivedFilter"]
      993 DUPCLOSURE                       R62 K290 [PROTO_167]
      994 CAPTURE                          VAL R13
      995 SETTABLEKS                       R62 R55 K291 ["clearFilters"]
      997 DUPCLOSURE                       R62 K292 [PROTO_168]
      998 SETTABLEKS                       R62 R55 K293 ["getSorts"]
     1000 DUPCLOSURE                       R62 K294 [PROTO_169]
     1001 SETTABLEKS                       R62 R55 K295 ["setSorts"]
     1003 DUPCLOSURE                       R62 K296 [PROTO_170]
     1004 CAPTURE                          VAL R7
     1005 CAPTURE                          VAL R6
     1006 SETTABLEKS                       R62 R55 K297 ["addSort"]
     1008 DUPCLOSURE                       R62 K298 [PROTO_171]
     1009 SETTABLEKS                       R62 R55 K299 ["getSelection"]
     1011 DUPCLOSURE                       R62 K300 [PROTO_172]
     1012 SETTABLEKS                       R62 R55 K301 ["setSelection"]
     1014 DUPCLOSURE                       R62 K302 [PROTO_173]
     1015 CAPTURE                          VAL R17
     1016 SETTABLEKS                       R62 R55 K303 ["modifySelection"]
     1018 DUPCLOSURE                       R62 K304 [PROTO_174]
     1019 SETTABLEKS                       R62 R55 K305 ["handleRightClick"]
     1021 DUPCLOSURE                       R62 K306 [PROTO_175]
     1022 SETTABLEKS                       R62 R55 K307 ["consumeRightClickChangedSelection"]
     1024 DUPCLOSURE                       R62 K308 [PROTO_176]
     1025 SETTABLEKS                       R62 R55 K309 ["getStagedEditItemPath"]
     1027 DUPCLOSURE                       R62 K310 [PROTO_177]
     1028 SETTABLEKS                       R62 R55 K311 ["setStagedEditItemPath"]
     1030 DUPCLOSURE                       R62 K312 [PROTO_178]
     1031 SETTABLEKS                       R62 R55 K313 ["removeStagedItem"]
     1033 DUPCLOSURE                       R62 K314 [PROTO_179]
     1034 CAPTURE                          VAL R13
     1035 SETTABLEKS                       R62 R55 K315 ["stageNewFolder"]
     1037 DUPCLOSURE                       R62 K316 [PROTO_180]
     1038 SETTABLEKS                       R62 R55 K317 ["setAnalyticsInsertAction"]
     1040 DUPCLOSURE                       R62 K318 [PROTO_181]
     1041 CAPTURE                          VAL R54
     1042 CAPTURE                          VAL R5
     1043 CAPTURE                          VAL R16
     1044 SETTABLEKS                       R62 R55 K319 ["sendInsertToAnalytics"]
     1046 DUPCLOSURE                       R62 K320 [PROTO_182]
     1047 SETTABLEKS                       R62 R55 K321 ["getCurrentShownScope"]
     1049 DUPCLOSURE                       R62 K322 [PROTO_183]
     1050 SETTABLEKS                       R62 R55 K323 ["getPlugin"]
     1052 RETURN                           R55 1
