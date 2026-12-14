PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+22]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["Utility"]
        6 GETTABLEKS                       R0 R0 K1 ["getTokens"]
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K2 ["Enums"]
       11 GETTABLEKS                       R1 R1 K3 ["ColorMode"]
       13 GETTABLEKS                       R1 R1 K4 ["Dark"]
       15 GETUPVAL                         R2 1
       16 GETTABLEKS                       R2 R2 K2 ["Enums"]
       18 GETTABLEKS                       R2 R2 K5 ["Device"]
       20 GETTABLEKS                       R2 R2 K6 ["Desktop"]
       22 CALL                             R0 2 1
       23 SETUPVAL                         R0 0
       24 GETUPVAL                         R0 0
       25 RETURN                           R0 1

PROTO_1:
        0 LOADK                            R3 K0 ["&"]
        1 LOADK                            R4 K1 ["&amp;"]
        2 NAMECALL                         R1 R0 K2 ["gsub"]
        4 CALL                             R1 3 1
        5 LOADK                            R3 K3 ["<"]
        6 LOADK                            R4 K4 ["&lt;"]
        7 NAMECALL                         R1 R1 K2 ["gsub"]
        9 CALL                             R1 3 1
       10 LOADK                            R3 K5 [">"]
       11 LOADK                            R4 K6 ["&gt;"]
       12 NAMECALL                         R1 R1 K2 ["gsub"]
       14 CALL                             R1 3 1
       15 LOADK                            R3 K7 ["\""]
       16 LOADK                            R4 K8 ["&quot;"]
       17 NAMECALL                         R1 R1 K2 ["gsub"]
       19 CALL                             R1 3 1
       20 LOADK                            R3 K9 ["'"]
       21 LOADK                            R4 K10 ["&apos;"]
       22 NAMECALL                         R1 R1 K2 ["gsub"]
       24 CALL                             R1 3 1
       25 RETURN                           R1 1

PROTO_2:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R4 R1
        2 GETIMPORT                        R3 K1 [typeof]
        4 CALL                             R3 1 1
        5 JUMPIFNOTEQKS                    R3 K2 ["Color3"] ; [+9]
        7 LOADK                            R2 K3 [" color=\"#%*\""]
        8 NAMECALL                         R4 R1 K4 ["ToHex"]
       10 CALL                             R4 1 1
       11 NAMECALL                         R2 R2 K5 ["format"]
       13 CALL                             R2 2 1
       14 JUMP                             ; [+1]
       15 LOADK                            R2 K6 [""]
       16 GETUPVAL                         R4 0
       17 JUMPIFNOTEQKNIL                  R4 ; [+22]
       19 GETUPVAL                         R4 1
       20 GETTABLEKS                       R4 R4 K7 ["Utility"]
       22 GETTABLEKS                       R4 R4 K8 ["getTokens"]
       24 GETUPVAL                         R5 1
       25 GETTABLEKS                       R5 R5 K9 ["Enums"]
       27 GETTABLEKS                       R5 R5 K10 ["ColorMode"]
       29 GETTABLEKS                       R5 R5 K11 ["Dark"]
       31 GETUPVAL                         R6 1
       32 GETTABLEKS                       R6 R6 K9 ["Enums"]
       34 GETTABLEKS                       R6 R6 K12 ["Device"]
       36 GETTABLEKS                       R6 R6 K13 ["Desktop"]
       38 CALL                             R4 2 1
       39 SETUPVAL                         R4 0
       40 GETUPVAL                         R3 0
       41 GETTABLEKS                       R3 R3 K14 ["Typography"]
       43 GETTABLEKS                       R3 R3 K15 ["BodySmall"]
       45 GETTABLEKS                       R3 R3 K16 ["FontSize"]
       47 LOADK                            R4 K17 ["<font family=\"rbxasset://fonts/families/BuilderMono.json\" size=\"%*\"%*>%*</font>"]
       48 MOVE                             R6 R3
       49 MOVE                             R7 R2
       50 GETUPVAL                         R8 2
       51 MOVE                             R9 R0
       52 CALL                             R8 1 1
       53 NAMECALL                         R4 R4 K5 ["format"]
       55 CALL                             R4 4 1
       56 RETURN                           R4 1

