PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["None"]
        3 JUMPIFNOTEQ                      R0 R1 ; [+3]
        5 LOADNIL                          R1
        6 RETURN                           R1 1
        7 RETURN                           R0 1

PROTO_1:
        0 GETTABLEKS                       R3 R1 K0 ["PluginController"]
        2 NAMECALL                         R3 R3 K1 ["getGameInfo"]
        4 CALL                             R3 1 1
        5 DUPTABLE                         R4 K3 [{"gameName"}]
        6 GETTABLEKS                       R5 R3 K4 ["Name"]
        8 SETTABLEKS                       R5 R4 K2 ["gameName"]
       10 RETURN                           R4 1

PROTO_2:
        0 GETTABLEKS                       R3 R1 K0 ["ItemsController"]
        2 NAMECALL                         R4 R3 K1 ["getItemsCache"]
        4 CALL                             R4 1 1
        5 NAMECALL                         R5 R3 K2 ["getCurrentShownScope"]
        7 CALL                             R5 1 1
        8 GETUPVAL                         R6 0
        9 GETTABLEKS                       R6 R6 K3 ["keys"]
       11 NAMECALL                         R7 R3 K4 ["getSelection"]
       13 CALL                             R7 1 -1
       14 CALL                             R6 -1 1
       15 GETTABLEKS                       R9 R5 K5 ["Uid"]
       17 MOVE                             R10 R6
       18 GETUPVAL                         R11 1
       19 GETTABLEKS                       R11 R11 K6 ["AssetInfoField"]
       21 GETTABLEKS                       R11 R11 K7 ["AssetId"]
       23 NAMECALL                         R7 R4 K8 ["getData"]
       25 CALL                             R7 4 1
       26 GETTABLEKS                       R10 R5 K5 ["Uid"]
       28 MOVE                             R11 R6
       29 GETUPVAL                         R12 1
       30 GETTABLEKS                       R12 R12 K6 ["AssetInfoField"]
       32 GETTABLEKS                       R12 R12 K9 ["AssetType"]
       34 NAMECALL                         R8 R4 K8 ["getData"]
       36 CALL                             R8 4 1
       37 GETUPVAL                         R9 2
       38 CALL                             R9 0 1
       39 JUMPIFNOT                        R9 ; [+12]
       40 GETTABLEKS                       R12 R5 K5 ["Uid"]
       42 MOVE                             R13 R6
       43 GETUPVAL                         R14 1
       44 GETTABLEKS                       R14 R14 K6 ["AssetInfoField"]
       46 GETTABLEKS                       R14 R14 K10 ["Creator"]
       48 NAMECALL                         R10 R4 K8 ["getData"]
       50 CALL                             R10 4 1
       51 JUMP                             ; [+1]
       52 LOADNIL                          R10
       53 MOVE                             R11 R9
       54 JUMPIFNOT                        R11 ; [+2]
       55 GETUPVAL                         R11 3
       56 CALL                             R11 0 1
       57 JUMPIFNOT                        R11 ; [+41]
       58 DUPTABLE                         R12 K14 [{"DraftStatus", "VersionNumber", "ModerationStatus"}]
       59 GETTABLEKS                       R15 R5 K5 ["Uid"]
       61 MOVE                             R16 R6
       62 GETUPVAL                         R17 1
       63 GETTABLEKS                       R17 R17 K6 ["AssetInfoField"]
       65 GETTABLEKS                       R17 R17 K11 ["DraftStatus"]
       67 NAMECALL                         R13 R4 K8 ["getData"]
       69 CALL                             R13 4 1
       70 SETTABLEKS                       R13 R12 K11 ["DraftStatus"]
       72 GETTABLEKS                       R15 R5 K5 ["Uid"]
       74 MOVE                             R16 R6
       75 GETUPVAL                         R17 1
       76 GETTABLEKS                       R17 R17 K6 ["AssetInfoField"]
       78 GETTABLEKS                       R17 R17 K12 ["VersionNumber"]
       80 NAMECALL                         R13 R4 K8 ["getData"]
       82 CALL                             R13 4 1
       83 SETTABLEKS                       R13 R12 K12 ["VersionNumber"]
       85 GETTABLEKS                       R15 R5 K5 ["Uid"]
       87 MOVE                             R16 R6
       88 GETUPVAL                         R17 1
       89 GETTABLEKS                       R17 R17 K6 ["AssetInfoField"]
       91 GETTABLEKS                       R17 R17 K13 ["ModerationStatus"]
       93 NAMECALL                         R13 R4 K8 ["getData"]
       95 CALL                             R13 4 1
       96 SETTABLEKS                       R13 R12 K13 ["ModerationStatus"]
       98 JUMP                             ; [+1]
       99 LOADNIL                          R12
      100 DUPTABLE                         R13 K19 [{"assetIds", "assetTypes", "creators", "publishStates"}]
      101 NEWTABLE                         R14 0 0
      103 SETTABLEKS                       R14 R13 K15 ["assetIds"]
      105 NEWTABLE                         R14 0 0
      107 SETTABLEKS                       R14 R13 K16 ["assetTypes"]
      109 JUMPIFNOT                        R9 ; [+3]
      110 NEWTABLE                         R14 0 0
      112 JUMP                             ; [+1]
      113 LOADNIL                          R14
      114 SETTABLEKS                       R14 R13 K17 ["creators"]
      116 JUMPIFNOT                        R11 ; [+3]
      117 NEWTABLE                         R14 0 0
      119 JUMP                             ; [+1]
      120 LOADNIL                          R14
      121 SETTABLEKS                       R14 R13 K18 ["publishStates"]
      123 MOVE                             R14 R8
      124 LOADNIL                          R15
      125 LOADNIL                          R16
      126 FORGPREP                         R14
      127 GETUPVAL                         R19 4
      128 MOVE                             R20 R18
      129 CALL                             R19 1 1
      130 JUMPIFNOT                        R19 ; [+95]
      131 GETTABLEKS                       R20 R13 K15 ["assetIds"]
      133 GETTABLE                         R21 R7 R17
      134 FASTCALL2                        TABLE_INSERT R20 R21 ; [+3]
      136 GETIMPORT                        R19 K22 [table.insert]
      138 CALL                             R19 2 0
      139 GETTABLEKS                       R20 R13 K16 ["assetTypes"]
      141 FASTCALL2                        TABLE_INSERT R20 R18 ; [+4]
      143 MOVE                             R21 R18
      144 GETIMPORT                        R19 K22 [table.insert]
      146 CALL                             R19 2 0
      147 JUMPIFEQKNIL                     R10 ; [+13]
      149 GETTABLEKS                       R19 R13 K17 ["creators"]
      151 JUMPIFEQKNIL                     R19 ; [+9]
      153 GETTABLEKS                       R20 R13 K17 ["creators"]
      155 GETTABLE                         R21 R10 R17
      156 FASTCALL2                        TABLE_INSERT R20 R21 ; [+3]
      158 GETIMPORT                        R19 K22 [table.insert]
      160 CALL                             R19 2 0
      161 JUMPIFEQKNIL                     R10 ; [+64]
      163 JUMPIFEQKNIL                     R12 ; [+62]
      165 GETTABLEKS                       R19 R13 K18 ["publishStates"]
      167 JUMPIFEQKNIL                     R19 ; [+58]
      169 GETTABLEKS                       R19 R13 K18 ["publishStates"]
      171 GETTABLEKS                       R21 R13 K15 ["assetIds"]
      173 LENGTH                           R20 R21
      174 DUPTABLE                         R21 K23 [{"Creator", "DraftStatus", "VersionNumber", "ModerationStatus"}]
      175 GETTABLE                         R23 R10 R17
      176 GETUPVAL                         R24 0
      177 GETTABLEKS                       R24 R24 K24 ["None"]
      179 JUMPIFNOTEQ                      R23 R24 ; [+3]
      181 LOADNIL                          R22
      182 JUMP                             ; [+1]
      183 MOVE                             R22 R23
      184 SETTABLEKS                       R22 R21 K10 ["Creator"]
      186 GETTABLEKS                       R24 R12 K11 ["DraftStatus"]
      188 GETTABLE                         R23 R24 R17
      189 GETUPVAL                         R24 0
      190 GETTABLEKS                       R24 R24 K24 ["None"]
      192 JUMPIFNOTEQ                      R23 R24 ; [+3]
      194 LOADNIL                          R22
      195 JUMP                             ; [+1]
      196 MOVE                             R22 R23
      197 SETTABLEKS                       R22 R21 K11 ["DraftStatus"]
      199 GETTABLEKS                       R24 R12 K12 ["VersionNumber"]
      201 GETTABLE                         R23 R24 R17
      202 GETUPVAL                         R24 0
      203 GETTABLEKS                       R24 R24 K24 ["None"]
      205 JUMPIFNOTEQ                      R23 R24 ; [+3]
      207 LOADNIL                          R22
      208 JUMP                             ; [+1]
      209 MOVE                             R22 R23
      210 SETTABLEKS                       R22 R21 K12 ["VersionNumber"]
      212 GETTABLEKS                       R24 R12 K13 ["ModerationStatus"]
      214 GETTABLE                         R23 R24 R17
      215 GETUPVAL                         R24 0
      216 GETTABLEKS                       R24 R24 K24 ["None"]
      218 JUMPIFNOTEQ                      R23 R24 ; [+3]
      220 LOADNIL                          R22
      221 JUMP                             ; [+1]
      222 MOVE                             R22 R23
      223 SETTABLEKS                       R22 R21 K13 ["ModerationStatus"]
      225 SETTABLE                         R21 R19 R20
      226 FORGLOOP                         R14 2 ; [-100]
      228 GETTABLEKS                       R15 R13 K15 ["assetIds"]
      230 LENGTH                           R14 R15
      231 JUMPIFNOTEQKN                    R14 K25 [0] ; [+2]
      233 RETURN                           R0 0
      234 GETTABLEKS                       R14 R1 K26 ["PluginController"]
      236 NAMECALL                         R14 R14 K27 ["getPlugin"]
      238 CALL                             R14 1 1
      239 LOADK                            R16 K28 ["OnAddToExperience"]
      240 MOVE                             R17 R13
      241 MOVE                             R18 R5
      242 NAMECALL                         R14 R14 K29 ["Invoke"]
      244 CALL                             R14 4 0
      245 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 JUMPIF                           R3 ; [+2]
        3 LOADB                            R3 0
        4 RETURN                           R3 1
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K0 ["MenuContext"]
        8 GETTABLEKS                       R3 R3 K1 ["Asset"]
       10 JUMPIFEQ                         R0 R3 ; [+3]
       12 LOADB                            R3 0
       13 RETURN                           R3 1
       14 GETTABLEKS                       R3 R1 K2 ["PluginController"]
       16 NAMECALL                         R3 R3 K3 ["getGameInfo"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R3 R3 K4 ["Id"]
       21 JUMPIFNOTEQKN                    R3 K5 [0] ; [+3]
       23 LOADB                            R3 0
       24 RETURN                           R3 1
       25 GETTABLEKS                       R3 R1 K6 ["ItemsController"]
       27 NAMECALL                         R3 R3 K7 ["getCurrentShownScope"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R1 K8 ["ExplorerController"]
       32 MOVE                             R6 R3
       33 NAMECALL                         R4 R4 K9 ["getScopeRoot"]
       35 CALL                             R4 2 1
       36 JUMPIFNOT                        R4 ; [+18]
       37 GETTABLEKS                       R5 R4 K10 ["Type"]
       39 GETUPVAL                         R6 1
       40 GETTABLEKS                       R6 R6 K11 ["ScopeType"]
       42 GETTABLEKS                       R6 R6 K12 ["Universe"]
       44 JUMPIFEQ                         R5 R6 ; [+8]
       46 GETUPVAL                         R6 1
       47 GETTABLEKS                       R6 R6 K11 ["ScopeType"]
       49 GETTABLEKS                       R6 R6 K13 ["ProjectPlaces"]
       51 JUMPIFNOTEQ                      R5 R6 ; [+3]
       53 LOADB                            R6 0
       54 RETURN                           R6 1
       55 GETTABLEKS                       R5 R1 K6 ["ItemsController"]
       57 NAMECALL                         R5 R5 K14 ["selectionHasInsertableAssets"]
       59 CALL                             R5 1 -1
       60 RETURN                           R5 -1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["ItemsController"]
        2 NAMECALL                         R2 R1 K1 ["getCurrentShownScope"]
        4 CALL                             R2 1 1
        5 GETTABLEKS                       R3 R2 K2 ["Type"]
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R4 R4 K3 ["ScopeType"]
       10 GETTABLEKS                       R4 R4 K4 ["ProjectPlaces"]
       12 JUMPIFNOTEQ                      R3 R4 ; [+3]
       14 LOADB                            R3 0
       15 RETURN                           R3 1
       16 NAMECALL                         R3 R1 K5 ["getItemsCache"]
       18 CALL                             R3 1 1
       19 NAMECALL                         R4 R1 K6 ["getSelection"]
       21 CALL                             R4 1 3
       22 FORGPREP                         R4
       23 GETTABLEKS                       R11 R2 K7 ["Uid"]
       25 MOVE                             R12 R7
       26 GETUPVAL                         R13 0
       27 GETTABLEKS                       R13 R13 K8 ["AssetInfoField"]
       29 GETTABLEKS                       R13 R13 K9 ["AssetType"]
       31 NAMECALL                         R9 R3 K10 ["getItemField"]
       33 CALL                             R9 4 1
       34 GETUPVAL                         R10 1
       35 GETTABLEKS                       R10 R10 K11 ["includes"]
       37 MOVE                             R11 R9
       38 CALL                             R10 1 1
       39 JUMPIFNOT                        R10 ; [+6]
       40 GETUPVAL                         R10 2
       41 MOVE                             R11 R9
       42 CALL                             R10 1 1
       43 JUMPIFNOT                        R10 ; [+2]
       44 LOADB                            R10 1
       45 RETURN                           R10 1
       46 FORGLOOP                         R4 2 ; [-24]
       48 LOADB                            R4 0
       49 RETURN                           R4 1

PROTO_5:
        0 GETTABLEKS                       R3 R1 K0 ["ItemsController"]
        2 NAMECALL                         R3 R3 K1 ["getInsertData"]
        4 CALL                             R3 1 1
        5 GETTABLEKS                       R5 R3 K2 ["Ids"]
        7 LENGTH                           R4 R5
        8 JUMPIFNOTEQKN                    R4 K3 [0] ; [+2]
       10 RETURN                           R0 0
       11 GETTABLEKS                       R4 R1 K4 ["PluginController"]
       13 NAMECALL                         R4 R4 K5 ["getPlugin"]
       15 CALL                             R4 1 1
       16 LOADK                            R6 K6 ["OnAddToProject"]
       17 GETUPVAL                         R7 0
       18 MOVE                             R8 R3
       19 CALL                             R7 1 -1
       20 NAMECALL                         R4 R4 K7 ["Invoke"]
       22 CALL                             R4 -1 0
       23 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 JUMPIFNOT                        R3 ; [+3]
        3 GETUPVAL                         R3 1
        4 CALL                             R3 0 1
        5 JUMPIF                           R3 ; [+2]
        6 LOADB                            R3 0
        7 RETURN                           R3 1
        8 LOADB                            R3 0
        9 GETUPVAL                         R4 2
       10 GETTABLEKS                       R4 R4 K0 ["MenuContext"]
       12 GETTABLEKS                       R4 R4 K1 ["Asset"]
       14 JUMPIFNOTEQ                      R0 R4 ; [+4]
       16 GETUPVAL                         R3 3
       17 MOVE                             R4 R1
       18 CALL                             R3 1 1
       19 RETURN                           R3 1

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["ItemsController"]
        2 NAMECALL                         R1 R1 K1 ["getSingleItemSelected"]
        4 CALL                             R1 1 1
        5 LOADB                            R2 0
        6 JUMPIFEQKNIL                     R1 ; [+7]
        8 GETTABLEKS                       R2 R0 K0 ["ItemsController"]
       10 MOVE                             R4 R1
       11 NAMECALL                         R2 R2 K2 ["canEditItem"]
       13 CALL                             R2 2 1
       14 RETURN                           R2 1

PROTO_8:
        0 GETTABLEKS                       R4 R1 K0 ["ItemsController"]
        2 NAMECALL                         R4 R4 K1 ["getSingleItemSelected"]
        4 CALL                             R4 1 1
        5 LOADB                            R3 0
        6 JUMPIFEQKNIL                     R4 ; [+8]
        8 GETTABLEKS                       R5 R1 K0 ["ItemsController"]
       10 MOVE                             R7 R4
       11 NAMECALL                         R5 R5 K2 ["canEditItem"]
       13 CALL                             R5 2 1
       14 MOVE                             R3 R5
       15 JUMPIF                           R3 ; [+1]
       16 RETURN                           R0 0
       17 GETTABLEKS                       R3 R1 K0 ["ItemsController"]
       19 NAMECALL                         R3 R3 K1 ["getSingleItemSelected"]
       21 CALL                             R3 1 1
       22 JUMPIFEQKNIL                     R3 ; [+7]
       24 GETUPVAL                         R4 0
       25 GETTABLEKS                       R5 R3 K3 ["AssetId"]
       27 GETTABLEKS                       R6 R3 K4 ["AssetType"]
       29 CALL                             R4 2 0
       30 RETURN                           R0 0

PROTO_9:
        0 LOADB                            R3 0
        1 GETUPVAL                         R4 0
        2 GETTABLEKS                       R4 R4 K0 ["MenuContext"]
        4 GETTABLEKS                       R4 R4 K1 ["Asset"]
        6 JUMPIFNOTEQ                      R0 R4 ; [+13]
        8 GETIMPORT                        R4 K3 [next]
       10 GETTABLEKS                       R5 R1 K4 ["ItemsController"]
       12 NAMECALL                         R5 R5 K5 ["getSelection"]
       14 CALL                             R5 1 -1
       15 CALL                             R4 -1 1
       16 JUMPIFNOTEQKNIL                  R4 ; [+2]
       18 LOADB                            R3 0 +1
       19 LOADB                            R3 1
       20 RETURN                           R3 1

PROTO_10:
        0 GETTABLEKS                       R5 R1 K0 ["ItemsController"]
        2 NAMECALL                         R5 R5 K1 ["getSingleItemSelected"]
        4 CALL                             R5 1 1
        5 LOADB                            R4 0
        6 JUMPIFEQKNIL                     R5 ; [+8]
        8 GETTABLEKS                       R6 R1 K0 ["ItemsController"]
       10 MOVE                             R8 R5
       11 NAMECALL                         R6 R6 K2 ["canEditItem"]
       13 CALL                             R6 2 1
       14 MOVE                             R4 R6
       15 NOT                              R3 R4
       16 RETURN                           R3 1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["closeDialog"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_12:
        0 GETTABLEKS                       R3 R1 K0 ["ItemsController"]
        2 NAMECALL                         R4 R3 K1 ["getCurrentShownScope"]
        4 CALL                             R4 1 1
        5 NAMECALL                         R5 R3 K2 ["getItemsCache"]
        7 CALL                             R5 1 1
        8 GETUPVAL                         R6 0
        9 GETTABLEKS                       R6 R6 K3 ["keys"]
       11 NAMECALL                         R7 R3 K4 ["getSelection"]
       13 CALL                             R7 1 -1
       14 CALL                             R6 -1 1
       15 GETTABLEKS                       R9 R4 K5 ["Uid"]
       17 MOVE                             R10 R6
       18 GETUPVAL                         R11 1
       19 GETTABLEKS                       R11 R11 K6 ["AssetInfoField"]
       21 GETTABLEKS                       R11 R11 K7 ["AssetId"]
       23 NAMECALL                         R7 R5 K8 ["getData"]
       25 CALL                             R7 4 1
       26 GETTABLEKS                       R10 R4 K5 ["Uid"]
       28 MOVE                             R11 R6
       29 GETUPVAL                         R12 1
       30 GETTABLEKS                       R12 R12 K6 ["AssetInfoField"]
       32 GETTABLEKS                       R12 R12 K9 ["VersionNumber"]
       34 NAMECALL                         R8 R5 K8 ["getData"]
       36 CALL                             R8 4 1
       37 GETTABLEKS                       R11 R4 K5 ["Uid"]
       39 MOVE                             R12 R6
       40 GETUPVAL                         R13 1
       41 GETTABLEKS                       R13 R13 K6 ["AssetInfoField"]
       43 GETTABLEKS                       R13 R13 K10 ["ModerationStatus"]
       45 NAMECALL                         R9 R5 K8 ["getData"]
       47 CALL                             R9 4 1
       48 GETTABLEKS                       R12 R4 K5 ["Uid"]
       50 MOVE                             R13 R6
       51 GETUPVAL                         R14 1
       52 GETTABLEKS                       R14 R14 K6 ["AssetInfoField"]
       54 GETTABLEKS                       R14 R14 K11 ["DraftStatus"]
       56 NAMECALL                         R10 R5 K8 ["getData"]
       58 CALL                             R10 4 1
       59 NEWTABLE                         R11 0 0
       61 LOADN                            R14 1
       62 LENGTH                           R12 R6
       63 LOADN                            R13 1
       64 FORNPREP                         R12
       65 GETTABLE                         R15 R10 R14
       66 GETUPVAL                         R16 1
       67 GETTABLEKS                       R16 R16 K11 ["DraftStatus"]
       69 GETTABLEKS                       R16 R16 K12 ["Draft"]
       71 JUMPIFNOTEQ                      R15 R16 ; [+16]
       73 GETTABLE                         R15 R9 R14
       74 GETUPVAL                         R16 1
       75 GETTABLEKS                       R16 R16 K10 ["ModerationStatus"]
       77 GETTABLEKS                       R16 R16 K13 ["Rejected"]
       79 JUMPIFNOTEQ                      R15 R16 ; [+8]
       81 GETTABLE                         R17 R6 R14
       82 FASTCALL2                        TABLE_INSERT R11 R17 ; [+4]
       84 MOVE                             R16 R11
       85 GETIMPORT                        R15 K16 [table.insert]
       87 CALL                             R15 2 0
       88 FORNLOOP                         R12
       89 LENGTH                           R12 R11
       90 LOADN                            R13 0
       91 JUMPIFNOTLT                      R13 R12 ; [+52]
       93 GETTABLEKS                       R12 R1 K17 ["PluginController"]
       95 GETTABLEKS                       R13 R1 K18 ["Localization"]
       97 DUPTABLE                         R14 K22 [{"Title", "Size", "Type"}]
       98 LOADK                            R17 K23 ["ContextMenu"]
       99 LOADK                            R18 K24 ["Publish"]
      100 NAMECALL                         R15 R13 K25 ["getText"]
      102 CALL                             R15 3 1
      103 SETTABLEKS                       R15 R14 K19 ["Title"]
      105 GETUPVAL                         R15 2
      106 GETTABLEKS                       R15 R15 K26 ["QuickShareDialogSize"]
      108 SETTABLEKS                       R15 R14 K20 ["Size"]
      110 GETUPVAL                         R15 1
      111 GETTABLEKS                       R15 R15 K27 ["DialogType"]
      113 GETTABLEKS                       R15 R15 K28 ["AssetError"]
      115 SETTABLEKS                       R15 R14 K21 ["Type"]
      117 DUPTABLE                         R15 K34 [{["Title"], ["Description"], ["AssetPaths"], ["CanClose"] = True, ["OnClose"]}]
      118 LOADK                            R18 K24 ["Publish"]
      119 LOADK                            R19 K35 ["ErrorTitle"]
      120 NAMECALL                         R16 R13 K25 ["getText"]
      122 CALL                             R16 3 1
      123 SETTABLEKS                       R16 R15 K19 ["Title"]
      125 LOADK                            R18 K24 ["Publish"]
      126 LOADK                            R19 K36 ["ErrorDescription"]
      127 NAMECALL                         R16 R13 K25 ["getText"]
      129 CALL                             R16 3 1
      130 SETTABLEKS                       R16 R15 K29 ["Description"]
      132 SETTABLEKS                       R11 R15 K30 ["AssetPaths"]
      134 NEWCLOSURE                       R16 P0
      135 CAPTURE                          VAL R12
      136 SETTABLEKS                       R16 R15 K33 ["OnClose"]
      138 MOVE                             R18 R14
      139 MOVE                             R19 R15
      140 NAMECALL                         R16 R12 K37 ["setDialog"]
      142 CALL                             R16 3 0
      143 RETURN                           R0 0
      144 NEWTABLE                         R12 0 0
      146 NEWTABLE                         R13 0 0
      148 LOADN                            R16 1
      149 LENGTH                           R14 R6
      150 LOADN                            R15 1
      151 FORNPREP                         R14
      152 GETTABLE                         R17 R10 R16
      153 GETUPVAL                         R18 1
      154 GETTABLEKS                       R18 R18 K11 ["DraftStatus"]
      156 GETTABLEKS                       R18 R18 K12 ["Draft"]
      158 JUMPIFNOTEQ                      R17 R18 ; [+15]
      160 GETTABLE                         R20 R7 R16
      161 FASTCALL2                        TABLE_INSERT R12 R20 ; [+4]
      163 MOVE                             R19 R12
      164 GETIMPORT                        R18 K16 [table.insert]
      166 CALL                             R18 2 0
      167 GETTABLE                         R20 R8 R16
      168 FASTCALL2                        TABLE_INSERT R13 R20 ; [+4]
      170 MOVE                             R19 R13
      171 GETIMPORT                        R18 K16 [table.insert]
      173 CALL                             R18 2 0
      174 FORNLOOP                         R14
      175 LENGTH                           R14 R12
      176 JUMPIFNOTEQKN                    R14 K38 [0] ; [+2]
      178 RETURN                           R0 0
      179 GETTABLEKS                       R14 R1 K17 ["PluginController"]
      181 NAMECALL                         R14 R14 K39 ["getPlugin"]
      183 CALL                             R14 1 1
      184 LOADK                            R16 K40 ["OnPublishItems"]
      185 MOVE                             R17 R12
      186 MOVE                             R18 R13
      187 NAMECALL                         R14 R14 K41 ["Invoke"]
      189 CALL                             R14 4 0
      190 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 JUMPIF                           R3 ; [+2]
        3 LOADB                            R3 0
        4 RETURN                           R3 1
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K0 ["MenuContext"]
        8 GETTABLEKS                       R3 R3 K1 ["Asset"]
       10 JUMPIFEQ                         R0 R3 ; [+3]
       12 LOADB                            R3 0
       13 RETURN                           R3 1
       14 GETTABLEKS                       R3 R1 K2 ["ItemsController"]
       16 NAMECALL                         R4 R3 K3 ["getCurrentShownScope"]
       18 CALL                             R4 1 1
       19 GETTABLEKS                       R5 R4 K4 ["Type"]
       21 GETUPVAL                         R6 1
       22 GETTABLEKS                       R6 R6 K5 ["ScopeType"]
       24 GETTABLEKS                       R6 R6 K6 ["ProjectPlaces"]
       26 JUMPIFNOTEQ                      R5 R6 ; [+3]
       28 LOADB                            R5 0
       29 RETURN                           R5 1
       30 NAMECALL                         R5 R3 K7 ["getSelectionDraftCount"]
       32 CALL                             R5 1 1
       33 LOADB                            R6 0
       34 LOADN                            R7 0
       35 JUMPIFNOTLT                      R7 R5 ; [+7]
       37 GETUPVAL                         R7 2
       38 CALL                             R7 0 1
       39 JUMPIFLE                         R5 R7 ; [+2]
       41 LOADB                            R6 0 +1
       42 LOADB                            R6 1
       43 RETURN                           R6 1

PROTO_14:
        0 GETTABLEKS                       R3 R1 K0 ["PluginController"]
        2 GETTABLEKS                       R5 R1 K1 ["ItemsController"]
        4 NAMECALL                         R5 R5 K2 ["getSingleItemSelected"]
        6 CALL                             R5 1 -1
        7 NAMECALL                         R3 R3 K3 ["importAssetVersion"]
        9 CALL                             R3 -1 0
       10 RETURN                           R0 0

PROTO_15:
        0 GETTABLEKS                       R3 R1 K0 ["ItemsController"]
        2 NAMECALL                         R3 R3 K1 ["getSingleItemSelected"]
        4 CALL                             R3 1 1
        5 GETUPVAL                         R4 0
        6 CALL                             R4 0 1
        7 JUMPIFNOT                        R4 ; [+22]
        8 LOADB                            R4 0
        9 GETUPVAL                         R5 1
       10 GETTABLEKS                       R5 R5 K2 ["MenuContext"]
       12 GETTABLEKS                       R5 R5 K3 ["Asset"]
       14 JUMPIFNOTEQ                      R0 R5 ; [+15]
       16 LOADB                            R4 0
       17 JUMPIFEQKNIL                     R3 ; [+12]
       19 GETTABLEKS                       R5 R3 K4 ["AssetType"]
       21 GETUPVAL                         R6 1
       22 GETTABLEKS                       R6 R6 K4 ["AssetType"]
       24 GETTABLEKS                       R6 R6 K5 ["Mesh"]
       26 JUMPIFEQ                         R5 R6 ; [+2]
       28 LOADB                            R4 0 +1
       29 LOADB                            R4 1
       30 GETUPVAL                         R5 2
       31 CALL                             R5 0 1
       32 JUMPIFNOT                        R5 ; [+22]
       33 LOADB                            R5 0
       34 GETUPVAL                         R6 1
       35 GETTABLEKS                       R6 R6 K2 ["MenuContext"]
       37 GETTABLEKS                       R6 R6 K3 ["Asset"]
       39 JUMPIFNOTEQ                      R0 R6 ; [+15]
       41 LOADB                            R5 0
       42 JUMPIFEQKNIL                     R3 ; [+12]
       44 GETTABLEKS                       R6 R3 K4 ["AssetType"]
       46 GETUPVAL                         R7 1
       47 GETTABLEKS                       R7 R7 K4 ["AssetType"]
       49 GETTABLEKS                       R7 R7 K6 ["Image"]
       51 JUMPIFEQ                         R6 R7 ; [+2]
       53 LOADB                            R5 0 +1
       54 LOADB                            R5 1
       55 GETUPVAL                         R6 3
       56 CALL                             R6 0 1
       57 JUMPIFNOT                        R6 ; [+22]
       58 LOADB                            R6 0
       59 GETUPVAL                         R7 1
       60 GETTABLEKS                       R7 R7 K2 ["MenuContext"]
       62 GETTABLEKS                       R7 R7 K3 ["Asset"]
       64 JUMPIFNOTEQ                      R0 R7 ; [+15]
       66 LOADB                            R6 0
       67 JUMPIFEQKNIL                     R3 ; [+12]
       69 GETTABLEKS                       R7 R3 K4 ["AssetType"]
       71 GETUPVAL                         R8 1
       72 GETTABLEKS                       R8 R8 K4 ["AssetType"]
       74 GETTABLEKS                       R8 R8 K7 ["Animation"]
       76 JUMPIFEQ                         R7 R8 ; [+2]
       78 LOADB                            R6 0 +1
       79 LOADB                            R6 1
       80 GETUPVAL                         R7 4
       81 CALL                             R7 0 1
       82 JUMPIFNOT                        R7 ; [+22]
       83 LOADB                            R7 0
       84 GETUPVAL                         R8 1
       85 GETTABLEKS                       R8 R8 K2 ["MenuContext"]
       87 GETTABLEKS                       R8 R8 K3 ["Asset"]
       89 JUMPIFNOTEQ                      R0 R8 ; [+15]
       91 LOADB                            R7 0
       92 JUMPIFEQKNIL                     R3 ; [+12]
       94 GETTABLEKS                       R8 R3 K4 ["AssetType"]
       96 GETUPVAL                         R9 1
       97 GETTABLEKS                       R9 R9 K4 ["AssetType"]
       99 GETTABLEKS                       R9 R9 K8 ["TextDocument"]
      101 JUMPIFEQ                         R8 R9 ; [+2]
      103 LOADB                            R7 0 +1
      104 LOADB                            R7 1
      105 MOVE                             R8 R4
      106 JUMPIF                           R8 ; [+5]
      107 MOVE                             R8 R5
      108 JUMPIF                           R8 ; [+3]
      109 MOVE                             R8 R6
      110 JUMPIF                           R8 ; [+1]
      111 MOVE                             R8 R7
      112 RETURN                           R8 1

PROTO_16:
        0 GETTABLEKS                       R3 R1 K0 ["ItemsController"]
        2 NEWTABLE                         R4 0 0
        4 NAMECALL                         R5 R3 K1 ["getSelection"]
        6 CALL                             R5 1 3
        7 FORGPREP                         R5
        8 MOVE                             R12 R8
        9 NAMECALL                         R10 R3 K2 ["getItemInfo"]
       11 CALL                             R10 2 1
       12 JUMPIFEQKNIL                     R10 ; [+17]
       14 GETTABLEKS                       R11 R10 K3 ["AssetType"]
       16 GETUPVAL                         R12 0
       17 GETTABLEKS                       R12 R12 K3 ["AssetType"]
       19 GETTABLEKS                       R12 R12 K4 ["Image"]
       21 JUMPIFNOTEQ                      R11 R12 ; [+8]
       23 FASTCALL2                        TABLE_INSERT R4 R10 ; [+5]
       25 MOVE                             R12 R4
       26 MOVE                             R13 R10
       27 GETIMPORT                        R11 K7 [table.insert]
       29 CALL                             R11 2 0
       30 FORGLOOP                         R5 2 ; [-23]
       32 LENGTH                           R5 R4
       33 JUMPIFNOTEQKN                    R5 K8 [0] ; [+2]
       35 RETURN                           R0 0
       36 GETTABLEKS                       R5 R1 K9 ["PluginController"]
       38 MOVE                             R7 R4
       39 NAMECALL                         R5 R5 K10 ["launchAnimatedImageImporter"]
       41 CALL                             R5 2 0
       42 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R4 1
        2 GETTABLEKS                       R4 R4 K0 ["Uid"]
        4 MOVE                             R5 R1
        5 GETUPVAL                         R6 2
        6 GETTABLEKS                       R6 R6 K1 ["AssetInfoField"]
        8 GETTABLEKS                       R6 R6 K2 ["AssetType"]
       10 NAMECALL                         R2 R2 K3 ["getItemField"]
       12 CALL                             R2 4 1
       13 GETUPVAL                         R4 2
       14 GETTABLEKS                       R4 R4 K2 ["AssetType"]
       16 GETTABLEKS                       R4 R4 K4 ["Image"]
       18 JUMPIFEQ                         R2 R4 ; [+2]
       20 LOADB                            R3 0 +1
       21 LOADB                            R3 1
       22 RETURN                           R3 1

PROTO_18:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 JUMPIFNOT                        R3 ; [+3]
        3 GETUPVAL                         R3 1
        4 CALL                             R3 0 1
        5 JUMPIF                           R3 ; [+2]
        6 LOADB                            R3 0
        7 RETURN                           R3 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K0 ["MenuContext"]
       11 GETTABLEKS                       R3 R3 K1 ["Asset"]
       13 JUMPIFEQ                         R0 R3 ; [+3]
       15 LOADB                            R3 0
       16 RETURN                           R3 1
       17 GETTABLEKS                       R3 R1 K2 ["ItemsController"]
       19 NAMECALL                         R3 R3 K3 ["getSelection"]
       21 CALL                             R3 1 1
       22 GETIMPORT                        R4 K5 [next]
       24 MOVE                             R5 R3
       25 CALL                             R4 1 1
       26 JUMPIFNOTEQKNIL                  R4 ; [+3]
       28 LOADB                            R4 0
       29 RETURN                           R4 1
       30 GETTABLEKS                       R4 R1 K2 ["ItemsController"]
       32 NAMECALL                         R4 R4 K6 ["getItemsCache"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R5 R1 K2 ["ItemsController"]
       37 NAMECALL                         R5 R5 K7 ["getCurrentShownScope"]
       39 CALL                             R5 1 1
       40 GETUPVAL                         R6 3
       41 GETTABLEKS                       R6 R6 K8 ["all"]
       43 MOVE                             R7 R3
       44 NEWCLOSURE                       R8 P0
       45 CAPTURE                          VAL R4
       46 CAPTURE                          VAL R5
       47 CAPTURE                          UPVAL U2
       48 CALL                             R6 2 -1
       49 RETURN                           R6 -1

PROTO_19:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 JUMPIFNOT                        R3 ; [+20]
        3 GETTABLEKS                       R3 R1 K0 ["ItemsController"]
        5 NAMECALL                         R3 R3 K1 ["getSelectionIdsAndVersions"]
        7 CALL                             R3 1 1
        8 GETTABLEKS                       R4 R1 K2 ["PluginController"]
       10 NAMECALL                         R4 R4 K3 ["getPlugin"]
       12 CALL                             R4 1 1
       13 LOADK                            R6 K4 ["OnSelectItems"]
       14 GETUPVAL                         R7 1
       15 MOVE                             R9 R3
       16 NAMECALL                         R7 R7 K5 ["JSONEncode"]
       18 CALL                             R7 2 -1
       19 NAMECALL                         R4 R4 K6 ["Invoke"]
       21 CALL                             R4 -1 0
       22 RETURN                           R0 0
       23 GETTABLEKS                       R3 R1 K0 ["ItemsController"]
       25 NAMECALL                         R3 R3 K7 ["DEPRECATED_getSelectionIdsHelper"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R1 K2 ["PluginController"]
       30 NAMECALL                         R4 R4 K3 ["getPlugin"]
       32 CALL                             R4 1 1
       33 LOADK                            R6 K4 ["OnSelectItems"]
       34 GETUPVAL                         R7 1
       35 MOVE                             R9 R3
       36 NAMECALL                         R7 R7 K5 ["JSONEncode"]
       38 CALL                             R7 2 -1
       39 NAMECALL                         R4 R4 K6 ["Invoke"]
       41 CALL                             R4 -1 0
       42 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["MenuContext"]
        3 GETTABLEKS                       R3 R3 K1 ["Asset"]
        5 JUMPIFEQ                         R0 R3 ; [+3]
        7 LOADB                            R3 0
        8 RETURN                           R3 1
        9 GETTABLEKS                       R3 R1 K2 ["ItemsController"]
       11 NAMECALL                         R3 R3 K3 ["selectionHasInsertableAssets"]
       13 CALL                             R3 1 -1
       14 RETURN                           R3 -1

PROTO_21:
        0 GETTABLEKS                       R3 R1 K0 ["ItemsController"]
        2 NAMECALL                         R3 R3 K1 ["getSingleItemSelected"]
        4 CALL                             R3 1 1
        5 JUMPIFEQKNIL                     R3 ; [+8]
        7 GETTABLEKS                       R4 R1 K0 ["ItemsController"]
        9 GETTABLEKS                       R6 R3 K2 ["Path"]
       11 NAMECALL                         R4 R4 K3 ["showItemInFolder"]
       13 CALL                             R4 2 0
       14 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 JUMPIF                           R3 ; [+2]
        3 LOADB                            R3 0
        4 RETURN                           R3 1
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K0 ["MenuContext"]
        8 GETTABLEKS                       R3 R3 K1 ["Asset"]
       10 JUMPIFEQ                         R0 R3 ; [+3]
       12 LOADB                            R3 0
       13 RETURN                           R3 1
       14 GETTABLEKS                       R3 R1 K2 ["SearchController"]
       16 NAMECALL                         R3 R3 K3 ["getIsSearchInitiated"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R5 R1 K4 ["ItemsController"]
       21 NAMECALL                         R5 R5 K5 ["getCurrentShownScope"]
       23 CALL                             R5 1 1
       24 GETTABLEKS                       R5 R5 K6 ["Type"]
       26 GETUPVAL                         R6 1
       27 GETTABLEKS                       R6 R6 K7 ["ScopeType"]
       29 GETTABLEKS                       R6 R6 K8 ["RecentUploads"]
       31 JUMPIFEQ                         R5 R6 ; [+2]
       33 LOADB                            R4 0 +1
       34 LOADB                            R4 1
       35 JUMPIF                           R3 ; [+3]
       36 JUMPIF                           R4 ; [+2]
       37 LOADB                            R5 0
       38 RETURN                           R5 1
       39 GETTABLEKS                       R5 R1 K4 ["ItemsController"]
       41 NAMECALL                         R5 R5 K9 ["getSingleItemSelected"]
       43 CALL                             R5 1 1
       44 LOADB                            R6 0
       45 JUMPIFEQKNIL                     R5 ; [+22]
       47 LOADB                            R6 0
       48 GETTABLEKS                       R7 R5 K10 ["AssetType"]
       50 GETUPVAL                         R8 1
       51 GETTABLEKS                       R8 R8 K10 ["AssetType"]
       53 GETTABLEKS                       R8 R8 K11 ["Place"]
       55 JUMPIFEQ                         R7 R8 ; [+12]
       57 GETTABLEKS                       R7 R5 K10 ["AssetType"]
       59 GETUPVAL                         R8 1
       60 GETTABLEKS                       R8 R8 K10 ["AssetType"]
       62 GETTABLEKS                       R8 R8 K12 ["Folder"]
       64 JUMPIFNOTEQ                      R7 R8 ; [+2]
       66 LOADB                            R6 0 +1
       67 LOADB                            R6 1
       68 RETURN                           R6 1

PROTO_23:
        0 GETTABLEKS                       R3 R1 K0 ["ItemsController"]
        2 NAMECALL                         R3 R3 K1 ["clearRecent"]
        4 CALL                             R3 1 0
        5 RETURN                           R0 0

PROTO_24:
        0 GETTABLEKS                       R3 R1 K0 ["ItemsController"]
        2 NAMECALL                         R3 R3 K1 ["getCurrentShownScope"]
        4 CALL                             R3 1 1
        5 LOADB                            R4 0
        6 GETUPVAL                         R5 0
        7 GETTABLEKS                       R5 R5 K2 ["MenuContext"]
        9 GETTABLEKS                       R5 R5 K3 ["Asset"]
       11 JUMPIFNOTEQ                      R0 R5 ; [+12]
       13 GETTABLEKS                       R5 R3 K4 ["Type"]
       15 GETUPVAL                         R6 0
       16 GETTABLEKS                       R6 R6 K5 ["ScopeType"]
       18 GETTABLEKS                       R6 R6 K6 ["RecentUploads"]
       20 JUMPIFEQ                         R5 R6 ; [+2]
       22 LOADB                            R4 0 +1
       23 LOADB                            R4 1
       24 RETURN                           R4 1

PROTO_25:
        0 GETTABLEKS                       R3 R1 K0 ["ItemsController"]
        2 NAMECALL                         R3 R3 K1 ["getSingleItemSelected"]
        4 CALL                             R3 1 1
        5 JUMPIFEQKNIL                     R3 ; [+9]
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R4 R4 K2 ["Utils"]
       10 GETTABLEKS                       R4 R4 K3 ["reportInBrowser"]
       12 GETTABLEKS                       R5 R3 K4 ["AssetId"]
       14 CALL                             R4 1 0
       15 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 JUMPIFNOT                        R3 ; [+7]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K0 ["MenuContext"]
        6 GETTABLEKS                       R3 R3 K1 ["Asset"]
        8 JUMPIFEQ                         R0 R3 ; [+3]
       10 LOADB                            R3 0
       11 RETURN                           R3 1
       12 GETTABLEKS                       R3 R1 K2 ["ItemsController"]
       14 NAMECALL                         R3 R3 K3 ["getSingleItemSelected"]
       16 CALL                             R3 1 1
       17 LOADB                            R4 0
       18 JUMPIFEQKNIL                     R3 ; [+17]
       20 GETTABLEKS                       R5 R1 K2 ["ItemsController"]
       22 MOVE                             R7 R3
       23 NAMECALL                         R5 R5 K4 ["isOwnedItem"]
       25 CALL                             R5 2 1
       26 NOT                              R4 R5
       27 JUMPIFNOT                        R4 ; [+8]
       28 GETUPVAL                         R6 2
       29 GETTABLEKS                       R7 R3 K5 ["AssetType"]
       31 GETTABLE                         R5 R6 R7
       32 JUMPIFEQKB                       R5 TRUE ; [+2]
       34 LOADB                            R4 0 +1
       35 LOADB                            R4 1
       36 RETURN                           R4 1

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
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["Dash"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K13 ["Src"]
       31 GETTABLEKS                       R5 R5 K14 ["Types"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R1 K13 ["Src"]
       38 GETTABLEKS                       R6 R6 K15 ["Flags"]
       40 GETTABLEKS                       R6 R6 K16 ["getFFlagAmrAssetDetailView"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K9 [require]
       45 GETIMPORT                        R7 K5 [script]
       47 GETTABLEKS                       R7 R7 K17 ["FolderOptions"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K9 [require]
       52 GETIMPORT                        R8 K5 [script]
       54 GETTABLEKS                       R8 R8 K18 ["GeneralOptions"]
       56 CALL                             R7 1 1
       57 GETIMPORT                        R8 K9 [require]
       59 GETIMPORT                        R9 K5 [script]
       61 GETTABLEKS                       R9 R9 K19 ["InsertOptions"]
       63 CALL                             R8 1 1
       64 GETIMPORT                        R9 K9 [require]
       66 GETIMPORT                        R10 K5 [script]
       68 GETTABLEKS                       R10 R10 K20 ["PlaceManagementOptions"]
       70 CALL                             R9 1 1
       71 GETIMPORT                        R10 K9 [require]
       73 GETIMPORT                        R11 K5 [script]
       75 GETTABLEKS                       R11 R11 K21 ["PluginManagementOptions"]
       77 CALL                             R10 1 1
       78 GETIMPORT                        R11 K9 [require]
       80 GETIMPORT                        R12 K5 [script]
       82 GETTABLEKS                       R12 R12 K22 ["SidebarOptions"]
       84 CALL                             R11 1 1
       85 GETIMPORT                        R12 K9 [require]
       87 GETIMPORT                        R13 K5 [script]
       89 GETTABLEKS                       R13 R13 K23 ["ShareOptions"]
       91 CALL                             R12 1 1
       92 GETIMPORT                        R13 K9 [require]
       94 GETIMPORT                        R14 K5 [script]
       96 GETTABLEKS                       R14 R14 K24 ["getListColumnOptions"]
       98 CALL                             R13 1 1
       99 GETIMPORT                        R14 K9 [require]
      101 GETTABLEKS                       R15 R1 K13 ["Src"]
      103 GETTABLEKS                       R15 R15 K25 ["Resources"]
      105 GETTABLEKS                       R15 R15 K26 ["StyleConstants"]
      107 CALL                             R14 1 1
      108 GETIMPORT                        R15 K9 [require]
      110 GETTABLEKS                       R16 R1 K13 ["Src"]
      112 GETTABLEKS                       R16 R16 K27 ["Util"]
      114 GETTABLEKS                       R16 R16 K28 ["addToProjectAssetTypes"]
      116 CALL                             R15 1 1
      117 GETIMPORT                        R16 K9 [require]
      119 GETTABLEKS                       R17 R1 K13 ["Src"]
      121 GETTABLEKS                       R17 R17 K27 ["Util"]
      123 GETTABLEKS                       R17 R17 K29 ["encodeDragData"]
      125 CALL                             R16 1 1
      126 GETIMPORT                        R17 K9 [require]
      128 GETTABLEKS                       R18 R1 K13 ["Src"]
      130 GETTABLEKS                       R18 R18 K27 ["Util"]
      132 GETTABLEKS                       R18 R18 K30 ["isInsertable"]
      134 CALL                             R17 1 1
      135 GETIMPORT                        R18 K9 [require]
      137 GETTABLEKS                       R19 R1 K13 ["Src"]
      139 GETTABLEKS                       R19 R19 K27 ["Util"]
      141 GETTABLEKS                       R19 R19 K31 ["openAssetConfig"]
      143 CALL                             R18 1 1
      144 GETIMPORT                        R19 K9 [require]
      146 GETTABLEKS                       R20 R1 K13 ["Src"]
      148 GETTABLEKS                       R20 R20 K15 ["Flags"]
      150 GETTABLEKS                       R20 R20 K32 ["getEFCinMeshVersioning"]
      152 CALL                             R19 1 1
      153 GETIMPORT                        R20 K9 [require]
      155 GETTABLEKS                       R21 R1 K13 ["Src"]
      157 GETTABLEKS                       R21 R21 K15 ["Flags"]
      159 GETTABLEKS                       R21 R21 K33 ["getEFImportAnimationVersions"]
      161 CALL                             R20 1 1
      162 GETIMPORT                        R21 K9 [require]
      164 GETTABLEKS                       R22 R1 K13 ["Src"]
      166 GETTABLEKS                       R22 R22 K15 ["Flags"]
      168 GETTABLEKS                       R22 R22 K34 ["getFFlagAmrImageVersioning"]
      170 CALL                             R21 1 1
      171 GETIMPORT                        R22 K9 [require]
      173 GETTABLEKS                       R23 R1 K13 ["Src"]
      175 GETTABLEKS                       R23 R23 K15 ["Flags"]
      177 GETTABLEKS                       R23 R23 K35 ["getFFlagAmrTextDocumentVersioning"]
      179 CALL                             R22 1 1
      180 GETIMPORT                        R23 K9 [require]
      182 GETTABLEKS                       R24 R1 K13 ["Src"]
      184 GETTABLEKS                       R24 R24 K15 ["Flags"]
      186 GETTABLEKS                       R24 R24 K36 ["getFFlagAmrAddToExperience"]
      188 CALL                             R23 1 1
      189 GETIMPORT                        R24 K9 [require]
      191 GETTABLEKS                       R25 R1 K13 ["Src"]
      193 GETTABLEKS                       R25 R25 K15 ["Flags"]
      195 GETTABLEKS                       R25 R25 K37 ["getFFlagAmrEnableAnimatedImage"]
      197 CALL                             R24 1 1
      198 GETIMPORT                        R25 K9 [require]
      200 GETTABLEKS                       R26 R1 K13 ["Src"]
      202 GETTABLEKS                       R26 R26 K15 ["Flags"]
      204 GETTABLEKS                       R26 R26 K38 ["getFFlagAnimatedImageImporter"]
      206 CALL                             R25 1 1
      207 GETIMPORT                        R26 K9 [require]
      209 GETTABLEKS                       R27 R1 K13 ["Src"]
      211 GETTABLEKS                       R27 R27 K15 ["Flags"]
      213 GETTABLEKS                       R27 R27 K39 ["getFFlagAmrDragPayloadAssets"]
      215 CALL                             R26 1 1
      216 GETIMPORT                        R27 K9 [require]
      218 GETTABLEKS                       R28 R1 K13 ["Src"]
      220 GETTABLEKS                       R28 R28 K15 ["Flags"]
      222 GETTABLEKS                       R28 R28 K40 ["getFFlagAmrPublishDraftAssetsOnInsert"]
      224 CALL                             R27 1 1
      225 GETIMPORT                        R28 K9 [require]
      227 GETTABLEKS                       R29 R1 K13 ["Src"]
      229 GETTABLEKS                       R29 R29 K15 ["Flags"]
      231 GETTABLEKS                       R29 R29 K41 ["getFFlagAmrPublishInsertUsesInventoryDraftState"]
      233 CALL                             R28 1 1
      234 GETIMPORT                        R29 K9 [require]
      236 GETTABLEKS                       R30 R1 K13 ["Src"]
      238 GETTABLEKS                       R30 R30 K15 ["Flags"]
      240 GETTABLEKS                       R30 R30 K42 ["getFFlagAmrShowInFolder"]
      242 CALL                             R29 1 1
      243 GETIMPORT                        R30 K9 [require]
      245 GETTABLEKS                       R31 R1 K13 ["Src"]
      247 GETTABLEKS                       R31 R31 K15 ["Flags"]
      249 GETTABLEKS                       R31 R31 K43 ["getFFlagAmrEnablePublishOption"]
      251 CALL                             R30 1 1
      252 GETIMPORT                        R31 K9 [require]
      254 GETTABLEKS                       R32 R1 K13 ["Src"]
      256 GETTABLEKS                       R32 R32 K15 ["Flags"]
      258 GETTABLEKS                       R32 R32 K44 ["getFFlagAmrCopyVersionedUri"]
      260 CALL                             R31 1 1
      261 GETIMPORT                        R32 K9 [require]
      263 GETTABLEKS                       R33 R1 K13 ["Src"]
      265 GETTABLEKS                       R33 R33 K15 ["Flags"]
      267 GETTABLEKS                       R33 R33 K45 ["getFIntAmrPublishItemsMax"]
      269 CALL                             R32 1 1
      270 GETIMPORT                        R33 K9 [require]
      272 GETTABLEKS                       R34 R1 K13 ["Src"]
      274 GETTABLEKS                       R34 R34 K15 ["Flags"]
      276 GETTABLEKS                       R34 R34 K46 ["getFFlagProjectorEnabled"]
      278 CALL                             R33 1 1
      279 DUPCLOSURE                       R34 K47 [PROTO_0]
      280 CAPTURE                          VAL R3
      281 DUPTABLE                         R35 K55 [{["TextKey"] = "ContextMenu", ["TextSubKey"] = "AddToExperience", ["GetSubkeyArgs"], ["OnItemClicked"], ["ShouldRender"]}]
      282 DUPCLOSURE                       R36 K56 [PROTO_1]
      283 SETTABLEKS                       R36 R35 K52 ["GetSubkeyArgs"]
      285 DUPCLOSURE                       R36 K57 [PROTO_2]
      286 CAPTURE                          VAL R3
      287 CAPTURE                          VAL R4
      288 CAPTURE                          VAL R27
      289 CAPTURE                          VAL R28
      290 CAPTURE                          VAL R17
      291 SETTABLEKS                       R36 R35 K53 ["OnItemClicked"]
      293 DUPCLOSURE                       R36 K58 [PROTO_3]
      294 CAPTURE                          VAL R23
      295 CAPTURE                          VAL R4
      296 SETTABLEKS                       R36 R35 K54 ["ShouldRender"]
      298 DUPCLOSURE                       R36 K59 [PROTO_4]
      299 CAPTURE                          VAL R4
      300 CAPTURE                          VAL R15
      301 CAPTURE                          VAL R17
      302 DUPTABLE                         R37 K61 [{["TextKey"] = "ContextMenu", ["TextSubKey"] = "AddToProject", ["OnItemClicked"], ["ShouldRender"]}]
      303 DUPCLOSURE                       R38 K62 [PROTO_5]
      304 CAPTURE                          VAL R16
      305 SETTABLEKS                       R38 R37 K53 ["OnItemClicked"]
      307 DUPCLOSURE                       R38 K63 [PROTO_6]
      308 CAPTURE                          VAL R26
      309 CAPTURE                          VAL R33
      310 CAPTURE                          VAL R4
      311 CAPTURE                          VAL R36
      312 SETTABLEKS                       R38 R37 K54 ["ShouldRender"]
      314 DUPCLOSURE                       R38 K64 [PROTO_7]
      315 DUPTABLE                         R39 K67 [{["TextKey"] = "ContextMenu", ["TextSubKey"] = "Edit", ["OnItemClicked"], ["ShouldRender"], ["ShouldDisable"]}]
      316 DUPCLOSURE                       R40 K68 [PROTO_8]
      317 CAPTURE                          VAL R18
      318 SETTABLEKS                       R40 R39 K53 ["OnItemClicked"]
      320 DUPCLOSURE                       R40 K69 [PROTO_9]
      321 CAPTURE                          VAL R4
      322 SETTABLEKS                       R40 R39 K54 ["ShouldRender"]
      324 DUPCLOSURE                       R40 K70 [PROTO_10]
      325 SETTABLEKS                       R40 R39 K66 ["ShouldDisable"]
      327 DUPTABLE                         R40 K72 [{["TextKey"] = "ContextMenu", ["TextSubKey"] = "Publish", ["OnItemClicked"], ["ShouldRender"]}]
      328 DUPCLOSURE                       R41 K73 [PROTO_12]
      329 CAPTURE                          VAL R3
      330 CAPTURE                          VAL R4
      331 CAPTURE                          VAL R14
      332 SETTABLEKS                       R41 R40 K53 ["OnItemClicked"]
      334 DUPCLOSURE                       R41 K74 [PROTO_13]
      335 CAPTURE                          VAL R30
      336 CAPTURE                          VAL R4
      337 CAPTURE                          VAL R32
      338 SETTABLEKS                       R41 R40 K54 ["ShouldRender"]
      340 DUPTABLE                         R41 K76 [{["TextKey"] = "ContextMenu", ["TextSubKey"] = "ImportAssetVersion", ["OnItemClicked"], ["ShouldRender"]}]
      341 DUPCLOSURE                       R42 K77 [PROTO_14]
      342 SETTABLEKS                       R42 R41 K53 ["OnItemClicked"]
      344 DUPCLOSURE                       R42 K78 [PROTO_15]
      345 CAPTURE                          VAL R19
      346 CAPTURE                          VAL R4
      347 CAPTURE                          VAL R21
      348 CAPTURE                          VAL R20
      349 CAPTURE                          VAL R22
      350 SETTABLEKS                       R42 R41 K54 ["ShouldRender"]
      352 DUPTABLE                         R42 K80 [{["TextKey"] = "ContextMenu", ["TextSubKey"] = "Create2DAnimation", ["OnItemClicked"], ["ShouldRender"]}]
      353 DUPCLOSURE                       R43 K81 [PROTO_16]
      354 CAPTURE                          VAL R4
      355 SETTABLEKS                       R43 R42 K53 ["OnItemClicked"]
      357 DUPCLOSURE                       R43 K82 [PROTO_18]
      358 CAPTURE                          VAL R24
      359 CAPTURE                          VAL R25
      360 CAPTURE                          VAL R4
      361 CAPTURE                          VAL R3
      362 SETTABLEKS                       R43 R42 K54 ["ShouldRender"]
      364 DUPTABLE                         R43 K84 [{["TextKey"] = "ContextMenu", ["TextSubKey"] = "FindInExplorer", ["OnItemClicked"], ["ShouldRender"]}]
      365 DUPCLOSURE                       R44 K85 [PROTO_19]
      366 CAPTURE                          VAL R31
      367 CAPTURE                          VAL R0
      368 SETTABLEKS                       R44 R43 K53 ["OnItemClicked"]
      370 DUPCLOSURE                       R44 K86 [PROTO_20]
      371 CAPTURE                          VAL R4
      372 SETTABLEKS                       R44 R43 K54 ["ShouldRender"]
      374 DUPTABLE                         R44 K88 [{["TextKey"] = "ContextMenu", ["TextSubKey"] = "ShowInFolder", ["OnItemClicked"], ["ShouldRender"]}]
      375 DUPCLOSURE                       R45 K89 [PROTO_21]
      376 SETTABLEKS                       R45 R44 K53 ["OnItemClicked"]
      378 DUPCLOSURE                       R45 K90 [PROTO_22]
      379 CAPTURE                          VAL R29
      380 CAPTURE                          VAL R4
      381 SETTABLEKS                       R45 R44 K54 ["ShouldRender"]
      383 DUPTABLE                         R45 K92 [{["TextKey"] = "ContextMenu", ["TextSubKey"] = "ClearRecent", ["OnItemClicked"], ["ShouldRender"]}]
      384 DUPCLOSURE                       R46 K93 [PROTO_23]
      385 SETTABLEKS                       R46 R45 K53 ["OnItemClicked"]
      387 DUPCLOSURE                       R46 K94 [PROTO_24]
      388 CAPTURE                          VAL R4
      389 SETTABLEKS                       R46 R45 K54 ["ShouldRender"]
      391 NEWTABLE                         R46 16 0
      393 GETTABLEKS                       R47 R4 K95 ["AssetType"]
      395 GETTABLEKS                       R47 R47 K96 ["Animation"]
      397 LOADB                            R48 1
      398 SETTABLE                         R48 R46 R47
      399 GETTABLEKS                       R47 R4 K95 ["AssetType"]
      401 GETTABLEKS                       R47 R47 K97 ["Audio"]
      403 LOADB                            R48 1
      404 SETTABLE                         R48 R46 R47
      405 GETTABLEKS                       R47 R4 K95 ["AssetType"]
      407 GETTABLEKS                       R47 R47 K98 ["Decal"]
      409 LOADB                            R48 1
      410 SETTABLE                         R48 R46 R47
      411 GETTABLEKS                       R47 R4 K95 ["AssetType"]
      413 GETTABLEKS                       R47 R47 K99 ["FontFamily"]
      415 LOADB                            R48 1
      416 SETTABLE                         R48 R46 R47
      417 GETTABLEKS                       R47 R4 K95 ["AssetType"]
      419 GETTABLEKS                       R47 R47 K100 ["Image"]
      421 LOADB                            R48 1
      422 SETTABLE                         R48 R46 R47
      423 GETTABLEKS                       R47 R4 K95 ["AssetType"]
      425 GETTABLEKS                       R47 R47 K101 ["Mesh"]
      427 LOADB                            R48 1
      428 SETTABLE                         R48 R46 R47
      429 GETTABLEKS                       R47 R4 K95 ["AssetType"]
      431 GETTABLEKS                       R47 R47 K102 ["MeshPart"]
      433 LOADB                            R48 1
      434 SETTABLE                         R48 R46 R47
      435 GETTABLEKS                       R47 R4 K95 ["AssetType"]
      437 GETTABLEKS                       R47 R47 K103 ["Model"]
      439 LOADB                            R48 1
      440 SETTABLE                         R48 R46 R47
      441 GETTABLEKS                       R47 R4 K95 ["AssetType"]
      443 GETTABLEKS                       R47 R47 K104 ["Video"]
      445 LOADB                            R48 1
      446 SETTABLE                         R48 R46 R47
      447 DUPTABLE                         R47 K106 [{["TextKey"] = "ContextMenu", ["TextSubKey"] = "PluginReport", ["OnItemClicked"], ["ShouldRender"]}]
      448 DUPCLOSURE                       R48 K107 [PROTO_25]
      449 CAPTURE                          VAL R2
      450 SETTABLEKS                       R48 R47 K53 ["OnItemClicked"]
      452 DUPCLOSURE                       R48 K108 [PROTO_26]
      453 CAPTURE                          VAL R5
      454 CAPTURE                          VAL R4
      455 CAPTURE                          VAL R46
      456 SETTABLEKS                       R48 R47 K54 ["ShouldRender"]
      458 NEWTABLE                         R48 0 5
      460 MOVE                             R49 R6
      461 GETTABLEKS                       R50 R3 K109 ["append"]
      463 MOVE                             R51 R9
      464 MOVE                             R52 R10
      465 MOVE                             R53 R11
      466 NEWTABLE                         R54 0 1
      468 MOVE                             R55 R35
      469 SETLIST                          R54 R55 1 [1]
      471 NEWTABLE                         R55 0 1
      473 MOVE                             R56 R37
      474 SETLIST                          R55 R56 1 [1]
      476 MOVE                             R56 R8
      477 NEWTABLE                         R57 0 1
      479 MOVE                             R58 R39
      480 SETLIST                          R57 R58 1 [1]
      482 NEWTABLE                         R58 0 1
      484 MOVE                             R59 R40
      485 SETLIST                          R58 R59 1 [1]
      487 MOVE                             R59 R12
      488 NEWTABLE                         R60 0 1
      490 MOVE                             R61 R43
      491 SETLIST                          R60 R61 1 [1]
      493 NEWTABLE                         R61 0 1
      495 MOVE                             R62 R44
      496 SETLIST                          R61 R62 1 [1]
      498 NEWTABLE                         R62 0 1
      500 MOVE                             R63 R41
      501 SETLIST                          R62 R63 1 [1]
      503 NEWTABLE                         R63 0 1
      505 MOVE                             R64 R42
      506 SETLIST                          R63 R64 1 [1]
      508 NEWTABLE                         R64 0 1
      510 MOVE                             R65 R47
      511 SETLIST                          R64 R65 1 [1]
      513 CALL                             R50 14 1
      514 MOVE                             R51 R7
      515 NEWTABLE                         R52 0 1
      517 MOVE                             R53 R45
      518 SETLIST                          R52 R53 1 [1]
      520 MOVE                             R53 R13
      521 CALL                             R53 0 -1
      522 SETLIST                          R48 R49 -1 [1]
      524 RETURN                           R48 1
