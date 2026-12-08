PROTO_0:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["fileTypes"]
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 LOADK                            R8 K1 ["*.%*"]
        9 MOVE                             R10 R5
       10 NAMECALL                         R8 R8 K2 ["format"]
       12 CALL                             R8 2 1
       13 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
       15 MOVE                             R7 R0
       16 GETIMPORT                        R6 K5 [table.insert]
       18 CALL                             R6 2 0
       19 FORGLOOP                         R1 2 ; [-12]
       21 GETIMPORT                        R1 K7 [table.concat]
       23 MOVE                             R2 R0
       24 LOADK                            R3 K8 [", "]
       25 CALL                             R1 2 -1
       26 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createNextOrder"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["useMemo"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          VAL R0
        9 NEWTABLE                         R4 0 1
       11 GETTABLEKS                       R5 R0 K2 ["fileTypes"]
       13 SETLIST                          R4 R5 1 [1]
       15 CALL                             R2 2 1
       16 GETUPVAL                         R3 1
       17 GETTABLEKS                       R3 R3 K3 ["createElement"]
       19 GETUPVAL                         R4 2
       20 GETTABLEKS                       R4 R4 K4 ["View"]
       22 DUPTABLE                         R5 K10 [{["tag"] = "size-full-0 auto-y padding-left-medium padding-y-small padding-right-large row gap-small align-y-center radius-medium stroke-standard stroke-emphasis", ["LayoutOrder"], ["onActivated"], ["testId"]}]
       23 GETTABLEKS                       R6 R0 K11 ["layoutOrder"]
       25 SETTABLEKS                       R6 R5 K7 ["LayoutOrder"]
       27 GETTABLEKS                       R6 R0 K8 ["onActivated"]
       29 SETTABLEKS                       R6 R5 K8 ["onActivated"]
       31 GETTABLEKS                       R6 R0 K9 ["testId"]
       33 SETTABLEKS                       R6 R5 K9 ["testId"]
       35 DUPTABLE                         R6 K14 [{"Image", "Contents"}]
       36 GETUPVAL                         R7 1
       37 GETTABLEKS                       R7 R7 K3 ["createElement"]
       39 GETUPVAL                         R8 2
       40 GETTABLEKS                       R8 R8 K4 ["View"]
       42 DUPTABLE                         R9 K16 [{["tag"] = "auto-xy padding-x-xxsmall padding-y-xsmall", ["LayoutOrder"]}]
       43 MOVE                             R10 R1
       44 CALL                             R10 0 1
       45 SETTABLEKS                       R10 R9 K7 ["LayoutOrder"]
       47 GETTABLEKS                       R10 R0 K17 ["image"]
       49 CALL                             R7 3 1
       50 SETTABLEKS                       R7 R6 K12 ["Image"]
       52 GETUPVAL                         R7 1
       53 GETTABLEKS                       R7 R7 K3 ["createElement"]
       55 GETUPVAL                         R8 2
       56 GETTABLEKS                       R8 R8 K4 ["View"]
       58 DUPTABLE                         R9 K19 [{["tag"] = "fill auto-y col", ["LayoutOrder"]}]
       59 MOVE                             R10 R1
       60 CALL                             R10 0 1
       61 SETTABLEKS                       R10 R9 K7 ["LayoutOrder"]
       63 DUPTABLE                         R10 K23 [{"Title", "Description", "FileTypes"}]
       64 GETUPVAL                         R11 1
       65 GETTABLEKS                       R11 R11 K3 ["createElement"]
       67 GETUPVAL                         R12 2
       68 GETTABLEKS                       R12 R12 K24 ["Text"]
       70 DUPTABLE                         R13 K26 [{["Text"], ["LayoutOrder"], ["tag"] = "auto-xy content-emphasis text-title-small"}]
       71 GETTABLEKS                       R14 R0 K27 ["title"]
       73 SETTABLEKS                       R14 R13 K24 ["Text"]
       75 MOVE                             R14 R1
       76 CALL                             R14 0 1
       77 SETTABLEKS                       R14 R13 K7 ["LayoutOrder"]
       79 CALL                             R11 2 1
       80 SETTABLEKS                       R11 R10 K20 ["Title"]
       82 GETUPVAL                         R11 1
       83 GETTABLEKS                       R11 R11 K3 ["createElement"]
       85 GETUPVAL                         R12 2
       86 GETTABLEKS                       R12 R12 K24 ["Text"]
       88 DUPTABLE                         R13 K29 [{["Text"], ["LayoutOrder"], ["tag"] = "auto-xy content-emphasis text-body-small text-wrap text-align-x-left"}]
       89 GETTABLEKS                       R14 R0 K30 ["text"]
       91 SETTABLEKS                       R14 R13 K24 ["Text"]
       93 MOVE                             R14 R1
       94 CALL                             R14 0 1
       95 SETTABLEKS                       R14 R13 K7 ["LayoutOrder"]
       97 CALL                             R11 2 1
       98 SETTABLEKS                       R11 R10 K21 ["Description"]
      100 GETUPVAL                         R11 1
      101 GETTABLEKS                       R11 R11 K3 ["createElement"]
      103 GETUPVAL                         R12 2
      104 GETTABLEKS                       R12 R12 K24 ["Text"]
      106 DUPTABLE                         R13 K32 [{["Text"], ["LayoutOrder"], ["tag"] = "auto-xy content-muted text-body-small"}]
      107 SETTABLEKS                       R2 R13 K24 ["Text"]
      109 MOVE                             R14 R1
      110 CALL                             R14 0 1
      111 SETTABLEKS                       R14 R13 K7 ["LayoutOrder"]
      113 CALL                             R11 2 1
      114 SETTABLEKS                       R11 R10 K22 ["FileTypes"]
      116 CALL                             R7 3 1
      117 SETTABLEKS                       R7 R6 K13 ["Contents"]
      119 CALL                             R3 3 -1
      120 RETURN                           R3 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["pickAnimatedImageFileAsync"]
        3 CALL                             R0 0 -1
        4 RETURN                           R0 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["uploadVersionedAssetFromPathAsync"]
        3 GETUPVAL                         R1 1
        4 DUPTABLE                         R2 K5 [{"assetName", "targetType", "creatorId", "creatorType"}]
        5 GETUPVAL                         R3 2
        6 SETTABLEKS                       R3 R2 K1 ["assetName"]
        8 GETIMPORT                        R3 K9 [Enum.AssetType.AnimatedImage]
       10 SETTABLEKS                       R3 R2 K2 ["targetType"]
       12 GETIMPORT                        R4 K11 [game]
       14 GETTABLEKS                       R4 R4 K12 ["CreatorType"]
       16 GETIMPORT                        R5 K14 [Enum.CreatorType.Group]
       18 JUMPIFNOTEQ                      R4 R5 ; [+6]
       20 GETIMPORT                        R3 K11 [game]
       22 GETTABLEKS                       R3 R3 K15 ["CreatorId"]
       24 JUMP                             ; [+4]
       25 GETUPVAL                         R3 3
       26 NAMECALL                         R3 R3 K16 ["GetUserId"]
       28 CALL                             R3 1 1
       29 SETTABLEKS                       R3 R2 K3 ["creatorId"]
       31 GETIMPORT                        R4 K11 [game]
       33 GETTABLEKS                       R4 R4 K12 ["CreatorType"]
       35 GETIMPORT                        R5 K14 [Enum.CreatorType.Group]
       37 JUMPIFNOTEQ                      R4 R5 ; [+4]
       39 GETIMPORT                        R3 K18 [Enum.AssetCreatorType.Group]
       41 JUMP                             ; [+2]
       42 GETIMPORT                        R3 K20 [Enum.AssetCreatorType.User]
       44 SETTABLEKS                       R3 R2 K4 ["creatorType"]
       46 CALL                             R0 2 -1
       47 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 NEWCLOSURE                       R1 P0
        5 CAPTURE                          UPVAL U1
        6 FASTPCALL                        pcall 1 ; [+2]
        7 GETIMPORT                        R0 K2 [pcall]
        9 CALL                             R0 1 2
       10 JUMPIF                           R0 ; [+18]
       11 GETUPVAL                         R2 0
       12 LOADB                            R3 0
       13 SETTABLEKS                       R3 R2 K0 ["current"]
       15 GETIMPORT                        R2 K4 [warn]
       17 LOADK                            R3 K5 ["Couldn't pick animated image file: %*"]
       18 MOVE                             R5 R1
       19 NAMECALL                         R3 R3 K6 ["format"]
       21 CALL                             R3 2 1
       22 CALL                             R2 1 0
       23 GETUPVAL                         R2 2
       24 GETTABLEKS                       R2 R2 K7 ["showProblem"]
       26 DUPTABLE                         R3 K10 [{["type"] = "openFailed"}]
       27 CALL                             R2 1 0
       28 RETURN                           R0 0
       29 JUMPIFEQKNIL                     R1 ; [+3]
       31 JUMPIFNOTEQKS                    R1 K11 [""] ; [+6]
       33 GETUPVAL                         R2 0
       34 LOADB                            R3 0
       35 SETTABLEKS                       R3 R2 K0 ["current"]
       37 RETURN                           R0 0
       38 GETIMPORT                        R3 K15 [string.match]
       40 MOVE                             R4 R1
       41 LOADK                            R5 K16 ["([^/\\]+)%.[^%./\\]+$"]
       42 CALL                             R3 2 1
       43 ORK                              R2 R3 K12 ["AnimatedImage"]
       44 NEWCLOSURE                       R4 P1
       45 CAPTURE                          UPVAL U1
       46 CAPTURE                          VAL R1
       47 CAPTURE                          VAL R2
       48 CAPTURE                          UPVAL U3
       49 FASTPCALL                        pcall 1 ; [+2]
       50 GETIMPORT                        R3 K2 [pcall]
       52 CALL                             R3 1 2
       53 GETUPVAL                         R5 0
       54 LOADB                            R6 0
       55 SETTABLEKS                       R6 R5 K0 ["current"]
       57 JUMPIF                           R3 ; [+14]
       58 GETIMPORT                        R5 K4 [warn]
       60 LOADK                            R6 K17 ["Couldn't upload animated image file: %*"]
       61 MOVE                             R8 R4
       62 NAMECALL                         R6 R6 K6 ["format"]
       64 CALL                             R6 2 1
       65 CALL                             R5 1 0
       66 GETUPVAL                         R5 2
       67 GETTABLEKS                       R5 R5 K7 ["showProblem"]
       69 DUPTABLE                         R6 K19 [{["type"] = "uploadFailed"}]
       70 CALL                             R5 1 0
       71 RETURN                           R0 0
       72 GETTABLEKS                       R5 R4 K8 ["type"]
       74 JUMPIFNOTEQKS                    R5 K20 ["error"] ; [+20]
       76 GETIMPORT                        R5 K4 [warn]
       78 LOADK                            R6 K21 ["Problem uploading: %*"]
       79 GETTABLEKS                       R8 R4 K22 ["problem"]
       81 NAMECALL                         R6 R6 K6 ["format"]
       83 CALL                             R6 2 1
       84 CALL                             R5 1 0
       85 GETUPVAL                         R5 2
       86 GETTABLEKS                       R5 R5 K7 ["showProblem"]
       88 DUPTABLE                         R6 K23 [{["type"] = "uploadFailed", ["problem"]}]
       89 GETTABLEKS                       R7 R4 K22 ["problem"]
       91 SETTABLEKS                       R7 R6 K22 ["problem"]
       93 CALL                             R5 1 0
       94 RETURN                           R0 0
       95 GETUPVAL                         R5 4
       96 GETTABLEKS                       R6 R4 K24 ["assetId"]
       98 CALL                             R5 1 0
       99 GETUPVAL                         R5 2
      100 GETTABLEKS                       R5 R5 K25 ["onClose"]
      102 CALL                             R5 0 0
      103 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+1]
        4 RETURN                           R0 0
        5 GETIMPORT                        R0 K3 [task.spawn]
        7 NEWCLOSURE                       R1 P0
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U4
       13 CALL                             R0 1 0
       14 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["importSourcesAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 NEWCLOSURE                       R1 P0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R0 K2 [pcall]
       10 CALL                             R0 1 2
       11 JUMPIF                           R0 ; [+18]
       12 GETUPVAL                         R2 0
       13 LOADB                            R3 0
       14 SETTABLEKS                       R3 R2 K0 ["current"]
       16 GETIMPORT                        R2 K4 [warn]
       18 LOADK                            R3 K5 ["Couldn't import images: %*"]
       19 MOVE                             R5 R1
       20 NAMECALL                         R3 R3 K6 ["format"]
       22 CALL                             R3 2 1
       23 CALL                             R2 1 0
       24 GETUPVAL                         R2 3
       25 GETTABLEKS                       R2 R2 K7 ["showProblem"]
       27 DUPTABLE                         R3 K10 [{["type"] = "openFailed"}]
       28 CALL                             R2 1 0
       29 RETURN                           R0 0
       30 LENGTH                           R2 R1
       31 JUMPIFNOTEQKN                    R2 K11 [0] ; [+6]
       33 GETUPVAL                         R2 0
       34 LOADB                            R3 0
       35 SETTABLEKS                       R3 R2 K0 ["current"]
       37 RETURN                           R0 0
       38 GETUPVAL                         R2 4
       39 MOVE                             R3 R1
       40 CALL                             R2 1 1
       41 GETUPVAL                         R3 0
       42 LOADB                            R4 0
       43 SETTABLEKS                       R4 R3 K0 ["current"]
       45 JUMPIFNOTEQKNIL                  R2 ; [+7]
       47 GETUPVAL                         R3 3
       48 GETTABLEKS                       R3 R3 K7 ["showProblem"]
       50 DUPTABLE                         R4 K13 [{["type"] = "noImages"}]
       51 CALL                             R3 1 0
       52 RETURN                           R0 0
       53 GETUPVAL                         R3 3
       54 GETTABLEKS                       R3 R3 K14 ["setScreen"]
       56 MOVE                             R4 R2
       57 CALL                             R3 1 0
       58 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+1]
        4 RETURN                           R0 0
        5 GETIMPORT                        R0 K3 [task.spawn]
        7 NEWCLOSURE                       R1 P0
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U4
       13 CALL                             R0 1 0
       14 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ContextServices"]
        3 GETTABLEKS                       R1 R1 K1 ["Plugin"]
        5 NAMECALL                         R1 R1 K2 ["use"]
        7 CALL                             R1 1 1
        8 NAMECALL                         R1 R1 K3 ["get"]
       10 CALL                             R1 1 1
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K4 ["useContext"]
       14 GETUPVAL                         R3 2
       15 GETTABLEKS                       R3 R3 K5 ["Contexts"]
       17 GETTABLEKS                       R3 R3 K6 ["Localization"]
       19 GETTABLEKS                       R3 R3 K7 ["Context"]
       21 CALL                             R2 1 1
       22 GETUPVAL                         R3 1
       23 GETTABLEKS                       R3 R3 K4 ["useContext"]
       25 GETUPVAL                         R4 3
       26 GETTABLEKS                       R4 R4 K7 ["Context"]
       28 CALL                             R3 1 1
       29 GETUPVAL                         R4 1
       30 GETTABLEKS                       R4 R4 K8 ["useRef"]
       32 LOADB                            R5 0
       33 CALL                             R4 1 1
       34 GETUPVAL                         R5 4
       35 GETTABLEKS                       R5 R5 K9 ["useEventCallback"]
       37 NEWCLOSURE                       R6 P0
       38 CAPTURE                          VAL R4
       39 CAPTURE                          VAL R3
       40 CAPTURE                          VAL R0
       41 CAPTURE                          UPVAL U5
       42 CAPTURE                          UPVAL U6
       43 CALL                             R5 1 1
       44 GETUPVAL                         R6 4
       45 GETTABLEKS                       R6 R6 K9 ["useEventCallback"]
       47 NEWCLOSURE                       R7 P1
       48 CAPTURE                          VAL R4
       49 CAPTURE                          VAL R3
       50 CAPTURE                          UPVAL U7
       51 CAPTURE                          VAL R0
       52 CAPTURE                          UPVAL U8
       53 CALL                             R6 1 1
       54 GETUPVAL                         R7 4
       55 GETTABLEKS                       R7 R7 K10 ["createNextOrder"]
       57 CALL                             R7 0 1
       58 GETUPVAL                         R8 1
       59 GETTABLEKS                       R8 R8 K11 ["createElement"]
       61 GETUPVAL                         R9 9
       62 GETTABLEKS                       R9 R9 K12 ["View"]
       64 DUPTABLE                         R10 K17 [{["tag"] = "size-full-0 auto-y col gap-large", ["testId"] = "FileDialog"}]
       65 DUPTABLE                         R11 K21 [{"Description", "Aseprite", "SpritesheetOrImageSequence"}]
       66 GETUPVAL                         R12 1
       67 GETTABLEKS                       R12 R12 K11 ["createElement"]
       69 GETUPVAL                         R13 9
       70 GETTABLEKS                       R13 R13 K22 ["Text"]
       72 DUPTABLE                         R14 K27 [{["RichText"] = True, ["Text"], ["LayoutOrder"], ["tag"] = "size-full-0 auto-y content-emphasis text-wrap text-body-small text-align-x-left"}]
       73 LOADK                            R17 K16 ["FileDialog"]
       74 LOADK                            R18 K18 ["Description"]
       75 NAMECALL                         R15 R2 K28 ["getText"]
       77 CALL                             R15 3 1
       78 SETTABLEKS                       R15 R14 K22 ["Text"]
       80 MOVE                             R15 R7
       81 CALL                             R15 0 1
       82 SETTABLEKS                       R15 R14 K25 ["LayoutOrder"]
       84 CALL                             R12 2 1
       85 SETTABLEKS                       R12 R11 K18 ["Description"]
       87 GETUPVAL                         R12 1
       88 GETTABLEKS                       R12 R12 K11 ["createElement"]
       90 GETUPVAL                         R13 10
       91 DUPTABLE                         R14 K35 [{["image"], ["title"], ["text"], ["layoutOrder"], ["fileTypes"], ["onActivated"], ["testId"] = "Aseprite"}]
       92 GETUPVAL                         R15 11
       93 GETUPVAL                         R16 1
       94 GETTABLEKS                       R16 R16 K11 ["createElement"]
       96 GETUPVAL                         R17 9
       97 GETTABLEKS                       R17 R17 K36 ["Image"]
       99 DUPTABLE                         R18 K39 [{["Image"] = "rbxasset://studio_svg_textures/Lua/AnimatedImageImporter/Light/Standard/AsepriteLogo@3x.png", ["Size"]}]
      100 GETIMPORT                        R19 K42 [UDim2.fromOffset]
      102 LOADN                            R20 24
      103 LOADN                            R21 24
      104 CALL                             R19 2 1
      105 SETTABLEKS                       R19 R18 K38 ["Size"]
      107 CALL                             R16 2 -1
      108 CALL                             R15 -1 1
      109 SETTABLEKS                       R15 R14 K29 ["image"]
      111 GETUPVAL                         R16 12
      112 JUMPIFNOT                        R16 ; [+6]
      113 LOADK                            R17 K16 ["FileDialog"]
      114 LOADK                            R18 K43 ["AnimatedImageFileTitle"]
      115 NAMECALL                         R15 R2 K28 ["getText"]
      117 CALL                             R15 3 1
      118 JUMP                             ; [+5]
      119 LOADK                            R17 K16 ["FileDialog"]
      120 LOADK                            R18 K44 ["AsepriteTitle"]
      121 NAMECALL                         R15 R2 K28 ["getText"]
      123 CALL                             R15 3 1
      124 SETTABLEKS                       R15 R14 K30 ["title"]
      126 GETUPVAL                         R16 12
      127 JUMPIFNOT                        R16 ; [+6]
      128 LOADK                            R17 K16 ["FileDialog"]
      129 LOADK                            R18 K45 ["AnimatedImageFileDescription"]
      130 NAMECALL                         R15 R2 K28 ["getText"]
      132 CALL                             R15 3 1
      133 JUMP                             ; [+5]
      134 LOADK                            R17 K16 ["FileDialog"]
      135 LOADK                            R18 K46 ["AsepriteDescription"]
      136 NAMECALL                         R15 R2 K28 ["getText"]
      138 CALL                             R15 3 1
      139 SETTABLEKS                       R15 R14 K31 ["text"]
      141 MOVE                             R15 R7
      142 CALL                             R15 0 1
      143 SETTABLEKS                       R15 R14 K32 ["layoutOrder"]
      145 GETUPVAL                         R15 13
      146 SETTABLEKS                       R15 R14 K33 ["fileTypes"]
      148 SETTABLEKS                       R5 R14 K34 ["onActivated"]
      150 CALL                             R12 2 1
      151 SETTABLEKS                       R12 R11 K19 ["Aseprite"]
      153 GETUPVAL                         R12 1
      154 GETTABLEKS                       R12 R12 K11 ["createElement"]
      156 GETUPVAL                         R13 10
      157 DUPTABLE                         R14 K47 [{["image"], ["title"], ["text"], ["layoutOrder"], ["fileTypes"], ["onActivated"], ["testId"] = "SpritesheetOrImageSequence"}]
      158 GETUPVAL                         R15 11
      159 GETUPVAL                         R16 1
      160 GETTABLEKS                       R16 R16 K11 ["createElement"]
      162 GETUPVAL                         R17 9
      163 GETTABLEKS                       R17 R17 K48 ["Icon"]
      165 DUPTABLE                         R18 K51 [{"name", "size"}]
      166 GETUPVAL                         R19 9
      167 GETTABLEKS                       R19 R19 K52 ["Enums"]
      169 GETTABLEKS                       R19 R19 K53 ["IconName"]
      171 GETTABLEKS                       R19 R19 K54 ["ImageStacked"]
      173 SETTABLEKS                       R19 R18 K49 ["name"]
      175 GETUPVAL                         R19 9
      176 GETTABLEKS                       R19 R19 K52 ["Enums"]
      178 GETTABLEKS                       R19 R19 K55 ["IconSize"]
      180 GETTABLEKS                       R19 R19 K56 ["Large"]
      182 SETTABLEKS                       R19 R18 K50 ["size"]
      184 CALL                             R16 2 -1
      185 CALL                             R15 -1 1
      186 SETTABLEKS                       R15 R14 K29 ["image"]
      188 LOADK                            R17 K16 ["FileDialog"]
      189 LOADK                            R18 K57 ["SpritesheetOrImageSequenceTitle"]
      190 NAMECALL                         R15 R2 K28 ["getText"]
      192 CALL                             R15 3 1
      193 SETTABLEKS                       R15 R14 K30 ["title"]
      195 LOADK                            R17 K16 ["FileDialog"]
      196 LOADK                            R18 K58 ["SpritesheetOrImageSequenceDescription"]
      197 NAMECALL                         R15 R2 K28 ["getText"]
      199 CALL                             R15 3 1
      200 SETTABLEKS                       R15 R14 K31 ["text"]
      202 MOVE                             R15 R7
      203 CALL                             R15 0 1
      204 SETTABLEKS                       R15 R14 K32 ["layoutOrder"]
      206 GETUPVAL                         R15 7
      207 SETTABLEKS                       R15 R14 K33 ["fileTypes"]
      209 SETTABLEKS                       R6 R14 K34 ["onActivated"]
      211 CALL                             R12 2 1
      212 SETTABLEKS                       R12 R11 K20 ["SpritesheetOrImageSequence"]
      214 CALL                             R8 3 1
      215 GETUPVAL                         R9 1
      216 GETTABLEKS                       R9 R9 K11 ["createElement"]
      218 GETUPVAL                         R10 2
      219 GETTABLEKS                       R10 R10 K59 ["Components"]
      221 GETTABLEKS                       R10 R10 K60 ["Dialog"]
      223 DUPTABLE                         R11 K67 [{["uri"], ["type"] = "Default", ["title"], ["escapeAction"], ["width"] = 430}]
      224 NAMECALL                         R12 R1 K68 ["GetUri"]
      226 CALL                             R12 1 1
      227 SETTABLEKS                       R12 R11 K61 ["uri"]
      229 LOADK                            R14 K16 ["FileDialog"]
      230 LOADK                            R15 K69 ["Title"]
      231 NAMECALL                         R12 R2 K28 ["getText"]
      233 CALL                             R12 3 1
      234 SETTABLEKS                       R12 R11 K30 ["title"]
      236 DUPTABLE                         R12 K71 [{"uri", "onClose"}]
      237 NAMECALL                         R13 R1 K68 ["GetUri"]
      239 CALL                             R13 1 1
      240 SETTABLEKS                       R13 R12 K61 ["uri"]
      242 GETTABLEKS                       R13 R0 K70 ["onClose"]
      244 SETTABLEKS                       R13 R12 K70 ["onClose"]
      246 SETTABLEKS                       R12 R11 K64 ["escapeAction"]
      248 MOVE                             R12 R8
      249 CALL                             R9 3 -1
      250 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["StudioService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AnimatedImageImporter"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Foundation"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["Framework"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K13 ["Src"]
       31 GETTABLEKS                       R5 R5 K14 ["Components"]
       33 GETTABLEKS                       R5 R5 K15 ["ImportContext"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K9 [require]
       38 GETTABLEKS                       R6 R1 K10 ["Packages"]
       40 GETTABLEKS                       R6 R6 K16 ["React"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K9 [require]
       45 GETTABLEKS                       R7 R1 K10 ["Packages"]
       47 GETTABLEKS                       R7 R7 K17 ["ReactUtils"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K9 [require]
       52 GETTABLEKS                       R8 R1 K10 ["Packages"]
       54 GETTABLEKS                       R8 R8 K18 ["StudioFoundation"]
       56 CALL                             R7 1 1
       57 GETIMPORT                        R8 K9 [require]
       59 GETTABLEKS                       R9 R1 K13 ["Src"]
       61 GETTABLEKS                       R9 R9 K19 ["Types"]
       63 CALL                             R8 1 1
       64 GETIMPORT                        R9 K9 [require]
       66 GETTABLEKS                       R10 R1 K13 ["Src"]
       68 GETTABLEKS                       R10 R10 K20 ["Libraries"]
       70 GETTABLEKS                       R10 R10 K21 ["as"]
       72 CALL                             R9 1 1
       73 GETIMPORT                        R10 K9 [require]
       75 GETTABLEKS                       R11 R1 K13 ["Src"]
       77 GETTABLEKS                       R11 R11 K20 ["Libraries"]
       79 GETTABLEKS                       R11 R11 K22 ["getStartScreenAsync"]
       81 CALL                             R10 1 1
       82 GETIMPORT                        R11 K9 [require]
       84 GETTABLEKS                       R12 R1 K13 ["Src"]
       86 GETTABLEKS                       R12 R12 K20 ["Libraries"]
       88 GETTABLEKS                       R12 R12 K23 ["notifyAnimatedImageUploaded"]
       90 CALL                             R11 1 1
       91 GETIMPORT                        R12 K1 [game]
       93 LOADK                            R14 K24 ["AssetImportServicePickAnimatedImageFileAllowGif"]
       94 NAMECALL                         R12 R12 K25 ["GetEngineFeature"]
       96 CALL                             R12 2 1
       97 JUMPIFNOT                        R12 ; [+8]
       98 NEWTABLE                         R13 0 3
      100 LOADK                            R14 K26 ["ase"]
      101 LOADK                            R15 K27 ["aseprite"]
      102 LOADK                            R16 K28 ["gif"]
      103 SETLIST                          R13 R14 3 [1]
      105 JUMP                             ; [+6]
      106 NEWTABLE                         R13 0 2
      108 LOADK                            R14 K26 ["ase"]
      109 LOADK                            R15 K27 ["aseprite"]
      110 SETLIST                          R13 R14 2 [1]
      112 NEWTABLE                         R14 0 3
      114 LOADK                            R15 K29 ["png"]
      115 LOADK                            R16 K30 ["jpg"]
      116 LOADK                            R17 K31 ["jpeg"]
      117 SETLIST                          R14 R15 3 [1]
      119 DUPCLOSURE                       R15 K32 [PROTO_1]
      120 CAPTURE                          VAL R6
      121 CAPTURE                          VAL R5
      122 CAPTURE                          VAL R2
      123 DUPCLOSURE                       R16 K33 [PROTO_9]
      124 CAPTURE                          VAL R3
      125 CAPTURE                          VAL R5
      126 CAPTURE                          VAL R7
      127 CAPTURE                          VAL R4
      128 CAPTURE                          VAL R6
      129 CAPTURE                          VAL R0
      130 CAPTURE                          VAL R11
      131 CAPTURE                          VAL R14
      132 CAPTURE                          VAL R10
      133 CAPTURE                          VAL R2
      134 CAPTURE                          VAL R15
      135 CAPTURE                          VAL R9
      136 CAPTURE                          VAL R12
      137 CAPTURE                          VAL R13
      138 RETURN                           R16 1
