PROTO_0:
        0 GETUPVAL                         R2 0
        1 NAMECALL                         R2 R2 K0 ["Disconnect"]
        3 CALL                             R2 1 0
        4 JUMPIFNOT                        R1 ; [+11]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K1 ["props"]
        8 GETTABLEKS                       R2 R2 K2 ["PreviewContext"]
       10 NAMECALL                         R2 R2 K3 ["getAnimationTargetChangedSignal"]
       12 CALL                             R2 1 1
       13 NAMECALL                         R2 R2 K4 ["Fire"]
       15 CALL                             R2 1 0
       16 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["Parent"]
        2 JUMPIFNOT                        R1 ; [+12]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["props"]
        6 GETTABLEKS                       R1 R1 K2 ["PreviewContext"]
        8 NAMECALL                         R1 R1 K3 ["getAnimationTargetChangedSignal"]
       10 CALL                             R1 1 1
       11 NAMECALL                         R1 R1 K4 ["Fire"]
       13 CALL                             R1 1 0
       14 RETURN                           R0 0
       15 LOADNIL                          R1
       16 GETTABLEKS                       R2 R0 K5 ["AncestryChanged"]
       18 NEWCLOSURE                       R4 P0
       19 CAPTURE                          REF R1
       20 CAPTURE                          UPVAL U0
       21 NAMECALL                         R2 R2 K6 ["Connect"]
       23 CALL                             R2 2 1
       24 MOVE                             R1 R2
       25 CLOSEUPVALS                      R1
       26 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["worldModel"]
        3 JUMPIFNOT                        R0 ; [+4]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["camera"]
        7 JUMPIF                           R0 ; [+1]
        8 RETURN                           R0 0
        9 GETUPVAL                         R0 0
       10 GETTABLEKS                       R0 R0 K0 ["worldModel"]
       12 NAMECALL                         R0 R0 K2 ["GetExtentsSize"]
       14 CALL                             R0 1 1
       15 GETTABLEKS                       R2 R0 K4 ["magnitude"]
       17 MULK                             R1 R2 K3 [0.8]
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K5 ["props"]
       21 GETTABLEKS                       R2 R2 K6 ["FocusDirection"]
       23 GETTABLEKS                       R2 R2 K7 ["Unit"]
       25 GETUPVAL                         R3 0
       26 GETTABLEKS                       R3 R3 K1 ["camera"]
       28 GETIMPORT                        R4 K10 [CFrame.new]
       30 CALL                             R4 0 1
       31 SETTABLEKS                       R4 R3 K11 ["Focus"]
       33 GETUPVAL                         R3 0
       34 GETTABLEKS                       R3 R3 K1 ["camera"]
       36 GETIMPORT                        R4 K10 [CFrame.new]
       38 MUL                              R5 R1 R2
       39 FASTCALL                         VECTOR ; [+2]
       40 GETIMPORT                        R6 K13 [Vector3.new]
       42 CALL                             R6 0 1
       43 CALL                             R4 2 1
       44 SETTABLEKS                       R4 R3 K8 ["CFrame"]
       46 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["PreviewContext"]
        5 NAMECALL                         R0 R0 K2 ["getAvatars"]
        7 CALL                             R0 1 1
        8 GETIMPORT                        R1 K4 [ipairs]
       10 MOVE                             R2 R0
       11 CALL                             R1 1 3
       12 FORGPREP_INEXT                   R1
       13 GETTABLEKS                       R6 R5 K5 ["model"]
       15 JUMPIFNOT                        R6 ; [+46]
       16 GETTABLEKS                       R6 R5 K5 ["model"]
       18 GETTABLEKS                       R7 R5 K6 ["id"]
       20 GETUPVAL                         R9 0
       21 GETTABLEKS                       R9 R9 K7 ["thumbnailModelClones"]
       23 GETTABLE                         R8 R9 R7
       24 JUMPIF                           R8 ; [+37]
       25 LOADB                            R8 1
       26 SETTABLEKS                       R8 R6 K8 ["Archivable"]
       28 GETIMPORT                        R8 K4 [ipairs]
       30 NAMECALL                         R9 R6 K9 ["GetDescendants"]
       32 CALL                             R9 1 -1
       33 CALL                             R8 -1 3
       34 FORGPREP_INEXT                   R8
       35 LOADB                            R13 1
       36 SETTABLEKS                       R13 R12 K8 ["Archivable"]
       38 FORGLOOP                         R8 2 [inext] ; [-4]
       40 NAMECALL                         R8 R6 K10 ["Clone"]
       42 CALL                             R8 1 1
       43 LOADB                            R9 1
       44 SETTABLEKS                       R9 R8 K8 ["Archivable"]
       46 GETIMPORT                        R9 K4 [ipairs]
       48 NAMECALL                         R10 R8 K9 ["GetDescendants"]
       50 CALL                             R10 1 -1
       51 CALL                             R9 -1 3
       52 FORGPREP_INEXT                   R9
       53 LOADB                            R14 1
       54 SETTABLEKS                       R14 R13 K8 ["Archivable"]
       56 FORGLOOP                         R9 2 [inext] ; [-4]
       58 GETUPVAL                         R9 0
       59 GETTABLEKS                       R9 R9 K7 ["thumbnailModelClones"]
       61 SETTABLE                         R8 R9 R7
       62 FORGLOOP                         R1 2 [inext] ; [-50]
       64 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["PreviewContext"]
        5 NAMECALL                         R1 R0 K2 ["getAvatars"]
        7 CALL                             R1 1 1
        8 NAMECALL                         R2 R0 K3 ["getCurrentPreviewAvatarIndex"]
       10 CALL                             R2 1 1
       11 GETTABLE                         R3 R1 R2
       12 JUMPIFNOT                        R3 ; [+76]
       13 GETTABLE                         R3 R1 R2
       14 GETUPVAL                         R4 0
       15 GETTABLEKS                       R4 R4 K4 ["currentAvatar"]
       17 JUMPIFEQ                         R3 R4 ; [+71]
       19 GETUPVAL                         R3 0
       20 GETTABLEKS                       R3 R3 K4 ["currentAvatar"]
       22 JUMPIFNOT                        R3 ; [+14]
       23 GETUPVAL                         R3 0
       24 GETTABLEKS                       R3 R3 K4 ["currentAvatar"]
       26 GETTABLEKS                       R3 R3 K5 ["model"]
       28 JUMPIFNOT                        R3 ; [+8]
       29 GETUPVAL                         R3 0
       30 GETTABLEKS                       R3 R3 K4 ["currentAvatar"]
       32 GETTABLEKS                       R3 R3 K5 ["model"]
       34 LOADNIL                          R4
       35 SETTABLEKS                       R4 R3 K6 ["Parent"]
       37 GETUPVAL                         R3 0
       38 GETTABLE                         R4 R1 R2
       39 SETTABLEKS                       R4 R3 K4 ["currentAvatar"]
       41 GETUPVAL                         R3 0
       42 GETTABLEKS                       R3 R3 K7 ["worldModel"]
       44 JUMPIFNOT                        R3 ; [+6]
       45 GETUPVAL                         R3 0
       46 GETTABLEKS                       R3 R3 K7 ["worldModel"]
       48 NAMECALL                         R3 R3 K8 ["Destroy"]
       50 CALL                             R3 1 0
       51 GETUPVAL                         R3 0
       52 GETIMPORT                        R4 K11 [Instance.new]
       54 LOADK                            R5 K12 ["WorldModel"]
       55 CALL                             R4 1 1
       56 SETTABLEKS                       R4 R3 K7 ["worldModel"]
       58 GETUPVAL                         R3 0
       59 GETTABLEKS                       R3 R3 K13 ["updateModelClones"]
       61 CALL                             R3 0 0
       62 GETUPVAL                         R3 0
       63 GETUPVAL                         R4 0
       64 GETTABLEKS                       R4 R4 K14 ["getAvatarThumbnailModels"]
       66 CALL                             R4 0 1
       67 SETTABLEKS                       R4 R3 K15 ["thumbnailModels"]
       69 GETUPVAL                         R3 0
       70 GETTABLEKS                       R3 R3 K4 ["currentAvatar"]
       72 GETTABLEKS                       R3 R3 K5 ["model"]
       74 GETUPVAL                         R4 0
       75 GETTABLEKS                       R4 R4 K7 ["worldModel"]
       77 SETTABLEKS                       R4 R3 K6 ["Parent"]
       79 GETUPVAL                         R3 0
       80 DUPTABLE                         R5 K17 [{"temp"}]
       81 NEWTABLE                         R6 0 0
       83 SETTABLEKS                       R6 R5 K16 ["temp"]
       85 NAMECALL                         R3 R3 K18 ["setState"]
       87 CALL                             R3 2 0
       88 RETURN                           R0 0
       89 LENGTH                           R3 R1
       90 JUMPIFNOTEQKN                    R3 K19 [0] ; [+24]
       92 GETUPVAL                         R3 0
       93 GETTABLEKS                       R3 R3 K7 ["worldModel"]
       95 JUMPIFNOT                        R3 ; [+6]
       96 GETUPVAL                         R3 0
       97 GETTABLEKS                       R3 R3 K7 ["worldModel"]
       99 NAMECALL                         R3 R3 K8 ["Destroy"]
      101 CALL                             R3 1 0
      102 GETUPVAL                         R3 0
      103 LOADNIL                          R4
      104 SETTABLEKS                       R4 R3 K4 ["currentAvatar"]
      106 GETUPVAL                         R3 0
      107 DUPTABLE                         R5 K17 [{"temp"}]
      108 NEWTABLE                         R6 0 0
      110 SETTABLEKS                       R6 R5 K16 ["temp"]
      112 NAMECALL                         R3 R3 K18 ["setState"]
      114 CALL                             R3 2 0
      115 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["PreviewContext"]
        5 NEWTABLE                         R1 0 0
        7 JUMPIFNOT                        R0 ; [+35]
        8 NAMECALL                         R2 R0 K2 ["getAvatars"]
       10 CALL                             R2 1 1
       11 GETIMPORT                        R3 K4 [ipairs]
       13 MOVE                             R4 R2
       14 CALL                             R3 1 3
       15 FORGPREP_INEXT                   R3
       16 GETTABLEKS                       R8 R7 K5 ["model"]
       18 GETTABLEKS                       R9 R7 K6 ["id"]
       20 JUMPIFNOT                        R8 ; [+20]
       21 LOADK                            R12 K7 ["Model"]
       22 NAMECALL                         R10 R8 K8 ["IsA"]
       24 CALL                             R10 2 1
       25 JUMPIFNOT                        R10 ; [+15]
       26 GETUPVAL                         R11 0
       27 GETTABLEKS                       R11 R11 K9 ["thumbnailModelClones"]
       29 GETTABLE                         R10 R11 R9
       30 JUMPIFNOT                        R10 ; [+10]
       31 GETUPVAL                         R13 0
       32 GETTABLEKS                       R13 R13 K9 ["thumbnailModelClones"]
       34 GETTABLE                         R12 R13 R9
       35 FASTCALL2                        TABLE_INSERT R1 R12 ; [+4]
       37 MOVE                             R11 R1
       38 GETIMPORT                        R10 K12 [table.insert]
       40 CALL                             R10 2 0
       41 FORGLOOP                         R3 2 [inext] ; [-26]
       43 RETURN                           R1 1

