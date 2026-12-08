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
      103 GETIMPORT                        R10 K33 [UDim2.new]
      105 LOADN                            R11 0
      106 LOADN                            R12 150
      107 LOADN                            R13 0
      108 LOADN                            R14 200
      109 CALL                             R10 4 1
      110 SETTABLEKS                       R10 R9 K34 ["OverrideAssetItemSize"]
      112 MOVE                             R10 R8
      113 NEWTABLE                         R11 0 3
      115 LOADK                            R12 K35 ["ImagePicker"]
      116 LOADK                            R13 K36 ["Thumbnail"]
      117 LOADK                            R14 K37 ["ModelPreview"]
      118 SETLIST                          R11 R12 3 [1]
      120 CALL                             R10 1 1
      121 SETTABLEKS                       R10 R9 K38 ["PreviewTypes"]
      123 MOVE                             R10 R8
      124 NEWTABLE                         R11 0 5
      126 LOADK                            R12 K39 ["Sales"]
      127 LOADK                            R13 K40 ["General"]
      128 LOADK                            R14 K41 ["Versions"]
      129 LOADK                            R15 K42 ["Override"]
      130 LOADK                            R16 K43 ["Permissions"]
      131 SETLIST                          R11 R12 5 [1]
      133 CALL                             R10 1 1
      134 SETTABLEKS                       R10 R9 K44 ["SIDE_TABS"]
      136 MOVE                             R10 R8
      137 NEWTABLE                         R11 0 3
      139 LOADK                            R12 K45 ["Title"]
      140 LOADK                            R13 K46 ["Description"]
      141 LOADK                            R14 K47 ["Price"]
      142 SETLIST                          R11 R12 3 [1]
      144 CALL                             R10 1 1
      145 SETTABLEKS                       R10 R9 K48 ["FIELD_NAMES"]
      147 NEWTABLE                         R10 0 14
      149 DUPTABLE                         R11 K50 [{"name"}]
      150 GETIMPORT                        R12 K54 [Enum.Genre.All]
      152 GETTABLEKS                       R12 R12 K55 ["Name"]
      154 SETTABLEKS                       R12 R11 K49 ["name"]
      156 DUPTABLE                         R12 K50 [{"name"}]
      157 GETIMPORT                        R13 K57 [Enum.Genre.TownAndCity]
      159 GETTABLEKS                       R13 R13 K55 ["Name"]
      161 SETTABLEKS                       R13 R12 K49 ["name"]
      163 DUPTABLE                         R13 K50 [{"name"}]
      164 GETIMPORT                        R14 K59 [Enum.Genre.Fantasy]
      166 GETTABLEKS                       R14 R14 K55 ["Name"]
      168 SETTABLEKS                       R14 R13 K49 ["name"]
      170 DUPTABLE                         R14 K50 [{"name"}]
      171 GETIMPORT                        R15 K61 [Enum.Genre.SciFi]
      173 GETTABLEKS                       R15 R15 K55 ["Name"]
      175 SETTABLEKS                       R15 R14 K49 ["name"]
      177 DUPTABLE                         R15 K50 [{"name"}]
      178 GETIMPORT                        R16 K63 [Enum.Genre.Ninja]
      180 GETTABLEKS                       R16 R16 K55 ["Name"]
      182 SETTABLEKS                       R16 R15 K49 ["name"]
      184 DUPTABLE                         R16 K50 [{"name"}]
      185 GETIMPORT                        R17 K65 [Enum.Genre.Scary]
      187 GETTABLEKS                       R17 R17 K55 ["Name"]
      189 SETTABLEKS                       R17 R16 K49 ["name"]
      191 DUPTABLE                         R17 K50 [{"name"}]
      192 GETIMPORT                        R18 K67 [Enum.Genre.Pirate]
      194 GETTABLEKS                       R18 R18 K55 ["Name"]
      196 SETTABLEKS                       R18 R17 K49 ["name"]
      198 DUPTABLE                         R18 K50 [{"name"}]
      199 GETIMPORT                        R19 K69 [Enum.Genre.Adventure]
      201 GETTABLEKS                       R19 R19 K55 ["Name"]
      203 SETTABLEKS                       R19 R18 K49 ["name"]
      205 DUPTABLE                         R19 K50 [{"name"}]
      206 GETIMPORT                        R20 K71 [Enum.Genre.Sports]
      208 GETTABLEKS                       R20 R20 K55 ["Name"]
      210 SETTABLEKS                       R20 R19 K49 ["name"]
      212 DUPTABLE                         R20 K50 [{"name"}]
      213 GETIMPORT                        R21 K73 [Enum.Genre.Funny]
      215 GETTABLEKS                       R21 R21 K55 ["Name"]
      217 SETTABLEKS                       R21 R20 K49 ["name"]
      219 DUPTABLE                         R21 K50 [{"name"}]
      220 GETIMPORT                        R22 K75 [Enum.Genre.WildWest]
      222 GETTABLEKS                       R22 R22 K55 ["Name"]
      224 SETTABLEKS                       R22 R21 K49 ["name"]
      226 DUPTABLE                         R22 K50 [{"name"}]
      227 GETIMPORT                        R23 K77 [Enum.Genre.War]
      229 GETTABLEKS                       R23 R23 K55 ["Name"]
      231 SETTABLEKS                       R23 R22 K49 ["name"]
      233 DUPTABLE                         R23 K50 [{"name"}]
      234 GETIMPORT                        R24 K79 [Enum.Genre.SkatePark]
      236 GETTABLEKS                       R24 R24 K55 ["Name"]
      238 SETTABLEKS                       R24 R23 K49 ["name"]
      240 DUPTABLE                         R24 K50 [{"name"}]
      241 GETIMPORT                        R25 K81 [Enum.Genre.Tutorial]
      243 GETTABLEKS                       R25 R25 K55 ["Name"]
      245 SETTABLEKS                       R25 R24 K49 ["name"]
      247 SETLIST                          R10 R11 14 [1]
      249 SETTABLEKS                       R10 R9 K82 ["GENRE_TYPE"]
      251 MOVE                             R10 R8
      252 NEWTABLE                         R11 0 3
      254 LOADK                            R12 K83 ["EDIT_FLOW"]
      255 LOADK                            R13 K84 ["UPLOAD_FLOW"]
      256 LOADK                            R14 K85 ["DOWNLOAD_FLOW"]
      257 SETLIST                          R11 R12 3 [1]
      259 CALL                             R10 1 1
      260 SETTABLEKS                       R10 R9 K86 ["FLOW_TYPE"]
      262 MOVE                             R10 R8
      263 NEWTABLE                         R11 0 4
      265 LOADK                            R12 K87 ["ASSET_TYPE_SELECTION"]
      266 LOADK                            R13 K88 ["CONFIGURE_ASSET"]
      267 LOADK                            R14 K89 ["UPLOADING_ASSET"]
      268 LOADK                            R15 K90 ["UPLOAD_ASSET_RESULT"]
      269 SETLIST                          R11 R12 4 [1]
      271 CALL                             R10 1 1
      272 SETTABLEKS                       R10 R9 K91 ["SCREENS"]
      274 MOVE                             R10 R8
      275 NEWTABLE                         R11 0 8
      277 LOADK                            R12 K92 ["Unknown"]
      278 LOADK                            R13 K93 ["ReviewPending"]
      279 LOADK                            R14 K94 ["Moderated"]
      280 LOADK                            R15 K95 ["ReviewApproved"]
      281 LOADK                            R16 K96 ["OnSale"]
      282 LOADK                            R17 K97 ["OffSale"]
      283 LOADK                            R18 K98 ["DelayedRelease"]
      284 LOADK                            R19 K99 ["Free"]
      285 SETLIST                          R11 R12 8 [1]
      287 CALL                             R10 1 1
      288 SETTABLEKS                       R10 R9 K100 ["ASSET_STATUS"]
      290 MOVE                             R10 R8
      291 NEWTABLE                         R11 0 10
      293 LOADK                            R12 K101 ["AssetType"]
      294 LOADK                            R13 K102 ["Authorization"]
      295 LOADK                            R14 K103 ["Invalid"]
      296 LOADK                            R15 K104 ["KillSwitch"]
      297 LOADK                            R16 K105 ["Quota"]
      298 LOADK                            R17 K106 ["SafetyStatus"]
      299 LOADK                            R18 K107 ["SellerAccountNotOnboarded"]
      300 LOADK                            R19 K108 ["SellerAccountRestricted"]
      301 LOADK                            R20 K109 ["UnsupportedAssetOwner"]
      302 LOADK                            R21 K110 ["Verification"]
      303 SETLIST                          R11 R12 10 [1]
      305 CALL                             R10 1 1
      306 SETTABLEKS                       R10 R9 K111 ["RESTRICTION_TYPE"]
      308 MOVE                             R10 R8
      309 NEWTABLE                         R11 0 1
      311 LOADK                            R12 K96 ["OnSale"]
      312 SETLIST                          R11 R12 1 [1]
      314 CALL                             R10 1 1
      315 SETTABLEKS                       R10 R9 K112 ["SALES_STATUS_FOR_PRICE"]
      317 DUPCLOSURE                       R10 K113 [PROTO_0]
      318 DUPCLOSURE                       R11 K114 [PROTO_1]
      319 NEWTABLE                         R12 0 0
      321 SETTABLEKS                       R12 R9 K115 ["ASSET_TYPE_INFO"]
      323 NEWTABLE                         R12 0 3
      325 GETIMPORT                        R13 K117 [Enum.AssetType.TShirt]
      327 GETIMPORT                        R14 K119 [Enum.AssetType.Shirt]
      329 GETIMPORT                        R15 K121 [Enum.AssetType.Pants]
      331 SETLIST                          R12 R13 3 [1]
      333 SETTABLEKS                       R12 R9 K122 ["ASSET_TYPES_2D"]
      335 DUPCLOSURE                       R12 K123 [PROTO_3]
      336 CAPTURE                          VAL R9
      337 CAPTURE                          VAL R7
      338 CAPTURE                          VAL R5
      339 SETTABLEKS                       R12 R9 K124 ["populateAssetTypeInfoFromNetwork"]
      341 DUPCLOSURE                       R12 K125 [PROTO_4]
      342 SETTABLEKS                       R12 R9 K126 ["getNormalizedAssetString"]
      344 MOVE                             R12 R8
      345 NEWTABLE                         R13 0 3
      347 LOADK                            R14 K127 ["WhitelistedPlugins"]
      348 LOADK                            R15 K128 ["MyPlugins"]
      349 LOADK                            R16 K129 ["GroupPlugins"]
      350 SETLIST                          R13 R14 3 [1]
      352 CALL                             R12 1 1
      353 SETTABLEKS                       R12 R9 K130 ["developCategoryType"]
      355 MOVE                             R12 R8
      356 NEWTABLE                         R13 0 2
      358 LOADK                            R14 K131 ["MyPackages"]
      359 LOADK                            R15 K132 ["GroupPackages"]
      360 SETLIST                          R13 R14 2 [1]
      362 CALL                             R12 1 1
      363 SETTABLEKS                       R12 R9 K133 ["packagesCategoryType"]
      365 MOVE                             R12 R8
      366 NEWTABLE                         R13 0 9
      368 LOADK                            R14 K134 ["Asset"]
      369 LOADK                            R15 K135 ["Avatar"]
      370 LOADK                            R16 K136 ["AvatarHeadShot"]
      371 LOADK                            R17 K137 ["BadgeIcon"]
      372 LOADK                            R18 K138 ["BundleThumbnail"]
      373 LOADK                            R19 K139 ["GameIcon"]
      374 LOADK                            R20 K140 ["GamePass"]
      375 LOADK                            R21 K141 ["GroupIcon"]
      376 LOADK                            R22 K142 ["Outfit"]
      377 SETLIST                          R13 R14 9 [1]
      379 CALL                             R12 1 1
      380 SETTABLEKS                       R12 R9 K143 ["rbxThumbTypes"]
      382 DUPTABLE                         R12 K150 [{["AvatarHeadshotImageSize"] = 60, ["GroupIconImageSize"] = 150, ["AssetThumbnailSize"] = 420}]
      383 SETTABLEKS                       R12 R9 K151 ["rbxThumbSizes"]
      385 DUPTABLE                         R12 K162 [{["MaxThumbnails"] = 5, ["AspectRatioHeight"] = 9, ["AspectRatioWidth"] = 16, ["RecommendedHeight"] = 432, ["RecommendedWidth"] = 768}]
      386 SETTABLEKS                       R12 R9 K163 ["additionalImages"]
      388 NEWTABLE                         R12 0 3
      390 LOADK                            R13 K164 ["jpg"]
      391 LOADK                            R14 K165 ["jpeg"]
      392 LOADK                            R15 K166 ["png"]
      393 SETLIST                          R12 R13 3 [1]
      395 SETTABLEKS                       R12 R9 K167 ["IMAGE_TYPES"]
      397 LOADK                            R12 K168 ["Success"]
      398 SETTABLEKS                       R12 R9 K169 ["TAGS_SUGGESTION_SUCCESS"]
      400 LOADN                            R12 5
      401 SETTABLEKS                       R12 R9 K170 ["MAX_DISPLAY_SUGGESTIONS"]
      403 LOADN                            R12 10
      404 SETTABLEKS                       R12 R9 K171 ["MAX_FETCH_SUGGESTIONS"]
      406 MOVE                             R12 R6
      407 CALL                             R12 0 1
      408 JUMPIF                           R12 ; [+6]
      409 LOADK                            R12 K172 ["avatar_meshpart_accessory"]
      410 SETTABLEKS                       R12 R9 K173 ["AVATAR_MESHPART_ACCESSORY_FORMAT"]
      412 LOADK                            R12 K174 ["EA0A21C3-8388-4038-9BD5-92C8B1B7BF8E"]
      413 SETTABLEKS                       R12 R9 K175 ["MULTIPART_FORM_BOUNDARY"]
      415 LOADK                            R12 K176 ["OverrideAssetId"]
      416 SETTABLEKS                       R12 R9 K177 ["OVERRIDE_ASSET_ID"]
      418 DUPTABLE                         R12 K182 [{["Public"] = True, ["Private"] = False}]
      419 SETTABLEKS                       R12 R9 K183 ["SHARING_KEYS"]
      421 NEWTABLE                         R12 0 4
      423 LOADK                            R13 K184 ["Body"]
      424 LOADK                            R14 K185 ["DynamicHead"]
      425 LOADK                            R15 K186 ["Shoes"]
      426 LOADK                            R16 K187 ["AvatarAnimations"]
      427 SETLIST                          R12 R13 4 [1]
      429 NEWTABLE                         R13 0 0
      431 SETTABLEKS                       R13 R9 K188 ["UGCBundleTypes"]
      433 GETIMPORT                        R13 K190 [ipairs]
      435 MOVE                             R14 R12
      436 CALL                             R13 1 3
      437 FORGPREP_INEXT                   R13
      438 DUPTABLE                         R18 K192 [{"Name", "Value"}]
      439 SETTABLEKS                       R17 R18 K55 ["Name"]
      441 SETTABLEKS                       R16 R18 K191 ["Value"]
      443 GETTABLEKS                       R19 R9 K188 ["UGCBundleTypes"]
      445 SETTABLE                         R18 R19 R17
      446 NEWCLOSURE                       R19 P4
      447 CAPTURE                          VAL R18
      448 SETTABLEKS                       R19 R18 K193 ["rawValue"]
      450 FORGLOOP                         R13 2 [inext] ; [-13]
      452 DUPTABLE                         R13 K194 [{"Body", "DynamicHead", "Shoes", "AvatarAnimations"}]
      453 GETIMPORT                        R14 K197 [Enum.BundleType.BodyParts]
      455 SETTABLEKS                       R14 R13 K184 ["Body"]
      457 GETIMPORT                        R14 K198 [Enum.BundleType.DynamicHead]
      459 SETTABLEKS                       R14 R13 K185 ["DynamicHead"]
      461 GETIMPORT                        R14 K199 [Enum.BundleType.Shoes]
      463 SETTABLEKS                       R14 R13 K186 ["Shoes"]
      465 GETIMPORT                        R14 K201 [Enum.BundleType.Animations]
      467 SETTABLEKS                       R14 R13 K187 ["AvatarAnimations"]
      469 SETTABLEKS                       R13 R9 K202 ["UGC_BUNDLE_TYPE_TO_BUNDLE_TYPE"]
      471 NEWTABLE                         R13 4 0
      473 GETTABLEKS                       R14 R9 K188 ["UGCBundleTypes"]
      475 GETTABLEKS                       R14 R14 K184 ["Body"]
      477 GETTABLEKS                       R14 R14 K193 ["rawValue"]
      479 CALL                             R14 0 1
      480 GETTABLEKS                       R15 R9 K188 ["UGCBundleTypes"]
      482 GETTABLEKS                       R15 R15 K184 ["Body"]
      484 SETTABLE                         R15 R13 R14
      485 GETTABLEKS                       R14 R9 K188 ["UGCBundleTypes"]
      487 GETTABLEKS                       R14 R14 K185 ["DynamicHead"]
      489 GETTABLEKS                       R14 R14 K193 ["rawValue"]
      491 CALL                             R14 0 1
      492 GETTABLEKS                       R15 R9 K188 ["UGCBundleTypes"]
      494 GETTABLEKS                       R15 R15 K185 ["DynamicHead"]
      496 SETTABLE                         R15 R13 R14
      497 GETTABLEKS                       R14 R9 K188 ["UGCBundleTypes"]
      499 GETTABLEKS                       R14 R14 K186 ["Shoes"]
      501 GETTABLEKS                       R14 R14 K193 ["rawValue"]
      503 CALL                             R14 0 1
      504 GETTABLEKS                       R15 R9 K188 ["UGCBundleTypes"]
      506 GETTABLEKS                       R15 R15 K186 ["Shoes"]
      508 SETTABLE                         R15 R13 R14
      509 GETTABLEKS                       R14 R9 K188 ["UGCBundleTypes"]
      511 GETTABLEKS                       R14 R14 K187 ["AvatarAnimations"]
      513 GETTABLEKS                       R14 R14 K193 ["rawValue"]
      515 CALL                             R14 0 1
      516 GETTABLEKS                       R15 R9 K188 ["UGCBundleTypes"]
      518 GETTABLEKS                       R15 R15 K187 ["AvatarAnimations"]
      520 SETTABLE                         R15 R13 R14
      521 SETTABLEKS                       R13 R9 K203 ["UGCBundleTypeStringToEnumeration"]
      523 NEWTABLE                         R13 32 0
      525 GETIMPORT                        R14 K204 [Enum.AssetType.DynamicHead]
      527 SETTABLEKS                       R14 R13 K185 ["DynamicHead"]
      529 GETIMPORT                        R14 K206 [Enum.AssetType.LeftArm]
      531 SETTABLEKS                       R14 R13 K205 ["LeftArm"]
      533 GETIMPORT                        R14 K208 [Enum.AssetType.LeftLeg]
      535 SETTABLEKS                       R14 R13 K207 ["LeftLeg"]
      537 GETIMPORT                        R14 K210 [Enum.AssetType.RightArm]
      539 SETTABLEKS                       R14 R13 K209 ["RightArm"]
      541 GETIMPORT                        R14 K212 [Enum.AssetType.RightLeg]
      543 SETTABLEKS                       R14 R13 K211 ["RightLeg"]
      545 GETIMPORT                        R14 K214 [Enum.AssetType.Torso]
      547 SETTABLEKS                       R14 R13 K213 ["Torso"]
      549 GETIMPORT                        R14 K216 [Enum.AssetType.EyebrowAccessory]
      551 SETTABLEKS                       R14 R13 K215 ["EyebrowAccessory"]
      553 GETIMPORT                        R14 K218 [Enum.AssetType.EyelashAccessory]
      555 SETTABLEKS                       R14 R13 K217 ["EyelashAccessory"]
      557 GETIMPORT                        R14 K220 [Enum.AssetType.HairAccessory]
      559 SETTABLEKS                       R14 R13 K219 ["HairAccessory"]
      561 GETIMPORT                        R14 K222 [Enum.AssetType.LeftShoeAccessory]
      563 SETTABLEKS                       R14 R13 K221 ["LeftShoeAccessory"]
      565 GETIMPORT                        R14 K224 [Enum.AssetType.RightShoeAccessory]
      567 SETTABLEKS                       R14 R13 K223 ["RightShoeAccessory"]
      569 GETIMPORT                        R14 K226 [Enum.AssetType.ClimbAnimation]
      571 SETTABLEKS                       R14 R13 K225 ["ClimbAnimation"]
      573 GETIMPORT                        R14 K228 [Enum.AssetType.FallAnimation]
      575 SETTABLEKS                       R14 R13 K227 ["FallAnimation"]
      577 GETIMPORT                        R14 K230 [Enum.AssetType.IdleAnimation]
      579 SETTABLEKS                       R14 R13 K229 ["IdleAnimation"]
      581 GETIMPORT                        R14 K232 [Enum.AssetType.JumpAnimation]
      583 SETTABLEKS                       R14 R13 K231 ["JumpAnimation"]
      585 GETIMPORT                        R14 K234 [Enum.AssetType.RunAnimation]
      587 SETTABLEKS                       R14 R13 K233 ["RunAnimation"]
      589 GETIMPORT                        R14 K236 [Enum.AssetType.SwimAnimation]
      591 SETTABLEKS                       R14 R13 K235 ["SwimAnimation"]
      593 GETIMPORT                        R14 K238 [Enum.AssetType.WalkAnimation]
      595 SETTABLEKS                       R14 R13 K237 ["WalkAnimation"]
      597 SETTABLEKS                       R13 R9 K239 ["AllowedAssetStringsMetadataToAssetTypeMap"]
      599 DUPTABLE                         R13 K255 [{["Head"] = "Head", ["UpperTorso"] = "UpperTorso", ["LowerTorso"] = "LowerTorso", ["LeftUpperLeg"] = "LeftUpperLeg", ["LeftLowerLeg"] = "LeftLowerLeg", ["LeftHand"] = "LeftHand", ["RightUpperArm"] = "RightUpperArm", ["RightLowerArm"] = "RightLowerArm", ["RightHand"] = "RightHand", ["LeftUpperArm"] = "LeftUpperArm", ["LeftLowerArm"] = "LeftLowerArm", ["LeftFoot"] = "LeftFoot", ["RightUpperLeg"] = "RightUpperLeg", ["RightLowerLeg"] = "RightLowerLeg", ["RightFoot"] = "RightFoot", ["EyebrowAccessory"] = "EyebrowAccessory", ["EyelashAccessory"] = "EyelashAccessory", ["HairAccessory"] = "HairAccessory"}]
      600 SETTABLEKS                       R13 R9 K256 ["UGC_BODY_PARTS"]
      602 DUPTABLE                         R13 K257 [{["LeftShoeAccessory"] = "LeftShoeAccessory", ["RightShoeAccessory"] = "RightShoeAccessory"}]
      603 SETTABLEKS                       R13 R9 K258 ["UGC_BUNDLE_PARTS"]
      605 NEWTABLE                         R13 32 0
      607 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      609 GETTABLEKS                       R14 R14 K240 ["Head"]
      611 GETIMPORT                        R15 K204 [Enum.AssetType.DynamicHead]
      613 SETTABLE                         R15 R13 R14
      614 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      616 GETTABLEKS                       R14 R14 K241 ["UpperTorso"]
      618 GETIMPORT                        R15 K214 [Enum.AssetType.Torso]
      620 SETTABLE                         R15 R13 R14
      621 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      623 GETTABLEKS                       R14 R14 K242 ["LowerTorso"]
      625 GETIMPORT                        R15 K214 [Enum.AssetType.Torso]
      627 SETTABLE                         R15 R13 R14
      628 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      630 GETTABLEKS                       R14 R14 K249 ["LeftUpperArm"]
      632 GETIMPORT                        R15 K206 [Enum.AssetType.LeftArm]
      634 SETTABLE                         R15 R13 R14
      635 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      637 GETTABLEKS                       R14 R14 K250 ["LeftLowerArm"]
      639 GETIMPORT                        R15 K206 [Enum.AssetType.LeftArm]
      641 SETTABLE                         R15 R13 R14
      642 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      644 GETTABLEKS                       R14 R14 K245 ["LeftHand"]
      646 GETIMPORT                        R15 K206 [Enum.AssetType.LeftArm]
      648 SETTABLE                         R15 R13 R14
      649 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      651 GETTABLEKS                       R14 R14 K246 ["RightUpperArm"]
      653 GETIMPORT                        R15 K210 [Enum.AssetType.RightArm]
      655 SETTABLE                         R15 R13 R14
      656 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      658 GETTABLEKS                       R14 R14 K247 ["RightLowerArm"]
      660 GETIMPORT                        R15 K210 [Enum.AssetType.RightArm]
      662 SETTABLE                         R15 R13 R14
      663 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      665 GETTABLEKS                       R14 R14 K248 ["RightHand"]
      667 GETIMPORT                        R15 K210 [Enum.AssetType.RightArm]
      669 SETTABLE                         R15 R13 R14
      670 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      672 GETTABLEKS                       R14 R14 K243 ["LeftUpperLeg"]
      674 GETIMPORT                        R15 K208 [Enum.AssetType.LeftLeg]
      676 SETTABLE                         R15 R13 R14
      677 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      679 GETTABLEKS                       R14 R14 K244 ["LeftLowerLeg"]
      681 GETIMPORT                        R15 K208 [Enum.AssetType.LeftLeg]
      683 SETTABLE                         R15 R13 R14
      684 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      686 GETTABLEKS                       R14 R14 K251 ["LeftFoot"]
      688 GETIMPORT                        R15 K208 [Enum.AssetType.LeftLeg]
      690 SETTABLE                         R15 R13 R14
      691 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      693 GETTABLEKS                       R14 R14 K252 ["RightUpperLeg"]
      695 GETIMPORT                        R15 K212 [Enum.AssetType.RightLeg]
      697 SETTABLE                         R15 R13 R14
      698 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      700 GETTABLEKS                       R14 R14 K253 ["RightLowerLeg"]
      702 GETIMPORT                        R15 K212 [Enum.AssetType.RightLeg]
      704 SETTABLE                         R15 R13 R14
      705 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      707 GETTABLEKS                       R14 R14 K254 ["RightFoot"]
      709 GETIMPORT                        R15 K212 [Enum.AssetType.RightLeg]
      711 SETTABLE                         R15 R13 R14
      712 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      714 GETTABLEKS                       R14 R14 K215 ["EyebrowAccessory"]
      716 GETIMPORT                        R15 K216 [Enum.AssetType.EyebrowAccessory]
      718 SETTABLE                         R15 R13 R14
      719 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      721 GETTABLEKS                       R14 R14 K217 ["EyelashAccessory"]
      723 GETIMPORT                        R15 K218 [Enum.AssetType.EyelashAccessory]
      725 SETTABLE                         R15 R13 R14
      726 GETTABLEKS                       R14 R9 K256 ["UGC_BODY_PARTS"]
      728 GETTABLEKS                       R14 R14 K219 ["HairAccessory"]
      730 GETIMPORT                        R15 K220 [Enum.AssetType.HairAccessory]
      732 SETTABLE                         R15 R13 R14
      733 SETTABLEKS                       R13 R9 K259 ["UGC_BODY_PART_NAMES_TO_ASSET_TYPE"]
      735 NEWTABLE                         R13 2 0
      737 GETTABLEKS                       R14 R9 K258 ["UGC_BUNDLE_PARTS"]
      739 GETTABLEKS                       R14 R14 K221 ["LeftShoeAccessory"]
      741 GETIMPORT                        R15 K222 [Enum.AssetType.LeftShoeAccessory]
      743 SETTABLE                         R15 R13 R14
      744 GETTABLEKS                       R14 R9 K258 ["UGC_BUNDLE_PARTS"]
      746 GETTABLEKS                       R14 R14 K223 ["RightShoeAccessory"]
      748 GETIMPORT                        R15 K224 [Enum.AssetType.RightShoeAccessory]
      750 SETTABLE                         R15 R13 R14
      751 SETTABLEKS                       R13 R9 K260 ["UGC_BUNDLE_PART_NAMES_TO_ASSET_TYPE"]
      753 DUPTABLE                         R13 K261 [{["ClimbAnimation"] = "ClimbAnimation", ["FallAnimation"] = "FallAnimation", ["IdleAnimation"] = "IdleAnimation", ["JumpAnimation"] = "JumpAnimation", ["RunAnimation"] = "RunAnimation", ["SwimAnimation"] = "SwimAnimation", ["WalkAnimation"] = "WalkAnimation"}]
      754 SETTABLEKS                       R13 R9 K262 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      756 NEWTABLE                         R13 8 0
      758 GETTABLEKS                       R14 R9 K262 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      760 GETTABLEKS                       R14 R14 K225 ["ClimbAnimation"]
      762 GETIMPORT                        R15 K226 [Enum.AssetType.ClimbAnimation]
      764 SETTABLE                         R15 R13 R14
      765 GETTABLEKS                       R14 R9 K262 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      767 GETTABLEKS                       R14 R14 K227 ["FallAnimation"]
      769 GETIMPORT                        R15 K228 [Enum.AssetType.FallAnimation]
      771 SETTABLE                         R15 R13 R14
      772 GETTABLEKS                       R14 R9 K262 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      774 GETTABLEKS                       R14 R14 K229 ["IdleAnimation"]
      776 GETIMPORT                        R15 K230 [Enum.AssetType.IdleAnimation]
      778 SETTABLE                         R15 R13 R14
      779 GETTABLEKS                       R14 R9 K262 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      781 GETTABLEKS                       R14 R14 K231 ["JumpAnimation"]
      783 GETIMPORT                        R15 K232 [Enum.AssetType.JumpAnimation]
      785 SETTABLE                         R15 R13 R14
      786 GETTABLEKS                       R14 R9 K262 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      788 GETTABLEKS                       R14 R14 K233 ["RunAnimation"]
      790 GETIMPORT                        R15 K234 [Enum.AssetType.RunAnimation]
      792 SETTABLE                         R15 R13 R14
      793 GETTABLEKS                       R14 R9 K262 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      795 GETTABLEKS                       R14 R14 K235 ["SwimAnimation"]
      797 GETIMPORT                        R15 K236 [Enum.AssetType.SwimAnimation]
      799 SETTABLE                         R15 R13 R14
      800 GETTABLEKS                       R14 R9 K262 ["UGC_AVATAR_ANIMATIONS_PARTS"]
      802 GETTABLEKS                       R14 R14 K237 ["WalkAnimation"]
      804 GETIMPORT                        R15 K238 [Enum.AssetType.WalkAnimation]
      806 SETTABLE                         R15 R13 R14
      807 SETTABLEKS                       R13 R9 K263 ["UGC_AVATAR_ANIMATIONS_PART_NAMES_TO_ASSET_TYPE"]
      809 DUPTABLE                         R13 K264 [{"ClimbAnimation", "FallAnimation", "IdleAnimation", "JumpAnimation", "RunAnimation", "SwimAnimation", "WalkAnimation"}]
      810 NEWTABLE                         R14 0 1
      812 LOADK                            R15 K265 ["climb"]
      813 SETLIST                          R14 R15 1 [1]
      815 SETTABLEKS                       R14 R13 K225 ["ClimbAnimation"]
      817 NEWTABLE                         R14 0 1
      819 LOADK                            R15 K266 ["fall"]
      820 SETLIST                          R14 R15 1 [1]
      822 SETTABLEKS                       R14 R13 K227 ["FallAnimation"]
      824 NEWTABLE                         R14 0 1
      826 LOADK                            R15 K267 ["idle"]
      827 SETLIST                          R14 R15 1 [1]
      829 SETTABLEKS                       R14 R13 K229 ["IdleAnimation"]
      831 NEWTABLE                         R14 0 1
      833 LOADK                            R15 K268 ["jump"]
      834 SETLIST                          R14 R15 1 [1]
      836 SETTABLEKS                       R14 R13 K231 ["JumpAnimation"]
      838 NEWTABLE                         R14 0 1
      840 LOADK                            R15 K269 ["run"]
      841 SETLIST                          R14 R15 1 [1]
      843 SETTABLEKS                       R14 R13 K233 ["RunAnimation"]
      845 NEWTABLE                         R14 0 2
      847 LOADK                            R15 K270 ["swim"]
      848 LOADK                            R16 K271 ["swimidle"]
      849 SETLIST                          R14 R15 2 [1]
      851 SETTABLEKS                       R14 R13 K235 ["SwimAnimation"]
      853 NEWTABLE                         R14 0 1
      855 LOADK                            R15 K272 ["walk"]
      856 SETLIST                          R14 R15 1 [1]
      858 SETTABLEKS                       R14 R13 K237 ["WalkAnimation"]
      860 SETTABLEKS                       R13 R9 K273 ["AVATAR_ANIMATION_SUB_NAMES"]
      862 DUPTABLE                         R13 K264 [{"ClimbAnimation", "FallAnimation", "IdleAnimation", "JumpAnimation", "RunAnimation", "SwimAnimation", "WalkAnimation"}]
      863 DUPTABLE                         R14 K275 [{["climb"] = "ClimbAnim"}]
      864 SETTABLEKS                       R14 R13 K225 ["ClimbAnimation"]
      866 DUPTABLE                         R14 K277 [{["fall"] = "FallAnim"}]
      867 SETTABLEKS                       R14 R13 K227 ["FallAnimation"]
      869 DUPTABLE                         R14 K279 [{["idle"] = }]
      870 SETTABLEKS                       R14 R13 K229 ["IdleAnimation"]
      872 DUPTABLE                         R14 K281 [{["jump"] = "JumpAnim"}]
      873 SETTABLEKS                       R14 R13 K231 ["JumpAnimation"]
      875 DUPTABLE                         R14 K283 [{["run"] = "RunAnim"}]
      876 SETTABLEKS                       R14 R13 K233 ["RunAnimation"]
      878 DUPTABLE                         R14 K286 [{["swim"] = "SwimAnim", ["swimidle"] = "SwimIdleAnim"}]
      879 SETTABLEKS                       R14 R13 K235 ["SwimAnimation"]
      881 DUPTABLE                         R14 K288 [{["walk"] = "WalkAnim"}]
      882 SETTABLEKS                       R14 R13 K237 ["WalkAnimation"]
      884 SETTABLEKS                       R13 R9 K289 ["AVATAR_ANIMATION_INSTANCE_NAMES"]
      886 MOVE                             R13 R3
      887 CALL                             R13 0 1
      888 JUMPIFNOT                        R13 ; [+18]
      889 DUPTABLE                         R13 K293 [{["Classic"] = "Classic", ["ProportionsNormal"] = "ProportionsNormal", ["ProportionsSlender"] = "ProportionsSlender", ["Unknown"] = "Unknown"}]
      890 SETTABLEKS                       R13 R9 K294 ["BodyScaleTypes"]
      892 DUPTABLE                         R13 K295 [{"Classic", "ProportionsNormal", "ProportionsSlender"}]
      893 DUPTABLE                         R14 K303 [{["height"] = 1, ["width"] = 1, ["head"] = 1, ["proportion"] = 0, ["bodyType"] = 0}]
      894 SETTABLEKS                       R14 R13 K290 ["Classic"]
      896 DUPTABLE                         R14 K304 [{["height"] = 1, ["width"] = 1, ["head"] = 1, ["proportion"] = 0, ["bodyType"] = 1}]
      897 SETTABLEKS                       R14 R13 K291 ["ProportionsNormal"]
      899 DUPTABLE                         R14 K305 [{["height"] = 1, ["width"] = 1, ["head"] = 1, ["proportion"] = 1, ["bodyType"] = 1}]
      900 SETTABLEKS                       R14 R13 K292 ["ProportionsSlender"]
      902 SETTABLEKS                       R13 R9 K306 ["BodyScaleDefaults"]
      904 DUPTABLE                         R13 K312 [{["height"] = "BodyHeightScale", ["width"] = "BodyWidthScale", ["head"] = "HeadScale", ["bodyType"] = "BodyTypeScale", ["proportion"] = "BodyProportionScale"}]
      905 SETTABLEKS                       R13 R9 K313 ["bodyScaleNameToString"]
      907 DUPTABLE                         R13 K323 [{["NONE"] = "None", ["BEGIN"] = "Begin", ["VALIDATING"] = "Validating", ["SUCCESS"] = "Success", ["FAILURE"] = "Failure"}]
      908 SETTABLEKS                       R13 R9 K324 ["VALIDATION_STATE"]
      910 NEWTABLE                         R13 0 2
      912 LOADK                            R14 K325 ["rbxassetid://"]
      913 LOADK                            R15 K326 ["https://assetdelivery"]
      914 SETLIST                          R13 R14 2 [1]
      916 SETTABLEKS                       R13 R9 K327 ["assetIdStringPatterns"]
      918 NEWTABLE                         R13 0 10
      920 GETIMPORT                        R14 K204 [Enum.AssetType.DynamicHead]
      922 GETIMPORT                        R15 K216 [Enum.AssetType.EyebrowAccessory]
      924 GETIMPORT                        R16 K218 [Enum.AssetType.EyelashAccessory]
      926 GETIMPORT                        R17 K206 [Enum.AssetType.LeftArm]
      928 GETIMPORT                        R18 K208 [Enum.AssetType.LeftLeg]
      930 GETIMPORT                        R19 K222 [Enum.AssetType.LeftShoeAccessory]
      932 GETIMPORT                        R20 K210 [Enum.AssetType.RightArm]
      934 GETIMPORT                        R21 K212 [Enum.AssetType.RightLeg]
      936 GETIMPORT                        R22 K224 [Enum.AssetType.RightShoeAccessory]
      938 GETIMPORT                        R23 K214 [Enum.AssetType.Torso]
      940 SETLIST                          R13 R14 10 [1]
      942 SETTABLEKS                       R13 R9 K328 ["BODY_PARTS"]
      944 NEWTABLE                         R13 0 9
      946 GETIMPORT                        R14 K204 [Enum.AssetType.DynamicHead]
      948 GETIMPORT                        R15 K214 [Enum.AssetType.Torso]
      950 GETIMPORT                        R16 K206 [Enum.AssetType.LeftArm]
      952 GETIMPORT                        R17 K210 [Enum.AssetType.RightArm]
      954 GETIMPORT                        R18 K208 [Enum.AssetType.LeftLeg]
      956 GETIMPORT                        R19 K212 [Enum.AssetType.RightLeg]
      958 GETIMPORT                        R20 K220 [Enum.AssetType.HairAccessory]
      960 GETIMPORT                        R21 K216 [Enum.AssetType.EyebrowAccessory]
      962 GETIMPORT                        R22 K218 [Enum.AssetType.EyelashAccessory]
      964 SETLIST                          R13 R14 9 [1]
      966 SETTABLEKS                       R13 R9 K329 ["VAAS_SORTED_ASSET_TYPES"]
      968 NEWTABLE                         R13 0 7
      970 GETIMPORT                        R14 K226 [Enum.AssetType.ClimbAnimation]
      972 GETIMPORT                        R15 K228 [Enum.AssetType.FallAnimation]
      974 GETIMPORT                        R16 K230 [Enum.AssetType.IdleAnimation]
      976 GETIMPORT                        R17 K232 [Enum.AssetType.JumpAnimation]
      978 GETIMPORT                        R18 K234 [Enum.AssetType.RunAnimation]
      980 GETIMPORT                        R19 K236 [Enum.AssetType.SwimAnimation]
      982 GETIMPORT                        R20 K238 [Enum.AssetType.WalkAnimation]
      984 SETLIST                          R13 R14 7 [1]
      986 SETTABLEKS                       R13 R9 K330 ["ANIMATION_ASSET_TYPES_IN_DISPLAY_ORDER"]
      988 NEWTABLE                         R13 0 5
      990 GETIMPORT                        R14 K216 [Enum.AssetType.EyebrowAccessory]
      992 GETIMPORT                        R15 K218 [Enum.AssetType.EyelashAccessory]
      994 GETIMPORT                        R16 K332 [Enum.AssetType.FaceMakeup]
      996 GETIMPORT                        R17 K334 [Enum.AssetType.LipMakeup]
      998 GETIMPORT                        R18 K336 [Enum.AssetType.EyeMakeup]
     1000 SETLIST                          R13 R14 5 [1]
     1002 SETTABLEKS                       R13 R9 K337 ["MAKEUP_ASSET_TYPES"]
     1004 NEWTABLE                         R13 0 20
     1006 GETIMPORT                        R14 K339 [Enum.AssetType.Hat]
     1008 GETIMPORT                        R15 K220 [Enum.AssetType.HairAccessory]
     1010 GETIMPORT                        R16 K341 [Enum.AssetType.FaceAccessory]
     1012 GETIMPORT                        R17 K343 [Enum.AssetType.NeckAccessory]
     1014 GETIMPORT                        R18 K345 [Enum.AssetType.ShoulderAccessory]
     1016 GETIMPORT                        R19 K347 [Enum.AssetType.FrontAccessory]
     1018 GETIMPORT                        R20 K349 [Enum.AssetType.BackAccessory]
     1020 GETIMPORT                        R21 K351 [Enum.AssetType.WaistAccessory]
     1022 GETIMPORT                        R22 K353 [Enum.AssetType.TShirtAccessory]
     1024 GETIMPORT                        R23 K355 [Enum.AssetType.ShirtAccessory]
     1026 GETIMPORT                        R24 K357 [Enum.AssetType.PantsAccessory]
     1028 GETIMPORT                        R25 K359 [Enum.AssetType.JacketAccessory]
     1030 GETIMPORT                        R26 K361 [Enum.AssetType.SweaterAccessory]
     1032 GETIMPORT                        R27 K363 [Enum.AssetType.ShortsAccessory]
     1034 GETIMPORT                        R28 K365 [Enum.AssetType.DressSkirtAccessory]
     1036 GETIMPORT                        R29 K216 [Enum.AssetType.EyebrowAccessory]
     1038 SETLIST                          R13 R14 16 [1]
     1040 GETIMPORT                        R14 K218 [Enum.AssetType.EyelashAccessory]
     1042 GETIMPORT                        R15 K332 [Enum.AssetType.FaceMakeup]
     1044 GETIMPORT                        R16 K334 [Enum.AssetType.LipMakeup]
     1046 GETIMPORT                        R17 K336 [Enum.AssetType.EyeMakeup]
     1048 SETLIST                          R13 R14 4 [17]
     1050 SETTABLEKS                       R13 R9 K366 ["AVATAR_ITEM_UPDATE_ASSET_TYPES"]
     1052 MOVE                             R13 R4
     1053 CALL                             R13 0 1
     1054 JUMPIFNOT                        R13 ; [+9]
     1055 GETTABLEKS                       R14 R9 K122 ["ASSET_TYPES_2D"]
     1057 GETIMPORT                        R15 K368 [Enum.AssetType.AvatarBackground]
     1059 FASTCALL2                        TABLE_INSERT R14 R15 ; [+3]
     1061 GETIMPORT                        R13 K371 [table.insert]
     1063 CALL                             R13 2 0
     1064 RETURN                           R9 1
