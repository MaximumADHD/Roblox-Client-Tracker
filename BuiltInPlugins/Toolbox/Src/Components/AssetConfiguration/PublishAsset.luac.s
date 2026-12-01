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
      378 DUPTABLE                         R74 K121 [{"Padding", "UIListLayout", "ModelWarningFrame", "ModerationBanner", "Header", "Title", "Description", "ThumbnailOrientation", "AvatarItemSection", "AssetTypeSelection", "Creator", "ColorPickerRow", "ContentTypeBodyValidation", "PublishToMarketplace", "DataSharingConsent", "SpecialAttribute", "Ownership", "DividerBase", "Sharing", "SharingDivider", "CreatorStoreConfigurationFrame", "Comment", "DeleteLocal", "AnimationPackProperties"}]
      379 GETUPVAL                         R75 7
      380 GETTABLEKS                       R75 R75 K96 ["createElement"]
      382 LOADK                            R76 K122 ["UIPadding"]
      383 DUPTABLE                         R77 K127 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      384 GETIMPORT                        R78 K129 [UDim.new]
      386 LOADN                            R79 0
      387 LOADN                            R80 24
      388 CALL                             R78 2 1
      389 SETTABLEKS                       R78 R77 K123 ["PaddingTop"]
      391 GETIMPORT                        R78 K129 [UDim.new]
      393 LOADN                            R79 0
      394 LOADN                            R80 24
      395 CALL                             R78 2 1
      396 SETTABLEKS                       R78 R77 K124 ["PaddingBottom"]
      398 GETIMPORT                        R78 K129 [UDim.new]
      400 LOADN                            R79 0
      401 LOADN                            R80 24
      402 CALL                             R78 2 1
      403 SETTABLEKS                       R78 R77 K125 ["PaddingLeft"]
      405 GETIMPORT                        R78 K129 [UDim.new]
      407 LOADN                            R79 0
      408 LOADN                            R80 24
      409 CALL                             R78 2 1
      410 SETTABLEKS                       R78 R77 K126 ["PaddingRight"]
      412 CALL                             R75 2 1
      413 SETTABLEKS                       R75 R74 K97 ["Padding"]
      415 GETUPVAL                         R75 7
      416 GETTABLEKS                       R75 R75 K96 ["createElement"]
      418 LOADK                            R76 K98 ["UIListLayout"]
      419 NEWTABLE                         R77 8 0
      421 GETIMPORT                        R78 K132 [Enum.FillDirection.Vertical]
      423 SETTABLEKS                       R78 R77 K130 ["FillDirection"]
      425 GETIMPORT                        R78 K135 [Enum.HorizontalAlignment.Left]
      427 SETTABLEKS                       R78 R77 K133 ["HorizontalAlignment"]
      429 GETIMPORT                        R78 K138 [Enum.VerticalAlignment.Top]
      431 SETTABLEKS                       R78 R77 K136 ["VerticalAlignment"]
      433 GETIMPORT                        R78 K140 [Enum.SortOrder.LayoutOrder]
      435 SETTABLEKS                       R78 R77 K139 ["SortOrder"]
      437 GETIMPORT                        R78 K129 [UDim.new]
      439 LOADN                            R79 0
      440 LOADN                            R80 0
      441 CALL                             R78 2 1
      442 SETTABLEKS                       R78 R77 K97 ["Padding"]
      444 GETUPVAL                         R78 7
      445 GETTABLEKS                       R78 R78 K141 ["Change"]
      447 GETTABLEKS                       R78 R78 K142 ["AbsoluteContentSize"]
      449 GETTABLEKS                       R79 R0 K143 ["refreshCanvas"]
      451 JUMPIF                           R79 ; [+3]
      452 NEWCLOSURE                       R79 P1
      453 CAPTURE                          VAL R0
      454 CAPTURE                          VAL R3
      455 SETTABLE                         R79 R77 R78
      456 GETUPVAL                         R78 7
      457 GETTABLEKS                       R78 R78 K81 ["Ref"]
      459 GETTABLEKS                       R79 R0 K144 ["listLayoutRef"]
      461 SETTABLE                         R79 R77 R78
      462 CALL                             R75 2 1
      463 SETTABLEKS                       R75 R74 K98 ["UIListLayout"]
      465 JUMPIF                           R44 ; [+112]
      466 JUMPIFNOT                        R19 ; [+111]
      467 JUMPIFNOT                        R45 ; [+110]
      468 GETUPVAL                         R75 7
      469 GETTABLEKS                       R75 R75 K96 ["createElement"]
      471 GETUPVAL                         R76 11
      472 DUPTABLE                         R77 K148 [{["HorizontalAlignment"], ["Layout"], ["LayoutOrder"], ["Size"], ["Padding"], ["Spacing"] = 5, ["VerticalAlignment"]}]
      473 GETIMPORT                        R78 K135 [Enum.HorizontalAlignment.Left]
      475 SETTABLEKS                       R78 R77 K133 ["HorizontalAlignment"]
      477 GETIMPORT                        R78 K150 [Enum.FillDirection.Horizontal]
      479 SETTABLEKS                       R78 R77 K145 ["Layout"]
      481 NAMECALL                         R78 R61 K151 ["getNextOrder"]
      483 CALL                             R78 1 1
      484 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
      486 GETIMPORT                        R78 K153 [UDim2.new]
      488 LOADN                            R79 1
      489 LOADN                            R80 0
      490 LOADN                            R81 0
      491 GETUPVAL                         R82 12
      492 GETTABLEKS                       R82 R82 K154 ["FONT_SIZE_TITLE"]
      494 CALL                             R78 4 1
      495 SETTABLEKS                       R78 R77 K2 ["Size"]
      497 DUPTABLE                         R78 K157 [{["Bottom"] = 30}]
      498 SETTABLEKS                       R78 R77 K97 ["Padding"]
      500 GETIMPORT                        R78 K138 [Enum.VerticalAlignment.Top]
      502 SETTABLEKS                       R78 R77 K136 ["VerticalAlignment"]
      504 DUPTABLE                         R78 K160 [{"Icon", "WarningText"}]
      505 GETUPVAL                         R79 7
      506 GETTABLEKS                       R79 R79 K96 ["createElement"]
      508 LOADK                            R80 K161 ["ImageLabel"]
      509 DUPTABLE                         R81 K166 [{["LayoutOrder"] = 1, ["BackgroundTransparency"] = 1, ["Image"], ["ImageColor3"], ["Size"]}]
      510 GETUPVAL                         R82 13
      511 GETTABLEKS                       R82 R82 K167 ["WARNING_ICON"]
      513 SETTABLEKS                       R82 R81 K164 ["Image"]
      515 GETTABLEKS                       R82 R62 K168 ["warningIconColor"]
      517 SETTABLEKS                       R82 R81 K165 ["ImageColor3"]
      519 GETIMPORT                        R82 K170 [UDim2.fromOffset]
      521 LOADN                            R83 24
      522 LOADN                            R84 24
      523 CALL                             R82 2 1
      524 SETTABLEKS                       R82 R81 K2 ["Size"]
      526 CALL                             R79 2 1
      527 SETTABLEKS                       R79 R78 K158 ["Icon"]
      529 GETUPVAL                         R79 7
      530 GETTABLEKS                       R79 R79 K96 ["createElement"]
      532 LOADK                            R80 K171 ["TextLabel"]
      533 DUPTABLE                         R81 K182 [{["AutomaticSize"], ["LayoutOrder"] = 2, ["BackgroundTransparency"] = 1, ["Font"], ["Size"], ["Text"], ["TextWrapped"] = True, ["TextColor3"], ["TextXAlignment"], ["TextYAlignment"], ["TextSize"]}]
      534 GETIMPORT                        R82 K184 [Enum.AutomaticSize.XY]
      536 SETTABLEKS                       R82 R81 K172 ["AutomaticSize"]
      538 GETUPVAL                         R82 12
      539 GETTABLEKS                       R82 R82 K185 ["FONT"]
      541 SETTABLEKS                       R82 R81 K174 ["Font"]
      543 GETIMPORT                        R82 K153 [UDim2.new]
      545 LOADN                            R83 1
      546 LOADN                            R84 0
      547 LOADN                            R85 1
      548 LOADN                            R86 0
      549 CALL                             R82 4 1
      550 SETTABLEKS                       R82 R81 K2 ["Size"]
      552 SETTABLEKS                       R59 R81 K175 ["Text"]
      554 GETTABLEKS                       R82 R1 K186 ["assetConfig"]
      556 GETTABLEKS                       R82 R82 K187 ["warningColor"]
      558 SETTABLEKS                       R82 R81 K178 ["TextColor3"]
      560 GETIMPORT                        R82 K188 [Enum.TextXAlignment.Left]
      562 SETTABLEKS                       R82 R81 K179 ["TextXAlignment"]
      564 GETIMPORT                        R82 K190 [Enum.TextYAlignment.Center]
      566 SETTABLEKS                       R82 R81 K180 ["TextYAlignment"]
      568 GETUPVAL                         R82 12
      569 GETTABLEKS                       R82 R82 K154 ["FONT_SIZE_TITLE"]
      571 SETTABLEKS                       R82 R81 K181 ["TextSize"]
      573 CALL                             R79 2 1
      574 SETTABLEKS                       R79 R78 K159 ["WarningText"]
      576 CALL                             R75 3 1
      577 JUMP                             ; [+1]
      578 LOADNIL                          R75
      579 SETTABLEKS                       R75 R74 K99 ["ModelWarningFrame"]
      581 GETUPVAL                         R76 14
      582 CALL                             R76 0 1
      583 JUMPIFNOT                        R76 ; [+36]
      584 GETTABLEKS                       R76 R2 K191 ["rejectedVersionNumber"]
      586 JUMPIFEQKNIL                     R76 ; [+33]
      588 GETUPVAL                         R75 15
      589 GETTABLEKS                       R75 R75 K96 ["createElement"]
      591 GETUPVAL                         R76 16
      592 GETTABLEKS                       R76 R76 K192 ["View"]
      594 DUPTABLE                         R77 K195 [{["LayoutOrder"], ["tag"] = "size-full-0 auto-y padding-bottom-medium"}]
      595 NAMECALL                         R78 R61 K151 ["getNextOrder"]
      597 CALL                             R78 1 1
      598 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
      600 GETUPVAL                         R78 15
      601 GETTABLEKS                       R78 R78 K96 ["createElement"]
      603 GETUPVAL                         R79 17
      604 DUPTABLE                         R80 K198 [{"AssetId", "AssetVersion", "AssetType"}]
      605 GETTABLEKS                       R81 R2 K33 ["assetId"]
      607 SETTABLEKS                       R81 R80 K196 ["AssetId"]
      609 GETTABLEKS                       R81 R2 K191 ["rejectedVersionNumber"]
      611 SETTABLEKS                       R81 R80 K197 ["AssetVersion"]
      613 GETTABLEKS                       R81 R2 K13 ["assetTypeEnum"]
      615 SETTABLEKS                       R81 R80 K18 ["AssetType"]
      617 CALL                             R78 2 -1
      618 CALL                             R75 -1 1
      619 JUMP                             ; [+1]
      620 LOADNIL                          R75
      621 SETTABLEKS                       R75 R74 K100 ["ModerationBanner"]
      623 JUMPIFNOT                        R20 ; [+19]
      624 GETUPVAL                         R75 7
      625 GETTABLEKS                       R75 R75 K96 ["createElement"]
      627 GETUPVAL                         R76 18
      628 DUPTABLE                         R77 K199 [{"LayoutOrder", "Title"}]
      629 NAMECALL                         R78 R61 K151 ["getNextOrder"]
      631 CALL                             R78 1 1
      632 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
      634 LOADK                            R80 K76 ["AssetConfig"]
      635 LOADK                            R81 K200 ["PublishPluginHeader"]
      636 NAMECALL                         R78 R60 K75 ["getText"]
      638 CALL                             R78 3 1
      639 SETTABLEKS                       R78 R77 K102 ["Title"]
      641 CALL                             R75 2 1
      642 JUMP                             ; [+1]
      643 LOADNIL                          R75
      644 SETTABLEKS                       R75 R74 K101 ["Header"]
      646 GETUPVAL                         R75 7
      647 GETTABLEKS                       R75 R75 K96 ["createElement"]
      649 GETUPVAL                         R76 19
      650 DUPTABLE                         R77 K208 [{["Title"], ["TotalHeight"] = 100, ["MaxCount"], ["TextChangeCallBack"], ["TextContent"], ["showRequiredError"], ["ErrorCallback"], ["LayoutOrder"]}]
      651 LOADK                            R80 K88 ["General"]
      652 LOADK                            R81 K102 ["Title"]
      653 NAMECALL                         R78 R60 K75 ["getText"]
      655 CALL                             R78 3 1
      656 SETTABLEKS                       R78 R77 K102 ["Title"]
      658 GETUPVAL                         R78 0
      659 GETTABLEKS                       R78 R78 K209 ["NAME_CHARACTER_LIMIT"]
      661 SETTABLEKS                       R78 R77 K203 ["MaxCount"]
      663 SETTABLEKS                       R25 R77 K204 ["TextChangeCallBack"]
      665 SETTABLEKS                       R7 R77 K205 ["TextContent"]
      667 GETTABLEKS                       R78 R2 K210 ["showNameRequiredError"]
      669 SETTABLEKS                       R78 R77 K206 ["showRequiredError"]
      671 NEWCLOSURE                       R78 P2
      672 CAPTURE                          VAL R0
      673 CAPTURE                          UPVAL U0
      674 SETTABLEKS                       R78 R77 K207 ["ErrorCallback"]
      676 NAMECALL                         R78 R61 K151 ["getNextOrder"]
      678 CALL                             R78 1 1
      679 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
      681 CALL                             R75 2 1
      682 SETTABLEKS                       R75 R74 K102 ["Title"]
      684 GETUPVAL                         R75 7
      685 GETTABLEKS                       R75 R75 K96 ["createElement"]
      687 GETUPVAL                         R76 19
      688 DUPTABLE                         R77 K213 [{["BottomRightText"], ["Title"], ["TotalHeight"] = 180, ["MaxCount"], ["TextChangeCallBack"], ["TextContent"], ["showRequiredError"], ["ErrorCallback"], ["LayoutOrder"]}]
      689 LOADK                            R80 K214 ["AssetConfigDescription"]
      690 LOADK                            R81 K215 ["AddRobloxLinks"]
      691 NAMECALL                         R78 R60 K75 ["getText"]
      693 CALL                             R78 3 1
      694 SETTABLEKS                       R78 R77 K211 ["BottomRightText"]
      696 LOADK                            R80 K88 ["General"]
      697 LOADK                            R81 K103 ["Description"]
      698 NAMECALL                         R78 R60 K75 ["getText"]
      700 CALL                             R78 3 1
      701 SETTABLEKS                       R78 R77 K102 ["Title"]
      703 GETUPVAL                         R78 0
      704 GETTABLEKS                       R78 R78 K216 ["DESCRIPTION_CHARACTER_LIMIT"]
      706 SETTABLEKS                       R78 R77 K203 ["MaxCount"]
      708 SETTABLEKS                       R26 R77 K204 ["TextChangeCallBack"]
      710 SETTABLEKS                       R8 R77 K205 ["TextContent"]
      712 GETTABLEKS                       R78 R2 K217 ["showDescriptionRequiredError"]
      714 SETTABLEKS                       R78 R77 K206 ["showRequiredError"]
      716 NEWCLOSURE                       R78 P3
      717 CAPTURE                          VAL R0
      718 CAPTURE                          UPVAL U0
      719 SETTABLEKS                       R78 R77 K207 ["ErrorCallback"]
      721 NAMECALL                         R78 R61 K151 ["getNextOrder"]
      723 CALL                             R78 1 1
      724 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
      726 CALL                             R75 2 1
      727 SETTABLEKS                       R75 R74 K103 ["Description"]
      729 GETUPVAL                         R76 20
      730 CALL                             R76 0 1
      731 JUMPIFNOT                        R76 ; [+41]
      732 JUMPIFNOT                        R44 ; [+40]
      733 GETTABLEKS                       R76 R2 K218 ["onThumbnailCameraPresetSelected"]
      735 JUMPIFNOT                        R76 ; [+37]
      736 GETUPVAL                         R76 21
      737 GETTABLEKS                       R76 R76 K219 ["canApply"]
      739 MOVE                             R77 R14
      740 GETTABLEKS                       R78 R2 K29 ["instances"]
      742 CALL                             R76 2 1
      743 JUMPIFNOT                        R76 ; [+29]
      744 GETUPVAL                         R75 15
      745 GETTABLEKS                       R75 R75 K96 ["createElement"]
      747 GETUPVAL                         R76 22
      748 DUPTABLE                         R77 K222 [{"instances", "selectedPreset", "onPresetSelected", "LayoutOrder"}]
      749 GETTABLEKS                       R78 R2 K29 ["instances"]
      751 SETTABLEKS                       R78 R77 K29 ["instances"]
      753 GETTABLEKS                       R78 R2 K223 ["thumbnailCameraPreset"]
      755 JUMPIF                           R78 ; [+4]
      756 GETUPVAL                         R78 21
      757 GETTABLEKS                       R78 R78 K224 ["getDefaultIndex"]
      759 CALL                             R78 0 1
      760 SETTABLEKS                       R78 R77 K220 ["selectedPreset"]
      762 GETTABLEKS                       R78 R2 K218 ["onThumbnailCameraPresetSelected"]
      764 SETTABLEKS                       R78 R77 K221 ["onPresetSelected"]
      766 NAMECALL                         R78 R61 K151 ["getNextOrder"]
      768 CALL                             R78 1 1
      769 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
      771 CALL                             R75 2 1
      772 JUMP                             ; [+1]
      773 LOADNIL                          R75
      774 SETTABLEKS                       R75 R74 K104 ["ThumbnailOrientation"]
      776 GETUPVAL                         R76 23
      777 CALL                             R76 0 1
      778 JUMPIFNOT                        R76 ; [+102]
      779 GETUPVAL                         R75 7
      780 GETTABLEKS                       R75 R75 K96 ["createElement"]
      782 GETUPVAL                         R76 24
      783 DUPTABLE                         R77 K243 [{"LayoutOrder", "assetTypeEnum", "instances", "displayAssetTypeSelection", "displayOwnership", "owner", "onOwnerSelected", "preselectedGroupId", "showColorPicker", "selectedColor", "setSelectedColor", "showColorPickerRequiredError", "dataSharingEnabled", "dataSharingToggled", "onDataConsentToggleClick", "onAvatarItemCategorySelected", "allowedBundleTypeSettings", "onAssetValidationResultChanged", "publishOnApprovalEnabled", "hasPublishingPreferences", "hasPublishingFeePreview", "publishingFeePreview", "publishOnApprovalToggled", "onPublishToMarketplaceToggleClick", "specialAttributes", "hasMetadataPermission"}]
      784 NAMECALL                         R78 R61 K151 ["getNextOrder"]
      786 CALL                             R78 1 1
      787 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
      789 SETTABLEKS                       R14 R77 K13 ["assetTypeEnum"]
      791 GETTABLEKS                       R78 R2 K29 ["instances"]
      793 SETTABLEKS                       R78 R77 K29 ["instances"]
      795 SETTABLEKS                       R44 R77 K58 ["displayAssetTypeSelection"]
      797 SETTABLEKS                       R39 R77 K53 ["displayOwnership"]
      799 SETTABLEKS                       R9 R77 K8 ["owner"]
      801 SETTABLEKS                       R27 R77 K41 ["onOwnerSelected"]
      803 GETTABLEKS                       R78 R2 K225 ["preselectedGroupId"]
      805 SETTABLEKS                       R78 R77 K225 ["preselectedGroupId"]
      807 GETTABLEKS                       R78 R2 K226 ["showColorPicker"]
      809 SETTABLEKS                       R78 R77 K226 ["showColorPicker"]
      811 GETTABLEKS                       R78 R2 K227 ["selectedColor"]
      813 SETTABLEKS                       R78 R77 K227 ["selectedColor"]
      815 GETTABLEKS                       R78 R2 K228 ["setSelectedColor"]
      817 SETTABLEKS                       R78 R77 K228 ["setSelectedColor"]
      819 GETTABLEKS                       R78 R2 K229 ["showColorPickerRequiredError"]
      821 SETTABLEKS                       R78 R77 K229 ["showColorPickerRequiredError"]
      823 GETTABLEKS                       R78 R2 K230 ["dataSharingEnabled"]
      825 SETTABLEKS                       R78 R77 K230 ["dataSharingEnabled"]
      827 GETTABLEKS                       R78 R2 K231 ["dataSharingToggled"]
      829 SETTABLEKS                       R78 R77 K231 ["dataSharingToggled"]
      831 GETTABLEKS                       R78 R2 K232 ["onDataConsentToggleClick"]
      833 SETTABLEKS                       R78 R77 K232 ["onDataConsentToggleClick"]
      835 GETTABLEKS                       R78 R2 K233 ["onAvatarItemCategorySelected"]
      837 SETTABLEKS                       R78 R77 K233 ["onAvatarItemCategorySelected"]
      839 GETTABLEKS                       R78 R2 K93 ["allowedBundleTypeSettings"]
      841 SETTABLEKS                       R78 R77 K93 ["allowedBundleTypeSettings"]
      843 GETTABLEKS                       R78 R2 K234 ["onAssetValidationResultChanged"]
      845 SETTABLEKS                       R78 R77 K234 ["onAssetValidationResultChanged"]
      847 GETTABLEKS                       R78 R2 K235 ["publishOnApprovalEnabled"]
      849 SETTABLEKS                       R78 R77 K235 ["publishOnApprovalEnabled"]
      851 GETTABLEKS                       R78 R2 K236 ["hasPublishingPreferences"]
      853 SETTABLEKS                       R78 R77 K236 ["hasPublishingPreferences"]
      855 GETTABLEKS                       R78 R2 K237 ["hasPublishingFeePreview"]
      857 SETTABLEKS                       R78 R77 K237 ["hasPublishingFeePreview"]
      859 GETTABLEKS                       R78 R2 K238 ["publishingFeePreview"]
      861 SETTABLEKS                       R78 R77 K238 ["publishingFeePreview"]
      863 GETTABLEKS                       R78 R2 K239 ["publishOnApprovalToggled"]
      865 SETTABLEKS                       R78 R77 K239 ["publishOnApprovalToggled"]
      867 GETTABLEKS                       R78 R2 K240 ["onPublishToMarketplaceToggleClick"]
      869 SETTABLEKS                       R78 R77 K240 ["onPublishToMarketplaceToggleClick"]
      871 GETTABLEKS                       R78 R2 K241 ["specialAttributes"]
      873 SETTABLEKS                       R78 R77 K241 ["specialAttributes"]
      875 GETTABLEKS                       R78 R2 K242 ["hasMetadataPermission"]
      877 SETTABLEKS                       R78 R77 K242 ["hasMetadataPermission"]
      879 CALL                             R75 2 1
      880 JUMP                             ; [+1]
      881 LOADNIL                          R75
      882 SETTABLEKS                       R75 R74 K105 ["AvatarItemSection"]
      884 GETUPVAL                         R76 23
      885 CALL                             R76 0 1
      886 JUMPIF                           R76 ; [+67]
      887 JUMPIFNOT                        R44 ; [+66]
      888 GETUPVAL                         R75 7
      889 GETTABLEKS                       R75 R75 K96 ["createElement"]
      891 GETUPVAL                         R76 25
      892 DUPTABLE                         R77 K251 [{"LayoutOrder", "dataSharingEnabled", "dataSharingToggled", "onDataConsentToggleClick", "onAvatarItemCategorySelected", "validationState", "validationFailureReasons", "setValidationState", "setValidationFailureReasons", "ugcBundleValidationResults", "setUGCBundleValidationResults", "setCurrentAssetType", "instances"}]
      893 NAMECALL                         R78 R61 K151 ["getNextOrder"]
      895 CALL                             R78 1 1
      896 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
      898 GETTABLEKS                       R78 R2 K230 ["dataSharingEnabled"]
      900 SETTABLEKS                       R78 R77 K230 ["dataSharingEnabled"]
      902 GETTABLEKS                       R78 R2 K231 ["dataSharingToggled"]
      904 SETTABLEKS                       R78 R77 K231 ["dataSharingToggled"]
      906 GETTABLEKS                       R78 R2 K232 ["onDataConsentToggleClick"]
      908 SETTABLEKS                       R78 R77 K232 ["onDataConsentToggleClick"]
      910 GETTABLEKS                       R78 R2 K233 ["onAvatarItemCategorySelected"]
      912 SETTABLEKS                       R78 R77 K233 ["onAvatarItemCategorySelected"]
      914 GETTABLEKS                       R78 R0 K252 ["state"]
      916 GETTABLEKS                       R78 R78 K244 ["validationState"]
      918 SETTABLEKS                       R78 R77 K244 ["validationState"]
      920 GETTABLEKS                       R78 R0 K252 ["state"]
      922 GETTABLEKS                       R78 R78 K245 ["validationFailureReasons"]
      924 SETTABLEKS                       R78 R77 K245 ["validationFailureReasons"]
      926 GETTABLEKS                       R78 R0 K246 ["setValidationState"]
      928 SETTABLEKS                       R78 R77 K246 ["setValidationState"]
      930 GETTABLEKS                       R78 R0 K247 ["setValidationFailureReasons"]
      932 SETTABLEKS                       R78 R77 K247 ["setValidationFailureReasons"]
      934 GETTABLEKS                       R78 R0 K252 ["state"]
      936 GETTABLEKS                       R78 R78 K248 ["ugcBundleValidationResults"]
      938 SETTABLEKS                       R78 R77 K248 ["ugcBundleValidationResults"]
      940 GETTABLEKS                       R78 R0 K249 ["setUGCBundleValidationResults"]
      942 SETTABLEKS                       R78 R77 K249 ["setUGCBundleValidationResults"]
      944 GETTABLEKS                       R78 R0 K250 ["setCurrentAssetType"]
      946 SETTABLEKS                       R78 R77 K250 ["setCurrentAssetType"]
      948 GETTABLEKS                       R78 R2 K29 ["instances"]
      950 SETTABLEKS                       R78 R77 K29 ["instances"]
      952 CALL                             R75 2 1
      953 JUMP                             ; [+1]
      954 LOADNIL                          R75
      955 SETTABLEKS                       R75 R74 K106 ["AssetTypeSelection"]
      957 GETUPVAL                         R76 23
      958 CALL                             R76 0 1
      959 JUMPIF                           R76 ; [+34]
      960 JUMPIFNOT                        R44 ; [+33]
      961 JUMPIFNOT                        R39 ; [+32]
      962 GETUPVAL                         R75 7
      963 GETTABLEKS                       R75 R75 K96 ["createElement"]
      965 GETUPVAL                         R76 26
      966 DUPTABLE                         R77 K255 [{["LayoutOrder"], ["onDropDownSelect"], ["owner"], ["preselectedGroupId"], ["Title"], ["TotalHeight"] = 70}]
      967 NAMECALL                         R78 R61 K151 ["getNextOrder"]
      969 CALL                             R78 1 1
      970 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
      972 SETTABLEKS                       R27 R77 K253 ["onDropDownSelect"]
      974 SETTABLEKS                       R9 R77 K8 ["owner"]
      976 GETUPVAL                         R79 27
      977 CALL                             R79 0 1
      978 JUMPIFNOT                        R79 ; [+3]
      979 GETTABLEKS                       R78 R2 K225 ["preselectedGroupId"]
      981 JUMP                             ; [+1]
      982 LOADNIL                          R78
      983 SETTABLEKS                       R78 R77 K225 ["preselectedGroupId"]
      985 LOADK                            R80 K88 ["General"]
      986 LOADK                            R81 K113 ["Ownership"]
      987 NAMECALL                         R78 R60 K75 ["getText"]
      989 CALL                             R78 3 1
      990 SETTABLEKS                       R78 R77 K102 ["Title"]
      992 CALL                             R75 2 1
      993 JUMP                             ; [+1]
      994 LOADNIL                          R75
      995 SETTABLEKS                       R75 R74 K107 ["Creator"]
      997 GETUPVAL                         R76 23
      998 CALL                             R76 0 1
      999 JUMPIF                           R76 ; [+95]
     1000 JUMPIFNOT                        R44 ; [+94]
     1001 JUMPIFNOT                        R39 ; [+93]
     1002 GETTABLEKS                       R76 R2 K226 ["showColorPicker"]
     1004 JUMPIFNOT                        R76 ; [+90]
     1005 GETUPVAL                         R75 7
     1006 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1008 GETUPVAL                         R76 16
     1009 GETTABLEKS                       R76 R76 K192 ["View"]
     1011 DUPTABLE                         R77 K257 [{["tag"] = "row align-x-left align-y-top", ["Size"], ["LayoutOrder"]}]
     1012 GETIMPORT                        R78 K153 [UDim2.new]
     1014 LOADN                            R79 1
     1015 LOADN                            R80 0
     1016 LOADN                            R81 0
     1017 LOADN                            R82 70
     1018 CALL                             R78 4 1
     1019 SETTABLEKS                       R78 R77 K2 ["Size"]
     1021 NAMECALL                         R78 R61 K151 ["getNextOrder"]
     1023 CALL                             R78 1 1
     1024 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1026 DUPTABLE                         R78 K259 [{"Title", "ColorPickerButton"}]
     1027 GETUPVAL                         R79 15
     1028 GETTABLEKS                       R79 R79 K96 ["createElement"]
     1030 GETUPVAL                         R80 16
     1031 GETTABLEKS                       R80 R80 K175 ["Text"]
     1033 DUPTABLE                         R81 K260 [{["tag"], ["Text"], ["Size"], ["LayoutOrder"] = 1}]
     1034 NEWTABLE                         R82 2 0
     1036 LOADB                            R83 1
     1037 SETTABLEKS                       R83 R82 K261 ["text-align-x-left text-align-y-top"]
     1039 LOADB                            R83 1
     1040 SETTABLEKS                       R83 R82 K262 ["text-title-small content-emphasis"]
     1042 SETTABLEKS                       R82 R81 K193 ["tag"]
     1044 LOADK                            R84 K88 ["General"]
     1045 LOADK                            R85 K263 ["ThumbnailSkinTone"]
     1046 NAMECALL                         R82 R60 K75 ["getText"]
     1048 CALL                             R82 3 1
     1049 SETTABLEKS                       R82 R81 K175 ["Text"]
     1051 GETIMPORT                        R82 K153 [UDim2.new]
     1053 LOADN                            R83 0
     1054 GETUPVAL                         R84 0
     1055 GETTABLEKS                       R84 R84 K264 ["TITLE_GUTTER_WIDTH"]
     1057 LOADN                            R85 1
     1058 LOADN                            R86 0
     1059 CALL                             R82 4 1
     1060 SETTABLEKS                       R82 R81 K2 ["Size"]
     1062 CALL                             R79 2 1
     1063 SETTABLEKS                       R79 R78 K102 ["Title"]
     1065 GETUPVAL                         R79 7
     1066 GETTABLEKS                       R79 R79 K96 ["createElement"]
     1068 GETUPVAL                         R80 28
     1069 DUPTABLE                         R81 K266 [{["selectedColor"], ["setSelectedColor"], ["Localization"], ["showRequiredError"], ["LayoutOrder"] = 2, ["textColor"]}]
     1070 GETTABLEKS                       R82 R2 K227 ["selectedColor"]
     1072 SETTABLEKS                       R82 R81 K227 ["selectedColor"]
     1074 GETTABLEKS                       R82 R2 K228 ["setSelectedColor"]
     1076 SETTABLEKS                       R82 R81 K228 ["setSelectedColor"]
     1078 SETTABLEKS                       R60 R81 K72 ["Localization"]
     1080 GETTABLEKS                       R82 R2 K229 ["showColorPickerRequiredError"]
     1082 SETTABLEKS                       R82 R81 K206 ["showRequiredError"]
     1084 GETTABLEKS                       R82 R1 K79 ["publishAsset"]
     1086 GETTABLEKS                       R82 R82 K267 ["titleTextColor"]
     1088 SETTABLEKS                       R82 R81 K265 ["textColor"]
     1090 CALL                             R79 2 1
     1091 SETTABLEKS                       R79 R78 K258 ["ColorPickerButton"]
     1093 CALL                             R75 3 1
     1094 JUMP                             ; [+1]
     1095 LOADNIL                          R75
     1096 SETTABLEKS                       R75 R74 K108 ["ColorPickerRow"]
     1098 GETUPVAL                         R76 23
     1099 CALL                             R76 0 1
     1100 JUMPIF                           R76 ; [+171]
     1101 JUMPIFNOT                        R67 ; [+170]
     1102 GETUPVAL                         R75 7
     1103 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1105 GETUPVAL                         R76 29
     1106 DUPTABLE                         R77 K268 [{"AutomaticSize", "LayoutOrder", "Title"}]
     1107 GETIMPORT                        R78 K184 [Enum.AutomaticSize.XY]
     1109 SETTABLEKS                       R78 R77 K172 ["AutomaticSize"]
     1111 NAMECALL                         R78 R61 K151 ["getNextOrder"]
     1113 CALL                             R78 1 1
     1114 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1116 SETTABLEKS                       R68 R77 K102 ["Title"]
     1118 DUPTABLE                         R78 K270 [{"ValidationPane"}]
     1119 GETUPVAL                         R79 7
     1120 GETTABLEKS                       R79 R79 K96 ["createElement"]
     1122 GETUPVAL                         R80 11
     1123 DUPTABLE                         R81 K272 [{["AutomaticSize"], ["Layout"], ["LayoutOrder"] = 1, ["Size"], ["Spacing"] = 18, ["Padding"]}]
     1124 GETIMPORT                        R82 K274 [Enum.AutomaticSize.Y]
     1126 SETTABLEKS                       R82 R81 K172 ["AutomaticSize"]
     1128 GETIMPORT                        R82 K132 [Enum.FillDirection.Vertical]
     1130 SETTABLEKS                       R82 R81 K145 ["Layout"]
     1132 GETIMPORT                        R82 K276 [UDim2.fromScale]
     1134 LOADN                            R83 1
     1135 LOADN                            R84 0
     1136 CALL                             R82 2 1
     1137 SETTABLEKS                       R82 R81 K2 ["Size"]
     1139 DUPTABLE                         R82 K278 [{["Bottom"] = 24}]
     1140 SETTABLEKS                       R82 R81 K97 ["Padding"]
     1142 DUPTABLE                         R82 K282 [{"UGCBundleValidation", "MissingOptionalAccessoriesMsg", "UnknownMeshPartsMsgChildren"}]
     1143 GETUPVAL                         R83 7
     1144 GETTABLEKS                       R83 R83 K96 ["createElement"]
     1146 GETUPVAL                         R84 30
     1147 DUPTABLE                         R85 K284 [{["LayoutOrder"] = 1, ["isUGCBodyBundleType"], ["isAnimationBundleType"], ["validationState"], ["setValidationState"], ["validationFailureReasons"], ["setValidationFailureReasons"], ["validationResults"], ["setUGCBundleValidationResults"], ["assetTypeEnum"], ["instances"], ["allowedBundleTypeSettings"], ["onAssetValidationResultChanged"]}]
     1148 GETUPVAL                         R86 1
     1149 GETTABLEKS                       R86 R86 K87 ["isUGCBodyBundleType"]
     1151 MOVE                             R87 R14
     1152 CALL                             R86 1 1
     1153 SETTABLEKS                       R86 R85 K87 ["isUGCBodyBundleType"]
     1155 GETUPVAL                         R86 1
     1156 GETTABLEKS                       R86 R86 K90 ["isAnimationBundleType"]
     1158 MOVE                             R87 R14
     1159 CALL                             R86 1 1
     1160 SETTABLEKS                       R86 R85 K90 ["isAnimationBundleType"]
     1162 GETTABLEKS                       R86 R0 K252 ["state"]
     1164 GETTABLEKS                       R86 R86 K244 ["validationState"]
     1166 SETTABLEKS                       R86 R85 K244 ["validationState"]
     1168 GETTABLEKS                       R86 R0 K246 ["setValidationState"]
     1170 SETTABLEKS                       R86 R85 K246 ["setValidationState"]
     1172 GETTABLEKS                       R86 R0 K252 ["state"]
     1174 GETTABLEKS                       R86 R86 K245 ["validationFailureReasons"]
     1176 SETTABLEKS                       R86 R85 K245 ["validationFailureReasons"]
     1178 GETTABLEKS                       R86 R0 K247 ["setValidationFailureReasons"]
     1180 SETTABLEKS                       R86 R85 K247 ["setValidationFailureReasons"]
     1182 GETTABLEKS                       R86 R0 K252 ["state"]
     1184 GETTABLEKS                       R86 R86 K248 ["ugcBundleValidationResults"]
     1186 SETTABLEKS                       R86 R85 K283 ["validationResults"]
     1188 GETTABLEKS                       R86 R0 K249 ["setUGCBundleValidationResults"]
     1190 SETTABLEKS                       R86 R85 K249 ["setUGCBundleValidationResults"]
     1192 GETTABLEKS                       R86 R0 K252 ["state"]
     1194 GETTABLEKS                       R86 R86 K285 ["currentAssetType"]
     1196 SETTABLEKS                       R86 R85 K13 ["assetTypeEnum"]
     1198 GETTABLEKS                       R86 R2 K29 ["instances"]
     1200 SETTABLEKS                       R86 R85 K29 ["instances"]
     1202 GETTABLEKS                       R86 R2 K93 ["allowedBundleTypeSettings"]
     1204 SETTABLEKS                       R86 R85 K93 ["allowedBundleTypeSettings"]
     1206 GETTABLEKS                       R86 R2 K234 ["onAssetValidationResultChanged"]
     1208 SETTABLEKS                       R86 R85 K234 ["onAssetValidationResultChanged"]
     1210 CALL                             R83 2 1
     1211 SETTABLEKS                       R83 R82 K279 ["UGCBundleValidation"]
     1213 JUMPIFNOT                        R69 ; [+23]
     1214 GETUPVAL                         R83 7
     1215 GETTABLEKS                       R83 R83 K96 ["createElement"]
     1217 GETUPVAL                         R84 11
     1218 DUPTABLE                         R85 K286 [{["AutomaticSize"], ["Layout"], ["LayoutOrder"] = 2, ["Size"]}]
     1219 GETIMPORT                        R86 K274 [Enum.AutomaticSize.Y]
     1221 SETTABLEKS                       R86 R85 K172 ["AutomaticSize"]
     1223 GETIMPORT                        R86 K132 [Enum.FillDirection.Vertical]
     1225 SETTABLEKS                       R86 R85 K145 ["Layout"]
     1227 GETIMPORT                        R86 K276 [UDim2.fromScale]
     1229 LOADN                            R87 1
     1230 LOADN                            R88 0
     1231 CALL                             R86 2 1
     1232 SETTABLEKS                       R86 R85 K2 ["Size"]
     1234 MOVE                             R86 R69
     1235 CALL                             R83 3 1
     1236 JUMP                             ; [+1]
     1237 LOADNIL                          R83
     1238 SETTABLEKS                       R83 R82 K280 ["MissingOptionalAccessoriesMsg"]
     1240 JUMPIFNOT                        R70 ; [+23]
     1241 GETUPVAL                         R83 7
     1242 GETTABLEKS                       R83 R83 K96 ["createElement"]
     1244 GETUPVAL                         R84 11
     1245 DUPTABLE                         R85 K288 [{["AutomaticSize"], ["Layout"], ["LayoutOrder"] = 3, ["Size"]}]
     1246 GETIMPORT                        R86 K274 [Enum.AutomaticSize.Y]
     1248 SETTABLEKS                       R86 R85 K172 ["AutomaticSize"]
     1250 GETIMPORT                        R86 K132 [Enum.FillDirection.Vertical]
     1252 SETTABLEKS                       R86 R85 K145 ["Layout"]
     1254 GETIMPORT                        R86 K276 [UDim2.fromScale]
     1256 LOADN                            R87 1
     1257 LOADN                            R88 0
     1258 CALL                             R86 2 1
     1259 SETTABLEKS                       R86 R85 K2 ["Size"]
     1261 MOVE                             R86 R70
     1262 CALL                             R83 3 1
     1263 JUMP                             ; [+1]
     1264 LOADNIL                          R83
     1265 SETTABLEKS                       R83 R82 K281 ["UnknownMeshPartsMsgChildren"]
     1267 CALL                             R79 3 1
     1268 SETTABLEKS                       R79 R78 K269 ["ValidationPane"]
     1270 CALL                             R75 3 1
     1271 JUMP                             ; [+1]
     1272 LOADNIL                          R75
     1273 SETTABLEKS                       R75 R74 K109 ["ContentTypeBodyValidation"]
     1275 GETUPVAL                         R76 23
     1276 CALL                             R76 0 1
     1277 JUMPIF                           R76 ; [+70]
     1278 GETUPVAL                         R76 31
     1279 CALL                             R76 0 1
     1280 JUMPIFNOT                        R76 ; [+67]
     1281 GETTABLEKS                       R76 R2 K235 ["publishOnApprovalEnabled"]
     1283 JUMPIFNOT                        R76 ; [+64]
     1284 GETUPVAL                         R76 1
     1285 GETTABLEKS                       R76 R76 K289 ["canAutoPublishAvatarAssetType"]
     1287 MOVE                             R77 R14
     1288 CALL                             R76 1 1
     1289 JUMPIFNOT                        R76 ; [+58]
     1290 GETUPVAL                         R75 7
     1291 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1293 GETUPVAL                         R76 32
     1294 DUPTABLE                         R77 K294 [{"LayoutOrder", "canOptIn", "publishingFee", "publishOnApprovalToggled", "onPublishOnApprovalToggleClick", "groupId"}]
     1295 NAMECALL                         R78 R61 K151 ["getNextOrder"]
     1297 CALL                             R78 1 1
     1298 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1300 LOADB                            R78 0
     1301 GETTABLEKS                       R79 R2 K236 ["hasPublishingPreferences"]
     1303 JUMPIFNOTEQKB                    R79 TRUE ; [+7]
     1305 GETTABLEKS                       R79 R2 K237 ["hasPublishingFeePreview"]
     1307 JUMPIFEQKB                       R79 TRUE ; [+2]
     1309 LOADB                            R78 0 +1
     1310 LOADB                            R78 1
     1311 SETTABLEKS                       R78 R77 K290 ["canOptIn"]
     1313 GETTABLEKS                       R79 R2 K237 ["hasPublishingFeePreview"]
     1315 JUMPIFNOT                        R79 ; [+3]
     1316 GETTABLEKS                       R78 R2 K238 ["publishingFeePreview"]
     1318 JUMP                             ; [+1]
     1319 LOADNIL                          R78
     1320 SETTABLEKS                       R78 R77 K291 ["publishingFee"]
     1322 GETTABLEKS                       R78 R2 K239 ["publishOnApprovalToggled"]
     1324 SETTABLEKS                       R78 R77 K239 ["publishOnApprovalToggled"]
     1326 GETTABLEKS                       R78 R2 K240 ["onPublishToMarketplaceToggleClick"]
     1328 SETTABLEKS                       R78 R77 K292 ["onPublishOnApprovalToggleClick"]
     1330 GETTABLEKS                       R79 R2 K225 ["preselectedGroupId"]
     1332 JUMPIFNOT                        R79 ; [+10]
     1333 GETTABLEKS                       R79 R2 K225 ["preselectedGroupId"]
     1335 GETUPVAL                         R80 33
     1336 GETTABLEKS                       R80 R80 K295 ["None"]
     1338 JUMPIFEQ                         R79 R80 ; [+4]
     1340 GETTABLEKS                       R78 R2 K225 ["preselectedGroupId"]
     1342 JUMP                             ; [+1]
     1343 LOADNIL                          R78
     1344 SETTABLEKS                       R78 R77 K293 ["groupId"]
     1346 CALL                             R75 2 1
     1347 JUMP                             ; [+1]
     1348 LOADNIL                          R75
     1349 SETTABLEKS                       R75 R74 K110 ["PublishToMarketplace"]
     1351 GETUPVAL                         R76 23
     1352 CALL                             R76 0 1
     1353 JUMPIF                           R76 ; [+35]
     1354 GETTABLEKS                       R76 R2 K230 ["dataSharingEnabled"]
     1356 JUMPIFNOT                        R76 ; [+32]
     1357 GETUPVAL                         R76 1
     1358 GETTABLEKS                       R76 R76 K86 ["isUGCBundleType"]
     1360 MOVE                             R77 R14
     1361 CALL                             R76 1 1
     1362 JUMPIF                           R76 ; [+6]
     1363 GETUPVAL                         R76 1
     1364 GETTABLEKS                       R76 R76 K296 ["isCatalogAsset"]
     1366 MOVE                             R77 R14
     1367 CALL                             R76 1 1
     1368 JUMPIFNOT                        R76 ; [+20]
     1369 GETUPVAL                         R75 7
     1370 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1372 GETUPVAL                         R76 34
     1373 DUPTABLE                         R77 K297 [{"LayoutOrder", "dataSharingToggled", "onDataConsentToggleClick"}]
     1374 NAMECALL                         R78 R61 K151 ["getNextOrder"]
     1376 CALL                             R78 1 1
     1377 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1379 GETTABLEKS                       R78 R2 K231 ["dataSharingToggled"]
     1381 SETTABLEKS                       R78 R77 K231 ["dataSharingToggled"]
     1383 GETTABLEKS                       R78 R2 K232 ["onDataConsentToggleClick"]
     1385 SETTABLEKS                       R78 R77 K232 ["onDataConsentToggleClick"]
     1387 CALL                             R75 2 1
     1388 JUMP                             ; [+1]
     1389 LOADNIL                          R75
     1390 SETTABLEKS                       R75 R74 K111 ["DataSharingConsent"]
     1392 GETUPVAL                         R76 23
     1393 CALL                             R76 0 1
     1394 JUMPIF                           R76 ; [+66]
     1395 GETTABLEKS                       R76 R2 K241 ["specialAttributes"]
     1397 JUMPIFNOT                        R76 ; [+63]
     1398 GETTABLEKS                       R77 R2 K241 ["specialAttributes"]
     1400 LENGTH                           R76 R77
     1401 LOADN                            R77 0
     1402 JUMPIFNOTLT                      R77 R76 ; [+58]
     1404 GETTABLEKS                       R76 R2 K242 ["hasMetadataPermission"]
     1406 JUMPIFNOT                        R76 ; [+54]
     1407 GETUPVAL                         R76 35
     1408 CALL                             R76 0 1
     1409 JUMPIFNOT                        R76 ; [+12]
     1410 GETUPVAL                         R76 1
     1411 GETTABLEKS                       R76 R76 K296 ["isCatalogAsset"]
     1413 MOVE                             R77 R14
     1414 CALL                             R76 1 1
     1415 JUMPIF                           R76 ; [+6]
     1416 GETUPVAL                         R76 1
     1417 GETTABLEKS                       R76 R76 K86 ["isUGCBundleType"]
     1419 MOVE                             R77 R14
     1420 CALL                             R76 1 1
     1421 JUMPIFNOT                        R76 ; [+39]
     1422 GETUPVAL                         R75 15
     1423 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1425 GETUPVAL                         R76 11
     1426 DUPTABLE                         R77 K298 [{"AutomaticSize", "LayoutOrder", "Size", "Padding"}]
     1427 GETIMPORT                        R78 K274 [Enum.AutomaticSize.Y]
     1429 SETTABLEKS                       R78 R77 K172 ["AutomaticSize"]
     1431 NAMECALL                         R78 R61 K151 ["getNextOrder"]
     1433 CALL                             R78 1 1
     1434 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1436 GETIMPORT                        R78 K276 [UDim2.fromScale]
     1438 LOADN                            R79 1
     1439 LOADN                            R80 0
     1440 CALL                             R78 2 1
     1441 SETTABLEKS                       R78 R77 K2 ["Size"]
     1443 DUPTABLE                         R78 K299 [{["Top"] = 24}]
     1444 SETTABLEKS                       R78 R77 K97 ["Padding"]
     1446 DUPTABLE                         R78 K301 [{"Content"}]
     1447 GETUPVAL                         R79 15
     1448 GETTABLEKS                       R79 R79 K96 ["createElement"]
     1450 GETUPVAL                         R80 36
     1451 DUPTABLE                         R81 K302 [{"specialAttributes"}]
     1452 GETTABLEKS                       R82 R2 K241 ["specialAttributes"]
     1454 SETTABLEKS                       R82 R81 K241 ["specialAttributes"]
     1456 CALL                             R79 2 1
     1457 SETTABLEKS                       R79 R78 K300 ["Content"]
     1459 CALL                             R75 3 1
     1460 JUMP                             ; [+1]
     1461 LOADNIL                          R75
     1462 SETTABLEKS                       R75 R74 K112 ["SpecialAttribute"]
     1464 JUMPIF                           R44 ; [+33]
     1465 JUMPIFNOT                        R39 ; [+32]
     1466 GETUPVAL                         R75 7
     1467 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1469 GETUPVAL                         R76 26
     1470 DUPTABLE                         R77 K303 [{["Title"], ["owner"], ["TotalHeight"] = 70, ["onDropDownSelect"], ["preselectedGroupId"], ["LayoutOrder"]}]
     1471 LOADK                            R80 K88 ["General"]
     1472 LOADK                            R81 K113 ["Ownership"]
     1473 NAMECALL                         R78 R60 K75 ["getText"]
     1475 CALL                             R78 3 1
     1476 SETTABLEKS                       R78 R77 K102 ["Title"]
     1478 SETTABLEKS                       R9 R77 K8 ["owner"]
     1480 SETTABLEKS                       R27 R77 K253 ["onDropDownSelect"]
     1482 GETUPVAL                         R79 27
     1483 CALL                             R79 0 1
     1484 JUMPIFNOT                        R79 ; [+3]
     1485 GETTABLEKS                       R78 R2 K225 ["preselectedGroupId"]
     1487 JUMP                             ; [+1]
     1488 LOADNIL                          R78
     1489 SETTABLEKS                       R78 R77 K225 ["preselectedGroupId"]
     1491 NAMECALL                         R78 R61 K151 ["getNextOrder"]
     1493 CALL                             R78 1 1
     1494 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1496 CALL                             R75 2 1
     1497 JUMP                             ; [+1]
     1498 LOADNIL                          R75
     1499 SETTABLEKS                       R75 R74 K113 ["Ownership"]
     1501 MOVE                             R75 R23
     1502 JUMPIFNOT                        R75 ; [+13]
     1503 GETUPVAL                         R75 15
     1504 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1506 GETUPVAL                         R76 16
     1507 GETTABLEKS                       R76 R76 K304 ["Divider"]
     1509 DUPTABLE                         R77 K305 [{"LayoutOrder"}]
     1510 NAMECALL                         R78 R61 K151 ["getNextOrder"]
     1512 CALL                             R78 1 1
     1513 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1515 CALL                             R75 2 1
     1516 SETTABLEKS                       R75 R74 K114 ["DividerBase"]
     1518 JUMPIFNOT                        R43 ; [+24]
     1519 GETUPVAL                         R75 7
     1520 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1522 GETUPVAL                         R76 37
     1523 DUPTABLE                         R77 K309 [{"AssetId", "AssetType", "AllowSelectPrivate", "LayoutOrder", "IsAssetPublic", "OnSelected"}]
     1524 GETTABLEKS                       R78 R2 K33 ["assetId"]
     1526 SETTABLEKS                       R78 R77 K196 ["AssetId"]
     1528 SETTABLEKS                       R14 R77 K18 ["AssetType"]
     1530 SETTABLEKS                       R6 R77 K306 ["AllowSelectPrivate"]
     1532 NAMECALL                         R78 R61 K151 ["getNextOrder"]
     1534 CALL                             R78 1 1
     1535 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1537 SETTABLEKS                       R15 R77 K307 ["IsAssetPublic"]
     1539 SETTABLEKS                       R29 R77 K308 ["OnSelected"]
     1541 CALL                             R75 2 1
     1542 JUMP                             ; [+1]
     1543 LOADNIL                          R75
     1544 SETTABLEKS                       R75 R74 K115 ["Sharing"]
     1546 JUMPIFNOT                        R43 ; [+14]
     1547 GETUPVAL                         R75 15
     1548 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1550 GETUPVAL                         R76 16
     1551 GETTABLEKS                       R76 R76 K304 ["Divider"]
     1553 DUPTABLE                         R77 K305 [{"LayoutOrder"}]
     1554 NAMECALL                         R78 R61 K151 ["getNextOrder"]
     1556 CALL                             R78 1 1
     1557 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1559 CALL                             R75 2 1
     1560 JUMP                             ; [+1]
     1561 LOADNIL                          R75
     1562 SETTABLEKS                       R75 R74 K116 ["SharingDivider"]
     1564 JUMPIFNOT                        R23 ; [+109]
     1565 GETTABLEKS                       R76 R2 K310 ["hideCreatorStoreConfiguration"]
     1567 JUMPIF                           R76 ; [+106]
     1568 GETUPVAL                         R75 7
     1569 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1571 GETUPVAL                         R76 11
     1572 DUPTABLE                         R77 K311 [{"AutomaticSize", "Layout", "LayoutOrder", "Padding"}]
     1573 GETIMPORT                        R78 K274 [Enum.AutomaticSize.Y]
     1575 SETTABLEKS                       R78 R77 K172 ["AutomaticSize"]
     1577 GETIMPORT                        R78 K132 [Enum.FillDirection.Vertical]
     1579 SETTABLEKS                       R78 R77 K145 ["Layout"]
     1581 NAMECALL                         R78 R61 K151 ["getNextOrder"]
     1583 CALL                             R78 1 1
     1584 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1586 DUPTABLE                         R78 K313 [{["Top"] = 20}]
     1587 SETTABLEKS                       R78 R77 K97 ["Padding"]
     1589 DUPTABLE                         R78 K316 [{"CreatorStoreConfigurationText", "CreatorStoreConfigurationLink"}]
     1590 GETUPVAL                         R79 7
     1591 GETTABLEKS                       R79 R79 K96 ["createElement"]
     1593 GETUPVAL                         R80 38
     1594 DUPTABLE                         R81 K318 [{"Text", "TextColor", "TextSize", "Size", "LayoutOrder"}]
     1595 GETTABLEKS                       R82 R2 K72 ["Localization"]
     1597 LOADK                            R84 K319 ["AssetUploadResult"]
     1598 LOADK                            R85 K320 ["CreatorStoreConfigurationMessage"]
     1599 NAMECALL                         R82 R82 K75 ["getText"]
     1601 CALL                             R82 3 1
     1602 SETTABLEKS                       R82 R81 K175 ["Text"]
     1604 GETTABLEKS                       R82 R1 K321 ["uploadResult"]
     1606 GETTABLEKS                       R82 R82 K322 ["text"]
     1608 SETTABLEKS                       R82 R81 K317 ["TextColor"]
     1610 GETUPVAL                         R82 12
     1611 GETTABLEKS                       R82 R82 K323 ["FONT_SIZE_LARGE"]
     1613 SETTABLEKS                       R82 R81 K181 ["TextSize"]
     1615 GETIMPORT                        R82 K153 [UDim2.new]
     1617 LOADN                            R83 1
     1618 LOADN                            R84 0
     1619 LOADN                            R85 0
     1620 LOADN                            R86 24
     1621 CALL                             R82 4 1
     1622 SETTABLEKS                       R82 R81 K2 ["Size"]
     1624 NAMECALL                         R82 R61 K151 ["getNextOrder"]
     1626 CALL                             R82 1 1
     1627 SETTABLEKS                       R82 R81 K3 ["LayoutOrder"]
     1629 CALL                             R79 2 1
     1630 SETTABLEKS                       R79 R78 K314 ["CreatorStoreConfigurationText"]
     1632 GETUPVAL                         R79 7
     1633 GETTABLEKS                       R79 R79 K96 ["createElement"]
     1635 GETUPVAL                         R80 39
     1636 DUPTABLE                         R81 K325 [{"Text", "TextColor", "TextSize", "Size", "LayoutOrder", "OnClick"}]
     1637 SETTABLEKS                       R24 R81 K175 ["Text"]
     1639 GETTABLEKS                       R82 R1 K321 ["uploadResult"]
     1641 GETTABLEKS                       R82 R82 K326 ["link"]
     1643 SETTABLEKS                       R82 R81 K317 ["TextColor"]
     1645 GETUPVAL                         R82 12
     1646 GETTABLEKS                       R82 R82 K323 ["FONT_SIZE_LARGE"]
     1648 SETTABLEKS                       R82 R81 K181 ["TextSize"]
     1650 GETIMPORT                        R82 K153 [UDim2.new]
     1652 LOADN                            R83 1
     1653 LOADN                            R84 0
     1654 LOADN                            R85 0
     1655 LOADN                            R86 24
     1656 CALL                             R82 4 1
     1657 SETTABLEKS                       R82 R81 K2 ["Size"]
     1659 NAMECALL                         R82 R61 K151 ["getNextOrder"]
     1661 CALL                             R82 1 1
     1662 SETTABLEKS                       R82 R81 K3 ["LayoutOrder"]
     1664 NEWCLOSURE                       R82 P4
     1665 CAPTURE                          UPVAL U40
     1666 CAPTURE                          VAL R24
     1667 SETTABLEKS                       R82 R81 K324 ["OnClick"]
     1669 CALL                             R79 2 1
     1670 SETTABLEKS                       R79 R78 K315 ["CreatorStoreConfigurationLink"]
     1672 CALL                             R75 3 1
     1673 JUMP                             ; [+1]
     1674 LOADNIL                          R75
     1675 SETTABLEKS                       R75 R74 K117 ["CreatorStoreConfigurationFrame"]
     1677 MOVE                             R75 R41
     1678 JUMPIFNOT                        R75 ; [+24]
     1679 GETUPVAL                         R75 7
     1680 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1682 GETUPVAL                         R76 41
     1683 DUPTABLE                         R77 K331 [{["Title"], ["TotalHeight"] = 80, ["CommentEnabled"], ["CommentOn"], ["ToggleCallback"], ["LayoutOrder"]}]
     1684 LOADK                            R80 K88 ["General"]
     1685 LOADK                            R81 K332 ["Comments"]
     1686 NAMECALL                         R78 R60 K75 ["getText"]
     1688 CALL                             R78 3 1
     1689 SETTABLEKS                       R78 R77 K102 ["Title"]
     1691 SETTABLEKS                       R11 R77 K328 ["CommentEnabled"]
     1693 SETTABLEKS                       R12 R77 K329 ["CommentOn"]
     1695 SETTABLEKS                       R31 R77 K330 ["ToggleCallback"]
     1697 NAMECALL                         R78 R61 K151 ["getNextOrder"]
     1699 CALL                             R78 1 1
     1700 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1702 CALL                             R75 2 1
     1703 SETTABLEKS                       R75 R74 K118 ["Comment"]
     1705 MOVE                             R75 R21
     1706 JUMPIFNOT                        R75 ; [+28]
     1707 GETUPVAL                         R75 7
     1708 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1710 GETUPVAL                         R76 42
     1711 DUPTABLE                         R77 K333 [{"Title", "TotalHeight", "DeleteLocal", "ToggleCallback", "LayoutOrder"}]
     1712 LOADK                            R80 K88 ["General"]
     1713 LOADK                            R81 K119 ["DeleteLocal"]
     1714 NAMECALL                         R78 R60 K75 ["getText"]
     1716 CALL                             R78 3 1
     1717 SETTABLEKS                       R78 R77 K102 ["Title"]
     1719 JUMPIFNOT                        R21 ; [+2]
     1720 LOADN                            R78 120
     1721 JUMP                             ; [+1]
     1722 LOADN                            R78 80
     1723 SETTABLEKS                       R78 R77 K201 ["TotalHeight"]
     1725 SETTABLEKS                       R13 R77 K119 ["DeleteLocal"]
     1727 SETTABLEKS                       R32 R77 K330 ["ToggleCallback"]
     1729 NAMECALL                         R78 R61 K151 ["getNextOrder"]
     1731 CALL                             R78 1 1
     1732 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1734 CALL                             R75 2 1
     1735 SETTABLEKS                       R75 R74 K119 ["DeleteLocal"]
     1737 MOVE                             R75 R22
     1738 JUMPIFNOT                        R75 ; [+57]
     1739 GETUPVAL                         R75 15
     1740 GETTABLEKS                       R75 R75 K96 ["createElement"]
     1742 GETUPVAL                         R76 16
     1743 GETTABLEKS                       R76 R76 K192 ["View"]
     1745 DUPTABLE                         R77 K335 [{["tag"] = "col auto-xy padding-top-xlarge", ["LayoutOrder"]}]
     1746 NAMECALL                         R78 R61 K151 ["getNextOrder"]
     1748 CALL                             R78 1 1
     1749 SETTABLEKS                       R78 R77 K3 ["LayoutOrder"]
     1751 DUPTABLE                         R78 K337 [{"Section"}]
     1752 GETUPVAL                         R79 15
     1753 GETTABLEKS                       R79 R79 K96 ["createElement"]
     1755 GETUPVAL                         R80 29
     1756 DUPTABLE                         R81 K339 [{["LayoutOrder"] = 1, ["Title"], ["AutomaticContentHeight"] = True, ["Size"]}]
     1757 LOADK                            R84 K88 ["General"]
     1758 LOADK                            R85 K340 ["AnimationSectionTitle"]
     1759 NAMECALL                         R82 R60 K75 ["getText"]
     1761 CALL                             R82 3 1
     1762 SETTABLEKS                       R82 R81 K102 ["Title"]
     1764 GETIMPORT                        R82 K153 [UDim2.new]
     1766 LOADN                            R83 1
     1767 LOADN                            R84 0
     1768 LOADN                            R85 0
     1769 LOADN                            R86 0
     1770 CALL                             R82 4 1
     1771 SETTABLEKS                       R82 R81 K2 ["Size"]
     1773 DUPTABLE                         R82 K342 [{"AnimationCheckboxCol"}]
     1774 GETUPVAL                         R83 15
     1775 GETTABLEKS                       R83 R83 K96 ["createElement"]
     1777 GETUPVAL                         R84 43
     1778 DUPTABLE                         R85 K345 [{["LayoutOrder"] = 1, ["Localization"], ["OnSelectionChanged"], ["OnSectionValidityChanged"]}]
     1779 SETTABLEKS                       R60 R85 K72 ["Localization"]
     1781 GETTABLEKS                       R86 R2 K346 ["onAnimationSelectionChanged"]
     1783 SETTABLEKS                       R86 R85 K343 ["OnSelectionChanged"]
     1785 GETTABLEKS                       R86 R2 K347 ["onanimationSectionValidityChanged"]
     1787 SETTABLEKS                       R86 R85 K344 ["OnSectionValidityChanged"]
     1789 CALL                             R83 2 1
     1790 SETTABLEKS                       R83 R82 K341 ["AnimationCheckboxCol"]
     1792 CALL                             R79 3 1
     1793 SETTABLEKS                       R79 R78 K336 ["Section"]
     1795 CALL                             R75 3 1
     1796 SETTABLEKS                       R75 R74 K120 ["AnimationPackProperties"]
     1798 CALL                             R71 3 -1
     1799 RETURN                           R71 -1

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
      120 GETTABLEKS                       R20 R19 K33 ["MultiImagePickerWrapper"]
      122 GETTABLEKS                       R21 R19 K34 ["TextLabel"]
      124 GETTABLEKS                       R22 R19 K35 ["TitledFrame"]
      126 GETTABLEKS                       R23 R19 K36 ["BulletList"]
      128 GETTABLEKS                       R24 R19 K37 ["LinkText"]
      130 GETTABLEKS                       R25 R19 K38 ["Pane"]
      132 GETIMPORT                        R26 K12 [require]
      134 GETTABLEKS                       R27 R2 K8 ["Src"]
      136 GETTABLEKS                       R27 R27 K39 ["Components"]
      138 GETTABLEKS                       R27 R27 K40 ["StyledScrollingFrame"]
      140 CALL                             R26 1 1
      141 GETIMPORT                        R27 K12 [require]
      143 GETTABLEKS                       R28 R4 K41 ["Dash"]
      145 CALL                             R27 1 1
      146 GETTABLEKS                       R28 R27 K42 ["map"]
      148 GETIMPORT                        R29 K12 [require]
      150 GETTABLEKS                       R30 R3 K43 ["createAssetMediaMetadata"]
      152 CALL                             R29 1 1
      153 GETIMPORT                        R30 K12 [require]
      155 GETTABLEKS                       R31 R3 K44 ["LayoutOrderIterator"]
      157 CALL                             R30 1 1
      158 GETIMPORT                        R31 K12 [require]
      160 GETTABLEKS                       R32 R3 K45 ["AssetConfigConstants"]
      162 CALL                             R31 1 1
      163 GETIMPORT                        R32 K12 [require]
      165 GETTABLEKS                       R33 R3 K46 ["AssetConfigUtil"]
      167 CALL                             R32 1 1
      168 GETIMPORT                        R33 K12 [require]
      170 GETTABLEKS                       R34 R3 K47 ["Constants"]
      172 CALL                             R33 1 1
      173 GETIMPORT                        R34 K12 [require]
      175 GETTABLEKS                       R35 R2 K8 ["Src"]
      177 GETTABLEKS                       R35 R35 K9 ["Util"]
      179 GETTABLEKS                       R35 R35 K48 ["Images"]
      181 CALL                             R34 1 1
      182 GETIMPORT                        R35 K12 [require]
      184 GETTABLEKS                       R36 R2 K8 ["Src"]
      186 GETTABLEKS                       R36 R36 K49 ["Localization"]
      188 GETTABLEKS                       R36 R36 K50 ["getLocalizedAssetTextMap"]
      190 CALL                             R35 1 1
      191 GETIMPORT                        R36 K12 [require]
      193 GETTABLEKS                       R37 R3 K51 ["ToolboxUtilities"]
      195 CALL                             R36 1 1
      196 GETIMPORT                        R37 K12 [require]
      198 GETTABLEKS                       R38 R3 K52 ["FiatTempConstants"]
      200 CALL                             R37 1 1
      201 GETIMPORT                        R38 K12 [require]
      203 GETTABLEKS                       R39 R3 K53 ["Urls"]
      205 CALL                             R38 1 1
      206 GETTABLEKS                       R39 R2 K8 ["Src"]
      208 GETTABLEKS                       R39 R39 K39 ["Components"]
      210 GETTABLEKS                       R39 R39 K54 ["AssetConfiguration"]
      212 GETIMPORT                        R40 K12 [require]
      214 GETTABLEKS                       R41 R2 K8 ["Src"]
      216 GETTABLEKS                       R41 R41 K55 ["Actions"]
      218 GETTABLEKS                       R41 R41 K56 ["SetUploadAssetValidationStatus"]
      220 CALL                             R40 1 1
      221 GETIMPORT                        R41 K12 [require]
      223 GETTABLEKS                       R42 R39 K57 ["ConfigTextField"]
      225 CALL                             R41 1 1
      226 GETIMPORT                        R42 K12 [require]
      228 GETTABLEKS                       R43 R39 K58 ["ConfigAccess"]
      230 CALL                             R42 1 1
      231 GETIMPORT                        R43 K12 [require]
      233 GETTABLEKS                       R44 R39 K59 ["ConfigDeleteLocal"]
      235 CALL                             R43 1 1
      236 GETIMPORT                        R44 K12 [require]
      238 GETTABLEKS                       R45 R39 K60 ["ConfigCopy"]
      240 CALL                             R44 1 1
      241 GETIMPORT                        R45 K12 [require]
      243 GETTABLEKS                       R46 R39 K61 ["ConfigAssetType"]
      245 CALL                             R45 1 1
      246 GETIMPORT                        R46 K12 [require]
      248 GETTABLEKS                       R47 R39 K62 ["PublishToMarketplaceToggle"]
      250 CALL                             R46 1 1
      251 GETIMPORT                        R47 K12 [require]
      253 GETTABLEKS                       R48 R39 K63 ["ConfigComment"]
      255 CALL                             R47 1 1
      256 GETIMPORT                        R48 K12 [require]
      258 GETTABLEKS                       R49 R39 K64 ["ConfigSharing"]
      260 CALL                             R48 1 1
      261 GETIMPORT                        R49 K12 [require]
      263 GETTABLEKS                       R50 R39 K65 ["ConfigSectionWrapper"]
      265 CALL                             R49 1 1
      266 GETIMPORT                        R50 K12 [require]
      268 GETTABLEKS                       R51 R39 K66 ["Header"]
      270 CALL                             R50 1 1
      271 GETIMPORT                        R51 K12 [require]
      273 GETTABLEKS                       R52 R39 K67 ["AnimationCheckboxCol"]
      275 CALL                             R51 1 1
      276 GETIMPORT                        R52 K12 [require]
      278 GETTABLEKS                       R53 R39 K68 ["FiatPriceComponent"]
      280 CALL                             R52 1 1
      281 GETIMPORT                        R53 K12 [require]
      283 GETTABLEKS                       R54 R39 K69 ["DataConsentToggle"]
      285 CALL                             R53 1 1
      286 GETIMPORT                        R54 K12 [require]
      288 GETTABLEKS                       R55 R39 K70 ["SpecialAttributeSection"]
      290 CALL                             R54 1 1
      291 GETIMPORT                        R55 K12 [require]
      293 GETTABLEKS                       R56 R39 K71 ["UGCBundleValidation"]
      295 CALL                             R55 1 1
      296 GETIMPORT                        R56 K12 [require]
      298 GETTABLEKS                       R57 R39 K72 ["ThumbnailOrientationSelector"]
      300 CALL                             R56 1 1
      301 GETIMPORT                        R57 K12 [require]
      303 GETTABLEKS                       R58 R2 K8 ["Src"]
      305 GETTABLEKS                       R58 R58 K9 ["Util"]
      307 GETTABLEKS                       R58 R58 K73 ["ColorPicker"]
      309 CALL                             R57 1 1
      310 GETIMPORT                        R58 K12 [require]
      312 GETTABLEKS                       R59 R39 K74 ["AvatarItemSection"]
      314 CALL                             R58 1 1
      315 GETIMPORT                        R59 K12 [require]
      317 GETTABLEKS                       R60 R3 K75 ["ThumbnailCameraPresets"]
      319 CALL                             R59 1 1
      320 GETIMPORT                        R60 K12 [require]
      322 GETTABLEKS                       R61 R2 K8 ["Src"]
      324 GETTABLEKS                       R61 R61 K76 ["Flags"]
      326 GETTABLEKS                       R61 R61 K77 ["getFFlagToolboxPublishOnApproval"]
      328 CALL                             R60 1 1
      329 GETIMPORT                        R61 K12 [require]
      331 GETTABLEKS                       R62 R2 K8 ["Src"]
      333 GETTABLEKS                       R62 R62 K76 ["Flags"]
      335 GETTABLEKS                       R62 R62 K78 ["getFFlagToolboxThumbnailCameraPresets"]
      337 CALL                             R61 1 1
      338 GETIMPORT                        R62 K12 [require]
      340 GETTABLEKS                       R63 R2 K8 ["Src"]
      342 GETTABLEKS                       R63 R63 K76 ["Flags"]
      344 GETTABLEKS                       R63 R63 K79 ["getFFlagToolboxAssetConfigGroupOwnership"]
      346 CALL                             R62 1 1
      347 GETIMPORT                        R63 K12 [require]
      349 GETTABLEKS                       R64 R2 K8 ["Src"]
      351 GETTABLEKS                       R64 R64 K76 ["Flags"]
      353 GETTABLEKS                       R64 R64 K80 ["getFFlagToolboxHideSpecialAttributeForNonAvatarItems"]
      355 CALL                             R63 1 1
      356 GETIMPORT                        R64 K12 [require]
      358 GETTABLEKS                       R65 R2 K8 ["Src"]
      360 GETTABLEKS                       R65 R65 K76 ["Flags"]
      362 GETTABLEKS                       R65 R65 K81 ["getFFlagToolboxAvatarItemSection"]
      364 CALL                             R64 1 1
      365 GETIMPORT                        R65 K12 [require]
      367 GETTABLEKS                       R66 R2 K8 ["Src"]
      369 GETTABLEKS                       R66 R66 K76 ["Flags"]
      371 GETTABLEKS                       R66 R66 K82 ["getFStringToolboxAssetAppealPage"]
      373 CALL                             R65 1 1
      374 GETIMPORT                        R66 K12 [require]
      376 GETTABLEKS                       R67 R2 K8 ["Src"]
      378 GETTABLEKS                       R67 R67 K76 ["Flags"]
      380 GETTABLEKS                       R67 R67 K83 ["getFFlagToolboxEnableExtendedVersioning"]
      382 CALL                             R66 1 1
      383 GETIMPORT                        R67 K12 [require]
      385 GETTABLEKS                       R68 R2 K8 ["Src"]
      387 GETTABLEKS                       R68 R68 K9 ["Util"]
      389 GETTABLEKS                       R68 R68 K84 ["canImportNewAssetVersion"]
      391 CALL                             R67 1 1
      392 GETIMPORT                        R68 K12 [require]
      394 GETTABLEKS                       R69 R2 K8 ["Src"]
      396 GETTABLEKS                       R69 R69 K85 ["Types"]
      398 GETTABLEKS                       R69 R69 K86 ["MarketplaceFiatServiceTypes"]
      400 CALL                             R68 1 1
      401 GETIMPORT                        R69 K12 [require]
      403 GETTABLEKS                       R70 R2 K8 ["Src"]
      405 GETTABLEKS                       R70 R70 K55 ["Actions"]
      407 GETTABLEKS                       R70 R70 K87 ["SetFieldError"]
      409 CALL                             R69 1 1
      410 GETIMPORT                        R70 K12 [require]
      412 GETTABLEKS                       R71 R2 K8 ["Src"]
      414 GETTABLEKS                       R71 R71 K9 ["Util"]
      416 GETTABLEKS                       R71 R71 K88 ["PageInfoHelper"]
      418 CALL                             R70 1 1
      419 GETTABLEKS                       R71 R15 K89 ["PureComponent"]
      421 LOADK                            R73 K90 ["PublishAsset"]
      422 NAMECALL                         R71 R71 K91 ["extend"]
      424 CALL                             R71 2 1
      425 DUPCLOSURE                       R72 K92 [PROTO_2]
      426 CAPTURE                          VAL R9
      427 CAPTURE                          VAL R17
      428 CAPTURE                          VAL R1
      429 CAPTURE                          VAL R65
      430 CAPTURE                          VAL R67
      431 CAPTURE                          VAL R8
      432 CAPTURE                          VAL R7
      433 CAPTURE                          VAL R14
      434 DUPCLOSURE                       R73 K93 [PROTO_12]
      435 CAPTURE                          VAL R31
      436 CAPTURE                          VAL R15
      437 CAPTURE                          VAL R0
      438 CAPTURE                          VAL R36
      439 CAPTURE                          VAL R12
      440 SETTABLEKS                       R73 R71 K94 ["init"]
      442 DUPCLOSURE                       R73 K95 [PROTO_13]
      443 SETTABLEKS                       R73 R71 K96 ["bumpCanvas"]
      445 DUPCLOSURE                       R73 K97 [PROTO_14]
      446 CAPTURE                          VAL R32
      447 CAPTURE                          VAL R30
      448 CAPTURE                          VAL R14
      449 CAPTURE                          VAL R9
      450 CAPTURE                          VAL R35
      451 SETTABLEKS                       R73 R71 K98 ["getMissingOptionalPartsMessage"]
      453 DUPCLOSURE                       R73 K99 [PROTO_15]
      454 CAPTURE                          VAL R32
      455 CAPTURE                          VAL R30
      456 CAPTURE                          VAL R14
      457 CAPTURE                          VAL R9
      458 SETTABLEKS                       R73 R71 K100 ["getUnknownMeshPartMessage"]
      460 DUPCLOSURE                       R73 K101 [PROTO_21]
      461 CAPTURE                          VAL R31
      462 CAPTURE                          VAL R32
      463 CAPTURE                          VAL R38
      464 CAPTURE                          VAL R36
      465 CAPTURE                          VAL R13
      466 CAPTURE                          VAL R10
      467 CAPTURE                          VAL R30
      468 CAPTURE                          VAL R15
      469 CAPTURE                          VAL R28
      470 CAPTURE                          VAL R29
      471 CAPTURE                          VAL R26
      472 CAPTURE                          VAL R25
      473 CAPTURE                          VAL R33
      474 CAPTURE                          VAL R34
      475 CAPTURE                          VAL R66
      476 CAPTURE                          VAL R14
      477 CAPTURE                          VAL R9
      478 CAPTURE                          VAL R72
      479 CAPTURE                          VAL R50
      480 CAPTURE                          VAL R41
      481 CAPTURE                          VAL R61
      482 CAPTURE                          VAL R59
      483 CAPTURE                          VAL R56
      484 CAPTURE                          VAL R64
      485 CAPTURE                          VAL R58
      486 CAPTURE                          VAL R45
      487 CAPTURE                          VAL R42
      488 CAPTURE                          VAL R62
      489 CAPTURE                          VAL R57
      490 CAPTURE                          VAL R49
      491 CAPTURE                          VAL R55
      492 CAPTURE                          VAL R60
      493 CAPTURE                          VAL R46
      494 CAPTURE                          VAL R5
      495 CAPTURE                          VAL R53
      496 CAPTURE                          VAL R63
      497 CAPTURE                          VAL R54
      498 CAPTURE                          VAL R48
      499 CAPTURE                          VAL R21
      500 CAPTURE                          VAL R24
      501 CAPTURE                          VAL R0
      502 CAPTURE                          VAL R47
      503 CAPTURE                          VAL R43
      504 CAPTURE                          VAL R51
      505 SETTABLEKS                       R73 R71 K102 ["render"]
      507 DUPCLOSURE                       R73 K103 [PROTO_22]
      508 CAPTURE                          VAL R12
      509 CAPTURE                          VAL R66
      510 CAPTURE                          VAL R31
      511 DUPCLOSURE                       R74 K104 [PROTO_25]
      512 CAPTURE                          VAL R69
      513 CAPTURE                          VAL R31
      514 CAPTURE                          VAL R40
      515 MOVE                             R75 R18
      516 DUPTABLE                         R76 K106 [{"Localization", "Stylizer"}]
      517 GETTABLEKS                       R77 R17 K49 ["Localization"]
      519 SETTABLEKS                       R77 R76 K49 ["Localization"]
      521 GETTABLEKS                       R77 R17 K105 ["Stylizer"]
      523 SETTABLEKS                       R77 R76 K105 ["Stylizer"]
      525 CALL                             R75 1 1
      526 MOVE                             R76 R71
      527 CALL                             R75 1 1
      528 MOVE                             R71 R75
      529 GETTABLEKS                       R75 R16 K107 ["connect"]
      531 MOVE                             R76 R73
      532 MOVE                             R77 R74
      533 CALL                             R75 2 1
      534 MOVE                             R76 R71
      535 CALL                             R75 1 -1
      536 RETURN                           R75 -1
