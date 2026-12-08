PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["SCREENS"]
        3 GETTABLEKS                       R2 R2 K1 ["CONFIGURE_ASSET"]
        5 JUMPIFEQ                         R0 R2 ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["SCREENS"]
        3 GETTABLEKS                       R2 R2 K1 ["ASSET_TYPE_SELECTION"]
        5 JUMPIFEQ                         R0 R2 ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["SCREENS"]
        3 GETTABLEKS                       R2 R2 K1 ["UPLOADING_ASSET"]
        5 JUMPIFEQ                         R0 R2 ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["SCREENS"]
        3 GETTABLEKS                       R2 R2 K1 ["UPLOAD_ASSET_RESULT"]
        5 JUMPIFEQ                         R0 R2 ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 RETURN                           R1 1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["currentScreen"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["createElement"]
        7 LOADK                            R4 K3 ["Frame"]
        8 DUPTABLE                         R5 K7 [{["Size"], ["BackgroundTransparency"] = 1}]
        9 GETIMPORT                        R6 K10 [UDim2.fromScale]
       11 LOADN                            R7 1
       12 LOADN                            R8 1
       13 CALL                             R6 2 1
       14 SETTABLEKS                       R6 R5 K4 ["Size"]
       16 DUPTABLE                         R6 K15 [{"AssetConfig", "AssetTypeSelection", "AssetUpload", "AssetUploadResult"}]
       17 GETUPVAL                         R8 1
       18 GETTABLEKS                       R8 R8 K16 ["SCREENS"]
       20 GETTABLEKS                       R8 R8 K17 ["CONFIGURE_ASSET"]
       22 JUMPIFEQ                         R2 R8 ; [+2]
       24 LOADB                            R7 0 +1
       25 LOADB                            R7 1
       26 JUMPIFNOT                        R7 ; [+46]
       27 GETUPVAL                         R7 0
       28 GETTABLEKS                       R7 R7 K2 ["createElement"]
       30 GETUPVAL                         R8 2
       31 DUPTABLE                         R9 K25 [{"Size", "assetId", "assetTypeEnum", "onClose", "pluginGui", "owner", "groupId", "setOwner"}]
       32 GETIMPORT                        R10 K10 [UDim2.fromScale]
       34 LOADN                            R11 1
       35 LOADN                            R12 1
       36 CALL                             R10 2 1
       37 SETTABLEKS                       R10 R9 K4 ["Size"]
       39 GETTABLEKS                       R10 R1 K18 ["assetId"]
       41 SETTABLEKS                       R10 R9 K18 ["assetId"]
       43 GETUPVAL                         R11 3
       44 CALL                             R11 0 1
       45 JUMPIFNOT                        R11 ; [+2]
       46 LOADNIL                          R10
       47 JUMP                             ; [+2]
       48 GETTABLEKS                       R10 R1 K19 ["assetTypeEnum"]
       50 SETTABLEKS                       R10 R9 K19 ["assetTypeEnum"]
       52 GETTABLEKS                       R10 R1 K20 ["onClose"]
       54 SETTABLEKS                       R10 R9 K20 ["onClose"]
       56 GETTABLEKS                       R10 R1 K21 ["pluginGui"]
       58 SETTABLEKS                       R10 R9 K21 ["pluginGui"]
       60 GETTABLEKS                       R10 R1 K22 ["owner"]
       62 SETTABLEKS                       R10 R9 K22 ["owner"]
       64 GETTABLEKS                       R10 R1 K23 ["groupId"]
       66 SETTABLEKS                       R10 R9 K23 ["groupId"]
       68 GETTABLEKS                       R10 R1 K24 ["setOwner"]
       70 SETTABLEKS                       R10 R9 K24 ["setOwner"]
       72 CALL                             R7 2 1
       73 SETTABLEKS                       R7 R6 K11 ["AssetConfig"]
       75 GETUPVAL                         R8 1
       76 GETTABLEKS                       R8 R8 K16 ["SCREENS"]
       78 GETTABLEKS                       R8 R8 K26 ["ASSET_TYPE_SELECTION"]
       80 JUMPIFEQ                         R2 R8 ; [+2]
       82 LOADB                            R7 0 +1
       83 LOADB                            R7 1
       84 JUMPIFNOT                        R7 ; [+17]
       85 GETUPVAL                         R7 0
       86 GETTABLEKS                       R7 R7 K2 ["createElement"]
       88 GETUPVAL                         R8 4
       89 DUPTABLE                         R9 K27 [{"Size", "onClose"}]
       90 GETIMPORT                        R10 K10 [UDim2.fromScale]
       92 LOADN                            R11 1
       93 LOADN                            R12 1
       94 CALL                             R10 2 1
       95 SETTABLEKS                       R10 R9 K4 ["Size"]
       97 GETTABLEKS                       R10 R1 K20 ["onClose"]
       99 SETTABLEKS                       R10 R9 K20 ["onClose"]
      101 CALL                             R7 2 1
      102 SETTABLEKS                       R7 R6 K12 ["AssetTypeSelection"]
      104 GETUPVAL                         R8 1
      105 GETTABLEKS                       R8 R8 K16 ["SCREENS"]
      107 GETTABLEKS                       R8 R8 K28 ["UPLOADING_ASSET"]
      109 JUMPIFEQ                         R2 R8 ; [+2]
      111 LOADB                            R7 0 +1
      112 LOADB                            R7 1
      113 JUMPIFNOT                        R7 ; [+17]
      114 GETUPVAL                         R7 0
      115 GETTABLEKS                       R7 R7 K2 ["createElement"]
      117 GETUPVAL                         R8 5
      118 DUPTABLE                         R9 K27 [{"Size", "onClose"}]
      119 GETIMPORT                        R10 K10 [UDim2.fromScale]
      121 LOADN                            R11 1
      122 LOADN                            R12 1
      123 CALL                             R10 2 1
      124 SETTABLEKS                       R10 R9 K4 ["Size"]
      126 GETTABLEKS                       R10 R1 K20 ["onClose"]
      128 SETTABLEKS                       R10 R9 K20 ["onClose"]
      130 CALL                             R7 2 1
      131 SETTABLEKS                       R7 R6 K13 ["AssetUpload"]
      133 GETUPVAL                         R8 1
      134 GETTABLEKS                       R8 R8 K16 ["SCREENS"]
      136 GETTABLEKS                       R8 R8 K29 ["UPLOAD_ASSET_RESULT"]
      138 JUMPIFEQ                         R2 R8 ; [+2]
      140 LOADB                            R7 0 +1
      141 LOADB                            R7 1
      142 JUMPIFNOT                        R7 ; [+17]
      143 GETUPVAL                         R7 0
      144 GETTABLEKS                       R7 R7 K2 ["createElement"]
      146 GETUPVAL                         R8 6
      147 DUPTABLE                         R9 K27 [{"Size", "onClose"}]
      148 GETIMPORT                        R10 K10 [UDim2.fromScale]
      150 LOADN                            R11 1
      151 LOADN                            R12 1
      152 CALL                             R10 2 1
      153 SETTABLEKS                       R10 R9 K4 ["Size"]
      155 GETTABLEKS                       R10 R1 K20 ["onClose"]
      157 SETTABLEKS                       R10 R9 K20 ["onClose"]
      159 CALL                             R7 2 1
      160 SETTABLEKS                       R7 R6 K14 ["AssetUploadResult"]
      162 CALL                             R3 3 -1
      163 RETURN                           R3 -1

PROTO_5:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R0 R2
        5 DUPTABLE                         R2 K1 [{"currentScreen"}]
        6 GETTABLEKS                       R3 R0 K0 ["currentScreen"]
        8 SETTABLEKS                       R3 R2 K0 ["currentScreen"]
       10 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETTABLEKS                       R1 R0 K3 ["Packages"]
       13 GETIMPORT                        R2 K5 [require]
       15 GETTABLEKS                       R3 R1 K6 ["Roact"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R1 K7 ["RoactRodux"]
       22 CALL                             R3 1 1
       23 GETTABLEKS                       R4 R0 K8 ["Src"]
       25 GETTABLEKS                       R4 R4 K9 ["Components"]
       27 GETIMPORT                        R5 K5 [require]
       29 GETTABLEKS                       R6 R4 K10 ["AssetConfiguration"]
       31 GETTABLEKS                       R6 R6 K11 ["AssetConfig"]
       33 CALL                             R5 1 1
       34 GETIMPORT                        R6 K5 [require]
       36 GETTABLEKS                       R7 R4 K10 ["AssetConfiguration"]
       38 GETTABLEKS                       R7 R7 K12 ["AssetTypeSelection"]
       40 CALL                             R6 1 1
       41 GETIMPORT                        R7 K5 [require]
       43 GETTABLEKS                       R8 R4 K10 ["AssetConfiguration"]
       45 GETTABLEKS                       R8 R8 K13 ["AssetUpload"]
       47 CALL                             R7 1 1
       48 GETIMPORT                        R8 K5 [require]
       50 GETTABLEKS                       R9 R4 K10 ["AssetConfiguration"]
       52 GETTABLEKS                       R9 R9 K14 ["AssetUploadResult"]
       54 CALL                             R8 1 1
       55 GETIMPORT                        R9 K5 [require]
       57 GETTABLEKS                       R10 R0 K8 ["Src"]
       59 GETTABLEKS                       R10 R10 K15 ["Util"]
       61 GETTABLEKS                       R10 R10 K16 ["AssetConfigConstants"]
       63 CALL                             R9 1 1
       64 GETIMPORT                        R10 K5 [require]
       66 GETTABLEKS                       R11 R0 K8 ["Src"]
       68 GETTABLEKS                       R11 R11 K17 ["Flags"]
       70 GETTABLEKS                       R11 R11 K18 ["getFFlagToolboxAssetConfigSaveDefaults"]
       72 CALL                             R10 1 1
       73 DUPCLOSURE                       R11 K19 [PROTO_0]
       74 CAPTURE                          VAL R9
       75 DUPCLOSURE                       R12 K20 [PROTO_1]
       76 CAPTURE                          VAL R9
       77 DUPCLOSURE                       R13 K21 [PROTO_2]
       78 CAPTURE                          VAL R9
       79 DUPCLOSURE                       R14 K22 [PROTO_3]
       80 CAPTURE                          VAL R9
       81 GETTABLEKS                       R15 R2 K23 ["PureComponent"]
       83 LOADK                            R17 K24 ["ScreenSelect"]
       84 NAMECALL                         R15 R15 K25 ["extend"]
       86 CALL                             R15 2 1
       87 DUPCLOSURE                       R16 K26 [PROTO_4]
       88 CAPTURE                          VAL R2
       89 CAPTURE                          VAL R9
       90 CAPTURE                          VAL R5
       91 CAPTURE                          VAL R10
       92 CAPTURE                          VAL R6
       93 CAPTURE                          VAL R7
       94 CAPTURE                          VAL R8
       95 SETTABLEKS                       R16 R15 K27 ["render"]
       97 DUPCLOSURE                       R16 K28 [PROTO_5]
       98 GETTABLEKS                       R17 R3 K29 ["connect"]
      100 MOVE                             R18 R16
      101 CALL                             R17 1 1
      102 MOVE                             R18 R15
      103 CALL                             R17 1 -1
      104 RETURN                           R17 -1
