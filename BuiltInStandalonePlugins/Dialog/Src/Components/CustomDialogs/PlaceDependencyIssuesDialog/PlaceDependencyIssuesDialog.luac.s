PROTO_0:
        0 GETIMPORT                        R1 K2 [string.gsub]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 ["[\t\r\n]"]
        4 LOADK                            R4 K4 [" "]
        5 CALL                             R1 3 1
        6 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOT                        R3 ; [+1]
        2 JUMPIF                           R1 ; [+1]
        3 RETURN                           R2 1
        4 LOADK                            R3 K0 ["Studio.AssetTypes.AssetType.%*"]
        5 MOVE                             R5 R1
        6 NAMECALL                         R3 R3 K1 ["format"]
        8 CALL                             R3 2 1
        9 LOADK                            R6 K2 ["Studio"]
       10 LOADK                            R7 K3 ["AssetTypes"]
       11 LOADK                            R8 K4 ["AssetType"]
       12 MOVE                             R9 R1
       13 NAMECALL                         R4 R0 K5 ["getExternalText"]
       15 CALL                             R4 5 1
       16 JUMPIFNOTEQ                      R4 R3 ; [+3]
       18 MOVE                             R5 R2
       19 RETURN                           R5 1
       20 MOVE                             R5 R4
       21 RETURN                           R5 1

