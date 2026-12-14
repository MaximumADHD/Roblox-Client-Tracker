PROTO_0:
        0 DUPTABLE                         R2 K4 [{[1], ["isCatalog"] = True, ["isUploadable"]}]
        1 SETTABLEKS                       R0 R2 K0 ["type"]
        3 JUMPIFEQKB                       R1 TRUE ; [+2]
        5 LOADB                            R3 0 +1
        6 LOADB                            R3 1
        7 SETTABLEKS                       R3 R2 K3 ["isUploadable"]
        9 RETURN                           R2 1

PROTO_1:
        0 DUPTABLE                         R2 K4 [{[1], ["isMarketplace"] = True, ["isBuyable"]}]
        1 SETTABLEKS                       R0 R2 K0 ["type"]
        3 JUMPIFEQKB                       R1 TRUE ; [+2]
        5 LOADB                            R3 0 +1
        6 LOADB                            R3 1
        7 SETTABLEKS                       R3 R2 K3 ["isBuyable"]
        9 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R0 1
        1 GETTABLEKS                       R0 R0 K0 ["getNormalizedAssetString"]
        3 GETUPVAL                         R1 0
        4 CALL                             R0 1 1
        5 SETUPVAL                         R0 0
        6 GETIMPORT                        R1 K3 [Enum.AssetType]
        8 GETUPVAL                         R2 0
        9 GETTABLE                         R0 R1 R2
       10 JUMPIFEQKNIL                     R0 ; [+8]
       12 GETUPVAL                         R2 2
       13 GETUPVAL                         R3 0
       14 FASTCALL2                        TABLE_INSERT R2 R3 ; [+3]
       16 GETIMPORT                        R1 K6 [table.insert]
       18 CALL                             R1 2 0
       19 RETURN                           R0 0

PROTO_3:
        0 JUMPIFNOT                        R0 ; [+6]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["ASSET_TYPE_INFO"]
        4 LENGTH                           R1 R2
        5 JUMPIFEQKN                       R1 K1 [0] ; [+2]
        7 RETURN                           R0 0
        8 GETUPVAL                         R1 0
        9 NEWTABLE                         R2 0 9
       11 GETIMPORT                        R4 K5 [Enum.AssetType.Model]
       13 DUPTABLE                         R3 K11 [{["type"], ["isMarketplace"] = True, ["isBuyable"] = False}]
       14 SETTABLEKS                       R4 R3 K6 ["type"]
       16 GETIMPORT                        R5 K13 [Enum.AssetType.Decal]
       18 DUPTABLE                         R4 K11 [{["type"], ["isMarketplace"] = True, ["isBuyable"] = False}]
       19 SETTABLEKS                       R5 R4 K6 ["type"]
       21 GETIMPORT                        R6 K15 [Enum.AssetType.Mesh]
       23 DUPTABLE                         R5 K11 [{["type"], ["isMarketplace"] = True, ["isBuyable"] = False}]
       24 SETTABLEKS                       R6 R5 K6 ["type"]
       26 GETIMPORT                        R7 K17 [Enum.AssetType.MeshPart]
       28 DUPTABLE                         R6 K11 [{["type"], ["isMarketplace"] = True, ["isBuyable"] = False}]
       29 SETTABLEKS                       R7 R6 K6 ["type"]
       31 GETIMPORT                        R8 K19 [Enum.AssetType.Audio]
       33 DUPTABLE                         R7 K11 [{["type"], ["isMarketplace"] = True, ["isBuyable"] = False}]
       34 SETTABLEKS                       R8 R7 K6 ["type"]
       36 GETIMPORT                        R9 K21 [Enum.AssetType.Animation]
       38 DUPTABLE                         R8 K11 [{["type"], ["isMarketplace"] = True, ["isBuyable"] = False}]
       39 SETTABLEKS                       R9 R8 K6 ["type"]
       41 GETIMPORT                        R10 K23 [Enum.AssetType.Video]
       43 DUPTABLE                         R9 K11 [{["type"], ["isMarketplace"] = True, ["isBuyable"] = False}]
       44 SETTABLEKS                       R10 R9 K6 ["type"]
       46 GETIMPORT                        R11 K25 [Enum.AssetType.Plugin]
       48 DUPTABLE                         R10 K26 [{["type"], ["isMarketplace"] = True, ["isBuyable"] = True}]
       49 SETTABLEKS                       R11 R10 K6 ["type"]
       51 GETIMPORT                        R12 K28 [Enum.AssetType.Package]
       53 DUPTABLE                         R11 K11 [{["type"], ["isMarketplace"] = True, ["isBuyable"] = False}]
       54 SETTABLEKS                       R12 R11 K6 ["type"]
       56 SETLIST                          R2 R3 9 [1]
       58 SETTABLEKS                       R2 R1 K0 ["ASSET_TYPE_INFO"]
       60 GETUPVAL                         R1 1
       61 CALL                             R1 0 1
       62 JUMPIFNOT                        R1 ; [+13]
       63 GETUPVAL                         R2 0
       64 GETTABLEKS                       R2 R2 K0 ["ASSET_TYPE_INFO"]
       66 LOADN                            R3 3
       67 GETIMPORT                        R5 K30 [Enum.AssetType.Image]
       69 DUPTABLE                         R4 K11 [{["type"], ["isMarketplace"] = True, ["isBuyable"] = False}]
       70 SETTABLEKS                       R5 R4 K6 ["type"]
       72 FASTCALL                         TABLE_INSERT ; [+2]
       73 GETIMPORT                        R1 K33 [table.insert]
       75 CALL                             R1 3 0
       76 NEWTABLE                         R1 0 0
       78 GETUPVAL                         R2 2
       79 CALL                             R2 0 1
       80 JUMPIFNOT                        R2 ; [+17]
       81 GETIMPORT                        R2 K35 [ipairs]
       83 MOVE                             R3 R0
       84 CALL                             R2 1 3
       85 FORGPREP_INEXT                   R2
       86 NEWCLOSURE                       R8 P0
       87 CAPTURE                          REF R6
       88 CAPTURE                          UPVAL U0
       89 CAPTURE                          REF R1
       90 FASTPCALL                        pcall 1 ; [+2]
       91 GETIMPORT                        R7 K37 [pcall]
       93 CALL                             R7 1 1
       94 CLOSEUPVALS                      R6
       95 FORGLOOP                         R2 2 [inext] ; [-10]
       97 JUMP                             ; [+1]
       98 MOVE                             R1 R0
       99 GETIMPORT                        R2 K35 [ipairs]
      101 MOVE                             R3 R1
      102 CALL                             R2 1 3
      103 FORGPREP_INEXT                   R2
      104 GETUPVAL                         R7 2
      105 CALL                             R7 0 1
      106 JUMPIF                           R7 ; [+6]
      107 GETUPVAL                         R7 0
      108 GETTABLEKS                       R7 R7 K38 ["getNormalizedAssetString"]
      110 MOVE                             R8 R6
      111 CALL                             R7 1 1
      112 MOVE                             R6 R7
      113 GETIMPORT                        R8 K39 [Enum.AssetType]
      115 GETTABLE                         R7 R8 R6
      116 JUMPIFNOT                        R7 ; [+25]
      117 GETIMPORT                        R8 K41 [table.find]
      119 GETUPVAL                         R9 0
      120 GETTABLEKS                       R9 R9 K42 ["ASSET_TYPES_2D"]
      122 MOVE                             R10 R7
      123 CALL                             R8 2 1
      124 GETUPVAL                         R10 0
      125 GETTABLEKS                       R10 R10 K0 ["ASSET_TYPE_INFO"]
      127 NOT                              R12 R8
      128 DUPTABLE                         R11 K45 [{["type"], ["isCatalog"] = True, ["isUploadable"]}]
      129 SETTABLEKS                       R7 R11 K6 ["type"]
      131 JUMPIFEQKB                       R12 TRUE ; [+2]
      133 LOADB                            R13 0 +1
      134 LOADB                            R13 1
      135 SETTABLEKS                       R13 R11 K44 ["isUploadable"]
      137 FASTCALL2                        TABLE_INSERT R10 R11 ; [+3]
      139 GETIMPORT                        R9 K33 [table.insert]
      141 CALL                             R9 2 0
      142 FORGLOOP                         R2 2 [inext] ; [-39]
      144 GETIMPORT                        R2 K35 [ipairs]
      146 GETUPVAL                         R3 0
      147 GETTABLEKS                       R3 R3 K0 ["ASSET_TYPE_INFO"]
      149 CALL                             R2 1 3
      150 FORGPREP_INEXT                   R2
      151 GETIMPORT                        R8 K47 [next]
      153 MOVE                             R9 R6
      154 CALL                             R8 1 1
      155 JUMPIFNOTEQKNIL                  R8 ; [+2]
      157 LOADB                            R7 0 +1
      158 LOADB                            R7 1
      159 JUMPIFNOT                        R7 ; [+41]
      160 GETTABLEKS                       R8 R6 K43 ["isCatalog"]
      162 JUMPIFNOT                        R8 ; [+14]
      163 GETTABLEKS                       R8 R6 K7 ["isMarketplace"]
      165 JUMPIFNOT                        R8 ; [+11]
      166 GETIMPORT                        R8 K49 [error]
      168 GETTABLEKS                       R11 R6 K6 ["type"]
      170 FASTCALL1                        TOSTRING R11 ; [+2]
      171 GETIMPORT                        R10 K51 [tostring]
      173 CALL                             R10 1 1
      174 LOADK                            R11 K52 [" cannot be both a catalog and marketplace asset"]
      175 CONCAT                           R9 R10 R11
      176 CALL                             R8 1 0
      177 GETUPVAL                         R9 0
      178 GETTABLEKS                       R9 R9 K0 ["ASSET_TYPE_INFO"]
      180 GETTABLEKS                       R10 R6 K6 ["type"]
      182 GETTABLE                         R8 R9 R10
      183 JUMPIFNOT                        R8 ; [+11]
      184 GETIMPORT                        R8 K49 [error]
      186 LOADK                            R10 K53 ["AssetConfigConstants.ASSET_TYPE_INFO contains a duplicate of "]
      187 GETTABLEKS                       R12 R6 K6 ["type"]
      189 FASTCALL1                        TOSTRING R12 ; [+2]
      190 GETIMPORT                        R11 K51 [tostring]
      192 CALL                             R11 1 1
      193 CONCAT                           R9 R10 R11
      194 CALL                             R8 1 0
      195 GETUPVAL                         R8 0
      196 GETTABLEKS                       R8 R8 K0 ["ASSET_TYPE_INFO"]
      198 GETTABLEKS                       R9 R6 K6 ["type"]
      200 SETTABLE                         R6 R8 R9
      201 FORGLOOP                         R2 2 [inext] ; [-51]
      203 CLOSEUPVALS                      R1
      204 RETURN                           R0 0

