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
       22 GETTABLEKS                       R4 R2 K9 ["SharedFlags"]
       24 GETTABLEKS                       R4 R4 K10 ["getFFlagEnableUGCBundleUploadBodyScale"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K4 [require]
       29 GETTABLEKS                       R5 R0 K7 ["Src"]
       31 GETTABLEKS                       R5 R5 K11 ["Flags"]
       33 GETTABLEKS                       R5 R5 K12 ["getFFlagEnableAvatarBackgroundCatalogAsset"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K4 [require]
       38 GETTABLEKS                       R6 R0 K7 ["Src"]
       40 GETTABLEKS                       R6 R6 K11 ["Flags"]
       42 GETTABLEKS                       R6 R6 K13 ["getFFlagUsePublishMarketplaceActionType"]
       44 CALL                             R5 1 1
       45 GETIMPORT                        R6 K4 [require]
       47 GETTABLEKS                       R7 R0 K7 ["Src"]
       49 GETTABLEKS                       R7 R7 K11 ["Flags"]
       51 GETTABLEKS                       R7 R7 K14 ["getFFlagToolboxRemoveLegacyCatalogUpload"]
       53 CALL                             R6 1 1
       54 GETIMPORT                        R7 K4 [require]
       56 GETTABLEKS                       R8 R0 K7 ["Src"]
       58 GETTABLEKS                       R8 R8 K11 ["Flags"]
       60 GETTABLEKS                       R8 R8 K15 ["getFFlagToolboxEnableExtendedVersioning"]
       62 CALL                             R7 1 1
       63 GETIMPORT                        R8 K4 [require]
       65 GETTABLEKS                       R9 R2 K16 ["convertArrayToTable"]
       67 CALL                             R8 1 1
       68 NEWTABLE                         R9 64 0
       70 LOADN                            R10 1100
       71 SETTABLEKS                       R10 R9 K17 ["WIDTH"]
       73 LOADN                            R10 860
       74 SETTABLEKS                       R10 R9 K18 ["HEIGHT"]
       76 LOADN                            R10 900
       77 SETTABLEKS                       R10 R9 K19 ["MIN_WIDTH"]
       79 LOADN                            R10 500
       80 SETTABLEKS                       R10 R9 K20 ["MIN_HEIGHT"]
       82 LOADK                            R10 K21 ["https://en.help.roblox.com/hc/en-us/articles/115004647846-Roblox-Terms-of-Use"]
       83 SETTABLEKS                       R10 R9 K22 ["TERM_OF_USE_URL"]
       85 LOADK                            R10 K23 ["https://www.roblox.com/my/account#!/info"]
       86 SETTABLEKS                       R10 R9 K24 ["ACCOUNT_SETTING_URL"]
       88 LOADN                            R10 50
       89 SETTABLEKS                       R10 R9 K25 ["NAME_CHARACTER_LIMIT"]
       91 LOADN                            R10 1000
       92 SETTABLEKS                       R10 R9 K26 ["DESCRIPTION_CHARACTER_LIMIT"]
       94 LOADN                            R10 500
       95 SETTABLEKS                       R10 R9 K27 ["PACKAGE_NOTE_CHARACTER_LIMIT"]
       97 LOADK                            R10 K28 ["Rejected"]
       98 SETTABLEKS                       R10 R9 K29 ["MODERATION_STATE_REJECTED"]
      100 LOADN                            R10 180
      101 SETTABLEKS                       R10 R9 K30 ["TITLE_GUTTER_WIDTH"]
      103 GETIMPORT                        R10 K33 [UDim2.fromOffset]
      105 LOADN                            R11 150
      106 LOADN                            R12 200
      107 CALL                             R10 2 1
      108 SETTABLEKS                       R10 R9 K34 ["OverrideAssetItemSize"]
      110 MOVE                             R10 R8
      111 NEWTABLE                         R11 0 3
      113 LOADK                            R12 K35 ["ImagePicker"]
      114 LOADK                            R13 K36 ["Thumbnail"]
      115 LOADK                            R14 K37 ["ModelPreview"]
      116 SETLIST                          R11 R12 3 [1]
      118 CALL                             R10 1 1
      119 SETTABLEKS                       R10 R9 K38 ["PreviewTypes"]
      121 MOVE                             R10 R8
      122 NEWTABLE                         R11 0 5
      124 LOADK                            R12 K39 ["Sales"]
      125 LOADK                            R13 K40 ["General"]
      126 LOADK                            R14 K41 ["Versions"]
      127 LOADK                            R15 K42 ["Override"]
      128 LOADK                            R16 K43 ["Permissions"]
      129 SETLIST                          R11 R12 5 [1]
      131 CALL                             R10 1 1
      132 SETTABLEKS                       R10 R9 K44 ["SIDE_TABS"]
      134 MOVE                             R10 R8
      135 NEWTABLE                         R11 0 3
      137 LOADK                            R12 K45 ["Title"]
      138 LOADK                            R13 K46 ["Description"]
      139 LOADK                            R14 K47 ["Price"]
      140 SETLIST                          R11 R12 3 [1]
      142 CALL                             R10 1 1
      143 SETTABLEKS                       R10 R9 K48 ["FIELD_NAMES"]
      145 NEWTABLE                         R10 0 14
      147 DUPTABLE                         R11 K50 [{"name"}]
      148 GETIMPORT                        R12 K54 [Enum.Genre.All]
      150 GETTABLEKS                       R12 R12 K55 ["Name"]
      152 SETTABLEKS                       R12 R11 K49 ["name"]
      154 DUPTABLE                         R12 K50 [{"name"}]
      155 GETIMPORT                        R13 K57 [Enum.Genre.TownAndCity]
      157 GETTABLEKS                       R13 R13 K55 ["Name"]
      159 SETTABLEKS                       R13 R12 K49 ["name"]
      161 DUPTABLE                         R13 K50 [{"name"}]
      162 GETIMPORT                        R14 K59 [Enum.Genre.Fantasy]
      164 GETTABLEKS                       R14 R14 K55 ["Name"]
      166 SETTABLEKS                       R14 R13 K49 ["name"]
      168 DUPTABLE                         R14 K50 [{"name"}]
      169 GETIMPORT                        R15 K61 [Enum.Genre.SciFi]
      171 GETTABLEKS                       R15 R15 K55 ["Name"]
      173 SETTABLEKS                       R15 R14 K49 ["name"]
      175 DUPTABLE                         R15 K50 [{"name"}]
      176 GETIMPORT                        R16 K63 [Enum.Genre.Ninja]
      178 GETTABLEKS                       R16 R16 K55 ["Name"]
      180 SETTABLEKS                       R16 R15 K49 ["name"]
      182 DUPTABLE                         R16 K50 [{"name"}]
      183 GETIMPORT                        R17 K65 [Enum.Genre.Scary]
      185 GETTABLEKS                       R17 R17 K55 ["Name"]
      187 SETTABLEKS                       R17 R16 K49 ["name"]
      189 DUPTABLE                         R17 K50 [{"name"}]
      190 GETIMPORT                        R18 K67 [Enum.Genre.Pirate]
      192 GETTABLEKS                       R18 R18 K55 ["Name"]
      194 SETTABLEKS                       R18 R17 K49 ["name"]
      196 DUPTABLE                         R18 K50 [{"name"}]
      197 GETIMPORT                        R19 K69 [Enum.Genre.Adventure]
      199 GETTABLEKS                       R19 R19 K55 ["Name"]
      201 SETTABLEKS                       R19 R18 K49 ["name"]
      203 DUPTABLE                         R19 K50 [{"name"}]
      204 GETIMPORT                        R20 K71 [Enum.Genre.Sports]
      206 GETTABLEKS                       R20 R20 K55 ["Name"]
      208 SETTABLEKS                       R20 R19 K49 ["name"]
      210 DUPTABLE                         R20 K50 [{"name"}]
      211 GETIMPORT                        R21 K73 [Enum.Genre.Funny]
      213 GETTABLEKS                       R21 R21 K55 ["Name"]
      215 SETTABLEKS                       R21 R20 K49 ["name"]
      217 DUPTABLE                         R21 K50 [{"name"}]
      218 GETIMPORT                        R22 K75 [Enum.Genre.WildWest]
      220 GETTABLEKS                       R22 R22 K55 ["Name"]
      222 SETTABLEKS                       R22 R21 K49 ["name"]
      224 DUPTABLE                         R22 K50 [{"name"}]
      225 GETIMPORT                        R23 K77 [Enum.Genre.War]
      227 GETTABLEKS                       R23 R23 K55 ["Name"]
      229 SETTABLEKS                       R23 R22 K49 ["name"]
      231 DUPTABLE                         R23 K50 [{"name"}]
      232 GETIMPORT                        R24 K79 [Enum.Genre.SkatePark]
      234 GETTABLEKS                       R24 R24 K55 ["Name"]
      236 SETTABLEKS                       R24 R23 K49 ["name"]
      238 DUPTABLE                         R24 K50 [{"name"}]
      239 GETIMPORT                        R25 K81 [Enum.Genre.Tutorial]
      241 GETTABLEKS                       R25 R25 K55 ["Name"]
      243 SETTABLEKS                       R25 R24 K49 ["name"]
      245 SETLIST                          R10 R11 14 [1]
      247 SETTABLEKS                       R10 R9 K82 ["GENRE_TYPE"]
      249 MOVE                             R10 R8
      250 NEWTABLE                         R11 0 3
      252 LOADK                            R12 K83 ["EDIT_FLOW"]
      253 LOADK                            R13 K84 ["UPLOAD_FLOW"]
      254 LOADK                            R14 K85 ["DOWNLOAD_FLOW"]
      255 SETLIST                          R11 R12 3 [1]
      257 CALL                             R10 1 1
      258 SETTABLEKS                       R10 R9 K86 ["FLOW_TYPE"]
      260 MOVE                             R10 R8
      261 NEWTABLE                         R11 0 4
      263 LOADK                            R12 K87 ["ASSET_TYPE_SELECTION"]
      264 LOADK                            R13 K88 ["CONFIGURE_ASSET"]
      265 LOADK                            R14 K89 ["UPLOADING_ASSET"]
      266 LOADK                            R15 K90 ["UPLOAD_ASSET_RESULT"]
      267 SETLIST                          R11 R12 4 [1]
      269 CALL                             R10 1 1
      270 SETTABLEKS                       R10 R9 K91 ["SCREENS"]
      272 MOVE                             R10 R8
      273 NEWTABLE                         R11 0 8
      275 LOADK                            R12 K92 ["Unknown"]
      276 LOADK                            R13 K93 ["ReviewPending"]
      277 LOADK                            R14 K94 ["Moderated"]
      278 LOADK                            R15 K95 ["ReviewApproved"]
      279 LOADK                            R16 K96 ["OnSale"]
      280 LOADK                            R17 K97 ["OffSale"]
      281 LOADK                            R18 K98 ["DelayedRelease"]
      282 LOADK                            R19 K99 ["Free"]
      283 SETLIST                          R11 R12 8 [1]
      285 CALL                             R10 1 1
      286 SETTABLEKS                       R10 R9 K100 ["ASSET_STATUS"]
      288 MOVE                             R10 R8
      289 NEWTABLE                         R11 0 10
      291 LOADK                            R12 K101 ["AssetType"]
      292 LOADK                            R13 K102 ["Authorization"]
      293 LOADK                            R14 K103 ["Invalid"]
      294 LOADK                            R15 K104 ["KillSwitch"]
      295 LOADK                            R16 K105 ["Quota"]
      296 LOADK                            R17 K106 ["SafetyStatus"]
      297 LOADK                            R18 K107 ["SellerAccountNotOnboarded"]
      298 LOADK                            R19 K108 ["SellerAccountRestricted"]
      299 LOADK                            R20 K109 ["UnsupportedAssetOwner"]
      300 LOADK                            R21 K110 ["Verification"]
      301 SETLIST                          R11 R12 10 [1]
      303 CALL                             R10 1 1
      304 SETTABLEKS                       R10 R9 K111 ["RESTRICTION_TYPE"]
      306 MOVE                             R10 R8
      307 NEWTABLE                         R11 0 1
      309 LOADK                            R12 K96 ["OnSale"]
      310 SETLIST                          R11 R12 1 [1]
      312 CALL                             R10 1 1
      313 SETTABLEKS                       R10 R9 K112 ["SALES_STATUS_FOR_PRICE"]
      315 DUPCLOSURE                       R10 K113 [PROTO_0]
      316 DUPCLOSURE                       R11 K114 [PROTO_1]
      317 NEWTABLE                         R12 0 0
      319 SETTABLEKS                       R12 R9 K115 ["ASSET_TYPE_INFO"]
      321 NEWTABLE                         R12 0 3
      323 GETIMPORT                        R13 K117 [Enum.AssetType.TShirt]
      325 GETIMPORT                        R14 K119 [Enum.AssetType.Shirt]
      327 GETIMPORT                        R15 K121 [Enum.AssetType.Pants]
      329 SETLIST                          R12 R13 3 [1]
      331 SETTABLEKS                       R12 R9 K122 ["ASSET_TYPES_2D"]
      333 DUPCLOSURE                       R12 K123 [PROTO_3]
      334 CAPTURE                          VAL R9
      335 CAPTURE                          VAL R7
      336 CAPTURE                          VAL R5
      337 SETTABLEKS                       R12 R9 K124 ["populateAssetTypeInfoFromNetwork"]
      339 DUPCLOSURE                       R12 K125 [PROTO_4]
      340 SETTABLEKS                       R12 R9 K126 ["getNormalizedAssetString"]
      342 MOVE                             R12 R8
      343 NEWTABLE                         R13 0 3
      345 LOADK                            R14 K127 ["WhitelistedPlugins"]
      346 LOADK                            R15 K128 ["MyPlugins"]
      347 LOADK                            R16 K129 ["GroupPlugins"]
      348 SETLIST                          R13 R14 3 [1]
      350 CALL                             R12 1 1
      351 SETTABLEKS                       R12 R9 K130 ["developCategoryType"]
      353 MOVE                             R12 R8
      354 NEWTABLE                         R13 0 2
      356 LOADK                            R14 K131 ["MyPackages"]
      357 LOADK                            R15 K132 ["GroupPackages"]
      358 SETLIST                          R13 R14 2 [1]
      360 CALL                             R12 1 1
      361 SETTABLEKS                       R12 R9 K133 ["packagesCategoryType"]
      363 MOVE                             R12 R8
      364 NEWTABLE                         R13 0 9
      366 LOADK                            R14 K134 ["Asset"]
      367 LOADK                            R15 K135 ["Avatar"]
      368 LOADK                            R16 K136 ["AvatarHeadShot"]
      369 LOADK                            R17 K137 ["BadgeIcon"]
      370 LOADK                            R18 K138 ["BundleThumbnail"]
      371 LOADK                            R19 K139 ["GameIcon"]
      372 LOADK                            R20 K140 ["GamePass"]
      373 LOADK                            R21 K141 ["GroupIcon"]
      374 LOADK                            R22 K142 ["Outfit"]
      375 SETLIST                          R13 R14 9 [1]
      377 CALL                             R12 1 1
      378 SETTABLEKS                       R12 R9 K143 ["rbxThumbTypes"]
      380 DUPTABLE                         R12 K150 [{["AvatarHeadshotImageSize"] = 60, ["GroupIconImageSize"] = 150, ["AssetThumbnailSize"] = 420}]
      381 SETTABLEKS                       R12 R9 K151 ["rbxThumbSizes"]
      383 DUPTABLE                         R12 K162 [{["MaxThumbnails"] = 5, ["AspectRatioHeight"] = 9, ["AspectRatioWidth"] = 16, ["RecommendedHeight"] = 432, ["RecommendedWidth"] = 768}]
      384 SETTABLEKS                       R12 R9 K163 ["additionalImages"]
      386 NEWTABLE                         R12 0 3
      388 LOADK                            R13 K164 ["jpg"]
      389 LOADK                            R14 K165 ["jpeg"]
      390 LOADK                            R15 K166 ["png"]
      391 SETLIST                          R12 R13 3 [1]
      393 SETTABLEKS                       R12 R9 K167 ["IMAGE_TYPES"]
      395 LOADK                            R12 K168 ["Success"]
      396 SETTABLEKS                       R12 R9 K169 ["TAGS_SUGGESTION_SUCCESS"]
      398 LOADN                            R12 5
      399 SETTABLEKS                       R12 R9 K170 ["MAX_DISPLAY_SUGGESTIONS"]
      401 LOADN                            R12 10
      402 SETTABLEKS                       R12 R9 K171 ["MAX_FETCH_SUGGESTIONS"]
      404 MOVE                             R12 R6
      405 CALL                             R12 0 1
      406 JUMPIF                           R12 ; [+6]
      407 LOADK                            R12 K172 ["avatar_meshpart_accessory"]
      408 SETTABLEKS                       R12 R9 K173 ["AVATAR_MESHPART_ACCESSORY_FORMAT"]
      410 LOADK                            R12 K174 ["EA0A21C3-8388-4038-9BD5-92C8B1B7BF8E"]
      411 SETTABLEKS                       R12 R9 K175 ["MULTIPART_FORM_BOUNDARY"]
      413 LOADK                            R12 K176 ["OverrideAssetId"]
      414 SETTABLEKS                       R12 R9 K177 ["OVERRIDE_ASSET_ID"]
      416 DUPTABLE                         R12 K182 [{["Public"] = True, ["Private"] = False}]
      417 SETTABLEKS                       R12 R9 K183 ["SHARING_KEYS"]
      419 NEWTABLE                         R12 0 4
      421 LOADK                            R13 K184 ["Body"]
      422 LOADK                            R14 K185 ["DynamicHead"]
      423 LOADK                            R15 K186 ["Shoes"]
      424 LOADK                            R16 K187 ["AvatarAnimations"]
      425 SETLIST                          R12 R13 4 [1]
      427 NEWTABLE                         R13 0 0
      429 SETTABLEKS                       R13 R9 K188 ["UGCBundleTypes"]
      431 GETIMPORT                        R13 K190 [ipairs]
      433 MOVE                             R14 R12
      434 CALL                             R13 1 3
      435 FORGPREP_INEXT                   R13
      436 DUPTABLE                         R18 K192 [{"Name", "Value"}]
      437 SETTABLEKS                       R17 R18 K55 ["Name"]
      439 SETTABLEKS                       R16 R18 K191 ["Value"]
      441 GETTABLEKS                       R19 R9 K188 ["UGCBundleTypes"]
      443 SETTABLE                         R18 R19 R17
      444 NEWCLOSURE                       R19 P4
      445 CAPTURE                          VAL R18
      446 SETTABLEKS                       R19 R18 K193 ["rawValue"]
      448 FORGLOOP                         R13 2 [inext] ; [-13]
      450 DUPTABLE                         R13 K194 [{"Body", "DynamicHead", "Shoes", "AvatarAnimations"}]
      451 GETIMPORT                        R14 K197 [Enum.BundleType.BodyParts]
      453 SETTABLEKS                       R14 R13 K184 ["Body"]
      455 GETIMPORT                        R14 K198 [Enum.BundleType.DynamicHead]
      457 SETTABLEKS                       R14 R13 K185 ["DynamicHead"]
      459 GETIMPORT                        R14 K199 [Enum.BundleType.Shoes]
      461 SETTABLEKS                       R14 R13 K186 ["Shoes"]
      463 GETIMPORT                        R14 K201 [Enum.BundleType.Animations]
      465 SETTABLEKS                       R14 R13 K187 ["AvatarAnimations"]
      467 SETTABLEKS                       R13 R9 K202 ["UGC_BUNDLE_TYPE_TO_BUNDLE_TYPE"]
      469 NEWTABLE                         R13 4 0
      471 GETTABLEKS                       R14 R9 K188 ["UGCBundleTypes"]
      473 GETTABLEKS                       R14 R14 K184 ["Body"]
      475 GETTABLEKS                       R14 R14 K193 ["rawValue"]
      477 CALL                             R14 0 1
      478 GETTABLEKS                       R15 R9 K188 ["UGCBundleTypes"]
      480 GETTABLEKS                       R15 R15 K184 ["Body"]
      482 SETTABLE                         R15 R13 R14
      483 GETTABLEKS                       R14 R9 K188 ["UGCBundleTypes"]
      485 GETTABLEKS                       R14 R14 K185 ["DynamicHead"]
      487 GETTABLEKS                       R14 R14 K193 ["rawValue"]
      489 CALL                             R14 0 1
      490 GETTABLEKS                       R15 R9 K188 ["UGCBundleTypes"]
      492 GETTABLEKS                       R15 R15 K185 ["DynamicHead"]
      494 SETTABLE                         R15 R13 R14
      495 GETTABLEKS                       R14 R9 K188 ["UGCBundleTypes"]
      497 GETTABLEKS                       R14 R14 K186 ["Shoes"]
      499 GETTABLEKS                       R14 R14 K193 ["rawValue"]
      501 CALL                             R14 0 1
      502 GETTABLEKS                       R15 R9 K188 ["UGCBundleTypes"]
      504 GETTABLEKS                       R15 R15 K186 ["Shoes"]
      506 SETTABLE                         R15 R13 R14
      507 GETTABLEKS                       R14 R9 K188 ["UGCBundleTypes"]
      509 GETTABLEKS                       R14 R14 K187 ["AvatarAnimations"]
      511 GETTABLEKS                       R14 R14 K193 ["rawValue"]
      513 CALL                             R14 0 1
      514 GETTABLEKS                       R15 R9 K188 ["UGCBundleTypes"]
      516 GETTABLEKS                       R15 R15 K187 ["AvatarAnimations"]
      518 SETTABLE                         R15 R13 R14
      519 SETTABLEKS                       R13 R9 K203 ["UGCBundleTypeStringToEnumeration"]
      521 NEWTABLE                         R13 32 0
      523 GETIMPORT                        R14 K204 [Enum.AssetType.DynamicHead]
      525 SETTABLEKS                       R14 R13 K185 ["DynamicHead"]
      527 GETIMPORT                        R14 K206 [Enum.AssetType.LeftArm]
      529 SETTABLEKS                       R14 R13 K205 ["LeftArm"]
      531 GETIMPORT                        R14 K208 [Enum.AssetType.LeftLeg]
      533 SETTABLEKS                       R14 R13 K207 ["LeftLeg"]
      535 GETIMPORT                        R14 K210 [Enum.AssetType.RightArm]
      537 SETTABLEKS                       R14 R13 K209 ["RightArm"]
      539 GETIMPORT                        R14 K212 [Enum.AssetType.RightLeg]
      541 SETTABLEKS                       R14 R13 K211 ["RightLeg"]
      543 GETIMPORT                        R14 K214 [Enum.AssetType.Torso]
      545 SETTABLEKS                       R14 R13 K213 ["Torso"]
      547 GETIMPORT                        R14 K216 [Enum.AssetType.EyebrowAccessory]
      549 SETTABLEKS                       R14 R13 K215 ["EyebrowAccessory"]
      551 GETIMPORT                        R14 K218 [Enum.AssetType.EyelashAccessory]
      553 SETTABLEKS                       R14 R13 K217 ["EyelashAccessory"]
      555 GETIMPORT                        R14 K220 [Enum.AssetType.HairAccessory]
      557 SETTABLEKS                       R14 R13 K219 ["HairAccessory"]
      559 GETIMPORT                        R14 K222 [Enum.AssetType.LeftShoeAccessory]
      561 SETTABLEKS                       R14 R13 K221 ["LeftShoeAccessory"]
      563 GETIMPORT                        R14 K224 [Enum.AssetType.RightShoeAccessory]
      565 SETTABLEKS                       R14 R13 K223 ["RightShoeAccessory"]
      567 GETIMPORT                        R14 K226 [Enum.AssetType.ClimbAnimation]
      569 SETTABLEKS                       R14 R13 K225 ["ClimbAnimation"]
      571 GETIMPORT                        R14 K228 [Enum.AssetType.FallAnimation]
      573 SETTABLEKS                       R14 R13 K227 ["FallAnimation"]
      575 GETIMPORT                        R14 K230 [Enum.AssetType.IdleAnimation]
      577 SETTABLEKS                       R14 R13 K229 ["IdleAnimation"]
      579 GETIMPORT                        R14 K232 [Enum.AssetType.JumpAnimation]
      581 SETTABLEKS                       R14 R13 K231 ["JumpAnimation"]
      583 GETIMPORT                        R14 K234 [Enum.AssetType.RunAnimation]
      585 SETTABLEKS                       R14 R13 K233 ["RunAnimation"]
      587 GETIMPORT                        R14 K236 [Enum.AssetType.SwimAnimation]
      589 SETTABLEKS                       R14 R13 K235 ["SwimAnimation"]
      591 GETIMPORT                        R14 K238 [Enum.AssetType.WalkAnimation]
      593 SETTABLEKS                       R14 R13 K237 ["WalkAnimation"]
      595 SETTABLEKS                       R13 R9 K239 ["AllowedAssetStringsMetadataToAssetTypeMap"]
      597 DUPTABLE                         R13 K255 [{["Head"] = "Head", ["UpperTorso"] = "UpperTorso", ["LowerTorso"] = "LowerTorso", ["LeftUpperLeg"] = "LeftUpperLeg", ["LeftLowerLeg"] = "LeftLowerLeg", ["LeftHand"] = "LeftHand", ["RightUpperArm"] = "RightUpperArm", ["RightLowerArm"] = "RightLowerArm", ["RightHand"] = "RightHand", ["LeftUpperArm"] = "LeftUpperArm", ["LeftLowerArm"] = "LeftLowerArm", ["LeftFoot"] = "LeftFoot", ["RightUpperLeg"] = "RightUpperLeg", ["RightLowerLeg"] = "RightLowerLeg", ["RightFoot"] = "RightFoot", ["EyebrowAccessory"] = "EyebrowAccessory", ["EyelashAccessory"] = "EyelashAccessory", ["HairAccessory"] = "HairAccessory"}]
      598 SETTABLEKS                       R13 R9 K256 ["UGC_BODY_PARTS"]
      600 DUPTABLE                         R13 K257 [{["LeftShoeAccessory"] = "LeftShoeAccessory", ["RightShoeAccessory"] = "RightShoeAccessory"}]
      601 SETTABLEKS                       R13 R9 K258 ["UGC_BUNDLE_PARTS"]
      603 NEWTABLE                         R13 32 0
      605 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      607 GETTABLEKS                       R14 R14 K240 ["Head"]
      609 GETIMPORT                        R15 K204 [Enum.AssetType.DynamicHead]
      611 SETTABLE                         R15 R13 R14
      612 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      614 GETTABLEKS                       R14 R14 K241 ["UpperTorso"]
      616 GETIMPORT                        R15 K214 [Enum.AssetType.Torso]
      618 SETTABLE                         R15 R13 R14
      619 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      621 GETTABLEKS                       R14 R14 K242 ["LowerTorso"]
      623 GETIMPORT                        R15 K214 [Enum.AssetType.Torso]
      625 SETTABLE                         R15 R13 R14
      626 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      628 GETTABLEKS                       R14 R14 K249 ["LeftUpperArm"]
      630 GETIMPORT                        R15 K206 [Enum.AssetType.LeftArm]
      632 SETTABLE                         R15 R13 R14
      633 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      635 GETTABLEKS                       R14 R14 K250 ["LeftLowerArm"]
      637 GETIMPORT                        R15 K206 [Enum.AssetType.LeftArm]
      639 SETTABLE                         R15 R13 R14
      640 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      642 GETTABLEKS                       R14 R14 K245 ["LeftHand"]
      644 GETIMPORT                        R15 K206 [Enum.AssetType.LeftArm]
      646 SETTABLE                         R15 R13 R14
      647 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      649 GETTABLEKS                       R14 R14 K246 ["RightUpperArm"]
      651 GETIMPORT                        R15 K210 [Enum.AssetType.RightArm]
      653 SETTABLE                         R15 R13 R14
      654 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      656 GETTABLEKS                       R14 R14 K247 ["RightLowerArm"]
      658 GETIMPORT                        R15 K210 [Enum.AssetType.RightArm]
      660 SETTABLE                         R15 R13 R14
      661 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      663 GETTABLEKS                       R14 R14 K248 ["RightHand"]
      665 GETIMPORT                        R15 K210 [Enum.AssetType.RightArm]
      667 SETTABLE                         R15 R13 R14
      668 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      670 GETTABLEKS                       R14 R14 K243 ["LeftUpperLeg"]
      672 GETIMPORT                        R15 K208 [Enum.AssetType.LeftLeg]
      674 SETTABLE                         R15 R13 R14
      675 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      677 GETTABLEKS                       R14 R14 K244 ["LeftLowerLeg"]
      679 GETIMPORT                        R15 K208 [Enum.AssetType.LeftLeg]
      681 SETTABLE                         R15 R13 R14
      682 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      684 GETTABLEKS                       R14 R14 K251 ["LeftFoot"]
      686 GETIMPORT                        R15 K208 [Enum.AssetType.LeftLeg]
      688 SETTABLE                         R15 R13 R14
      689 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      691 GETTABLEKS                       R14 R14 K252 ["RightUpperLeg"]
      693 GETIMPORT                        R15 K212 [Enum.AssetType.RightLeg]
      695 SETTABLE                         R15 R13 R14
      696 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      698 GETTABLEKS                       R14 R14 K253 ["RightLowerLeg"]
      700 GETIMPORT                        R15 K212 [Enum.AssetType.RightLeg]
      702 SETTABLE                         R15 R13 R14
      703 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      705 GETTABLEKS                       R14 R14 K254 ["RightFoot"]
      707 GETIMPORT                        R15 K212 [Enum.AssetType.RightLeg]
      709 SETTABLE                         R15 R13 R14
      710 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      712 GETTABLEKS                       R14 R14 K215 ["EyebrowAccessory"]
      714 GETIMPORT                        R15 K216 [Enum.AssetType.EyebrowAccessory]
      716 SETTABLE                         R15 R13 R14
      717 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      719 GETTABLEKS                       R14 R14 K217 ["EyelashAccessory"]
      721 GETIMPORT                        R15 K218 [Enum.AssetType.EyelashAccessory]
      723 SETTABLE                         R15 R13 R14
      724 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      726 GETTABLEKS                       R14 R14 K219 ["HairAccessory"]
      728 GETIMPORT                        R15 K220 [Enum.AssetType.HairAccessory]
      730 SETTABLE                         R15 R13 R14
      731 SETTABLEKS                       R13 R9 K259 ["UGC_BODY_PART_NAMES_TO_ASSET_TYPE"]
      733 NEWTABLE                         R13 2 0
      735 GETTABLEKS                       R14 R9 K258 ["UGC_BUNDLE_PARTS"]
      737 GETTABLEKS                       R14 R14 K221 ["LeftShoeAccessory"]
      739 GETIMPORT                        R15 K222 [Enum.AssetType.LeftShoeAccessory]
      741 SETTABLE                         R15 R13 R14
      742 GETTABLEKS                       R14 R9 K258 ["UGC_BUNDLE_PARTS"]
      744 GETTABLEKS                       R14 R14 K223 ["RightShoeAccessory"]
      746 GETIMPORT                        R15 K224 [Enum.AssetType.RightShoeAccessory]
      748 SETTABLE                         R15 R13 R14
      749 SETTABLEKS                       R13 R9 K260 ["UGC_BUNDLE_PART_NAMES_TO_ASSET_TYPE"]
      751 DUPTABLE                         R13 K261 [{["ClimbAnimation"] = "ClimbAnimation", ["FallAnimation"] = "FallAnimation", ["IdleAnimation"] = "IdleAnimation", ["JumpAnimation"] = "JumpAnimation", ["RunAnimation"] = "RunAnimation", ["SwimAnimation"] = "SwimAnimation", ["WalkAnimation"] = "WalkAnimation"}]
      752 SETTABLEKS                       R13 R9 K262 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      754 NEWTABLE                         R13 8 0
      756 GETTABLEKS                       R14 R9 K262 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      758 GETTABLEKS                       R14 R14 K225 ["ClimbAnimation"]
      760 GETIMPORT                        R15 K226 [Enum.AssetType.ClimbAnimation]
      762 SETTABLE                         R15 R13 R14
      763 GETTABLEKS                       R14 R9 K262 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      765 GETTABLEKS                       R14 R14 K227 ["FallAnimation"]
      767 GETIMPORT                        R15 K228 [Enum.AssetType.FallAnimation]
      769 SETTABLE                         R15 R13 R14
      770 GETTABLEKS                       R14 R9 K262 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      772 GETTABLEKS                       R14 R14 K229 ["IdleAnimation"]
      774 GETIMPORT                        R15 K230 [Enum.AssetType.IdleAnimation]
      776 SETTABLE                         R15 R13 R14
      777 GETTABLEKS                       R14 R9 K262 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      779 GETTABLEKS                       R14 R14 K231 ["JumpAnimation"]
      781 GETIMPORT                        R15 K232 [Enum.AssetType.JumpAnimation]
      783 SETTABLE                         R15 R13 R14
      784 GETTABLEKS                       R14 R9 K262 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      786 GETTABLEKS                       R14 R14 K233 ["RunAnimation"]
      788 GETIMPORT                        R15 K234 [Enum.AssetType.RunAnimation]
      790 SETTABLE                         R15 R13 R14
      791 GETTABLEKS                       R14 R9 K262 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      793 GETTABLEKS                       R14 R14 K235 ["SwimAnimation"]
      795 GETIMPORT                        R15 K236 [Enum.AssetType.SwimAnimation]
      797 SETTABLE                         R15 R13 R14
      798 GETTABLEKS                       R14 R9 K262 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      800 GETTABLEKS                       R14 R14 K237 ["WalkAnimation"]
      802 GETIMPORT                        R15 K238 [Enum.AssetType.WalkAnimation]
      804 SETTABLE                         R15 R13 R14
      805 SETTABLEKS                       R13 R9 K263 ["UGC_AVATAR_ANIMATIONS_PART_NAMES_TO_ASSET_TYPE"]
      807 DUPTABLE                         R13 K264 [{"ClimbAnimation", "FallAnimation", "IdleAnimation", "JumpAnimation", "RunAnimation", "SwimAnimation", "WalkAnimation"}]
      808 NEWTABLE                         R14 0 1
      810 LOADK                            R15 K265 ["climb"]
      811 SETLIST                          R14 R15 1 [1]
      813 SETTABLEKS                       R14 R13 K225 ["ClimbAnimation"]
      815 NEWTABLE                         R14 0 1
      817 LOADK                            R15 K266 ["fall"]
      818 SETLIST                          R14 R15 1 [1]
      820 SETTABLEKS                       R14 R13 K227 ["FallAnimation"]
      822 NEWTABLE                         R14 0 1
      824 LOADK                            R15 K267 ["idle"]
      825 SETLIST                          R14 R15 1 [1]
      827 SETTABLEKS                       R14 R13 K229 ["IdleAnimation"]
      829 NEWTABLE                         R14 0 1
      831 LOADK                            R15 K268 ["jump"]
      832 SETLIST                          R14 R15 1 [1]
      834 SETTABLEKS                       R14 R13 K231 ["JumpAnimation"]
      836 NEWTABLE                         R14 0 1
      838 LOADK                            R15 K269 ["run"]
      839 SETLIST                          R14 R15 1 [1]
      841 SETTABLEKS                       R14 R13 K233 ["RunAnimation"]
      843 NEWTABLE                         R14 0 2
      845 LOADK                            R15 K270 ["swim"]
      846 LOADK                            R16 K271 ["swimidle"]
      847 SETLIST                          R14 R15 2 [1]
      849 SETTABLEKS                       R14 R13 K235 ["SwimAnimation"]
      851 NEWTABLE                         R14 0 1
      853 LOADK                            R15 K272 ["walk"]
      854 SETLIST                          R14 R15 1 [1]
      856 SETTABLEKS                       R14 R13 K237 ["WalkAnimation"]
      858 SETTABLEKS                       R13 R9 K273 ["AVATAR_ANIMATION_SUB_NAMES"]
      860 DUPTABLE                         R13 K264 [{"ClimbAnimation", "FallAnimation", "IdleAnimation", "JumpAnimation", "RunAnimation", "SwimAnimation", "WalkAnimation"}]
      861 DUPTABLE                         R14 K275 [{["climb"] = "ClimbAnim"}]
      862 SETTABLEKS                       R14 R13 K225 ["ClimbAnimation"]
      864 DUPTABLE                         R14 K277 [{["fall"] = "FallAnim"}]
      865 SETTABLEKS                       R14 R13 K227 ["FallAnimation"]
      867 DUPTABLE                         R14 K279 [{["idle"] = }]
      868 SETTABLEKS                       R14 R13 K229 ["IdleAnimation"]
      870 DUPTABLE                         R14 K281 [{["jump"] = "JumpAnim"}]
      871 SETTABLEKS                       R14 R13 K231 ["JumpAnimation"]
      873 DUPTABLE                         R14 K283 [{["run"] = "RunAnim"}]
      874 SETTABLEKS                       R14 R13 K233 ["RunAnimation"]
      876 DUPTABLE                         R14 K286 [{["swim"] = "SwimAnim", ["swimidle"] = "SwimIdleAnim"}]
      877 SETTABLEKS                       R14 R13 K235 ["SwimAnimation"]
      879 DUPTABLE                         R14 K288 [{["walk"] = "WalkAnim"}]
      880 SETTABLEKS                       R14 R13 K237 ["WalkAnimation"]
      882 SETTABLEKS                       R13 R9 K289 ["AVATAR_ANIMATION_INSTANCE_NAMES"]
      884 MOVE                             R13 R3
      885 CALL                             R13 0 1
      886 JUMPIFNOT                        R13 ; [+18]
      887 DUPTABLE                         R13 K293 [{["Classic"] = "Classic", ["ProportionsNormal"] = "ProportionsNormal", ["ProportionsSlender"] = "ProportionsSlender", ["Unknown"] = "Unknown"}]
      888 SETTABLEKS                       R13 R9 K294 ["BodyScaleTypes"]
      890 DUPTABLE                         R13 K295 [{"Classic", "ProportionsNormal", "ProportionsSlender"}]
      891 DUPTABLE                         R14 K303 [{["height"] = 1, ["width"] = 1, ["head"] = 1, ["proportion"] = 0, ["bodyType"] = 0}]
      892 SETTABLEKS                       R14 R13 K290 ["Classic"]
      894 DUPTABLE                         R14 K304 [{["height"] = 1, ["width"] = 1, ["head"] = 1, ["proportion"] = 0, ["bodyType"] = 1}]
      895 SETTABLEKS                       R14 R13 K291 ["ProportionsNormal"]
      897 DUPTABLE                         R14 K305 [{["height"] = 1, ["width"] = 1, ["head"] = 1, ["proportion"] = 1, ["bodyType"] = 1}]
      898 SETTABLEKS                       R14 R13 K292 ["ProportionsSlender"]
      900 SETTABLEKS                       R13 R9 K306 ["BodyScaleDefaults"]
      902 DUPTABLE                         R13 K312 [{["height"] = "BodyHeightScale", ["width"] = "BodyWidthScale", ["head"] = "HeadScale", ["bodyType"] = "BodyTypeScale", ["proportion"] = "BodyProportionScale"}]
      903 SETTABLEKS                       R13 R9 K313 ["bodyScaleNameToString"]
      905 DUPTABLE                         R13 K323 [{["NONE"] = "None", ["BEGIN"] = "Begin", ["VALIDATING"] = "Validating", ["SUCCESS"] = "Success", ["FAILURE"] = "Failure"}]
      906 SETTABLEKS                       R13 R9 K324 ["VALIDATION_STATE"]
      908 NEWTABLE                         R13 0 2
      910 LOADK                            R14 K325 ["rbxassetid://"]
      911 LOADK                            R15 K326 ["https://assetdelivery"]
      912 SETLIST                          R13 R14 2 [1]
      914 SETTABLEKS                       R13 R9 K327 ["assetIdStringPatterns"]
      916 NEWTABLE                         R13 0 10
      918 GETIMPORT                        R14 K204 [Enum.AssetType.DynamicHead]
      920 GETIMPORT                        R15 K216 [Enum.AssetType.EyebrowAccessory]
      922 GETIMPORT                        R16 K218 [Enum.AssetType.EyelashAccessory]
      924 GETIMPORT                        R17 K206 [Enum.AssetType.LeftArm]
      926 GETIMPORT                        R18 K208 [Enum.AssetType.LeftLeg]
      928 GETIMPORT                        R19 K222 [Enum.AssetType.LeftShoeAccessory]
      930 GETIMPORT                        R20 K210 [Enum.AssetType.RightArm]
      932 GETIMPORT                        R21 K212 [Enum.AssetType.RightLeg]
      934 GETIMPORT                        R22 K224 [Enum.AssetType.RightShoeAccessory]
      936 GETIMPORT                        R23 K214 [Enum.AssetType.Torso]
      938 SETLIST                          R13 R14 10 [1]
      940 SETTABLEKS                       R13 R9 K328 ["BODY_PARTS"]
      942 NEWTABLE                         R13 0 9
      944 GETIMPORT                        R14 K204 [Enum.AssetType.DynamicHead]
      946 GETIMPORT                        R15 K214 [Enum.AssetType.Torso]
      948 GETIMPORT                        R16 K206 [Enum.AssetType.LeftArm]
      950 GETIMPORT                        R17 K210 [Enum.AssetType.RightArm]
      952 GETIMPORT                        R18 K208 [Enum.AssetType.LeftLeg]
      954 GETIMPORT                        R19 K212 [Enum.AssetType.RightLeg]
      956 GETIMPORT                        R20 K220 [Enum.AssetType.HairAccessory]
      958 GETIMPORT                        R21 K216 [Enum.AssetType.EyebrowAccessory]
      960 GETIMPORT                        R22 K218 [Enum.AssetType.EyelashAccessory]
      962 SETLIST                          R13 R14 9 [1]
      964 SETTABLEKS                       R13 R9 K329 ["VAAS_SORTED_ASSET_TYPES"]
      966 NEWTABLE                         R13 0 7
      968 GETIMPORT                        R14 K226 [Enum.AssetType.ClimbAnimation]
      970 GETIMPORT                        R15 K228 [Enum.AssetType.FallAnimation]
      972 GETIMPORT                        R16 K230 [Enum.AssetType.IdleAnimation]
      974 GETIMPORT                        R17 K232 [Enum.AssetType.JumpAnimation]
      976 GETIMPORT                        R18 K234 [Enum.AssetType.RunAnimation]
      978 GETIMPORT                        R19 K236 [Enum.AssetType.SwimAnimation]
      980 GETIMPORT                        R20 K238 [Enum.AssetType.WalkAnimation]
      982 SETLIST                          R13 R14 7 [1]
      984 SETTABLEKS                       R13 R9 K330 ["ANIMATION_ASSET_TYPES_IN_DISPLAY_ORDER"]
      986 NEWTABLE                         R13 0 5
      988 GETIMPORT                        R14 K216 [Enum.AssetType.EyebrowAccessory]
      990 GETIMPORT                        R15 K218 [Enum.AssetType.EyelashAccessory]
      992 GETIMPORT                        R16 K332 [Enum.AssetType.FaceMakeup]
      994 GETIMPORT                        R17 K334 [Enum.AssetType.LipMakeup]
      996 GETIMPORT                        R18 K336 [Enum.AssetType.EyeMakeup]
      998 SETLIST                          R13 R14 5 [1]
     1000 SETTABLEKS                       R13 R9 K337 ["MAKEUP_ASSET_TYPES"]
     1002 NEWTABLE                         R13 0 20
     1004 GETIMPORT                        R14 K339 [Enum.AssetType.Hat]
     1006 GETIMPORT                        R15 K220 [Enum.AssetType.HairAccessory]
     1008 GETIMPORT                        R16 K341 [Enum.AssetType.FaceAccessory]
     1010 GETIMPORT                        R17 K343 [Enum.AssetType.NeckAccessory]
     1012 GETIMPORT                        R18 K345 [Enum.AssetType.ShoulderAccessory]
     1014 GETIMPORT                        R19 K347 [Enum.AssetType.FrontAccessory]
     1016 GETIMPORT                        R20 K349 [Enum.AssetType.BackAccessory]
     1018 GETIMPORT                        R21 K351 [Enum.AssetType.WaistAccessory]
     1020 GETIMPORT                        R22 K353 [Enum.AssetType.TShirtAccessory]
     1022 GETIMPORT                        R23 K355 [Enum.AssetType.ShirtAccessory]
     1024 GETIMPORT                        R24 K357 [Enum.AssetType.PantsAccessory]
     1026 GETIMPORT                        R25 K359 [Enum.AssetType.JacketAccessory]
     1028 GETIMPORT                        R26 K361 [Enum.AssetType.SweaterAccessory]
     1030 GETIMPORT                        R27 K363 [Enum.AssetType.ShortsAccessory]
     1032 GETIMPORT                        R28 K365 [Enum.AssetType.DressSkirtAccessory]
     1034 GETIMPORT                        R29 K216 [Enum.AssetType.EyebrowAccessory]
     1036 SETLIST                          R13 R14 16 [1]
     1038 GETIMPORT                        R14 K218 [Enum.AssetType.EyelashAccessory]
     1040 GETIMPORT                        R15 K332 [Enum.AssetType.FaceMakeup]
     1042 GETIMPORT                        R16 K334 [Enum.AssetType.LipMakeup]
     1044 GETIMPORT                        R17 K336 [Enum.AssetType.EyeMakeup]
     1046 SETLIST                          R13 R14 4 [17]
     1048 SETTABLEKS                       R13 R9 K366 ["AVATAR_ITEM_UPDATE_ASSET_TYPES"]
     1050 MOVE                             R13 R4
     1051 CALL                             R13 0 1
     1052 JUMPIFNOT                        R13 ; [+9]
     1053 GETTABLEKS                       R14 R9 K122 ["ASSET_TYPES_2D"]
     1055 GETIMPORT                        R15 K368 [Enum.AssetType.AvatarBackground]
     1057 FASTCALL2                        TABLE_INSERT R14 R15 ; [+3]
     1059 GETIMPORT                        R13 K371 [table.insert]
     1061 CALL                             R13 2 0
     1062 RETURN                           R9 1
