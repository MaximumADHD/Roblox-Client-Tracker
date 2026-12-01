PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+1]
        3 RETURN                           R0 1
        4 GETIMPORT                        R1 K2 [utf8.offset]
        6 MOVE                             R2 R0
        7 LOADN                            R3 20
        8 CALL                             R1 2 1
        9 JUMPIFNOT                        R1 ; [+9]
       10 LOADN                            R4 1
       11 SUBK                             R5 R1 K3 [1]
       12 FASTCALL3                        STRING_SUB R0 R4 R5
       14 MOVE                             R3 R0
       15 GETIMPORT                        R2 K6 [string.sub]
       17 CALL                             R2 3 1
       18 RETURN                           R2 1
       19 MOVE                             R2 R0
       20 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 GETUPVAL                         R0 1
        5 LOADK                            R1 K1 [""]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_2:
        0 FASTCALL1                        TOSTRING R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [tostring]
        4 CALL                             R2 1 1
        5 GETUPVAL                         R3 0
        6 SETTABLEKS                       R2 R3 K2 ["current"]
        8 GETUPVAL                         R3 1
        9 SETTABLEKS                       R2 R3 K2 ["current"]
       11 GETUPVAL                         R3 2
       12 GETUPVAL                         R4 3
       13 LOADK                            R6 K3 ["InfoText"]
       14 JUMPIFNOTEQKS                    R1 K4 ["Head"] ; [+3]
       16 LOADK                            R7 K5 ["AssetIdSwappedToHeadId"]
       17 JUMP                             ; [+1]
       18 LOADK                            R7 K6 ["AssetIdSwappedToAnimationId"]
       19 NAMECALL                         R4 R4 K7 ["getText"]
       21 CALL                             R4 3 -1
       22 CALL                             R3 -1 0
       23 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+19]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["current"]
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K1 ["value"]
        9 FASTCALL1                        TOSTRING R2 ; [+2]
       10 GETIMPORT                        R1 K3 [tostring]
       12 CALL                             R1 1 1
       13 JUMPIFEQ                         R0 R1 ; [+8]
       15 GETUPVAL                         R0 1
       16 LOADNIL                          R1
       17 SETTABLEKS                       R1 R0 K0 ["current"]
       19 GETUPVAL                         R0 3
       20 LOADK                            R1 K4 [""]
       21 CALL                             R0 1 0
       22 GETUPVAL                         R0 4
       23 JUMPIFEQKS                       R0 K4 [""] ; [+2]
       25 RETURN                           R0 0
       26 GETUPVAL                         R0 2
       27 GETTABLEKS                       R0 R0 K1 ["value"]
       29 GETUPVAL                         R1 5
       30 GETTABLEKS                       R1 R1 K5 ["INVALID_ASSETID"]
       32 JUMPIFNOTEQ                      R0 R1 ; [+5]
       34 GETUPVAL                         R0 6
       35 JUMPIFNOTEQKNIL                  R0 ; [+2]
       37 RETURN                           R0 0
       38 GETUPVAL                         R1 7
       39 CALL                             R1 0 1
       40 JUMPIFNOT                        R1 ; [+10]
       41 GETUPVAL                         R1 2
       42 GETTABLEKS                       R1 R1 K1 ["value"]
       44 GETUPVAL                         R2 5
       45 GETTABLEKS                       R2 R2 K5 ["INVALID_ASSETID"]
       47 JUMPIFNOTEQ                      R1 R2 ; [+3]
       49 LOADK                            R0 K4 [""]
       50 JUMP                             ; [+7]
       51 GETUPVAL                         R1 2
       52 GETTABLEKS                       R1 R1 K1 ["value"]
       54 FASTCALL1                        TOSTRING R1 ; [+2]
       55 GETIMPORT                        R0 K3 [tostring]
       57 CALL                             R0 1 1
       58 GETUPVAL                         R1 8
       59 SETTABLEKS                       R0 R1 K0 ["current"]
       61 GETUPVAL                         R1 9
       62 MOVE                             R2 R0
       63 CALL                             R1 1 0
       64 RETURN                           R0 0