PROTO_2:
        0 JUMPIFNOT                        R1 ; [+3]
        1 GETUPVAL                         R4 0
        2 GETTABLE                         R3 R4 R1
        3 JUMP                             ; [+1]
        4 LOADNIL                          R3
        5 JUMPIFNOT                        R3 ; [+6]
        6 LOADK                            R6 K0 ["Dependencies"]
        7 MOVE                             R7 R3
        8 NAMECALL                         R4 R0 K1 ["getText"]
       10 CALL                             R4 3 1
       11 RETURN                           R4 1
       12 MOVE                             R4 R2
       13 RETURN                           R4 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETTABLEKS                       R2 R0 K0 ["asset"]
        4 LOADK                            R3 K1 ["rbxthumb://type=CreatorContextAsset&id=%*&w=150&h=150"]
        5 GETTABLEKS                       R5 R2 K2 ["assetId"]
        7 NAMECALL                         R3 R3 K3 ["format"]
        9 CALL                             R3 2 1
       10 GETTABLEKS                       R5 R2 K4 ["thumbnailState"]
       12 JUMPIFEQKS                       R5 K5 ["Completed"] ; [+2]
       14 LOADB                            R4 0 +1
       15 LOADB                            R4 1
       16 JUMPIFNOT                        R4 ; [+2]
       17 LOADNIL                          R5
       18 JUMP                             ; [+11]
       19 GETTABLEKS                       R5 R0 K6 ["studioService"]
       21 GETUPVAL                         R9 1
       22 GETTABLEKS                       R11 R2 K9 ["assetTypeName"]
       24 ORK                              R10 R11 K8 [""]
       25 GETTABLE                         R8 R9 R10
       26 ORK                              R7 R8 K7 ["Model"]
       27 NAMECALL                         R5 R5 K10 ["GetClassIcon"]
       29 CALL                             R5 2 1
       30 GETUPVAL                         R6 2
       31 GETUPVAL                         R7 3
       32 GETTABLEKS                       R7 R7 K11 ["View"]
       34 DUPTABLE                         R8 K15 [{["LayoutOrder"], ["tag"] = "row align-y-center gap-medium size-full-0 auto-y padding-small"}]
       35 GETTABLEKS                       R9 R0 K12 ["LayoutOrder"]
       37 SETTABLEKS                       R9 R8 K12 ["LayoutOrder"]
       39 DUPTABLE                         R9 K21 [{"Thumbnail", "Name", "AssetId", "AssetType", "Issue"}]
       40 GETUPVAL                         R10 2
       41 GETUPVAL                         R11 3
       42 GETTABLEKS                       R11 R11 K22 ["Image"]
       44 DUPTABLE                         R12 K26 [{["LayoutOrder"], ["Image"], ["imageRect"], ["tag"] = "radius-small", ["Size"]}]
       45 MOVE                             R13 R1
       46 CALL                             R13 0 1
       47 SETTABLEKS                       R13 R12 K12 ["LayoutOrder"]
       49 JUMPIFNOT                        R4 ; [+2]
       50 MOVE                             R13 R3
       51 JUMP                             ; [+2]
       52 GETTABLEKS                       R13 R5 K22 ["Image"]
       54 SETTABLEKS                       R13 R12 K22 ["Image"]
       56 JUMPIFNOT                        R4 ; [+2]
       57 LOADNIL                          R13
       58 JUMP                             ; [+9]
       59 DUPTABLE                         R13 K29 [{"offset", "size"}]
       60 GETTABLEKS                       R14 R5 K30 ["ImageRectOffset"]
       62 SETTABLEKS                       R14 R13 K27 ["offset"]
       64 GETTABLEKS                       R14 R5 K31 ["ImageRectSize"]
       66 SETTABLEKS                       R14 R13 K28 ["size"]
       68 SETTABLEKS                       R13 R12 K23 ["imageRect"]
       70 GETIMPORT                        R13 K34 [UDim2.fromOffset]
       72 LOADN                            R14 36
       73 LOADN                            R15 36
       74 CALL                             R13 2 1
       75 SETTABLEKS                       R13 R12 K25 ["Size"]
       77 CALL                             R10 2 1
       78 SETTABLEKS                       R10 R9 K16 ["Thumbnail"]
       80 GETUPVAL                         R10 2
       81 GETUPVAL                         R11 3
       82 GETTABLEKS                       R11 R11 K35 ["Text"]
       84 DUPTABLE                         R12 K37 [{["LayoutOrder"], ["Text"], ["tag"] = "fill auto-y text-body-medium text-align-x-left text-truncate-split"}]
       85 MOVE                             R13 R1
       86 CALL                             R13 0 1
       87 SETTABLEKS                       R13 R12 K12 ["LayoutOrder"]
       89 GETTABLEKS                       R13 R2 K38 ["displayName"]
       91 JUMPIF                           R13 ; [+6]
       92 GETTABLEKS                       R14 R2 K2 ["assetId"]
       94 FASTCALL1                        TOSTRING R14 ; [+2]
       95 GETIMPORT                        R13 K40 [tostring]
       97 CALL                             R13 1 1
       98 SETTABLEKS                       R13 R12 K35 ["Text"]
      100 CALL                             R10 2 1
      101 SETTABLEKS                       R10 R9 K17 ["Name"]
      103 GETUPVAL                         R10 2
      104 GETUPVAL                         R11 3
      105 GETTABLEKS                       R11 R11 K35 ["Text"]
      107 DUPTABLE                         R12 K42 [{["LayoutOrder"], ["Text"], ["tag"] = "auto-y text-body-medium text-align-x-left", ["Size"]}]
      108 MOVE                             R13 R1
      109 CALL                             R13 0 1
      110 SETTABLEKS                       R13 R12 K12 ["LayoutOrder"]
      112 GETTABLEKS                       R14 R2 K2 ["assetId"]
      114 FASTCALL1                        TOSTRING R14 ; [+2]
      115 GETIMPORT                        R13 K40 [tostring]
      117 CALL                             R13 1 1
      118 SETTABLEKS                       R13 R12 K35 ["Text"]
      120 GETIMPORT                        R13 K34 [UDim2.fromOffset]
      122 LOADN                            R14 140
      123 LOADN                            R15 0
      124 CALL                             R13 2 1
      125 SETTABLEKS                       R13 R12 K25 ["Size"]
      127 CALL                             R10 2 1
      128 SETTABLEKS                       R10 R9 K18 ["AssetId"]
      130 GETUPVAL                         R10 2
      131 GETUPVAL                         R11 3
      132 GETTABLEKS                       R11 R11 K35 ["Text"]
      134 DUPTABLE                         R12 K42 [{["LayoutOrder"], ["Text"], ["tag"] = "auto-y text-body-medium text-align-x-left", ["Size"]}]
      135 MOVE                             R13 R1
      136 CALL                             R13 0 1
      137 SETTABLEKS                       R13 R12 K12 ["LayoutOrder"]
      139 GETTABLEKS                       R13 R0 K43 ["localizedAssetType"]
      141 SETTABLEKS                       R13 R12 K35 ["Text"]
      143 GETIMPORT                        R13 K34 [UDim2.fromOffset]
      145 LOADN                            R14 120
      146 LOADN                            R15 0
      147 CALL                             R13 2 1
      148 SETTABLEKS                       R13 R12 K25 ["Size"]
      150 CALL                             R10 2 1
      151 SETTABLEKS                       R10 R9 K19 ["AssetType"]
      153 GETUPVAL                         R10 2
      154 GETUPVAL                         R11 3
      155 GETTABLEKS                       R11 R11 K35 ["Text"]
      157 DUPTABLE                         R12 K42 [{["LayoutOrder"], ["Text"], ["tag"] = "auto-y text-body-medium text-align-x-left", ["Size"]}]
      158 MOVE                             R13 R1
      159 CALL                             R13 0 1
      160 SETTABLEKS                       R13 R12 K12 ["LayoutOrder"]
      162 GETTABLEKS                       R13 R0 K44 ["localizedIssue"]
      164 SETTABLEKS                       R13 R12 K35 ["Text"]
      166 GETIMPORT                        R13 K34 [UDim2.fromOffset]
      168 LOADN                            R14 140
      169 LOADN                            R15 0
      170 CALL                             R13 2 1
      171 SETTABLEKS                       R13 R12 K25 ["Size"]
      173 CALL                             R10 2 1
      174 SETTABLEKS                       R10 R9 K20 ["Issue"]
      176 CALL                             R6 3 -1
      177 RETURN                           R6 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onResolved"]
        3 LOADK                            R1 K1 ["ok"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onResolved"]
        3 LOADK                            R1 K1 ["dismissed"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["Dependencies"]
        2 LOADK                            R3 K1 ["Unknown"]
        3 NAMECALL                         R0 R0 K2 ["getText"]
        5 CALL                             R0 3 1
        6 GETIMPORT                        R1 K5 [table.create]
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K7 ["input"]
       11 GETTABLEKS                       R4 R4 K8 ["assets"]
       13 LENGTH                           R3 R4
       14 ADDK                             R2 R3 K6 [1]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K10 [table.concat]
       18 NEWTABLE                         R3 0 4
       20 GETUPVAL                         R5 0
       21 LOADK                            R7 K0 ["Dependencies"]
       22 LOADK                            R8 K11 ["Name"]
       23 NAMECALL                         R5 R5 K2 ["getText"]
       25 CALL                             R5 3 1
       26 GETIMPORT                        R6 K14 [string.gsub]
       28 MOVE                             R7 R5
       29 LOADK                            R8 K15 ["[\t\r\n]"]
       30 LOADK                            R9 K16 [" "]
       31 CALL                             R6 3 1
       32 MOVE                             R4 R6
       33 GETUPVAL                         R6 0
       34 LOADK                            R8 K0 ["Dependencies"]
       35 LOADK                            R9 K17 ["AssetId"]
       36 NAMECALL                         R6 R6 K2 ["getText"]
       38 CALL                             R6 3 1
       39 GETIMPORT                        R7 K14 [string.gsub]
       41 MOVE                             R8 R6
       42 LOADK                            R9 K15 ["[\t\r\n]"]
       43 LOADK                            R10 K16 [" "]
       44 CALL                             R7 3 1
       45 MOVE                             R5 R7
       46 GETUPVAL                         R7 0
       47 LOADK                            R9 K0 ["Dependencies"]
       48 LOADK                            R10 K18 ["AssetType"]
       49 NAMECALL                         R7 R7 K2 ["getText"]
       51 CALL                             R7 3 1
       52 GETIMPORT                        R8 K14 [string.gsub]
       54 MOVE                             R9 R7
       55 LOADK                            R10 K15 ["[\t\r\n]"]
       56 LOADK                            R11 K16 [" "]
       57 CALL                             R8 3 1
       58 MOVE                             R6 R8
       59 GETUPVAL                         R8 0
       60 LOADK                            R10 K0 ["Dependencies"]
       61 LOADK                            R11 K19 ["Issue"]
       62 NAMECALL                         R8 R8 K2 ["getText"]
       64 CALL                             R8 3 1
       65 GETIMPORT                        R9 K14 [string.gsub]
       67 MOVE                             R10 R8
       68 LOADK                            R11 K15 ["[\t\r\n]"]
       69 LOADK                            R12 K16 [" "]
       70 CALL                             R9 3 1
       71 MOVE                             R7 R9
       72 SETLIST                          R3 R4 4 [1]
       74 LOADK                            R4 K20 ["\t"]
       75 CALL                             R2 2 1
       76 SETTABLEN                        R2 R1 1
       77 GETUPVAL                         R2 1
       78 GETTABLEKS                       R2 R2 K7 ["input"]
       80 GETTABLEKS                       R2 R2 K8 ["assets"]
       82 LOADNIL                          R3
       83 LOADNIL                          R4
       84 FORGPREP                         R2
       85 ADDK                             R7 R5 K6 [1]
       86 GETIMPORT                        R8 K10 [table.concat]
       88 NEWTABLE                         R9 0 4
       90 GETTABLEKS                       R11 R6 K21 ["displayName"]
       92 JUMPIF                           R11 ; [+6]
       93 GETTABLEKS                       R12 R6 K22 ["assetId"]
       95 FASTCALL1                        TOSTRING R12 ; [+2]
       96 GETIMPORT                        R11 K24 [tostring]
       98 CALL                             R11 1 1
       99 GETIMPORT                        R12 K14 [string.gsub]
      101 MOVE                             R13 R11
      102 LOADK                            R14 K15 ["[\t\r\n]"]
      103 LOADK                            R15 K16 [" "]
      104 CALL                             R12 3 1
      105 MOVE                             R10 R12
      106 GETTABLEKS                       R13 R6 K22 ["assetId"]
      108 FASTCALL1                        TOSTRING R13 ; [+2]
      109 GETIMPORT                        R12 K24 [tostring]
      111 CALL                             R12 1 1
      112 GETIMPORT                        R13 K14 [string.gsub]
      114 MOVE                             R14 R12
      115 LOADK                            R15 K15 ["[\t\r\n]"]
      116 LOADK                            R16 K16 [" "]
      117 CALL                             R13 3 1
      118 MOVE                             R11 R13
      119 GETUPVAL                         R14 0
      120 GETTABLEKS                       R15 R6 K25 ["assetTypeName"]
      122 GETUPVAL                         R16 2
      123 JUMPIFNOT                        R16 ; [+1]
      124 JUMPIF                           R15 ; [+2]
      125 MOVE                             R13 R0
      126 JUMP                             ; [+17]
      127 LOADK                            R16 K26 ["Studio.AssetTypes.AssetType.%*"]
      128 MOVE                             R18 R15
      129 NAMECALL                         R16 R16 K27 ["format"]
      131 CALL                             R16 2 1
      132 LOADK                            R19 K28 ["Studio"]
      133 LOADK                            R20 K29 ["AssetTypes"]
      134 LOADK                            R21 K18 ["AssetType"]
      135 MOVE                             R22 R15
      136 NAMECALL                         R17 R14 K30 ["getExternalText"]
      138 CALL                             R17 5 1
      139 JUMPIFNOTEQ                      R17 R16 ; [+3]
      141 MOVE                             R13 R0
      142 JUMP                             ; [+1]
      143 MOVE                             R13 R17
      144 GETIMPORT                        R14 K14 [string.gsub]
      146 MOVE                             R15 R13
      147 LOADK                            R16 K15 ["[\t\r\n]"]
      148 LOADK                            R17 K16 [" "]
      149 CALL                             R14 3 1
      150 MOVE                             R12 R14
      151 GETUPVAL                         R15 0
      152 GETTABLEKS                       R16 R6 K31 ["issue"]
      154 JUMPIFNOT                        R16 ; [+3]
      155 GETUPVAL                         R18 3
      156 GETTABLE                         R17 R18 R16
      157 JUMP                             ; [+1]
      158 LOADNIL                          R17
      159 JUMPIFNOT                        R17 ; [+7]
      160 LOADK                            R20 K0 ["Dependencies"]
      161 MOVE                             R21 R17
      162 NAMECALL                         R18 R15 K2 ["getText"]
      164 CALL                             R18 3 1
      165 MOVE                             R14 R18
      166 JUMP                             ; [+1]
      167 MOVE                             R14 R0
      168 GETIMPORT                        R15 K14 [string.gsub]
      170 MOVE                             R16 R14
      171 LOADK                            R17 K15 ["[\t\r\n]"]
      172 LOADK                            R18 K16 [" "]
      173 CALL                             R15 3 1
      174 MOVE                             R13 R15
      175 SETLIST                          R9 R10 4 [1]
      177 LOADK                            R10 K20 ["\t"]
      178 CALL                             R8 2 1
      179 SETTABLE                         R8 R1 R7
      180 FORGLOOP                         R2 2 ; [-96]
      182 GETUPVAL                         R2 4
      183 GETIMPORT                        R4 K10 [table.concat]
      185 MOVE                             R5 R1
      186 LOADK                            R6 K32 ["\n"]
      187 CALL                             R4 2 -1
      188 NAMECALL                         R2 R2 K33 ["CopyToClipboard"]
      190 CALL                             R2 -1 0
      191 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["input"]
        6 GETTABLEKS                       R0 R0 K1 ["BrowserService"]
        8 JUMPIF                           R0 ; [+6]
        9 GETIMPORT                        R0 K3 [game]
       11 LOADK                            R2 K1 ["BrowserService"]
       12 NAMECALL                         R0 R0 K4 ["GetService"]
       14 CALL                             R0 2 1
       15 GETUPVAL                         R3 0
       16 NAMECALL                         R1 R0 K5 ["OpenBrowserWindow"]
       18 CALL                             R1 2 0
       19 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 NAMECALL                         R2 R2 K0 ["use"]
        5 CALL                             R2 1 1
        6 GETTABLEKS                       R3 R0 K1 ["input"]
        8 GETTABLEKS                       R3 R3 K2 ["StudioService"]
       10 JUMPIF                           R3 ; [+6]
       11 GETIMPORT                        R3 K4 [game]
       13 LOADK                            R5 K2 ["StudioService"]
       14 NAMECALL                         R3 R3 K5 ["GetService"]
       16 CALL                             R3 2 1
       17 GETTABLEKS                       R4 R0 K1 ["input"]
       19 GETTABLEKS                       R4 R4 K6 ["detailsUrl"]
       21 GETUPVAL                         R5 2
       22 GETTABLEKS                       R5 R5 K7 ["useCallback"]
       24 NEWCLOSURE                       R6 P0
       25 CAPTURE                          VAL R0
       26 NEWTABLE                         R7 0 1
       28 GETTABLEKS                       R8 R0 K8 ["onResolved"]
       30 SETLIST                          R7 R8 1 [1]
       32 CALL                             R5 2 1
       33 GETUPVAL                         R6 2
       34 GETTABLEKS                       R6 R6 K7 ["useCallback"]
       36 NEWCLOSURE                       R7 P1
       37 CAPTURE                          VAL R0
       38 NEWTABLE                         R8 0 1
       40 GETTABLEKS                       R9 R0 K8 ["onResolved"]
       42 SETLIST                          R8 R9 1 [1]
       44 CALL                             R6 2 1
       45 GETUPVAL                         R7 2
       46 GETTABLEKS                       R7 R7 K7 ["useCallback"]
       48 NEWCLOSURE                       R8 P2
       49 CAPTURE                          VAL R2
       50 CAPTURE                          VAL R0
       51 CAPTURE                          UPVAL U3
       52 CAPTURE                          UPVAL U4
       53 CAPTURE                          VAL R3
       54 NEWTABLE                         R9 0 3
       56 GETTABLEKS                       R10 R0 K1 ["input"]
       58 GETTABLEKS                       R10 R10 K9 ["assets"]
       60 MOVE                             R11 R3
       61 MOVE                             R12 R2
       62 SETLIST                          R9 R10 3 [1]
       64 CALL                             R7 2 1
       65 GETUPVAL                         R8 2
       66 GETTABLEKS                       R8 R8 K7 ["useCallback"]
       68 NEWCLOSURE                       R9 P3
       69 CAPTURE                          VAL R4
       70 CAPTURE                          VAL R0
       71 NEWTABLE                         R10 0 2
       73 GETTABLEKS                       R11 R0 K1 ["input"]
       75 GETTABLEKS                       R11 R11 K10 ["BrowserService"]
       77 MOVE                             R12 R4
       78 SETLIST                          R10 R11 2 [1]
       80 CALL                             R8 2 1
       81 GETTABLEKS                       R11 R0 K1 ["input"]
       83 GETTABLEKS                       R11 R11 K9 ["assets"]
       85 LENGTH                           R10 R11
       86 LOADN                            R11 1
       87 LOADK                            R12 K11 [4.5]
       88 FASTCALL                         MATH_CLAMP ; [+2]
       89 GETIMPORT                        R9 K14 [math.clamp]
       91 CALL                             R9 3 1
       92 LOADK                            R12 K15 ["Dependencies"]
       93 LOADK                            R13 K16 ["Unknown"]
       94 NAMECALL                         R10 R2 K17 ["getText"]
       96 CALL                             R10 3 1
       97 GETTABLEKS                       R12 R0 K1 ["input"]
       99 GETTABLEKS                       R12 R12 K18 ["totalFailures"]
      101 GETTABLEKS                       R14 R0 K1 ["input"]
      103 GETTABLEKS                       R14 R14 K9 ["assets"]
      105 LENGTH                           R13 R14
      106 JUMPIFNOTLT                      R13 R12 ; [+3]
      108 LOADK                            R11 K19 ["PlaceIssuesPartialDescription"]
      109 JUMP                             ; [+1]
      110 LOADK                            R11 K20 ["PlaceIssuesDescription"]
      111 GETTABLEKS                       R13 R0 K1 ["input"]
      113 GETTABLEKS                       R13 R13 K18 ["totalFailures"]
      115 JUMPIFNOTEQKN                    R13 K21 [1] ; [+3]
      117 LOADK                            R12 K22 ["PlaceIssuesTitleSingular"]
      118 JUMP                             ; [+1]
      119 LOADK                            R12 K23 ["PlaceIssuesTitlePlural"]
      120 NEWTABLE                         R13 0 0
      122 GETTABLEKS                       R14 R0 K1 ["input"]
      124 GETTABLEKS                       R14 R14 K9 ["assets"]
      126 LOADNIL                          R15
      127 LOADNIL                          R16
      128 FORGPREP                         R14
      129 GETTABLEKS                       R20 R18 K24 ["assetId"]
      131 FASTCALL1                        TOSTRING R20 ; [+2]
      132 GETIMPORT                        R19 K26 [tostring]
      134 CALL                             R19 1 1
      135 GETUPVAL                         R20 5
      136 GETUPVAL                         R21 6
      137 DUPTABLE                         R22 K32 [{"asset", "studioService", "localizedAssetType", "localizedIssue", "LayoutOrder"}]
      138 SETTABLEKS                       R18 R22 K27 ["asset"]
      140 SETTABLEKS                       R3 R22 K28 ["studioService"]
      142 GETTABLEKS                       R24 R18 K33 ["assetTypeName"]
      144 GETUPVAL                         R25 3
      145 JUMPIFNOT                        R25 ; [+1]
      146 JUMPIF                           R24 ; [+2]
      147 MOVE                             R23 R10
      148 JUMP                             ; [+17]
      149 LOADK                            R25 K34 ["Studio.AssetTypes.AssetType.%*"]
      150 MOVE                             R27 R24
      151 NAMECALL                         R25 R25 K35 ["format"]
      153 CALL                             R25 2 1
      154 LOADK                            R28 K36 ["Studio"]
      155 LOADK                            R29 K37 ["AssetTypes"]
      156 LOADK                            R30 K38 ["AssetType"]
      157 MOVE                             R31 R24
      158 NAMECALL                         R26 R2 K39 ["getExternalText"]
      160 CALL                             R26 5 1
      161 JUMPIFNOTEQ                      R26 R25 ; [+3]
      163 MOVE                             R23 R10
      164 JUMP                             ; [+1]
      165 MOVE                             R23 R26
      166 SETTABLEKS                       R23 R22 K29 ["localizedAssetType"]
      168 GETTABLEKS                       R24 R18 K40 ["issue"]
      170 JUMPIFNOT                        R24 ; [+3]
      171 GETUPVAL                         R26 4
      172 GETTABLE                         R25 R26 R24
      173 JUMP                             ; [+1]
      174 LOADNIL                          R25
      175 JUMPIFNOT                        R25 ; [+7]
      176 LOADK                            R28 K15 ["Dependencies"]
      177 MOVE                             R29 R25
      178 NAMECALL                         R26 R2 K17 ["getText"]
      180 CALL                             R26 3 1
      181 MOVE                             R23 R26
      182 JUMP                             ; [+1]
      183 MOVE                             R23 R10
      184 SETTABLEKS                       R23 R22 K30 ["localizedIssue"]
      186 SETTABLEKS                       R17 R22 K31 ["LayoutOrder"]
      188 CALL                             R20 2 1
      189 SETTABLE                         R20 R13 R19
      190 FORGLOOP                         R14 2 ; [-62]
      192 GETUPVAL                         R14 5
      193 GETUPVAL                         R15 7
      194 DUPTABLE                         R16 K51 [{["uri"], ["type"] = "Warning", ["width"] = 800, ["title"], ["description"], ["primaryAction"], ["secondaryAction"], ["escapeAction"]}]
      195 GETTABLEKS                       R17 R0 K41 ["uri"]
      197 SETTABLEKS                       R17 R16 K41 ["uri"]
      199 LOADK                            R19 K15 ["Dependencies"]
      200 MOVE                             R20 R12
      201 DUPTABLE                         R21 K53 [{"count"}]
      202 GETTABLEKS                       R22 R0 K1 ["input"]
      204 GETTABLEKS                       R22 R22 K18 ["totalFailures"]
      206 SETTABLEKS                       R22 R21 K52 ["count"]
      208 NAMECALL                         R17 R2 K17 ["getText"]
      210 CALL                             R17 4 1
      211 SETTABLEKS                       R17 R16 K46 ["title"]
      213 LOADK                            R19 K15 ["Dependencies"]
      214 MOVE                             R20 R11
      215 NAMECALL                         R17 R2 K17 ["getText"]
      217 CALL                             R17 3 1
      218 SETTABLEKS                       R17 R16 K47 ["description"]
      220 DUPTABLE                         R17 K56 [{"uri", "text", "onActivated"}]
      221 GETUPVAL                         R18 8
      222 GETTABLEKS                       R18 R18 K57 ["child"]
      224 GETTABLEKS                       R19 R0 K41 ["uri"]
      226 LOADK                            R20 K58 ["OK"]
      227 CALL                             R18 2 1
      228 SETTABLEKS                       R18 R17 K41 ["uri"]
      230 LOADK                            R20 K59 ["DialogButton"]
      231 LOADK                            R21 K58 ["OK"]
      232 NAMECALL                         R18 R2 K17 ["getText"]
      234 CALL                             R18 3 1
      235 SETTABLEKS                       R18 R17 K54 ["text"]
      237 SETTABLEKS                       R5 R17 K55 ["onActivated"]
      239 SETTABLEKS                       R17 R16 K48 ["primaryAction"]
      241 DUPTABLE                         R17 K56 [{"uri", "text", "onActivated"}]
      242 GETUPVAL                         R18 8
      243 GETTABLEKS                       R18 R18 K57 ["child"]
      245 GETTABLEKS                       R19 R0 K41 ["uri"]
      247 LOADK                            R20 K60 ["CopyTable"]
      248 CALL                             R18 2 1
      249 SETTABLEKS                       R18 R17 K41 ["uri"]
      251 LOADK                            R20 K15 ["Dependencies"]
      252 LOADK                            R21 K60 ["CopyTable"]
      253 NAMECALL                         R18 R2 K17 ["getText"]
      255 CALL                             R18 3 1
      256 SETTABLEKS                       R18 R17 K54 ["text"]
      258 SETTABLEKS                       R7 R17 K55 ["onActivated"]
      260 SETTABLEKS                       R17 R16 K49 ["secondaryAction"]
      262 DUPTABLE                         R17 K62 [{"uri", "onClose"}]
      263 GETUPVAL                         R18 8
      264 GETTABLEKS                       R18 R18 K57 ["child"]
      266 GETTABLEKS                       R19 R0 K41 ["uri"]
      268 LOADK                            R20 K63 ["Close"]
      269 CALL                             R18 2 1
      270 SETTABLEKS                       R18 R17 K41 ["uri"]
      272 SETTABLEKS                       R6 R17 K61 ["onClose"]
      274 SETTABLEKS                       R17 R16 K50 ["escapeAction"]
      276 DUPTABLE                         R17 K67 [{"DetailsLink", "AssetTable", "Tip"}]
      277 JUMPIFNOT                        R4 ; [+20]
      278 GETUPVAL                         R18 5
      279 GETUPVAL                         R19 9
      280 GETTABLEKS                       R19 R19 K68 ["Text"]
      282 DUPTABLE                         R20 K71 [{["LayoutOrder"], ["Text"], ["tag"] = "auto-xy text-label-small text-wrap text-align-x-left content-link", ["onActivated"]}]
      283 MOVE                             R21 R1
      284 CALL                             R21 0 1
      285 SETTABLEKS                       R21 R20 K31 ["LayoutOrder"]
      287 LOADK                            R23 K59 ["DialogButton"]
      288 LOADK                            R24 K72 ["ViewDetails"]
      289 NAMECALL                         R21 R2 K17 ["getText"]
      291 CALL                             R21 3 1
      292 SETTABLEKS                       R21 R20 K68 ["Text"]
      294 SETTABLEKS                       R8 R20 K55 ["onActivated"]
      296 CALL                             R18 2 1
      297 JUMP                             ; [+1]
      298 LOADNIL                          R18
      299 SETTABLEKS                       R18 R17 K64 ["DetailsLink"]
      301 GETUPVAL                         R18 5
      302 GETUPVAL                         R19 9
      303 GETTABLEKS                       R19 R19 K73 ["View"]
      305 DUPTABLE                         R20 K75 [{["LayoutOrder"], ["tag"] = "col size-full-0 auto-y stroke-emphasis radius-medium"}]
      306 MOVE                             R21 R1
      307 CALL                             R21 0 1
      308 SETTABLEKS                       R21 R20 K31 ["LayoutOrder"]
      310 DUPTABLE                         R21 K79 [{"Header", "HeaderDivider", "Rows"}]
      311 GETUPVAL                         R22 5
      312 GETUPVAL                         R23 9
      313 GETTABLEKS                       R23 R23 K73 ["View"]
      315 DUPTABLE                         R24 K81 [{["LayoutOrder"], ["tag"] = "row align-y-center gap-medium size-full-0 auto-y padding-small"}]
      316 MOVE                             R25 R1
      317 CALL                             R25 0 1
      318 SETTABLEKS                       R25 R24 K31 ["LayoutOrder"]
      320 DUPTABLE                         R25 K85 [{"Name", "AssetId", "AssetType", "Issue"}]
      321 GETUPVAL                         R26 5
      322 GETUPVAL                         R27 9
      323 GETTABLEKS                       R27 R27 K68 ["Text"]
      325 DUPTABLE                         R28 K87 [{["LayoutOrder"], ["Text"], ["tag"] = "fill auto-y text-title-medium text-align-x-left"}]
      326 MOVE                             R29 R1
      327 CALL                             R29 0 1
      328 SETTABLEKS                       R29 R28 K31 ["LayoutOrder"]
      330 LOADK                            R31 K15 ["Dependencies"]
      331 LOADK                            R32 K82 ["Name"]
      332 NAMECALL                         R29 R2 K17 ["getText"]
      334 CALL                             R29 3 1
      335 SETTABLEKS                       R29 R28 K68 ["Text"]
      337 CALL                             R26 2 1
      338 SETTABLEKS                       R26 R25 K82 ["Name"]
      340 GETUPVAL                         R26 5
      341 GETUPVAL                         R27 9
      342 GETTABLEKS                       R27 R27 K68 ["Text"]
      344 DUPTABLE                         R28 K90 [{["LayoutOrder"], ["Text"], ["tag"] = "auto-y text-title-medium text-align-x-left", ["Size"]}]
      345 MOVE                             R29 R1
      346 CALL                             R29 0 1
      347 SETTABLEKS                       R29 R28 K31 ["LayoutOrder"]
      349 LOADK                            R31 K15 ["Dependencies"]
      350 LOADK                            R32 K83 ["AssetId"]
      351 NAMECALL                         R29 R2 K17 ["getText"]
      353 CALL                             R29 3 1
      354 SETTABLEKS                       R29 R28 K68 ["Text"]
      356 GETIMPORT                        R29 K93 [UDim2.fromOffset]
      358 LOADN                            R30 140
      359 LOADN                            R31 0
      360 CALL                             R29 2 1
      361 SETTABLEKS                       R29 R28 K89 ["Size"]
      363 CALL                             R26 2 1
      364 SETTABLEKS                       R26 R25 K83 ["AssetId"]
      366 GETUPVAL                         R26 5
      367 GETUPVAL                         R27 9
      368 GETTABLEKS                       R27 R27 K68 ["Text"]
      370 DUPTABLE                         R28 K90 [{["LayoutOrder"], ["Text"], ["tag"] = "auto-y text-title-medium text-align-x-left", ["Size"]}]
      371 MOVE                             R29 R1
      372 CALL                             R29 0 1
      373 SETTABLEKS                       R29 R28 K31 ["LayoutOrder"]
      375 LOADK                            R31 K15 ["Dependencies"]
      376 LOADK                            R32 K38 ["AssetType"]
      377 NAMECALL                         R29 R2 K17 ["getText"]
      379 CALL                             R29 3 1
      380 SETTABLEKS                       R29 R28 K68 ["Text"]
      382 GETIMPORT                        R29 K93 [UDim2.fromOffset]
      384 LOADN                            R30 120
      385 LOADN                            R31 0
      386 CALL                             R29 2 1
      387 SETTABLEKS                       R29 R28 K89 ["Size"]
      389 CALL                             R26 2 1
      390 SETTABLEKS                       R26 R25 K38 ["AssetType"]
      392 GETUPVAL                         R26 5
      393 GETUPVAL                         R27 9
      394 GETTABLEKS                       R27 R27 K68 ["Text"]
      396 DUPTABLE                         R28 K90 [{["LayoutOrder"], ["Text"], ["tag"] = "auto-y text-title-medium text-align-x-left", ["Size"]}]
      397 MOVE                             R29 R1
      398 CALL                             R29 0 1
      399 SETTABLEKS                       R29 R28 K31 ["LayoutOrder"]
      401 LOADK                            R31 K15 ["Dependencies"]
      402 LOADK                            R32 K84 ["Issue"]
      403 NAMECALL                         R29 R2 K17 ["getText"]
      405 CALL                             R29 3 1
      406 SETTABLEKS                       R29 R28 K68 ["Text"]
      408 GETIMPORT                        R29 K93 [UDim2.fromOffset]
      410 LOADN                            R30 140
      411 LOADN                            R31 0
      412 CALL                             R29 2 1
      413 SETTABLEKS                       R29 R28 K89 ["Size"]
      415 CALL                             R26 2 1
      416 SETTABLEKS                       R26 R25 K84 ["Issue"]
      418 CALL                             R22 3 1
      419 SETTABLEKS                       R22 R21 K76 ["Header"]
      421 GETUPVAL                         R22 5
      422 GETUPVAL                         R23 9
      423 GETTABLEKS                       R23 R23 K94 ["Divider"]
      425 DUPTABLE                         R24 K96 [{"LayoutOrder", "orientation"}]
      426 MOVE                             R25 R1
      427 CALL                             R25 0 1
      428 SETTABLEKS                       R25 R24 K31 ["LayoutOrder"]
      430 GETUPVAL                         R25 9
      431 GETTABLEKS                       R25 R25 K97 ["Enums"]
      433 GETTABLEKS                       R25 R25 K98 ["DividerOrientation"]
      435 GETTABLEKS                       R25 R25 K99 ["Horizontal"]
      437 SETTABLEKS                       R25 R24 K95 ["orientation"]
      439 CALL                             R22 2 1
      440 SETTABLEKS                       R22 R21 K77 ["HeaderDivider"]
      442 GETUPVAL                         R22 5
      443 GETUPVAL                         R23 9
      444 GETTABLEKS                       R23 R23 K100 ["ScrollView"]
      446 DUPTABLE                         R24 K103 [{"LayoutOrder", "Size", "layout", "scroll"}]
      447 MOVE                             R25 R1
      448 CALL                             R25 0 1
      449 SETTABLEKS                       R25 R24 K31 ["LayoutOrder"]
      451 GETIMPORT                        R25 K105 [UDim2.new]
      453 LOADN                            R26 1
      454 LOADN                            R27 0
      455 LOADN                            R28 0
      456 MULK                             R29 R9 K106 [56]
      457 CALL                             R25 4 1
      458 SETTABLEKS                       R25 R24 K89 ["Size"]
      460 DUPTABLE                         R25 K108 [{"FillDirection"}]
      461 GETIMPORT                        R26 K111 [Enum.FillDirection.Vertical]
      463 SETTABLEKS                       R26 R25 K107 ["FillDirection"]
      465 SETTABLEKS                       R25 R24 K101 ["layout"]
      467 DUPTABLE                         R25 K115 [{"AutomaticCanvasSize", "CanvasSize", "ScrollingDirection"}]
      468 GETIMPORT                        R26 K118 [Enum.AutomaticSize.Y]
      470 SETTABLEKS                       R26 R25 K112 ["AutomaticCanvasSize"]
      472 GETIMPORT                        R26 K93 [UDim2.fromOffset]
      474 LOADN                            R27 0
      475 LOADN                            R28 0
      476 CALL                             R26 2 1
      477 SETTABLEKS                       R26 R25 K113 ["CanvasSize"]
      479 GETIMPORT                        R26 K119 [Enum.ScrollingDirection.Y]
      481 SETTABLEKS                       R26 R25 K114 ["ScrollingDirection"]
      483 SETTABLEKS                       R25 R24 K102 ["scroll"]
      485 MOVE                             R25 R13
      486 CALL                             R22 3 1
      487 SETTABLEKS                       R22 R21 K78 ["Rows"]
      489 CALL                             R18 3 1
      490 SETTABLEKS                       R18 R17 K65 ["AssetTable"]
      492 GETUPVAL                         R18 5
      493 GETUPVAL                         R19 9
      494 GETTABLEKS                       R19 R19 K68 ["Text"]
      496 DUPTABLE                         R20 K121 [{["LayoutOrder"], ["Text"], ["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left"}]
      497 MOVE                             R21 R1
      498 CALL                             R21 0 1
      499 SETTABLEKS                       R21 R20 K31 ["LayoutOrder"]
      501 LOADK                            R23 K15 ["Dependencies"]
      502 LOADK                            R24 K122 ["PlaceIssuesTip"]
      503 NAMECALL                         R21 R2 K17 ["getText"]
      505 CALL                             R21 3 1
      506 SETTABLEKS                       R21 R20 K68 ["Text"]
      508 CALL                             R18 2 1
      509 SETTABLEKS                       R18 R17 K66 ["Tip"]
      511 CALL                             R14 3 -1
      512 RETURN                           R14 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Dialog"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["StudioFoundation"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K11 ["Src"]
       39 GETTABLEKS                       R6 R6 K12 ["Types"]
       41 CALL                             R5 1 1
       42 GETTABLEKS                       R6 R4 K13 ["Components"]
       44 GETTABLEKS                       R6 R6 K2 ["Dialog"]
       46 GETTABLEKS                       R7 R2 K14 ["ContextServices"]
       48 GETTABLEKS                       R7 R7 K15 ["Localization"]
       50 GETTABLEKS                       R8 R4 K16 ["Util"]
       52 GETTABLEKS                       R8 R8 K17 ["StudioUri"]
       54 GETTABLEKS                       R9 R2 K16 ["Util"]
       56 GETTABLEKS                       R9 R9 K18 ["counter"]
       58 GETTABLEKS                       R10 R3 K19 ["createElement"]
       60 GETIMPORT                        R11 K5 [require]
       62 GETTABLEKS                       R12 R0 K6 ["Packages"]
       64 GETTABLEKS                       R12 R12 K20 ["_Index"]
       66 GETTABLEKS                       R12 R12 K21 ["DeveloperFramework"]
       68 GETTABLEKS                       R12 R12 K21 ["DeveloperFramework"]
       70 GETTABLEKS                       R12 R12 K22 ["SharedFlags"]
       72 GETTABLEKS                       R12 R12 K23 ["getFFlagDevFrameworkSupportExternalLoc"]
       74 CALL                             R11 1 1
       75 CALL                             R11 0 1
       76 DUPTABLE                         R12 K35 [{["Model"] = "Model", ["Package"] = "Model", ["Image"] = "Decal", ["Decal"] = "Decal", ["Audio"] = "Sound", ["MeshPart"] = "MeshPart", ["Mesh"] = "MeshPart", ["Video"] = "VideoFrame", ["Animation"] = "Animation"}]
       77 DUPTABLE                         R13 K49 [{["PermissionDenied"] = "IssuePermission", ["BadPermissionState"] = "IssuePermission", ["ModerationPending"] = "IssueModerationPending", ["ModerationRejected"] = "IssueModerationRejected", ["NotFound"] = "IssueNotFound", ["Retryable"] = "IssueRetryable", ["StoreIneligible"] = "IssueStoreIneligible"}]
       78 DUPCLOSURE                       R14 K50 [PROTO_0]
       79 DUPCLOSURE                       R15 K51 [PROTO_1]
       80 CAPTURE                          VAL R11
       81 DUPCLOSURE                       R16 K52 [PROTO_2]
       82 CAPTURE                          VAL R13
       83 DUPCLOSURE                       R17 K53 [PROTO_3]
       84 CAPTURE                          VAL R9
       85 CAPTURE                          VAL R12
       86 CAPTURE                          VAL R10
       87 CAPTURE                          VAL R1
       88 DUPCLOSURE                       R18 K54 [PROTO_8]
       89 CAPTURE                          VAL R9
       90 CAPTURE                          VAL R7
       91 CAPTURE                          VAL R3
       92 CAPTURE                          VAL R11
       93 CAPTURE                          VAL R13
       94 CAPTURE                          VAL R10
       95 CAPTURE                          VAL R17
       96 CAPTURE                          VAL R6
       97 CAPTURE                          VAL R8
       98 CAPTURE                          VAL R1
       99 GETIMPORT                        R19 K57 [table.freeze]
      101 DUPTABLE                         R20 K60 [{"uri", "component"}]
      102 GETTABLEKS                       R21 R8 K61 ["fromPanel"]
      104 LOADK                            R22 K62 ["PlacePublish"]
      105 LOADK                            R23 K63 ["DependencyIssuesDialog"]
      106 CALL                             R21 2 1
      107 SETTABLEKS                       R21 R20 K58 ["uri"]
      109 GETTABLEKS                       R21 R3 K64 ["memo"]
      111 MOVE                             R22 R18
      112 CALL                             R21 1 1
      113 SETTABLEKS                       R21 R20 K59 ["component"]
      115 CALL                             R19 1 -1
      116 RETURN                           R19 -1