PROTO_6:
        0 LOADNIL                          R1
        1 SETTABLEKS                       R1 R0 K0 ["currentAvatar"]
        3 NEWTABLE                         R1 0 0
        5 SETTABLEKS                       R1 R0 K1 ["thumbnailModels"]
        7 NEWTABLE                         R1 0 0
        9 SETTABLEKS                       R1 R0 K2 ["thumbnailModelClones"]
       11 GETIMPORT                        R1 K5 [Instance.new]
       13 LOADK                            R2 K6 ["Camera"]
       14 CALL                             R1 1 1
       15 SETTABLEKS                       R1 R0 K7 ["camera"]
       17 NEWCLOSURE                       R1 P0
       18 CAPTURE                          VAL R0
       19 SETTABLEKS                       R1 R0 K8 ["onViewModelLoaded"]
       21 NEWCLOSURE                       R1 P1
       22 CAPTURE                          VAL R0
       23 SETTABLEKS                       R1 R0 K9 ["recenterCamera"]
       25 NEWCLOSURE                       R1 P2
       26 CAPTURE                          VAL R0
       27 SETTABLEKS                       R1 R0 K10 ["updateModelClones"]
       29 NEWCLOSURE                       R1 P3
       30 CAPTURE                          VAL R0
       31 SETTABLEKS                       R1 R0 K11 ["onPreviewModelChanged"]
       33 NEWCLOSURE                       R1 P4
       34 CAPTURE                          VAL R0
       35 SETTABLEKS                       R1 R0 K12 ["getAvatarThumbnailModels"]
       37 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["PreviewContext"]
        4 GETTABLEKS                       R3 R1 K2 ["OnPopoutClicked"]
        6 GETTABLEKS                       R4 R1 K3 ["ShowPopoutButton"]
        8 GETTABLEKS                       R5 R1 K4 ["Stylizer"]
       10 GETTABLEKS                       R6 R0 K5 ["currentAvatar"]
       12 JUMPIFNOT                        R6 ; [+5]
       13 GETTABLEKS                       R6 R0 K5 ["currentAvatar"]
       15 GETTABLEKS                       R6 R6 K6 ["model"]
       17 JUMPIF                           R6 ; [+2]
       18 LOADNIL                          R6
       19 RETURN                           R6 1
       20 GETTABLEKS                       R6 R0 K7 ["thumbnailModels"]
       22 GETTABLEKS                       R7 R0 K5 ["currentAvatar"]
       24 GETTABLEKS                       R7 R7 K8 ["clothing"]
       26 GETUPVAL                         R8 0
       27 GETTABLEKS                       R8 R8 K9 ["createElement"]
       29 GETUPVAL                         R9 1
       30 DUPTABLE                         R10 K12 [{"Size", "BackgroundColor3"}]
       31 GETIMPORT                        R11 K15 [UDim2.fromScale]
       33 LOADN                            R12 1
       34 LOADN                            R13 1
       35 CALL                             R11 2 1
       36 SETTABLEKS                       R11 R10 K10 ["Size"]
       38 GETTABLEKS                       R11 R5 K16 ["BackgroundColor"]
       40 SETTABLEKS                       R11 R10 K11 ["BackgroundColor3"]
       42 DUPTABLE                         R11 K19 [{"PreviewRenderModel", "Overlay"}]
       43 GETUPVAL                         R12 0
       44 GETTABLEKS                       R12 R12 K9 ["createElement"]
       46 GETUPVAL                         R13 2
       47 DUPTABLE                         R14 K29 [{["Camera"], ["Model"], ["ShouldClone"] = False, ["Size"], ["Position"], ["RecenterCameraOnUpdate"] = False, ["RecenterModelOnUpdate"] = False, ["FocusDirection"], ["OnViewModelLoaded"]}]
       48 GETTABLEKS                       R15 R0 K30 ["camera"]
       50 SETTABLEKS                       R15 R14 K20 ["Camera"]
       52 GETTABLEKS                       R15 R0 K31 ["worldModel"]
       54 SETTABLEKS                       R15 R14 K21 ["Model"]
       56 GETIMPORT                        R15 K15 [UDim2.fromScale]
       58 LOADN                            R16 1
       59 LOADN                            R17 1
       60 CALL                             R15 2 1
       61 SETTABLEKS                       R15 R14 K10 ["Size"]
       63 GETIMPORT                        R15 K33 [UDim2.new]
       65 LOADN                            R16 0
       66 LOADN                            R17 0
       67 LOADN                            R18 0
       68 LOADN                            R19 0
       69 CALL                             R15 4 1
       70 SETTABLEKS                       R15 R14 K24 ["Position"]
       72 GETTABLEKS                       R15 R1 K27 ["FocusDirection"]
       74 SETTABLEKS                       R15 R14 K27 ["FocusDirection"]
       76 GETTABLEKS                       R15 R0 K34 ["onViewModelLoaded"]
       78 SETTABLEKS                       R15 R14 K28 ["OnViewModelLoaded"]
       80 CALL                             R12 2 1
       81 SETTABLEKS                       R12 R11 K17 ["PreviewRenderModel"]
       83 GETUPVAL                         R12 0
       84 GETTABLEKS                       R12 R12 K9 ["createElement"]
       86 GETUPVAL                         R13 1
       87 DUPTABLE                         R14 K39 [{["ZIndex"] = 99, ["Size"], ["BackgroundTransparency"] = 1}]
       88 GETIMPORT                        R15 K15 [UDim2.fromScale]
       90 LOADN                            R16 1
       91 LOADN                            R17 1
       92 CALL                             R15 2 1
       93 SETTABLEKS                       R15 R14 K10 ["Size"]
       95 DUPTABLE                         R15 K44 [{"LayerOrderManager", "PreviewAvatarWheel", "PopoutButton", "RecenterButton"}]
       96 GETUPVAL                         R16 0
       97 GETTABLEKS                       R16 R16 K9 ["createElement"]
       99 GETUPVAL                         R17 3
      100 DUPTABLE                         R18 K51 [{"PreviewClothing", "Size", "AnchorPoint", "Position", "Capacity", "ShowEmptyBoxes", "TileComponent", "OnCapacityReached"}]
      101 SETTABLEKS                       R7 R18 K45 ["PreviewClothing"]
      103 GETTABLEKS                       R19 R5 K52 ["LayerOrderManagerSize"]
      105 SETTABLEKS                       R19 R18 K10 ["Size"]
      107 GETTABLEKS                       R19 R5 K53 ["LayerOrderManagerAnchorPoint"]
      109 SETTABLEKS                       R19 R18 K46 ["AnchorPoint"]
      111 GETTABLEKS                       R19 R5 K54 ["LayerOrderManagerPosition"]
      113 SETTABLEKS                       R19 R18 K24 ["Position"]
      115 GETTABLEKS                       R19 R1 K55 ["LayerOrderManagerCapacity"]
      117 SETTABLEKS                       R19 R18 K47 ["Capacity"]
      119 GETTABLEKS                       R19 R1 K48 ["ShowEmptyBoxes"]
      121 SETTABLEKS                       R19 R18 K48 ["ShowEmptyBoxes"]
      123 GETUPVAL                         R19 4
      124 SETTABLEKS                       R19 R18 K49 ["TileComponent"]
      126 GETTABLEKS                       R19 R0 K0 ["props"]
      128 GETTABLEKS                       R19 R19 K50 ["OnCapacityReached"]
      130 SETTABLEKS                       R19 R18 K50 ["OnCapacityReached"]
      132 CALL                             R16 2 1
      133 SETTABLEKS                       R16 R15 K40 ["LayerOrderManager"]
      135 GETUPVAL                         R16 0
      136 GETTABLEKS                       R16 R16 K9 ["createElement"]
      138 GETUPVAL                         R17 5
      139 DUPTABLE                         R18 K58 [{"PreviewAvatars", "SelectedIndex", "Size", "Position", "AnchorPoint", "Capacity"}]
      140 SETTABLEKS                       R6 R18 K56 ["PreviewAvatars"]
      142 NAMECALL                         R19 R2 K59 ["getCurrentPreviewAvatarIndex"]
      144 CALL                             R19 1 1
      145 SETTABLEKS                       R19 R18 K57 ["SelectedIndex"]
      147 GETTABLEKS                       R19 R5 K60 ["PreviewAvatarWheelSize"]
      149 SETTABLEKS                       R19 R18 K10 ["Size"]
      151 GETTABLEKS                       R19 R5 K61 ["PreviewAvatarWheelPosition"]
      153 SETTABLEKS                       R19 R18 K24 ["Position"]
      155 GETTABLEKS                       R19 R5 K62 ["PreviewAvatarWheelAnchorPoint"]
      157 SETTABLEKS                       R19 R18 K46 ["AnchorPoint"]
      159 GETTABLEKS                       R19 R1 K63 ["PreviewAvatarWheelCapacity"]
      161 SETTABLEKS                       R19 R18 K47 ["Capacity"]
      163 CALL                             R16 2 1
      164 SETTABLEKS                       R16 R15 K41 ["PreviewAvatarWheel"]
      166 MOVE                             R16 R4
      167 JUMPIFNOT                        R16 ; [+44]
      168 GETUPVAL                         R16 0
      169 GETTABLEKS                       R16 R16 K9 ["createElement"]
      171 GETUPVAL                         R17 6
      172 DUPTABLE                         R18 K67 [{"LeftIcon", "IconSize", "Size", "Position", "AnchorPoint", "OnClick"}]
      173 GETTABLEKS                       R19 R5 K68 ["Icon"]
      175 SETTABLEKS                       R19 R18 K64 ["LeftIcon"]
      177 GETTABLEKS                       R19 R5 K65 ["IconSize"]
      179 SETTABLEKS                       R19 R18 K65 ["IconSize"]
      181 GETIMPORT                        R19 K70 [UDim2.fromOffset]
      183 GETTABLEKS                       R20 R5 K71 ["PopoutButtonSize"]
      185 GETTABLEKS                       R21 R5 K71 ["PopoutButtonSize"]
      187 CALL                             R19 2 1
      188 SETTABLEKS                       R19 R18 K10 ["Size"]
      190 GETIMPORT                        R19 K33 [UDim2.new]
      192 LOADN                            R20 0
      193 GETTABLEKS                       R21 R5 K72 ["PopoutButtonOffset"]
      195 LOADN                            R22 1
      196 GETTABLEKS                       R24 R5 K72 ["PopoutButtonOffset"]
      198 MINUS                            R23 R24
      199 CALL                             R19 4 1
      200 SETTABLEKS                       R19 R18 K24 ["Position"]
      202 GETIMPORT                        R19 K74 [Vector2.new]
      204 LOADN                            R20 0
      205 LOADN                            R21 1
      206 CALL                             R19 2 1
      207 SETTABLEKS                       R19 R18 K46 ["AnchorPoint"]
      209 SETTABLEKS                       R3 R18 K66 ["OnClick"]
      211 CALL                             R16 2 1
      212 SETTABLEKS                       R16 R15 K42 ["PopoutButton"]
      214 GETUPVAL                         R16 0
      215 GETTABLEKS                       R16 R16 K9 ["createElement"]
      217 GETUPVAL                         R17 6
      218 DUPTABLE                         R18 K75 [{"LeftIcon", "IconSize", "Size", "Position", "OnClick"}]
      219 GETTABLEKS                       R19 R5 K76 ["RecenterIcon"]
      221 SETTABLEKS                       R19 R18 K64 ["LeftIcon"]
      223 GETTABLEKS                       R19 R5 K65 ["IconSize"]
      225 SETTABLEKS                       R19 R18 K65 ["IconSize"]
      227 GETIMPORT                        R19 K70 [UDim2.fromOffset]
      229 GETTABLEKS                       R20 R5 K71 ["PopoutButtonSize"]
      231 GETTABLEKS                       R21 R5 K71 ["PopoutButtonSize"]
      233 CALL                             R19 2 1
      234 SETTABLEKS                       R19 R18 K10 ["Size"]
      236 GETIMPORT                        R19 K70 [UDim2.fromOffset]
      238 GETTABLEKS                       R20 R5 K72 ["PopoutButtonOffset"]
      240 GETTABLEKS                       R21 R5 K72 ["PopoutButtonOffset"]
      242 CALL                             R19 2 1
      243 SETTABLEKS                       R19 R18 K24 ["Position"]
      245 GETTABLEKS                       R19 R0 K77 ["recenterCamera"]
      247 SETTABLEKS                       R19 R18 K66 ["OnClick"]
      249 CALL                             R16 2 1
      250 SETTABLEKS                       R16 R15 K43 ["RecenterButton"]
      252 CALL                             R12 3 1
      253 SETTABLEKS                       R12 R11 K18 ["Overlay"]
      255 CALL                             R8 3 -1
      256 RETURN                           R8 -1

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["PreviewContext"]
        4 NAMECALL                         R2 R2 K2 ["getPreviewModelChangedSignal"]
        6 CALL                             R2 1 1
        7 GETTABLEKS                       R4 R0 K3 ["onPreviewModelChanged"]
        9 NAMECALL                         R2 R2 K4 ["Connect"]
       11 CALL                             R2 2 1
       12 SETTABLEKS                       R2 R0 K5 ["PreviewModelChangedHandle"]
       14 GETTABLEKS                       R2 R0 K3 ["onPreviewModelChanged"]
       16 CALL                             R2 0 0
       17 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["worldModel"]
        2 JUMPIFNOT                        R1 ; [+26]
        3 GETTABLEKS                       R1 R0 K1 ["currentAvatar"]
        5 JUMPIFNOT                        R1 ; [+23]
        6 GETTABLEKS                       R1 R0 K1 ["currentAvatar"]
        8 GETTABLEKS                       R1 R1 K2 ["model"]
       10 JUMPIFNOT                        R1 ; [+18]
       11 GETTABLEKS                       R1 R0 K0 ["worldModel"]
       13 GETIMPORT                        R3 K5 [CFrame.new]
       15 CALL                             R3 0 -1
       16 NAMECALL                         R1 R1 K6 ["PivotTo"]
       18 CALL                             R1 -1 0
       19 GETTABLEKS                       R1 R0 K1 ["currentAvatar"]
       21 GETTABLEKS                       R1 R1 K2 ["model"]
       23 GETIMPORT                        R3 K5 [CFrame.new]
       25 CALL                             R3 0 -1
       26 NAMECALL                         R1 R1 K6 ["PivotTo"]
       28 CALL                             R1 -1 0
       29 RETURN                           R0 0

