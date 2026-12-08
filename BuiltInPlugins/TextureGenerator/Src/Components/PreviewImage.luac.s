PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 LOADK                            R4 K1 ["PromptSelectorWithPreview"]
        6 NAMECALL                         R2 R2 K0 ["use"]
        8 CALL                             R2 2 1
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K2 ["useState"]
       12 LOADB                            R4 0
       13 CALL                             R3 1 2
       14 GETTABLEKS                       R5 R0 K3 ["ImageId"]
       16 JUMPIFNOT                        R5 ; [+6]
       17 GETTABLEKS                       R6 R0 K3 ["ImageId"]
       19 JUMPIFNOTEQKS                    R6 K4 [""] ; [+2]
       21 LOADB                            R5 0 +1
       22 LOADB                            R5 1
       23 AND                              R6 R5 R3
       24 GETUPVAL                         R7 2
       25 GETTABLEKS                       R7 R7 K5 ["createElement"]
       27 LOADK                            R8 K6 ["ImageLabel"]
       28 NEWTABLE                         R9 8 0
       30 LOADN                            R10 1
       31 SETTABLEKS                       R10 R9 K7 ["ZIndex"]
       33 GETIMPORT                        R10 K10 [UDim2.fromOffset]
       35 GETTABLEKS                       R11 R2 K11 ["PreviewSize"]
       37 GETTABLEKS                       R12 R2 K11 ["PreviewSize"]
       39 CALL                             R10 2 1
       40 SETTABLEKS                       R10 R9 K12 ["Size"]
       42 LOADK                            R10 K4 [""]
       43 SETTABLEKS                       R10 R9 K13 ["Image"]
       45 GETUPVAL                         R10 2
       46 GETTABLEKS                       R10 R10 K14 ["Event"]
       48 GETTABLEKS                       R10 R10 K15 ["MouseEnter"]
       50 NEWCLOSURE                       R11 P0
       51 CAPTURE                          VAL R4
       52 SETTABLE                         R11 R9 R10
       53 GETUPVAL                         R10 2
       54 GETTABLEKS                       R10 R10 K14 ["Event"]
       56 GETTABLEKS                       R10 R10 K16 ["MouseLeave"]
       58 NEWCLOSURE                       R11 P1
       59 CAPTURE                          VAL R4
       60 SETTABLE                         R11 R9 R10
       61 DUPTABLE                         R10 K20 [{"PreviewNoImageSign", "PreviewContentContainer", "Toolbar"}]
       62 NOT                              R11 R5
       63 JUMPIFNOT                        R11 ; [+52]
       64 GETUPVAL                         R11 2
       65 GETTABLEKS                       R11 R11 K5 ["createElement"]
       67 LOADK                            R12 K21 ["Frame"]
       68 DUPTABLE                         R13 K24 [{["ZIndex"] = 2, ["Size"], ["BackgroundColor3"]}]
       69 GETIMPORT                        R14 K26 [UDim2.fromScale]
       71 LOADN                            R15 1
       72 LOADN                            R16 1
       73 CALL                             R14 2 1
       74 SETTABLEKS                       R14 R13 K12 ["Size"]
       76 GETTABLEKS                       R14 R2 K27 ["ImportImageBackground"]
       78 SETTABLEKS                       R14 R13 K23 ["BackgroundColor3"]
       80 DUPTABLE                         R14 K29 [{"NoImageText"}]
       81 GETUPVAL                         R15 2
       82 GETTABLEKS                       R15 R15 K5 ["createElement"]
       84 GETUPVAL                         R16 3
       85 DUPTABLE                         R17 K36 [{["Size"], ["TextXAlignment"], ["TextSize"], ["Text"], ["TextWrapped"] = True, ["TextColor"]}]
       86 GETIMPORT                        R18 K26 [UDim2.fromScale]
       88 LOADN                            R19 1
       89 LOADN                            R20 1
       90 CALL                             R18 2 1
       91 SETTABLEKS                       R18 R17 K12 ["Size"]
       93 GETIMPORT                        R18 K39 [Enum.TextXAlignment.Center]
       95 SETTABLEKS                       R18 R17 K30 ["TextXAlignment"]
       97 GETTABLEKS                       R18 R2 K40 ["TextHeight"]
       99 SETTABLEKS                       R18 R17 K31 ["TextSize"]
      101 LOADK                            R20 K41 ["ImportImage"]
      102 LOADK                            R21 K42 ["NoImageSelected"]
      103 NAMECALL                         R18 R1 K43 ["getText"]
      105 CALL                             R18 3 1
      106 SETTABLEKS                       R18 R17 K32 ["Text"]
      108 GETTABLEKS                       R18 R2 K44 ["ButtonIconColor"]
      110 SETTABLEKS                       R18 R17 K35 ["TextColor"]
      112 CALL                             R15 2 1
      113 SETTABLEKS                       R15 R14 K28 ["NoImageText"]
      115 CALL                             R11 3 1
      116 SETTABLEKS                       R11 R10 K17 ["PreviewNoImageSign"]
      118 MOVE                             R11 R5
      119 JUMPIFNOT                        R11 ; [+33]
      120 GETUPVAL                         R11 2
      121 GETTABLEKS                       R11 R11 K5 ["createElement"]
      123 LOADK                            R12 K21 ["Frame"]
      124 DUPTABLE                         R13 K45 [{["ZIndex"] = 2, ["Size"]}]
      125 GETIMPORT                        R14 K26 [UDim2.fromScale]
      127 LOADN                            R15 1
      128 LOADN                            R16 1
      129 CALL                             R14 2 1
      130 SETTABLEKS                       R14 R13 K12 ["Size"]
      132 DUPTABLE                         R14 K47 [{"PreviewContent"}]
      133 GETUPVAL                         R15 2
      134 GETTABLEKS                       R15 R15 K5 ["createElement"]
      136 GETUPVAL                         R16 4
      137 DUPTABLE                         R17 K48 [{"Size", "Image"}]
      138 GETIMPORT                        R18 K26 [UDim2.fromScale]
      140 LOADN                            R19 1
      141 LOADN                            R20 1
      142 CALL                             R18 2 1
      143 SETTABLEKS                       R18 R17 K12 ["Size"]
      145 GETTABLEKS                       R18 R0 K3 ["ImageId"]
      147 SETTABLEKS                       R18 R17 K13 ["Image"]
      149 CALL                             R15 2 1
      150 SETTABLEKS                       R15 R14 K46 ["PreviewContent"]
      152 CALL                             R11 3 1
      153 SETTABLEKS                       R11 R10 K18 ["PreviewContentContainer"]
      155 GETUPVAL                         R11 2
      156 GETTABLEKS                       R11 R11 K5 ["createElement"]
      158 LOADK                            R12 K21 ["Frame"]
      159 DUPTABLE                         R13 K56 [{["ZIndex"] = 3, ["AnchorPoint"], ["Position"], ["Size"], ["Visible"], ["BackgroundTransparency"], ["BorderSizePixel"] = 0, ["BackgroundColor3"]}]
      160 GETIMPORT                        R14 K59 [Vector2.new]
      162 LOADN                            R15 0
      163 LOADN                            R16 1
      164 CALL                             R14 2 1
      165 SETTABLEKS                       R14 R13 K50 ["AnchorPoint"]
      167 GETIMPORT                        R14 K26 [UDim2.fromScale]
      169 LOADN                            R15 0
      170 LOADN                            R16 1
      171 CALL                             R14 2 1
      172 SETTABLEKS                       R14 R13 K51 ["Position"]
      174 GETIMPORT                        R14 K60 [UDim2.new]
      176 LOADN                            R15 1
      177 LOADN                            R16 0
      178 LOADN                            R17 0
      179 GETTABLEKS                       R18 R2 K61 ["ToolbarHeight"]
      181 CALL                             R14 4 1
      182 SETTABLEKS                       R14 R13 K12 ["Size"]
      184 SETTABLEKS                       R6 R13 K52 ["Visible"]
      186 GETTABLEKS                       R14 R2 K62 ["ToolbarTransparency"]
      188 SETTABLEKS                       R14 R13 K53 ["BackgroundTransparency"]
      190 GETTABLEKS                       R14 R2 K63 ["ToolbarBackgroundColor"]
      192 SETTABLEKS                       R14 R13 K23 ["BackgroundColor3"]
      194 DUPTABLE                         R14 K65 [{"ClearButton"}]
      195 GETUPVAL                         R15 2
      196 GETTABLEKS                       R15 R15 K5 ["createElement"]
      198 GETUPVAL                         R16 5
      199 NEWTABLE                         R17 2 0
      201 GETTABLEKS                       R18 R2 K66 ["ClearIcon"]
      203 SETTABLEKS                       R18 R17 K67 ["Icon"]
      205 GETUPVAL                         R18 2
      206 GETTABLEKS                       R18 R18 K14 ["Event"]
      208 GETTABLEKS                       R18 R18 K68 ["Activated"]
      210 GETTABLEKS                       R19 R0 K69 ["ClearSelection"]
      212 SETTABLE                         R19 R17 R18
      213 CALL                             R15 2 1
      214 SETTABLEKS                       R15 R14 K64 ["ClearButton"]
      216 CALL                             R11 3 1
      217 SETTABLEKS                       R11 R10 K19 ["Toolbar"]
      219 CALL                             R7 3 -1
      220 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TextureGenerator"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["ContextServices"]
       23 GETTABLEKS                       R4 R3 K10 ["Localization"]
       25 GETTABLEKS                       R5 R2 K11 ["Style"]
       27 GETTABLEKS                       R5 R5 K12 ["Stylizer"]
       29 GETTABLEKS                       R6 R2 K13 ["UI"]
       31 GETTABLEKS                       R7 R6 K14 ["Image"]
       33 GETTABLEKS                       R8 R6 K15 ["TextLabel"]
       35 GETTABLEKS                       R9 R0 K16 ["Src"]
       37 GETTABLEKS                       R9 R9 K17 ["Components"]
       39 GETIMPORT                        R10 K5 [require]
       41 GETTABLEKS                       R11 R9 K18 ["PreviewToolbarButton"]
       43 CALL                             R10 1 1
       44 DUPCLOSURE                       R11 K19 [PROTO_2]
       45 CAPTURE                          VAL R4
       46 CAPTURE                          VAL R5
       47 CAPTURE                          VAL R1
       48 CAPTURE                          VAL R8
       49 CAPTURE                          VAL R7
       50 CAPTURE                          VAL R10
       51 RETURN                           R11 1