PROTO_3:
        0 GETTABLEKS                       R3 R1 K0 ["targetName"]
        2 GETTABLEKS                       R4 R1 K1 ["isMainPlace"]
        4 JUMPIFNOT                        R4 ; [+7]
        5 LOADK                            R6 K2 ["BranchOverwriteWarning"]
        6 LOADK                            R7 K3 ["MainBranchName"]
        7 NAMECALL                         R4 R0 K4 ["getText"]
        9 CALL                             R4 3 1
       10 MOVE                             R3 R4
       11 JUMP                             ; [+8]
       12 JUMPIFNOTEQKNIL                  R3 ; [+7]
       14 LOADK                            R6 K2 ["BranchOverwriteWarning"]
       15 LOADK                            R7 K5 ["UnnamedBranch"]
       16 NAMECALL                         R4 R0 K4 ["getText"]
       18 CALL                             R4 3 1
       19 MOVE                             R3 R4
       20 LOADK                            R6 K2 ["BranchOverwriteWarning"]
       21 LOADK                            R7 K6 ["ReplaceTargetBranch"]
       22 NAMECALL                         R4 R0 K4 ["getText"]
       24 CALL                             R4 3 1
       25 LOADK                            R7 K2 ["BranchOverwriteWarning"]
       26 LOADK                            R8 K7 ["Body"]
       27 DUPTABLE                         R9 K9 [{"targetBranch"}]
       28 FASTCALL1                        TYPEOF R2 ; [+3]
       29 MOVE                             R14 R2
       30 GETIMPORT                        R13 K11 [typeof]
       32 CALL                             R13 1 1
       33 JUMPIFNOTEQKS                    R13 K12 ["Color3"] ; [+9]
       35 LOADK                            R12 K13 [" color=\"#%*\""]
       36 NAMECALL                         R14 R2 K14 ["ToHex"]
       38 CALL                             R14 1 1
       39 NAMECALL                         R12 R12 K15 ["format"]
       41 CALL                             R12 2 1
       42 JUMP                             ; [+1]
       43 LOADK                            R12 K16 [""]
       44 GETUPVAL                         R14 0
       45 JUMPIFNOTEQKNIL                  R14 ; [+22]
       47 GETUPVAL                         R14 1
       48 GETTABLEKS                       R14 R14 K17 ["Utility"]
       50 GETTABLEKS                       R14 R14 K18 ["getTokens"]
       52 GETUPVAL                         R15 1
       53 GETTABLEKS                       R15 R15 K19 ["Enums"]
       55 GETTABLEKS                       R15 R15 K20 ["ColorMode"]
       57 GETTABLEKS                       R15 R15 K21 ["Dark"]
       59 GETUPVAL                         R16 1
       60 GETTABLEKS                       R16 R16 K19 ["Enums"]
       62 GETTABLEKS                       R16 R16 K22 ["Device"]
       64 GETTABLEKS                       R16 R16 K23 ["Desktop"]
       66 CALL                             R14 2 1
       67 SETUPVAL                         R14 0
       68 GETUPVAL                         R13 0
       69 GETTABLEKS                       R13 R13 K24 ["Typography"]
       71 GETTABLEKS                       R13 R13 K25 ["BodySmall"]
       73 GETTABLEKS                       R13 R13 K26 ["FontSize"]
       75 LOADK                            R14 K27 ["<font family=\"rbxasset://fonts/families/BuilderMono.json\" size=\"%*\"%*>%*</font>"]
       76 MOVE                             R16 R13
       77 MOVE                             R17 R12
       78 GETUPVAL                         R18 2
       79 MOVE                             R19 R3
       80 CALL                             R18 1 1
       81 NAMECALL                         R14 R14 K15 ["format"]
       83 CALL                             R14 4 1
       84 MOVE                             R10 R14
       85 SETTABLEKS                       R10 R9 K8 ["targetBranch"]
       87 NAMECALL                         R5 R0 K4 ["getText"]
       89 CALL                             R5 4 -1
       90 RETURN                           R4 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnDismiss"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["Enabled"]
        2 JUMPIF                           R1 ; [+4]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["OnDismiss"]
        6 CALL                             R1 0 0
        7 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnDismiss"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnConfirm"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_8:
        0 DUPTABLE                         R1 K4 [{"onClose", "onEnabledChanged", "onCancel", "onConfirm"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 SETTABLEKS                       R2 R1 K0 ["onClose"]
        5 NEWCLOSURE                       R2 P1
        6 CAPTURE                          VAL R0
        7 SETTABLEKS                       R2 R1 K1 ["onEnabledChanged"]
        9 NEWCLOSURE                       R2 P2
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R2 R1 K2 ["onCancel"]
       13 NEWCLOSURE                       R2 P3
       14 CAPTURE                          VAL R0
       15 SETTABLEKS                       R2 R1 K3 ["onConfirm"]
       17 RETURN                           R1 1

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETUPVAL                         R5 0
        7 JUMPIFNOTEQKNIL                  R5 ; [+22]
        9 GETUPVAL                         R5 1
       10 GETTABLEKS                       R5 R5 K3 ["Utility"]
       12 GETTABLEKS                       R5 R5 K4 ["getTokens"]
       14 GETUPVAL                         R6 1
       15 GETTABLEKS                       R6 R6 K5 ["Enums"]
       17 GETTABLEKS                       R6 R6 K6 ["ColorMode"]
       19 GETTABLEKS                       R6 R6 K7 ["Dark"]
       21 GETUPVAL                         R7 1
       22 GETTABLEKS                       R7 R7 K5 ["Enums"]
       24 GETTABLEKS                       R7 R7 K8 ["Device"]
       26 GETTABLEKS                       R7 R7 K9 ["Desktop"]
       28 CALL                             R5 2 1
       29 SETUPVAL                         R5 0
       30 GETUPVAL                         R4 0
       31 GETIMPORT                        R5 K12 [UDim2.fromOffset]
       33 GETTABLEKS                       R6 R4 K13 ["Size"]
       35 GETTABLEKS                       R6 R6 K14 ["Size_3000"]
       37 GETTABLEKS                       R7 R4 K13 ["Size"]
       39 GETTABLEKS                       R7 R7 K15 ["Size_800"]
       41 CALL                             R5 2 1
       42 GETTABLEKS                       R6 R4 K16 ["Padding"]
       44 GETTABLEKS                       R6 R6 K17 ["XLarge"]
       46 GETUPVAL                         R7 2
       47 MOVE                             R8 R3
       48 GETTABLEKS                       R9 R1 K18 ["Warning"]
       50 GETTABLEKS                       R10 R2 K19 ["errorColor"]
       52 CALL                             R7 3 2
       53 GETUPVAL                         R9 3
       54 MOVE                             R10 R1
       55 CALL                             R9 1 1
       56 GETUPVAL                         R10 4
       57 GETTABLEKS                       R10 R10 K20 ["createElement"]
       59 GETUPVAL                         R11 5
       60 NEWTABLE                         R12 8 0
       62 LOADB                            R13 1
       63 SETTABLEKS                       R13 R12 K21 ["Enabled"]
       65 LOADB                            R13 1
       66 SETTABLEKS                       R13 R12 K22 ["Modal"]
       68 LOADB                            R13 0
       69 SETTABLEKS                       R13 R12 K23 ["Resizable"]
       71 GETUPVAL                         R13 6
       72 SETTABLEKS                       R13 R12 K13 ["Size"]
       74 GETUPVAL                         R13 6
       75 SETTABLEKS                       R13 R12 K24 ["MinSize"]
       77 LOADK                            R15 K25 ["BranchOverwriteWarning"]
       78 LOADK                            R16 K26 ["Title"]
       79 NAMECALL                         R13 R3 K27 ["getText"]
       81 CALL                             R13 3 1
       82 SETTABLEKS                       R13 R12 K26 ["Title"]
       84 GETTABLEKS                       R13 R9 K28 ["onClose"]
       86 SETTABLEKS                       R13 R12 K29 ["OnClose"]
       88 GETUPVAL                         R13 4
       89 GETTABLEKS                       R13 R13 K30 ["Change"]
       91 GETTABLEKS                       R13 R13 K21 ["Enabled"]
       93 GETTABLEKS                       R14 R9 K31 ["onEnabledChanged"]
       95 SETTABLE                         R14 R12 R13
       96 DUPTABLE                         R13 K33 [{"Contents"}]
       97 GETUPVAL                         R14 4
       98 GETTABLEKS                       R14 R14 K20 ["createElement"]
      100 GETUPVAL                         R15 7
      101 DUPTABLE                         R16 K39 [{"Size", "BackgroundColor", "Layout", "HorizontalAlignment", "VerticalAlignment", "Padding", "Spacing"}]
      102 GETIMPORT                        R17 K41 [UDim2.fromScale]
      104 LOADN                            R18 1
      105 LOADN                            R19 1
      106 CALL                             R17 2 1
      107 SETTABLEKS                       R17 R16 K13 ["Size"]
      109 GETTABLEKS                       R17 R2 K42 ["backgroundColor"]
      111 SETTABLEKS                       R17 R16 K34 ["BackgroundColor"]
      113 GETIMPORT                        R17 K46 [Enum.FillDirection.Vertical]
      115 SETTABLEKS                       R17 R16 K35 ["Layout"]
      117 GETIMPORT                        R17 K48 [Enum.HorizontalAlignment.Left]
      119 SETTABLEKS                       R17 R16 K36 ["HorizontalAlignment"]
      121 GETIMPORT                        R17 K50 [Enum.VerticalAlignment.Top]
      123 SETTABLEKS                       R17 R16 K37 ["VerticalAlignment"]
      125 SETTABLEKS                       R6 R16 K16 ["Padding"]
      127 SETTABLEKS                       R6 R16 K38 ["Spacing"]
      129 DUPTABLE                         R17 K54 [{"Header", "Body", "Buttons"}]
      130 GETUPVAL                         R18 4
      131 GETTABLEKS                       R18 R18 K20 ["createElement"]
      133 LOADK                            R19 K55 ["TextLabel"]
      134 DUPTABLE                         R20 K67 [{["LayoutOrder"] = 1, ["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["Text"], ["TextXAlignment"], ["TextWrapped"] = True, ["Font"], ["TextSize"], ["TextColor3"]}]
      135 GETIMPORT                        R21 K41 [UDim2.fromScale]
      137 LOADN                            R22 1
      138 LOADN                            R23 0
      139 CALL                             R21 2 1
      140 SETTABLEKS                       R21 R20 K13 ["Size"]
      142 GETIMPORT                        R21 K69 [Enum.AutomaticSize.Y]
      144 SETTABLEKS                       R21 R20 K58 ["AutomaticSize"]
      146 SETTABLEKS                       R7 R20 K60 ["Text"]
      148 GETIMPORT                        R21 K70 [Enum.TextXAlignment.Left]
      150 SETTABLEKS                       R21 R20 K61 ["TextXAlignment"]
      152 GETTABLEKS                       R21 R2 K71 ["listDialog"]
      154 GETTABLEKS                       R21 R21 K72 ["font"]
      156 SETTABLEKS                       R21 R20 K64 ["Font"]
      158 GETTABLEKS                       R21 R4 K73 ["Typography"]
      160 GETTABLEKS                       R21 R21 K74 ["TitleLarge"]
      162 GETTABLEKS                       R21 R21 K75 ["FontSize"]
      164 SETTABLEKS                       R21 R20 K65 ["TextSize"]
      166 GETTABLEKS                       R21 R2 K71 ["listDialog"]
      168 GETTABLEKS                       R21 R21 K76 ["textColor"]
      170 SETTABLEKS                       R21 R20 K66 ["TextColor3"]
      172 CALL                             R18 2 1
      173 SETTABLEKS                       R18 R17 K51 ["Header"]
      175 GETUPVAL                         R18 4
      176 GETTABLEKS                       R18 R18 K20 ["createElement"]
      178 LOADK                            R19 K77 ["ScrollingFrame"]
      179 DUPTABLE                         R20 K87 [{["LayoutOrder"] = 2, ["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["CanvasSize"], ["AutomaticCanvasSize"], ["ScrollingDirection"], ["ScrollBarThickness"] = 6, ["ScrollBarImageColor3"]}]
      180 GETIMPORT                        R21 K41 [UDim2.fromScale]
      182 LOADN                            R22 1
      183 LOADN                            R23 0
      184 CALL                             R21 2 1
      185 SETTABLEKS                       R21 R20 K13 ["Size"]
      187 GETIMPORT                        R21 K89 [UDim2.new]
      189 CALL                             R21 0 1
      190 SETTABLEKS                       R21 R20 K81 ["CanvasSize"]
      192 GETIMPORT                        R21 K69 [Enum.AutomaticSize.Y]
      194 SETTABLEKS                       R21 R20 K82 ["AutomaticCanvasSize"]
      196 GETIMPORT                        R21 K90 [Enum.ScrollingDirection.Y]
      198 SETTABLEKS                       R21 R20 K83 ["ScrollingDirection"]
      200 GETTABLEKS                       R21 R2 K76 ["textColor"]
      202 SETTABLEKS                       R21 R20 K86 ["ScrollBarImageColor3"]
      204 DUPTABLE                         R21 K92 [{"FlexItem", "Text"}]
      205 GETUPVAL                         R22 4
      206 GETTABLEKS                       R22 R22 K20 ["createElement"]
      208 LOADK                            R23 K93 ["UIFlexItem"]
      209 DUPTABLE                         R24 K95 [{"FlexMode"}]
      210 GETIMPORT                        R25 K98 [Enum.UIFlexMode.Fill]
      212 SETTABLEKS                       R25 R24 K94 ["FlexMode"]
      214 CALL                             R22 2 1
      215 SETTABLEKS                       R22 R21 K91 ["FlexItem"]
      217 GETUPVAL                         R22 4
      218 GETTABLEKS                       R22 R22 K20 ["createElement"]
      220 LOADK                            R23 K55 ["TextLabel"]
      221 DUPTABLE                         R24 K101 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["Text"], ["RichText"] = True, ["TextXAlignment"], ["TextYAlignment"], ["TextWrapped"] = True, ["Font"], ["TextSize"], ["TextColor3"]}]
      222 GETIMPORT                        R25 K89 [UDim2.new]
      224 LOADN                            R26 1
      225 LOADN                            R27 -6
      226 LOADN                            R28 0
      227 LOADN                            R29 0
      228 CALL                             R25 4 1
      229 SETTABLEKS                       R25 R24 K13 ["Size"]
      231 GETIMPORT                        R25 K69 [Enum.AutomaticSize.Y]
      233 SETTABLEKS                       R25 R24 K58 ["AutomaticSize"]
      235 SETTABLEKS                       R8 R24 K60 ["Text"]
      237 GETIMPORT                        R25 K70 [Enum.TextXAlignment.Left]
      239 SETTABLEKS                       R25 R24 K61 ["TextXAlignment"]
      241 GETIMPORT                        R25 K102 [Enum.TextYAlignment.Top]
      243 SETTABLEKS                       R25 R24 K100 ["TextYAlignment"]
      245 GETTABLEKS                       R25 R2 K72 ["font"]
      247 SETTABLEKS                       R25 R24 K64 ["Font"]
      249 GETTABLEKS                       R25 R4 K73 ["Typography"]
      251 GETTABLEKS                       R25 R25 K103 ["BodyMedium"]
      253 GETTABLEKS                       R25 R25 K75 ["FontSize"]
      255 SETTABLEKS                       R25 R24 K65 ["TextSize"]
      257 GETTABLEKS                       R25 R2 K76 ["textColor"]
      259 SETTABLEKS                       R25 R24 K66 ["TextColor3"]
      261 CALL                             R22 2 1
      262 SETTABLEKS                       R22 R21 K60 ["Text"]
      264 CALL                             R18 3 1
      265 SETTABLEKS                       R18 R17 K52 ["Body"]
      267 GETUPVAL                         R18 4
      268 GETTABLEKS                       R18 R18 K20 ["createElement"]
      270 GETUPVAL                         R19 7
      271 DUPTABLE                         R20 K106 [{["LayoutOrder"] = 3, ["Size"], ["Layout"], ["HorizontalAlignment"], ["Spacing"] = 10}]
      272 GETIMPORT                        R21 K89 [UDim2.new]
      274 LOADN                            R22 1
      275 LOADN                            R23 0
      276 LOADN                            R24 0
      277 GETTABLEKS                       R25 R5 K68 ["Y"]
      279 GETTABLEKS                       R25 R25 K107 ["Offset"]
      281 CALL                             R21 4 1
      282 SETTABLEKS                       R21 R20 K13 ["Size"]
      284 GETIMPORT                        R21 K109 [Enum.FillDirection.Horizontal]
      286 SETTABLEKS                       R21 R20 K35 ["Layout"]
      288 GETIMPORT                        R21 K111 [Enum.HorizontalAlignment.Right]
      290 SETTABLEKS                       R21 R20 K36 ["HorizontalAlignment"]
      292 DUPTABLE                         R21 K114 [{"SaveAnyway", "Cancel"}]
      293 GETUPVAL                         R22 4
      294 GETTABLEKS                       R22 R22 K20 ["createElement"]
      296 GETUPVAL                         R23 8
      297 DUPTABLE                         R24 K118 [{["LayoutOrder"] = 1, ["Size"], ["Style"] = "RoundDestructive", ["Text"], ["OnClick"]}]
      298 SETTABLEKS                       R5 R24 K13 ["Size"]
      300 LOADK                            R27 K25 ["BranchOverwriteWarning"]
      301 LOADK                            R28 K112 ["SaveAnyway"]
      302 NAMECALL                         R25 R3 K27 ["getText"]
      304 CALL                             R25 3 1
      305 SETTABLEKS                       R25 R24 K60 ["Text"]
      307 GETTABLEKS                       R25 R9 K119 ["onConfirm"]
      309 SETTABLEKS                       R25 R24 K117 ["OnClick"]
      311 CALL                             R22 2 1
      312 SETTABLEKS                       R22 R21 K112 ["SaveAnyway"]
      314 GETUPVAL                         R22 4
      315 GETTABLEKS                       R22 R22 K20 ["createElement"]
      317 GETUPVAL                         R23 8
      318 DUPTABLE                         R24 K121 [{["LayoutOrder"] = 2, ["Size"], ["Style"] = "Round", ["Text"], ["OnClick"]}]
      319 SETTABLEKS                       R5 R24 K13 ["Size"]
      321 LOADK                            R27 K122 ["Button"]
      322 LOADK                            R28 K113 ["Cancel"]
      323 NAMECALL                         R25 R3 K27 ["getText"]
      325 CALL                             R25 3 1
      326 SETTABLEKS                       R25 R24 K60 ["Text"]
      328 GETTABLEKS                       R25 R9 K123 ["onCancel"]
      330 SETTABLEKS                       R25 R24 K117 ["OnClick"]
      332 CALL                             R22 2 1
      333 SETTABLEKS                       R22 R21 K113 ["Cancel"]
      335 CALL                             R18 3 1
      336 SETTABLEKS                       R18 R17 K53 ["Buttons"]
      338 CALL                             R14 3 1
      339 SETTABLEKS                       R14 R13 K32 ["Contents"]
      341 CALL                             R10 3 -1
      342 RETURN                           R10 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Foundation"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K5 ["Packages"]
       27 GETTABLEKS                       R4 R4 K8 ["Framework"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R3 K9 ["ContextServices"]
       32 GETTABLEKS                       R5 R4 K10 ["withContext"]
       34 GETTABLEKS                       R6 R3 K11 ["UI"]
       36 GETTABLEKS                       R7 R6 K12 ["Button"]
       38 GETTABLEKS                       R8 R6 K13 ["Dialog"]
       40 GETTABLEKS                       R9 R6 K14 ["Pane"]
       42 GETIMPORT                        R10 K17 [Vector2.new]
       44 LOADN                            R11 480
       45 LOADN                            R12 290
       46 CALL                             R10 2 1
       47 LOADNIL                          R11
       48 NEWCLOSURE                       R12 P0
       49 CAPTURE                          REF R11
       50 CAPTURE                          VAL R2
       51 GETTABLEKS                       R13 R1 K18 ["PureComponent"]
       53 LOADK                            R15 K19 ["BranchOverwriteWarningDialog"]
       54 NAMECALL                         R13 R13 K20 ["extend"]
       56 CALL                             R13 2 1
       57 DUPCLOSURE                       R14 K21 [PROTO_1]
       58 NEWCLOSURE                       R15 P2
       59 CAPTURE                          REF R11
       60 CAPTURE                          VAL R2
       61 CAPTURE                          VAL R14
       62 NEWCLOSURE                       R16 P3
       63 CAPTURE                          REF R11
       64 CAPTURE                          VAL R2
       65 CAPTURE                          VAL R14
       66 DUPCLOSURE                       R17 K22 [PROTO_8]
       67 NEWCLOSURE                       R18 P5
       68 CAPTURE                          REF R11
       69 CAPTURE                          VAL R2
       70 CAPTURE                          VAL R16
       71 CAPTURE                          VAL R17
       72 CAPTURE                          VAL R1
       73 CAPTURE                          VAL R8
       74 CAPTURE                          VAL R10
       75 CAPTURE                          VAL R9
       76 CAPTURE                          VAL R7
       77 SETTABLEKS                       R18 R13 K23 ["render"]
       79 MOVE                             R18 R5
       80 DUPTABLE                         R19 K26 [{"Stylizer", "Localization"}]
       81 GETTABLEKS                       R20 R4 K24 ["Stylizer"]
       83 SETTABLEKS                       R20 R19 K24 ["Stylizer"]
       85 GETTABLEKS                       R20 R4 K25 ["Localization"]
       87 SETTABLEKS                       R20 R19 K25 ["Localization"]
       89 CALL                             R18 1 1
       90 MOVE                             R19 R13
       91 CALL                             R18 1 1
       92 MOVE                             R13 R18
       93 SETTABLEKS                       R16 R13 K27 ["getText"]
       95 CLOSEUPVALS                      R11
       96 RETURN                           R13 1
