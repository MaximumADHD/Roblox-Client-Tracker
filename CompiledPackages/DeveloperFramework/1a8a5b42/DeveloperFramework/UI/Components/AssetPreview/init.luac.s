PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["OnClickCreator"]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["props"]
        8 GETTABLEKS                       R1 R1 K2 ["AssetData"]
       10 GETTABLEKS                       R1 R1 K3 ["Creator"]
       12 GETTABLEKS                       R1 R1 K4 ["Name"]
       14 CALL                             R0 1 -1
       15 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"absoluteContentSize"}]
        2 SETTABLEKS                       R0 R3 K0 ["absoluteContentSize"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 PREPVARARGS                      0
        1 GETUPVAL                         R0 0
        2 GETTABLEKS                       R0 R0 K0 ["props"]
        4 GETTABLEKS                       R0 R0 K1 ["ActionEnabled"]
        6 JUMPIFEQKB                       R0 FALSE ; [+9]
        8 GETUPVAL                         R0 0
        9 GETTABLEKS                       R0 R0 K0 ["props"]
       11 GETTABLEKS                       R0 R0 K2 ["OnClickAction"]
       13 GETVARARGS                       R1 -1
       14 CALL                             R0 -1 -1
       15 RETURN                           R0 -1
       16 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Analytics"]
        5 LOADK                            R2 K2 ["AssetPreviewPlaySound"]
        6 DUPTABLE                         R3 K4 [{"assetId"}]
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R4 R4 K0 ["props"]
       10 GETTABLEKS                       R4 R4 K5 ["AssetData"]
       12 GETTABLEKS                       R4 R4 K6 ["Asset"]
       14 GETTABLEKS                       R4 R4 K7 ["Id"]
       16 SETTABLEKS                       R4 R3 K3 ["assetId"]
       18 NAMECALL                         R0 R0 K8 ["report"]
       20 CALL                             R0 3 0
       21 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Analytics"]
        5 LOADK                            R2 K2 ["AssetPreviewPauseSound"]
        6 DUPTABLE                         R3 K4 [{"assetId"}]
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R4 R4 K0 ["props"]
       10 GETTABLEKS                       R4 R4 K5 ["AssetData"]
       12 GETTABLEKS                       R4 R4 K6 ["Asset"]
       14 GETTABLEKS                       R4 R4 K7 ["Id"]
       16 SETTABLEKS                       R4 R3 K3 ["assetId"]
       18 NAMECALL                         R0 R0 K8 ["report"]
       20 CALL                             R0 3 0
       21 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Analytics"]
        5 LOADK                            R2 K2 ["AssetPreviewPlayVideo"]
        6 DUPTABLE                         R3 K4 [{"assetId"}]
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R4 R4 K0 ["props"]
       10 GETTABLEKS                       R4 R4 K5 ["AssetData"]
       12 GETTABLEKS                       R4 R4 K6 ["Asset"]
       14 GETTABLEKS                       R4 R4 K7 ["Id"]
       16 SETTABLEKS                       R4 R3 K3 ["assetId"]
       18 NAMECALL                         R0 R0 K8 ["report"]
       20 CALL                             R0 3 0
       21 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Analytics"]
        5 LOADK                            R2 K2 ["AssetPreviewPauseVideo"]
        6 DUPTABLE                         R3 K4 [{"assetId"}]
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R4 R4 K0 ["props"]
       10 GETTABLEKS                       R4 R4 K5 ["AssetData"]
       12 GETTABLEKS                       R4 R4 K6 ["Asset"]
       14 GETTABLEKS                       R4 R4 K7 ["Id"]
       16 SETTABLEKS                       R4 R3 K3 ["assetId"]
       18 NAMECALL                         R0 R0 K8 ["report"]
       20 CALL                             R0 3 0
       21 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["AssetData"]
        5 GETTABLEKS                       R1 R1 K2 ["Asset"]
        7 GETTABLEKS                       R1 R1 K3 ["Id"]
        9 GETTABLEKS                       R2 R0 K4 ["OnVoteUp"]
       11 MOVE                             R3 R1
       12 GETTABLEKS                       R4 R0 K5 ["Voting"]
       14 CALL                             R2 2 0
       15 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["AssetData"]
        5 GETTABLEKS                       R1 R1 K2 ["Asset"]
        7 GETTABLEKS                       R1 R1 K3 ["Id"]
        9 GETTABLEKS                       R2 R0 K4 ["OnVoteDown"]
       11 MOVE                             R3 R1
       12 GETTABLEKS                       R4 R0 K5 ["Voting"]
       14 CALL                             R2 2 0
       15 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["scrollingRef"]
        3 GETTABLEKS                       R0 R0 K1 ["current"]
        5 JUMPIFNOT                        R0 ; [+12]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["scrollingRef"]
        9 GETTABLEKS                       R0 R0 K1 ["current"]
       11 GETIMPORT                        R1 K4 [Vector2.new]
       13 LOADN                            R2 0
       14 LOADN                            R3 0
       15 CALL                             R1 2 1
       16 SETTABLEKS                       R1 R0 K5 ["CanvasPosition"]
       18 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createRef"]
        3 CALL                             R1 0 1
        4 SETTABLEKS                       R1 R0 K1 ["containerRef"]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["createRef"]
        9 CALL                             R1 0 1
       10 SETTABLEKS                       R1 R0 K2 ["scrollingRef"]
       12 DUPTABLE                         R1 K6 [{["scrollingEnabled"] = True, ["absoluteContentSize"]}]
       13 GETIMPORT                        R2 K9 [Vector2.new]
       15 LOADN                            R3 0
       16 LOADN                            R4 0
       17 CALL                             R2 2 1
       18 SETTABLEKS                       R2 R1 K5 ["absoluteContentSize"]
       20 SETTABLEKS                       R1 R0 K10 ["state"]
       22 NEWCLOSURE                       R1 P0
       23 CAPTURE                          VAL R0
       24 SETTABLEKS                       R1 R0 K11 ["onClickCreatorLink"]
       26 NEWCLOSURE                       R1 P1
       27 CAPTURE                          VAL R0
       28 SETTABLEKS                       R1 R0 K12 ["onContentResize"]
       30 NEWCLOSURE                       R1 P2
       31 CAPTURE                          VAL R0
       32 SETTABLEKS                       R1 R0 K13 ["onMouseEnterAssetRender"]
       34 NEWCLOSURE                       R1 P3
       35 CAPTURE                          VAL R0
       36 SETTABLEKS                       R1 R0 K14 ["onMouseLeaveAssetRender"]
       38 NEWCLOSURE                       R1 P4
       39 CAPTURE                          VAL R0
       40 SETTABLEKS                       R1 R0 K15 ["onClickActionButton"]
       42 NEWCLOSURE                       R1 P5
       43 CAPTURE                          VAL R0
       44 SETTABLEKS                       R1 R0 K16 ["onPlaySound"]
       46 NEWCLOSURE                       R1 P6
       47 CAPTURE                          VAL R0
       48 SETTABLEKS                       R1 R0 K17 ["onPauseSound"]
       50 NEWCLOSURE                       R1 P7
       51 CAPTURE                          VAL R0
       52 SETTABLEKS                       R1 R0 K18 ["onPlayVideo"]
       54 NEWCLOSURE                       R1 P8
       55 CAPTURE                          VAL R0
       56 SETTABLEKS                       R1 R0 K19 ["onPauseVideo"]
       58 NEWCLOSURE                       R1 P9
       59 CAPTURE                          VAL R0
       60 SETTABLEKS                       R1 R0 K20 ["onVoteUp"]
       62 NEWCLOSURE                       R1 P10
       63 CAPTURE                          VAL R0
       64 SETTABLEKS                       R1 R0 K21 ["onVoteDown"]
       66 NEWCLOSURE                       R1 P11
       67 CAPTURE                          VAL R0
       68 SETTABLEKS                       R1 R0 K22 ["resetCanvasPosition"]
       70 RETURN                           R0 0

PROTO_13:
        0 GETIMPORT                        R0 K2 [DateTime.fromUnixTimestampMillis]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 1
        4 LOADK                            R2 K3 ["L LTS"]
        5 GETUPVAL                         R3 1
        6 NAMECALL                         R0 R0 K4 ["FormatLocalTime"]
        8 CALL                             R0 3 -1
        9 RETURN                           R0 -1

PROTO_14:
        0 FASTCALL1                        TYPEOF R2 ; [+3]
        1 MOVE                             R6 R2
        2 GETIMPORT                        R5 K1 [typeof]
        4 CALL                             R5 1 1
        5 JUMPIFEQKS                       R5 K2 ["string"] ; [+2]
        7 LOADB                            R4 0 +1
        8 LOADB                            R4 1
        9 FASTCALL2K                       ASSERT R4 K3 ; [+4]
       11 LOADK                            R5 K3 ["Key must be a string"]
       12 GETIMPORT                        R3 K5 [assert]
       14 CALL                             R3 2 0
       15 GETTABLEKS                       R3 R0 K6 ["props"]
       17 GETTABLEKS                       R3 R3 K7 ["Localization"]
       19 NAMECALL                         R4 R3 K8 ["getLocale"]
       21 CALL                             R4 1 1
       22 MOVE                             R7 R2
       23 LOADK                            R8 K9 ["Raw"]
       24 CONCAT                           R6 R7 R8
       25 GETTABLE                         R5 R1 R6
       26 GETTABLE                         R6 R1 R2
       27 FASTCALL1                        TYPEOF R5 ; [+3]
       28 MOVE                             R8 R5
       29 GETIMPORT                        R7 K1 [typeof]
       31 CALL                             R7 1 1
       32 JUMPIFNOTEQKS                    R7 K2 ["string"] ; [+26]
       34 GETIMPORT                        R7 K11 [string.match]
       36 MOVE                             R8 R5
       37 LOADK                            R9 K12 ["^/Date%((%d+)%)/$"]
       38 CALL                             R7 2 1
       39 JUMPIFEQKNIL                     R7 ; [+19]
       41 FASTCALL1                        TONUMBER R7 ; [+3]
       42 MOVE                             R9 R7
       43 GETIMPORT                        R8 K14 [tonumber]
       45 CALL                             R8 1 1
       46 NEWCLOSURE                       R10 P0
       47 CAPTURE                          VAL R8
       48 CAPTURE                          VAL R4
       49 FASTPCALL                        pcall 1 ; [+2]
       50 GETIMPORT                        R9 K16 [pcall]
       52 CALL                             R9 1 2
       53 JUMPIFNOT                        R9 ; [+1]
       54 RETURN                           R10 1
       55 GETIMPORT                        R11 K18 [warn]
       57 MOVE                             R12 R10
       58 CALL                             R11 1 0
       59 JUMPIFNOTEQKNIL                  R6 ; [+3]
       61 LOADK                            R7 K19 [""]
       62 RETURN                           R7 1
       63 GETUPVAL                         R7 0
       64 MOVE                             R8 R6
       65 LOADK                            R9 K20 ["L LTS"]
       66 MOVE                             R10 R4
       67 CALL                             R7 3 -1
       68 RETURN                           R7 -1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_isMounted"]
        3 JUMPIF                           R0 ; [+5]
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K1 ["Destroy"]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0
        9 GETUPVAL                         R0 1
       10 GETTABLEKS                       R0 R0 K2 ["Resolution"]
       12 GETTABLEKS                       R0 R0 K3 ["X"]
       14 GETUPVAL                         R1 1
       15 GETTABLEKS                       R1 R1 K2 ["Resolution"]
       17 GETTABLEKS                       R1 R1 K4 ["Y"]
       19 JUMPIFNOTEQKN                    R0 K5 [0] ; [+3]
       21 JUMPIFEQKN                       R1 K5 [0] ; [+34]
       23 GETUPVAL                         R2 0
       24 GETTABLEKS                       R2 R2 K6 ["props"]
       26 GETTABLEKS                       R2 R2 K7 ["Localization"]
       28 GETUPVAL                         R3 0
       29 DUPTABLE                         R5 K9 [{"assetInfoRows"}]
       30 NEWTABLE                         R6 0 1
       32 DUPTABLE                         R7 K12 [{"Label", "Content"}]
       33 GETUPVAL                         R10 2
       34 LOADK                            R11 K13 ["AssetPreview"]
       35 LOADK                            R12 K2 ["Resolution"]
       36 NAMECALL                         R8 R2 K14 ["getProjectText"]
       38 CALL                             R8 4 1
       39 SETTABLEKS                       R8 R7 K10 ["Label"]
       41 GETIMPORT                        R8 K17 [string.format]
       43 LOADK                            R9 K18 ["%dx%d"]
       44 MOVE                             R10 R0
       45 MOVE                             R11 R1
       46 CALL                             R8 3 1
       47 SETTABLEKS                       R8 R7 K11 ["Content"]
       49 SETLIST                          R6 R7 1 [1]
       51 SETTABLEKS                       R6 R5 K8 ["assetInfoRows"]
       53 NAMECALL                         R3 R3 K19 ["setState"]
       55 CALL                             R3 2 0
       56 GETUPVAL                         R2 1
       57 NAMECALL                         R2 R2 K1 ["Destroy"]
       59 CALL                             R2 1 0
       60 RETURN                           R0 0

PROTO_16:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["VideoFrame"]
        3 CALL                             R0 1 1
        4 LOADB                            R1 0
        5 SETTABLEKS                       R1 R0 K4 ["Visible"]
        7 GETUPVAL                         R1 0
        8 CALL                             R1 0 1
        9 JUMPIFNOT                        R1 ; [+4]
       10 LOADB                            R3 1
       11 NAMECALL                         R1 R0 K5 ["SetStudioPreview"]
       13 CALL                             R1 2 0
       14 GETUPVAL                         R1 1
       15 GETTABLEKS                       R1 R1 K6 ["containerRef"]
       17 NAMECALL                         R1 R1 K7 ["getValue"]
       19 CALL                             R1 1 1
       20 SETTABLEKS                       R1 R0 K8 ["Parent"]
       22 GETTABLEKS                       R1 R0 K9 ["Loaded"]
       24 NEWCLOSURE                       R3 P0
       25 CAPTURE                          UPVAL U1
       26 CAPTURE                          VAL R0
       27 CAPTURE                          UPVAL U2
       28 NAMECALL                         R1 R1 K10 ["Connect"]
       30 CALL                             R1 2 0
       31 GETUPVAL                         R1 3
       32 CALL                             R1 0 1
       33 JUMPIF                           R1 ; [+16]
       34 GETUPVAL                         R1 0
       35 CALL                             R1 0 1
       36 JUMPIFNOT                        R1 ; [+4]
       37 LOADB                            R3 1
       38 NAMECALL                         R1 R0 K5 ["SetStudioPreview"]
       40 CALL                             R1 2 0
       41 GETIMPORT                        R1 K13 [string.format]
       43 LOADK                            R2 K14 ["rbxassetid://%d"]
       44 GETUPVAL                         R3 4
       45 GETTABLEKS                       R3 R3 K15 ["Id"]
       47 CALL                             R1 2 1
       48 SETTABLEKS                       R1 R0 K16 ["Video"]
       50 RETURN                           R0 0

PROTO_17:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["AssetData"]
        4 GETTABLEKS                       R1 R1 K2 ["Asset"]
        6 GETTABLEKS                       R2 R1 K3 ["TypeId"]
        8 GETIMPORT                        R3 K7 [Enum.AssetType.Video]
       10 GETTABLEKS                       R3 R3 K8 ["Value"]
       12 JUMPIFNOTEQ                      R2 R3 ; [+10]
       14 GETIMPORT                        R2 K10 [spawn]
       16 NEWCLOSURE                       R3 P0
       17 CAPTURE                          UPVAL U0
       18 CAPTURE                          VAL R0
       19 CAPTURE                          UPVAL U1
       20 CAPTURE                          UPVAL U2
       21 CAPTURE                          VAL R1
       22 CALL                             R2 1 0
       23 RETURN                           R0 0

PROTO_18:
        0 LOADB                            R1 1
        1 SETTABLEKS                       R1 R0 K0 ["_isMounted"]
        3 NAMECALL                         R1 R0 K1 ["updateAssetInfoRows"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_19:
        0 LOADB                            R1 0
        1 SETTABLEKS                       R1 R0 K0 ["_isMounted"]
        3 RETURN                           R0 0

PROTO_20:
        0 GETTABLEKS                       R2 R1 K0 ["AssetData"]
        2 GETTABLEKS                       R2 R2 K1 ["Asset"]
        4 GETTABLEKS                       R2 R2 K2 ["Id"]
        6 GETTABLEKS                       R3 R0 K3 ["props"]
        8 GETTABLEKS                       R3 R3 K0 ["AssetData"]
       10 GETTABLEKS                       R3 R3 K1 ["Asset"]
       12 GETTABLEKS                       R3 R3 K2 ["Id"]
       14 JUMPIFEQ                         R2 R3 ; [+13]
       16 DUPTABLE                         R4 K5 [{"assetInfoRows"}]
       17 GETUPVAL                         R5 0
       18 GETTABLEKS                       R5 R5 K6 ["None"]
       20 SETTABLEKS                       R5 R4 K4 ["assetInfoRows"]
       22 NAMECALL                         R2 R0 K7 ["setState"]
       24 CALL                             R2 2 0
       25 NAMECALL                         R2 R0 K8 ["updateAssetInfoRows"]
       27 CALL                             R2 1 0
       28 RETURN                           R0 0

PROTO_21:
        0 GETTABLEKS                       R2 R0 K0 ["Label"]
        2 LOADNIL                          R3
        3 GETUPVAL                         R4 0
        4 MOVE                             R6 R2
        5 GETUPVAL                         R7 1
        6 GETTABLEKS                       R7 R7 K1 ["Text"]
        8 GETTABLEKS                       R7 R7 K2 ["TextSize"]
       10 GETUPVAL                         R8 1
       11 GETTABLEKS                       R8 R8 K1 ["Text"]
       13 GETTABLEKS                       R8 R8 K3 ["Font"]
       15 GETIMPORT                        R9 K6 [Vector2.new]
       17 LOADK                            R10 K7 [Infinity]
       18 LOADK                            R11 K7 [Infinity]
       19 CALL                             R9 2 -1
       20 NAMECALL                         R4 R4 K8 ["GetTextSize"]
       22 CALL                             R4 -1 1
       23 GETTABLEKS                       R5 R0 K9 ["LinkAction"]
       25 JUMPIFNOT                        R5 ; [+34]
       26 GETUPVAL                         R5 2
       27 GETTABLEKS                       R5 R5 K10 ["createElement"]
       29 GETUPVAL                         R6 3
       30 DUPTABLE                         R7 K15 [{"AnchorPoint", "Position", "TextTruncate", "Text", "OnClick"}]
       31 GETIMPORT                        R8 K6 [Vector2.new]
       33 LOADN                            R9 1
       34 LOADN                            R10 0
       35 CALL                             R8 2 1
       36 SETTABLEKS                       R8 R7 K11 ["AnchorPoint"]
       38 GETIMPORT                        R8 K18 [UDim2.fromScale]
       40 LOADN                            R9 1
       41 LOADN                            R10 0
       42 CALL                             R8 2 1
       43 SETTABLEKS                       R8 R7 K12 ["Position"]
       45 GETIMPORT                        R8 K21 [Enum.TextTruncate.AtEnd]
       47 SETTABLEKS                       R8 R7 K13 ["TextTruncate"]
       49 GETTABLEKS                       R8 R0 K22 ["Content"]
       51 SETTABLEKS                       R8 R7 K1 ["Text"]
       53 GETTABLEKS                       R8 R0 K9 ["LinkAction"]
       55 SETTABLEKS                       R8 R7 K14 ["OnClick"]
       57 CALL                             R5 2 1
       58 MOVE                             R3 R5
       59 JUMP                             ; [+27]
       60 GETUPVAL                         R5 2
       61 GETTABLEKS                       R5 R5 K10 ["createElement"]
       63 GETUPVAL                         R6 4
       64 DUPTABLE                         R7 K25 [{"Size", "Style", "Text", "TextTruncate"}]
       65 GETIMPORT                        R8 K18 [UDim2.fromScale]
       67 LOADN                            R9 1
       68 LOADN                            R10 1
       69 CALL                             R8 2 1
       70 SETTABLEKS                       R8 R7 K23 ["Size"]
       72 GETUPVAL                         R8 1
       73 GETTABLEKS                       R8 R8 K26 ["RightText"]
       75 SETTABLEKS                       R8 R7 K24 ["Style"]
       77 GETTABLEKS                       R8 R0 K22 ["Content"]
       79 SETTABLEKS                       R8 R7 K1 ["Text"]
       81 GETIMPORT                        R8 K21 [Enum.TextTruncate.AtEnd]
       83 SETTABLEKS                       R8 R7 K13 ["TextTruncate"]
       85 CALL                             R5 2 1
       86 MOVE                             R3 R5
       87 GETUPVAL                         R5 2
       88 GETTABLEKS                       R5 R5 K27 ["createFragment"]
       90 NEWTABLE                         R6 2 0
       92 LOADK                            R8 K28 ["InfoRow_"]
       93 FASTCALL1                        TOSTRING R1 ; [+3]
       94 MOVE                             R10 R1
       95 GETIMPORT                        R9 K30 [tostring]
       97 CALL                             R9 1 1
       98 CONCAT                           R7 R8 R9
       99 GETUPVAL                         R8 2
      100 GETTABLEKS                       R8 R8 K10 ["createElement"]
      102 GETUPVAL                         R9 5
      103 DUPTABLE                         R10 K32 [{"LayoutOrder", "Size"}]
      104 GETUPVAL                         R11 6
      105 NAMECALL                         R11 R11 K33 ["getNextOrder"]
      107 CALL                             R11 1 1
      108 SETTABLEKS                       R11 R10 K31 ["LayoutOrder"]
      110 GETIMPORT                        R11 K34 [UDim2.new]
      112 LOADN                            R12 1
      113 LOADN                            R13 0
      114 LOADN                            R14 0
      115 GETTABLEKS                       R15 R4 K35 ["Y"]
      117 CALL                             R11 4 1
      118 SETTABLEKS                       R11 R10 K23 ["Size"]
      120 DUPTABLE                         R11 K37 [{"Label", "ContentWrapper"}]
      121 GETUPVAL                         R12 2
      122 GETTABLEKS                       R12 R12 K10 ["createElement"]
      124 GETUPVAL                         R13 4
      125 DUPTABLE                         R14 K38 [{"Size", "Style", "Text"}]
      126 GETIMPORT                        R15 K34 [UDim2.new]
      128 LOADN                            R16 0
      129 GETTABLEKS                       R17 R4 K39 ["X"]
      131 LOADN                            R18 1
      132 LOADN                            R19 0
      133 CALL                             R15 4 1
      134 SETTABLEKS                       R15 R14 K23 ["Size"]
      136 GETUPVAL                         R15 1
      137 GETTABLEKS                       R15 R15 K40 ["LeftText"]
      139 SETTABLEKS                       R15 R14 K24 ["Style"]
      141 SETTABLEKS                       R2 R14 K1 ["Text"]
      143 CALL                             R12 2 1
      144 SETTABLEKS                       R12 R11 K0 ["Label"]
      146 GETUPVAL                         R12 2
      147 GETTABLEKS                       R12 R12 K10 ["createElement"]
      149 GETUPVAL                         R13 5
      150 DUPTABLE                         R14 K41 [{"Position", "Size"}]
      151 GETIMPORT                        R15 K43 [UDim2.fromOffset]
      153 GETTABLEKS                       R16 R4 K39 ["X"]
      155 LOADN                            R17 0
      156 CALL                             R15 2 1
      157 SETTABLEKS                       R15 R14 K12 ["Position"]
      159 GETIMPORT                        R15 K34 [UDim2.new]
      161 LOADN                            R16 1
      162 GETTABLEKS                       R18 R4 K39 ["X"]
      164 MINUS                            R17 R18
      165 LOADN                            R18 1
      166 LOADN                            R19 0
      167 CALL                             R15 4 1
      168 SETTABLEKS                       R15 R14 K23 ["Size"]
      170 DUPTABLE                         R15 K44 [{"Content"}]
      171 SETTABLEKS                       R3 R15 K22 ["Content"]
      173 CALL                             R12 3 1
      174 SETTABLEKS                       R12 R11 K36 ["ContentWrapper"]
      176 CALL                             R8 3 1
      177 SETTABLE                         R8 R6 R7
      178 LOADK                            R8 K45 ["InfoRow_Separator_"]
      179 FASTCALL1                        TOSTRING R1 ; [+3]
      180 MOVE                             R10 R1
      181 GETIMPORT                        R9 K30 [tostring]
      183 CALL                             R9 1 1
      184 CONCAT                           R7 R8 R9
      185 GETUPVAL                         R10 7
      186 LENGTH                           R9 R10
      187 JUMPIFNOTLT                      R1 R9 ; [+14]
      189 GETUPVAL                         R8 2
      190 GETTABLEKS                       R8 R8 K10 ["createElement"]
      192 GETUPVAL                         R9 8
      193 DUPTABLE                         R10 K46 [{"LayoutOrder"}]
      194 GETUPVAL                         R11 6
      195 NAMECALL                         R11 R11 K33 ["getNextOrder"]
      197 CALL                             R11 1 1
      198 SETTABLEKS                       R11 R10 K31 ["LayoutOrder"]
      200 CALL                             R8 2 1
      201 JUMPIF                           R8 ; [+1]
      202 LOADNIL                          R8
      203 SETTABLE                         R8 R6 R7
      204 CALL                             R5 1 -1
      205 RETURN                           R5 -1

PROTO_22:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["List"]
        3 GETTABLEKS                       R3 R3 K1 ["map"]
        5 MOVE                             R4 R1
        6 NEWCLOSURE                       R5 P0
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          VAL R2
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 CAPTURE                          UPVAL U5
       13 CAPTURE                          VAL R0
       14 CAPTURE                          VAL R1
       15 CAPTURE                          UPVAL U6
       16 CALL                             R3 2 -1
       17 RETURN                           R3 -1

PROTO_23:
        0 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["composeUrlToUserProfile"]
        4 GETUPVAL                         R3 2
        5 GETTABLEKS                       R3 R3 K1 ["Creator"]
        7 GETTABLEKS                       R3 R3 K2 ["Id"]
        9 GETUPVAL                         R4 2
       10 GETTABLEKS                       R4 R4 K1 ["Creator"]
       12 GETTABLEKS                       R4 R4 K3 ["Type"]
       14 CALL                             R2 2 -1
       15 NAMECALL                         R0 R0 K4 ["OpenBrowserWindow"]
       17 CALL                             R0 -1 0
       18 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["composeUrlToUniverse"]
        4 GETUPVAL                         R3 2
        5 GETTABLEKS                       R3 R3 K1 ["CreatingUniverseRootPlaceId"]
        7 CALL                             R2 1 -1
        8 NAMECALL                         R0 R0 K2 ["OpenBrowserWindow"]
       10 CALL                             R0 -1 0
       11 RETURN                           R0 0

PROTO_26:
        0 LOADK                            R4 K0 ["InfoRowWrapper_"]
        1 FASTCALL1                        TOSTRING R2 ; [+3]
        2 MOVE                             R6 R2
        3 GETIMPORT                        R5 K2 [tostring]
        5 CALL                             R5 1 1
        6 CONCAT                           R3 R4 R5
        7 SETTABLE                         R1 R0 R3
        8 RETURN                           R0 1

PROTO_27:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R0 K0 ["props"]
        6 GETTABLEKS                       R3 R3 K2 ["Stylizer"]
        8 GETTABLEKS                       R4 R1 K3 ["AnchorPoint"]
       10 GETTABLEKS                       R5 R1 K4 ["Position"]
       12 GETTABLEKS                       R6 R1 K5 ["ZIndex"]
       14 GETTABLEKS                       R7 R1 K6 ["Size"]
       16 JUMPIF                           R7 ; [+5]
       17 GETIMPORT                        R7 K9 [UDim2.fromScale]
       19 LOADN                            R8 1
       20 LOADN                            R9 1
       21 CALL                             R7 2 1
       22 GETTABLEKS                       R8 R2 K10 ["absoluteContentSize"]
       24 LOADNIL                          R9
       25 GETTABLEKS                       R10 R1 K11 ["ActionSubText"]
       27 JUMPIFNOT                        R10 ; [+38]
       28 GETUPVAL                         R10 0
       29 GETTABLEKS                       R11 R1 K11 ["ActionSubText"]
       31 GETTABLEKS                       R12 R3 K12 ["ButtonArea"]
       33 GETTABLEKS                       R12 R12 K11 ["ActionSubText"]
       35 GETTABLEKS                       R12 R12 K13 ["TextSize"]
       37 LOADNIL                          R13
       38 GETTABLEKS                       R15 R1 K14 ["AbsoluteSize"]
       40 GETIMPORT                        R16 K17 [Vector2.new]
       42 GETTABLEKS                       R18 R3 K19 ["ScrollingFrame"]
       44 GETTABLEKS                       R18 R18 K20 ["ElementPadding"]
       46 MULK                             R17 R18 K18 [2]
       47 LOADN                            R18 0
       48 CALL                             R16 2 1
       49 SUB                              R14 R15 R16
       50 CALL                             R10 4 1
       51 MOVE                             R9 R10
       52 GETIMPORT                        R10 K17 [Vector2.new]
       54 GETTABLEKS                       R11 R9 K21 ["X"]
       56 GETTABLEKS                       R13 R9 K22 ["Y"]
       58 GETTABLEKS                       R14 R3 K19 ["ScrollingFrame"]
       60 GETTABLEKS                       R14 R14 K20 ["ElementPadding"]
       62 ADD                              R12 R13 R14
       63 CALL                             R10 2 1
       64 MOVE                             R9 R10
       65 JUMP                             ; [+6]
       66 GETIMPORT                        R10 K17 [Vector2.new]
       68 LOADN                            R11 0
       69 LOADN                            R12 0
       70 CALL                             R10 2 1
       71 MOVE                             R9 R10
       72 GETTABLEKS                       R10 R7 K22 ["Y"]
       74 GETTABLEKS                       R10 R10 K23 ["Offset"]
       76 LOADN                            R11 0
       77 JUMPIFNOTLT                      R11 R10 ; [+37]
       79 GETTABLEKS                       R10 R8 K22 ["Y"]
       81 LOADN                            R11 0
       82 JUMPIFNOTLT                      R11 R10 ; [+32]
       84 GETTABLEKS                       R12 R8 K22 ["Y"]
       86 GETTABLEKS                       R13 R3 K12 ["ButtonArea"]
       88 GETTABLEKS                       R13 R13 K6 ["Size"]
       90 GETTABLEKS                       R13 R13 K22 ["Y"]
       92 GETTABLEKS                       R13 R13 K23 ["Offset"]
       94 ADD                              R11 R12 R13
       95 GETTABLEKS                       R12 R9 K22 ["Y"]
       97 ADD                              R10 R11 R12
       98 GETTABLEKS                       R11 R7 K22 ["Y"]
      100 GETTABLEKS                       R11 R11 K23 ["Offset"]
      102 JUMPIFNOTLT                      R10 R11 ; [+12]
      104 GETIMPORT                        R11 K24 [UDim2.new]
      106 GETTABLEKS                       R12 R7 K21 ["X"]
      108 GETIMPORT                        R13 K26 [UDim.new]
      110 LOADN                            R14 0
      111 MOVE                             R15 R10
      112 CALL                             R13 2 -1
      113 CALL                             R11 -1 1
      114 MOVE                             R7 R11
      115 GETTABLEKS                       R10 R1 K27 ["AssetData"]
      117 GETTABLEKS                       R11 R10 K28 ["Asset"]
      119 GETTABLEKS                       R11 R11 K29 ["AssetGenres"]
      121 GETTABLEKS                       R13 R10 K28 ["Asset"]
      123 GETTABLEKS                       R13 R13 K31 ["Description"]
      125 ORK                              R12 R13 K30 [""]
      126 GETTABLEKS                       R13 R1 K32 ["Localization"]
      128 GETTABLEKS                       R14 R3 K19 ["ScrollingFrame"]
      130 GETTABLEKS                       R14 R14 K33 ["InfoRow"]
      132 GETTABLEKS                       R15 R0 K34 ["onClickCreatorLink"]
      134 GETTABLEKS                       R16 R1 K35 ["HideCreatorSearch"]
      136 JUMPIFNOT                        R16 ; [+1]
      137 LOADNIL                          R15
      138 GETUPVAL                         R16 1
      139 GETTABLEKS                       R16 R16 K36 ["List"]
      141 GETTABLEKS                       R16 R16 K37 ["join"]
      143 NEWTABLE                         R17 0 2
      145 DUPTABLE                         R18 K41 [{"Label", "Content", "LinkAction"}]
      146 GETUPVAL                         R21 2
      147 LOADK                            R22 K42 ["AssetPreview"]
      148 LOADK                            R23 K43 ["Creator"]
      149 NAMECALL                         R19 R13 K44 ["getProjectText"]
      151 CALL                             R19 4 1
      152 SETTABLEKS                       R19 R18 K38 ["Label"]
      154 GETTABLEKS                       R19 R10 K43 ["Creator"]
      156 GETTABLEKS                       R19 R19 K45 ["Name"]
      158 SETTABLEKS                       R19 R18 K39 ["Content"]
      160 SETTABLEKS                       R15 R18 K40 ["LinkAction"]
      162 DUPTABLE                         R19 K46 [{"Label", "Content"}]
      163 GETUPVAL                         R22 2
      164 LOADK                            R23 K42 ["AssetPreview"]
      165 LOADK                            R24 K47 ["Genre"]
      166 NAMECALL                         R20 R13 K44 ["getProjectText"]
      168 CALL                             R20 4 1
      169 SETTABLEKS                       R20 R19 K38 ["Label"]
      171 LENGTH                           R21 R11
      172 JUMPIFNOTEQKN                    R21 K48 [0] ; [+8]
      174 GETUPVAL                         R22 2
      175 LOADK                            R23 K42 ["AssetPreview"]
      176 LOADK                            R24 K49 ["AllGenre"]
      177 NAMECALL                         R20 R13 K44 ["getProjectText"]
      179 CALL                             R20 4 1
      180 JUMPIF                           R20 ; [+5]
      181 GETTABLEN                        R21 R11 1
      182 FASTCALL1                        TOSTRING R21 ; [+2]
      183 GETIMPORT                        R20 K51 [tostring]
      185 CALL                             R20 1 1
      186 SETTABLEKS                       R20 R19 K39 ["Content"]
      188 SETLIST                          R17 R18 2 [1]
      190 GETTABLEKS                       R18 R2 K52 ["assetInfoRows"]
      192 JUMPIF                           R18 ; [+2]
      193 NEWTABLE                         R18 0 0
      195 NEWTABLE                         R19 0 2
      197 DUPTABLE                         R20 K46 [{"Label", "Content"}]
      198 GETUPVAL                         R23 2
      199 LOADK                            R24 K42 ["AssetPreview"]
      200 LOADK                            R25 K53 ["Created"]
      201 NAMECALL                         R21 R13 K44 ["getProjectText"]
      203 CALL                             R21 4 1
      204 SETTABLEKS                       R21 R20 K38 ["Label"]
      206 GETTABLEKS                       R23 R10 K28 ["Asset"]
      208 LOADK                            R24 K53 ["Created"]
      209 NAMECALL                         R21 R0 K54 ["formatLocalDateTimeForAsset"]
      211 CALL                             R21 3 1
      212 SETTABLEKS                       R21 R20 K39 ["Content"]
      214 DUPTABLE                         R21 K46 [{"Label", "Content"}]
      215 GETUPVAL                         R24 2
      216 LOADK                            R25 K42 ["AssetPreview"]
      217 LOADK                            R26 K55 ["LastUpdated"]
      218 NAMECALL                         R22 R13 K44 ["getProjectText"]
      220 CALL                             R22 4 1
      221 SETTABLEKS                       R22 R21 K38 ["Label"]
      223 GETTABLEKS                       R24 R10 K28 ["Asset"]
      225 LOADK                            R25 K56 ["Updated"]
      226 NAMECALL                         R22 R0 K54 ["formatLocalDateTimeForAsset"]
      228 CALL                             R22 3 1
      229 SETTABLEKS                       R22 R21 K39 ["Content"]
      231 SETLIST                          R19 R20 2 [1]
      233 CALL                             R16 3 1
      234 GETUPVAL                         R17 3
      235 GETTABLEKS                       R17 R17 K16 ["new"]
      237 CALL                             R17 0 1
      238 GETTABLEKS                       R18 R3 K19 ["ScrollingFrame"]
      240 GETTABLEKS                       R18 R18 K57 ["Padding"]
      242 GETTABLEKS                       R21 R7 K21 ["X"]
      244 GETTABLEKS                       R21 R21 K23 ["Offset"]
      246 GETTABLEKS                       R22 R18 K58 ["PaddingLeft"]
      248 GETTABLEKS                       R22 R22 K23 ["Offset"]
      250 SUB                              R20 R21 R22
      251 GETTABLEKS                       R21 R18 K59 ["PaddingRight"]
      253 GETTABLEKS                       R21 R21 K23 ["Offset"]
      255 SUB                              R19 R20 R21
      256 GETTABLEKS                       R20 R1 K60 ["CanFlagAsset"]
      258 JUMPIFNOT                        R20 ; [+11]
      259 GETTABLEKS                       R21 R3 K19 ["ScrollingFrame"]
      261 GETTABLEKS                       R21 R21 K61 ["FlagAsset"]
      263 GETTABLEKS                       R21 R21 K6 ["Size"]
      265 GETTABLEKS                       R21 R21 K21 ["X"]
      267 GETTABLEKS                       R21 R21 K23 ["Offset"]
      269 JUMP                             ; [+1]
      270 LOADN                            R21 0
      271 GETTABLEKS                       R22 R3 K19 ["ScrollingFrame"]
      273 GETTABLEKS                       R22 R22 K62 ["AssetHeader"]
      275 GETTABLEKS                       R22 R22 K63 ["Spacing"]
      277 GETTABLEKS                       R23 R1 K64 ["CreatingUniverseName"]
      279 JUMPIFNOT                        R23 ; [+2]
      280 GETTABLEKS                       R23 R1 K65 ["CreatingUniverseRootPlaceId"]
      282 JUMPIFNOT                        R23 ; [+10]
      283 GETTABLEKS                       R24 R1 K32 ["Localization"]
      285 GETUPVAL                         R26 2
      286 LOADK                            R27 K42 ["AssetPreview"]
      287 LOADK                            R28 K66 ["ByUsernameWithContentAttribution"]
      288 DUPTABLE                         R29 K71 [{["username"] = "{username}", ["universeName"] = "{universeName}"}]
      289 NAMECALL                         R24 R24 K44 ["getProjectText"]
      291 CALL                             R24 5 1
      292 JUMP                             ; [+9]
      293 GETTABLEKS                       R24 R1 K32 ["Localization"]
      295 GETUPVAL                         R26 2
      296 LOADK                            R27 K42 ["AssetPreview"]
      297 LOADK                            R28 K72 ["ByUsernameWithoutContentAttribution"]
      298 DUPTABLE                         R29 K73 [{["username"] = "{username}"}]
      299 NAMECALL                         R24 R24 K44 ["getProjectText"]
      301 CALL                             R24 5 1
      302 GETUPVAL                         R25 4
      303 GETTABLEKS                       R25 R25 K74 ["createElement"]
      305 GETUPVAL                         R26 5
      306 GETUPVAL                         R27 6
      307 NEWTABLE                         R28 8 0
      309 LOADB                            R29 1
      310 SETTABLEKS                       R29 R28 K75 ["Active"]
      312 SETTABLEKS                       R4 R28 K3 ["AnchorPoint"]
      314 DUPCLOSURE                       R29 K76 [PROTO_23]
      315 SETTABLEKS                       R29 R28 K77 ["OnClick"]
      317 SETTABLEKS                       R5 R28 K4 ["Position"]
      319 SETTABLEKS                       R7 R28 K6 ["Size"]
      321 LOADK                            R29 K78 ["Box"]
      322 SETTABLEKS                       R29 R28 K79 ["Style"]
      324 SETTABLEKS                       R6 R28 K5 ["ZIndex"]
      326 GETUPVAL                         R29 4
      327 GETTABLEKS                       R29 R29 K80 ["Ref"]
      329 GETTABLEKS                       R30 R0 K81 ["containerRef"]
      331 SETTABLE                         R30 R28 R29
      332 GETTABLEKS                       R29 R1 K82 ["WrapperProps"]
      334 CALL                             R27 2 1
      335 DUPTABLE                         R28 K87 [{"CloseButton", "PurchaseFlow", "SuccessDialog", "Contents"}]
      336 GETUPVAL                         R29 4
      337 GETTABLEKS                       R29 R29 K74 ["createElement"]
      339 GETUPVAL                         R30 7
      340 DUPTABLE                         R31 K88 [{"Style"}]
      341 GETTABLEKS                       R32 R3 K83 ["CloseButton"]
      343 SETTABLEKS                       R32 R31 K79 ["Style"]
      345 CALL                             R29 2 1
      346 SETTABLEKS                       R29 R28 K83 ["CloseButton"]
      348 GETTABLEKS                       R29 R1 K84 ["PurchaseFlow"]
      350 SETTABLEKS                       R29 R28 K84 ["PurchaseFlow"]
      352 GETTABLEKS                       R29 R1 K85 ["SuccessDialog"]
      354 SETTABLEKS                       R29 R28 K85 ["SuccessDialog"]
      356 GETUPVAL                         R29 4
      357 GETTABLEKS                       R29 R29 K74 ["createElement"]
      359 GETUPVAL                         R30 8
      360 NEWTABLE                         R31 0 0
      362 DUPTABLE                         R32 K91 [{"Layout", "ScrollingFrame", "ButtonArea", "ActionSubTextArea"}]
      363 GETUPVAL                         R33 4
      364 GETTABLEKS                       R33 R33 K74 ["createElement"]
      366 LOADK                            R34 K92 ["UIListLayout"]
      367 DUPTABLE                         R35 K94 [{"SortOrder"}]
      368 GETIMPORT                        R36 K97 [Enum.SortOrder.LayoutOrder]
      370 SETTABLEKS                       R36 R35 K93 ["SortOrder"]
      372 CALL                             R33 2 1
      373 SETTABLEKS                       R33 R32 K89 ["Layout"]
      375 GETUPVAL                         R33 4
      376 GETTABLEKS                       R33 R33 K74 ["createElement"]
      378 GETUPVAL                         R34 9
      379 NEWTABLE                         R35 8 0
      381 LOADN                            R36 1
      382 SETTABLEKS                       R36 R35 K96 ["LayoutOrder"]
      384 LOADB                            R36 1
      385 SETTABLEKS                       R36 R35 K98 ["AutoSizeCanvas"]
      387 DUPTABLE                         R36 K99 [{"SortOrder", "Padding"}]
      388 GETIMPORT                        R37 K97 [Enum.SortOrder.LayoutOrder]
      390 SETTABLEKS                       R37 R36 K93 ["SortOrder"]
      392 GETIMPORT                        R37 K26 [UDim.new]
      394 LOADN                            R38 0
      395 GETTABLEKS                       R39 R3 K19 ["ScrollingFrame"]
      397 GETTABLEKS                       R39 R39 K20 ["ElementPadding"]
      399 CALL                             R37 2 1
      400 SETTABLEKS                       R37 R36 K57 ["Padding"]
      402 SETTABLEKS                       R36 R35 K100 ["AutoSizeLayoutOptions"]
      404 GETTABLEKS                       R36 R0 K101 ["onContentResize"]
      406 SETTABLEKS                       R36 R35 K102 ["OnCanvasResize"]
      408 GETIMPORT                        R36 K24 [UDim2.new]
      410 GETIMPORT                        R37 K26 [UDim.new]
      412 LOADN                            R38 1
      413 LOADN                            R39 0
      414 CALL                             R37 2 1
      415 GETIMPORT                        R40 K26 [UDim.new]
      417 LOADN                            R41 1
      418 LOADN                            R42 0
      419 CALL                             R40 2 1
      420 GETTABLEKS                       R41 R3 K12 ["ButtonArea"]
      422 GETTABLEKS                       R41 R41 K6 ["Size"]
      424 GETTABLEKS                       R41 R41 K103 ["Height"]
      426 SUB                              R39 R40 R41
      427 GETIMPORT                        R40 K26 [UDim.new]
      429 LOADN                            R41 0
      430 GETTABLEKS                       R42 R9 K22 ["Y"]
      432 CALL                             R40 2 1
      433 SUB                              R38 R39 R40
      434 CALL                             R36 2 1
      435 SETTABLEKS                       R36 R35 K6 ["Size"]
      437 GETTABLEKS                       R36 R2 K104 ["scrollingEnabled"]
      439 SETTABLEKS                       R36 R35 K105 ["ScrollingEnabled"]
      441 GETUPVAL                         R36 4
      442 GETTABLEKS                       R36 R36 K80 ["Ref"]
      444 GETTABLEKS                       R37 R0 K106 ["scrollingRef"]
      446 SETTABLE                         R37 R35 R36
      447 DUPTABLE                         R36 K117 [{"Padding", "AssetNameHeader", "AssetRender", "AssetPreviewDetails", "AssetDescription", "CodeSummaryContainer", "InfoRows", "Suggestions", "FooterSeparator", "Footer", "BottomSpacer"}]
      448 GETUPVAL                         R37 4
      449 GETTABLEKS                       R37 R37 K74 ["createElement"]
      451 LOADK                            R38 K118 ["UIPadding"]
      452 MOVE                             R39 R18
      453 CALL                             R37 2 1
      454 SETTABLEKS                       R37 R36 K57 ["Padding"]
      456 GETUPVAL                         R37 4
      457 GETTABLEKS                       R37 R37 K74 ["createElement"]
      459 GETUPVAL                         R38 5
      460 DUPTABLE                         R39 K121 [{"AutomaticSize", "Padding", "Size", "Spacing", "Layout", "LayoutOrder", "VerticalAlignment"}]
      461 GETIMPORT                        R40 K122 [Enum.AutomaticSize.Y]
      463 SETTABLEKS                       R40 R39 K119 ["AutomaticSize"]
      465 DUPTABLE                         R40 K128 [{["Bottom"] = 5, ["Left"] = 5, ["Right"] = 0, ["Top"] = 5}]
      466 SETTABLEKS                       R40 R39 K57 ["Padding"]
      468 GETIMPORT                        R40 K9 [UDim2.fromScale]
      470 LOADN                            R41 1
      471 LOADN                            R42 0
      472 CALL                             R40 2 1
      473 SETTABLEKS                       R40 R39 K6 ["Size"]
      475 SETTABLEKS                       R22 R39 K63 ["Spacing"]
      477 GETIMPORT                        R40 K131 [Enum.FillDirection.Horizontal]
      479 SETTABLEKS                       R40 R39 K89 ["Layout"]
      481 NAMECALL                         R40 R17 K132 ["getNextOrder"]
      483 CALL                             R40 1 1
      484 SETTABLEKS                       R40 R39 K96 ["LayoutOrder"]
      486 GETIMPORT                        R40 K134 [Enum.VerticalAlignment.Center]
      488 SETTABLEKS                       R40 R39 K120 ["VerticalAlignment"]
      490 DUPTABLE                         R40 K136 [{"AssetNameContainer", "FlagAsset"}]
      491 GETUPVAL                         R41 4
      492 GETTABLEKS                       R41 R41 K74 ["createElement"]
      494 GETUPVAL                         R42 5
      495 DUPTABLE                         R43 K138 [{["AutomaticSize"], ["Size"], ["LayoutOrder"] = 1, ["Layout"]}]
      496 GETIMPORT                        R44 K122 [Enum.AutomaticSize.Y]
      498 SETTABLEKS                       R44 R43 K119 ["AutomaticSize"]
      500 GETIMPORT                        R44 K24 [UDim2.new]
      502 LOADN                            R45 1
      503 MINUS                            R47 R21
      504 SUB                              R46 R47 R22
      505 LOADN                            R47 0
      506 LOADN                            R48 0
      507 CALL                             R44 4 1
      508 SETTABLEKS                       R44 R43 K6 ["Size"]
      510 GETIMPORT                        R44 K140 [Enum.FillDirection.Vertical]
      512 SETTABLEKS                       R44 R43 K89 ["Layout"]
      514 DUPTABLE                         R44 K143 [{"AssetName", "CreatorName"}]
      515 GETUPVAL                         R45 4
      516 GETTABLEKS                       R45 R45 K74 ["createElement"]
      518 GETUPVAL                         R46 10
      519 DUPTABLE                         R47 K147 [{["AutomaticSize"], ["LayoutOrder"] = 1, ["Size"], ["Style"], ["Text"], ["TextWrapped"] = True}]
      520 GETIMPORT                        R48 K122 [Enum.AutomaticSize.Y]
      522 SETTABLEKS                       R48 R47 K119 ["AutomaticSize"]
      524 GETIMPORT                        R48 K9 [UDim2.fromScale]
      526 LOADN                            R49 1
      527 LOADN                            R50 0
      528 CALL                             R48 2 1
      529 SETTABLEKS                       R48 R47 K6 ["Size"]
      531 GETTABLEKS                       R48 R3 K19 ["ScrollingFrame"]
      533 GETTABLEKS                       R48 R48 K141 ["AssetName"]
      535 SETTABLEKS                       R48 R47 K79 ["Style"]
      537 GETTABLEKS                       R48 R10 K28 ["Asset"]
      539 GETTABLEKS                       R48 R48 K45 ["Name"]
      541 SETTABLEKS                       R48 R47 K144 ["Text"]
      543 CALL                             R45 2 1
      544 SETTABLEKS                       R45 R44 K141 ["AssetName"]
      546 GETUPVAL                         R45 4
      547 GETTABLEKS                       R45 R45 K74 ["createElement"]
      549 GETUPVAL                         R46 11
      550 DUPTABLE                         R47 K151 [{["TextProps"], ["AutomaticSize"], ["HorizontalAlignment"], ["Text"], ["LinkMap"], ["LayoutOrder"] = 2, ["Size"]}]
      551 DUPTABLE                         R48 K155 [{["Font"], ["TextSize"] = 18, ["TextXAlignment"]}]
      552 GETIMPORT                        R49 K157 [Enum.Font.SourceSans]
      554 SETTABLEKS                       R49 R48 K152 ["Font"]
      556 GETIMPORT                        R49 K158 [Enum.TextXAlignment.Left]
      558 SETTABLEKS                       R49 R48 K154 ["TextXAlignment"]
      560 SETTABLEKS                       R48 R47 K148 ["TextProps"]
      562 GETIMPORT                        R48 K122 [Enum.AutomaticSize.Y]
      564 SETTABLEKS                       R48 R47 K119 ["AutomaticSize"]
      566 GETIMPORT                        R48 K159 [Enum.HorizontalAlignment.Left]
      568 SETTABLEKS                       R48 R47 K149 ["HorizontalAlignment"]
      570 SETTABLEKS                       R24 R47 K144 ["Text"]
      572 NEWTABLE                         R48 2 0
      574 DUPTABLE                         R49 K162 [{"LinkText", "LinkCallback"}]
      575 LOADK                            R51 K163 ["@"]
      576 GETTABLEKS                       R52 R10 K43 ["Creator"]
      578 GETTABLEKS                       R52 R52 K45 ["Name"]
      580 CONCAT                           R50 R51 R52
      581 SETTABLEKS                       R50 R49 K160 ["LinkText"]
      583 NEWCLOSURE                       R50 P1
      584 CAPTURE                          UPVAL U12
      585 CAPTURE                          UPVAL U13
      586 CAPTURE                          VAL R10
      587 SETTABLEKS                       R50 R49 K161 ["LinkCallback"]
      589 SETTABLEKS                       R49 R48 K68 ["{username}"]
      591 DUPTABLE                         R49 K162 [{"LinkText", "LinkCallback"}]
      592 GETTABLEKS                       R50 R1 K64 ["CreatingUniverseName"]
      594 SETTABLEKS                       R50 R49 K160 ["LinkText"]
      596 NEWCLOSURE                       R50 P2
      597 CAPTURE                          UPVAL U12
      598 CAPTURE                          UPVAL U13
      599 CAPTURE                          VAL R1
      600 SETTABLEKS                       R50 R49 K161 ["LinkCallback"]
      602 SETTABLEKS                       R49 R48 K70 ["{universeName}"]
      604 SETTABLEKS                       R48 R47 K150 ["LinkMap"]
      606 GETIMPORT                        R48 K9 [UDim2.fromScale]
      608 LOADN                            R49 1
      609 LOADN                            R50 0
      610 CALL                             R48 2 1
      611 SETTABLEKS                       R48 R47 K6 ["Size"]
      613 CALL                             R45 2 1
      614 SETTABLEKS                       R45 R44 K142 ["CreatorName"]
      616 CALL                             R41 3 1
      617 SETTABLEKS                       R41 R40 K135 ["AssetNameContainer"]
      619 MOVE                             R41 R20
      620 JUMPIFNOT                        R41 ; [+78]
      621 GETUPVAL                         R41 4
      622 GETTABLEKS                       R41 R41 K74 ["createElement"]
      624 LOADK                            R42 K164 ["ImageButton"]
      625 NEWTABLE                         R43 8 0
      627 LOADN                            R44 1
      628 SETTABLEKS                       R44 R43 K165 ["BackgroundTransparency"]
      630 GETTABLEKS                       R44 R3 K19 ["ScrollingFrame"]
      632 GETTABLEKS                       R44 R44 K61 ["FlagAsset"]
      634 GETTABLEKS                       R44 R44 K166 ["Image"]
      636 SETTABLEKS                       R44 R43 K166 ["Image"]
      638 GETTABLEKS                       R44 R3 K19 ["ScrollingFrame"]
      640 GETTABLEKS                       R44 R44 K61 ["FlagAsset"]
      642 GETTABLEKS                       R44 R44 K167 ["ImageColor3"]
      644 SETTABLEKS                       R44 R43 K167 ["ImageColor3"]
      646 NAMECALL                         R44 R17 K132 ["getNextOrder"]
      648 CALL                             R44 1 1
      649 SETTABLEKS                       R44 R43 K96 ["LayoutOrder"]
      651 GETTABLEKS                       R44 R3 K19 ["ScrollingFrame"]
      653 GETTABLEKS                       R44 R44 K61 ["FlagAsset"]
      655 GETTABLEKS                       R44 R44 K6 ["Size"]
      657 SETTABLEKS                       R44 R43 K6 ["Size"]
      659 GETUPVAL                         R44 4
      660 GETTABLEKS                       R44 R44 K168 ["Event"]
      662 GETTABLEKS                       R44 R44 K169 ["Activated"]
      664 GETTABLEKS                       R45 R0 K0 ["props"]
      666 GETTABLEKS                       R45 R45 K170 ["OnClickReport"]
      668 SETTABLE                         R45 R43 R44
      669 DUPTABLE                         R44 K173 [{"Tooltip", "HoverArea"}]
      670 GETUPVAL                         R45 4
      671 GETTABLEKS                       R45 R45 K74 ["createElement"]
      673 GETUPVAL                         R46 14
      674 DUPTABLE                         R47 K174 [{"Text"}]
      675 GETTABLEKS                       R48 R0 K0 ["props"]
      677 GETTABLEKS                       R48 R48 K32 ["Localization"]
      679 GETUPVAL                         R50 2
      680 LOADK                            R51 K42 ["AssetPreview"]
      681 LOADK                            R52 K175 ["Report"]
      682 NAMECALL                         R48 R48 K44 ["getProjectText"]
      684 CALL                             R48 4 1
      685 SETTABLEKS                       R48 R47 K144 ["Text"]
      687 CALL                             R45 2 1
      688 SETTABLEKS                       R45 R44 K171 ["Tooltip"]
      690 GETUPVAL                         R45 4
      691 GETTABLEKS                       R45 R45 K74 ["createElement"]
      693 GETUPVAL                         R46 15
      694 DUPTABLE                         R47 K178 [{["Cursor"] = "PointingHand"}]
      695 CALL                             R45 2 1
      696 SETTABLEKS                       R45 R44 K172 ["HoverArea"]
      698 CALL                             R41 3 1
      699 SETTABLEKS                       R41 R40 K61 ["FlagAsset"]
      701 CALL                             R37 3 1
      702 SETTABLEKS                       R37 R36 K107 ["AssetNameHeader"]
      704 GETUPVAL                         R37 4
      705 GETTABLEKS                       R37 R37 K74 ["createElement"]
      707 GETUPVAL                         R38 16
      708 DUPTABLE                         R39 K196 [{"LayoutOrder", "Width", "Padding", "Margin", "AssetData", "AssetInstance", "ImageCarouselAutoAdvanceTimer", "OnImageCarouselImageChanged", "ImageCarouselTransparencyThreshold", "OnSetImageCarouselImages", "OnMouseEnter", "OnMouseLeave", "OnPlaySound", "OnPauseSound", "OnPlayVideo", "OnPauseVideo", "UsageContext", "UseImageCarousel", "ShouldMuteModelSounds", "Hide3DPreviewForAssetsWithMeshes"}]
      709 NAMECALL                         R40 R17 K132 ["getNextOrder"]
      711 CALL                             R40 1 1
      712 SETTABLEKS                       R40 R39 K96 ["LayoutOrder"]
      714 GETTABLEKS                       R42 R7 K21 ["X"]
      716 GETTABLEKS                       R42 R42 K23 ["Offset"]
      718 GETTABLEKS                       R43 R18 K58 ["PaddingLeft"]
      720 GETTABLEKS                       R43 R43 K23 ["Offset"]
      722 SUB                              R41 R42 R43
      723 GETTABLEKS                       R42 R18 K59 ["PaddingRight"]
      725 GETTABLEKS                       R42 R42 K23 ["Offset"]
      727 SUB                              R40 R41 R42
      728 SETTABLEKS                       R40 R39 K179 ["Width"]
      730 DUPTABLE                         R40 K198 [{["Right"] = 7, ["Top"] = 0, ["Bottom"] = 0, ["Left"] = 0}]
      731 SETTABLEKS                       R40 R39 K57 ["Padding"]
      733 GETTABLEKS                       R40 R3 K199 ["AssetRenderMargin"]
      735 SETTABLEKS                       R40 R39 K180 ["Margin"]
      737 SETTABLEKS                       R10 R39 K27 ["AssetData"]
      739 GETTABLEKS                       R40 R1 K181 ["AssetInstance"]
      741 SETTABLEKS                       R40 R39 K181 ["AssetInstance"]
      743 GETTABLEKS                       R40 R1 K182 ["ImageCarouselAutoAdvanceTimer"]
      745 SETTABLEKS                       R40 R39 K182 ["ImageCarouselAutoAdvanceTimer"]
      747 GETTABLEKS                       R40 R1 K183 ["OnImageCarouselImageChanged"]
      749 SETTABLEKS                       R40 R39 K183 ["OnImageCarouselImageChanged"]
      751 GETTABLEKS                       R40 R1 K184 ["ImageCarouselTransparencyThreshold"]
      753 SETTABLEKS                       R40 R39 K184 ["ImageCarouselTransparencyThreshold"]
      755 GETTABLEKS                       R40 R1 K185 ["OnSetImageCarouselImages"]
      757 SETTABLEKS                       R40 R39 K185 ["OnSetImageCarouselImages"]
      759 GETTABLEKS                       R40 R0 K200 ["onMouseEnterAssetRender"]
      761 SETTABLEKS                       R40 R39 K186 ["OnMouseEnter"]
      763 GETTABLEKS                       R40 R0 K201 ["onMouseLeaveAssetRender"]
      765 SETTABLEKS                       R40 R39 K187 ["OnMouseLeave"]
      767 GETTABLEKS                       R40 R0 K202 ["onPlaySound"]
      769 SETTABLEKS                       R40 R39 K188 ["OnPlaySound"]
      771 GETTABLEKS                       R40 R0 K203 ["onPauseSound"]
      773 SETTABLEKS                       R40 R39 K189 ["OnPauseSound"]
      775 GETTABLEKS                       R40 R0 K204 ["onPlayVideo"]
      777 SETTABLEKS                       R40 R39 K190 ["OnPlayVideo"]
      779 GETTABLEKS                       R40 R0 K205 ["onPauseVideo"]
      781 SETTABLEKS                       R40 R39 K191 ["OnPauseVideo"]
      783 GETTABLEKS                       R40 R1 K192 ["UsageContext"]
      785 SETTABLEKS                       R40 R39 K192 ["UsageContext"]
      787 GETTABLEKS                       R40 R1 K193 ["UseImageCarousel"]
      789 SETTABLEKS                       R40 R39 K193 ["UseImageCarousel"]
      791 GETTABLEKS                       R40 R1 K194 ["ShouldMuteModelSounds"]
      793 SETTABLEKS                       R40 R39 K194 ["ShouldMuteModelSounds"]
      795 GETTABLEKS                       R40 R1 K195 ["Hide3DPreviewForAssetsWithMeshes"]
      797 SETTABLEKS                       R40 R39 K195 ["Hide3DPreviewForAssetsWithMeshes"]
      799 CALL                             R37 2 1
      800 SETTABLEKS                       R37 R36 K108 ["AssetRender"]
      802 GETTABLEKS                       R38 R1 K206 ["Favorites"]
      804 JUMPIF                           R38 ; [+11]
      805 GETTABLEKS                       R38 R1 K207 ["IsPackage"]
      807 JUMPIF                           R38 ; [+8]
      808 GETTABLEKS                       R38 R10 K28 ["Asset"]
      810 GETTABLEKS                       R38 R38 K208 ["HasScripts"]
      812 JUMPIF                           R38 ; [+3]
      813 GETTABLEKS                       R38 R1 K209 ["Voting"]
      815 JUMPIFNOT                        R38 ; [+48]
      816 GETUPVAL                         R37 4
      817 GETTABLEKS                       R37 R37 K74 ["createElement"]
      819 GETUPVAL                         R38 17
      820 DUPTABLE                         R39 K214 [{"Favorites", "HasScripts", "IsPackage", "LastUpdatedDate", "LayoutOrder", "Voting", "OnVoteUp", "OnVoteDown", "IsUninstalledPlugin"}]
      821 GETTABLEKS                       R40 R1 K206 ["Favorites"]
      823 SETTABLEKS                       R40 R39 K206 ["Favorites"]
      825 GETTABLEKS                       R40 R10 K28 ["Asset"]
      827 GETTABLEKS                       R40 R40 K208 ["HasScripts"]
      829 SETTABLEKS                       R40 R39 K208 ["HasScripts"]
      831 GETTABLEKS                       R40 R1 K207 ["IsPackage"]
      833 SETTABLEKS                       R40 R39 K207 ["IsPackage"]
      835 GETTABLEKS                       R40 R10 K28 ["Asset"]
      837 GETTABLEKS                       R40 R40 K56 ["Updated"]
      839 SETTABLEKS                       R40 R39 K210 ["LastUpdatedDate"]
      841 NAMECALL                         R40 R17 K132 ["getNextOrder"]
      843 CALL                             R40 1 1
      844 SETTABLEKS                       R40 R39 K96 ["LayoutOrder"]
      846 GETTABLEKS                       R40 R1 K209 ["Voting"]
      848 SETTABLEKS                       R40 R39 K209 ["Voting"]
      850 GETTABLEKS                       R40 R0 K215 ["onVoteUp"]
      852 SETTABLEKS                       R40 R39 K211 ["OnVoteUp"]
      854 GETTABLEKS                       R40 R0 K216 ["onVoteDown"]
      856 SETTABLEKS                       R40 R39 K212 ["OnVoteDown"]
      858 GETTABLEKS                       R40 R1 K213 ["IsUninstalledPlugin"]
      860 SETTABLEKS                       R40 R39 K213 ["IsUninstalledPlugin"]
      862 CALL                             R37 2 1
      863 JUMP                             ; [+1]
      864 LOADNIL                          R37
      865 SETTABLEKS                       R37 R36 K109 ["AssetPreviewDetails"]
      867 GETUPVAL                         R37 4
      868 GETTABLEKS                       R37 R37 K74 ["createElement"]
      870 GETUPVAL                         R38 18
      871 DUPTABLE                         R39 K218 [{["AutomaticSize"], ["LayoutOrder"], ["OnClickLink"], ["Size"], ["Style"], ["Text"], ["TextWrapped"] = True}]
      872 GETIMPORT                        R40 K122 [Enum.AutomaticSize.Y]
      874 SETTABLEKS                       R40 R39 K119 ["AutomaticSize"]
      876 NAMECALL                         R40 R17 K132 ["getNextOrder"]
      878 CALL                             R40 1 1
      879 SETTABLEKS                       R40 R39 K96 ["LayoutOrder"]
      881 GETTABLEKS                       R40 R1 K219 ["OnClickDescriptionLink"]
      883 SETTABLEKS                       R40 R39 K217 ["OnClickLink"]
      885 GETIMPORT                        R40 K9 [UDim2.fromScale]
      887 LOADN                            R41 1
      888 LOADN                            R42 0
      889 CALL                             R40 2 1
      890 SETTABLEKS                       R40 R39 K6 ["Size"]
      892 GETTABLEKS                       R40 R3 K19 ["ScrollingFrame"]
      894 GETTABLEKS                       R40 R40 K110 ["AssetDescription"]
      896 SETTABLEKS                       R40 R39 K79 ["Style"]
      898 SETTABLEKS                       R12 R39 K144 ["Text"]
      900 CALL                             R37 2 1
      901 SETTABLEKS                       R37 R36 K110 ["AssetDescription"]
      903 GETTABLEKS                       R38 R1 K220 ["CodeSummary"]
      905 JUMPIFNOT                        R38 ; [+124]
      906 GETUPVAL                         R37 4
      907 GETTABLEKS                       R37 R37 K74 ["createElement"]
      909 GETUPVAL                         R38 5
      910 DUPTABLE                         R39 K223 [{["AutomaticSize"], ["HorizontalAlignment"], ["BackgroundColor"], ["Layout"], ["LayoutOrder"], ["Padding"], ["Size"], ["Style"] = "CornerBox", ["Spacing"]}]
      911 GETIMPORT                        R40 K225 [Enum.AutomaticSize.XY]
      913 SETTABLEKS                       R40 R39 K119 ["AutomaticSize"]
      915 GETIMPORT                        R40 K159 [Enum.HorizontalAlignment.Left]
      917 SETTABLEKS                       R40 R39 K149 ["HorizontalAlignment"]
      919 GETTABLEKS                       R40 R14 K220 ["CodeSummary"]
      921 GETTABLEKS                       R40 R40 K221 ["BackgroundColor"]
      923 SETTABLEKS                       R40 R39 K221 ["BackgroundColor"]
      925 GETIMPORT                        R40 K140 [Enum.FillDirection.Vertical]
      927 SETTABLEKS                       R40 R39 K89 ["Layout"]
      929 NAMECALL                         R40 R17 K132 ["getNextOrder"]
      931 CALL                             R40 1 1
      932 SETTABLEKS                       R40 R39 K96 ["LayoutOrder"]
      934 GETTABLEKS                       R40 R14 K220 ["CodeSummary"]
      936 GETTABLEKS                       R40 R40 K57 ["Padding"]
      938 SETTABLEKS                       R40 R39 K57 ["Padding"]
      940 GETIMPORT                        R40 K9 [UDim2.fromScale]
      942 LOADN                            R41 1
      943 LOADN                            R42 0
      944 CALL                             R40 2 1
      945 SETTABLEKS                       R40 R39 K6 ["Size"]
      947 GETTABLEKS                       R40 R3 K19 ["ScrollingFrame"]
      949 GETTABLEKS                       R40 R40 K20 ["ElementPadding"]
      951 SETTABLEKS                       R40 R39 K63 ["Spacing"]
      953 DUPTABLE                         R40 K228 [{"ScriptText", "DisclaimerText"}]
      954 GETUPVAL                         R41 4
      955 GETTABLEKS                       R41 R41 K74 ["createElement"]
      957 GETUPVAL                         R42 10
      958 DUPTABLE                         R43 K230 [{["AutomaticSize"], ["LayoutOrder"], ["RichText"] = True, ["Size"], ["Style"], ["Text"], ["TextXAlignment"], ["TextWrapped"] = True}]
      959 GETIMPORT                        R44 K225 [Enum.AutomaticSize.XY]
      961 SETTABLEKS                       R44 R43 K119 ["AutomaticSize"]
      963 NAMECALL                         R44 R17 K132 ["getNextOrder"]
      965 CALL                             R44 1 1
      966 SETTABLEKS                       R44 R43 K96 ["LayoutOrder"]
      968 GETIMPORT                        R44 K9 [UDim2.fromScale]
      970 LOADN                            R45 1
      971 LOADN                            R46 0
      972 CALL                             R44 2 1
      973 SETTABLEKS                       R44 R43 K6 ["Size"]
      975 GETTABLEKS                       R44 R14 K144 ["Text"]
      977 SETTABLEKS                       R44 R43 K79 ["Style"]
      979 GETTABLEKS                       R44 R1 K220 ["CodeSummary"]
      981 SETTABLEKS                       R44 R43 K144 ["Text"]
      983 GETIMPORT                        R44 K158 [Enum.TextXAlignment.Left]
      985 SETTABLEKS                       R44 R43 K154 ["TextXAlignment"]
      987 CALL                             R41 2 1
      988 SETTABLEKS                       R41 R40 K226 ["ScriptText"]
      990 GETUPVAL                         R41 4
      991 GETTABLEKS                       R41 R41 K74 ["createElement"]
      993 GETUPVAL                         R42 10
      994 DUPTABLE                         R43 K231 [{["AutomaticSize"], ["LayoutOrder"], ["Style"], ["Text"], ["Size"], ["TextWrapped"] = True}]
      995 GETIMPORT                        R44 K225 [Enum.AutomaticSize.XY]
      997 SETTABLEKS                       R44 R43 K119 ["AutomaticSize"]
      999 NAMECALL                         R44 R17 K132 ["getNextOrder"]
     1001 CALL                             R44 1 1
     1002 SETTABLEKS                       R44 R43 K96 ["LayoutOrder"]
     1004 GETTABLEKS                       R44 R14 K220 ["CodeSummary"]
     1006 GETTABLEKS                       R44 R44 K227 ["DisclaimerText"]
     1008 SETTABLEKS                       R44 R43 K79 ["Style"]
     1010 GETUPVAL                         R46 2
     1011 LOADK                            R47 K42 ["AssetPreview"]
     1012 LOADK                            R48 K232 ["CodeSummaryDisclaimer"]
     1013 NAMECALL                         R44 R13 K44 ["getProjectText"]
     1015 CALL                             R44 4 1
     1016 SETTABLEKS                       R44 R43 K144 ["Text"]
     1018 GETIMPORT                        R44 K9 [UDim2.fromScale]
     1020 LOADN                            R45 1
     1021 LOADN                            R46 0
     1022 CALL                             R44 2 1
     1023 SETTABLEKS                       R44 R43 K6 ["Size"]
     1025 CALL                             R41 2 1
     1026 SETTABLEKS                       R41 R40 K227 ["DisclaimerText"]
     1028 CALL                             R37 3 1
     1029 JUMP                             ; [+1]
     1030 LOADNIL                          R37
     1031 SETTABLEKS                       R37 R36 K111 ["CodeSummaryContainer"]
     1033 GETUPVAL                         R38 19
     1034 JUMPIFNOT                        R38 ; [+31]
     1035 GETUPVAL                         R37 4
     1036 GETTABLEKS                       R37 R37 K233 ["createFragment"]
     1038 GETUPVAL                         R38 1
     1039 GETTABLEKS                       R38 R38 K36 ["List"]
     1041 GETTABLEKS                       R38 R38 K234 ["foldLeft"]
     1043 GETUPVAL                         R39 1
     1044 GETTABLEKS                       R39 R39 K36 ["List"]
     1046 GETTABLEKS                       R39 R39 K235 ["map"]
     1048 MOVE                             R40 R16
     1049 NEWCLOSURE                       R41 P3
     1050 CAPTURE                          UPVAL U20
     1051 CAPTURE                          VAL R14
     1052 CAPTURE                          UPVAL U4
     1053 CAPTURE                          UPVAL U21
     1054 CAPTURE                          UPVAL U10
     1055 CAPTURE                          UPVAL U8
     1056 CAPTURE                          VAL R17
     1057 CAPTURE                          VAL R16
     1058 CAPTURE                          UPVAL U22
     1059 CALL                             R39 2 1
     1060 DUPCLOSURE                       R40 K236 [PROTO_26]
     1061 NEWTABLE                         R41 0 0
     1063 CALL                             R38 3 -1
     1064 CALL                             R37 -1 1
     1065 JUMP                             ; [+9]
     1066 GETUPVAL                         R37 4
     1067 GETTABLEKS                       R37 R37 K233 ["createFragment"]
     1069 GETUPVAL                         R38 23
     1070 MOVE                             R39 R17
     1071 MOVE                             R40 R16
     1072 MOVE                             R41 R14
     1073 CALL                             R38 3 -1
     1074 CALL                             R37 -1 1
     1075 SETTABLEKS                       R37 R36 K112 ["InfoRows"]
     1077 GETTABLEKS                       R38 R1 K237 ["RenderSuggestions"]
     1079 JUMPIFNOT                        R38 ; [+39]
     1080 GETUPVAL                         R37 4
     1081 GETTABLEKS                       R37 R37 K74 ["createElement"]
     1083 GETUPVAL                         R38 5
     1084 DUPTABLE                         R39 K238 [{"AutomaticSize", "LayoutOrder", "Padding", "Size"}]
     1085 GETIMPORT                        R40 K122 [Enum.AutomaticSize.Y]
     1087 SETTABLEKS                       R40 R39 K119 ["AutomaticSize"]
     1089 NAMECALL                         R40 R17 K132 ["getNextOrder"]
     1091 CALL                             R40 1 1
     1092 SETTABLEKS                       R40 R39 K96 ["LayoutOrder"]
     1094 GETTABLEKS                       R40 R3 K19 ["ScrollingFrame"]
     1096 GETTABLEKS                       R40 R40 K239 ["SuggestionsSection"]
     1098 GETTABLEKS                       R40 R40 K57 ["Padding"]
     1100 SETTABLEKS                       R40 R39 K57 ["Padding"]
     1102 GETIMPORT                        R40 K9 [UDim2.fromScale]
     1104 LOADN                            R41 1
     1105 LOADN                            R42 0
     1106 CALL                             R40 2 1
     1107 SETTABLEKS                       R40 R39 K6 ["Size"]
     1109 DUPTABLE                         R40 K241 [{"SuggestionsWrapper"}]
     1110 GETTABLEKS                       R41 R1 K237 ["RenderSuggestions"]
     1112 GETTABLEKS                       R42 R0 K242 ["resetCanvasPosition"]
     1114 CALL                             R41 1 1
     1115 SETTABLEKS                       R41 R40 K240 ["SuggestionsWrapper"]
     1117 CALL                             R37 3 1
     1118 JUMP                             ; [+1]
     1119 LOADNIL                          R37
     1120 SETTABLEKS                       R37 R36 K113 ["Suggestions"]
     1122 GETTABLEKS                       R37 R1 K243 ["RenderFooter"]
     1124 JUMPIFNOT                        R37 ; [+11]
     1125 GETUPVAL                         R37 4
     1126 GETTABLEKS                       R37 R37 K74 ["createElement"]
     1128 GETUPVAL                         R38 22
     1129 DUPTABLE                         R39 K244 [{"LayoutOrder"}]
     1130 NAMECALL                         R40 R17 K132 ["getNextOrder"]
     1132 CALL                             R40 1 1
     1133 SETTABLEKS                       R40 R39 K96 ["LayoutOrder"]
     1135 CALL                             R37 2 1
     1136 SETTABLEKS                       R37 R36 K114 ["FooterSeparator"]
     1138 GETTABLEKS                       R37 R1 K243 ["RenderFooter"]
     1140 JUMPIFNOT                        R37 ; [+19]
     1141 GETUPVAL                         R37 4
     1142 GETTABLEKS                       R37 R37 K74 ["createElement"]
     1144 GETTABLEKS                       R38 R1 K243 ["RenderFooter"]
     1146 DUPTABLE                         R39 K245 [{"Size", "LayoutOrder"}]
     1147 GETIMPORT                        R40 K247 [UDim2.fromOffset]
     1149 MOVE                             R41 R19
     1150 LOADN                            R42 0
     1151 CALL                             R40 2 1
     1152 SETTABLEKS                       R40 R39 K6 ["Size"]
     1154 NAMECALL                         R40 R17 K132 ["getNextOrder"]
     1156 CALL                             R40 1 1
     1157 SETTABLEKS                       R40 R39 K96 ["LayoutOrder"]
     1159 CALL                             R37 2 1
     1160 SETTABLEKS                       R37 R36 K115 ["Footer"]
     1162 GETUPVAL                         R37 4
     1163 GETTABLEKS                       R37 R37 K74 ["createElement"]
     1165 GETUPVAL                         R38 8
     1166 DUPTABLE                         R39 K248 [{"LayoutOrder", "Size"}]
     1167 NAMECALL                         R40 R17 K132 ["getNextOrder"]
     1169 CALL                             R40 1 1
     1170 SETTABLEKS                       R40 R39 K96 ["LayoutOrder"]
     1172 GETIMPORT                        R40 K24 [UDim2.new]
     1174 LOADN                            R41 1
     1175 LOADN                            R42 0
     1176 LOADN                            R43 0
     1177 GETTABLEKS                       R45 R3 K19 ["ScrollingFrame"]
     1179 GETTABLEKS                       R45 R45 K57 ["Padding"]
     1181 GETTABLEKS                       R45 R45 K249 ["PaddingTop"]
     1183 GETTABLEKS                       R46 R3 K19 ["ScrollingFrame"]
     1185 GETTABLEKS                       R46 R46 K57 ["Padding"]
     1187 GETTABLEKS                       R46 R46 K250 ["PaddingBottom"]
     1189 ADD                              R44 R45 R46
     1190 CALL                             R40 4 1
     1191 SETTABLEKS                       R40 R39 K6 ["Size"]
     1193 CALL                             R37 2 1
     1194 SETTABLEKS                       R37 R36 K116 ["BottomSpacer"]
     1196 CALL                             R33 3 1
     1197 SETTABLEKS                       R33 R32 K19 ["ScrollingFrame"]
     1199 GETUPVAL                         R33 4
     1200 GETTABLEKS                       R33 R33 K74 ["createElement"]
     1202 GETUPVAL                         R34 8
     1203 DUPTABLE                         R35 K251 [{["LayoutOrder"] = 2, ["Size"]}]
     1204 GETTABLEKS                       R36 R3 K12 ["ButtonArea"]
     1206 GETTABLEKS                       R36 R36 K6 ["Size"]
     1208 SETTABLEKS                       R36 R35 K6 ["Size"]
     1210 DUPTABLE                         R36 K254 [{"Padding", "Layout", "ContextButton", "ActionButton"}]
     1211 GETUPVAL                         R37 4
     1212 GETTABLEKS                       R37 R37 K74 ["createElement"]
     1214 LOADK                            R38 K118 ["UIPadding"]
     1215 GETTABLEKS                       R40 R1 K11 ["ActionSubText"]
     1217 JUMPIFNOT                        R40 ; [+20]
     1218 GETUPVAL                         R39 6
     1219 GETTABLEKS                       R40 R3 K12 ["ButtonArea"]
     1221 GETTABLEKS                       R40 R40 K57 ["Padding"]
     1223 DUPTABLE                         R41 K255 [{"PaddingBottom"}]
     1224 GETIMPORT                        R42 K26 [UDim.new]
     1226 LOADN                            R43 0
     1227 GETTABLEKS                       R44 R3 K12 ["ButtonArea"]
     1229 GETTABLEKS                       R44 R44 K11 ["ActionSubText"]
     1231 GETTABLEKS                       R44 R44 K256 ["SpacingTop"]
     1233 CALL                             R42 2 1
     1234 SETTABLEKS                       R42 R41 K250 ["PaddingBottom"]
     1236 CALL                             R39 2 1
     1237 JUMP                             ; [+4]
     1238 GETTABLEKS                       R39 R3 K12 ["ButtonArea"]
     1240 GETTABLEKS                       R39 R39 K57 ["Padding"]
     1242 CALL                             R37 2 1
     1243 SETTABLEKS                       R37 R36 K57 ["Padding"]
     1245 GETUPVAL                         R37 4
     1246 GETTABLEKS                       R37 R37 K74 ["createElement"]
     1248 LOADK                            R38 K92 ["UIListLayout"]
     1249 DUPTABLE                         R39 K257 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder", "Padding"}]
     1250 GETIMPORT                        R40 K131 [Enum.FillDirection.Horizontal]
     1252 SETTABLEKS                       R40 R39 K129 ["FillDirection"]
     1254 GETIMPORT                        R40 K159 [Enum.HorizontalAlignment.Left]
     1256 SETTABLEKS                       R40 R39 K149 ["HorizontalAlignment"]
     1258 GETIMPORT                        R40 K134 [Enum.VerticalAlignment.Center]
     1260 SETTABLEKS                       R40 R39 K120 ["VerticalAlignment"]
     1262 GETIMPORT                        R40 K97 [Enum.SortOrder.LayoutOrder]
     1264 SETTABLEKS                       R40 R39 K93 ["SortOrder"]
     1266 GETTABLEKS                       R40 R3 K12 ["ButtonArea"]
     1268 GETTABLEKS                       R40 R40 K20 ["ElementPadding"]
     1270 SETTABLEKS                       R40 R39 K57 ["Padding"]
     1272 CALL                             R37 2 1
     1273 SETTABLEKS                       R37 R36 K89 ["Layout"]
     1275 GETUPVAL                         R37 4
     1276 GETTABLEKS                       R37 R37 K74 ["createElement"]
     1278 GETUPVAL                         R38 24
     1279 DUPTABLE                         R39 K258 [{["LayoutOrder"] = 1, ["OnClick"], ["Size"], ["Style"]}]
     1280 GETTABLEKS                       R40 R1 K259 ["OnClickContext"]
     1282 SETTABLEKS                       R40 R39 K77 ["OnClick"]
     1284 GETTABLEKS                       R40 R3 K12 ["ButtonArea"]
     1286 GETTABLEKS                       R40 R40 K260 ["Context"]
     1288 GETTABLEKS                       R40 R40 K6 ["Size"]
     1290 SETTABLEKS                       R40 R39 K6 ["Size"]
     1292 GETTABLEKS                       R40 R3 K12 ["ButtonArea"]
     1294 GETTABLEKS                       R40 R40 K260 ["Context"]
     1296 SETTABLEKS                       R40 R39 K79 ["Style"]
     1298 GETUPVAL                         R41 19
     1299 JUMPIFNOT                        R41 ; [+7]
     1300 GETUPVAL                         R40 4
     1301 GETTABLEKS                       R40 R40 K74 ["createElement"]
     1303 GETUPVAL                         R41 15
     1304 DUPTABLE                         R42 K178 [{["Cursor"] = "PointingHand"}]
     1305 CALL                             R40 2 1
     1306 JUMP                             ; [+10]
     1307 NEWTABLE                         R40 0 1
     1309 GETUPVAL                         R41 4
     1310 GETTABLEKS                       R41 R41 K74 ["createElement"]
     1312 GETUPVAL                         R42 15
     1313 DUPTABLE                         R43 K178 [{["Cursor"] = "PointingHand"}]
     1314 CALL                             R41 2 -1
     1315 SETLIST                          R40 R41 -1 [1]
     1317 CALL                             R37 3 1
     1318 SETTABLEKS                       R37 R36 K252 ["ContextButton"]
     1320 GETUPVAL                         R37 4
     1321 GETTABLEKS                       R37 R37 K74 ["createElement"]
     1323 GETUPVAL                         R38 24
     1324 DUPTABLE                         R39 K262 [{["LayoutOrder"] = 2, ["OnClick"], ["Text"], ["StyleModifier"], ["Style"], ["AnchorPoint"], ["Position"], ["Size"]}]
     1325 GETTABLEKS                       R40 R0 K263 ["onClickActionButton"]
     1327 SETTABLEKS                       R40 R39 K77 ["OnClick"]
     1329 GETTABLEKS                       R40 R1 K264 ["ActionText"]
     1331 SETTABLEKS                       R40 R39 K144 ["Text"]
     1333 GETTABLEKS                       R41 R1 K265 ["ActionEnabled"]
     1335 JUMPIFNOTEQKB                    R41 FALSE ; [+5]
     1337 GETUPVAL                         R40 25
     1338 GETTABLEKS                       R40 R40 K266 ["Disabled"]
     1340 JUMPIF                           R40 ; [+1]
     1341 LOADNIL                          R40
     1342 SETTABLEKS                       R40 R39 K261 ["StyleModifier"]
     1344 GETTABLEKS                       R41 R1 K267 ["ShowRobuxIcon"]
     1346 JUMPIFNOT                        R41 ; [+5]
     1347 GETTABLEKS                       R40 R3 K12 ["ButtonArea"]
     1349 GETTABLEKS                       R40 R40 K268 ["ActionBuy"]
     1351 JUMPIF                           R40 ; [+4]
     1352 GETTABLEKS                       R40 R3 K12 ["ButtonArea"]
     1354 GETTABLEKS                       R40 R40 K269 ["Action"]
     1356 SETTABLEKS                       R40 R39 K79 ["Style"]
     1358 GETIMPORT                        R40 K17 [Vector2.new]
     1360 LOADN                            R41 1
     1361 LOADN                            R42 0
     1362 CALL                             R40 2 1
     1363 SETTABLEKS                       R40 R39 K3 ["AnchorPoint"]
     1365 GETIMPORT                        R40 K9 [UDim2.fromScale]
     1367 LOADN                            R41 1
     1368 LOADN                            R42 0
     1369 CALL                             R40 2 1
     1370 SETTABLEKS                       R40 R39 K4 ["Position"]
     1372 GETIMPORT                        R40 K24 [UDim2.new]
     1374 LOADN                            R41 1
     1375 GETTABLEKS                       R44 R3 K12 ["ButtonArea"]
     1377 GETTABLEKS                       R44 R44 K260 ["Context"]
     1379 GETTABLEKS                       R44 R44 K6 ["Size"]
     1381 GETTABLEKS                       R44 R44 K21 ["X"]
     1383 GETTABLEKS                       R44 R44 K23 ["Offset"]
     1385 MINUS                            R43 R44
     1386 GETTABLEKS                       R44 R3 K12 ["ButtonArea"]
     1388 GETTABLEKS                       R44 R44 K20 ["ElementPadding"]
     1390 GETTABLEKS                       R44 R44 K23 ["Offset"]
     1392 SUB                              R42 R43 R44
     1393 LOADN                            R43 0
     1394 GETTABLEKS                       R44 R3 K12 ["ButtonArea"]
     1396 GETTABLEKS                       R44 R44 K270 ["ActionButtonHeight"]
     1398 CALL                             R40 4 1
     1399 SETTABLEKS                       R40 R39 K6 ["Size"]
     1401 GETUPVAL                         R41 19
     1402 JUMPIFNOT                        R41 ; [+7]
     1403 GETUPVAL                         R40 4
     1404 GETTABLEKS                       R40 R40 K74 ["createElement"]
     1406 GETUPVAL                         R41 15
     1407 DUPTABLE                         R42 K178 [{["Cursor"] = "PointingHand"}]
     1408 CALL                             R40 2 1
     1409 JUMP                             ; [+10]
     1410 NEWTABLE                         R40 0 1
     1412 GETUPVAL                         R41 4
     1413 GETTABLEKS                       R41 R41 K74 ["createElement"]
     1415 GETUPVAL                         R42 15
     1416 DUPTABLE                         R43 K178 [{["Cursor"] = "PointingHand"}]
     1417 CALL                             R41 2 -1
     1418 SETLIST                          R40 R41 -1 [1]
     1420 CALL                             R37 3 1
     1421 SETTABLEKS                       R37 R36 K253 ["ActionButton"]
     1423 CALL                             R33 3 1
     1424 SETTABLEKS                       R33 R32 K12 ["ButtonArea"]
     1426 GETTABLEKS                       R34 R1 K11 ["ActionSubText"]
     1428 JUMPIFNOT                        R34 ; [+82]
     1429 GETUPVAL                         R33 4
     1430 GETTABLEKS                       R33 R33 K74 ["createElement"]
     1432 GETUPVAL                         R34 5
     1433 DUPTABLE                         R35 K272 [{["AutomaticSize"], ["LayoutOrder"] = 3, ["Padding"], ["Size"]}]
     1434 GETIMPORT                        R36 K122 [Enum.AutomaticSize.Y]
     1436 SETTABLEKS                       R36 R35 K119 ["AutomaticSize"]
     1438 DUPTABLE                         R36 K273 [{"Left", "Right", "Bottom"}]
     1439 GETTABLEKS                       R37 R3 K19 ["ScrollingFrame"]
     1441 GETTABLEKS                       R37 R37 K20 ["ElementPadding"]
     1443 SETTABLEKS                       R37 R36 K125 ["Left"]
     1445 GETTABLEKS                       R37 R3 K19 ["ScrollingFrame"]
     1447 GETTABLEKS                       R37 R37 K20 ["ElementPadding"]
     1449 SETTABLEKS                       R37 R36 K126 ["Right"]
     1451 GETTABLEKS                       R37 R3 K19 ["ScrollingFrame"]
     1453 GETTABLEKS                       R37 R37 K20 ["ElementPadding"]
     1455 SETTABLEKS                       R37 R36 K123 ["Bottom"]
     1457 SETTABLEKS                       R36 R35 K57 ["Padding"]
     1459 GETIMPORT                        R36 K24 [UDim2.new]
     1461 LOADN                            R37 1
     1462 LOADN                            R38 0
     1463 LOADN                            R39 0
     1464 GETTABLEKS                       R40 R9 K22 ["Y"]
     1466 CALL                             R36 4 1
     1467 SETTABLEKS                       R36 R35 K6 ["Size"]
     1469 DUPTABLE                         R36 K274 [{"ActionSubText"}]
     1470 GETUPVAL                         R37 4
     1471 GETTABLEKS                       R37 R37 K74 ["createElement"]
     1473 GETUPVAL                         R38 10
     1474 DUPTABLE                         R39 K276 [{["AutomaticSize"], ["Size"], ["Text"], ["TextColor"], ["TextSize"], ["TextWrapped"] = True}]
     1475 GETIMPORT                        R40 K122 [Enum.AutomaticSize.Y]
     1477 SETTABLEKS                       R40 R39 K119 ["AutomaticSize"]
     1479 GETIMPORT                        R40 K9 [UDim2.fromScale]
     1481 LOADN                            R41 1
     1482 LOADN                            R42 0
     1483 CALL                             R40 2 1
     1484 SETTABLEKS                       R40 R39 K6 ["Size"]
     1486 GETTABLEKS                       R40 R1 K11 ["ActionSubText"]
     1488 SETTABLEKS                       R40 R39 K144 ["Text"]
     1490 GETTABLEKS                       R40 R3 K12 ["ButtonArea"]
     1492 GETTABLEKS                       R40 R40 K11 ["ActionSubText"]
     1494 GETTABLEKS                       R40 R40 K275 ["TextColor"]
     1496 SETTABLEKS                       R40 R39 K275 ["TextColor"]
     1498 GETTABLEKS                       R40 R3 K12 ["ButtonArea"]
     1500 GETTABLEKS                       R40 R40 K11 ["ActionSubText"]
     1502 GETTABLEKS                       R40 R40 K13 ["TextSize"]
     1504 SETTABLEKS                       R40 R39 K13 ["TextSize"]
     1506 CALL                             R37 2 1
     1507 SETTABLEKS                       R37 R36 K11 ["ActionSubText"]
     1509 CALL                             R33 3 1
     1510 JUMP                             ; [+1]
     1511 LOADNIL                          R33
     1512 SETTABLEKS                       R33 R32 K90 ["ActionSubTextArea"]
     1514 CALL                             R29 3 1
     1515 SETTABLEKS                       R29 R28 K86 ["Contents"]
     1517 CALL                             R25 3 -1
     1518 RETURN                           R25 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["TextService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["GuiService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K6 [script]
       15 LOADK                            R4 K7 ["UI"]
       16 NAMECALL                         R2 R2 K8 ["FindFirstAncestor"]
       18 CALL                             R2 2 1
       19 GETTABLEKS                       R2 R2 K9 ["Parent"]
       21 GETIMPORT                        R3 K11 [require]
       23 GETTABLEKS                       R4 R2 K9 ["Parent"]
       25 GETTABLEKS                       R4 R4 K12 ["Roact"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K11 [require]
       30 GETTABLEKS                       R5 R2 K7 ["UI"]
       32 GETTABLEKS                       R5 R5 K13 ["ContextServices"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R5 R4 K14 ["withContext"]
       37 GETIMPORT                        R6 K11 [require]
       39 GETTABLEKS                       R7 R2 K15 ["Resources"]
       41 CALL                             R6 1 1
       42 GETTABLEKS                       R7 R6 K16 ["LOCALIZATION_PROJECT_NAME"]
       44 GETIMPORT                        R8 K11 [require]
       46 GETTABLEKS                       R9 R2 K9 ["Parent"]
       48 GETTABLEKS                       R9 R9 K17 ["Cryo"]
       50 CALL                             R8 1 1
       51 GETIMPORT                        R9 K11 [require]
       53 GETTABLEKS                       R10 R2 K18 ["Util"]
       55 GETTABLEKS                       R10 R10 K19 ["GetTextSize"]
       57 CALL                             R9 1 1
       58 GETIMPORT                        R10 K11 [require]
       60 GETTABLEKS                       R11 R2 K18 ["Util"]
       62 GETTABLEKS                       R11 R11 K20 ["LayoutOrderIterator"]
       64 CALL                             R10 1 1
       65 GETIMPORT                        R11 K11 [require]
       67 GETTABLEKS                       R12 R2 K18 ["Util"]
       69 GETTABLEKS                       R12 R12 K21 ["StyleModifier"]
       71 CALL                             R11 1 1
       72 GETIMPORT                        R12 K11 [require]
       74 GETTABLEKS                       R13 R2 K18 ["Util"]
       76 GETTABLEKS                       R13 R13 K22 ["formatLocalDateTime"]
       78 CALL                             R12 1 1
       79 GETIMPORT                        R13 K11 [require]
       81 GETTABLEKS                       R14 R2 K23 ["RobloxAPI"]
       83 GETTABLEKS                       R14 R14 K24 ["Url"]
       85 CALL                             R13 1 1
       86 GETIMPORT                        R14 K11 [require]
       88 GETTABLEKS                       R15 R2 K25 ["Wrappers"]
       90 GETTABLEKS                       R15 R15 K26 ["withAbsoluteSize"]
       92 CALL                             R14 1 1
       93 GETIMPORT                        R15 K11 [require]
       95 GETTABLEKS                       R16 R2 K9 ["Parent"]
       97 GETTABLEKS                       R16 R16 K27 ["Dash"]
       99 CALL                             R15 1 1
      100 GETTABLEKS                       R16 R15 K28 ["join"]
      102 GETIMPORT                        R17 K11 [require]
      104 GETIMPORT                        R18 K6 [script]
      106 GETTABLEKS                       R18 R18 K9 ["Parent"]
      108 GETTABLEKS                       R18 R18 K29 ["AssetRender"]
      110 CALL                             R17 1 1
      111 GETIMPORT                        R18 K11 [require]
      113 GETIMPORT                        R19 K6 [script]
      115 GETTABLEKS                       R19 R19 K9 ["Parent"]
      117 GETTABLEKS                       R19 R19 K30 ["AssetPreviewDetails"]
      119 CALL                             R18 1 1
      120 GETIMPORT                        R19 K11 [require]
      122 GETTABLEKS                       R20 R2 K7 ["UI"]
      124 GETTABLEKS                       R20 R20 K31 ["Components"]
      126 GETTABLEKS                       R20 R20 K32 ["DEPRECATED_Button"]
      128 CALL                             R19 1 1
      129 GETIMPORT                        R20 K11 [require]
      131 GETTABLEKS                       R21 R2 K7 ["UI"]
      133 GETTABLEKS                       R21 R21 K31 ["Components"]
      135 GETTABLEKS                       R21 R21 K33 ["Container"]
      137 CALL                             R20 1 1
      138 GETIMPORT                        R21 K11 [require]
      140 GETTABLEKS                       R22 R2 K7 ["UI"]
      142 GETTABLEKS                       R22 R22 K31 ["Components"]
      144 GETTABLEKS                       R22 R22 K34 ["HoverArea"]
      146 CALL                             R21 1 1
      147 GETIMPORT                        R22 K11 [require]
      149 GETTABLEKS                       R23 R2 K7 ["UI"]
      151 GETTABLEKS                       R23 R23 K31 ["Components"]
      153 GETTABLEKS                       R23 R23 K35 ["Image"]
      155 CALL                             R22 1 1
      156 GETIMPORT                        R23 K11 [require]
      158 GETTABLEKS                       R24 R2 K7 ["UI"]
      160 GETTABLEKS                       R24 R24 K31 ["Components"]
      162 GETTABLEKS                       R24 R24 K36 ["LinkText"]
      164 CALL                             R23 1 1
      165 GETIMPORT                        R24 K11 [require]
      167 GETTABLEKS                       R25 R2 K7 ["UI"]
      169 GETTABLEKS                       R25 R25 K31 ["Components"]
      171 GETTABLEKS                       R25 R25 K37 ["Pane"]
      173 CALL                             R24 1 1
      174 GETIMPORT                        R25 K11 [require]
      176 GETTABLEKS                       R26 R2 K7 ["UI"]
      178 GETTABLEKS                       R26 R26 K31 ["Components"]
      180 GETTABLEKS                       R26 R26 K38 ["TextLabelWithRobloxLinks"]
      182 CALL                             R25 1 1
      183 GETIMPORT                        R26 K11 [require]
      185 GETTABLEKS                       R27 R2 K7 ["UI"]
      187 GETTABLEKS                       R27 R27 K31 ["Components"]
      189 GETTABLEKS                       R27 R27 K39 ["ScrollingFrame"]
      191 CALL                             R26 1 1
      192 GETIMPORT                        R27 K11 [require]
      194 GETTABLEKS                       R28 R2 K7 ["UI"]
      196 GETTABLEKS                       R28 R28 K31 ["Components"]
      198 GETTABLEKS                       R28 R28 K40 ["Separator"]
      200 CALL                             R27 1 1
      201 GETIMPORT                        R28 K11 [require]
      203 GETTABLEKS                       R29 R2 K7 ["UI"]
      205 GETTABLEKS                       R29 R29 K31 ["Components"]
      207 GETTABLEKS                       R29 R29 K41 ["TextLabel"]
      209 CALL                             R28 1 1
      210 GETIMPORT                        R29 K11 [require]
      212 GETTABLEKS                       R30 R2 K7 ["UI"]
      214 GETTABLEKS                       R30 R30 K31 ["Components"]
      216 GETTABLEKS                       R30 R30 K42 ["Tooltip"]
      218 CALL                             R29 1 1
      219 GETIMPORT                        R30 K11 [require]
      221 GETTABLEKS                       R31 R2 K7 ["UI"]
      223 GETTABLEKS                       R31 R31 K31 ["Components"]
      225 GETTABLEKS                       R31 R31 K43 ["TextWithLinks"]
      227 CALL                             R30 1 1
      228 GETIMPORT                        R31 K11 [require]
      230 GETTABLEKS                       R32 R2 K44 ["SharedFlags"]
      232 GETTABLEKS                       R32 R32 K45 ["getFFlagDFVideoStudioPreviewPermissionFix"]
      234 CALL                             R31 1 1
      235 GETIMPORT                        R32 K11 [require]
      237 GETTABLEKS                       R33 R2 K46 ["TestHelpers"]
      239 GETTABLEKS                       R33 R33 K47 ["isTestEnvironment"]
      241 CALL                             R32 1 1
      242 GETIMPORT                        R33 K11 [require]
      244 GETTABLEKS                       R34 R2 K44 ["SharedFlags"]
      246 GETTABLEKS                       R34 R34 K48 ["getFFlagDevFrameworkFixMissingKeyErrors"]
      248 CALL                             R33 1 1
      249 CALL                             R33 0 1
      250 GETTABLEKS                       R34 R3 K49 ["PureComponent"]
      252 LOADK                            R36 K50 ["AssetPreview"]
      253 NAMECALL                         R34 R34 K51 ["extend"]
      255 CALL                             R34 2 1
      256 DUPCLOSURE                       R35 K52 [PROTO_12]
      257 CAPTURE                          VAL R3
      258 SETTABLEKS                       R35 R34 K53 ["init"]
      260 DUPCLOSURE                       R35 K54 [PROTO_14]
      261 CAPTURE                          VAL R12
      262 SETTABLEKS                       R35 R34 K55 ["formatLocalDateTimeForAsset"]
      264 DUPCLOSURE                       R35 K56 [PROTO_17]
      265 CAPTURE                          VAL R31
      266 CAPTURE                          VAL R7
      267 CAPTURE                          VAL R32
      268 SETTABLEKS                       R35 R34 K57 ["updateAssetInfoRows"]
      270 DUPCLOSURE                       R35 K58 [PROTO_18]
      271 SETTABLEKS                       R35 R34 K59 ["didMount"]
      273 DUPCLOSURE                       R35 K60 [PROTO_19]
      274 SETTABLEKS                       R35 R34 K61 ["willUnmount"]
      276 DUPCLOSURE                       R35 K62 [PROTO_20]
      277 CAPTURE                          VAL R3
      278 SETTABLEKS                       R35 R34 K63 ["didUpdate"]
      280 DUPCLOSURE                       R35 K64 [PROTO_22]
      281 CAPTURE                          VAL R8
      282 CAPTURE                          VAL R0
      283 CAPTURE                          VAL R3
      284 CAPTURE                          VAL R23
      285 CAPTURE                          VAL R28
      286 CAPTURE                          VAL R20
      287 CAPTURE                          VAL R27
      288 DUPCLOSURE                       R36 K65 [PROTO_27]
      289 CAPTURE                          VAL R9
      290 CAPTURE                          VAL R8
      291 CAPTURE                          VAL R7
      292 CAPTURE                          VAL R10
      293 CAPTURE                          VAL R3
      294 CAPTURE                          VAL R24
      295 CAPTURE                          VAL R16
      296 CAPTURE                          VAL R22
      297 CAPTURE                          VAL R20
      298 CAPTURE                          VAL R26
      299 CAPTURE                          VAL R28
      300 CAPTURE                          VAL R30
      301 CAPTURE                          VAL R1
      302 CAPTURE                          VAL R13
      303 CAPTURE                          VAL R29
      304 CAPTURE                          VAL R21
      305 CAPTURE                          VAL R17
      306 CAPTURE                          VAL R18
      307 CAPTURE                          VAL R25
      308 CAPTURE                          VAL R33
      309 CAPTURE                          VAL R0
      310 CAPTURE                          VAL R23
      311 CAPTURE                          VAL R27
      312 CAPTURE                          VAL R35
      313 CAPTURE                          VAL R19
      314 CAPTURE                          VAL R11
      315 SETTABLEKS                       R36 R34 K66 ["render"]
      317 MOVE                             R36 R5
      318 DUPTABLE                         R37 K70 [{"Analytics", "Localization", "Stylizer"}]
      319 GETTABLEKS                       R38 R4 K67 ["Analytics"]
      321 SETTABLEKS                       R38 R37 K67 ["Analytics"]
      323 GETTABLEKS                       R38 R4 K68 ["Localization"]
      325 SETTABLEKS                       R38 R37 K68 ["Localization"]
      327 GETTABLEKS                       R38 R4 K69 ["Stylizer"]
      329 SETTABLEKS                       R38 R37 K69 ["Stylizer"]
      331 CALL                             R36 1 1
      332 MOVE                             R37 R34
      333 CALL                             R36 1 1
      334 MOVE                             R34 R36
      335 MOVE                             R36 R14
      336 MOVE                             R37 R34
      337 CALL                             R36 1 -1
      338 RETURN                           R36 -1
