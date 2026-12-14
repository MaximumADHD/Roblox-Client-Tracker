PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["item"]
        2 GETTABLEKS                       R1 R1 K1 ["source"]
        4 JUMPIFNOTEQKS                    R1 K2 ["builtin"] ; [+15]
        6 GETTABLEKS                       R1 R0 K3 ["palette"]
        8 GETTABLEKS                       R1 R1 K4 ["GetBuiltinItemData"]
       10 GETTABLEKS                       R2 R0 K0 ["item"]
       12 GETTABLEKS                       R2 R2 K5 ["builtinItem"]
       14 CALL                             R1 1 1
       15 MOVE                             R2 R1
       16 JUMPIFNOT                        R2 ; [+2]
       17 GETTABLEKS                       R2 R1 K6 ["accessoryType"]
       19 RETURN                           R2 1
       20 GETTABLEKS                       R1 R0 K0 ["item"]
       22 GETTABLEKS                       R1 R1 K1 ["source"]
       24 GETUPVAL                         R2 0
       25 GETTABLEKS                       R2 R2 K7 ["SOURCE_MARKETPLACE"]
       27 JUMPIFNOTEQ                      R1 R2 ; [+49]
       29 GETTABLEKS                       R1 R0 K3 ["palette"]
       31 GETTABLEKS                       R1 R1 K8 ["PublishAssetType"]
       33 JUMPIFNOT                        R1 ; [+10]
       34 GETUPVAL                         R2 0
       35 GETTABLEKS                       R2 R2 K9 ["MARKETPLACE_PUBLISH_ASSET_TYPE_TO_MAKEUP_ASSET_TYPE"]
       37 GETTABLEKS                       R3 R0 K3 ["palette"]
       39 GETTABLEKS                       R3 R3 K8 ["PublishAssetType"]
       41 GETTABLE                         R1 R2 R3
       42 JUMPIFNOT                        R1 ; [+1]
       43 RETURN                           R1 1
       44 GETUPVAL                         R1 1
       45 CALL                             R1 0 1
       46 JUMPIFNOT                        R1 ; [+18]
       47 GETTABLEKS                       R1 R0 K3 ["palette"]
       49 GETTABLEKS                       R1 R1 K8 ["PublishAssetType"]
       51 GETIMPORT                        R2 K13 [Enum.AssetType.Shirt]
       53 JUMPIFEQ                         R1 R2 ; [+9]
       55 GETIMPORT                        R2 K15 [Enum.AssetType.TShirt]
       57 JUMPIFEQ                         R1 R2 ; [+5]
       59 GETIMPORT                        R2 K17 [Enum.AssetType.Pants]
       61 JUMPIFNOTEQ                      R1 R2 ; [+3]
       63 LOADK                            R2 K18 ["classic"]
       64 RETURN                           R2 1
       65 GETUPVAL                         R1 2
       66 GETTABLEKS                       R2 R0 K3 ["palette"]
       68 GETTABLEKS                       R2 R2 K19 ["Key"]
       70 CALL                             R1 1 2
       71 JUMPIFNOTEQKS                    R2 K20 ["clothing"] ; [+3]
       73 LOADK                            R3 K21 ["layered"]
       74 RETURN                           R3 1
       75 LOADK                            R3 K22 ["rigid"]
       76 RETURN                           R3 1
       77 GETTABLEKS                       R1 R0 K0 ["item"]
       79 GETTABLEKS                       R1 R1 K23 ["instance"]
       81 LOADK                            R3 K24 ["WrapLayer"]
       82 LOADB                            R4 1
       83 NAMECALL                         R1 R1 K25 ["FindFirstChildWhichIsA"]
       85 CALL                             R1 3 1
       86 JUMPIFEQKNIL                     R1 ; [+3]
       88 LOADK                            R1 K21 ["layered"]
       89 RETURN                           R1 1
       90 GETTABLEKS                       R1 R0 K0 ["item"]
       92 GETTABLEKS                       R1 R1 K23 ["instance"]
       94 LOADK                            R3 K26 ["WrapTextureTransfer"]
       95 LOADB                            R4 1
       96 NAMECALL                         R1 R1 K25 ["FindFirstChildWhichIsA"]
       98 CALL                             R1 3 1
       99 JUMPIFEQKNIL                     R1 ; [+3]
      101 LOADK                            R1 K27 ["makeup"]
      102 RETURN                           R1 1
      103 LOADK                            R1 K22 ["rigid"]
      104 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Types"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Src"]
       18 GETTABLEKS                       R3 R3 K8 ["Util"]
       20 GETTABLEKS                       R3 R3 K9 ["Constants"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Src"]
       27 GETTABLEKS                       R4 R4 K8 ["Util"]
       29 GETTABLEKS                       R4 R4 K10 ["getPaletteFromKey"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Src"]
       36 GETTABLEKS                       R5 R5 K11 ["Flags"]
       38 GETTABLEKS                       R5 R5 K12 ["getFFlagAvatarPreviewerClassicClothingPalettes"]
       40 CALL                             R4 1 1
       41 DUPCLOSURE                       R5 K13 [PROTO_0]
       42 CAPTURE                          VAL R2
       43 CAPTURE                          VAL R4
       44 CAPTURE                          VAL R3
       45 RETURN                           R5 1