PROTO_4:
        0 LOADB                            R1 0
        1 FASTCALL1                        TYPEOF R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [typeof]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+18]
        8 MOVE                             R2 R0
        9 LOADNIL                          R3
       10 LOADNIL                          R4
       11 FORGPREP                         R2
       12 GETIMPORT                        R7 K6 [Enum.AssetType.Head]
       14 JUMPIFEQ                         R6 R7 ; [+5]
       16 GETIMPORT                        R7 K8 [Enum.AssetType.DynamicHead]
       18 JUMPIFNOTEQ                      R6 R7 ; [+3]
       20 LOADB                            R1 1
       21 JUMP                             ; [+12]
       22 FORGLOOP                         R2 2 ; [-11]
       24 JUMP                             ; [+9]
       25 GETIMPORT                        R2 K6 [Enum.AssetType.Head]
       27 JUMPIFEQ                         R0 R2 ; [+5]
       29 GETIMPORT                        R2 K8 [Enum.AssetType.DynamicHead]
       31 JUMPIFNOTEQ                      R0 R2 ; [+2]
       33 LOADB                            R1 1
       34 JUMPIFNOT                        R1 ; [+49]
       35 GETUPVAL                         R2 0
       36 GETTABLEKS                       R2 R2 K9 ["settings"]
       38 JUMPIFNOTEQKNIL                  R2 ; [+2]
       40 LOADB                            R4 0 +1
       41 LOADB                            R4 1
       42 FASTCALL2K                       ASSERT R4 K10 ; [+4]
       44 LOADK                            R5 K10 ["Settings must not be nil in AvatarSettingsContext"]
       45 GETIMPORT                        R3 K12 [assert]
       47 CALL                             R3 2 0
       48 GETTABLEKS                       R3 R2 K13 ["bodySettings"]
       50 JUMPIFNOTEQKNIL                  R3 ; [+2]
       52 LOADB                            R5 0 +1
       53 LOADB                            R5 1
       54 FASTCALL2K                       ASSERT R5 K14 ; [+4]
       56 LOADK                            R6 K14 ["bodySettings must not be nil"]
       57 GETIMPORT                        R4 K12 [assert]
       59 CALL                             R4 2 0
       60 GETTABLEKS                       R4 R3 K15 ["bodyAppearanceCustomPartsMood"]
       62 GETTABLEKS                       R5 R4 K16 ["enabled"]
       64 GETTABLEKS                       R5 R5 K17 ["set"]
       66 LOADB                            R6 0
       67 CALL                             R5 1 0
       68 GETTABLEKS                       R5 R3 K18 ["bodyAppearanceCustomPartsEyebrow"]
       70 GETTABLEKS                       R6 R5 K16 ["enabled"]
       72 GETTABLEKS                       R6 R6 K17 ["set"]
       74 LOADB                            R7 0
       75 CALL                             R6 1 0
       76 GETTABLEKS                       R6 R3 K19 ["bodyAppearanceCustomPartsEyelash"]
       78 GETTABLEKS                       R7 R6 K16 ["enabled"]
       80 GETTABLEKS                       R7 R7 K17 ["set"]
       82 LOADB                            R8 0
       83 CALL                             R7 1 0
       84 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["value"]
        3 NOT                              R0 R1
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["onToggle"]
        7 JUMPIFNOT                        R1 ; [+5]
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K1 ["onToggle"]
       11 MOVE                             R2 R0
       12 CALL                             R1 1 0
       13 GETUPVAL                         R1 0
       14 GETTABLEKS                       R1 R1 K2 ["set"]
       16 MOVE                             R2 R0
       17 CALL                             R1 1 0
       18 JUMPIF                           R0 ; [+5]
       19 GETUPVAL                         R1 2
       20 GETUPVAL                         R2 1
       21 GETTABLEKS                       R2 R2 K3 ["expectedAssetType"]
       23 CALL                             R1 1 0
       24 GETUPVAL                         R1 1
       25 GETTABLEKS                       R1 R1 K4 ["assetCannotBeEmpty"]
       27 JUMPIFNOT                        R1 ; [+56]
       28 JUMPIFNOT                        R0 ; [+21]
       29 GETUPVAL                         R1 3
       30 JUMPIFEQKS                       R1 K5 [""] ; [+4]
       32 GETUPVAL                         R1 3
       33 JUMPIFNOTEQKS                    R1 K6 ["0"] ; [+50]
       35 GETUPVAL                         R1 4
       36 GETUPVAL                         R2 5
       37 LOADK                            R4 K7 ["ErrorText"]
       38 GETUPVAL                         R6 6
       39 CALL                             R6 0 1
       40 JUMPIFNOT                        R6 ; [+2]
       41 LOADK                            R5 K8 ["AssetIdEmpty"]
       42 JUMP                             ; [+1]
       43 LOADK                            R5 K9 ["AssetDoesNotExist"]
       44 NAMECALL                         R2 R2 K10 ["getText"]
       46 CALL                             R2 3 -1
       47 CALL                             R1 -1 0
       48 RETURN                           R0 0
       49 RETURN                           R0 0
       50 GETUPVAL                         R1 7
       51 GETUPVAL                         R2 3
       52 CALL                             R1 1 1
       53 JUMPIF                           R1 ; [+1]
       54 RETURN                           R0 0
       55 GETUPVAL                         R1 8
       56 GETUPVAL                         R2 3
       57 GETUPVAL                         R3 9
       58 GETUPVAL                         R4 10
       59 GETTABLEKS                       R4 R4 K2 ["set"]
       61 GETUPVAL                         R5 11
       62 GETUPVAL                         R6 4
       63 MOVE                             R7 R0
       64 GETUPVAL                         R8 12
       65 GETUPVAL                         R9 13
       66 GETUPVAL                         R10 14
       67 GETUPVAL                         R11 15
       68 GETUPVAL                         R12 1
       69 GETTABLEKS                       R12 R12 K11 ["assetIdSetting"]
       71 LOADB                            R13 0
       72 GETUPVAL                         R14 5
       73 GETUPVAL                         R15 1
       74 GETTABLEKS                       R15 R15 K3 ["expectedAssetType"]
       76 GETUPVAL                         R16 1
       77 GETTABLEKS                       R16 R16 K4 ["assetCannotBeEmpty"]
       79 GETUPVAL                         R17 1
       80 GETTABLEKS                       R17 R17 K12 ["animationType"]
       82 GETUPVAL                         R18 16
       83 CALL                             R1 17 0
       84 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+3]
        3 GETUPVAL                         R1 1
        4 CALL                             R1 0 1
        5 JUMPIFNOT                        R1 ; [+3]
        6 JUMPIFNOTEQKNIL                  R0 ; [+2]
        8 RETURN                           R0 0
        9 MOVE                             R1 R0
       10 GETUPVAL                         R2 0
       11 CALL                             R2 0 1
       12 JUMPIF                           R2 ; [+2]
       13 MOVE                             R0 R1
       14 JUMP                             ; [+17]
       15 GETIMPORT                        R2 K2 [utf8.offset]
       17 MOVE                             R3 R1
       18 LOADN                            R4 20
       19 CALL                             R2 2 1
       20 JUMPIFNOT                        R2 ; [+10]
       21 LOADN                            R5 1
       22 SUBK                             R6 R2 K3 [1]
       23 FASTCALL3                        STRING_SUB R1 R5 R6
       25 MOVE                             R4 R1
       26 GETIMPORT                        R3 K6 [string.sub]
       28 CALL                             R3 3 1
       29 MOVE                             R0 R3
       30 JUMP                             ; [+1]
       31 MOVE                             R0 R1
       32 GETUPVAL                         R1 2
       33 MOVE                             R2 R0
       34 CALL                             R1 1 1
       35 JUMPIF                           R1 ; [+11]
       36 GETUPVAL                         R1 3
       37 GETUPVAL                         R3 1
       38 CALL                             R3 0 1
       39 JUMPIFNOT                        R3 ; [+4]
       40 GETUPVAL                         R2 4
       41 GETTABLEKS                       R2 R2 K7 ["current"]
       43 JUMP                             ; [+1]
       44 MOVE                             R2 R0
       45 CALL                             R1 1 0
       46 RETURN                           R0 0
       47 GETUPVAL                         R1 5
       48 CALL                             R1 0 1
       49 JUMPIFNOT                        R1 ; [+17]
       50 GETUPVAL                         R1 6
       51 GETTABLEKS                       R1 R1 K7 ["current"]
       53 JUMPIFNOTEQ                      R0 R1 ; [+6]
       55 GETUPVAL                         R1 7
       56 GETTABLEKS                       R1 R1 K8 ["value"]
       58 JUMPIFNOT                        R1 ; [+1]
       59 RETURN                           R0 0
       60 GETUPVAL                         R1 6
       61 LOADNIL                          R2
       62 SETTABLEKS                       R2 R1 K7 ["current"]
       64 GETUPVAL                         R1 8
       65 LOADK                            R2 K9 [""]
       66 CALL                             R1 1 0
       67 JUMPIFNOTEQKS                    R0 K10 ["0"] ; [+2]
       69 LOADK                            R0 K9 [""]
       70 GETUPVAL                         R1 4
       71 SETTABLEKS                       R0 R1 K7 ["current"]
       73 JUMPIFNOTEQKS                    R0 K9 [""] ; [+6]
       75 GETUPVAL                         R1 9
       76 GETUPVAL                         R2 10
       77 GETTABLEKS                       R2 R2 K11 ["expectedAssetType"]
       79 CALL                             R1 1 0
       80 GETUPVAL                         R1 3
       81 MOVE                             R2 R0
       82 CALL                             R1 1 0
       83 GETUPVAL                         R1 11
       84 MOVE                             R2 R0
       85 GETUPVAL                         R3 3
       86 GETUPVAL                         R4 12
       87 GETTABLEKS                       R4 R4 K12 ["set"]
       89 GETUPVAL                         R5 13
       90 GETUPVAL                         R6 14
       91 GETUPVAL                         R7 7
       92 GETTABLEKS                       R7 R7 K8 ["value"]
       94 GETUPVAL                         R8 15
       95 GETUPVAL                         R9 16
       96 GETUPVAL                         R10 17
       97 GETUPVAL                         R11 18
       98 GETUPVAL                         R12 10
       99 GETTABLEKS                       R12 R12 K13 ["assetIdSetting"]
      101 LOADB                            R13 1
      102 GETUPVAL                         R14 19
      103 GETUPVAL                         R15 10
      104 GETTABLEKS                       R15 R15 K11 ["expectedAssetType"]
      106 GETUPVAL                         R16 10
      107 GETTABLEKS                       R16 R16 K14 ["assetCannotBeEmpty"]
      109 GETUPVAL                         R17 10
      110 GETTABLEKS                       R17 R17 K15 ["animationType"]
      112 GETUPVAL                         R18 20
      113 CALL                             R1 17 0
      114 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 CALL                             R3 0 1
        3 JUMPIF                           R3 ; [+2]
        4 MOVE                             R2 R0
        5 JUMP                             ; [+17]
        6 GETIMPORT                        R3 K2 [utf8.offset]
        8 MOVE                             R4 R0
        9 LOADN                            R5 20
       10 CALL                             R3 2 1
       11 JUMPIFNOT                        R3 ; [+10]
       12 LOADN                            R6 1
       13 SUBK                             R7 R3 K3 [1]
       14 FASTCALL3                        STRING_SUB R0 R6 R7
       16 MOVE                             R5 R0
       17 GETIMPORT                        R4 K6 [string.sub]
       19 CALL                             R4 3 1
       20 MOVE                             R2 R4
       21 JUMP                             ; [+1]
       22 MOVE                             R2 R0
       23 CALL                             R1 1 0
       24 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 CALL                             R3 0 1
        3 JUMPIF                           R3 ; [+2]
        4 MOVE                             R2 R0
        5 JUMP                             ; [+17]
        6 GETIMPORT                        R3 K2 [utf8.offset]
        8 MOVE                             R4 R0
        9 LOADN                            R5 20
       10 CALL                             R3 2 1
       11 JUMPIFNOT                        R3 ; [+10]
       12 LOADN                            R6 1
       13 SUBK                             R7 R3 K3 [1]
       14 FASTCALL3                        STRING_SUB R0 R6 R7
       16 MOVE                             R5 R0
       17 GETIMPORT                        R4 K6 [string.sub]
       19 CALL                             R4 3 1
       20 MOVE                             R2 R4
       21 JUMP                             ; [+1]
       22 MOVE                             R2 R0
       23 CALL                             R1 1 1
       24 JUMPIFNOT                        R1 ; [+2]
       25 LOADB                            R1 1
       26 RETURN                           R1 1
       27 LOADB                            R1 0
       28 GETUPVAL                         R2 2
       29 LOADK                            R4 K7 ["General"]
       30 LOADK                            R5 K8 ["InvalidInput"]
       31 NAMECALL                         R2 R2 K9 ["getText"]
       33 CALL                             R2 3 -1
       34 RETURN                           R1 -1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 CALL                             R2 0 1
        6 GETTABLEKS                       R3 R0 K1 ["assetIdSetting"]
        8 GETTABLEKS                       R3 R3 K2 ["assetId"]
       10 GETTABLEKS                       R4 R0 K1 ["assetIdSetting"]
       12 GETTABLEKS                       R4 R4 K3 ["enabled"]
       14 GETUPVAL                         R5 2
       15 GETTABLEKS                       R5 R5 K4 ["useState"]
       17 GETTABLEKS                       R7 R3 K5 ["value"]
       19 JUMPIFNOTEQKN                    R7 K6 [0] ; [+3]
       21 LOADK                            R6 K7 [""]
       22 JUMP                             ; [+6]
       23 GETTABLEKS                       R7 R3 K5 ["value"]
       25 FASTCALL1                        TOSTRING R7 ; [+2]
       26 GETIMPORT                        R6 K9 [tostring]
       28 CALL                             R6 1 1
       29 CALL                             R5 1 2
       30 GETUPVAL                         R7 2
       31 GETTABLEKS                       R7 R7 K4 ["useState"]
       33 LOADK                            R8 K7 [""]
       34 CALL                             R7 1 2
       35 GETUPVAL                         R9 2
       36 GETTABLEKS                       R9 R9 K4 ["useState"]
       38 LOADK                            R10 K7 [""]
       39 CALL                             R9 1 2
       40 GETUPVAL                         R11 2
       41 GETTABLEKS                       R11 R11 K10 ["useRef"]
       43 LOADNIL                          R12
       44 CALL                             R11 1 1
       45 GETUPVAL                         R12 2
       46 GETTABLEKS                       R12 R12 K10 ["useRef"]
       48 MOVE                             R13 R5
       49 CALL                             R12 1 1
       50 GETUPVAL                         R13 2
       51 GETTABLEKS                       R13 R13 K11 ["useContext"]
       53 GETUPVAL                         R14 3
       54 CALL                             R13 1 1
       55 GETTABLEKS                       R16 R13 K12 ["default"]
       57 JUMPIFEQKB                       R16 FALSE ; [+2]
       59 LOADB                            R15 0 +1
       60 LOADB                            R15 1
       61 FASTCALL2K                       ASSERT R15 K13 ; [+4]
       63 LOADK                            R16 K13 ["Non-default MarketplaceServiceContext expected"]
       64 GETIMPORT                        R14 K15 [assert]
       66 CALL                             R14 2 0
       67 GETUPVAL                         R14 2
       68 GETTABLEKS                       R14 R14 K11 ["useContext"]
       70 GETUPVAL                         R15 4
       71 CALL                             R14 1 1
       72 GETTABLEKS                       R17 R14 K12 ["default"]
       74 JUMPIFEQKB                       R17 FALSE ; [+2]
       76 LOADB                            R16 0 +1
       77 LOADB                            R16 1
       78 FASTCALL2K                       ASSERT R16 K16 ; [+4]
       80 LOADK                            R17 K16 ["Non-default LoadAnimationContext expected"]
       81 GETIMPORT                        R15 K15 [assert]
       83 CALL                             R15 2 0
       84 GETUPVAL                         R15 2
       85 GETTABLEKS                       R15 R15 K11 ["useContext"]
       87 GETUPVAL                         R16 5
       88 CALL                             R15 1 1
       89 GETTABLEKS                       R18 R15 K12 ["default"]
       91 JUMPIFEQKB                       R18 FALSE ; [+2]
       93 LOADB                            R17 0 +1
       94 LOADB                            R17 1
       95 FASTCALL2K                       ASSERT R17 K17 ; [+4]
       97 LOADK                            R18 K17 ["Non-default AssetServiceContext expected"]
       98 GETIMPORT                        R16 K15 [assert]
      100 CALL                             R16 2 0
      101 GETUPVAL                         R16 2
      102 GETTABLEKS                       R16 R16 K11 ["useContext"]
      104 GETUPVAL                         R17 6
      105 CALL                             R16 1 1
      106 GETTABLEKS                       R19 R16 K18 ["settings"]
      108 JUMPIFNOTEQKNIL                  R19 ; [+2]
      110 LOADB                            R18 0 +1
      111 LOADB                            R18 1
      112 FASTCALL2K                       ASSERT R18 K19 ; [+4]
      114 LOADK                            R19 K19 ["Settings must not be nil in AvatarSettingsContext"]
      115 GETIMPORT                        R17 K15 [assert]
      117 CALL                             R17 2 0
      118 GETTABLEKS                       R17 R0 K20 ["r15Only"]
      120 JUMPIFNOT                        R17 ; [+14]
      121 GETTABLEKS                       R18 R16 K18 ["settings"]
      123 GETTABLEKS                       R18 R18 K21 ["navigationBarSettings"]
      125 GETTABLEKS                       R18 R18 K22 ["avatarType"]
      127 GETTABLEKS                       R18 R18 K5 ["value"]
      129 GETIMPORT                        R19 K26 [Enum.GameAvatarType.PlayerChoice]
      131 JUMPIFEQ                         R18 R19 ; [+2]
      133 LOADB                            R17 0 +1
      134 LOADB                            R17 1
      135 NEWCLOSURE                       R18 P0
      136 CAPTURE                          VAL R11
      137 CAPTURE                          VAL R10
      138 NEWCLOSURE                       R19 P1
      139 CAPTURE                          VAL R11
      140 CAPTURE                          VAL R12
      141 CAPTURE                          VAL R10
      142 CAPTURE                          VAL R1
      143 GETUPVAL                         R20 2
      144 GETTABLEKS                       R20 R20 K27 ["useEffect"]
      146 NEWCLOSURE                       R21 P2
      147 CAPTURE                          UPVAL U7
      148 CAPTURE                          VAL R11
      149 CAPTURE                          VAL R3
      150 CAPTURE                          VAL R10
      151 CAPTURE                          VAL R7
      152 CAPTURE                          UPVAL U8
      153 CAPTURE                          VAL R5
      154 CAPTURE                          UPVAL U9
      155 CAPTURE                          VAL R12
      156 CAPTURE                          VAL R6
      157 NEWTABLE                         R22 0 1
      159 GETTABLEKS                       R23 R3 K5 ["value"]
      161 SETLIST                          R22 R23 1 [1]
      163 CALL                             R20 2 0
      164 NEWCLOSURE                       R20 P3
      165 CAPTURE                          VAL R16
      166 NEWCLOSURE                       R21 P4
      167 CAPTURE                          VAL R4
      168 CAPTURE                          VAL R0
      169 CAPTURE                          VAL R20
      170 CAPTURE                          VAL R5
      171 CAPTURE                          VAL R8
      172 CAPTURE                          VAL R1
      173 CAPTURE                          UPVAL U10
      174 CAPTURE                          UPVAL U11
      175 CAPTURE                          UPVAL U12
      176 CAPTURE                          VAL R6
      177 CAPTURE                          VAL R3
      178 CAPTURE                          VAL R7
      179 CAPTURE                          VAL R13
      180 CAPTURE                          VAL R14
      181 CAPTURE                          VAL R15
      182 CAPTURE                          VAL R16
      183 CAPTURE                          VAL R19
      184 NEWCLOSURE                       R22 P5
      185 CAPTURE                          UPVAL U13
      186 CAPTURE                          UPVAL U9
      187 CAPTURE                          UPVAL U11
      188 CAPTURE                          VAL R6
      189 CAPTURE                          VAL R12
      190 CAPTURE                          UPVAL U7
      191 CAPTURE                          VAL R11
      192 CAPTURE                          VAL R4
      193 CAPTURE                          VAL R10
      194 CAPTURE                          VAL R20
      195 CAPTURE                          VAL R0
      196 CAPTURE                          UPVAL U12
      197 CAPTURE                          VAL R3
      198 CAPTURE                          VAL R7
      199 CAPTURE                          VAL R8
      200 CAPTURE                          VAL R13
      201 CAPTURE                          VAL R14
      202 CAPTURE                          VAL R15
      203 CAPTURE                          VAL R16
      204 CAPTURE                          VAL R1
      205 CAPTURE                          VAL R19
      206 GETUPVAL                         R23 14
      207 GETUPVAL                         R24 15
      208 NEWTABLE                         R25 4 0
      210 GETUPVAL                         R26 2
      211 GETTABLEKS                       R26 R26 K28 ["Tag"]
      213 GETUPVAL                         R28 16
      214 CALL                             R28 0 1
      215 JUMPIF                           R28 ; [+3]
      216 GETUPVAL                         R28 7
      217 CALL                             R28 0 1
      218 JUMPIFNOT                        R28 ; [+2]
      219 LOADK                            R27 K29 ["X-RowS X-Top X-Left"]
      220 JUMP                             ; [+1]
      221 LOADK                            R27 K30 ["X-RowS X-Middle X-Left"]
      222 SETTABLE                         R27 R25 R26
      223 GETIMPORT                        R26 K33 [UDim2.fromOffset]
      225 LOADN                            R27 0
      226 GETUPVAL                         R28 8
      227 GETTABLEKS                       R28 R28 K34 ["STANDARD_HEIGHT"]
      229 CALL                             R26 2 1
      230 SETTABLEKS                       R26 R25 K35 ["Size"]
      232 GETIMPORT                        R26 K38 [Enum.AutomaticSize.XY]
      234 SETTABLEKS                       R26 R25 K36 ["AutomaticSize"]
      236 DUPTABLE                         R26 K42 [{"Checkbox", "TextInput", "Warning"}]
      237 GETUPVAL                         R27 14
      238 GETUPVAL                         R28 17
      239 DUPTABLE                         R29 K46 [{"LayoutOrder", "Checked", "OnClick"}]
      240 MOVE                             R30 R2
      241 CALL                             R30 0 1
      242 SETTABLEKS                       R30 R29 K43 ["LayoutOrder"]
      244 GETTABLEKS                       R30 R4 K5 ["value"]
      246 SETTABLEKS                       R30 R29 K44 ["Checked"]
      248 SETTABLEKS                       R21 R29 K45 ["OnClick"]
      250 CALL                             R27 2 1
      251 SETTABLEKS                       R27 R26 K39 ["Checkbox"]
      253 GETUPVAL                         R27 14
      254 GETUPVAL                         R28 18
      255 DUPTABLE                         R29 K56 [{"LayoutOrder", "Size", "PlaceholderText", "Text", "ErrorText", "BottomText", "Height", "OnFocusLost", "OnFormatText", "OnTextChanged", "OnValidateText"}]
      256 MOVE                             R30 R2
      257 CALL                             R30 0 1
      258 SETTABLEKS                       R30 R29 K43 ["LayoutOrder"]
      260 GETIMPORT                        R30 K33 [UDim2.fromOffset]
      262 LOADN                            R31 202
      263 LOADN                            R32 0
      264 CALL                             R30 2 1
      265 SETTABLEKS                       R30 R29 K35 ["Size"]
      267 LOADK                            R32 K57 ["General"]
      268 LOADK                            R33 K58 ["AssetID"]
      269 NAMECALL                         R30 R1 K59 ["getText"]
      271 CALL                             R30 3 1
      272 SETTABLEKS                       R30 R29 K47 ["PlaceholderText"]
      274 GETTABLEKS                       R31 R3 K5 ["value"]
      276 GETUPVAL                         R32 8
      277 GETTABLEKS                       R32 R32 K60 ["INVALID_ASSETID"]
      279 JUMPIFNOTEQ                      R31 R32 ; [+5]
      281 JUMPIFNOTEQKS                    R5 K61 ["0"] ; [+3]
      283 LOADNIL                          R30
      284 JUMP                             ; [+1]
      285 MOVE                             R30 R5
      286 SETTABLEKS                       R30 R29 K48 ["Text"]
      288 GETUPVAL                         R31 7
      289 CALL                             R31 0 1
      290 JUMPIFNOT                        R31 ; [+4]
      291 JUMPIFNOTEQKS                    R7 K7 [""] ; [+3]
      293 LOADNIL                          R30
      294 JUMP                             ; [+1]
      295 MOVE                             R30 R7
      296 SETTABLEKS                       R30 R29 K49 ["ErrorText"]
      298 GETUPVAL                         R31 7
      299 CALL                             R31 0 1
      300 JUMPIFNOT                        R31 ; [+4]
      301 JUMPIFEQKS                       R9 K7 [""] ; [+3]
      303 MOVE                             R30 R9
      304 JUMP                             ; [+1]
      305 LOADNIL                          R30
      306 SETTABLEKS                       R30 R29 K50 ["BottomText"]
      308 GETUPVAL                         R30 8
      309 GETTABLEKS                       R30 R30 K34 ["STANDARD_HEIGHT"]
      311 SETTABLEKS                       R30 R29 K51 ["Height"]
      313 SETTABLEKS                       R22 R29 K52 ["OnFocusLost"]
      315 GETUPVAL                         R31 13
      316 CALL                             R31 0 1
      317 JUMPIFNOT                        R31 ; [+2]
      318 GETUPVAL                         R30 19
      319 JUMP                             ; [+1]
      320 LOADNIL                          R30
      321 SETTABLEKS                       R30 R29 K53 ["OnFormatText"]
      323 GETUPVAL                         R31 13
      324 CALL                             R31 0 1
      325 JUMPIFNOT                        R31 ; [+4]
      326 NEWCLOSURE                       R30 P6
      327 CAPTURE                          VAL R6
      328 CAPTURE                          UPVAL U13
      329 JUMP                             ; [+1]
      330 MOVE                             R30 R6
      331 SETTABLEKS                       R30 R29 K54 ["OnTextChanged"]
      333 NEWCLOSURE                       R30 P7
      334 CAPTURE                          UPVAL U11
      335 CAPTURE                          UPVAL U13
      336 CAPTURE                          VAL R1
      337 SETTABLEKS                       R30 R29 K55 ["OnValidateText"]
      339 CALL                             R27 2 1
      340 SETTABLEKS                       R27 R26 K40 ["TextInput"]
      342 MOVE                             R27 R17
      343 JUMPIFNOT                        R27 ; [+28]
      344 GETUPVAL                         R27 14
      345 LOADK                            R28 K62 ["ImageLabel"]
      346 NEWTABLE                         R29 2 0
      348 GETUPVAL                         R30 2
      349 GETTABLEKS                       R30 R30 K28 ["Tag"]
      351 LOADK                            R31 K63 ["Component-WarningIcon AssetIdSelector"]
      352 SETTABLE                         R31 R29 R30
      353 MOVE                             R30 R2
      354 CALL                             R30 0 1
      355 SETTABLEKS                       R30 R29 K43 ["LayoutOrder"]
      357 DUPTABLE                         R30 K65 [{"WarningMessage"}]
      358 GETUPVAL                         R31 14
      359 GETUPVAL                         R32 20
      360 DUPTABLE                         R33 K66 [{"Text"}]
      361 LOADK                            R36 K57 ["General"]
      362 LOADK                            R37 K67 ["R15AndR6SectionWarningText"]
      363 NAMECALL                         R34 R1 K59 ["getText"]
      365 CALL                             R34 3 1
      366 SETTABLEKS                       R34 R33 K48 ["Text"]
      368 CALL                             R31 2 1
      369 SETTABLEKS                       R31 R30 K64 ["WarningMessage"]
      371 CALL                             R27 3 1
      372 SETTABLEKS                       R27 R26 K41 ["Warning"]
      374 CALL                             R23 3 -1
      375 RETURN                           R23 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Components"]
       13 GETTABLEKS                       R2 R2 K8 ["Contexts"]
       15 GETTABLEKS                       R2 R2 K9 ["AssetServiceContext"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K5 [require]
       20 GETTABLEKS                       R3 R0 K6 ["Src"]
       22 GETTABLEKS                       R3 R3 K7 ["Components"]
       24 GETTABLEKS                       R3 R3 K8 ["Contexts"]
       26 GETTABLEKS                       R3 R3 K10 ["AvatarSettingsContext"]
       28 CALL                             R2 1 1
       29 GETIMPORT                        R3 K5 [require]
       31 GETTABLEKS                       R4 R0 K6 ["Src"]
       33 GETTABLEKS                       R4 R4 K11 ["Util"]
       35 GETTABLEKS                       R4 R4 K12 ["AvatarSettingsProviderTypes"]
       37 CALL                             R3 1 1
       38 GETIMPORT                        R4 K5 [require]
       40 GETTABLEKS                       R5 R0 K6 ["Src"]
       42 GETTABLEKS                       R5 R5 K11 ["Util"]
       44 GETTABLEKS                       R5 R5 K13 ["Constants"]
       46 CALL                             R4 1 1
       47 GETIMPORT                        R5 K5 [require]
       49 GETTABLEKS                       R6 R0 K14 ["Packages"]
       51 GETTABLEKS                       R6 R6 K15 ["Framework"]
       53 CALL                             R5 1 1
       54 GETIMPORT                        R6 K5 [require]
       56 GETTABLEKS                       R7 R0 K6 ["Src"]
       58 GETTABLEKS                       R7 R7 K7 ["Components"]
       60 GETTABLEKS                       R7 R7 K8 ["Contexts"]
       62 GETTABLEKS                       R7 R7 K16 ["LoadAnimationProvider"]
       64 GETTABLEKS                       R7 R7 K17 ["LoadAnimationContext"]
       66 CALL                             R6 1 1
       67 GETIMPORT                        R7 K5 [require]
       69 GETTABLEKS                       R8 R0 K6 ["Src"]
       71 GETTABLEKS                       R8 R8 K11 ["Util"]
       73 GETTABLEKS                       R8 R8 K18 ["LoadAnimationTypes"]
       75 CALL                             R7 1 1
       76 GETIMPORT                        R8 K5 [require]
       78 GETTABLEKS                       R9 R0 K6 ["Src"]
       80 GETTABLEKS                       R9 R9 K7 ["Components"]
       82 GETTABLEKS                       R9 R9 K8 ["Contexts"]
       84 GETTABLEKS                       R9 R9 K19 ["MarketplaceServiceContext"]
       86 CALL                             R8 1 1
       87 GETIMPORT                        R9 K5 [require]
       89 GETTABLEKS                       R10 R0 K14 ["Packages"]
       91 GETTABLEKS                       R10 R10 K20 ["React"]
       93 CALL                             R9 1 1
       94 GETIMPORT                        R10 K5 [require]
       96 GETTABLEKS                       R11 R0 K14 ["Packages"]
       98 GETTABLEKS                       R11 R11 K21 ["ReactUtils"]
      100 CALL                             R10 1 1
      101 GETIMPORT                        R11 K5 [require]
      103 GETTABLEKS                       R12 R0 K6 ["Src"]
      105 GETTABLEKS                       R12 R12 K11 ["Util"]
      107 GETTABLEKS                       R12 R12 K22 ["isValidNumberInput"]
      109 CALL                             R11 1 1
      110 GETIMPORT                        R12 K5 [require]
      112 GETTABLEKS                       R13 R0 K6 ["Src"]
      114 GETTABLEKS                       R13 R13 K11 ["Util"]
      116 GETTABLEKS                       R13 R13 K23 ["verifyAndSetAssetId"]
      118 CALL                             R12 1 1
      119 GETIMPORT                        R13 K5 [require]
      121 GETTABLEKS                       R14 R0 K6 ["Src"]
      123 GETTABLEKS                       R14 R14 K24 ["Flags"]
      125 GETTABLEKS                       R14 R14 K25 ["getFFlagAvatarSettingsAlignAssetIdInputWithCheckboxOnError"]
      127 CALL                             R13 1 1
      128 GETIMPORT                        R14 K5 [require]
      130 GETTABLEKS                       R15 R0 K6 ["Src"]
      132 GETTABLEKS                       R15 R15 K24 ["Flags"]
      134 GETTABLEKS                       R15 R15 K26 ["getFFlagAvatarSettingsCapAssetIdInputLength"]
      136 CALL                             R14 1 1
      137 GETIMPORT                        R15 K5 [require]
      139 GETTABLEKS                       R16 R0 K6 ["Src"]
      141 GETTABLEKS                       R16 R16 K24 ["Flags"]
      143 GETTABLEKS                       R16 R16 K27 ["getFFlagAvatarSettingsFixEmptyAssetIdErrorMessage"]
      145 CALL                             R15 1 1
      146 GETIMPORT                        R16 K5 [require]
      148 GETTABLEKS                       R17 R0 K6 ["Src"]
      150 GETTABLEKS                       R17 R17 K24 ["Flags"]
      152 GETTABLEKS                       R17 R17 K28 ["getFFlagAvatarSettingsRevertInvalidInput"]
      154 CALL                             R16 1 1
      155 GETIMPORT                        R17 K5 [require]
      157 GETTABLEKS                       R18 R0 K6 ["Src"]
      159 GETTABLEKS                       R18 R18 K24 ["Flags"]
      161 GETTABLEKS                       R18 R18 K29 ["getFFlagAvatarSettingsShowAssetIdSwapMessage"]
      163 CALL                             R17 1 1
      164 GETTABLEKS                       R18 R5 K30 ["ContextServices"]
      166 GETTABLEKS                       R19 R18 K31 ["Localization"]
      168 GETTABLEKS                       R20 R5 K32 ["UI"]
      170 GETTABLEKS                       R21 R20 K33 ["Pane"]
      172 GETTABLEKS                       R22 R20 K34 ["Checkbox"]
      174 GETTABLEKS                       R23 R20 K35 ["TextInput"]
      176 GETTABLEKS                       R24 R20 K36 ["Tooltip"]
      178 GETTABLEKS                       R25 R10 K37 ["createNextOrder"]
      180 GETTABLEKS                       R26 R9 K38 ["createElement"]
      182 DUPCLOSURE                       R27 K39 [PROTO_0]
      183 CAPTURE                          VAL R14
      184 DUPCLOSURE                       R28 K40 [PROTO_9]
      185 CAPTURE                          VAL R19
      186 CAPTURE                          VAL R25
      187 CAPTURE                          VAL R9
      188 CAPTURE                          VAL R8
      189 CAPTURE                          VAL R6
      190 CAPTURE                          VAL R1
      191 CAPTURE                          VAL R2
      192 CAPTURE                          VAL R17
      193 CAPTURE                          VAL R4
      194 CAPTURE                          VAL R16
      195 CAPTURE                          VAL R15
      196 CAPTURE                          VAL R11
      197 CAPTURE                          VAL R12
      198 CAPTURE                          VAL R14
      199 CAPTURE                          VAL R26
      200 CAPTURE                          VAL R21
      201 CAPTURE                          VAL R13
      202 CAPTURE                          VAL R22
      203 CAPTURE                          VAL R23
      204 CAPTURE                          VAL R27
      205 CAPTURE                          VAL R24
      206 RETURN                           R28 1