PROTO_10:
        0 GETTABLEKS                       R1 R0 K0 ["currentAvatar"]
        2 JUMPIFNOT                        R1 ; [+15]
        3 GETTABLEKS                       R1 R0 K0 ["currentAvatar"]
        5 GETTABLEKS                       R1 R1 K1 ["model"]
        7 JUMPIFNOT                        R1 ; [+7]
        8 GETTABLEKS                       R1 R0 K0 ["currentAvatar"]
       10 GETTABLEKS                       R1 R1 K1 ["model"]
       12 LOADNIL                          R2
       13 SETTABLEKS                       R2 R1 K2 ["Parent"]
       15 LOADNIL                          R1
       16 SETTABLEKS                       R1 R0 K0 ["currentAvatar"]
       18 GETTABLEKS                       R1 R0 K3 ["worldModel"]
       20 JUMPIFNOT                        R1 ; [+8]
       21 GETTABLEKS                       R1 R0 K3 ["worldModel"]
       23 NAMECALL                         R1 R1 K4 ["Destroy"]
       25 CALL                             R1 1 0
       26 LOADNIL                          R1
       27 SETTABLEKS                       R1 R0 K3 ["worldModel"]
       29 GETTABLEKS                       R1 R0 K5 ["PreviewModelChangedHandle"]
       31 JUMPIFNOT                        R1 ; [+8]
       32 GETTABLEKS                       R1 R0 K5 ["PreviewModelChangedHandle"]
       34 NAMECALL                         R1 R1 K6 ["Disconnect"]
       36 CALL                             R1 1 0
       37 LOADNIL                          R1
       38 SETTABLEKS                       R1 R0 K5 ["PreviewModelChangedHandle"]
       40 GETTABLEKS                       R1 R0 K7 ["thumbnailModelClones"]
       42 JUMPIFNOT                        R1 ; [+15]
       43 GETIMPORT                        R1 K9 [ipairs]
       45 GETTABLEKS                       R2 R0 K7 ["thumbnailModelClones"]
       47 CALL                             R1 1 3
       48 FORGPREP_INEXT                   R1
       49 NAMECALL                         R6 R5 K4 ["Destroy"]
       51 CALL                             R6 1 0
       52 FORGLOOP                         R1 2 [inext] ; [-4]
       54 NEWTABLE                         R1 0 0
       56 SETTABLEKS                       R1 R0 K7 ["thumbnailModelClones"]
       58 GETTABLEKS                       R1 R0 K10 ["camera"]
       60 JUMPIFNOT                        R1 ; [+8]
       61 GETTABLEKS                       R1 R0 K10 ["camera"]
       63 NAMECALL                         R1 R1 K4 ["Destroy"]
       65 CALL                             R1 1 0
       66 LOADNIL                          R1
       67 SETTABLEKS                       R1 R0 K10 ["camera"]
       69 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Roact"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K1 [script]
       16 GETTABLEKS                       R2 R2 K2 ["Parent"]
       18 GETTABLEKS                       R2 R2 K2 ["Parent"]
       20 GETTABLEKS                       R3 R2 K6 ["Util"]
       22 GETTABLEKS                       R3 R3 K7 ["AccessoryAndBodyToolShared"]
       24 GETIMPORT                        R4 K4 [require]
       26 GETTABLEKS                       R5 R3 K8 ["Constants"]
       28 CALL                             R4 1 1
       29 GETIMPORT                        R5 K4 [require]
       31 GETTABLEKS                       R6 R0 K9 ["Framework"]
       33 CALL                             R5 1 1
       34 GETTABLEKS                       R6 R5 K10 ["ContextServices"]
       36 GETTABLEKS                       R7 R6 K11 ["withContext"]
       38 GETTABLEKS                       R8 R5 K12 ["UI"]
       40 GETTABLEKS                       R8 R8 K13 ["Pane"]
       42 GETTABLEKS                       R9 R5 K12 ["UI"]
       44 GETTABLEKS                       R9 R9 K14 ["IconButton"]
       46 GETTABLEKS                       R10 R5 K12 ["UI"]
       48 GETTABLEKS                       R10 R10 K15 ["AssetRenderModel"]
       50 GETIMPORT                        R11 K4 [require]
       52 GETTABLEKS                       R12 R2 K16 ["Contexts"]
       54 GETTABLEKS                       R12 R12 K17 ["PreviewContext"]
       56 CALL                             R11 1 1
       57 GETIMPORT                        R12 K4 [require]
       59 GETTABLEKS                       R13 R2 K18 ["Components"]
       61 GETTABLEKS                       R13 R13 K19 ["PreviewAvatarWheel"]
       63 CALL                             R12 1 1
       64 GETIMPORT                        R13 K4 [require]
       66 GETTABLEKS                       R14 R2 K18 ["Components"]
       68 GETTABLEKS                       R14 R14 K20 ["PreviewRenderModel"]
       70 CALL                             R13 1 1
       71 GETIMPORT                        R14 K4 [require]
       73 GETTABLEKS                       R15 R2 K18 ["Components"]
       75 GETTABLEKS                       R15 R15 K21 ["LayerOrderManager"]
       77 CALL                             R14 1 1
       78 GETIMPORT                        R15 K4 [require]
       80 GETTABLEKS                       R16 R2 K18 ["Components"]
       82 GETTABLEKS                       R16 R16 K22 ["LayerTile"]
       84 CALL                             R15 1 1
       85 GETTABLEKS                       R16 R1 K23 ["PureComponent"]
       87 LOADK                            R18 K24 ["PreviewViewportFrame"]
       88 NAMECALL                         R16 R16 K25 ["extend"]
       90 CALL                             R16 2 1
       91 DUPTABLE                         R17 K32 [{["LayerOrderManagerCapacity"], ["PreviewAvatarWheelCapacity"], ["ShowEmptyBoxes"] = True, ["FocusDirection"] = {0, 0, -1}}]
       92 GETTABLEKS                       R18 R4 K33 ["LAYER_LIMIT"]
       94 SETTABLEKS                       R18 R17 K26 ["LayerOrderManagerCapacity"]
       96 GETTABLEKS                       R18 R4 K34 ["AVATAR_LIMIT"]
       98 SETTABLEKS                       R18 R17 K27 ["PreviewAvatarWheelCapacity"]
      100 SETTABLEKS                       R17 R16 K35 ["defaultProps"]
      102 DUPCLOSURE                       R17 K36 [PROTO_6]
      103 SETTABLEKS                       R17 R16 K37 ["init"]
      105 DUPCLOSURE                       R17 K38 [PROTO_7]
      106 CAPTURE                          VAL R1
      107 CAPTURE                          VAL R8
      108 CAPTURE                          VAL R10
      109 CAPTURE                          VAL R14
      110 CAPTURE                          VAL R15
      111 CAPTURE                          VAL R12
      112 CAPTURE                          VAL R9
      113 SETTABLEKS                       R17 R16 K39 ["render"]
      115 DUPCLOSURE                       R17 K40 [PROTO_8]
      116 SETTABLEKS                       R17 R16 K41 ["didMount"]
      118 DUPCLOSURE                       R17 K42 [PROTO_9]
      119 SETTABLEKS                       R17 R16 K43 ["didUpdate"]
      121 DUPCLOSURE                       R17 K44 [PROTO_10]
      122 SETTABLEKS                       R17 R16 K45 ["willUnmount"]
      124 MOVE                             R17 R7
      125 DUPTABLE                         R18 K47 [{"Stylizer", "PreviewContext"}]
      126 GETTABLEKS                       R19 R6 K46 ["Stylizer"]
      128 SETTABLEKS                       R19 R18 K46 ["Stylizer"]
      130 SETTABLEKS                       R11 R18 K17 ["PreviewContext"]
      132 CALL                             R17 1 1
      133 MOVE                             R18 R16
      134 CALL                             R17 1 1
      135 MOVE                             R16 R17
      136 RETURN                           R16 1
