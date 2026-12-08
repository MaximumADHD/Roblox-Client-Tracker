PROTO_0:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K4 ["props"]
        8 GETTABLEKS                       R0 R0 K5 ["Modal"]
       10 GETTABLEKS                       R1 R0 K6 ["onTooltipTriggered"]
       12 GETUPVAL                         R2 1
       13 GETTABLEKS                       R2 R2 K7 ["assetId"]
       15 GETUPVAL                         R3 2
       16 GETTABLEKS                       R3 R3 K8 ["TOOLTIP_TYPE"]
       18 GETTABLEKS                       R3 R3 K9 ["HIGH_QUALITY_BADGE"]
       20 CALL                             R1 2 0
       21 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 DUPTABLE                         R2 K2 [{[1] = False}]
        1 SETTABLEKS                       R2 R0 K3 ["state"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          VAL R1
        6 CAPTURE                          UPVAL U0
        7 SETTABLEKS                       R2 R0 K4 ["onMouseEnter"]
        9 NEWCLOSURE                       R2 P1
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R2 R0 K5 ["onMouseLeave"]
       13 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["assetId"]
        8 GETTABLEKS                       R5 R1 K4 ["isPackage"]
       10 GETTABLEKS                       R6 R1 K5 ["floatLeft"]
       12 GETTABLEKS                       R7 R0 K6 ["onMouseEnter"]
       14 GETTABLEKS                       R8 R0 K7 ["onMouseLeave"]
       16 GETTABLEKS                       R9 R0 K8 ["state"]
       18 GETTABLEKS                       R9 R9 K9 ["isHovered"]
       20 GETTABLEKS                       R10 R1 K10 ["Modal"]
       22 GETTABLEKS                       R10 R10 K11 ["modalStatus"]
       24 MOVE                             R13 R4
       25 GETUPVAL                         R14 0
       26 GETTABLEKS                       R14 R14 K12 ["TOOLTIP_TYPE"]
       28 GETTABLEKS                       R14 R14 K13 ["HIGH_QUALITY_BADGE"]
       30 NAMECALL                         R11 R10 K14 ["canShowCurrentTooltip"]
       32 CALL                             R11 3 1
       33 GETTABLEKS                       R12 R2 K15 ["asset"]
       35 GETTABLEKS                       R12 R12 K16 ["packages"]
       37 JUMPIFNOT                        R5 ; [+108]
       38 GETUPVAL                         R13 1
       39 GETTABLEKS                       R13 R13 K17 ["createElement"]
       41 LOADK                            R14 K18 ["Frame"]
       42 DUPTABLE                         R15 K24 [{"AnchorPoint", "Position", "Size", "BackgroundColor3", "BackgroundTransparency"}]
       43 GETIMPORT                        R16 K27 [Vector2.new]
       45 JUMPIFNOT                        R6 ; [+2]
       46 LOADN                            R17 0
       47 JUMP                             ; [+1]
       48 LOADN                            R17 1
       49 LOADN                            R18 1
       50 CALL                             R16 2 1
       51 SETTABLEKS                       R16 R15 K19 ["AnchorPoint"]
       53 GETIMPORT                        R16 K30 [UDim2.fromScale]
       55 JUMPIFNOT                        R6 ; [+2]
       56 LOADK                            R17 K31 [0.06]
       57 JUMP                             ; [+1]
       58 LOADK                            R17 K32 [0.94]
       59 LOADK                            R18 K32 [0.94]
       60 CALL                             R16 2 1
       61 SETTABLEKS                       R16 R15 K20 ["Position"]
       63 GETUPVAL                         R16 0
       64 GETTABLEKS                       R16 R16 K33 ["PACKAGE_BACKGROUND_SIZE"]
       66 SETTABLEKS                       R16 R15 K21 ["Size"]
       68 GETTABLEKS                       R16 R12 K34 ["backgroundColor"]
       70 SETTABLEKS                       R16 R15 K22 ["BackgroundColor3"]
       72 GETTABLEKS                       R16 R12 K35 ["backgroundTransparency"]
       74 SETTABLEKS                       R16 R15 K23 ["BackgroundTransparency"]
       76 DUPTABLE                         R16 K38 [{"UICorner", "Image"}]
       77 GETUPVAL                         R17 1
       78 GETTABLEKS                       R17 R17 K17 ["createElement"]
       80 LOADK                            R18 K36 ["UICorner"]
       81 DUPTABLE                         R19 K40 [{"CornerRadius"}]
       82 GETIMPORT                        R20 K42 [UDim.new]
       84 LOADN                            R21 0
       85 GETUPVAL                         R22 0
       86 GETTABLEKS                       R22 R22 K43 ["PACKAGE_BACKGROUND_CORNER_RADIUS"]
       88 CALL                             R20 2 1
       89 SETTABLEKS                       R20 R19 K39 ["CornerRadius"]
       91 CALL                             R17 2 1
       92 SETTABLEKS                       R17 R16 K36 ["UICorner"]
       94 GETUPVAL                         R17 1
       95 GETTABLEKS                       R17 R17 K17 ["createElement"]
       97 LOADK                            R18 K44 ["ImageLabel"]
       98 NEWTABLE                         R19 8 0
      100 GETIMPORT                        R20 K27 [Vector2.new]
      102 LOADK                            R21 K45 [0.5]
      103 LOADK                            R22 K45 [0.5]
      104 CALL                             R20 2 1
      105 SETTABLEKS                       R20 R19 K19 ["AnchorPoint"]
      107 GETIMPORT                        R20 K30 [UDim2.fromScale]
      109 LOADK                            R21 K45 [0.5]
      110 LOADK                            R22 K45 [0.5]
      111 CALL                             R20 2 1
      112 SETTABLEKS                       R20 R19 K20 ["Position"]
      114 GETUPVAL                         R20 0
      115 GETTABLEKS                       R20 R20 K46 ["PACKAGE_DETAIL_SIZE"]
      117 SETTABLEKS                       R20 R19 K21 ["Size"]
      119 GETTABLEKS                       R20 R12 K47 ["packageImage"]
      121 SETTABLEKS                       R20 R19 K37 ["Image"]
      123 LOADN                            R20 2
      124 SETTABLEKS                       R20 R19 K48 ["ZIndex"]
      126 LOADN                            R20 1
      127 SETTABLEKS                       R20 R19 K23 ["BackgroundTransparency"]
      129 GETUPVAL                         R20 1
      130 GETTABLEKS                       R20 R20 K49 ["Event"]
      132 GETTABLEKS                       R20 R20 K50 ["MouseEnter"]
      134 SETTABLE                         R7 R19 R20
      135 GETUPVAL                         R20 1
      136 GETTABLEKS                       R20 R20 K49 ["Event"]
      138 GETTABLEKS                       R20 R20 K51 ["MouseLeave"]
      140 SETTABLE                         R8 R19 R20
      141 CALL                             R17 2 1
      142 SETTABLEKS                       R17 R16 K37 ["Image"]
      144 CALL                             R13 3 -1
      145 RETURN                           R13 -1
      146 GETUPVAL                         R13 1
      147 GETTABLEKS                       R13 R13 K17 ["createElement"]
      149 LOADK                            R14 K44 ["ImageLabel"]
      150 NEWTABLE                         R15 8 0
      152 GETIMPORT                        R16 K27 [Vector2.new]
      154 JUMPIFNOT                        R6 ; [+2]
      155 LOADN                            R17 0
      156 JUMP                             ; [+1]
      157 LOADN                            R17 1
      158 LOADN                            R18 1
      159 CALL                             R16 2 1
      160 SETTABLEKS                       R16 R15 K19 ["AnchorPoint"]
      162 LOADN                            R16 1
      163 SETTABLEKS                       R16 R15 K23 ["BackgroundTransparency"]
      165 GETIMPORT                        R16 K30 [UDim2.fromScale]
      167 JUMPIFNOT                        R6 ; [+2]
      168 LOADK                            R17 K31 [0.06]
      169 JUMP                             ; [+1]
      170 LOADK                            R17 K32 [0.94]
      171 LOADK                            R18 K52 [1.06]
      172 CALL                             R16 2 1
      173 SETTABLEKS                       R16 R15 K20 ["Position"]
      175 GETIMPORT                        R16 K54 [UDim2.fromOffset]
      177 GETUPVAL                         R17 0
      178 GETTABLEKS                       R17 R17 K55 ["ASSET_ENDORSED_BADGE_ICON_SIZE"]
      180 GETUPVAL                         R18 0
      181 GETTABLEKS                       R18 R18 K55 ["ASSET_ENDORSED_BADGE_ICON_SIZE"]
      183 CALL                             R16 2 1
      184 SETTABLEKS                       R16 R15 K21 ["Size"]
      186 GETUPVAL                         R16 2
      187 GETTABLEKS                       R16 R16 K56 ["ENDORSED_BADGE_ICON"]
      189 SETTABLEKS                       R16 R15 K37 ["Image"]
      191 LOADN                            R16 2
      192 SETTABLEKS                       R16 R15 K48 ["ZIndex"]
      194 GETUPVAL                         R16 1
      195 GETTABLEKS                       R16 R16 K49 ["Event"]
      197 GETTABLEKS                       R16 R16 K50 ["MouseEnter"]
      199 SETTABLE                         R7 R15 R16
      200 GETUPVAL                         R16 1
      201 GETTABLEKS                       R16 R16 K49 ["Event"]
      203 GETTABLEKS                       R16 R16 K51 ["MouseLeave"]
      205 SETTABLE                         R8 R15 R16
      206 DUPTABLE                         R16 K58 [{"TooltipWrapper"}]
      207 MOVE                             R17 R9
      208 JUMPIFNOT                        R17 ; [+17]
      209 GETUPVAL                         R17 1
      210 GETTABLEKS                       R17 R17 K17 ["createElement"]
      212 GETUPVAL                         R18 3
      213 DUPTABLE                         R19 K60 [{"Text", "canShowCurrentTooltip", "isHovered"}]
      214 LOADK                            R22 K61 ["General"]
      215 LOADK                            R23 K62 ["EndorseBadgeTooltipText"]
      216 NAMECALL                         R20 R3 K63 ["getText"]
      218 CALL                             R20 3 1
      219 SETTABLEKS                       R20 R19 K59 ["Text"]
      221 SETTABLEKS                       R11 R19 K14 ["canShowCurrentTooltip"]
      223 SETTABLEKS                       R9 R19 K9 ["isHovered"]
      225 CALL                             R17 2 1
      226 SETTABLEKS                       R17 R16 K57 ["TooltipWrapper"]
      228 CALL                             R13 3 -1
      229 RETURN                           R13 -1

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
       20 GETTABLEKS                       R4 R1 K7 ["Framework"]
       22 CALL                             R3 1 1
       23 GETTABLEKS                       R4 R3 K8 ["ContextServices"]
       25 GETTABLEKS                       R5 R4 K9 ["withContext"]
       27 GETIMPORT                        R6 K5 [require]
       29 GETTABLEKS                       R7 R0 K10 ["Src"]
       31 GETTABLEKS                       R7 R7 K11 ["Util"]
       33 GETTABLEKS                       R7 R7 K12 ["Constants"]
       35 CALL                             R6 1 1
       36 GETIMPORT                        R7 K5 [require]
       38 GETTABLEKS                       R8 R0 K10 ["Src"]
       40 GETTABLEKS                       R8 R8 K11 ["Util"]
       42 GETTABLEKS                       R8 R8 K13 ["Images"]
       44 CALL                             R7 1 1
       45 GETIMPORT                        R8 K5 [require]
       47 GETTABLEKS                       R9 R0 K10 ["Src"]
       49 GETTABLEKS                       R9 R9 K8 ["ContextServices"]
       51 GETTABLEKS                       R9 R9 K14 ["ModalContext"]
       53 CALL                             R8 1 1
       54 GETIMPORT                        R9 K5 [require]
       56 GETTABLEKS                       R10 R0 K10 ["Src"]
       58 GETTABLEKS                       R10 R10 K15 ["Components"]
       60 GETTABLEKS                       R10 R10 K16 ["TooltipWrapper"]
       62 CALL                             R9 1 1
       63 GETTABLEKS                       R10 R2 K17 ["PureComponent"]
       65 LOADK                            R12 K18 ["AssetIconBadge"]
       66 NAMECALL                         R10 R10 K19 ["extend"]
       68 CALL                             R10 2 1
       69 DUPCLOSURE                       R11 K20 [PROTO_2]
       70 CAPTURE                          VAL R6
       71 SETTABLEKS                       R11 R10 K21 ["init"]
       73 DUPCLOSURE                       R11 K22 [PROTO_3]
       74 CAPTURE                          VAL R6
       75 CAPTURE                          VAL R2
       76 CAPTURE                          VAL R7
       77 CAPTURE                          VAL R9
       78 SETTABLEKS                       R11 R10 K23 ["render"]
       80 MOVE                             R11 R5
       81 DUPTABLE                         R12 K27 [{"Stylizer", "Localization", "Modal"}]
       82 GETTABLEKS                       R13 R4 K24 ["Stylizer"]
       84 SETTABLEKS                       R13 R12 K24 ["Stylizer"]
       86 GETTABLEKS                       R13 R4 K25 ["Localization"]
       88 SETTABLEKS                       R13 R12 K25 ["Localization"]
       90 SETTABLEKS                       R8 R12 K26 ["Modal"]
       92 CALL                             R11 1 1
       93 MOVE                             R12 R10
       94 CALL                             R11 1 1
       95 MOVE                             R10 R11
       96 RETURN                           R10 1
