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
        0 GETIMPORT                        R3 K2 [table.create]
        2 GETTABLEKS                       R5 R2 K3 ["assets"]
        4 LENGTH                           R4 R5
        5 CALL                             R3 1 1
        6 GETTABLEKS                       R4 R2 K3 ["assets"]
        8 LOADNIL                          R5
        9 LOADNIL                          R6
       10 FORGPREP                         R4
       11 DUPTABLE                         R9 K6 [{"assetId", "issue"}]
       12 GETTABLEKS                       R10 R8 K4 ["assetId"]
       14 SETTABLEKS                       R10 R9 K4 ["assetId"]
       16 GETTABLEKS                       R10 R8 K5 ["issue"]
       18 SETTABLEKS                       R10 R9 K5 ["issue"]
       20 SETTABLE                         R9 R3 R7
       21 FORGLOOP                         R4 2 ; [-11]
       23 MOVE                             R6 R1
       24 DUPTABLE                         R7 K9 [{"customFields", "standardizedFields"}]
       25 DUPTABLE                         R8 K12 [{"totalFailures", "issues"}]
       26 GETTABLEKS                       R9 R2 K10 ["totalFailures"]
       28 SETTABLEKS                       R9 R8 K10 ["totalFailures"]
       30 GETUPVAL                         R9 0
       31 MOVE                             R11 R3
       32 NAMECALL                         R9 R9 K13 ["JSONEncode"]
       34 CALL                             R9 2 1
       35 SETTABLEKS                       R9 R8 K11 ["issues"]
       37 SETTABLEKS                       R8 R7 K7 ["customFields"]
       39 NEWTABLE                         R8 0 1
       41 GETIMPORT                        R9 K17 [Enum.TelemetryStandardizedField.AddPlaceId]
       43 SETLIST                          R8 R9 1 [1]
       45 SETTABLEKS                       R8 R7 K8 ["standardizedFields"]
       47 NAMECALL                         R4 R0 K18 ["LogEvent"]
       49 CALL                             R4 3 0
       50 RETURN                           R0 0

PROTO_4:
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