PROTO_4:
        0 JUMPIFNOTEQKS                    R0 K0 ["Tshirt"] ; [+3]
        2 LOADK                            R1 K1 ["TShirt"]
        3 RETURN                           R1 1
        4 JUMPIFNOTEQKS                    R0 K2 ["TshirtAccessory"] ; [+3]
        6 LOADK                            R1 K3 ["TShirtAccessory"]
        7 RETURN                           R1 1
        8 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Name"]
        3 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["enumerate"]
       15 CALL                             R1 1 1
       16 GETTABLEKS                       R2 R0 K7 ["Src"]
       18 GETTABLEKS                       R2 R2 K8 ["Util"]
       20 GETIMPORT                        R3 K4 [require]
       22 GETTABLEKS                       R4 R0 K7 ["Src"]
       24 GETTABLEKS                       R4 R4 K9 ["Flags"]
       26 GETTABLEKS                       R4 R4 K10 ["getFFlagEnableAvatarBackgroundCatalogAsset"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K4 [require]
       31 GETTABLEKS                       R5 R0 K7 ["Src"]
       33 GETTABLEKS                       R5 R5 K9 ["Flags"]
       35 GETTABLEKS                       R5 R5 K11 ["getFFlagUsePublishMarketplaceActionType"]
       37 CALL                             R4 1 1
       38 GETIMPORT                        R5 K4 [require]
       40 GETTABLEKS                       R6 R0 K7 ["Src"]
       42 GETTABLEKS                       R6 R6 K9 ["Flags"]
       44 GETTABLEKS                       R6 R6 K12 ["getFFlagToolboxRemoveLegacyCatalogUpload"]
       46 CALL                             R5 1 1
       47 GETIMPORT                        R6 K4 [require]
       49 GETTABLEKS                       R7 R0 K7 ["Src"]
       51 GETTABLEKS                       R7 R7 K9 ["Flags"]
       53 GETTABLEKS                       R7 R7 K13 ["getFFlagToolboxEnableExtendedVersioning"]
       55 CALL                             R6 1 1
       56 GETIMPORT                        R7 K4 [require]
       58 GETTABLEKS                       R8 R2 K14 ["convertArrayToTable"]
       60 CALL                             R7 1 1
       61 NEWTABLE                         R8 64 0
       63 LOADN                            R9 1100
       64 SETTABLEKS                       R9 R8 K15 ["WIDTH"]
       66 LOADN                            R9 860
       67 SETTABLEKS                       R9 R8 K16 ["HEIGHT"]
       69 LOADN                            R9 900
       70 SETTABLEKS                       R9 R8 K17 ["MIN_WIDTH"]
       72 LOADN                            R9 500
       73 SETTABLEKS                       R9 R8 K18 ["MIN_HEIGHT"]
       75 LOADK                            R9 K19 ["https://en.help.roblox.com/hc/en-us/articles/115004647846-Roblox-Terms-of-Use"]
       76 SETTABLEKS                       R9 R8 K20 ["TERM_OF_USE_URL"]
       78 LOADK                            R9 K21 ["https://www.roblox.com/my/account#!/info"]
       79 SETTABLEKS                       R9 R8 K22 ["ACCOUNT_SETTING_URL"]
       81 LOADN                            R9 50
       82 SETTABLEKS                       R9 R8 K23 ["NAME_CHARACTER_LIMIT"]
       84 LOADN                            R9 1000
       85 SETTABLEKS                       R9 R8 K24 ["DESCRIPTION_CHARACTER_LIMIT"]
       87 LOADN                            R9 500
       88 SETTABLEKS                       R9 R8 K25 ["PACKAGE_NOTE_CHARACTER_LIMIT"]
       90 LOADK                            R9 K26 ["Rejected"]
       91 SETTABLEKS                       R9 R8 K27 ["MODERATION_STATE_REJECTED"]
       93 LOADN                            R9 180
       94 SETTABLEKS                       R9 R8 K28 ["TITLE_GUTTER_WIDTH"]
       96 GETIMPORT                        R9 K31 [UDim2.fromOffset]
       98 LOADN                            R10 150
       99 LOADN                            R11 200
      100 CALL                             R9 2 1
      101 SETTABLEKS                       R9 R8 K32 ["OverrideAssetItemSize"]
      103 MOVE                             R9 R7
      104 NEWTABLE                         R10 0 3
      106 LOADK                            R11 K33 ["ImagePicker"]
      107 LOADK                            R12 K34 ["Thumbnail"]
      108 LOADK                            R13 K35 ["ModelPreview"]
      109 SETLIST                          R10 R11 3 [1]
      111 CALL                             R9 1 1
      112 SETTABLEKS                       R9 R8 K36 ["PreviewTypes"]
      114 MOVE                             R9 R7
      115 NEWTABLE                         R10 0 5
      117 LOADK                            R11 K37 ["Sales"]
      118 LOADK                            R12 K38 ["General"]
      119 LOADK                            R13 K39 ["Versions"]
      120 LOADK                            R14 K40 ["Override"]
      121 LOADK                            R15 K41 ["Permissions"]
      122 SETLIST                          R10 R11 5 [1]
      124 CALL                             R9 1 1
      125 SETTABLEKS                       R9 R8 K42 ["SIDE_TABS"]
      127 MOVE                             R9 R7
      128 NEWTABLE                         R10 0 3
      130 LOADK                            R11 K43 ["Title"]
      131 LOADK                            R12 K44 ["Description"]
      132 LOADK                            R13 K45 ["Price"]
      133 SETLIST                          R10 R11 3 [1]
      135 CALL                             R9 1 1
      136 SETTABLEKS                       R9 R8 K46 ["FIELD_NAMES"]
      138 NEWTABLE                         R9 0 14
      140 DUPTABLE                         R10 K48 [{"name"}]
      141 GETIMPORT                        R11 K52 [Enum.Genre.All]
      143 GETTABLEKS                       R11 R11 K53 ["Name"]
      145 SETTABLEKS                       R11 R10 K47 ["name"]
      147 DUPTABLE                         R11 K48 [{"name"}]
      148 GETIMPORT                        R12 K55 [Enum.Genre.TownAndCity]
      150 GETTABLEKS                       R12 R12 K53 ["Name"]
      152 SETTABLEKS                       R12 R11 K47 ["name"]
      154 DUPTABLE                         R12 K48 [{"name"}]
      155 GETIMPORT                        R13 K57 [Enum.Genre.Fantasy]
      157 GETTABLEKS                       R13 R13 K53 ["Name"]
      159 SETTABLEKS                       R13 R12 K47 ["name"]
      161 DUPTABLE                         R13 K48 [{"name"}]
      162 GETIMPORT                        R14 K59 [Enum.Genre.SciFi]
      164 GETTABLEKS                       R14 R14 K53 ["Name"]
      166 SETTABLEKS                       R14 R13 K47 ["name"]
      168 DUPTABLE                         R14 K48 [{"name"}]
      169 GETIMPORT                        R15 K61 [Enum.Genre.Ninja]
      171 GETTABLEKS                       R15 R15 K53 ["Name"]
      173 SETTABLEKS                       R15 R14 K47 ["name"]
      175 DUPTABLE                         R15 K48 [{"name"}]
      176 GETIMPORT                        R16 K63 [Enum.Genre.Scary]
      178 GETTABLEKS                       R16 R16 K53 ["Name"]
      180 SETTABLEKS                       R16 R15 K47 ["name"]
      182 DUPTABLE                         R16 K48 [{"name"}]
      183 GETIMPORT                        R17 K65 [Enum.Genre.Pirate]
      185 GETTABLEKS                       R17 R17 K53 ["Name"]
      187 SETTABLEKS                       R17 R16 K47 ["name"]
      189 DUPTABLE                         R17 K48 [{"name"}]
      190 GETIMPORT                        R18 K67 [Enum.Genre.Adventure]
      192 GETTABLEKS                       R18 R18 K53 ["Name"]
      194 SETTABLEKS                       R18 R17 K47 ["name"]
      196 DUPTABLE                         R18 K48 [{"name"}]
      197 GETIMPORT                        R19 K69 [Enum.Genre.Sports]
      199 GETTABLEKS                       R19 R19 K53 ["Name"]
      201 SETTABLEKS                       R19 R18 K47 ["name"]
      203 DUPTABLE                         R19 K48 [{"name"}]
      204 GETIMPORT                        R20 K71 [Enum.Genre.Funny]
      206 GETTABLEKS                       R20 R20 K53 ["Name"]
      208 SETTABLEKS                       R20 R19 K47 ["name"]
      210 DUPTABLE                         R20 K48 [{"name"}]
      211 GETIMPORT                        R21 K73 [Enum.Genre.WildWest]
      213 GETTABLEKS                       R21 R21 K53 ["Name"]
      215 SETTABLEKS                       R21 R20 K47 ["name"]
      217 DUPTABLE                         R21 K48 [{"name"}]
      218 GETIMPORT                        R22 K75 [Enum.Genre.War]
      220 GETTABLEKS                       R22 R22 K53 ["Name"]
      222 SETTABLEKS                       R22 R21 K47 ["name"]
      224 DUPTABLE                         R22 K48 [{"name"}]
      225 GETIMPORT                        R23 K77 [Enum.Genre.SkatePark]
      227 GETTABLEKS                       R23 R23 K53 ["Name"]
      229 SETTABLEKS                       R23 R22 K47 ["name"]
      231 DUPTABLE                         R23 K48 [{"name"}]
      232 GETIMPORT                        R24 K79 [Enum.Genre.Tutorial]
      234 GETTABLEKS                       R24 R24 K53 ["Name"]
      236 SETTABLEKS                       R24 R23 K47 ["name"]
      238 SETLIST                          R9 R10 14 [1]
      240 SETTABLEKS                       R9 R8 K80 ["GENRE_TYPE"]
      242 MOVE                             R9 R7
      243 NEWTABLE                         R10 0 3
      245 LOADK                            R11 K81 ["EDIT_FLOW"]
      246 LOADK                            R12 K82 ["UPLOAD_FLOW"]
      247 LOADK                            R13 K83 ["DOWNLOAD_FLOW"]
      248 SETLIST                          R10 R11 3 [1]
      250 CALL                             R9 1 1
      251 SETTABLEKS                       R9 R8 K84 ["FLOW_TYPE"]
      253 MOVE                             R9 R7
      254 NEWTABLE                         R10 0 4
      256 LOADK                            R11 K85 ["ASSET_TYPE_SELECTION"]
      257 LOADK                            R12 K86 ["CONFIGURE_ASSET"]
      258 LOADK                            R13 K87 ["UPLOADING_ASSET"]
      259 LOADK                            R14 K88 ["UPLOAD_ASSET_RESULT"]
      260 SETLIST                          R10 R11 4 [1]
      262 CALL                             R9 1 1
      263 SETTABLEKS                       R9 R8 K89 ["SCREENS"]
      265 MOVE                             R9 R7
      266 NEWTABLE                         R10 0 8
      268 LOADK                            R11 K90 ["Unknown"]
      269 LOADK                            R12 K91 ["ReviewPending"]
      270 LOADK                            R13 K92 ["Moderated"]
      271 LOADK                            R14 K93 ["ReviewApproved"]
      272 LOADK                            R15 K94 ["OnSale"]
      273 LOADK                            R16 K95 ["OffSale"]
      274 LOADK                            R17 K96 ["DelayedRelease"]
      275 LOADK                            R18 K97 ["Free"]
      276 SETLIST                          R10 R11 8 [1]
      278 CALL                             R9 1 1
      279 SETTABLEKS                       R9 R8 K98 ["ASSET_STATUS"]
      281 MOVE                             R9 R7
      282 NEWTABLE                         R10 0 10
      284 LOADK                            R11 K99 ["AssetType"]
      285 LOADK                            R12 K100 ["Authorization"]
      286 LOADK                            R13 K101 ["Invalid"]
      287 LOADK                            R14 K102 ["KillSwitch"]
      288 LOADK                            R15 K103 ["Quota"]
      289 LOADK                            R16 K104 ["SafetyStatus"]
      290 LOADK                            R17 K105 ["SellerAccountNotOnboarded"]
      291 LOADK                            R18 K106 ["SellerAccountRestricted"]
      292 LOADK                            R19 K107 ["UnsupportedAssetOwner"]
      293 LOADK                            R20 K108 ["Verification"]
      294 SETLIST                          R10 R11 10 [1]
      296 CALL                             R9 1 1
      297 SETTABLEKS                       R9 R8 K109 ["RESTRICTION_TYPE"]
      299 MOVE                             R9 R7
      300 NEWTABLE                         R10 0 1
      302 LOADK                            R11 K94 ["OnSale"]
      303 SETLIST                          R10 R11 1 [1]
      305 CALL                             R9 1 1
      306 SETTABLEKS                       R9 R8 K110 ["SALES_STATUS_FOR_PRICE"]
      308 DUPCLOSURE                       R9 K111 [PROTO_0]
      309 DUPCLOSURE                       R10 K112 [PROTO_1]
      310 NEWTABLE                         R11 0 0
      312 SETTABLEKS                       R11 R8 K113 ["ASSET_TYPE_INFO"]
      314 NEWTABLE                         R11 0 3
      316 GETIMPORT                        R12 K115 [Enum.AssetType.TShirt]
      318 GETIMPORT                        R13 K117 [Enum.AssetType.Shirt]
      320 GETIMPORT                        R14 K119 [Enum.AssetType.Pants]
      322 SETLIST                          R11 R12 3 [1]
      324 SETTABLEKS                       R11 R8 K120 ["ASSET_TYPES_2D"]
      326 DUPCLOSURE                       R11 K121 [PROTO_3]
      327 CAPTURE                          VAL R8
      328 CAPTURE                          VAL R6
      329 CAPTURE                          VAL R4
      330 SETTABLEKS                       R11 R8 K122 ["populateAssetTypeInfoFromNetwork"]
      332 DUPCLOSURE                       R11 K123 [PROTO_4]
      333 SETTABLEKS                       R11 R8 K124 ["getNormalizedAssetString"]
      335 MOVE                             R11 R7
      336 NEWTABLE                         R12 0 3
      338 LOADK                            R13 K125 ["WhitelistedPlugins"]
      339 LOADK                            R14 K126 ["MyPlugins"]
      340 LOADK                            R15 K127 ["GroupPlugins"]
      341 SETLIST                          R12 R13 3 [1]
      343 CALL                             R11 1 1
      344 SETTABLEKS                       R11 R8 K128 ["developCategoryType"]
      346 MOVE                             R11 R7
      347 NEWTABLE                         R12 0 2
      349 LOADK                            R13 K129 ["MyPackages"]
      350 LOADK                            R14 K130 ["GroupPackages"]
      351 SETLIST                          R12 R13 2 [1]
      353 CALL                             R11 1 1
      354 SETTABLEKS                       R11 R8 K131 ["packagesCategoryType"]
      356 MOVE                             R11 R7
      357 NEWTABLE                         R12 0 9
      359 LOADK                            R13 K132 ["Asset"]
      360 LOADK                            R14 K133 ["Avatar"]
      361 LOADK                            R15 K134 ["AvatarHeadShot"]
      362 LOADK                            R16 K135 ["BadgeIcon"]
      363 LOADK                            R17 K136 ["BundleThumbnail"]
      364 LOADK                            R18 K137 ["GameIcon"]
      365 LOADK                            R19 K138 ["GamePass"]
      366 LOADK                            R20 K139 ["GroupIcon"]
      367 LOADK                            R21 K140 ["Outfit"]
      368 SETLIST                          R12 R13 9 [1]
      370 CALL                             R11 1 1
      371 SETTABLEKS                       R11 R8 K141 ["rbxThumbTypes"]
      373 DUPTABLE                         R11 K148 [{["AvatarHeadshotImageSize"] = 60, ["GroupIconImageSize"] = 150, ["AssetThumbnailSize"] = 420}]
      374 SETTABLEKS                       R11 R8 K149 ["rbxThumbSizes"]
      376 DUPTABLE                         R11 K160 [{["MaxThumbnails"] = 5, ["AspectRatioHeight"] = 9, ["AspectRatioWidth"] = 16, ["RecommendedHeight"] = 432, ["RecommendedWidth"] = 768}]
      377 SETTABLEKS                       R11 R8 K161 ["additionalImages"]
      379 NEWTABLE                         R11 0 3
      381 LOADK                            R12 K162 ["jpg"]
      382 LOADK                            R13 K163 ["jpeg"]
      383 LOADK                            R14 K164 ["png"]
      384 SETLIST                          R11 R12 3 [1]
      386 SETTABLEKS                       R11 R8 K165 ["IMAGE_TYPES"]
      388 LOADK                            R11 K166 ["Success"]
      389 SETTABLEKS                       R11 R8 K167 ["TAGS_SUGGESTION_SUCCESS"]
      391 LOADN                            R11 5
      392 SETTABLEKS                       R11 R8 K168 ["MAX_DISPLAY_SUGGESTIONS"]
      394 LOADN                            R11 10
      395 SETTABLEKS                       R11 R8 K169 ["MAX_FETCH_SUGGESTIONS"]
      397 MOVE                             R11 R5
      398 CALL                             R11 0 1
      399 JUMPIF                           R11 ; [+6]
      400 LOADK                            R11 K170 ["avatar_meshpart_accessory"]
      401 SETTABLEKS                       R11 R8 K171 ["AVATAR_MESHPART_ACCESSORY_FORMAT"]
      403 LOADK                            R11 K172 ["EA0A21C3-8388-4038-9BD5-92C8B1B7BF8E"]
      404 SETTABLEKS                       R11 R8 K173 ["MULTIPART_FORM_BOUNDARY"]
      406 LOADK                            R11 K174 ["OverrideAssetId"]
      407 SETTABLEKS                       R11 R8 K175 ["OVERRIDE_ASSET_ID"]
      409 DUPTABLE                         R11 K180 [{["Public"] = True, ["Private"] = False}]
      410 SETTABLEKS                       R11 R8 K181 ["SHARING_KEYS"]
      412 NEWTABLE                         R11 0 4
      414 LOADK                            R12 K182 ["Body"]
      415 LOADK                            R13 K183 ["DynamicHead"]
      416 LOADK                            R14 K184 ["Shoes"]
      417 LOADK                            R15 K185 ["AvatarAnimations"]
      418 SETLIST                          R11 R12 4 [1]
      420 NEWTABLE                         R12 0 0
      422 SETTABLEKS                       R12 R8 K186 ["UGCBundleTypes"]
      424 GETIMPORT                        R12 K188 [ipairs]
      426 MOVE                             R13 R11
      427 CALL                             R12 1 3
      428 FORGPREP_INEXT                   R12
      429 DUPTABLE                         R17 K190 [{"Name", "Value"}]
      430 SETTABLEKS                       R16 R17 K53 ["Name"]
      432 SETTABLEKS                       R15 R17 K189 ["Value"]
      434 GETTABLEKS                       R18 R8 K186 ["UGCBundleTypes"]
      436 SETTABLE                         R17 R18 R16
      437 NEWCLOSURE                       R18 P4
      438 CAPTURE                          VAL R17
      439 SETTABLEKS                       R18 R17 K191 ["rawValue"]
      441 FORGLOOP                         R12 2 [inext] ; [-13]
      443 DUPTABLE                         R12 K192 [{"Body", "DynamicHead", "Shoes", "AvatarAnimations"}]
      444 GETIMPORT                        R13 K195 [Enum.BundleType.BodyParts]
      446 SETTABLEKS                       R13 R12 K182 ["Body"]
      448 GETIMPORT                        R13 K196 [Enum.BundleType.DynamicHead]
      450 SETTABLEKS                       R13 R12 K183 ["DynamicHead"]
      452 GETIMPORT                        R13 K197 [Enum.BundleType.Shoes]
      454 SETTABLEKS                       R13 R12 K184 ["Shoes"]
      456 GETIMPORT                        R13 K199 [Enum.BundleType.Animations]
      458 SETTABLEKS                       R13 R12 K185 ["AvatarAnimations"]
      460 SETTABLEKS                       R12 R8 K200 ["UGC_BUNDLE_TYPE_TO_BUNDLE_TYPE"]
      462 NEWTABLE                         R12 4 0
      464 GETTABLEKS                       R13 R8 K186 ["UGCBundleTypes"]
      466 GETTABLEKS                       R13 R13 K182 ["Body"]
      468 GETTABLEKS                       R13 R13 K191 ["rawValue"]
      470 CALL                             R13 0 1
      471 GETTABLEKS                       R14 R8 K186 ["UGCBundleTypes"]
      473 GETTABLEKS                       R14 R14 K182 ["Body"]
      475 SETTABLE                         R14 R12 R13
      476 GETTABLEKS                       R13 R8 K186 ["UGCBundleTypes"]
      478 GETTABLEKS                       R13 R13 K183 ["DynamicHead"]
      480 GETTABLEKS                       R13 R13 K191 ["rawValue"]
      482 CALL                             R13 0 1
      483 GETTABLEKS                       R14 R8 K186 ["UGCBundleTypes"]
      485 GETTABLEKS                       R14 R14 K183 ["DynamicHead"]
      487 SETTABLE                         R14 R12 R13
      488 GETTABLEKS                       R13 R8 K186 ["UGCBundleTypes"]
      490 GETTABLEKS                       R13 R13 K184 ["Shoes"]
      492 GETTABLEKS                       R13 R13 K191 ["rawValue"]
      494 CALL                             R13 0 1
      495 GETTABLEKS                       R14 R8 K186 ["UGCBundleTypes"]
      497 GETTABLEKS                       R14 R14 K184 ["Shoes"]
      499 SETTABLE                         R14 R12 R13
      500 GETTABLEKS                       R13 R8 K186 ["UGCBundleTypes"]
      502 GETTABLEKS                       R13 R13 K185 ["AvatarAnimations"]
      504 GETTABLEKS                       R13 R13 K191 ["rawValue"]
      506 CALL                             R13 0 1
      507 GETTABLEKS                       R14 R8 K186 ["UGCBundleTypes"]
      509 GETTABLEKS                       R14 R14 K185 ["AvatarAnimations"]
      511 SETTABLE                         R14 R12 R13
      512 SETTABLEKS                       R12 R8 K201 ["UGCBundleTypeStringToEnumeration"]
      514 NEWTABLE                         R12 32 0
      516 GETIMPORT                        R13 K202 [Enum.AssetType.DynamicHead]
      518 SETTABLEKS                       R13 R12 K183 ["DynamicHead"]
      520 GETIMPORT                        R13 K204 [Enum.AssetType.LeftArm]
      522 SETTABLEKS                       R13 R12 K203 ["LeftArm"]
      524 GETIMPORT                        R13 K206 [Enum.AssetType.LeftLeg]
      526 SETTABLEKS                       R13 R12 K205 ["LeftLeg"]
      528 GETIMPORT                        R13 K208 [Enum.AssetType.RightArm]
      530 SETTABLEKS                       R13 R12 K207 ["RightArm"]
      532 GETIMPORT                        R13 K210 [Enum.AssetType.RightLeg]
      534 SETTABLEKS                       R13 R12 K209 ["RightLeg"]
      536 GETIMPORT                        R13 K212 [Enum.AssetType.Torso]
      538 SETTABLEKS                       R13 R12 K211 ["Torso"]
      540 GETIMPORT                        R13 K214 [Enum.AssetType.EyebrowAccessory]
      542 SETTABLEKS                       R13 R12 K213 ["EyebrowAccessory"]
      544 GETIMPORT                        R13 K216 [Enum.AssetType.EyelashAccessory]
      546 SETTABLEKS                       R13 R12 K215 ["EyelashAccessory"]
      548 GETIMPORT                        R13 K218 [Enum.AssetType.HairAccessory]
      550 SETTABLEKS                       R13 R12 K217 ["HairAccessory"]
      552 GETIMPORT                        R13 K220 [Enum.AssetType.LeftShoeAccessory]
      554 SETTABLEKS                       R13 R12 K219 ["LeftShoeAccessory"]
      556 GETIMPORT                        R13 K222 [Enum.AssetType.RightShoeAccessory]
      558 SETTABLEKS                       R13 R12 K221 ["RightShoeAccessory"]
      560 GETIMPORT                        R13 K224 [Enum.AssetType.ClimbAnimation]
      562 SETTABLEKS                       R13 R12 K223 ["ClimbAnimation"]
      564 GETIMPORT                        R13 K226 [Enum.AssetType.FallAnimation]
      566 SETTABLEKS                       R13 R12 K225 ["FallAnimation"]
      568 GETIMPORT                        R13 K228 [Enum.AssetType.IdleAnimation]
      570 SETTABLEKS                       R13 R12 K227 ["IdleAnimation"]
      572 GETIMPORT                        R13 K230 [Enum.AssetType.JumpAnimation]
      574 SETTABLEKS                       R13 R12 K229 ["JumpAnimation"]
      576 GETIMPORT                        R13 K232 [Enum.AssetType.RunAnimation]
      578 SETTABLEKS                       R13 R12 K231 ["RunAnimation"]
      580 GETIMPORT                        R13 K234 [Enum.AssetType.SwimAnimation]
      582 SETTABLEKS                       R13 R12 K233 ["SwimAnimation"]
      584 GETIMPORT                        R13 K236 [Enum.AssetType.WalkAnimation]
      586 SETTABLEKS                       R13 R12 K235 ["WalkAnimation"]
      588 SETTABLEKS                       R12 R8 K237 ["AllowedAssetStringsMetadataToAssetTypeMap"]
      590 DUPTABLE                         R12 K253 [{["Head"] = "Head", ["UpperTorso"] = "UpperTorso", ["LowerTorso"] = "LowerTorso", ["LeftUpperLeg"] = "LeftUpperLeg", ["LeftLowerLeg"] = "LeftLowerLeg", ["LeftHand"] = "LeftHand", ["RightUpperArm"] = "RightUpperArm", ["RightLowerArm"] = "RightLowerArm", ["RightHand"] = "RightHand", ["LeftUpperArm"] = "LeftUpperArm", ["LeftLowerArm"] = "LeftLowerArm", ["LeftFoot"] = "LeftFoot", ["RightUpperLeg"] = "RightUpperLeg", ["RightLowerLeg"] = "RightLowerLeg", ["RightFoot"] = "RightFoot", ["EyebrowAccessory"] = "EyebrowAccessory", ["EyelashAccessory"] = "EyelashAccessory", ["HairAccessory"] = "HairAccessory"}]
      591 SETTABLEKS                       R12 R8 K254 ["UGC_BODY_PARTS"]
      593 DUPTABLE                         R12 K255 [{["LeftShoeAccessory"] = "LeftShoeAccessory", ["RightShoeAccessory"] = "RightShoeAccessory"}]
      594 SETTABLEKS                       R12 R8 K256 ["UGC_BUNDLE_PARTS"]
      596 NEWTABLE                         R12 32 0
      598 GETTABLEKS                       R13 R8 K254 ["UGC_BODY_PARTS"]
      600 GETTABLEKS                       R13 R13 K238 ["Head"]
      602 GETIMPORT                        R14 K202 [Enum.AssetType.DynamicHead]
      604 SETTABLE                         R14 R12 R13
      605 GETTABLEKS                       R13 R8 K254 ["UGC_BODY_PARTS"]
      607 GETTABLEKS                       R13 R13 K239 ["UpperTorso"]
      609 GETIMPORT                        R14 K212 [Enum.AssetType.Torso]
      611 SETTABLE                         R14 R12 R13
      612 GETTABLEKS                       R13 R8 K254 ["UGC_BODY_PARTS"]
      614 GETTABLEKS                       R13 R13 K240 ["LowerTorso"]
      616 GETIMPORT                        R14 K212 [Enum.AssetType.Torso]
      618 SETTABLE                         R14 R12 R13
      619 GETTABLEKS                       R13 R8 K254 ["UGC_BODY_PARTS"]
      621 GETTABLEKS                       R13 R13 K247 ["LeftUpperArm"]
      623 GETIMPORT                        R14 K204 [Enum.AssetType.LeftArm]
      625 SETTABLE                         R14 R12 R13
      626 GETTABLEKS                       R13 R8 K254 ["UGC_BODY_PARTS"]
      628 GETTABLEKS                       R13 R13 K248 ["LeftLowerArm"]
      630 GETIMPORT                        R14 K204 [Enum.AssetType.LeftArm]
      632 SETTABLE                         R14 R12 R13
      633 GETTABLEKS                       R13 R8 K254 ["UGC_BODY_PARTS"]
      635 GETTABLEKS                       R13 R13 K243 ["LeftHand"]
      637 GETIMPORT                        R14 K204 [Enum.AssetType.LeftArm]
      639 SETTABLE                         R14 R12 R13
      640 GETTABLEKS                       R13 R8 K254 ["UGC_BODY_PARTS"]
      642 GETTABLEKS                       R13 R13 K244 ["RightUpperArm"]
      644 GETIMPORT                        R14 K208 [Enum.AssetType.RightArm]
      646 SETTABLE                         R14 R12 R13
      647 GETTABLEKS                       R13 R8 K254 ["UGC_BODY_PARTS"]
      649 GETTABLEKS                       R13 R13 K245 ["RightLowerArm"]
      651 GETIMPORT                        R14 K208 [Enum.AssetType.RightArm]
      653 SETTABLE                         R14 R12 R13
      654 GETTABLEKS                       R13 R8 K254 ["UGC_BODY_PARTS"]
      656 GETTABLEKS                       R13 R13 K246 ["RightHand"]
      658 GETIMPORT                        R14 K208 [Enum.AssetType.RightArm]
      660 SETTABLE                         R14 R12 R13
      661 GETTABLEKS                       R13 R8 K254 ["UGC_BODY_PARTS"]
      663 GETTABLEKS                       R13 R13 K241 ["LeftUpperLeg"]
      665 GETIMPORT                        R14 K206 [Enum.AssetType.LeftLeg]
      667 SETTABLE                         R14 R12 R13
      668 GETTABLEKS                       R13 R8 K254 ["UGC_BODY_PARTS"]
      670 GETTABLEKS                       R13 R13 K242 ["LeftLowerLeg"]
      672 GETIMPORT                        R14 K206 [Enum.AssetType.LeftLeg]
      674 SETTABLE                         R14 R12 R13
      675 GETTABLEKS                       R13 R8 K254 ["UGC_BODY_PARTS"]
      677 GETTABLEKS                       R13 R13 K249 ["LeftFoot"]
      679 GETIMPORT                        R14 K206 [Enum.AssetType.LeftLeg]
      681 SETTABLE                         R14 R12 R13
      682 GETTABLEKS                       R13 R8 K254 ["UGC_BODY_PARTS"]
      684 GETTABLEKS                       R13 R13 K250 ["RightUpperLeg"]
      686 GETIMPORT                        R14 K210 [Enum.AssetType.RightLeg]
      688 SETTABLE                         R14 R12 R13
      689 GETTABLEKS                       R13 R8 K254 ["UGC_BODY_PARTS"]
      691 GETTABLEKS                       R13 R13 K251 ["RightLowerLeg"]
      693 GETIMPORT                        R14 K210 [Enum.AssetType.RightLeg]
      695 SETTABLE                         R14 R12 R13
      696 GETTABLEKS                       R13 R8 K254 ["UGC_BODY_PARTS"]
      698 GETTABLEKS                       R13 R13 K252 ["RightFoot"]
      700 GETIMPORT                        R14 K210 [Enum.AssetType.RightLeg]
      702 SETTABLE                         R14 R12 R13
      703 GETTABLEKS                       R13 R8 K254 ["UGC_BODY_PARTS"]
      705 GETTABLEKS                       R13 R13 K213 ["EyebrowAccessory"]
      707 GETIMPORT                        R14 K214 [Enum.AssetType.EyebrowAccessory]
      709 SETTABLE                         R14 R12 R13
      710 GETTABLEKS                       R13 R8 K254 ["UGC_BODY_PARTS"]
      712 GETTABLEKS                       R13 R13 K215 ["EyelashAccessory"]
      714 GETIMPORT                        R14 K216 [Enum.AssetType.EyelashAccessory]
      716 SETTABLE                         R14 R12 R13
      717 GETTABLEKS                       R13 R8 K254 ["UGC_BODY_PARTS"]
      719 GETTABLEKS                       R13 R13 K217 ["HairAccessory"]
      721 GETIMPORT                        R14 K218 [Enum.AssetType.HairAccessory]
      723 SETTABLE                         R14 R12 R13
      724 SETTABLEKS                       R12 R8 K257 ["UGC_BODY_PART_NAMES_TO_ASSET_TYPE"]
      726 NEWTABLE                         R12 2 0
      728 GETTABLEKS                       R13 R8 K256 ["UGC_BUNDLE_PARTS"]
      730 GETTABLEKS                       R13 R13 K219 ["LeftShoeAccessory"]
      732 GETIMPORT                        R14 K220 [Enum.AssetType.LeftShoeAccessory]
      734 SETTABLE                         R14 R12 R13
      735 GETTABLEKS                       R13 R8 K256 ["UGC_BUNDLE_PARTS"]
      737 GETTABLEKS                       R13 R13 K221 ["RightShoeAccessory"]
      739 GETIMPORT                        R14 K222 [Enum.AssetType.RightShoeAccessory]
      741 SETTABLE                         R14 R12 R13
      742 SETTABLEKS                       R12 R8 K258 ["UGC_BUNDLE_PART_NAMES_TO_ASSET_TYPE"]
      744 DUPTABLE                         R12 K259 [{["ClimbAnimation"] = "ClimbAnimation", ["FallAnimation"] = "FallAnimation", ["IdleAnimation"] = "IdleAnimation", ["JumpAnimation"] = "JumpAnimation", ["RunAnimation"] = "RunAnimation", ["SwimAnimation"] = "SwimAnimation", ["WalkAnimation"] = "WalkAnimation"}]
      745 SETTABLEKS                       R12 R8 K260 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      747 NEWTABLE                         R12 8 0
      749 GETTABLEKS                       R13 R8 K260 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      751 GETTABLEKS                       R13 R13 K223 ["ClimbAnimation"]
      753 GETIMPORT                        R14 K224 [Enum.AssetType.ClimbAnimation]
      755 SETTABLE                         R14 R12 R13
      756 GETTABLEKS                       R13 R8 K260 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      758 GETTABLEKS                       R13 R13 K225 ["FallAnimation"]
      760 GETIMPORT                        R14 K226 [Enum.AssetType.FallAnimation]
      762 SETTABLE                         R14 R12 R13
      763 GETTABLEKS                       R13 R8 K260 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      765 GETTABLEKS                       R13 R13 K227 ["IdleAnimation"]
      767 GETIMPORT                        R14 K228 [Enum.AssetType.IdleAnimation]
      769 SETTABLE                         R14 R12 R13
      770 GETTABLEKS                       R13 R8 K260 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      772 GETTABLEKS                       R13 R13 K229 ["JumpAnimation"]
      774 GETIMPORT                        R14 K230 [Enum.AssetType.JumpAnimation]
      776 SETTABLE                         R14 R12 R13
      777 GETTABLEKS                       R13 R8 K260 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      779 GETTABLEKS                       R13 R13 K231 ["RunAnimation"]
      781 GETIMPORT                        R14 K232 [Enum.AssetType.RunAnimation]
      783 SETTABLE                         R14 R12 R13
      784 GETTABLEKS                       R13 R8 K260 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      786 GETTABLEKS                       R13 R13 K233 ["SwimAnimation"]
      788 GETIMPORT                        R14 K234 [Enum.AssetType.SwimAnimation]
      790 SETTABLE                         R14 R12 R13
      791 GETTABLEKS                       R13 R8 K260 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      793 GETTABLEKS                       R13 R13 K235 ["WalkAnimation"]
      795 GETIMPORT                        R14 K236 [Enum.AssetType.WalkAnimation]
      797 SETTABLE                         R14 R12 R13
      798 SETTABLEKS                       R12 R8 K261 ["UGC_AVATAR_ANIMATIONS_PART_NAMES_TO_ASSET_TYPE"]
      800 DUPTABLE                         R12 K262 [{"ClimbAnimation", "FallAnimation", "IdleAnimation", "JumpAnimation", "RunAnimation", "SwimAnimation", "WalkAnimation"}]
      801 NEWTABLE                         R13 0 1
      803 LOADK                            R14 K263 ["climb"]
      804 SETLIST                          R13 R14 1 [1]
      806 SETTABLEKS                       R13 R12 K223 ["ClimbAnimation"]
      808 NEWTABLE                         R13 0 1
      810 LOADK                            R14 K264 ["fall"]
      811 SETLIST                          R13 R14 1 [1]
      813 SETTABLEKS                       R13 R12 K225 ["FallAnimation"]
      815 NEWTABLE                         R13 0 1
      817 LOADK                            R14 K265 ["idle"]
      818 SETLIST                          R13 R14 1 [1]
      820 SETTABLEKS                       R13 R12 K227 ["IdleAnimation"]
      822 NEWTABLE                         R13 0 1
      824 LOADK                            R14 K266 ["jump"]
      825 SETLIST                          R13 R14 1 [1]
      827 SETTABLEKS                       R13 R12 K229 ["JumpAnimation"]
      829 NEWTABLE                         R13 0 1
      831 LOADK                            R14 K267 ["run"]
      832 SETLIST                          R13 R14 1 [1]
      834 SETTABLEKS                       R13 R12 K231 ["RunAnimation"]
      836 NEWTABLE                         R13 0 2
      838 LOADK                            R14 K268 ["swim"]
      839 LOADK                            R15 K269 ["swimidle"]
      840 SETLIST                          R13 R14 2 [1]
      842 SETTABLEKS                       R13 R12 K233 ["SwimAnimation"]
      844 NEWTABLE                         R13 0 1
      846 LOADK                            R14 K270 ["walk"]
      847 SETLIST                          R13 R14 1 [1]
      849 SETTABLEKS                       R13 R12 K235 ["WalkAnimation"]
      851 SETTABLEKS                       R12 R8 K271 ["AVATAR_ANIMATION_SUB_NAMES"]
      853 DUPTABLE                         R12 K262 [{"ClimbAnimation", "FallAnimation", "IdleAnimation", "JumpAnimation", "RunAnimation", "SwimAnimation", "WalkAnimation"}]
      854 DUPTABLE                         R13 K273 [{["climb"] = "ClimbAnim"}]
      855 SETTABLEKS                       R13 R12 K223 ["ClimbAnimation"]
      857 DUPTABLE                         R13 K275 [{["fall"] = "FallAnim"}]
      858 SETTABLEKS                       R13 R12 K225 ["FallAnimation"]
      860 DUPTABLE                         R13 K277 [{["idle"] = }]
      861 SETTABLEKS                       R13 R12 K227 ["IdleAnimation"]
      863 DUPTABLE                         R13 K279 [{["jump"] = "JumpAnim"}]
      864 SETTABLEKS                       R13 R12 K229 ["JumpAnimation"]
      866 DUPTABLE                         R13 K281 [{["run"] = "RunAnim"}]
      867 SETTABLEKS                       R13 R12 K231 ["RunAnimation"]
      869 DUPTABLE                         R13 K284 [{["swim"] = "SwimAnim", ["swimidle"] = "SwimIdleAnim"}]
      870 SETTABLEKS                       R13 R12 K233 ["SwimAnimation"]
      872 DUPTABLE                         R13 K286 [{["walk"] = "WalkAnim"}]
      873 SETTABLEKS                       R13 R12 K235 ["WalkAnimation"]
      875 SETTABLEKS                       R12 R8 K287 ["AVATAR_ANIMATION_INSTANCE_NAMES"]
      877 DUPTABLE                         R12 K291 [{["Classic"] = "Classic", ["ProportionsNormal"] = "ProportionsNormal", ["ProportionsSlender"] = "ProportionsSlender", ["Unknown"] = "Unknown"}]
      878 SETTABLEKS                       R12 R8 K292 ["BodyScaleTypes"]
      880 DUPTABLE                         R12 K293 [{"Classic", "ProportionsNormal", "ProportionsSlender"}]
      881 DUPTABLE                         R13 K301 [{["height"] = 1, ["width"] = 1, ["head"] = 1, ["proportion"] = 0, ["bodyType"] = 0}]
      882 SETTABLEKS                       R13 R12 K288 ["Classic"]
      884 DUPTABLE                         R13 K302 [{["height"] = 1, ["width"] = 1, ["head"] = 1, ["proportion"] = 0, ["bodyType"] = 1}]
      885 SETTABLEKS                       R13 R12 K289 ["ProportionsNormal"]
      887 DUPTABLE                         R13 K303 [{["height"] = 1, ["width"] = 1, ["head"] = 1, ["proportion"] = 1, ["bodyType"] = 1}]
      888 SETTABLEKS                       R13 R12 K290 ["ProportionsSlender"]
      890 SETTABLEKS                       R12 R8 K304 ["BodyScaleDefaults"]
      892 DUPTABLE                         R12 K310 [{["height"] = "BodyHeightScale", ["width"] = "BodyWidthScale", ["head"] = "HeadScale", ["bodyType"] = "BodyTypeScale", ["proportion"] = "BodyProportionScale"}]
      893 SETTABLEKS                       R12 R8 K311 ["bodyScaleNameToString"]
      895 DUPTABLE                         R12 K321 [{["NONE"] = "None", ["BEGIN"] = "Begin", ["VALIDATING"] = "Validating", ["SUCCESS"] = "Success", ["FAILURE"] = "Failure"}]
      896 SETTABLEKS                       R12 R8 K322 ["VALIDATION_STATE"]
      898 NEWTABLE                         R12 0 2
      900 LOADK                            R13 K323 ["rbxassetid://"]
      901 LOADK                            R14 K324 ["https://assetdelivery"]
      902 SETLIST                          R12 R13 2 [1]
      904 SETTABLEKS                       R12 R8 K325 ["assetIdStringPatterns"]
      906 NEWTABLE                         R12 0 10
      908 GETIMPORT                        R13 K202 [Enum.AssetType.DynamicHead]
      910 GETIMPORT                        R14 K214 [Enum.AssetType.EyebrowAccessory]
      912 GETIMPORT                        R15 K216 [Enum.AssetType.EyelashAccessory]
      914 GETIMPORT                        R16 K204 [Enum.AssetType.LeftArm]
      916 GETIMPORT                        R17 K206 [Enum.AssetType.LeftLeg]
      918 GETIMPORT                        R18 K220 [Enum.AssetType.LeftShoeAccessory]
      920 GETIMPORT                        R19 K208 [Enum.AssetType.RightArm]
      922 GETIMPORT                        R20 K210 [Enum.AssetType.RightLeg]
      924 GETIMPORT                        R21 K222 [Enum.AssetType.RightShoeAccessory]
      926 GETIMPORT                        R22 K212 [Enum.AssetType.Torso]
      928 SETLIST                          R12 R13 10 [1]
      930 SETTABLEKS                       R12 R8 K326 ["BODY_PARTS"]
      932 NEWTABLE                         R12 0 9
      934 GETIMPORT                        R13 K202 [Enum.AssetType.DynamicHead]
      936 GETIMPORT                        R14 K212 [Enum.AssetType.Torso]
      938 GETIMPORT                        R15 K204 [Enum.AssetType.LeftArm]
      940 GETIMPORT                        R16 K208 [Enum.AssetType.RightArm]
      942 GETIMPORT                        R17 K206 [Enum.AssetType.LeftLeg]
      944 GETIMPORT                        R18 K210 [Enum.AssetType.RightLeg]
      946 GETIMPORT                        R19 K218 [Enum.AssetType.HairAccessory]
      948 GETIMPORT                        R20 K214 [Enum.AssetType.EyebrowAccessory]
      950 GETIMPORT                        R21 K216 [Enum.AssetType.EyelashAccessory]
      952 SETLIST                          R12 R13 9 [1]
      954 SETTABLEKS                       R12 R8 K327 ["VAAS_SORTED_ASSET_TYPES"]
      956 NEWTABLE                         R12 0 7
      958 GETIMPORT                        R13 K224 [Enum.AssetType.ClimbAnimation]
      960 GETIMPORT                        R14 K226 [Enum.AssetType.FallAnimation]
      962 GETIMPORT                        R15 K228 [Enum.AssetType.IdleAnimation]
      964 GETIMPORT                        R16 K230 [Enum.AssetType.JumpAnimation]
      966 GETIMPORT                        R17 K232 [Enum.AssetType.RunAnimation]
      968 GETIMPORT                        R18 K234 [Enum.AssetType.SwimAnimation]
      970 GETIMPORT                        R19 K236 [Enum.AssetType.WalkAnimation]
      972 SETLIST                          R12 R13 7 [1]
      974 SETTABLEKS                       R12 R8 K328 ["ANIMATION_ASSET_TYPES_IN_DISPLAY_ORDER"]
      976 NEWTABLE                         R12 0 5
      978 GETIMPORT                        R13 K214 [Enum.AssetType.EyebrowAccessory]
      980 GETIMPORT                        R14 K216 [Enum.AssetType.EyelashAccessory]
      982 GETIMPORT                        R15 K330 [Enum.AssetType.FaceMakeup]
      984 GETIMPORT                        R16 K332 [Enum.AssetType.LipMakeup]
      986 GETIMPORT                        R17 K334 [Enum.AssetType.EyeMakeup]
      988 SETLIST                          R12 R13 5 [1]
      990 SETTABLEKS                       R12 R8 K335 ["MAKEUP_ASSET_TYPES"]
      992 NEWTABLE                         R12 0 20
      994 GETIMPORT                        R13 K337 [Enum.AssetType.Hat]
      996 GETIMPORT                        R14 K218 [Enum.AssetType.HairAccessory]
      998 GETIMPORT                        R15 K339 [Enum.AssetType.FaceAccessory]
     1000 GETIMPORT                        R16 K341 [Enum.AssetType.NeckAccessory]
     1002 GETIMPORT                        R17 K343 [Enum.AssetType.ShoulderAccessory]
     1004 GETIMPORT                        R18 K345 [Enum.AssetType.FrontAccessory]
     1006 GETIMPORT                        R19 K347 [Enum.AssetType.BackAccessory]
     1008 GETIMPORT                        R20 K349 [Enum.AssetType.WaistAccessory]
     1010 GETIMPORT                        R21 K351 [Enum.AssetType.TShirtAccessory]
     1012 GETIMPORT                        R22 K353 [Enum.AssetType.ShirtAccessory]
     1014 GETIMPORT                        R23 K355 [Enum.AssetType.PantsAccessory]
     1016 GETIMPORT                        R24 K357 [Enum.AssetType.JacketAccessory]
     1018 GETIMPORT                        R25 K359 [Enum.AssetType.SweaterAccessory]
     1020 GETIMPORT                        R26 K361 [Enum.AssetType.ShortsAccessory]
     1022 GETIMPORT                        R27 K363 [Enum.AssetType.DressSkirtAccessory]
     1024 GETIMPORT                        R28 K214 [Enum.AssetType.EyebrowAccessory]
     1026 SETLIST                          R12 R13 16 [1]
     1028 GETIMPORT                        R13 K216 [Enum.AssetType.EyelashAccessory]
     1030 GETIMPORT                        R14 K330 [Enum.AssetType.FaceMakeup]
     1032 GETIMPORT                        R15 K332 [Enum.AssetType.LipMakeup]
     1034 GETIMPORT                        R16 K334 [Enum.AssetType.EyeMakeup]
     1036 SETLIST                          R12 R13 4 [17]
     1038 SETTABLEKS                       R12 R8 K364 ["AVATAR_ITEM_UPDATE_ASSET_TYPES"]
     1040 MOVE                             R12 R3
     1041 CALL                             R12 0 1
     1042 JUMPIFNOT                        R12 ; [+9]
     1043 GETTABLEKS                       R13 R8 K120 ["ASSET_TYPES_2D"]
     1045 GETIMPORT                        R14 K366 [Enum.AssetType.AvatarBackground]
     1047 FASTCALL2                        TABLE_INSERT R13 R14 ; [+3]
     1049 GETIMPORT                        R12 K369 [table.insert]
     1051 CALL                             R12 2 0
     1052 RETURN                           R8 1
