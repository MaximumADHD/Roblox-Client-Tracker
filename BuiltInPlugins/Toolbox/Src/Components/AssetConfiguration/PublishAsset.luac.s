PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 CALL                             R2 0 -1
        3 NAMECALL                         R0 R0 K0 ["OpenBrowserWindow"]
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["ASSET_MANAGER"]
        4 GETTABLEKS                       R2 R2 K1 ["CPC_EVENTS"]
        6 GETTABLEKS                       R2 R2 K2 ["IMPORT_ASSET_VERSION"]
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K3 ["AssetId"]
       11 GETUPVAL                         R4 2
       12 GETTABLEKS                       R4 R4 K4 ["AssetType"]
       14 NAMECALL                         R0 R0 K5 ["Fire"]
       16 CALL                             R0 4 0
       17 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["Localization"]
        9 NAMECALL                         R2 R2 K3 ["use"]
       11 CALL                             R2 1 1
       12 NEWTABLE                         R3 0 1
       14 DUPTABLE                         R4 K7 [{"text", "variant", "onActivated"}]
       15 LOADK                            R7 K8 ["AssetConfigVersions"]
       16 LOADK                            R8 K9 ["Appeal"]
       17 NAMECALL                         R5 R2 K10 ["getText"]
       19 CALL                             R5 3 1
       20 SETTABLEKS                       R5 R4 K4 ["text"]
       22 GETUPVAL                         R5 0
       23 GETTABLEKS                       R5 R5 K11 ["Enums"]
       25 GETTABLEKS                       R5 R5 K12 ["ButtonVariant"]
       27 GETTABLEKS                       R5 R5 K13 ["Standard"]
       29 SETTABLEKS                       R5 R4 K5 ["variant"]
       31 DUPCLOSURE                       R5 K14 [PROTO_0]
       32 CAPTURE                          UPVAL U2
       33 CAPTURE                          UPVAL U3
       34 SETTABLEKS                       R5 R4 K6 ["onActivated"]
       36 SETLIST                          R3 R4 1 [1]
       38 GETUPVAL                         R4 4
       39 GETTABLEKS                       R5 R0 K15 ["AssetType"]
       41 CALL                             R4 1 1
       42 JUMPIFNOT                        R4 ; [+29]
       43 DUPTABLE                         R6 K7 [{"text", "variant", "onActivated"}]
       44 LOADK                            R9 K8 ["AssetConfigVersions"]
       45 LOADK                            R10 K16 ["ImportNewVersion"]
       46 NAMECALL                         R7 R2 K10 ["getText"]
       48 CALL                             R7 3 1
       49 SETTABLEKS                       R7 R6 K4 ["text"]
       51 GETUPVAL                         R7 0
       52 GETTABLEKS                       R7 R7 K11 ["Enums"]
       54 GETTABLEKS                       R7 R7 K12 ["ButtonVariant"]
       56 GETTABLEKS                       R7 R7 K17 ["Emphasis"]
       58 SETTABLEKS                       R7 R6 K5 ["variant"]
       60 NEWCLOSURE                       R7 P1
       61 CAPTURE                          UPVAL U5
       62 CAPTURE                          UPVAL U6
       63 CAPTURE                          VAL R0
       64 SETTABLEKS                       R7 R6 K6 ["onActivated"]
       66 FASTCALL2                        TABLE_INSERT R3 R6 ; [+4]
       68 MOVE                             R5 R3
       69 GETIMPORT                        R4 K20 [table.insert]
       71 CALL                             R4 2 0
       72 GETUPVAL                         R4 7
       73 GETTABLEKS                       R4 R4 K21 ["createElement"]
       75 GETUPVAL                         R5 0
       76 GETTABLEKS                       R5 R5 K22 ["View"]
       78 DUPTABLE                         R6 K26 [{["tag"] = "row size-full-0 auto-y padding-medium gap-medium radius-medium bg-surface-300 stroke-emphasis", ["LayoutOrder"]}]
       79 GETTABLEKS                       R7 R0 K25 ["LayoutOrder"]
       81 SETTABLEKS                       R7 R6 K25 ["LayoutOrder"]
       83 DUPTABLE                         R7 K29 [{"Icon", "Content"}]
       84 GETUPVAL                         R8 7
       85 GETTABLEKS                       R8 R8 K21 ["createElement"]
       87 GETUPVAL                         R9 0
       88 GETTABLEKS                       R9 R9 K27 ["Icon"]
       90 DUPTABLE                         R10 K34 [{["LayoutOrder"] = 1, ["name"], ["size"], ["style"]}]
       91 GETUPVAL                         R11 0
       92 GETTABLEKS                       R11 R11 K11 ["Enums"]
       94 GETTABLEKS                       R11 R11 K35 ["IconName"]
       96 GETTABLEKS                       R11 R11 K36 ["TriangleExclamation"]
       98 SETTABLEKS                       R11 R10 K31 ["name"]
      100 GETUPVAL                         R11 0
      101 GETTABLEKS                       R11 R11 K11 ["Enums"]
      103 GETTABLEKS                       R11 R11 K37 ["IconSize"]
      105 GETTABLEKS                       R11 R11 K38 ["Small"]
      107 SETTABLEKS                       R11 R10 K32 ["size"]
      109 GETTABLEKS                       R11 R1 K39 ["Color"]
      111 GETTABLEKS                       R11 R11 K40 ["System"]
      113 GETTABLEKS                       R11 R11 K41 ["Warning"]
      115 SETTABLEKS                       R11 R10 K33 ["style"]
      117 CALL                             R8 2 1
      118 SETTABLEKS                       R8 R7 K27 ["Icon"]
      120 GETUPVAL                         R8 7
      121 GETTABLEKS                       R8 R8 K21 ["createElement"]
      123 GETUPVAL                         R9 0
      124 GETTABLEKS                       R9 R9 K22 ["View"]
      126 DUPTABLE                         R10 K44 [{["LayoutOrder"] = 2, ["tag"] = "col gap-xsmall fill auto-y"}]
      127 DUPTABLE                         R11 K48 [{"Title", "Description", "Buttons"}]
      128 GETUPVAL                         R12 7
      129 GETTABLEKS                       R12 R12 K21 ["createElement"]
      131 GETUPVAL                         R13 0
      132 GETTABLEKS                       R13 R13 K49 ["Text"]
      134 DUPTABLE                         R14 K51 [{["LayoutOrder"] = 1, ["Text"], ["tag"] = "text-title-small auto-xy"}]
      135 LOADK                            R17 K8 ["AssetConfigVersions"]
      136 LOADK                            R18 K52 ["RestrictedBannerTitle"]
      137 DUPTABLE                         R19 K54 [{"version"}]
      138 GETTABLEKS                       R21 R0 K55 ["AssetVersion"]
      140 FASTCALL1                        TOSTRING R21 ; [+2]
      141 GETIMPORT                        R20 K57 [tostring]
      143 CALL                             R20 1 1
      144 SETTABLEKS                       R20 R19 K53 ["version"]
      146 NAMECALL                         R15 R2 K10 ["getText"]
      148 CALL                             R15 4 1
      149 SETTABLEKS                       R15 R14 K49 ["Text"]
      151 CALL                             R12 2 1
      152 SETTABLEKS                       R12 R11 K45 ["Title"]
      154 GETUPVAL                         R12 7
      155 GETTABLEKS                       R12 R12 K21 ["createElement"]
      157 GETUPVAL                         R13 0
      158 GETTABLEKS                       R13 R13 K49 ["Text"]
      160 DUPTABLE                         R14 K59 [{["LayoutOrder"] = 2, ["Text"], ["tag"] = "text-body-small auto-xy padding-bottom-small"}]
      161 LOADK                            R17 K8 ["AssetConfigVersions"]
      162 LOADK                            R18 K60 ["RestrictedBannerDescription"]
      163 NAMECALL                         R15 R2 K10 ["getText"]
      165 CALL                             R15 3 1
      166 SETTABLEKS                       R15 R14 K49 ["Text"]
      168 CALL                             R12 2 1
      169 SETTABLEKS                       R12 R11 K46 ["Description"]
      171 GETUPVAL                         R12 7
      172 GETTABLEKS                       R12 R12 K21 ["createElement"]
      174 GETUPVAL                         R13 0
      175 GETTABLEKS                       R13 R13 K61 ["ButtonGroup"]
      177 DUPTABLE                         R14 K64 [{["LayoutOrder"] = 3, ["size"], ["buttons"]}]
      178 GETUPVAL                         R15 0
      179 GETTABLEKS                       R15 R15 K11 ["Enums"]
      181 GETTABLEKS                       R15 R15 K65 ["InputSize"]
      183 GETTABLEKS                       R15 R15 K66 ["XSmall"]
      185 SETTABLEKS                       R15 R14 K32 ["size"]
      187 SETTABLEKS                       R3 R14 K63 ["buttons"]
      189 CALL                             R12 2 1
      190 SETTABLEKS                       R12 R11 K47 ["Buttons"]
      192 CALL                             R8 3 1
      193 SETTABLEKS                       R8 R7 K28 ["Content"]
      195 CALL                             R4 3 -1
      196 RETURN                           R4 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["getMarketplaceAssetConfigUrl"]
        4 GETUPVAL                         R3 2
        5 GETTABLEKS                       R3 R3 K1 ["props"]
        7 GETTABLEKS                       R3 R3 K2 ["assetId"]
        9 CALL                             R2 1 -1
       10 NAMECALL                         R0 R0 K3 ["OpenBrowserWindow"]
       12 CALL                             R0 -1 0
       13 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["getMarketplaceOnboardingUrl"]
        4 CALL                             R2 0 -1
        5 NAMECALL                         R0 R0 K1 ["OpenBrowserWindow"]
        7 CALL                             R0 -1 0
        8 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["baseFrameRef"]
        3 GETTABLEKS                       R0 R0 K1 ["current"]
        5 JUMPIFNOT                        R0 ; [+52]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K2 ["listLayoutRef"]
        9 GETTABLEKS                       R0 R0 K1 ["current"]
       11 JUMPIFNOT                        R0 ; [+46]
       12 GETUPVAL                         R0 0
       13 GETTABLEKS                       R0 R0 K0 ["baseFrameRef"]
       15 GETTABLEKS                       R0 R0 K1 ["current"]
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K2 ["listLayoutRef"]
       20 GETTABLEKS                       R1 R1 K1 ["current"]
       22 GETTABLEKS                       R4 R1 K4 ["AbsoluteContentSize"]
       24 GETTABLEKS                       R4 R4 K5 ["y"]
       26 ADDK                             R3 R4 K3 [48]
       27 GETUPVAL                         R4 0
       28 GETTABLEKS                       R4 R4 K6 ["state"]
       30 GETTABLEKS                       R4 R4 K7 ["maxDropdownPosition"]
       32 FASTCALL2                        MATH_MAX R3 R4 ; [+3]
       34 GETIMPORT                        R2 K10 [math.max]
       36 CALL                             R2 2 1
       37 GETIMPORT                        R3 K13 [UDim2.new]
       39 GETUPVAL                         R4 1
       40 GETTABLEKS                       R4 R4 K14 ["Size"]
       42 GETTABLEKS                       R4 R4 K15 ["X"]
       44 GETTABLEKS                       R4 R4 K16 ["Scale"]
       46 GETUPVAL                         R5 1
       47 GETTABLEKS                       R5 R5 K14 ["Size"]
       49 GETTABLEKS                       R5 R5 K15 ["X"]
       51 GETTABLEKS                       R5 R5 K17 ["Offset"]
       53 LOADN                            R6 0
       54 MOVE                             R7 R2
       55 CALL                             R3 4 1
       56 SETTABLEKS                       R3 R0 K18 ["CanvasSize"]
       58 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["state"]
        4 GETTABLEKS                       R1 R1 K1 ["maxDropdownPosition"]
        6 JUMPIFNOTLT                      R1 R0 ; [+13]
        8 GETUPVAL                         R0 1
        9 DUPTABLE                         R2 K2 [{"maxDropdownPosition"}]
       10 GETUPVAL                         R3 0
       11 SETTABLEKS                       R3 R2 K1 ["maxDropdownPosition"]
       13 NAMECALL                         R0 R0 K3 ["setState"]
       15 CALL                             R0 2 0
       16 GETUPVAL                         R0 1
       17 GETTABLEKS                       R0 R0 K4 ["refreshCanvas"]
       19 CALL                             R0 0 0
       20 GETUPVAL                         R0 1
       21 GETUPVAL                         R2 2
       22 GETUPVAL                         R3 0
       23 NAMECALL                         R0 R0 K5 ["bumpCanvas"]
       25 CALL                             R0 3 0
       26 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R2 R0 K0 ["current"]
        2 JUMPIFNOT                        R2 ; [+48]
        3 LOADN                            R3 0
        4 JUMPIFNOTLT                      R3 R1 ; [+46]
        6 GETTABLEKS                       R6 R0 K0 ["current"]
        8 GETTABLEKS                       R6 R6 K2 ["AbsolutePosition"]
       10 GETTABLEKS                       R6 R6 K3 ["Y"]
       12 GETUPVAL                         R7 0
       13 GETTABLEKS                       R7 R7 K4 ["baseFrameRef"]
       15 GETTABLEKS                       R7 R7 K0 ["current"]
       17 GETTABLEKS                       R7 R7 K5 ["CanvasPosition"]
       19 GETTABLEKS                       R7 R7 K3 ["Y"]
       21 ADD                              R5 R6 R7
       22 GETUPVAL                         R7 0
       23 GETTABLEKS                       R7 R7 K4 ["baseFrameRef"]
       25 GETTABLEKS                       R7 R7 K0 ["current"]
       27 GETTABLEKS                       R7 R7 K2 ["AbsolutePosition"]
       29 GETTABLEKS                       R7 R7 K3 ["Y"]
       31 MINUS                            R6 R7
       32 ADD                              R4 R5 R6
       33 SUBK                             R3 R4 K1 [24]
       34 ADDK                             R7 R3 K1 [24]
       35 GETTABLEKS                       R8 R0 K0 ["current"]
       37 GETTABLEKS                       R8 R8 K6 ["AbsoluteSize"]
       39 GETTABLEKS                       R8 R8 K3 ["Y"]
       41 ADD                              R6 R7 R8
       42 ADD                              R5 R6 R1
       43 ADDK                             R4 R5 K1 [24]
       44 GETIMPORT                        R5 K8 [spawn]
       46 NEWCLOSURE                       R6 P0
       47 CAPTURE                          VAL R4
       48 CAPTURE                          UPVAL U0
       49 CAPTURE                          VAL R3
       50 CALL                             R5 1 0
       51 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"validationState"}]
        2 SETTABLEKS                       R0 R3 K0 ["validationState"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"validationFailureReasons"}]
        2 SETTABLEKS                       R0 R3 K0 ["validationFailureReasons"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"ugcBundleValidationResults"}]
        2 SETTABLEKS                       R0 R3 K0 ["ugcBundleValidationResults"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"currentAssetType"}]
        2 SETTABLEKS                       R0 R3 K0 ["currentAssetType"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_12:
        0 DUPTABLE                         R2 K6 [{[1] = 0, ["validationState"], ["validationFailureReasons"], ["ugcBundleValidationResults"], ["currentAssetType"]}]
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K7 ["VALIDATION_STATE"]
        4 GETTABLEKS                       R3 R3 K8 ["NONE"]
        6 SETTABLEKS                       R3 R2 K2 ["validationState"]
        8 NEWTABLE                         R3 0 0
       10 SETTABLEKS                       R3 R2 K3 ["validationFailureReasons"]
       12 NEWTABLE                         R3 0 0
       14 SETTABLEKS                       R3 R2 K4 ["ugcBundleValidationResults"]
       16 GETTABLEKS                       R3 R1 K9 ["assetTypeEnum"]
       18 SETTABLEKS                       R3 R2 K5 ["currentAssetType"]
       20 SETTABLEKS                       R2 R0 K10 ["state"]
       22 GETUPVAL                         R2 1
       23 GETTABLEKS                       R2 R2 K11 ["createRef"]
       25 CALL                             R2 0 1
       26 SETTABLEKS                       R2 R0 K12 ["baseFrameRef"]
       28 GETUPVAL                         R2 1
       29 GETTABLEKS                       R2 R2 K11 ["createRef"]
       31 CALL                             R2 0 1
       32 SETTABLEKS                       R2 R0 K13 ["listLayoutRef"]
       34 NEWCLOSURE                       R2 P0
       35 CAPTURE                          UPVAL U2
       36 CAPTURE                          UPVAL U3
       37 CAPTURE                          VAL R0
       38 SETTABLEKS                       R2 R0 K14 ["onClickConfigurePriceUrl"]
       40 GETUPVAL                         R2 4
       41 CALL                             R2 0 1
       42 JUMPIFNOT                        R2 ; [+5]
       43 DUPCLOSURE                       R2 K15 [PROTO_4]
       44 CAPTURE                          UPVAL U2
       45 CAPTURE                          UPVAL U3
       46 SETTABLEKS                       R2 R0 K16 ["onClickOnboardLink"]
       48 NEWCLOSURE                       R2 P2
       49 CAPTURE                          VAL R0
       50 CAPTURE                          VAL R1
       51 SETTABLEKS                       R2 R0 K17 ["refreshCanvas"]
       53 NEWCLOSURE                       R2 P3
       54 CAPTURE                          VAL R0
       55 SETTABLEKS                       R2 R0 K18 ["updateMaxDropdownPosition"]
       57 NEWCLOSURE                       R2 P4
       58 CAPTURE                          VAL R0
       59 SETTABLEKS                       R2 R0 K19 ["setValidationState"]
       61 NEWCLOSURE                       R2 P5
       62 CAPTURE                          VAL R0
       63 SETTABLEKS                       R2 R0 K20 ["setValidationFailureReasons"]
       65 NEWCLOSURE                       R2 P6
       66 CAPTURE                          VAL R0
       67 SETTABLEKS                       R2 R0 K21 ["setUGCBundleValidationResults"]
       69 NEWCLOSURE                       R2 P7
       70 CAPTURE                          VAL R0
       71 SETTABLEKS                       R2 R0 K22 ["setCurrentAssetType"]
       73 RETURN                           R0 0

PROTO_13:
        0 GETTABLEKS                       R3 R0 K0 ["baseFrameRef"]
        2 GETTABLEKS                       R3 R3 K1 ["current"]
        4 JUMPIFNOT                        R3 ; [+44]
        5 GETTABLEKS                       R3 R0 K0 ["baseFrameRef"]
        7 GETTABLEKS                       R3 R3 K1 ["current"]
        9 GETTABLEKS                       R4 R3 K2 ["CanvasPosition"]
       11 GETTABLEKS                       R4 R4 K3 ["Y"]
       13 GETTABLEKS                       R5 R3 K4 ["AbsoluteSize"]
       15 GETTABLEKS                       R5 R5 K3 ["Y"]
       17 JUMPIFNOTLT                      R1 R4 ; [+15]
       19 GETIMPORT                        R6 K7 [Vector2.new]
       21 LOADN                            R7 0
       22 LOADN                            R9 0
       23 FASTCALL2                        MATH_MAX R9 R1 ; [+4]
       25 MOVE                             R10 R1
       26 GETIMPORT                        R8 K10 [math.max]
       28 CALL                             R8 2 1
       29 CALL                             R6 2 1
       30 SETTABLEKS                       R6 R3 K2 ["CanvasPosition"]
       32 RETURN                           R0 0
       33 ADD                              R6 R4 R5
       34 JUMPIFNOTLT                      R6 R2 ; [+14]
       36 GETIMPORT                        R6 K7 [Vector2.new]
       38 LOADN                            R7 0
       39 LOADN                            R9 0
       40 SUB                              R10 R2 R5
       41 FASTCALL2                        MATH_MAX R9 R10 ; [+3]
       43 GETIMPORT                        R8 K10 [math.max]
       45 CALL                             R8 2 1
       46 CALL                             R6 2 1
       47 SETTABLEKS                       R6 R3 K2 ["CanvasPosition"]
       49 RETURN                           R0 0

PROTO_14:
        0 GETTABLEKS                       R5 R0 K0 ["props"]
        2 GETUPVAL                         R6 0
        3 GETTABLEKS                       R6 R6 K1 ["isUGCBundleType"]
        5 MOVE                             R7 R3
        6 CALL                             R6 1 1
        7 JUMPIF                           R6 ; [+2]
        8 LOADNIL                          R6
        9 RETURN                           R6 1
       10 GETUPVAL                         R6 0
       11 GETTABLEKS                       R6 R6 K2 ["getOptionalBodyPartsNotFound"]
       13 MOVE                             R7 R1
       14 MOVE                             R8 R2
       15 MOVE                             R9 R3
       16 CALL                             R6 3 1
       17 JUMPIFNOT                        R6 ; [+4]
       18 LENGTH                           R7 R6
       19 LOADN                            R8 0
       20 JUMPIFNOTLE                      R7 R8 ; [+3]
       22 LOADNIL                          R7
       23 RETURN                           R7 1
       24 NEWTABLE                         R7 1 0
       26 GETUPVAL                         R8 1
       27 GETTABLEKS                       R8 R8 K3 ["new"]
       29 CALL                             R8 0 1
       30 GETUPVAL                         R9 2
       31 GETTABLEKS                       R9 R9 K4 ["createElement"]
       33 GETUPVAL                         R10 3
       34 GETTABLEKS                       R10 R10 K5 ["Text"]
       36 DUPTABLE                         R11 K9 [{["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left text-align-y-center content-inverse-muted", ["LayoutOrder"], ["Text"]}]
       37 NAMECALL                         R12 R8 K10 ["getNextOrder"]
       39 CALL                             R12 1 1
       40 SETTABLEKS                       R12 R11 K8 ["LayoutOrder"]
       42 GETTABLEKS                       R12 R5 K11 ["Localization"]
       44 LOADK                            R14 K12 ["AssetConfig"]
       45 LOADK                            R15 K13 ["UGCMissingOptionalPartsMessage"]
       46 NAMECALL                         R12 R12 K14 ["getText"]
       48 CALL                             R12 3 1
       49 SETTABLEKS                       R12 R11 K5 ["Text"]
       51 CALL                             R9 2 1
       52 SETTABLEKS                       R9 R7 K15 ["OptionalPartsMessage"]
       54 MOVE                             R9 R6
       55 LOADNIL                          R10
       56 LOADNIL                          R11
       57 FORGPREP                         R9
       58 GETUPVAL                         R15 4
       59 GETTABLEKS                       R16 R5 K11 ["Localization"]
       61 CALL                             R15 1 1
       62 GETTABLE                         R14 R15 R13
       63 JUMPIFEQKNIL                     R14 ; [+19]
       65 GETTABLEKS                       R15 R13 K16 ["Name"]
       67 GETUPVAL                         R16 2
       68 GETTABLEKS                       R16 R16 K4 ["createElement"]
       70 GETUPVAL                         R17 3
       71 GETTABLEKS                       R17 R17 K5 ["Text"]
       73 DUPTABLE                         R18 K9 [{["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left text-align-y-center content-inverse-muted", ["LayoutOrder"], ["Text"]}]
       74 NAMECALL                         R19 R8 K10 ["getNextOrder"]
       76 CALL                             R19 1 1
       77 SETTABLEKS                       R19 R18 K8 ["LayoutOrder"]
       79 SETTABLEKS                       R14 R18 K5 ["Text"]
       81 CALL                             R16 2 1
       82 SETTABLE                         R16 R7 R15
       83 FORGLOOP                         R9 2 ; [-26]
       85 RETURN                           R7 1

PROTO_15:
        0 GETTABLEKS                       R4 R0 K0 ["props"]
        2 GETUPVAL                         R5 0
        3 GETTABLEKS                       R5 R5 K1 ["isUGCBundleType"]
        5 MOVE                             R6 R2
        6 CALL                             R5 1 1
        7 JUMPIF                           R5 ; [+2]
        8 LOADNIL                          R5
        9 RETURN                           R5 1
       10 GETUPVAL                         R5 0
       11 GETTABLEKS                       R5 R5 K2 ["getUnknownMeshPartNames"]
       13 MOVE                             R6 R1
       14 CALL                             R5 1 1
       15 JUMPIFNOT                        R5 ; [+4]
       16 LENGTH                           R6 R5
       17 LOADN                            R7 0
       18 JUMPIFNOTLE                      R6 R7 ; [+3]
       20 LOADNIL                          R6
       21 RETURN                           R6 1
       22 NEWTABLE                         R6 1 0
       24 GETUPVAL                         R7 1
       25 GETTABLEKS                       R7 R7 K3 ["new"]
       27 CALL                             R7 0 1
       28 GETUPVAL                         R8 2
       29 GETTABLEKS                       R8 R8 K4 ["createElement"]
       31 GETUPVAL                         R9 3
       32 GETTABLEKS                       R9 R9 K5 ["Text"]
       34 DUPTABLE                         R10 K9 [{["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left text-align-y-center content-inverse-muted", ["LayoutOrder"], ["Text"]}]
       35 NAMECALL                         R11 R7 K10 ["getNextOrder"]
       37 CALL                             R11 1 1
       38 SETTABLEKS                       R11 R10 K8 ["LayoutOrder"]
       40 GETTABLEKS                       R11 R4 K11 ["Localization"]
       42 LOADK                            R13 K12 ["AssetConfig"]
       43 LOADK                            R14 K13 ["UGCUnknownMeshPartsMessage"]
       44 NAMECALL                         R11 R11 K14 ["getText"]
       46 CALL                             R11 3 1
       47 SETTABLEKS                       R11 R10 K5 ["Text"]
       49 CALL                             R8 2 1
       50 SETTABLEKS                       R8 R6 K15 ["OptionalPartsMessage"]
       52 MOVE                             R8 R5
       53 LOADNIL                          R9
       54 LOADNIL                          R10
       55 FORGPREP                         R8
       56 GETUPVAL                         R13 2
       57 GETTABLEKS                       R13 R13 K4 ["createElement"]
       59 GETUPVAL                         R14 3
       60 GETTABLEKS                       R14 R14 K5 ["Text"]
       62 DUPTABLE                         R15 K9 [{["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left text-align-y-center content-inverse-muted", ["LayoutOrder"], ["Text"]}]
       63 NAMECALL                         R16 R7 K10 ["getNextOrder"]
       65 CALL                             R16 1 1
       66 SETTABLEKS                       R16 R15 K8 ["LayoutOrder"]
       68 SETTABLEKS                       R12 R15 K5 ["Text"]
       70 CALL                             R13 2 1
       71 SETTABLE                         R13 R6 R12
       72 FORGLOOP                         R8 2 ; [-17]
       74 RETURN                           R6 1

PROTO_16:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["from"]
        3 MOVE                             R2 R0
        4 LOADB                            R3 1
        5 LOADB                            R4 1
        6 CALL                             R1 3 -1
        7 RETURN                           R1 -1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["baseFrameRef"]
        3 GETTABLEKS                       R1 R1 K1 ["current"]
        5 JUMPIFNOT                        R1 ; [+26]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["baseFrameRef"]
        9 GETTABLEKS                       R1 R1 K1 ["current"]
       11 GETIMPORT                        R2 K4 [UDim2.new]
       13 GETUPVAL                         R3 1
       14 GETTABLEKS                       R3 R3 K5 ["X"]
       16 GETTABLEKS                       R3 R3 K6 ["Scale"]
       18 GETUPVAL                         R4 1
       19 GETTABLEKS                       R4 R4 K5 ["X"]
       21 GETTABLEKS                       R4 R4 K7 ["Offset"]
       23 LOADN                            R5 0
       24 GETTABLEKS                       R7 R0 K9 ["AbsoluteContentSize"]
       26 GETTABLEKS                       R7 R7 K10 ["y"]
       28 ADDK                             R6 R7 K8 [48]
       29 CALL                             R2 4 1
       30 SETTABLEKS                       R2 R1 K11 ["CanvasSize"]
       32 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["setFieldError"]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K2 ["FIELD_NAMES"]
        8 GETTABLEKS                       R2 R2 K3 ["Title"]
       10 MOVE                             R3 R0
       11 CALL                             R1 2 0
       12 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["setFieldError"]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K2 ["FIELD_NAMES"]
        8 GETTABLEKS                       R2 R2 K3 ["Description"]
       10 MOVE                             R3 R0
       11 CALL                             R1 2 0
       12 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["OpenBrowserWindow"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_21:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R3 R2 K2 ["Size"]
        8 GETTABLEKS                       R4 R2 K3 ["LayoutOrder"]
       10 GETTABLEKS                       R5 R2 K4 ["allowCopy"]
       12 GETTABLEKS                       R6 R2 K5 ["allowSelectPrivate"]
       14 GETTABLEKS                       R7 R2 K6 ["name"]
       16 GETTABLEKS                       R8 R2 K7 ["description"]
       18 GETTABLEKS                       R9 R2 K8 ["owner"]
       20 GETTABLEKS                       R10 R2 K9 ["copyOn"]
       22 GETTABLEKS                       R11 R2 K10 ["allowComment"]
       24 GETTABLEKS                       R12 R2 K11 ["commentOn"]
       26 GETTABLEKS                       R13 R2 K12 ["deleteLocal"]
       28 GETTABLEKS                       R14 R2 K13 ["assetTypeEnum"]
       30 GETTABLEKS                       R15 R2 K14 ["isAssetPublic"]
       32 GETUPVAL                         R16 0
       33 GETTABLEKS                       R16 R16 K15 ["additionalImages"]
       35 GETTABLEKS                       R16 R16 K16 ["MaxThumbnails"]
       37 GETIMPORT                        R18 K20 [Enum.AssetType.Audio]
       39 JUMPIFEQ                         R14 R18 ; [+2]
       41 LOADB                            R17 0 +1
       42 LOADB                            R17 1
       43 GETIMPORT                        R19 K22 [Enum.AssetType.Video]
       45 JUMPIFEQ                         R14 R19 ; [+2]
       47 LOADB                            R18 0 +1
       48 LOADB                            R18 1
       49 GETIMPORT                        R20 K24 [Enum.AssetType.Model]
       51 JUMPIFEQ                         R14 R20 ; [+2]
       53 LOADB                            R19 0 +1
       54 LOADB                            R19 1
       55 GETIMPORT                        R21 K26 [Enum.AssetType.Plugin]
       57 JUMPIFEQ                         R14 R21 ; [+2]
       59 LOADB                            R20 0 +1
       60 LOADB                            R20 1
       61 GETIMPORT                        R22 K28 [Enum.AssetType.Animation]
       63 JUMPIFEQ                         R14 R22 ; [+2]
       65 LOADB                            R21 0 +1
       66 LOADB                            R21 1
       67 MOVE                             R22 R21
       68 JUMPIFNOT                        R22 ; [+18]
       69 LOADB                            R22 0
       70 GETTABLEKS                       R23 R2 K29 ["instances"]
       72 JUMPIFEQKNIL                     R23 ; [+14]
       74 LOADB                            R22 0
       75 GETTABLEKS                       R24 R2 K29 ["instances"]
       77 GETTABLEN                        R23 R24 1
       78 JUMPIFEQKNIL                     R23 ; [+8]
       80 GETTABLEKS                       R23 R2 K29 ["instances"]
       82 GETTABLEN                        R22 R23 1
       83 LOADK                            R24 K30 ["CurveAnimation"]
       84 NAMECALL                         R22 R22 K31 ["IsA"]
       86 CALL                             R22 2 1
       87 GETUPVAL                         R23 1
       88 GETTABLEKS                       R23 R23 K32 ["isCreatorStoreAssetNotIncludingAnimation"]
       90 MOVE                             R24 R14
       91 CALL                             R23 1 1
       92 GETTABLEKS                       R26 R2 K33 ["assetId"]
       94 FASTCALL1                        TYPEOF R26 ; [+2]
       95 GETIMPORT                        R25 K35 [typeof]
       97 CALL                             R25 1 1
       98 JUMPIFNOTEQKS                    R25 K36 ["number"] ; [+8]
      100 GETUPVAL                         R24 2
      101 GETTABLEKS                       R24 R24 K37 ["constructCreatorStoreConfigurationUrl"]
      103 GETTABLEKS                       R25 R2 K33 ["assetId"]
      105 CALL                             R24 1 1
      106 JUMP                             ; [+4]
      107 GETUPVAL                         R24 3
      108 GETTABLEKS                       R24 R24 K38 ["getCreatorDashboardBaseUrl"]
      110 CALL                             R24 0 1
      111 GETTABLEKS                       R25 R2 K39 ["onNameChange"]
      113 GETTABLEKS                       R26 R2 K40 ["onDescChange"]
      115 GETTABLEKS                       R27 R2 K41 ["onOwnerSelected"]
      117 GETTABLEKS                       R28 R2 K42 ["onCategoryChange"]
      119 GETTABLEKS                       R29 R2 K43 ["onSharingChanged"]
      121 GETTABLEKS                       R30 R2 K44 ["toggleCopy"]
      123 GETTABLEKS                       R31 R2 K45 ["toggleComment"]
      125 GETTABLEKS                       R32 R2 K46 ["toggleDeleteLocal"]
      127 GETTABLEKS                       R33 R2 K47 ["publishingRequirements"]
      129 GETTABLEKS                       R34 R2 K48 ["publishingRestriction"]
      131 JUMPIFNOT                        R33 ; [+3]
      132 GETTABLEKS                       R35 R33 K49 ["verification"]
      134 JUMP                             ; [+1]
      135 LOADNIL                          R35
      136 JUMPIFNOT                        R35 ; [+11]
      137 GETTABLEKS                       R37 R35 K50 ["supportedTypes"]
      139 JUMPIFNOT                        R37 ; [+8]
      140 GETTABLEKS                       R38 R35 K50 ["supportedTypes"]
      142 LENGTH                           R37 R38
      143 JUMPIFNOTEQKN                    R37 K51 [0] ; [+2]
      145 LOADB                            R36 0 +1
      146 LOADB                            R36 1
      147 JUMP                             ; [+1]
      148 LOADB                            R36 0
      149 MOVE                             R37 R35
      150 JUMPIFNOT                        R37 ; [+2]
      151 GETTABLEKS                       R37 R35 K52 ["isVerified"]
      153 AND                              R38 R37 R20
      154 GETTABLEKS                       R39 R2 K53 ["displayOwnership"]
      156 GETTABLEKS                       R40 R2 K54 ["displayCopy"]
      158 GETTABLEKS                       R41 R2 K55 ["displayComment"]
      160 JUMPIFNOT                        R20 ; [+2]
      161 LOADB                            R42 0
      162 JUMP                             ; [+2]
      163 GETTABLEKS                       R42 R2 K56 ["displayAssetType"]
      165 GETTABLEKS                       R43 R2 K57 ["displaySharing"]
      167 GETTABLEKS                       R44 R2 K58 ["displayAssetTypeSelection"]
      169 GETUPVAL                         R46 4
      170 NOT                              R45 R46
      171 JUMPIFNOT                        R20 ; [+3]
      172 GETTABLEKS                       R46 R2 K59 ["allowedAssetTypesForRelease"]
      174 JUMP                             ; [+1]
      175 LOADNIL                          R46
      176 GETTABLEKS                       R47 R2 K60 ["allowedAssetTypesForFree"]
      178 JUMPIFNOT                        R20 ; [+3]
      179 GETTABLEKS                       R48 R2 K61 ["newAssetStatus"]
      181 JUMP                             ; [+1]
      182 LOADNIL                          R48
      183 JUMPIFNOT                        R20 ; [+3]
      184 GETTABLEKS                       R49 R2 K62 ["currentAssetStatus"]
      186 JUMP                             ; [+1]
      187 LOADNIL                          R49
      188 JUMPIFNOT                        R20 ; [+3]
      189 GETTABLEKS                       R50 R2 K63 ["onStatusChange"]
      191 JUMP                             ; [+1]
      192 LOADNIL                          R50
      193 JUMPIFNOT                        R20 ; [+3]
      194 GETTABLEKS                       R51 R2 K64 ["price"]
      196 JUMP                             ; [+1]
      197 LOADNIL                          R51
      198 JUMPIFNOT                        R20 ; [+3]
      199 GETTABLEKS                       R52 R2 K65 ["minPrice"]
      201 JUMP                             ; [+1]
      202 LOADNIL                          R52
      203 JUMPIFNOT                        R20 ; [+3]
      204 GETTABLEKS                       R53 R2 K66 ["maxPrice"]
      206 JUMP                             ; [+1]
      207 LOADNIL                          R53
      208 JUMPIFNOT                        R20 ; [+3]
      209 GETTABLEKS                       R54 R2 K67 ["feeRate"]
      211 JUMP                             ; [+1]
      212 LOADNIL                          R54
      213 JUMPIFNOT                        R20 ; [+3]
      214 GETTABLEKS                       R55 R2 K68 ["isPriceValid"]
      216 JUMP                             ; [+1]
      217 LOADNIL                          R55
      218 JUMPIFNOT                        R20 ; [+3]
      219 GETTABLEKS                       R56 R2 K69 ["onPriceChange"]
      221 JUMP                             ; [+1]
      222 LOADNIL                          R56
      223 JUMPIFNOT                        R20 ; [+12]
      224 GETUPVAL                         R57 1
      225 GETTABLEKS                       R57 R57 K70 ["isReadyForSale"]
      227 MOVE                             R58 R48
      228 CALL                             R57 1 1
      229 JUMPIF                           R57 ; [+7]
      230 GETUPVAL                         R57 1
      231 GETTABLEKS                       R57 R57 K71 ["isBuyableMarketplaceAsset"]
      233 MOVE                             R58 R14
      234 CALL                             R57 1 1
      235 JUMP                             ; [+1]
      236 LOADNIL                          R57
      237 LOADNIL                          R58
      238 LOADNIL                          R59
      239 GETTABLEKS                       R60 R2 K72 ["Localization"]
      241 JUMPIF                           R17 ; [+3]
      242 GETUPVAL                         R61 5
      243 JUMPIFNOT                        R61 ; [+9]
      244 JUMPIFNOT                        R18 ; [+8]
      245 JUMPIF                           R15 ; [+7]
      246 JUMPIFNOT                        R10 ; [+6]
      247 LOADK                            R63 K73 ["AssetConfigCopy"]
      248 LOADK                            R64 K74 ["MustShare"]
      249 NAMECALL                         R61 R60 K75 ["getText"]
      251 CALL                             R61 3 1
      252 MOVE                             R58 R61
      253 JUMPIFNOT                        R19 ; [+6]
      254 LOADK                            R63 K76 ["AssetConfig"]
      255 LOADK                            R64 K77 ["ModelPublishWarning"]
      256 NAMECALL                         R61 R60 K75 ["getText"]
      258 CALL                             R61 3 1
      259 MOVE                             R59 R61
      260 GETUPVAL                         R61 6
      261 GETTABLEKS                       R61 R61 K78 ["new"]
      263 CALL                             R61 0 1
      264 GETTABLEKS                       R62 R1 K79 ["publishAsset"]
      266 LOADN                            R63 80
      267 JUMPIF                           R5 ; [+1]
      268 ADDK                             R63 R63 K80 [60]
      269 NEWTABLE                         R64 4 0
      271 SETTABLEKS                       R3 R64 K2 ["Size"]
      273 SETTABLEKS                       R4 R64 K3 ["LayoutOrder"]
      275 GETUPVAL                         R65 7
      276 GETTABLEKS                       R65 R65 K81 ["Ref"]
      278 GETTABLEKS                       R66 R0 K82 ["baseFrameRef"]
      280 SETTABLE                         R66 R64 R65
      281 LOADNIL                          R65
      282 GETTABLEKS                       R66 R2 K83 ["assetMediaMetadataArray"]
      284 JUMPIFNOT                        R66 ; [+3]
      285 GETTABLEKS                       R65 R2 K83 ["assetMediaMetadataArray"]
      287 JUMP                             ; [+11]
      288 GETTABLEKS                       R66 R2 K84 ["assetMediaIds"]
      290 JUMPIFEQKNIL                     R66 ; [+8]
      292 GETUPVAL                         R66 8
      293 GETTABLEKS                       R67 R2 K84 ["assetMediaIds"]
      295 DUPCLOSURE                       R68 K85 [PROTO_16]
      296 CAPTURE                          UPVAL U9
      297 CALL                             R66 2 1
      298 MOVE                             R65 R66
      299 JUMPIFNOT                        R20 ; [+7]
      300 MOVE                             R66 R57
      301 JUMPIFNOT                        R66 ; [+6]
      302 JUMPIFEQKNIL                     R34 ; [+2]
      304 LOADB                            R66 0 +1
      305 LOADB                            R66 1
      306 JUMP                             ; [+1]
      307 MOVE                             R66 R5
      308 LOADNIL                          R67
      309 LOADNIL                          R68
      310 LOADNIL                          R69
      311 LOADNIL                          R70
      312 GETUPVAL                         R71 1
      313 GETTABLEKS                       R71 R71 K86 ["isUGCBundleType"]
      315 MOVE                             R72 R14
      316 CALL                             R71 1 1
      317 MOVE                             R67 R71
      318 GETUPVAL                         R71 1
      319 GETTABLEKS                       R71 R71 K87 ["isUGCBodyBundleType"]
      321 MOVE                             R72 R14
      322 CALL                             R71 1 1
      323 JUMPIFNOT                        R71 ; [+7]
      324 LOADK                            R73 K88 ["General"]
      325 LOADK                            R74 K89 ["BodyValidation"]
      326 NAMECALL                         R71 R60 K75 ["getText"]
      328 CALL                             R71 3 1
      329 MOVE                             R68 R71
      330 JUMP                             ; [+19]
      331 GETUPVAL                         R71 1
      332 GETTABLEKS                       R71 R71 K90 ["isAnimationBundleType"]
      334 MOVE                             R72 R14
      335 CALL                             R71 1 1
      336 JUMPIFNOT                        R71 ; [+7]
      337 LOADK                            R73 K88 ["General"]
      338 LOADK                            R74 K91 ["AvatarAnimationsValidation"]
      339 NAMECALL                         R71 R60 K75 ["getText"]
      341 CALL                             R71 3 1
      342 MOVE                             R68 R71
      343 JUMP                             ; [+6]
      344 LOADK                            R73 K88 ["General"]
      345 LOADK                            R74 K92 ["ShoeValidation"]
      346 NAMECALL                         R71 R60 K75 ["getText"]
      348 CALL                             R71 3 1
      349 MOVE                             R68 R71
      350 GETTABLEKS                       R71 R2 K29 ["instances"]
      352 JUMPIFNOT                        R71 ; [+20]
      353 GETTABLEKS                       R74 R2 K29 ["instances"]
      355 GETTABLEN                        R73 R74 1
      356 GETTABLEKS                       R74 R2 K93 ["allowedBundleTypeSettings"]
      358 MOVE                             R75 R14
      359 MOVE                             R76 R1
      360 NAMECALL                         R71 R0 K94 ["getMissingOptionalPartsMessage"]
      362 CALL                             R71 5 1
      363 MOVE                             R69 R71
      364 GETTABLEKS                       R74 R2 K29 ["instances"]
      366 GETTABLEN                        R73 R74 1
      367 MOVE                             R74 R14
      368 MOVE                             R75 R1
      369 NAMECALL                         R71 R0 K95 ["getUnknownMeshPartMessage"]
      371 CALL                             R71 4 1
      372 MOVE                             R70 R71
      373 GETUPVAL                         R71 7
      374 GETTABLEKS                       R71 R71 K96 ["createElement"]
      376 GETUPVAL                         R72 10
      377 MOVE                             R73 R64
      378 DUPTABLE                         R74 K122 [{"Padding", "UIListLayout", "ModelWarningFrame", "ModerationBanner", "Header", "Title", "Description", "ThumbnailOrientation", "AvatarItemSection", "AssetTypeSelection", "Creator", "ColorPickerRow", "ThumbnailSkinColor", "ContentTypeBodyValidation", "PublishToMarketplace", "DataSharingConsent", "SpecialAttribute", "Ownership", "DividerBase", "Sharing", "SharingDivider", "CreatorStoreConfigurationFrame", "Comment", "DeleteLocal", "AnimationPackProperties"}]
      379 GETUPVAL                         R75 7
      380 GETTABLEKS                       R75 R75 K96 ["createElement"]
      382 LOADK                            R76 K123 ["UIPadding"]
      383 DUPTABLE                         R77 K128 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      384 GETIMPORT                        R78 K130 [UDim.new]
      386 LOADN                            R79 0
      387 LOADN                            R80 24
      388 CALL                             R78 2 1
      389 SETTABLEKS                       R78 R77 K124 ["PaddingTop"]
      391 GETIMPORT                        R78 K130 [UDim.new]
      393 LOADN                            R79 0
      394 LOADN                            R80 24
      395 CALL                             R78 2 1
      396 SETTABLEKS                       R78 R77 K125 ["PaddingBottom"]
      398 GETIMPORT                        R78 K130 [UDim.new]
      400 LOADN                            R79 0
      401 LOADN                            R80 24
      402 CALL                             R78 2 1
      403 SETTABLEKS                       R78 R77 K126 ["PaddingLeft"]
      405 GETIMPORT                        R78 K130 [UDim.new]
      407 LOADN                            R79 0
      408 LOADN                            R80 24
      409 CALL                             R78 2 1
      410 SETTABLEKS                       R78 R77 K127 ["PaddingRight"]
      412 CALL                             R75 2 1
      413 SETTABLEKS                       R75 R74 K97 ["Padding"]
      415 GETUPVAL                         R75 7
      416 GETTABLEKS                       R75 R75 K96 ["createElement"]
      418 LOADK                            R76 K98 ["UIListLayout"]
      419 NEWTABLE                         R77 8 0
      421 GETIMPORT                        R78 K133 [Enum.FillDirection.Vertical]
      423 SETTABLEKS                       R78 R77 K131 ["FillDirection"]
      425 GETIMPORT                        R78 K136 [Enum.HorizontalAlignment.Left]
      427 SETTABLEKS                       R78 R77 K134 ["HorizontalAlignment"]
      429 GETIMPORT                        R78 K139 [Enum.VerticalAlignment.Top]
      431 SETTABLEKS                       R78 R77 K137 ["VerticalAlignment"]
      433 GETIMPORT                        R78 K141 [Enum.SortOrder.LayoutOrder]
      435 SETTABLEKS                       R78 R77 K140 ["SortOrder"]
      437 GETIMPORT                        R78 K130 [UDim.new]
      439 LOADN                            R79 0
      440 LOADN                            R80 0
      441 CALL                             R78 2 1
      442 SETTABLEKS                       R78 R77 K97 ["Padding"]
      444 GETUPVAL                         R78 7
      445 GETTABLEKS                       R78 R78 K142 ["Change"]
      447 GETTABLEKS                       R78 R78 K143 ["AbsoluteContentSize"]
      449 GETTABLEKS                       R79 R0 K144 ["refreshCanvas"]
      451 JUMPIF                           R79 ; [+3]
      452 NEWCLOSURE                       R79 P1
      453 CAPTURE                          VAL R0
      454 CAPTURE                          VAL R3
      455 SETTABLE                         R79 R77 R78
      456 GETUPVAL                         R78 7
      457 GETTABLEKS                       R78 R78 K81 ["Ref"]
      459 GETTABLEKS                       R79 R0 K145 ["listLayoutRef"]
      461 SETTABLE                         R79 R77 R78
      462 CALL                             R75 2 1
      463 SETTABLEKS                       R75 R74 K98 ["UIListLayout"]
      465 JUMPIF                           R44 ; [+110]
      466 JUMPIFNOT                        R19 ; [+109]
      467 JUMPIFNOT                        R45 ; [+108]
      468 GETUPVAL                         R75 7
      469 GETTABLEKS                       R75 R75 K96 ["createElement"]
      471 GETUPVAL                         R76 11
      472 DUPTABLE                         R77 K149 [{["HorizontalAlignment"], ["Layout"], ["LayoutOrder"], ["Size"], ["Padding"], ["Spacing"] = 5, ["VerticalAlignment"]}]
      473 GETIMPORT                        R78 K136 [Enum.HorizontalAlignment.Left]
      475 SETTABLEKS                       R78 R77 K134 ["HorizontalAlignment"]
      477 GETIMPORT                        R78 K151 [Enum.FillDirection.Horizontal]
      479 SETTABLEKS                       R78 R77 K146 ["Layout"]
      481 NAMECALL                         R78 R61 K152 ["getNextOrder"]
      483 CALL                             R78 1 1
      484 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
      486 GETIMPORT                        R78 K154 [UDim2.new]
      488 LOADN                            R79 1
      489 LOADN                            R80 0
      490 LOADN                            R81 0
      491 GETUPVAL                         R82 12
      492 GETTABLEKS                       R82 R82 K155 ["FONT_SIZE_TITLE"]
      494 CALL                             R78 4 1
      495 SETTABLEKS                       R78 R77 K2 ["Size"]
      497 DUPTABLE                         R78 K158 [{["Bottom"] = 30}]
      498 SETTABLEKS                       R78 R77 K97 ["Padding"]
      500 GETIMPORT                        R78 K139 [Enum.VerticalAlignment.Top]
      502 SETTABLEKS                       R78 R77 K137 ["VerticalAlignment"]
      504 DUPTABLE                         R78 K161 [{"Icon", "WarningText"}]
      505 GETUPVAL                         R79 7
      506 GETTABLEKS                       R79 R79 K96 ["createElement"]
      508 LOADK                            R80 K162 ["ImageLabel"]
      509 DUPTABLE                         R81 K167 [{["LayoutOrder"] = 1, ["BackgroundTransparency"] = 1, ["Image"], ["ImageColor3"], ["Size"]}]
      510 GETUPVAL                         R82 13
      511 GETTABLEKS                       R82 R82 K168 ["WARNING_ICON"]
      513 SETTABLEKS                       R82 R81 K165 ["Image"]
      515 GETTABLEKS                       R82 R62 K169 ["warningIconColor"]
      517 SETTABLEKS                       R82 R81 K166 ["ImageColor3"]
      519 GETIMPORT                        R82 K171 [UDim2.fromOffset]
      521 LOADN                            R83 24
      522 LOADN                            R84 24
      523 CALL                             R82 2 1
      524 SETTABLEKS                       R82 R81 K2 ["Size"]
      526 CALL                             R79 2 1
      527 SETTABLEKS                       R79 R78 K159 ["Icon"]
      529 GETUPVAL                         R79 7
      530 GETTABLEKS                       R79 R79 K96 ["createElement"]
      532 LOADK                            R80 K172 ["TextLabel"]
      533 DUPTABLE                         R81 K183 [{["AutomaticSize"], ["LayoutOrder"] = 2, ["BackgroundTransparency"] = 1, ["Font"], ["Size"], ["Text"], ["TextWrapped"] = True, ["TextColor3"], ["TextXAlignment"], ["TextYAlignment"], ["TextSize"]}]
      534 GETIMPORT                        R82 K185 [Enum.AutomaticSize.XY]
      536 SETTABLEKS                       R82 R81 K173 ["AutomaticSize"]
      538 GETUPVAL                         R82 12
      539 GETTABLEKS                       R82 R82 K186 ["FONT"]
      541 SETTABLEKS                       R82 R81 K175 ["Font"]
      543 GETIMPORT                        R82 K188 [UDim2.fromScale]
      545 LOADN                            R83 1
      546 LOADN                            R84 1
      547 CALL                             R82 2 1
      548 SETTABLEKS                       R82 R81 K2 ["Size"]
      550 SETTABLEKS                       R59 R81 K176 ["Text"]
      552 GETTABLEKS                       R82 R1 K189 ["assetConfig"]
      554 GETTABLEKS                       R82 R82 K190 ["warningColor"]
      556 SETTABLEKS                       R82 R81 K179 ["TextColor3"]
      558 GETIMPORT                        R82 K191 [Enum.TextXAlignment.Left]
      560 SETTABLEKS                       R82 R81 K180 ["TextXAlignment"]
      562 GETIMPORT                        R82 K193 [Enum.TextYAlignment.Center]
      564 SETTABLEKS                       R82 R81 K181 ["TextYAlignment"]
      566 GETUPVAL                         R82 12
      567 GETTABLEKS                       R82 R82 K155 ["FONT_SIZE_TITLE"]
      569 SETTABLEKS                       R82 R81 K182 ["TextSize"]
      571 CALL                             R79 2 1
      572 SETTABLEKS                       R79 R78 K160 ["WarningText"]
      574 CALL                             R75 3 1
      575 JUMP                             ; [+1]
      576 LOADNIL                          R75
      577 SETTABLEKS                       R75 R74 K99 ["ModelWarningFrame"]
      579 GETUPVAL                         R76 14
      580 CALL                             R76 0 1
      581 JUMPIFNOT                        R76 ; [+36]
      582 GETTABLEKS                       R76 R2 K194 ["rejectedVersionNumber"]
      584 JUMPIFEQKNIL                     R76 ; [+33]
      586 GETUPVAL                         R75 15
      587 GETTABLEKS                       R75 R75 K96 ["createElement"]
      589 GETUPVAL                         R76 16
      590 GETTABLEKS                       R76 R76 K195 ["View"]
      592 DUPTABLE                         R77 K198 [{["LayoutOrder"], ["tag"] = "size-full-0 auto-y padding-bottom-medium"}]
      593 NAMECALL                         R78 R61 K152 ["getNextOrder"]
      595 CALL                             R78 1 1
      596 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
      598 GETUPVAL                         R78 15
      599 GETTABLEKS                       R78 R78 K96 ["createElement"]
      601 GETUPVAL                         R79 17
      602 DUPTABLE                         R80 K201 [{"AssetId", "AssetVersion", "AssetType"}]
      603 GETTABLEKS                       R81 R2 K33 ["assetId"]
      605 SETTABLEKS                       R81 R80 K199 ["AssetId"]
      607 GETTABLEKS                       R81 R2 K194 ["rejectedVersionNumber"]
      609 SETTABLEKS                       R81 R80 K200 ["AssetVersion"]
      611 GETTABLEKS                       R81 R2 K13 ["assetTypeEnum"]
      613 SETTABLEKS                       R81 R80 K18 ["AssetType"]
      615 CALL                             R78 2 -1
      616 CALL                             R75 -1 1
      617 JUMP                             ; [+1]
      618 LOADNIL                          R75
      619 SETTABLEKS                       R75 R74 K100 ["ModerationBanner"]
      621 JUMPIFNOT                        R20 ; [+19]
      622 GETUPVAL                         R75 7
      623 GETTABLEKS                       R75 R75 K96 ["createElement"]
      625 GETUPVAL                         R76 18
      626 DUPTABLE                         R77 K202 [{"LayoutOrder", "Title"}]
      627 NAMECALL                         R78 R61 K152 ["getNextOrder"]
      629 CALL                             R78 1 1
      630 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
      632 LOADK                            R80 K76 ["AssetConfig"]
      633 LOADK                            R81 K203 ["PublishPluginHeader"]
      634 NAMECALL                         R78 R60 K75 ["getText"]
      636 CALL                             R78 3 1
      637 SETTABLEKS                       R78 R77 K102 ["Title"]
      639 CALL                             R75 2 1
      640 JUMP                             ; [+1]
      641 LOADNIL                          R75
      642 SETTABLEKS                       R75 R74 K101 ["Header"]
      644 GETUPVAL                         R75 7
      645 GETTABLEKS                       R75 R75 K96 ["createElement"]
      647 GETUPVAL                         R76 19
      648 DUPTABLE                         R77 K211 [{["Title"], ["TotalHeight"] = 100, ["MaxCount"], ["TextChangeCallBack"], ["TextContent"], ["showRequiredError"], ["ErrorCallback"], ["LayoutOrder"]}]
      649 LOADK                            R80 K88 ["General"]
      650 LOADK                            R81 K102 ["Title"]
      651 NAMECALL                         R78 R60 K75 ["getText"]
      653 CALL                             R78 3 1
      654 SETTABLEKS                       R78 R77 K102 ["Title"]
      656 GETUPVAL                         R78 0
      657 GETTABLEKS                       R78 R78 K212 ["NAME_CHARACTER_LIMIT"]
      659 SETTABLEKS                       R78 R77 K206 ["MaxCount"]
      661 SETTABLEKS                       R25 R77 K207 ["TextChangeCallBack"]
      663 SETTABLEKS                       R7 R77 K208 ["TextContent"]
      665 GETTABLEKS                       R78 R2 K213 ["showNameRequiredError"]
      667 SETTABLEKS                       R78 R77 K209 ["showRequiredError"]
      669 NEWCLOSURE                       R78 P2
      670 CAPTURE                          VAL R0
      671 CAPTURE                          UPVAL U0
      672 SETTABLEKS                       R78 R77 K210 ["ErrorCallback"]
      674 NAMECALL                         R78 R61 K152 ["getNextOrder"]
      676 CALL                             R78 1 1
      677 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
      679 CALL                             R75 2 1
      680 SETTABLEKS                       R75 R74 K102 ["Title"]
      682 GETUPVAL                         R75 7
      683 GETTABLEKS                       R75 R75 K96 ["createElement"]
      685 GETUPVAL                         R76 19
      686 DUPTABLE                         R77 K216 [{["BottomRightText"], ["Title"], ["TotalHeight"] = 180, ["MaxCount"], ["TextChangeCallBack"], ["TextContent"], ["showRequiredError"], ["ErrorCallback"], ["LayoutOrder"]}]
      687 LOADK                            R80 K217 ["AssetConfigDescription"]
      688 LOADK                            R81 K218 ["AddRobloxLinks"]
      689 NAMECALL                         R78 R60 K75 ["getText"]
      691 CALL                             R78 3 1
      692 SETTABLEKS                       R78 R77 K214 ["BottomRightText"]
      694 LOADK                            R80 K88 ["General"]
      695 LOADK                            R81 K103 ["Description"]
      696 NAMECALL                         R78 R60 K75 ["getText"]
      698 CALL                             R78 3 1
      699 SETTABLEKS                       R78 R77 K102 ["Title"]
      701 GETUPVAL                         R78 0
      702 GETTABLEKS                       R78 R78 K219 ["DESCRIPTION_CHARACTER_LIMIT"]
      704 SETTABLEKS                       R78 R77 K206 ["MaxCount"]
      706 SETTABLEKS                       R26 R77 K207 ["TextChangeCallBack"]
      708 SETTABLEKS                       R8 R77 K208 ["TextContent"]
      710 GETTABLEKS                       R78 R2 K220 ["showDescriptionRequiredError"]
      712 SETTABLEKS                       R78 R77 K209 ["showRequiredError"]
      714 NEWCLOSURE                       R78 P3
      715 CAPTURE                          VAL R0
      716 CAPTURE                          UPVAL U0
      717 SETTABLEKS                       R78 R77 K210 ["ErrorCallback"]
      719 NAMECALL                         R78 R61 K152 ["getNextOrder"]
      721 CALL                             R78 1 1
      722 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
      724 CALL                             R75 2 1
      725 SETTABLEKS                       R75 R74 K103 ["Description"]
      727 GETUPVAL                         R76 20
      728 CALL                             R76 0 1
      729 JUMPIFNOT                        R76 ; [+41]
      730 JUMPIFNOT                        R44 ; [+40]
      731 GETTABLEKS                       R76 R2 K221 ["onThumbnailCameraPresetSelected"]
      733 JUMPIFNOT                        R76 ; [+37]
      734 GETUPVAL                         R76 21
      735 GETTABLEKS                       R76 R76 K222 ["canApply"]
      737 MOVE                             R77 R14
      738 GETTABLEKS                       R78 R2 K29 ["instances"]
      740 CALL                             R76 2 1
      741 JUMPIFNOT                        R76 ; [+29]
      742 GETUPVAL                         R75 15
      743 GETTABLEKS                       R75 R75 K96 ["createElement"]
      745 GETUPVAL                         R76 22
      746 DUPTABLE                         R77 K225 [{"instances", "selectedPreset", "onPresetSelected", "LayoutOrder"}]
      747 GETTABLEKS                       R78 R2 K29 ["instances"]
      749 SETTABLEKS                       R78 R77 K29 ["instances"]
      751 GETTABLEKS                       R78 R2 K226 ["thumbnailCameraPreset"]
      753 JUMPIF                           R78 ; [+4]
      754 GETUPVAL                         R78 21
      755 GETTABLEKS                       R78 R78 K227 ["getDefaultIndex"]
      757 CALL                             R78 0 1
      758 SETTABLEKS                       R78 R77 K223 ["selectedPreset"]
      760 GETTABLEKS                       R78 R2 K221 ["onThumbnailCameraPresetSelected"]
      762 SETTABLEKS                       R78 R77 K224 ["onPresetSelected"]
      764 NAMECALL                         R78 R61 K152 ["getNextOrder"]
      766 CALL                             R78 1 1
      767 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
      769 CALL                             R75 2 1
      770 JUMP                             ; [+1]
      771 LOADNIL                          R75
      772 SETTABLEKS                       R75 R74 K104 ["ThumbnailOrientation"]
      774 GETUPVAL                         R76 23
      775 CALL                             R76 0 1
      776 JUMPIFNOT                        R76 ; [+114]
      777 GETUPVAL                         R75 7
      778 GETTABLEKS                       R75 R75 K96 ["createElement"]
      780 GETUPVAL                         R76 24
      781 DUPTABLE                         R77 K249 [{"LayoutOrder", "assetTypeEnum", "instances", "displayAssetTypeSelection", "displayOwnership", "owner", "onOwnerSelected", "preselectedGroupId", "showColorPicker", "selectedColor", "setSelectedColor", "showColorPickerRequiredError", "thumbnailSkinColor", "onThumbnailSkinColorChanged", "onThumbnailSkinColorReset", "dataSharingEnabled", "dataSharingToggled", "onDataConsentToggleClick", "onAvatarItemCategorySelected", "allowedBundleTypeSettings", "onAssetValidationResultChanged", "publishOnApprovalEnabled", "hasPublishingPreferences", "hasPublishingFeePreview", "publishingFeePreview", "publishOnApprovalToggled", "onPublishToMarketplaceToggleClick", "specialAttributes", "hasMetadataPermission"}]
      782 NAMECALL                         R78 R61 K152 ["getNextOrder"]
      784 CALL                             R78 1 1
      785 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
      787 SETTABLEKS                       R14 R77 K13 ["assetTypeEnum"]
      789 GETTABLEKS                       R78 R2 K29 ["instances"]
      791 SETTABLEKS                       R78 R77 K29 ["instances"]
      793 SETTABLEKS                       R44 R77 K58 ["displayAssetTypeSelection"]
      795 SETTABLEKS                       R39 R77 K53 ["displayOwnership"]
      797 SETTABLEKS                       R9 R77 K8 ["owner"]
      799 SETTABLEKS                       R27 R77 K41 ["onOwnerSelected"]
      801 GETTABLEKS                       R78 R2 K228 ["preselectedGroupId"]
      803 SETTABLEKS                       R78 R77 K228 ["preselectedGroupId"]
      805 GETTABLEKS                       R78 R2 K229 ["showColorPicker"]
      807 SETTABLEKS                       R78 R77 K229 ["showColorPicker"]
      809 GETTABLEKS                       R78 R2 K230 ["selectedColor"]
      811 SETTABLEKS                       R78 R77 K230 ["selectedColor"]
      813 GETTABLEKS                       R78 R2 K231 ["setSelectedColor"]
      815 SETTABLEKS                       R78 R77 K231 ["setSelectedColor"]
      817 GETTABLEKS                       R78 R2 K232 ["showColorPickerRequiredError"]
      819 SETTABLEKS                       R78 R77 K232 ["showColorPickerRequiredError"]
      821 GETTABLEKS                       R78 R2 K233 ["thumbnailSkinColor"]
      823 SETTABLEKS                       R78 R77 K233 ["thumbnailSkinColor"]
      825 GETTABLEKS                       R78 R2 K234 ["onThumbnailSkinColorChanged"]
      827 SETTABLEKS                       R78 R77 K234 ["onThumbnailSkinColorChanged"]
      829 GETTABLEKS                       R78 R2 K235 ["onThumbnailSkinColorReset"]
      831 SETTABLEKS                       R78 R77 K235 ["onThumbnailSkinColorReset"]
      833 GETTABLEKS                       R78 R2 K236 ["dataSharingEnabled"]
      835 SETTABLEKS                       R78 R77 K236 ["dataSharingEnabled"]
      837 GETTABLEKS                       R78 R2 K237 ["dataSharingToggled"]
      839 SETTABLEKS                       R78 R77 K237 ["dataSharingToggled"]
      841 GETTABLEKS                       R78 R2 K238 ["onDataConsentToggleClick"]
      843 SETTABLEKS                       R78 R77 K238 ["onDataConsentToggleClick"]
      845 GETTABLEKS                       R78 R2 K239 ["onAvatarItemCategorySelected"]
      847 SETTABLEKS                       R78 R77 K239 ["onAvatarItemCategorySelected"]
      849 GETTABLEKS                       R78 R2 K93 ["allowedBundleTypeSettings"]
      851 SETTABLEKS                       R78 R77 K93 ["allowedBundleTypeSettings"]
      853 GETTABLEKS                       R78 R2 K240 ["onAssetValidationResultChanged"]
      855 SETTABLEKS                       R78 R77 K240 ["onAssetValidationResultChanged"]
      857 GETTABLEKS                       R78 R2 K241 ["publishOnApprovalEnabled"]
      859 SETTABLEKS                       R78 R77 K241 ["publishOnApprovalEnabled"]
      861 GETTABLEKS                       R78 R2 K242 ["hasPublishingPreferences"]
      863 SETTABLEKS                       R78 R77 K242 ["hasPublishingPreferences"]
      865 GETTABLEKS                       R78 R2 K243 ["hasPublishingFeePreview"]
      867 SETTABLEKS                       R78 R77 K243 ["hasPublishingFeePreview"]
      869 GETTABLEKS                       R78 R2 K244 ["publishingFeePreview"]
      871 SETTABLEKS                       R78 R77 K244 ["publishingFeePreview"]
      873 GETTABLEKS                       R78 R2 K245 ["publishOnApprovalToggled"]
      875 SETTABLEKS                       R78 R77 K245 ["publishOnApprovalToggled"]
      877 GETTABLEKS                       R78 R2 K246 ["onPublishToMarketplaceToggleClick"]
      879 SETTABLEKS                       R78 R77 K246 ["onPublishToMarketplaceToggleClick"]
      881 GETTABLEKS                       R78 R2 K247 ["specialAttributes"]
      883 SETTABLEKS                       R78 R77 K247 ["specialAttributes"]
      885 GETTABLEKS                       R78 R2 K248 ["hasMetadataPermission"]
      887 SETTABLEKS                       R78 R77 K248 ["hasMetadataPermission"]
      889 CALL                             R75 2 1
      890 JUMP                             ; [+1]
      891 LOADNIL                          R75
      892 SETTABLEKS                       R75 R74 K105 ["AvatarItemSection"]
      894 GETUPVAL                         R76 23
      895 CALL                             R76 0 1
      896 JUMPIF                           R76 ; [+67]
      897 JUMPIFNOT                        R44 ; [+66]
      898 GETUPVAL                         R75 7
      899 GETTABLEKS                       R75 R75 K96 ["createElement"]
      901 GETUPVAL                         R76 25
      902 DUPTABLE                         R77 K257 [{"LayoutOrder", "dataSharingEnabled", "dataSharingToggled", "onDataConsentToggleClick", "onAvatarItemCategorySelected", "validationState", "validationFailureReasons", "setValidationState", "setValidationFailureReasons", "ugcBundleValidationResults", "setUGCBundleValidationResults", "setCurrentAssetType", "instances"}]
      903 NAMECALL                         R78 R61 K152 ["getNextOrder"]
      905 CALL                             R78 1 1
      906 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
      908 GETTABLEKS                       R78 R2 K236 ["dataSharingEnabled"]
      910 SETTABLEKS                       R78 R77 K236 ["dataSharingEnabled"]
      912 GETTABLEKS                       R78 R2 K237 ["dataSharingToggled"]
      914 SETTABLEKS                       R78 R77 K237 ["dataSharingToggled"]
      916 GETTABLEKS                       R78 R2 K238 ["onDataConsentToggleClick"]
      918 SETTABLEKS                       R78 R77 K238 ["onDataConsentToggleClick"]
      920 GETTABLEKS                       R78 R2 K239 ["onAvatarItemCategorySelected"]
      922 SETTABLEKS                       R78 R77 K239 ["onAvatarItemCategorySelected"]
      924 GETTABLEKS                       R78 R0 K258 ["state"]
      926 GETTABLEKS                       R78 R78 K250 ["validationState"]
      928 SETTABLEKS                       R78 R77 K250 ["validationState"]
      930 GETTABLEKS                       R78 R0 K258 ["state"]
      932 GETTABLEKS                       R78 R78 K251 ["validationFailureReasons"]
      934 SETTABLEKS                       R78 R77 K251 ["validationFailureReasons"]
      936 GETTABLEKS                       R78 R0 K252 ["setValidationState"]
      938 SETTABLEKS                       R78 R77 K252 ["setValidationState"]
      940 GETTABLEKS                       R78 R0 K253 ["setValidationFailureReasons"]
      942 SETTABLEKS                       R78 R77 K253 ["setValidationFailureReasons"]
      944 GETTABLEKS                       R78 R0 K258 ["state"]
      946 GETTABLEKS                       R78 R78 K254 ["ugcBundleValidationResults"]
      948 SETTABLEKS                       R78 R77 K254 ["ugcBundleValidationResults"]
      950 GETTABLEKS                       R78 R0 K255 ["setUGCBundleValidationResults"]
      952 SETTABLEKS                       R78 R77 K255 ["setUGCBundleValidationResults"]
      954 GETTABLEKS                       R78 R0 K256 ["setCurrentAssetType"]
      956 SETTABLEKS                       R78 R77 K256 ["setCurrentAssetType"]
      958 GETTABLEKS                       R78 R2 K29 ["instances"]
      960 SETTABLEKS                       R78 R77 K29 ["instances"]
      962 CALL                             R75 2 1
      963 JUMP                             ; [+1]
      964 LOADNIL                          R75
      965 SETTABLEKS                       R75 R74 K106 ["AssetTypeSelection"]
      967 GETUPVAL                         R76 23
      968 CALL                             R76 0 1
      969 JUMPIF                           R76 ; [+34]
      970 JUMPIFNOT                        R44 ; [+33]
      971 JUMPIFNOT                        R39 ; [+32]
      972 GETUPVAL                         R75 7
      973 GETTABLEKS                       R75 R75 K96 ["createElement"]
      975 GETUPVAL                         R76 26
      976 DUPTABLE                         R77 K261 [{["LayoutOrder"], ["onDropDownSelect"], ["owner"], ["preselectedGroupId"], ["Title"], ["TotalHeight"] = 70}]
      977 NAMECALL                         R78 R61 K152 ["getNextOrder"]
      979 CALL                             R78 1 1
      980 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
      982 SETTABLEKS                       R27 R77 K259 ["onDropDownSelect"]
      984 SETTABLEKS                       R9 R77 K8 ["owner"]
      986 GETUPVAL                         R79 27
      987 CALL                             R79 0 1
      988 JUMPIFNOT                        R79 ; [+3]
      989 GETTABLEKS                       R78 R2 K228 ["preselectedGroupId"]
      991 JUMP                             ; [+1]
      992 LOADNIL                          R78
      993 SETTABLEKS                       R78 R77 K228 ["preselectedGroupId"]
      995 LOADK                            R80 K88 ["General"]
      996 LOADK                            R81 K114 ["Ownership"]
      997 NAMECALL                         R78 R60 K75 ["getText"]
      999 CALL                             R78 3 1
     1000 SETTABLEKS                       R78 R77 K102 ["Title"]
     1002 CALL                             R75 2 1
     1003 JUMP                             ; [+1]
     1004 LOADNIL                          R75
     1005 SETTABLEKS                       R75 R74 K107 ["Creator"]
     1007 GETUPVAL                         R76 23
     1008 CALL                             R76 0 1
     1009 JUMPIF                           R76 ; [+95]
     1010 JUMPIFNOT                        R44 ; [+94]
     1011 JUMPIFNOT                        R39 ; [+93]
     1012 GETTABLEKS                       R76 R2 K229 ["showColorPicker"]
     1014 JUMPIFNOT                        R76 ; [+90]
     1015 GETUPVAL                         R75 7
     1016 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1018 GETUPVAL                         R76 16
     1019 GETTABLEKS                       R76 R76 K195 ["View"]
     1021 DUPTABLE                         R77 K263 [{["tag"] = "row align-x-left align-y-top", ["Size"], ["LayoutOrder"]}]
     1022 GETIMPORT                        R78 K154 [UDim2.new]
     1024 LOADN                            R79 1
     1025 LOADN                            R80 0
     1026 LOADN                            R81 0
     1027 LOADN                            R82 70
     1028 CALL                             R78 4 1
     1029 SETTABLEKS                       R78 R77 K2 ["Size"]
     1031 NAMECALL                         R78 R61 K152 ["getNextOrder"]
     1033 CALL                             R78 1 1
     1034 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1036 DUPTABLE                         R78 K265 [{"Title", "ColorPickerButton"}]
     1037 GETUPVAL                         R79 15
     1038 GETTABLEKS                       R79 R79 K96 ["createElement"]
     1040 GETUPVAL                         R80 16
     1041 GETTABLEKS                       R80 R80 K176 ["Text"]
     1043 DUPTABLE                         R81 K266 [{["tag"], ["Text"], ["Size"], ["LayoutOrder"] = 1}]
     1044 NEWTABLE                         R82 2 0
     1046 LOADB                            R83 1
     1047 SETTABLEKS                       R83 R82 K267 ["text-align-x-left text-align-y-top"]
     1049 LOADB                            R83 1
     1050 SETTABLEKS                       R83 R82 K268 ["text-title-small content-emphasis"]
     1052 SETTABLEKS                       R82 R81 K196 ["tag"]
     1054 LOADK                            R84 K88 ["General"]
     1055 LOADK                            R85 K269 ["ThumbnailSkinTone"]
     1056 NAMECALL                         R82 R60 K75 ["getText"]
     1058 CALL                             R82 3 1
     1059 SETTABLEKS                       R82 R81 K176 ["Text"]
     1061 GETIMPORT                        R82 K154 [UDim2.new]
     1063 LOADN                            R83 0
     1064 GETUPVAL                         R84 0
     1065 GETTABLEKS                       R84 R84 K270 ["TITLE_GUTTER_WIDTH"]
     1067 LOADN                            R85 1
     1068 LOADN                            R86 0
     1069 CALL                             R82 4 1
     1070 SETTABLEKS                       R82 R81 K2 ["Size"]
     1072 CALL                             R79 2 1
     1073 SETTABLEKS                       R79 R78 K102 ["Title"]
     1075 GETUPVAL                         R79 7
     1076 GETTABLEKS                       R79 R79 K96 ["createElement"]
     1078 GETUPVAL                         R80 28
     1079 DUPTABLE                         R81 K272 [{["selectedColor"], ["setSelectedColor"], ["Localization"], ["showRequiredError"], ["LayoutOrder"] = 2, ["textColor"]}]
     1080 GETTABLEKS                       R82 R2 K230 ["selectedColor"]
     1082 SETTABLEKS                       R82 R81 K230 ["selectedColor"]
     1084 GETTABLEKS                       R82 R2 K231 ["setSelectedColor"]
     1086 SETTABLEKS                       R82 R81 K231 ["setSelectedColor"]
     1088 SETTABLEKS                       R60 R81 K72 ["Localization"]
     1090 GETTABLEKS                       R82 R2 K232 ["showColorPickerRequiredError"]
     1092 SETTABLEKS                       R82 R81 K209 ["showRequiredError"]
     1094 GETTABLEKS                       R82 R1 K79 ["publishAsset"]
     1096 GETTABLEKS                       R82 R82 K273 ["titleTextColor"]
     1098 SETTABLEKS                       R82 R81 K271 ["textColor"]
     1100 CALL                             R79 2 1
     1101 SETTABLEKS                       R79 R78 K264 ["ColorPickerButton"]
     1103 CALL                             R75 3 1
     1104 JUMP                             ; [+1]
     1105 LOADNIL                          R75
     1106 SETTABLEKS                       R75 R74 K108 ["ColorPickerRow"]
     1108 GETUPVAL                         R76 23
     1109 CALL                             R76 0 1
     1110 JUMPIF                           R76 ; [+43]
     1111 GETUPVAL                         R76 29
     1112 CALL                             R76 0 1
     1113 JUMPIFNOT                        R76 ; [+40]
     1114 JUMPIFNOT                        R44 ; [+39]
     1115 GETTABLEKS                       R76 R2 K234 ["onThumbnailSkinColorChanged"]
     1117 JUMPIFNOT                        R76 ; [+36]
     1118 GETUPVAL                         R76 30
     1119 GETTABLEKS                       R76 R76 K222 ["canApply"]
     1121 MOVE                             R77 R14
     1122 GETTABLEKS                       R78 R2 K29 ["instances"]
     1124 CALL                             R76 2 1
     1125 JUMPIFNOT                        R76 ; [+28]
     1126 GETUPVAL                         R75 15
     1127 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1129 GETUPVAL                         R76 31
     1130 DUPTABLE                         R77 K277 [{"instances", "skinColor", "onSkinColorChanged", "onSkinColorReset", "LayoutOrder"}]
     1131 GETTABLEKS                       R78 R2 K29 ["instances"]
     1133 SETTABLEKS                       R78 R77 K29 ["instances"]
     1135 GETTABLEKS                       R78 R2 K233 ["thumbnailSkinColor"]
     1137 SETTABLEKS                       R78 R77 K274 ["skinColor"]
     1139 GETTABLEKS                       R78 R2 K234 ["onThumbnailSkinColorChanged"]
     1141 SETTABLEKS                       R78 R77 K275 ["onSkinColorChanged"]
     1143 GETTABLEKS                       R78 R2 K235 ["onThumbnailSkinColorReset"]
     1145 SETTABLEKS                       R78 R77 K276 ["onSkinColorReset"]
     1147 NAMECALL                         R78 R61 K152 ["getNextOrder"]
     1149 CALL                             R78 1 1
     1150 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1152 CALL                             R75 2 1
     1153 JUMP                             ; [+1]
     1154 LOADNIL                          R75
     1155 SETTABLEKS                       R75 R74 K109 ["ThumbnailSkinColor"]
     1157 GETUPVAL                         R76 23
     1158 CALL                             R76 0 1
     1159 JUMPIF                           R76 ; [+171]
     1160 JUMPIFNOT                        R67 ; [+170]
     1161 GETUPVAL                         R75 7
     1162 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1164 GETUPVAL                         R76 32
     1165 DUPTABLE                         R77 K278 [{"AutomaticSize", "LayoutOrder", "Title"}]
     1166 GETIMPORT                        R78 K185 [Enum.AutomaticSize.XY]
     1168 SETTABLEKS                       R78 R77 K173 ["AutomaticSize"]
     1170 NAMECALL                         R78 R61 K152 ["getNextOrder"]
     1172 CALL                             R78 1 1
     1173 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1175 SETTABLEKS                       R68 R77 K102 ["Title"]
     1177 DUPTABLE                         R78 K280 [{"ValidationPane"}]
     1178 GETUPVAL                         R79 7
     1179 GETTABLEKS                       R79 R79 K96 ["createElement"]
     1181 GETUPVAL                         R80 11
     1182 DUPTABLE                         R81 K282 [{["AutomaticSize"], ["Layout"], ["LayoutOrder"] = 1, ["Size"], ["Spacing"] = 18, ["Padding"]}]
     1183 GETIMPORT                        R82 K284 [Enum.AutomaticSize.Y]
     1185 SETTABLEKS                       R82 R81 K173 ["AutomaticSize"]
     1187 GETIMPORT                        R82 K133 [Enum.FillDirection.Vertical]
     1189 SETTABLEKS                       R82 R81 K146 ["Layout"]
     1191 GETIMPORT                        R82 K188 [UDim2.fromScale]
     1193 LOADN                            R83 1
     1194 LOADN                            R84 0
     1195 CALL                             R82 2 1
     1196 SETTABLEKS                       R82 R81 K2 ["Size"]
     1198 DUPTABLE                         R82 K286 [{["Bottom"] = 24}]
     1199 SETTABLEKS                       R82 R81 K97 ["Padding"]
     1201 DUPTABLE                         R82 K290 [{"UGCBundleValidation", "MissingOptionalAccessoriesMsg", "UnknownMeshPartsMsgChildren"}]
     1202 GETUPVAL                         R83 7
     1203 GETTABLEKS                       R83 R83 K96 ["createElement"]
     1205 GETUPVAL                         R84 33
     1206 DUPTABLE                         R85 K292 [{["LayoutOrder"] = 1, ["isUGCBodyBundleType"], ["isAnimationBundleType"], ["validationState"], ["setValidationState"], ["validationFailureReasons"], ["setValidationFailureReasons"], ["validationResults"], ["setUGCBundleValidationResults"], ["assetTypeEnum"], ["instances"], ["allowedBundleTypeSettings"], ["onAssetValidationResultChanged"]}]
     1207 GETUPVAL                         R86 1
     1208 GETTABLEKS                       R86 R86 K87 ["isUGCBodyBundleType"]
     1210 MOVE                             R87 R14
     1211 CALL                             R86 1 1
     1212 SETTABLEKS                       R86 R85 K87 ["isUGCBodyBundleType"]
     1214 GETUPVAL                         R86 1
     1215 GETTABLEKS                       R86 R86 K90 ["isAnimationBundleType"]
     1217 MOVE                             R87 R14
     1218 CALL                             R86 1 1
     1219 SETTABLEKS                       R86 R85 K90 ["isAnimationBundleType"]
     1221 GETTABLEKS                       R86 R0 K258 ["state"]
     1223 GETTABLEKS                       R86 R86 K250 ["validationState"]
     1225 SETTABLEKS                       R86 R85 K250 ["validationState"]
     1227 GETTABLEKS                       R86 R0 K252 ["setValidationState"]
     1229 SETTABLEKS                       R86 R85 K252 ["setValidationState"]
     1231 GETTABLEKS                       R86 R0 K258 ["state"]
     1233 GETTABLEKS                       R86 R86 K251 ["validationFailureReasons"]
     1235 SETTABLEKS                       R86 R85 K251 ["validationFailureReasons"]
     1237 GETTABLEKS                       R86 R0 K253 ["setValidationFailureReasons"]
     1239 SETTABLEKS                       R86 R85 K253 ["setValidationFailureReasons"]
     1241 GETTABLEKS                       R86 R0 K258 ["state"]
     1243 GETTABLEKS                       R86 R86 K254 ["ugcBundleValidationResults"]
     1245 SETTABLEKS                       R86 R85 K291 ["validationResults"]
     1247 GETTABLEKS                       R86 R0 K255 ["setUGCBundleValidationResults"]
     1249 SETTABLEKS                       R86 R85 K255 ["setUGCBundleValidationResults"]
     1251 GETTABLEKS                       R86 R0 K258 ["state"]
     1253 GETTABLEKS                       R86 R86 K293 ["currentAssetType"]
     1255 SETTABLEKS                       R86 R85 K13 ["assetTypeEnum"]
     1257 GETTABLEKS                       R86 R2 K29 ["instances"]
     1259 SETTABLEKS                       R86 R85 K29 ["instances"]
     1261 GETTABLEKS                       R86 R2 K93 ["allowedBundleTypeSettings"]
     1263 SETTABLEKS                       R86 R85 K93 ["allowedBundleTypeSettings"]
     1265 GETTABLEKS                       R86 R2 K240 ["onAssetValidationResultChanged"]
     1267 SETTABLEKS                       R86 R85 K240 ["onAssetValidationResultChanged"]
     1269 CALL                             R83 2 1
     1270 SETTABLEKS                       R83 R82 K287 ["UGCBundleValidation"]
     1272 JUMPIFNOT                        R69 ; [+23]
     1273 GETUPVAL                         R83 7
     1274 GETTABLEKS                       R83 R83 K96 ["createElement"]
     1276 GETUPVAL                         R84 11
     1277 DUPTABLE                         R85 K294 [{["AutomaticSize"], ["Layout"], ["LayoutOrder"] = 2, ["Size"]}]
     1278 GETIMPORT                        R86 K284 [Enum.AutomaticSize.Y]
     1280 SETTABLEKS                       R86 R85 K173 ["AutomaticSize"]
     1282 GETIMPORT                        R86 K133 [Enum.FillDirection.Vertical]
     1284 SETTABLEKS                       R86 R85 K146 ["Layout"]
     1286 GETIMPORT                        R86 K188 [UDim2.fromScale]
     1288 LOADN                            R87 1
     1289 LOADN                            R88 0
     1290 CALL                             R86 2 1
     1291 SETTABLEKS                       R86 R85 K2 ["Size"]
     1293 MOVE                             R86 R69
     1294 CALL                             R83 3 1
     1295 JUMP                             ; [+1]
     1296 LOADNIL                          R83
     1297 SETTABLEKS                       R83 R82 K288 ["MissingOptionalAccessoriesMsg"]
     1299 JUMPIFNOT                        R70 ; [+23]
     1300 GETUPVAL                         R83 7
     1301 GETTABLEKS                       R83 R83 K96 ["createElement"]
     1303 GETUPVAL                         R84 11
     1304 DUPTABLE                         R85 K296 [{["AutomaticSize"], ["Layout"], ["LayoutOrder"] = 3, ["Size"]}]
     1305 GETIMPORT                        R86 K284 [Enum.AutomaticSize.Y]
     1307 SETTABLEKS                       R86 R85 K173 ["AutomaticSize"]
     1309 GETIMPORT                        R86 K133 [Enum.FillDirection.Vertical]
     1311 SETTABLEKS                       R86 R85 K146 ["Layout"]
     1313 GETIMPORT                        R86 K188 [UDim2.fromScale]
     1315 LOADN                            R87 1
     1316 LOADN                            R88 0
     1317 CALL                             R86 2 1
     1318 SETTABLEKS                       R86 R85 K2 ["Size"]
     1320 MOVE                             R86 R70
     1321 CALL                             R83 3 1
     1322 JUMP                             ; [+1]
     1323 LOADNIL                          R83
     1324 SETTABLEKS                       R83 R82 K289 ["UnknownMeshPartsMsgChildren"]
     1326 CALL                             R79 3 1
     1327 SETTABLEKS                       R79 R78 K279 ["ValidationPane"]
     1329 CALL                             R75 3 1
     1330 JUMP                             ; [+1]
     1331 LOADNIL                          R75
     1332 SETTABLEKS                       R75 R74 K110 ["ContentTypeBodyValidation"]
     1334 GETUPVAL                         R76 23
     1335 CALL                             R76 0 1
     1336 JUMPIF                           R76 ; [+70]
     1337 GETUPVAL                         R76 34
     1338 CALL                             R76 0 1
     1339 JUMPIFNOT                        R76 ; [+67]
     1340 GETTABLEKS                       R76 R2 K241 ["publishOnApprovalEnabled"]
     1342 JUMPIFNOT                        R76 ; [+64]
     1343 GETUPVAL                         R76 1
     1344 GETTABLEKS                       R76 R76 K297 ["canAutoPublishAvatarAssetType"]
     1346 MOVE                             R77 R14
     1347 CALL                             R76 1 1
     1348 JUMPIFNOT                        R76 ; [+58]
     1349 GETUPVAL                         R75 7
     1350 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1352 GETUPVAL                         R76 35
     1353 DUPTABLE                         R77 K302 [{"LayoutOrder", "canOptIn", "publishingFee", "publishOnApprovalToggled", "onPublishOnApprovalToggleClick", "groupId"}]
     1354 NAMECALL                         R78 R61 K152 ["getNextOrder"]
     1356 CALL                             R78 1 1
     1357 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1359 LOADB                            R78 0
     1360 GETTABLEKS                       R79 R2 K242 ["hasPublishingPreferences"]
     1362 JUMPIFNOTEQKB                    R79 TRUE ; [+7]
     1364 GETTABLEKS                       R79 R2 K243 ["hasPublishingFeePreview"]
     1366 JUMPIFEQKB                       R79 TRUE ; [+2]
     1368 LOADB                            R78 0 +1
     1369 LOADB                            R78 1
     1370 SETTABLEKS                       R78 R77 K298 ["canOptIn"]
     1372 GETTABLEKS                       R79 R2 K243 ["hasPublishingFeePreview"]
     1374 JUMPIFNOT                        R79 ; [+3]
     1375 GETTABLEKS                       R78 R2 K244 ["publishingFeePreview"]
     1377 JUMP                             ; [+1]
     1378 LOADNIL                          R78
     1379 SETTABLEKS                       R78 R77 K299 ["publishingFee"]
     1381 GETTABLEKS                       R78 R2 K245 ["publishOnApprovalToggled"]
     1383 SETTABLEKS                       R78 R77 K245 ["publishOnApprovalToggled"]
     1385 GETTABLEKS                       R78 R2 K246 ["onPublishToMarketplaceToggleClick"]
     1387 SETTABLEKS                       R78 R77 K300 ["onPublishOnApprovalToggleClick"]
     1389 GETTABLEKS                       R79 R2 K228 ["preselectedGroupId"]
     1391 JUMPIFNOT                        R79 ; [+10]
     1392 GETTABLEKS                       R79 R2 K228 ["preselectedGroupId"]
     1394 GETUPVAL                         R80 36
     1395 GETTABLEKS                       R80 R80 K303 ["None"]
     1397 JUMPIFEQ                         R79 R80 ; [+4]
     1399 GETTABLEKS                       R78 R2 K228 ["preselectedGroupId"]
     1401 JUMP                             ; [+1]
     1402 LOADNIL                          R78
     1403 SETTABLEKS                       R78 R77 K301 ["groupId"]
     1405 CALL                             R75 2 1
     1406 JUMP                             ; [+1]
     1407 LOADNIL                          R75
     1408 SETTABLEKS                       R75 R74 K111 ["PublishToMarketplace"]
     1410 GETUPVAL                         R76 23
     1411 CALL                             R76 0 1
     1412 JUMPIF                           R76 ; [+35]
     1413 GETTABLEKS                       R76 R2 K236 ["dataSharingEnabled"]
     1415 JUMPIFNOT                        R76 ; [+32]
     1416 GETUPVAL                         R76 1
     1417 GETTABLEKS                       R76 R76 K86 ["isUGCBundleType"]
     1419 MOVE                             R77 R14
     1420 CALL                             R76 1 1
     1421 JUMPIF                           R76 ; [+6]
     1422 GETUPVAL                         R76 1
     1423 GETTABLEKS                       R76 R76 K304 ["isCatalogAsset"]
     1425 MOVE                             R77 R14
     1426 CALL                             R76 1 1
     1427 JUMPIFNOT                        R76 ; [+20]
     1428 GETUPVAL                         R75 7
     1429 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1431 GETUPVAL                         R76 37
     1432 DUPTABLE                         R77 K305 [{"LayoutOrder", "dataSharingToggled", "onDataConsentToggleClick"}]
     1433 NAMECALL                         R78 R61 K152 ["getNextOrder"]
     1435 CALL                             R78 1 1
     1436 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1438 GETTABLEKS                       R78 R2 K237 ["dataSharingToggled"]
     1440 SETTABLEKS                       R78 R77 K237 ["dataSharingToggled"]
     1442 GETTABLEKS                       R78 R2 K238 ["onDataConsentToggleClick"]
     1444 SETTABLEKS                       R78 R77 K238 ["onDataConsentToggleClick"]
     1446 CALL                             R75 2 1
     1447 JUMP                             ; [+1]
     1448 LOADNIL                          R75
     1449 SETTABLEKS                       R75 R74 K112 ["DataSharingConsent"]
     1451 GETUPVAL                         R76 23
     1452 CALL                             R76 0 1
     1453 JUMPIF                           R76 ; [+66]
     1454 GETTABLEKS                       R76 R2 K247 ["specialAttributes"]
     1456 JUMPIFNOT                        R76 ; [+63]
     1457 GETTABLEKS                       R77 R2 K247 ["specialAttributes"]
     1459 LENGTH                           R76 R77
     1460 LOADN                            R77 0
     1461 JUMPIFNOTLT                      R77 R76 ; [+58]
     1463 GETTABLEKS                       R76 R2 K248 ["hasMetadataPermission"]
     1465 JUMPIFNOT                        R76 ; [+54]
     1466 GETUPVAL                         R76 38
     1467 CALL                             R76 0 1
     1468 JUMPIFNOT                        R76 ; [+12]
     1469 GETUPVAL                         R76 1
     1470 GETTABLEKS                       R76 R76 K304 ["isCatalogAsset"]
     1472 MOVE                             R77 R14
     1473 CALL                             R76 1 1
     1474 JUMPIF                           R76 ; [+6]
     1475 GETUPVAL                         R76 1
     1476 GETTABLEKS                       R76 R76 K86 ["isUGCBundleType"]
     1478 MOVE                             R77 R14
     1479 CALL                             R76 1 1
     1480 JUMPIFNOT                        R76 ; [+39]
     1481 GETUPVAL                         R75 15
     1482 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1484 GETUPVAL                         R76 11
     1485 DUPTABLE                         R77 K306 [{"AutomaticSize", "LayoutOrder", "Size", "Padding"}]
     1486 GETIMPORT                        R78 K284 [Enum.AutomaticSize.Y]
     1488 SETTABLEKS                       R78 R77 K173 ["AutomaticSize"]
     1490 NAMECALL                         R78 R61 K152 ["getNextOrder"]
     1492 CALL                             R78 1 1
     1493 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1495 GETIMPORT                        R78 K188 [UDim2.fromScale]
     1497 LOADN                            R79 1
     1498 LOADN                            R80 0
     1499 CALL                             R78 2 1
     1500 SETTABLEKS                       R78 R77 K2 ["Size"]
     1502 DUPTABLE                         R78 K307 [{["Top"] = 24}]
     1503 SETTABLEKS                       R78 R77 K97 ["Padding"]
     1505 DUPTABLE                         R78 K309 [{"Content"}]
     1506 GETUPVAL                         R79 15
     1507 GETTABLEKS                       R79 R79 K96 ["createElement"]
     1509 GETUPVAL                         R80 39
     1510 DUPTABLE                         R81 K310 [{"specialAttributes"}]
     1511 GETTABLEKS                       R82 R2 K247 ["specialAttributes"]
     1513 SETTABLEKS                       R82 R81 K247 ["specialAttributes"]
     1515 CALL                             R79 2 1
     1516 SETTABLEKS                       R79 R78 K308 ["Content"]
     1518 CALL                             R75 3 1
     1519 JUMP                             ; [+1]
     1520 LOADNIL                          R75
     1521 SETTABLEKS                       R75 R74 K113 ["SpecialAttribute"]
     1523 JUMPIF                           R44 ; [+33]
     1524 JUMPIFNOT                        R39 ; [+32]
     1525 GETUPVAL                         R75 7
     1526 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1528 GETUPVAL                         R76 26
     1529 DUPTABLE                         R77 K311 [{["Title"], ["owner"], ["TotalHeight"] = 70, ["onDropDownSelect"], ["preselectedGroupId"], ["LayoutOrder"]}]
     1530 LOADK                            R80 K88 ["General"]
     1531 LOADK                            R81 K114 ["Ownership"]
     1532 NAMECALL                         R78 R60 K75 ["getText"]
     1534 CALL                             R78 3 1
     1535 SETTABLEKS                       R78 R77 K102 ["Title"]
     1537 SETTABLEKS                       R9 R77 K8 ["owner"]
     1539 SETTABLEKS                       R27 R77 K259 ["onDropDownSelect"]
     1541 GETUPVAL                         R79 27
     1542 CALL                             R79 0 1
     1543 JUMPIFNOT                        R79 ; [+3]
     1544 GETTABLEKS                       R78 R2 K228 ["preselectedGroupId"]
     1546 JUMP                             ; [+1]
     1547 LOADNIL                          R78
     1548 SETTABLEKS                       R78 R77 K228 ["preselectedGroupId"]
     1550 NAMECALL                         R78 R61 K152 ["getNextOrder"]
     1552 CALL                             R78 1 1
     1553 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1555 CALL                             R75 2 1
     1556 JUMP                             ; [+1]
     1557 LOADNIL                          R75
     1558 SETTABLEKS                       R75 R74 K114 ["Ownership"]
     1560 MOVE                             R75 R23
     1561 JUMPIFNOT                        R75 ; [+13]
     1562 GETUPVAL                         R75 15
     1563 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1565 GETUPVAL                         R76 16
     1566 GETTABLEKS                       R76 R76 K312 ["Divider"]
     1568 DUPTABLE                         R77 K313 [{"LayoutOrder"}]
     1569 NAMECALL                         R78 R61 K152 ["getNextOrder"]
     1571 CALL                             R78 1 1
     1572 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1574 CALL                             R75 2 1
     1575 SETTABLEKS                       R75 R74 K115 ["DividerBase"]
     1577 JUMPIFNOT                        R43 ; [+24]
     1578 GETUPVAL                         R75 7
     1579 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1581 GETUPVAL                         R76 40
     1582 DUPTABLE                         R77 K317 [{"AssetId", "AssetType", "AllowSelectPrivate", "LayoutOrder", "IsAssetPublic", "OnSelected"}]
     1583 GETTABLEKS                       R78 R2 K33 ["assetId"]
     1585 SETTABLEKS                       R78 R77 K199 ["AssetId"]
     1587 SETTABLEKS                       R14 R77 K18 ["AssetType"]
     1589 SETTABLEKS                       R6 R77 K314 ["AllowSelectPrivate"]
     1591 NAMECALL                         R78 R61 K152 ["getNextOrder"]
     1593 CALL                             R78 1 1
     1594 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1596 SETTABLEKS                       R15 R77 K315 ["IsAssetPublic"]
     1598 SETTABLEKS                       R29 R77 K316 ["OnSelected"]
     1600 CALL                             R75 2 1
     1601 JUMP                             ; [+1]
     1602 LOADNIL                          R75
     1603 SETTABLEKS                       R75 R74 K116 ["Sharing"]
     1605 JUMPIFNOT                        R43 ; [+14]
     1606 GETUPVAL                         R75 15
     1607 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1609 GETUPVAL                         R76 16
     1610 GETTABLEKS                       R76 R76 K312 ["Divider"]
     1612 DUPTABLE                         R77 K313 [{"LayoutOrder"}]
     1613 NAMECALL                         R78 R61 K152 ["getNextOrder"]
     1615 CALL                             R78 1 1
     1616 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1618 CALL                             R75 2 1
     1619 JUMP                             ; [+1]
     1620 LOADNIL                          R75
     1621 SETTABLEKS                       R75 R74 K117 ["SharingDivider"]
     1623 JUMPIFNOT                        R23 ; [+109]
     1624 GETTABLEKS                       R76 R2 K318 ["hideCreatorStoreConfiguration"]
     1626 JUMPIF                           R76 ; [+106]
     1627 GETUPVAL                         R75 7
     1628 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1630 GETUPVAL                         R76 11
     1631 DUPTABLE                         R77 K319 [{"AutomaticSize", "Layout", "LayoutOrder", "Padding"}]
     1632 GETIMPORT                        R78 K284 [Enum.AutomaticSize.Y]
     1634 SETTABLEKS                       R78 R77 K173 ["AutomaticSize"]
     1636 GETIMPORT                        R78 K133 [Enum.FillDirection.Vertical]
     1638 SETTABLEKS                       R78 R77 K146 ["Layout"]
     1640 NAMECALL                         R78 R61 K152 ["getNextOrder"]
     1642 CALL                             R78 1 1
     1643 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1645 DUPTABLE                         R78 K321 [{["Top"] = 20}]
     1646 SETTABLEKS                       R78 R77 K97 ["Padding"]
     1648 DUPTABLE                         R78 K324 [{"CreatorStoreConfigurationText", "CreatorStoreConfigurationLink"}]
     1649 GETUPVAL                         R79 7
     1650 GETTABLEKS                       R79 R79 K96 ["createElement"]
     1652 GETUPVAL                         R80 41
     1653 DUPTABLE                         R81 K326 [{"Text", "TextColor", "TextSize", "Size", "LayoutOrder"}]
     1654 GETTABLEKS                       R82 R2 K72 ["Localization"]
     1656 LOADK                            R84 K327 ["AssetUploadResult"]
     1657 LOADK                            R85 K328 ["CreatorStoreConfigurationMessage"]
     1658 NAMECALL                         R82 R82 K75 ["getText"]
     1660 CALL                             R82 3 1
     1661 SETTABLEKS                       R82 R81 K176 ["Text"]
     1663 GETTABLEKS                       R82 R1 K329 ["uploadResult"]
     1665 GETTABLEKS                       R82 R82 K330 ["text"]
     1667 SETTABLEKS                       R82 R81 K325 ["TextColor"]
     1669 GETUPVAL                         R82 12
     1670 GETTABLEKS                       R82 R82 K331 ["FONT_SIZE_LARGE"]
     1672 SETTABLEKS                       R82 R81 K182 ["TextSize"]
     1674 GETIMPORT                        R82 K154 [UDim2.new]
     1676 LOADN                            R83 1
     1677 LOADN                            R84 0
     1678 LOADN                            R85 0
     1679 LOADN                            R86 24
     1680 CALL                             R82 4 1
     1681 SETTABLEKS                       R82 R81 K2 ["Size"]
     1683 NAMECALL                         R82 R61 K152 ["getNextOrder"]
     1685 CALL                             R82 1 1
     1686 SETTABLEKS                       R82 R81 K3 ["LayoutOrder"]
     1688 CALL                             R79 2 1
     1689 SETTABLEKS                       R79 R78 K322 ["CreatorStoreConfigurationText"]
     1691 GETUPVAL                         R79 7
     1692 GETTABLEKS                       R79 R79 K96 ["createElement"]
     1694 GETUPVAL                         R80 42
     1695 DUPTABLE                         R81 K333 [{"Text", "TextColor", "TextSize", "Size", "LayoutOrder", "OnClick"}]
     1696 SETTABLEKS                       R24 R81 K176 ["Text"]
     1698 GETTABLEKS                       R82 R1 K329 ["uploadResult"]
     1700 GETTABLEKS                       R82 R82 K334 ["link"]
     1702 SETTABLEKS                       R82 R81 K325 ["TextColor"]
     1704 GETUPVAL                         R82 12
     1705 GETTABLEKS                       R82 R82 K331 ["FONT_SIZE_LARGE"]
     1707 SETTABLEKS                       R82 R81 K182 ["TextSize"]
     1709 GETIMPORT                        R82 K154 [UDim2.new]
     1711 LOADN                            R83 1
     1712 LOADN                            R84 0
     1713 LOADN                            R85 0
     1714 LOADN                            R86 24
     1715 CALL                             R82 4 1
     1716 SETTABLEKS                       R82 R81 K2 ["Size"]
     1718 NAMECALL                         R82 R61 K152 ["getNextOrder"]
     1720 CALL                             R82 1 1
     1721 SETTABLEKS                       R82 R81 K3 ["LayoutOrder"]
     1723 NEWCLOSURE                       R82 P4
     1724 CAPTURE                          UPVAL U43
     1725 CAPTURE                          VAL R24
     1726 SETTABLEKS                       R82 R81 K332 ["OnClick"]
     1728 CALL                             R79 2 1
     1729 SETTABLEKS                       R79 R78 K323 ["CreatorStoreConfigurationLink"]
     1731 CALL                             R75 3 1
     1732 JUMP                             ; [+1]
     1733 LOADNIL                          R75
     1734 SETTABLEKS                       R75 R74 K118 ["CreatorStoreConfigurationFrame"]
     1736 MOVE                             R75 R41
     1737 JUMPIFNOT                        R75 ; [+24]
     1738 GETUPVAL                         R75 7
     1739 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1741 GETUPVAL                         R76 44
     1742 DUPTABLE                         R77 K339 [{["Title"], ["TotalHeight"] = 80, ["CommentEnabled"], ["CommentOn"], ["ToggleCallback"], ["LayoutOrder"]}]
     1743 LOADK                            R80 K88 ["General"]
     1744 LOADK                            R81 K340 ["Comments"]
     1745 NAMECALL                         R78 R60 K75 ["getText"]
     1747 CALL                             R78 3 1
     1748 SETTABLEKS                       R78 R77 K102 ["Title"]
     1750 SETTABLEKS                       R11 R77 K336 ["CommentEnabled"]
     1752 SETTABLEKS                       R12 R77 K337 ["CommentOn"]
     1754 SETTABLEKS                       R31 R77 K338 ["ToggleCallback"]
     1756 NAMECALL                         R78 R61 K152 ["getNextOrder"]
     1758 CALL                             R78 1 1
     1759 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1761 CALL                             R75 2 1
     1762 SETTABLEKS                       R75 R74 K119 ["Comment"]
     1764 MOVE                             R75 R21
     1765 JUMPIFNOT                        R75 ; [+28]
     1766 GETUPVAL                         R75 7
     1767 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1769 GETUPVAL                         R76 45
     1770 DUPTABLE                         R77 K341 [{"Title", "TotalHeight", "DeleteLocal", "ToggleCallback", "LayoutOrder"}]
     1771 LOADK                            R80 K88 ["General"]
     1772 LOADK                            R81 K120 ["DeleteLocal"]
     1773 NAMECALL                         R78 R60 K75 ["getText"]
     1775 CALL                             R78 3 1
     1776 SETTABLEKS                       R78 R77 K102 ["Title"]
     1778 JUMPIFNOT                        R21 ; [+2]
     1779 LOADN                            R78 120
     1780 JUMP                             ; [+1]
     1781 LOADN                            R78 80
     1782 SETTABLEKS                       R78 R77 K204 ["TotalHeight"]
     1784 SETTABLEKS                       R13 R77 K120 ["DeleteLocal"]
     1786 SETTABLEKS                       R32 R77 K338 ["ToggleCallback"]
     1788 NAMECALL                         R78 R61 K152 ["getNextOrder"]
     1790 CALL                             R78 1 1
     1791 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1793 CALL                             R75 2 1
     1794 SETTABLEKS                       R75 R74 K120 ["DeleteLocal"]
     1796 MOVE                             R75 R22
     1797 JUMPIFNOT                        R75 ; [+55]
     1798 GETUPVAL                         R75 15
     1799 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1801 GETUPVAL                         R76 16
     1802 GETTABLEKS                       R76 R76 K195 ["View"]
     1804 DUPTABLE                         R77 K343 [{["tag"] = "col auto-xy padding-top-xlarge", ["LayoutOrder"]}]
     1805 NAMECALL                         R78 R61 K152 ["getNextOrder"]
     1807 CALL                             R78 1 1
     1808 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1810 DUPTABLE                         R78 K345 [{"Section"}]
     1811 GETUPVAL                         R79 15
     1812 GETTABLEKS                       R79 R79 K96 ["createElement"]
     1814 GETUPVAL                         R80 32
     1815 DUPTABLE                         R81 K347 [{["LayoutOrder"] = 1, ["Title"], ["AutomaticContentHeight"] = True, ["Size"]}]
     1816 LOADK                            R84 K88 ["General"]
     1817 LOADK                            R85 K348 ["AnimationSectionTitle"]
     1818 NAMECALL                         R82 R60 K75 ["getText"]
     1820 CALL                             R82 3 1
     1821 SETTABLEKS                       R82 R81 K102 ["Title"]
     1823 GETIMPORT                        R82 K188 [UDim2.fromScale]
     1825 LOADN                            R83 1
     1826 LOADN                            R84 0
     1827 CALL                             R82 2 1
     1828 SETTABLEKS                       R82 R81 K2 ["Size"]
     1830 DUPTABLE                         R82 K350 [{"AnimationCheckboxCol"}]
     1831 GETUPVAL                         R83 15
     1832 GETTABLEKS                       R83 R83 K96 ["createElement"]
     1834 GETUPVAL                         R84 46
     1835 DUPTABLE                         R85 K353 [{["LayoutOrder"] = 1, ["Localization"], ["OnSelectionChanged"], ["OnSectionValidityChanged"]}]
     1836 SETTABLEKS                       R60 R85 K72 ["Localization"]
     1838 GETTABLEKS                       R86 R2 K354 ["onAnimationSelectionChanged"]
     1840 SETTABLEKS                       R86 R85 K351 ["OnSelectionChanged"]
     1842 GETTABLEKS                       R86 R2 K355 ["onanimationSectionValidityChanged"]
     1844 SETTABLEKS                       R86 R85 K352 ["OnSectionValidityChanged"]
     1846 CALL                             R83 2 1
     1847 SETTABLEKS                       R83 R82 K349 ["AnimationCheckboxCol"]
     1849 CALL                             R79 3 1
     1850 SETTABLEKS                       R79 R78 K344 ["Section"]
     1852 CALL                             R75 3 1
     1853 SETTABLEKS                       R75 R74 K121 ["AnimationPackProperties"]
     1855 CALL                             R71 3 -1
     1856 RETURN                           R71 -1

PROTO_22:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+2]
        2 NEWTABLE                         R1 0 0
        4 MOVE                             R0 R1
        5 DUPTABLE                         R1 K6 [{"publishingRequirements", "assetMediaIds", "assetMediaMetadataArray", "sellerStatusData", "instances", "allowedBundleTypeSettings"}]
        6 GETTABLEKS                       R2 R0 K0 ["publishingRequirements"]
        8 SETTABLEKS                       R2 R1 K0 ["publishingRequirements"]
       10 GETTABLEKS                       R2 R0 K1 ["assetMediaIds"]
       12 SETTABLEKS                       R2 R1 K1 ["assetMediaIds"]
       14 GETTABLEKS                       R2 R0 K2 ["assetMediaMetadataArray"]
       16 SETTABLEKS                       R2 R1 K2 ["assetMediaMetadataArray"]
       18 GETUPVAL                         R3 0
       19 CALL                             R3 0 1
       20 JUMPIFNOT                        R3 ; [+3]
       21 GETTABLEKS                       R2 R0 K3 ["sellerStatusData"]
       23 JUMP                             ; [+1]
       24 LOADNIL                          R2
       25 SETTABLEKS                       R2 R1 K3 ["sellerStatusData"]
       27 GETTABLEKS                       R2 R0 K4 ["instances"]
       29 SETTABLEKS                       R2 R1 K4 ["instances"]
       31 GETTABLEKS                       R2 R0 K5 ["allowedBundleTypeSettings"]
       33 SETTABLEKS                       R2 R1 K5 ["allowedBundleTypeSettings"]
       35 GETUPVAL                         R2 1
       36 CALL                             R2 0 1
       37 JUMPIFNOT                        R2 ; [+21]
       38 GETTABLEKS                       R2 R0 K7 ["versionHistoryWithDescriptions"]
       40 JUMPIFNOT                        R2 ; [+3]
       41 GETTABLEKS                       R3 R0 K7 ["versionHistoryWithDescriptions"]
       43 GETTABLEN                        R2 R3 1
       44 JUMPIFEQKNIL                     R2 ; [+11]
       46 GETTABLEKS                       R4 R2 K8 ["moderationState"]
       48 GETUPVAL                         R5 2
       49 GETTABLEKS                       R5 R5 K9 ["MODERATION_STATE_REJECTED"]
       51 JUMPIFNOTEQ                      R4 R5 ; [+4]
       53 GETTABLEKS                       R3 R2 K10 ["assetVersionNumber"]
       55 JUMP                             ; [+1]
       56 LOADNIL                          R3
       57 SETTABLEKS                       R3 R1 K11 ["rejectedVersionNumber"]
       59 RETURN                           R1 1

PROTO_23:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETUPVAL                         R4 2
        3 GETTABLEKS                       R4 R4 K0 ["SIDE_TABS"]
        5 GETTABLEKS                       R4 R4 K1 ["General"]
        7 MOVE                             R5 R0
        8 MOVE                             R6 R1
        9 CALL                             R3 3 -1
       10 CALL                             R2 -1 0
       11 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_25:
        0 DUPTABLE                         R1 K2 [{"setFieldError", "onAssetValidationResultChanged"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 SETTABLEKS                       R2 R1 K0 ["setFieldError"]
        7 NEWCLOSURE                       R2 P1
        8 CAPTURE                          VAL R0
        9 CAPTURE                          UPVAL U2
       10 SETTABLEKS                       R2 R1 K1 ["onAssetValidationResultChanged"]
       12 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["GuiService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["BrowserService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K6 [script]
       15 GETTABLEKS                       R2 R2 K7 ["Parent"]
       17 GETTABLEKS                       R2 R2 K7 ["Parent"]
       19 GETTABLEKS                       R2 R2 K7 ["Parent"]
       21 GETTABLEKS                       R2 R2 K7 ["Parent"]
       23 GETTABLEKS                       R3 R2 K8 ["Src"]
       25 GETTABLEKS                       R3 R3 K9 ["Util"]
       27 GETTABLEKS                       R4 R2 K10 ["Packages"]
       29 GETIMPORT                        R5 K12 [require]
       31 GETTABLEKS                       R6 R4 K13 ["Cryo"]
       33 CALL                             R5 1 1
       34 GETIMPORT                        R6 K12 [require]
       36 GETTABLEKS                       R7 R4 K14 ["Framework"]
       38 CALL                             R6 1 1
       39 GETIMPORT                        R7 K12 [require]
       41 GETTABLEKS                       R8 R4 K15 ["SharedPluginConstants"]
       43 CALL                             R7 1 1
       44 GETTABLEKS                       R8 R6 K9 ["Util"]
       46 GETTABLEKS                       R8 R8 K16 ["CrossPluginCommunication"]
       48 GETTABLEKS                       R8 R8 K17 ["new"]
       50 GETTABLEKS                       R9 R7 K18 ["ASSET_MANAGER"]
       52 GETTABLEKS                       R9 R9 K19 ["CPC_ID"]
       54 CALL                             R8 1 1
       55 GETIMPORT                        R9 K12 [require]
       57 GETTABLEKS                       R10 R4 K20 ["Foundation"]
       59 CALL                             R9 1 1
       60 GETIMPORT                        R10 K1 [game]
       62 LOADK                            R12 K21 ["ToolboxVideoConfigSharing2"]
       63 NAMECALL                         R10 R10 K22 ["GetFastFlag"]
       65 CALL                             R10 2 1
       66 GETIMPORT                        R11 K12 [require]
       68 GETTABLEKS                       R12 R2 K8 ["Src"]
       70 GETTABLEKS                       R12 R12 K9 ["Util"]
       72 GETTABLEKS                       R12 R12 K23 ["SharedFlags"]
       74 GETTABLEKS                       R12 R12 K24 ["getFFlagToolboxEnableFiatFully"]
       76 CALL                             R11 1 1
       77 GETIMPORT                        R12 K12 [require]
       79 GETTABLEKS                       R13 R2 K8 ["Src"]
       81 GETTABLEKS                       R13 R13 K9 ["Util"]
       83 GETTABLEKS                       R13 R13 K23 ["SharedFlags"]
       85 GETTABLEKS                       R13 R13 K25 ["getFFlagToolboxAssetConfigOnboardingLink"]
       87 CALL                             R12 1 1
       88 GETIMPORT                        R13 K1 [game]
       90 LOADK                            R15 K26 ["ToolboxRemoveRestrictedAssetWarning2"]
       91 NAMECALL                         R13 R13 K22 ["GetFastFlag"]
       93 CALL                             R13 2 1
       94 GETIMPORT                        R14 K12 [require]
       96 GETTABLEKS                       R15 R4 K27 ["React"]
       98 CALL                             R14 1 1
       99 GETIMPORT                        R15 K12 [require]
      101 GETTABLEKS                       R16 R4 K28 ["Roact"]
      103 CALL                             R15 1 1
      104 GETIMPORT                        R16 K12 [require]
      106 GETTABLEKS                       R17 R4 K29 ["RoactRodux"]
      108 CALL                             R16 1 1
      109 GETIMPORT                        R17 K12 [require]
      111 GETTABLEKS                       R18 R4 K14 ["Framework"]
      113 CALL                             R17 1 1
      114 GETTABLEKS                       R17 R17 K30 ["ContextServices"]
      116 GETTABLEKS                       R18 R17 K31 ["withContext"]
      118 GETTABLEKS                       R19 R6 K32 ["UI"]
      120 GETIMPORT                        R20 K12 [require]
      122 GETTABLEKS                       R21 R2 K8 ["Src"]
      124 GETTABLEKS                       R21 R21 K33 ["Components"]
      126 GETTABLEKS                       R21 R21 K34 ["MultiImagePickerWrapper"]
      128 CALL                             R20 1 1
      129 GETTABLEKS                       R21 R19 K35 ["TextLabel"]
      131 GETTABLEKS                       R22 R19 K36 ["TitledFrame"]
      133 GETTABLEKS                       R23 R19 K37 ["BulletList"]
      135 GETTABLEKS                       R24 R19 K38 ["LinkText"]
      137 GETTABLEKS                       R25 R19 K39 ["Pane"]
      139 GETIMPORT                        R26 K12 [require]
      141 GETTABLEKS                       R27 R2 K8 ["Src"]
      143 GETTABLEKS                       R27 R27 K33 ["Components"]
      145 GETTABLEKS                       R27 R27 K40 ["StyledScrollingFrame"]
      147 CALL                             R26 1 1
      148 GETIMPORT                        R27 K12 [require]
      150 GETTABLEKS                       R28 R4 K41 ["Dash"]
      152 CALL                             R27 1 1
      153 GETTABLEKS                       R28 R27 K42 ["map"]
      155 GETIMPORT                        R29 K12 [require]
      157 GETTABLEKS                       R30 R3 K43 ["createAssetMediaMetadata"]
      159 CALL                             R29 1 1
      160 GETIMPORT                        R30 K12 [require]
      162 GETTABLEKS                       R31 R3 K44 ["LayoutOrderIterator"]
      164 CALL                             R30 1 1
      165 GETIMPORT                        R31 K12 [require]
      167 GETTABLEKS                       R32 R3 K45 ["AssetConfigConstants"]
      169 CALL                             R31 1 1
      170 GETIMPORT                        R32 K12 [require]
      172 GETTABLEKS                       R33 R3 K46 ["AssetConfigUtil"]
      174 CALL                             R32 1 1
      175 GETIMPORT                        R33 K12 [require]
      177 GETTABLEKS                       R34 R3 K47 ["Constants"]
      179 CALL                             R33 1 1
      180 GETIMPORT                        R34 K12 [require]
      182 GETTABLEKS                       R35 R2 K8 ["Src"]
      184 GETTABLEKS                       R35 R35 K9 ["Util"]
      186 GETTABLEKS                       R35 R35 K48 ["Images"]
      188 CALL                             R34 1 1
      189 GETIMPORT                        R35 K12 [require]
      191 GETTABLEKS                       R36 R2 K8 ["Src"]
      193 GETTABLEKS                       R36 R36 K49 ["Localization"]
      195 GETTABLEKS                       R36 R36 K50 ["getLocalizedAssetTextMap"]
      197 CALL                             R35 1 1
      198 GETIMPORT                        R36 K12 [require]
      200 GETTABLEKS                       R37 R3 K51 ["ToolboxUtilities"]
      202 CALL                             R36 1 1
      203 GETIMPORT                        R37 K12 [require]
      205 GETTABLEKS                       R38 R3 K52 ["FiatTempConstants"]
      207 CALL                             R37 1 1
      208 GETIMPORT                        R38 K12 [require]
      210 GETTABLEKS                       R39 R3 K53 ["Urls"]
      212 CALL                             R38 1 1
      213 GETTABLEKS                       R39 R2 K8 ["Src"]
      215 GETTABLEKS                       R39 R39 K33 ["Components"]
      217 GETTABLEKS                       R39 R39 K54 ["AssetConfiguration"]
      219 GETIMPORT                        R40 K12 [require]
      221 GETTABLEKS                       R41 R2 K8 ["Src"]
      223 GETTABLEKS                       R41 R41 K55 ["Actions"]
      225 GETTABLEKS                       R41 R41 K56 ["SetUploadAssetValidationStatus"]
      227 CALL                             R40 1 1
      228 GETIMPORT                        R41 K12 [require]
      230 GETTABLEKS                       R42 R39 K57 ["ConfigTextField"]
      232 CALL                             R41 1 1
      233 GETIMPORT                        R42 K12 [require]
      235 GETTABLEKS                       R43 R39 K58 ["ConfigAccess"]
      237 CALL                             R42 1 1
      238 GETIMPORT                        R43 K12 [require]
      240 GETTABLEKS                       R44 R39 K59 ["ConfigDeleteLocal"]
      242 CALL                             R43 1 1
      243 GETIMPORT                        R44 K12 [require]
      245 GETTABLEKS                       R45 R39 K60 ["ConfigCopy"]
      247 CALL                             R44 1 1
      248 GETIMPORT                        R45 K12 [require]
      250 GETTABLEKS                       R46 R39 K61 ["ConfigAssetType"]
      252 CALL                             R45 1 1
      253 GETIMPORT                        R46 K12 [require]
      255 GETTABLEKS                       R47 R39 K62 ["PublishToMarketplaceToggle"]
      257 CALL                             R46 1 1
      258 GETIMPORT                        R47 K12 [require]
      260 GETTABLEKS                       R48 R39 K63 ["ConfigComment"]
      262 CALL                             R47 1 1
      263 GETIMPORT                        R48 K12 [require]
      265 GETTABLEKS                       R49 R39 K64 ["ConfigSharing"]
      267 CALL                             R48 1 1
      268 GETIMPORT                        R49 K12 [require]
      270 GETTABLEKS                       R50 R39 K65 ["ConfigSectionWrapper"]
      272 CALL                             R49 1 1
      273 GETIMPORT                        R50 K12 [require]
      275 GETTABLEKS                       R51 R39 K66 ["Header"]
      277 CALL                             R50 1 1
      278 GETIMPORT                        R51 K12 [require]
      280 GETTABLEKS                       R52 R39 K67 ["AnimationCheckboxCol"]
      282 CALL                             R51 1 1
      283 GETIMPORT                        R52 K12 [require]
      285 GETTABLEKS                       R53 R39 K68 ["FiatPriceComponent"]
      287 CALL                             R52 1 1
      288 GETIMPORT                        R53 K12 [require]
      290 GETTABLEKS                       R54 R39 K69 ["DataConsentToggle"]
      292 CALL                             R53 1 1
      293 GETIMPORT                        R54 K12 [require]
      295 GETTABLEKS                       R55 R39 K70 ["SpecialAttributeSection"]
      297 CALL                             R54 1 1
      298 GETIMPORT                        R55 K12 [require]
      300 GETTABLEKS                       R56 R39 K71 ["UGCBundleValidation"]
      302 CALL                             R55 1 1
      303 GETIMPORT                        R56 K12 [require]
      305 GETTABLEKS                       R57 R39 K72 ["ThumbnailOrientationSelector"]
      307 CALL                             R56 1 1
      308 GETIMPORT                        R57 K12 [require]
      310 GETTABLEKS                       R58 R39 K73 ["ThumbnailSkinColorSelector"]
      312 CALL                             R57 1 1
      313 GETIMPORT                        R58 K12 [require]
      315 GETTABLEKS                       R59 R2 K8 ["Src"]
      317 GETTABLEKS                       R59 R59 K9 ["Util"]
      319 GETTABLEKS                       R59 R59 K74 ["ColorPicker"]
      321 CALL                             R58 1 1
      322 GETIMPORT                        R59 K12 [require]
      324 GETTABLEKS                       R60 R39 K75 ["AvatarItemSection"]
      326 CALL                             R59 1 1
      327 GETIMPORT                        R60 K12 [require]
      329 GETTABLEKS                       R61 R3 K76 ["ThumbnailCameraPresets"]
      331 CALL                             R60 1 1
      332 GETIMPORT                        R61 K12 [require]
      334 GETTABLEKS                       R62 R3 K77 ["ThumbnailSkinColor"]
      336 CALL                             R61 1 1
      337 GETIMPORT                        R62 K12 [require]
      339 GETTABLEKS                       R63 R2 K8 ["Src"]
      341 GETTABLEKS                       R63 R63 K78 ["Flags"]
      343 GETTABLEKS                       R63 R63 K79 ["getFFlagToolboxPublishOnApproval"]
      345 CALL                             R62 1 1
      346 GETIMPORT                        R63 K12 [require]
      348 GETTABLEKS                       R64 R2 K8 ["Src"]
      350 GETTABLEKS                       R64 R64 K78 ["Flags"]
      352 GETTABLEKS                       R64 R64 K80 ["getFFlagToolboxThumbnailCameraPresets"]
      354 CALL                             R63 1 1
      355 GETIMPORT                        R64 K12 [require]
      357 GETTABLEKS                       R65 R2 K8 ["Src"]
      359 GETTABLEKS                       R65 R65 K78 ["Flags"]
      361 GETTABLEKS                       R65 R65 K81 ["getFFlagToolboxThumbnailSkinColor"]
      363 CALL                             R64 1 1
      364 GETIMPORT                        R65 K12 [require]
      366 GETTABLEKS                       R66 R2 K8 ["Src"]
      368 GETTABLEKS                       R66 R66 K78 ["Flags"]
      370 GETTABLEKS                       R66 R66 K82 ["getFFlagToolboxAssetConfigGroupOwnership"]
      372 CALL                             R65 1 1
      373 GETIMPORT                        R66 K12 [require]
      375 GETTABLEKS                       R67 R2 K8 ["Src"]
      377 GETTABLEKS                       R67 R67 K78 ["Flags"]
      379 GETTABLEKS                       R67 R67 K83 ["getFFlagToolboxHideSpecialAttributeForNonAvatarItems"]
      381 CALL                             R66 1 1
      382 GETIMPORT                        R67 K12 [require]
      384 GETTABLEKS                       R68 R2 K8 ["Src"]
      386 GETTABLEKS                       R68 R68 K78 ["Flags"]
      388 GETTABLEKS                       R68 R68 K84 ["getFFlagToolboxAvatarItemSection"]
      390 CALL                             R67 1 1
      391 GETIMPORT                        R68 K12 [require]
      393 GETTABLEKS                       R69 R2 K8 ["Src"]
      395 GETTABLEKS                       R69 R69 K78 ["Flags"]
      397 GETTABLEKS                       R69 R69 K85 ["getFStringToolboxAssetAppealPage"]
      399 CALL                             R68 1 1
      400 GETIMPORT                        R69 K12 [require]
      402 GETTABLEKS                       R70 R2 K8 ["Src"]
      404 GETTABLEKS                       R70 R70 K78 ["Flags"]
      406 GETTABLEKS                       R70 R70 K86 ["getFFlagToolboxEnableExtendedVersioning"]
      408 CALL                             R69 1 1
      409 GETIMPORT                        R70 K12 [require]
      411 GETTABLEKS                       R71 R2 K8 ["Src"]
      413 GETTABLEKS                       R71 R71 K9 ["Util"]
      415 GETTABLEKS                       R71 R71 K87 ["canImportNewAssetVersion"]
      417 CALL                             R70 1 1
      418 GETIMPORT                        R71 K12 [require]
      420 GETTABLEKS                       R72 R2 K8 ["Src"]
      422 GETTABLEKS                       R72 R72 K88 ["Types"]
      424 GETTABLEKS                       R72 R72 K89 ["MarketplaceFiatServiceTypes"]
      426 CALL                             R71 1 1
      427 GETIMPORT                        R72 K12 [require]
      429 GETTABLEKS                       R73 R2 K8 ["Src"]
      431 GETTABLEKS                       R73 R73 K55 ["Actions"]
      433 GETTABLEKS                       R73 R73 K90 ["SetFieldError"]
      435 CALL                             R72 1 1
      436 GETIMPORT                        R73 K12 [require]
      438 GETTABLEKS                       R74 R2 K8 ["Src"]
      440 GETTABLEKS                       R74 R74 K9 ["Util"]
      442 GETTABLEKS                       R74 R74 K91 ["PageInfoHelper"]
      444 CALL                             R73 1 1
      445 GETTABLEKS                       R74 R15 K92 ["PureComponent"]
      447 LOADK                            R76 K93 ["PublishAsset"]
      448 NAMECALL                         R74 R74 K94 ["extend"]
      450 CALL                             R74 2 1
      451 DUPCLOSURE                       R75 K95 [PROTO_2]
      452 CAPTURE                          VAL R9
      453 CAPTURE                          VAL R17
      454 CAPTURE                          VAL R1
      455 CAPTURE                          VAL R68
      456 CAPTURE                          VAL R70
      457 CAPTURE                          VAL R8
      458 CAPTURE                          VAL R7
      459 CAPTURE                          VAL R14
      460 DUPCLOSURE                       R76 K96 [PROTO_12]
      461 CAPTURE                          VAL R31
      462 CAPTURE                          VAL R15
      463 CAPTURE                          VAL R0
      464 CAPTURE                          VAL R36
      465 CAPTURE                          VAL R12
      466 SETTABLEKS                       R76 R74 K97 ["init"]
      468 DUPCLOSURE                       R76 K98 [PROTO_13]
      469 SETTABLEKS                       R76 R74 K99 ["bumpCanvas"]
      471 DUPCLOSURE                       R76 K100 [PROTO_14]
      472 CAPTURE                          VAL R32
      473 CAPTURE                          VAL R30
      474 CAPTURE                          VAL R14
      475 CAPTURE                          VAL R9
      476 CAPTURE                          VAL R35
      477 SETTABLEKS                       R76 R74 K101 ["getMissingOptionalPartsMessage"]
      479 DUPCLOSURE                       R76 K102 [PROTO_15]
      480 CAPTURE                          VAL R32
      481 CAPTURE                          VAL R30
      482 CAPTURE                          VAL R14
      483 CAPTURE                          VAL R9
      484 SETTABLEKS                       R76 R74 K103 ["getUnknownMeshPartMessage"]
      486 DUPCLOSURE                       R76 K104 [PROTO_21]
      487 CAPTURE                          VAL R31
      488 CAPTURE                          VAL R32
      489 CAPTURE                          VAL R38
      490 CAPTURE                          VAL R36
      491 CAPTURE                          VAL R13
      492 CAPTURE                          VAL R10
      493 CAPTURE                          VAL R30
      494 CAPTURE                          VAL R15
      495 CAPTURE                          VAL R28
      496 CAPTURE                          VAL R29
      497 CAPTURE                          VAL R26
      498 CAPTURE                          VAL R25
      499 CAPTURE                          VAL R33
      500 CAPTURE                          VAL R34
      501 CAPTURE                          VAL R69
      502 CAPTURE                          VAL R14
      503 CAPTURE                          VAL R9
      504 CAPTURE                          VAL R75
      505 CAPTURE                          VAL R50
      506 CAPTURE                          VAL R41
      507 CAPTURE                          VAL R63
      508 CAPTURE                          VAL R60
      509 CAPTURE                          VAL R56
      510 CAPTURE                          VAL R67
      511 CAPTURE                          VAL R59
      512 CAPTURE                          VAL R45
      513 CAPTURE                          VAL R42
      514 CAPTURE                          VAL R65
      515 CAPTURE                          VAL R58
      516 CAPTURE                          VAL R64
      517 CAPTURE                          VAL R61
      518 CAPTURE                          VAL R57
      519 CAPTURE                          VAL R49
      520 CAPTURE                          VAL R55
      521 CAPTURE                          VAL R62
      522 CAPTURE                          VAL R46
      523 CAPTURE                          VAL R5
      524 CAPTURE                          VAL R53
      525 CAPTURE                          VAL R66
      526 CAPTURE                          VAL R54
      527 CAPTURE                          VAL R48
      528 CAPTURE                          VAL R21
      529 CAPTURE                          VAL R24
      530 CAPTURE                          VAL R0
      531 CAPTURE                          VAL R47
      532 CAPTURE                          VAL R43
      533 CAPTURE                          VAL R51
      534 SETTABLEKS                       R76 R74 K105 ["render"]
      536 DUPCLOSURE                       R76 K106 [PROTO_22]
      537 CAPTURE                          VAL R12
      538 CAPTURE                          VAL R69
      539 CAPTURE                          VAL R31
      540 DUPCLOSURE                       R77 K107 [PROTO_25]
      541 CAPTURE                          VAL R72
      542 CAPTURE                          VAL R31
      543 CAPTURE                          VAL R40
      544 MOVE                             R78 R18
      545 DUPTABLE                         R79 K109 [{"Localization", "Stylizer"}]
      546 GETTABLEKS                       R80 R17 K49 ["Localization"]
      548 SETTABLEKS                       R80 R79 K49 ["Localization"]
      550 GETTABLEKS                       R80 R17 K108 ["Stylizer"]
      552 SETTABLEKS                       R80 R79 K108 ["Stylizer"]
      554 CALL                             R78 1 1
      555 MOVE                             R79 R74
      556 CALL                             R78 1 1
      557 MOVE                             R74 R78
      558 GETTABLEKS                       R78 R16 K110 ["connect"]
      560 MOVE                             R79 R76
      561 MOVE                             R80 R77
      562 CALL                             R78 2 1
      563 MOVE                             R79 R74
      564 CALL                             R78 1 -1
      565 RETURN                           R78 -1