PROTO_5:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+7]
        3 GETUPVAL                         R0 1
        4 GETUPVAL                         R1 2
        5 GETUPVAL                         R2 3
        6 GETUPVAL                         R3 4
        7 GETTABLEKS                       R3 R3 K0 ["input"]
        9 CALL                             R0 3 0
       10 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onResolved"]
        3 LOADK                            R1 K1 ["ok"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onResolved"]
        3 LOADK                            R1 K1 ["dismissed"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_8:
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
      191 GETUPVAL                         R2 5
      192 CALL                             R2 0 1
      193 JUMPIFNOT                        R2 ; [+7]
      194 GETUPVAL                         R2 6
      195 GETUPVAL                         R3 7
      196 GETUPVAL                         R4 8
      197 GETUPVAL                         R5 1
      198 GETTABLEKS                       R5 R5 K7 ["input"]
      200 CALL                             R2 3 0
      201 RETURN                           R0 0

PROTO_9:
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

PROTO_10:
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
       22 GETTABLEKS                       R5 R5 K7 ["useContext"]
       24 GETUPVAL                         R6 3
       25 CALL                             R5 1 1
       26 GETUPVAL                         R6 2
       27 GETTABLEKS                       R6 R6 K8 ["useEffect"]
       29 NEWCLOSURE                       R7 P0
       30 CAPTURE                          UPVAL U4
       31 CAPTURE                          UPVAL U5
       32 CAPTURE                          VAL R5
       33 CAPTURE                          UPVAL U6
       34 CAPTURE                          VAL R0
       35 NEWTABLE                         R8 0 0
       37 CALL                             R6 2 0
       38 GETUPVAL                         R6 2
       39 GETTABLEKS                       R6 R6 K9 ["useCallback"]
       41 NEWCLOSURE                       R7 P1
       42 CAPTURE                          VAL R0
       43 NEWTABLE                         R8 0 1
       45 GETTABLEKS                       R9 R0 K10 ["onResolved"]
       47 SETLIST                          R8 R9 1 [1]
       49 CALL                             R6 2 1
       50 GETUPVAL                         R7 2
       51 GETTABLEKS                       R7 R7 K9 ["useCallback"]
       53 NEWCLOSURE                       R8 P2
       54 CAPTURE                          VAL R0
       55 NEWTABLE                         R9 0 1
       57 GETTABLEKS                       R10 R0 K10 ["onResolved"]
       59 SETLIST                          R9 R10 1 [1]
       61 CALL                             R7 2 1
       62 GETUPVAL                         R8 2
       63 GETTABLEKS                       R8 R8 K9 ["useCallback"]
       65 NEWCLOSURE                       R9 P3
       66 CAPTURE                          VAL R2
       67 CAPTURE                          VAL R0
       68 CAPTURE                          UPVAL U7
       69 CAPTURE                          UPVAL U8
       70 CAPTURE                          VAL R3
       71 CAPTURE                          UPVAL U4
       72 CAPTURE                          UPVAL U5
       73 CAPTURE                          VAL R5
       74 CAPTURE                          UPVAL U9
       75 NEWTABLE                         R10 0 6
       77 GETTABLEKS                       R11 R0 K1 ["input"]
       79 GETTABLEKS                       R11 R11 K11 ["assets"]
       81 MOVE                             R12 R3
       82 MOVE                             R13 R2
       83 MOVE                             R14 R5
       84 GETTABLEKS                       R15 R0 K1 ["input"]
       86 GETTABLEKS                       R15 R15 K12 ["totalFailures"]
       88 GETTABLEKS                       R16 R0 K1 ["input"]
       90 SETLIST                          R10 R11 6 [1]
       92 CALL                             R8 2 1
       93 GETUPVAL                         R9 2
       94 GETTABLEKS                       R9 R9 K9 ["useCallback"]
       96 NEWCLOSURE                       R10 P4
       97 CAPTURE                          VAL R4
       98 CAPTURE                          VAL R0
       99 NEWTABLE                         R11 0 2
      101 GETTABLEKS                       R12 R0 K1 ["input"]
      103 GETTABLEKS                       R12 R12 K13 ["BrowserService"]
      105 MOVE                             R13 R4
      106 SETLIST                          R11 R12 2 [1]
      108 CALL                             R9 2 1
      109 GETTABLEKS                       R12 R0 K1 ["input"]
      111 GETTABLEKS                       R12 R12 K11 ["assets"]
      113 LENGTH                           R11 R12
      114 LOADN                            R12 1
      115 LOADK                            R13 K14 [4.5]
      116 FASTCALL                         MATH_CLAMP ; [+2]
      117 GETIMPORT                        R10 K17 [math.clamp]
      119 CALL                             R10 3 1
      120 LOADK                            R13 K18 ["Dependencies"]
      121 LOADK                            R14 K19 ["Unknown"]
      122 NAMECALL                         R11 R2 K20 ["getText"]
      124 CALL                             R11 3 1
      125 GETTABLEKS                       R13 R0 K1 ["input"]
      127 GETTABLEKS                       R13 R13 K12 ["totalFailures"]
      129 GETTABLEKS                       R15 R0 K1 ["input"]
      131 GETTABLEKS                       R15 R15 K11 ["assets"]
      133 LENGTH                           R14 R15
      134 JUMPIFNOTLT                      R14 R13 ; [+3]
      136 LOADK                            R12 K21 ["PlaceIssuesPartialDescription"]
      137 JUMP                             ; [+1]
      138 LOADK                            R12 K22 ["PlaceIssuesDescription"]
      139 GETTABLEKS                       R14 R0 K1 ["input"]
      141 GETTABLEKS                       R14 R14 K12 ["totalFailures"]
      143 JUMPIFNOTEQKN                    R14 K23 [1] ; [+3]
      145 LOADK                            R13 K24 ["PlaceIssuesTitleSingular"]
      146 JUMP                             ; [+1]
      147 LOADK                            R13 K25 ["PlaceIssuesTitlePlural"]
      148 NEWTABLE                         R14 0 0
      150 GETTABLEKS                       R15 R0 K1 ["input"]
      152 GETTABLEKS                       R15 R15 K11 ["assets"]
      154 LOADNIL                          R16
      155 LOADNIL                          R17
      156 FORGPREP                         R15
      157 GETTABLEKS                       R21 R19 K26 ["assetId"]
      159 FASTCALL1                        TOSTRING R21 ; [+2]
      160 GETIMPORT                        R20 K28 [tostring]
      162 CALL                             R20 1 1
      163 GETUPVAL                         R21 10
      164 GETUPVAL                         R22 11
      165 DUPTABLE                         R23 K34 [{"asset", "studioService", "localizedAssetType", "localizedIssue", "LayoutOrder"}]
      166 SETTABLEKS                       R19 R23 K29 ["asset"]
      168 SETTABLEKS                       R3 R23 K30 ["studioService"]
      170 GETTABLEKS                       R25 R19 K35 ["assetTypeName"]
      172 GETUPVAL                         R26 7
      173 JUMPIFNOT                        R26 ; [+1]
      174 JUMPIF                           R25 ; [+2]
      175 MOVE                             R24 R11
      176 JUMP                             ; [+17]
      177 LOADK                            R26 K36 ["Studio.AssetTypes.AssetType.%*"]
      178 MOVE                             R28 R25
      179 NAMECALL                         R26 R26 K37 ["format"]
      181 CALL                             R26 2 1
      182 LOADK                            R29 K38 ["Studio"]
      183 LOADK                            R30 K39 ["AssetTypes"]
      184 LOADK                            R31 K40 ["AssetType"]
      185 MOVE                             R32 R25
      186 NAMECALL                         R27 R2 K41 ["getExternalText"]
      188 CALL                             R27 5 1
      189 JUMPIFNOTEQ                      R27 R26 ; [+3]
      191 MOVE                             R24 R11
      192 JUMP                             ; [+1]
      193 MOVE                             R24 R27
      194 SETTABLEKS                       R24 R23 K31 ["localizedAssetType"]
      196 GETTABLEKS                       R25 R19 K42 ["issue"]
      198 JUMPIFNOT                        R25 ; [+3]
      199 GETUPVAL                         R27 8
      200 GETTABLE                         R26 R27 R25
      201 JUMP                             ; [+1]
      202 LOADNIL                          R26
      203 JUMPIFNOT                        R26 ; [+7]
      204 LOADK                            R29 K18 ["Dependencies"]
      205 MOVE                             R30 R26
      206 NAMECALL                         R27 R2 K20 ["getText"]
      208 CALL                             R27 3 1
      209 MOVE                             R24 R27
      210 JUMP                             ; [+1]
      211 MOVE                             R24 R11
      212 SETTABLEKS                       R24 R23 K32 ["localizedIssue"]
      214 SETTABLEKS                       R18 R23 K33 ["LayoutOrder"]
      216 CALL                             R21 2 1
      217 SETTABLE                         R21 R14 R20
      218 FORGLOOP                         R15 2 ; [-62]
      220 GETUPVAL                         R15 10
      221 GETUPVAL                         R16 12
      222 DUPTABLE                         R17 K53 [{["uri"], ["type"] = "Warning", ["width"] = 800, ["title"], ["description"], ["primaryAction"], ["secondaryAction"], ["escapeAction"]}]
      223 GETTABLEKS                       R18 R0 K43 ["uri"]
      225 SETTABLEKS                       R18 R17 K43 ["uri"]
      227 LOADK                            R20 K18 ["Dependencies"]
      228 MOVE                             R21 R13
      229 DUPTABLE                         R22 K55 [{"count"}]
      230 GETTABLEKS                       R23 R0 K1 ["input"]
      232 GETTABLEKS                       R23 R23 K12 ["totalFailures"]
      234 SETTABLEKS                       R23 R22 K54 ["count"]
      236 NAMECALL                         R18 R2 K20 ["getText"]
      238 CALL                             R18 4 1
      239 SETTABLEKS                       R18 R17 K48 ["title"]
      241 LOADK                            R20 K18 ["Dependencies"]
      242 MOVE                             R21 R12
      243 NAMECALL                         R18 R2 K20 ["getText"]
      245 CALL                             R18 3 1
      246 SETTABLEKS                       R18 R17 K49 ["description"]
      248 DUPTABLE                         R18 K58 [{"uri", "text", "onActivated"}]
      249 GETUPVAL                         R19 13
      250 GETTABLEKS                       R19 R19 K59 ["child"]
      252 GETTABLEKS                       R20 R0 K43 ["uri"]
      254 LOADK                            R21 K60 ["OK"]
      255 CALL                             R19 2 1
      256 SETTABLEKS                       R19 R18 K43 ["uri"]
      258 LOADK                            R21 K61 ["DialogButton"]
      259 LOADK                            R22 K60 ["OK"]
      260 NAMECALL                         R19 R2 K20 ["getText"]
      262 CALL                             R19 3 1
      263 SETTABLEKS                       R19 R18 K56 ["text"]
      265 SETTABLEKS                       R6 R18 K57 ["onActivated"]
      267 SETTABLEKS                       R18 R17 K50 ["primaryAction"]
      269 DUPTABLE                         R18 K58 [{"uri", "text", "onActivated"}]
      270 GETUPVAL                         R19 13
      271 GETTABLEKS                       R19 R19 K59 ["child"]
      273 GETTABLEKS                       R20 R0 K43 ["uri"]
      275 LOADK                            R21 K62 ["CopyTable"]
      276 CALL                             R19 2 1
      277 SETTABLEKS                       R19 R18 K43 ["uri"]
      279 LOADK                            R21 K18 ["Dependencies"]
      280 LOADK                            R22 K62 ["CopyTable"]
      281 NAMECALL                         R19 R2 K20 ["getText"]
      283 CALL                             R19 3 1
      284 SETTABLEKS                       R19 R18 K56 ["text"]
      286 SETTABLEKS                       R8 R18 K57 ["onActivated"]
      288 SETTABLEKS                       R18 R17 K51 ["secondaryAction"]
      290 DUPTABLE                         R18 K64 [{"uri", "onClose"}]
      291 GETUPVAL                         R19 13
      292 GETTABLEKS                       R19 R19 K59 ["child"]
      294 GETTABLEKS                       R20 R0 K43 ["uri"]
      296 LOADK                            R21 K65 ["Close"]
      297 CALL                             R19 2 1
      298 SETTABLEKS                       R19 R18 K43 ["uri"]
      300 SETTABLEKS                       R7 R18 K63 ["onClose"]
      302 SETTABLEKS                       R18 R17 K52 ["escapeAction"]
      304 DUPTABLE                         R18 K69 [{"DetailsLink", "AssetTable", "Tip"}]
      305 JUMPIFNOT                        R4 ; [+20]
      306 GETUPVAL                         R19 10
      307 GETUPVAL                         R20 14
      308 GETTABLEKS                       R20 R20 K70 ["Text"]
      310 DUPTABLE                         R21 K73 [{["LayoutOrder"], ["Text"], ["tag"] = "auto-xy text-label-small text-wrap text-align-x-left content-link", ["onActivated"]}]
      311 MOVE                             R22 R1
      312 CALL                             R22 0 1
      313 SETTABLEKS                       R22 R21 K33 ["LayoutOrder"]
      315 LOADK                            R24 K61 ["DialogButton"]
      316 LOADK                            R25 K74 ["ViewDetails"]
      317 NAMECALL                         R22 R2 K20 ["getText"]
      319 CALL                             R22 3 1
      320 SETTABLEKS                       R22 R21 K70 ["Text"]
      322 SETTABLEKS                       R9 R21 K57 ["onActivated"]
      324 CALL                             R19 2 1
      325 JUMP                             ; [+1]
      326 LOADNIL                          R19
      327 SETTABLEKS                       R19 R18 K66 ["DetailsLink"]
      329 GETUPVAL                         R19 10
      330 GETUPVAL                         R20 14
      331 GETTABLEKS                       R20 R20 K75 ["View"]
      333 DUPTABLE                         R21 K77 [{["LayoutOrder"], ["tag"] = "col size-full-0 auto-y stroke-emphasis radius-medium"}]
      334 MOVE                             R22 R1
      335 CALL                             R22 0 1
      336 SETTABLEKS                       R22 R21 K33 ["LayoutOrder"]
      338 DUPTABLE                         R22 K81 [{"Header", "HeaderDivider", "Rows"}]
      339 GETUPVAL                         R23 10
      340 GETUPVAL                         R24 14
      341 GETTABLEKS                       R24 R24 K75 ["View"]
      343 DUPTABLE                         R25 K83 [{["LayoutOrder"], ["tag"] = "row align-y-center gap-medium size-full-0 auto-y padding-small"}]
      344 MOVE                             R26 R1
      345 CALL                             R26 0 1
      346 SETTABLEKS                       R26 R25 K33 ["LayoutOrder"]
      348 DUPTABLE                         R26 K87 [{"Name", "AssetId", "AssetType", "Issue"}]
      349 GETUPVAL                         R27 10
      350 GETUPVAL                         R28 14
      351 GETTABLEKS                       R28 R28 K70 ["Text"]
      353 DUPTABLE                         R29 K89 [{["LayoutOrder"], ["Text"], ["tag"] = "fill auto-y text-title-medium text-align-x-left"}]
      354 MOVE                             R30 R1
      355 CALL                             R30 0 1
      356 SETTABLEKS                       R30 R29 K33 ["LayoutOrder"]
      358 LOADK                            R32 K18 ["Dependencies"]
      359 LOADK                            R33 K84 ["Name"]
      360 NAMECALL                         R30 R2 K20 ["getText"]
      362 CALL                             R30 3 1
      363 SETTABLEKS                       R30 R29 K70 ["Text"]
      365 CALL                             R27 2 1
      366 SETTABLEKS                       R27 R26 K84 ["Name"]
      368 GETUPVAL                         R27 10
      369 GETUPVAL                         R28 14
      370 GETTABLEKS                       R28 R28 K70 ["Text"]
      372 DUPTABLE                         R29 K92 [{["LayoutOrder"], ["Text"], ["tag"] = "auto-y text-title-medium text-align-x-left", ["Size"]}]
      373 MOVE                             R30 R1
      374 CALL                             R30 0 1
      375 SETTABLEKS                       R30 R29 K33 ["LayoutOrder"]
      377 LOADK                            R32 K18 ["Dependencies"]
      378 LOADK                            R33 K85 ["AssetId"]
      379 NAMECALL                         R30 R2 K20 ["getText"]
      381 CALL                             R30 3 1
      382 SETTABLEKS                       R30 R29 K70 ["Text"]
      384 GETIMPORT                        R30 K95 [UDim2.fromOffset]
      386 LOADN                            R31 140
      387 LOADN                            R32 0
      388 CALL                             R30 2 1
      389 SETTABLEKS                       R30 R29 K91 ["Size"]
      391 CALL                             R27 2 1
      392 SETTABLEKS                       R27 R26 K85 ["AssetId"]
      394 GETUPVAL                         R27 10
      395 GETUPVAL                         R28 14
      396 GETTABLEKS                       R28 R28 K70 ["Text"]
      398 DUPTABLE                         R29 K92 [{["LayoutOrder"], ["Text"], ["tag"] = "auto-y text-title-medium text-align-x-left", ["Size"]}]
      399 MOVE                             R30 R1
      400 CALL                             R30 0 1
      401 SETTABLEKS                       R30 R29 K33 ["LayoutOrder"]
      403 LOADK                            R32 K18 ["Dependencies"]
      404 LOADK                            R33 K40 ["AssetType"]
      405 NAMECALL                         R30 R2 K20 ["getText"]
      407 CALL                             R30 3 1
      408 SETTABLEKS                       R30 R29 K70 ["Text"]
      410 GETIMPORT                        R30 K95 [UDim2.fromOffset]
      412 LOADN                            R31 120
      413 LOADN                            R32 0
      414 CALL                             R30 2 1
      415 SETTABLEKS                       R30 R29 K91 ["Size"]
      417 CALL                             R27 2 1
      418 SETTABLEKS                       R27 R26 K40 ["AssetType"]
      420 GETUPVAL                         R27 10
      421 GETUPVAL                         R28 14
      422 GETTABLEKS                       R28 R28 K70 ["Text"]
      424 DUPTABLE                         R29 K92 [{["LayoutOrder"], ["Text"], ["tag"] = "auto-y text-title-medium text-align-x-left", ["Size"]}]
      425 MOVE                             R30 R1
      426 CALL                             R30 0 1
      427 SETTABLEKS                       R30 R29 K33 ["LayoutOrder"]
      429 LOADK                            R32 K18 ["Dependencies"]
      430 LOADK                            R33 K86 ["Issue"]
      431 NAMECALL                         R30 R2 K20 ["getText"]
      433 CALL                             R30 3 1
      434 SETTABLEKS                       R30 R29 K70 ["Text"]
      436 GETIMPORT                        R30 K95 [UDim2.fromOffset]
      438 LOADN                            R31 140
      439 LOADN                            R32 0
      440 CALL                             R30 2 1
      441 SETTABLEKS                       R30 R29 K91 ["Size"]
      443 CALL                             R27 2 1
      444 SETTABLEKS                       R27 R26 K86 ["Issue"]
      446 CALL                             R23 3 1
      447 SETTABLEKS                       R23 R22 K78 ["Header"]
      449 GETUPVAL                         R23 10
      450 GETUPVAL                         R24 14
      451 GETTABLEKS                       R24 R24 K96 ["Divider"]
      453 DUPTABLE                         R25 K98 [{"LayoutOrder", "orientation"}]
      454 MOVE                             R26 R1
      455 CALL                             R26 0 1
      456 SETTABLEKS                       R26 R25 K33 ["LayoutOrder"]
      458 GETUPVAL                         R26 14
      459 GETTABLEKS                       R26 R26 K99 ["Enums"]
      461 GETTABLEKS                       R26 R26 K100 ["DividerOrientation"]
      463 GETTABLEKS                       R26 R26 K101 ["Horizontal"]
      465 SETTABLEKS                       R26 R25 K97 ["orientation"]
      467 CALL                             R23 2 1
      468 SETTABLEKS                       R23 R22 K79 ["HeaderDivider"]
      470 GETUPVAL                         R23 10
      471 GETUPVAL                         R24 14
      472 GETTABLEKS                       R24 R24 K102 ["ScrollView"]
      474 DUPTABLE                         R25 K105 [{"LayoutOrder", "Size", "layout", "scroll"}]
      475 MOVE                             R26 R1
      476 CALL                             R26 0 1
      477 SETTABLEKS                       R26 R25 K33 ["LayoutOrder"]
      479 GETIMPORT                        R26 K107 [UDim2.new]
      481 LOADN                            R27 1
      482 LOADN                            R28 0
      483 LOADN                            R29 0
      484 MULK                             R30 R10 K108 [56]
      485 CALL                             R26 4 1
      486 SETTABLEKS                       R26 R25 K91 ["Size"]
      488 DUPTABLE                         R26 K110 [{"FillDirection"}]
      489 GETIMPORT                        R27 K113 [Enum.FillDirection.Vertical]
      491 SETTABLEKS                       R27 R26 K109 ["FillDirection"]
      493 SETTABLEKS                       R26 R25 K103 ["layout"]
      495 DUPTABLE                         R26 K117 [{"AutomaticCanvasSize", "CanvasSize", "ScrollingDirection"}]
      496 GETIMPORT                        R27 K120 [Enum.AutomaticSize.Y]
      498 SETTABLEKS                       R27 R26 K114 ["AutomaticCanvasSize"]
      500 GETIMPORT                        R27 K95 [UDim2.fromOffset]
      502 LOADN                            R28 0
      503 LOADN                            R29 0
      504 CALL                             R27 2 1
      505 SETTABLEKS                       R27 R26 K115 ["CanvasSize"]
      507 GETIMPORT                        R27 K121 [Enum.ScrollingDirection.Y]
      509 SETTABLEKS                       R27 R26 K116 ["ScrollingDirection"]
      511 SETTABLEKS                       R26 R25 K104 ["scroll"]
      513 MOVE                             R26 R14
      514 CALL                             R23 3 1
      515 SETTABLEKS                       R23 R22 K80 ["Rows"]
      517 CALL                             R19 3 1
      518 SETTABLEKS                       R19 R18 K67 ["AssetTable"]
      520 GETUPVAL                         R19 10
      521 GETUPVAL                         R20 14
      522 GETTABLEKS                       R20 R20 K70 ["Text"]
      524 DUPTABLE                         R21 K123 [{["LayoutOrder"], ["Text"], ["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left"}]
      525 MOVE                             R22 R1
      526 CALL                             R22 0 1
      527 SETTABLEKS                       R22 R21 K33 ["LayoutOrder"]
      529 LOADK                            R24 K18 ["Dependencies"]
      530 LOADK                            R25 K124 ["PlaceIssuesTip"]
      531 NAMECALL                         R22 R2 K20 ["getText"]
      533 CALL                             R22 3 1
      534 SETTABLEKS                       R22 R21 K70 ["Text"]
      536 CALL                             R19 2 1
      537 SETTABLEKS                       R19 R18 K68 ["Tip"]
      539 CALL                             R15 3 -1
      540 RETURN                           R15 -1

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
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K11 ["Src"]
       46 GETTABLEKS                       R7 R7 K13 ["Flags"]
       48 GETTABLEKS                       R7 R7 K14 ["getFFlagStudioPlacePublishDialogTelemetry"]
       50 CALL                             R6 1 1
       51 GETTABLEKS                       R7 R4 K15 ["Components"]
       53 GETTABLEKS                       R7 R7 K2 ["Dialog"]
       55 GETIMPORT                        R8 K17 [game]
       57 LOADK                            R10 K18 ["HttpService"]
       58 NAMECALL                         R8 R8 K19 ["GetService"]
       60 CALL                             R8 2 1
       61 GETTABLEKS                       R9 R4 K20 ["Contexts"]
       63 GETTABLEKS                       R9 R9 K21 ["TelemetryServiceContext"]
       65 GETTABLEKS                       R10 R2 K22 ["ContextServices"]
       67 GETTABLEKS                       R10 R10 K23 ["Localization"]
       69 GETTABLEKS                       R11 R4 K24 ["Util"]
       71 GETTABLEKS                       R11 R11 K25 ["StudioUri"]
       73 GETTABLEKS                       R12 R2 K24 ["Util"]
       75 GETTABLEKS                       R12 R12 K26 ["counter"]
       77 GETTABLEKS                       R13 R3 K27 ["createElement"]
       79 GETIMPORT                        R14 K5 [require]
       81 GETTABLEKS                       R15 R0 K6 ["Packages"]
       83 GETTABLEKS                       R15 R15 K28 ["_Index"]
       85 GETTABLEKS                       R15 R15 K29 ["DeveloperFramework"]
       87 GETTABLEKS                       R15 R15 K29 ["DeveloperFramework"]
       89 GETTABLEKS                       R15 R15 K30 ["SharedFlags"]
       91 GETTABLEKS                       R15 R15 K31 ["getFFlagDevFrameworkSupportExternalLoc"]
       93 CALL                             R14 1 1
       94 CALL                             R14 0 1
       95 DUPTABLE                         R15 K40 [{["eventName"] = "PlacePublishIssuesDialogOpened", ["backends"], ["throttlingPercentage"] = 10000, ["lastUpdated"], ["description"] = "Place publish issues dialog opened"}]
       96 NEWTABLE                         R16 0 1
       98 GETIMPORT                        R17 K44 [Enum.TelemetryBackend.EventIngest]
      100 SETLIST                          R16 R17 1 [1]
      102 SETTABLEKS                       R16 R15 K34 ["backends"]
      104 NEWTABLE                         R16 0 3
      106 LOADN                            R17 2026
      107 LOADN                            R18 12
      108 LOADN                            R19 3
      109 SETLIST                          R16 R17 3 [1]
      111 SETTABLEKS                       R16 R15 K37 ["lastUpdated"]
      113 DUPTABLE                         R16 K47 [{["eventName"] = "PlacePublishIssuesCopyClicked", ["backends"], ["throttlingPercentage"] = 10000, ["lastUpdated"], ["description"] = "Place publish issues copy button clicked"}]
      114 NEWTABLE                         R17 0 1
      116 GETIMPORT                        R18 K44 [Enum.TelemetryBackend.EventIngest]
      118 SETLIST                          R17 R18 1 [1]
      120 SETTABLEKS                       R17 R16 K34 ["backends"]
      122 NEWTABLE                         R17 0 3
      124 LOADN                            R18 2026
      125 LOADN                            R19 12
      126 LOADN                            R20 3
      127 SETLIST                          R17 R18 3 [1]
      129 SETTABLEKS                       R17 R16 K37 ["lastUpdated"]
      131 DUPTABLE                         R17 K59 [{["Model"] = "Model", ["Package"] = "Model", ["Image"] = "Decal", ["Decal"] = "Decal", ["Audio"] = "Sound", ["MeshPart"] = "MeshPart", ["Mesh"] = "MeshPart", ["Video"] = "VideoFrame", ["Animation"] = "Animation"}]
      132 DUPTABLE                         R18 K73 [{["PermissionDenied"] = "IssuePermission", ["BadPermissionState"] = "IssuePermission", ["ModerationPending"] = "IssueModerationPending", ["ModerationRejected"] = "IssueModerationRejected", ["NotFound"] = "IssueNotFound", ["Retryable"] = "IssueRetryable", ["StoreIneligible"] = "IssueStoreIneligible"}]
      133 DUPCLOSURE                       R19 K74 [PROTO_0]
      134 DUPCLOSURE                       R20 K75 [PROTO_1]
      135 CAPTURE                          VAL R14
      136 DUPCLOSURE                       R21 K76 [PROTO_2]
      137 CAPTURE                          VAL R18
      138 DUPCLOSURE                       R22 K77 [PROTO_3]
      139 CAPTURE                          VAL R8
      140 DUPCLOSURE                       R23 K78 [PROTO_4]
      141 CAPTURE                          VAL R12
      142 CAPTURE                          VAL R17
      143 CAPTURE                          VAL R13
      144 CAPTURE                          VAL R1
      145 DUPCLOSURE                       R24 K79 [PROTO_10]
      146 CAPTURE                          VAL R12
      147 CAPTURE                          VAL R10
      148 CAPTURE                          VAL R3
      149 CAPTURE                          VAL R9
      150 CAPTURE                          VAL R6
      151 CAPTURE                          VAL R22
      152 CAPTURE                          VAL R15
      153 CAPTURE                          VAL R14
      154 CAPTURE                          VAL R18
      155 CAPTURE                          VAL R16
      156 CAPTURE                          VAL R13
      157 CAPTURE                          VAL R23
      158 CAPTURE                          VAL R7
      159 CAPTURE                          VAL R11
      160 CAPTURE                          VAL R1
      161 GETIMPORT                        R25 K82 [table.freeze]
      163 DUPTABLE                         R26 K85 [{"uri", "component"}]
      164 GETTABLEKS                       R27 R11 K86 ["fromPanel"]
      166 LOADK                            R28 K87 ["PlacePublish"]
      167 LOADK                            R29 K88 ["DependencyIssuesDialog"]
      168 CALL                             R27 2 1
      169 SETTABLEKS                       R27 R26 K83 ["uri"]
      171 GETTABLEKS                       R27 R3 K89 ["memo"]
      173 MOVE                             R28 R24
      174 CALL                             R27 1 1
      175 SETTABLEKS                       R27 R26 K84 ["component"]
      177 CALL                             R25 1 -1
      178 RETURN                           R25 -1
