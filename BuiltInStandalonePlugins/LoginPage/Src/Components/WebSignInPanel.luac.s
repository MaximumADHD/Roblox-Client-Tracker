PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["createElement"]
        3 GETUPVAL                         R3 1
        4 DUPTABLE                         R4 K7 [{"Image", "ImageContent", "Size", "ScaleType", "Position", "LayoutOrder"}]
        5 GETTABLEKS                       R5 R0 K1 ["Image"]
        7 SETTABLEKS                       R5 R4 K1 ["Image"]
        9 GETTABLEKS                       R5 R0 K2 ["ImageContent"]
       11 SETTABLEKS                       R5 R4 K2 ["ImageContent"]
       13 GETIMPORT                        R5 K10 [UDim2.fromOffset]
       15 LOADN                            R6 250
       16 LOADN                            R7 27
       17 CALL                             R5 2 1
       18 SETTABLEKS                       R5 R4 K3 ["Size"]
       20 GETTABLEKS                       R5 R0 K4 ["ScaleType"]
       22 SETTABLEKS                       R5 R4 K4 ["ScaleType"]
       24 GETTABLEKS                       R5 R1 K5 ["Position"]
       26 SETTABLEKS                       R5 R4 K5 ["Position"]
       28 GETTABLEKS                       R5 R1 K6 ["LayoutOrder"]
       30 SETTABLEKS                       R5 R4 K6 ["LayoutOrder"]
       32 CALL                             R2 2 -1
       33 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 LOADK                            R2 K1 ["ImageLabel"]
        4 DUPTABLE                         R3 K9 [{["Image"], ["Size"], ["BackgroundTransparency"] = 1, ["ScaleType"], ["Position"], ["LayoutOrder"]}]
        5 GETUPVAL                         R4 1
        6 GETTABLEKS                       R4 R4 K10 ["STUDIO_LOCKUP_IMAGE"]
        8 SETTABLEKS                       R4 R3 K2 ["Image"]
       10 GETIMPORT                        R4 K13 [UDim2.fromOffset]
       12 LOADN                            R5 250
       13 LOADN                            R6 27
       14 CALL                             R4 2 1
       15 SETTABLEKS                       R4 R3 K3 ["Size"]
       17 GETIMPORT                        R4 K16 [Enum.ScaleType.Fit]
       19 SETTABLEKS                       R4 R3 K6 ["ScaleType"]
       21 GETTABLEKS                       R4 R0 K7 ["Position"]
       23 SETTABLEKS                       R4 R3 K7 ["Position"]
       25 GETTABLEKS                       R4 R0 K8 ["LayoutOrder"]
       27 SETTABLEKS                       R4 R3 K8 ["LayoutOrder"]
       29 CALL                             R1 2 -1
       30 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["BeginLoginPageFlowAsync"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["OpenAuthorizationUrlAsync"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_4:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R0 K1 [pcall]
        5 CALL                             R0 1 2
        6 JUMPIFNOT                        R0 ; [+2]
        7 MOVE                             R2 R1
        8 JUMP                             ; [+1]
        9 LOADK                            R2 K2 [""]
       10 NEWCLOSURE                       R4 P1
       11 CAPTURE                          UPVAL U0
       12 FASTPCALL                        pcall 1 ; [+2]
       13 GETIMPORT                        R3 K1 [pcall]
       15 CALL                             R3 1 2
       16 JUMPIFNOT                        R3 ; [+6]
       17 GETUPVAL                         R5 1
       18 GETTABLEKS                       R5 R5 K3 ["reportLoginBrowserOpenedSuccess"]
       20 MOVE                             R6 R2
       21 CALL                             R5 1 0
       22 RETURN                           R0 0
       23 GETUPVAL                         R5 1
       24 GETTABLEKS                       R5 R5 K4 ["reportLoginBrowserOpenedFailed"]
       26 MOVE                             R6 R2
       27 FASTCALL1                        TOSTRING R4 ; [+3]
       28 MOVE                             R8 R4
       29 GETIMPORT                        R7 K6 [tostring]
       31 CALL                             R7 1 1
       32 CALL                             R5 2 0
       33 GETIMPORT                        R5 K8 [warn]
       35 LOADK                            R7 K9 ["OpenAuthorizationUrlAsync failed: "]
       36 FASTCALL1                        TOSTRING R4 ; [+3]
       37 MOVE                             R9 R4
       38 GETIMPORT                        R8 K6 [tostring]
       40 CALL                             R8 1 1
       41 CONCAT                           R6 R7 R8
       42 CALL                             R5 1 0
       43 RETURN                           R0 0

PROTO_5:
        0 GETIMPORT                        R0 K2 [task.spawn]
        2 NEWCLOSURE                       R1 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["BeginLoginPageFlowAsync"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["OpenSignUpInExternalBrowserAsync"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_8:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R0 K1 [pcall]
        5 CALL                             R0 1 2
        6 JUMPIFNOT                        R0 ; [+2]
        7 MOVE                             R2 R1
        8 JUMP                             ; [+1]
        9 LOADK                            R2 K2 [""]
       10 NEWCLOSURE                       R4 P1
       11 CAPTURE                          UPVAL U0
       12 FASTPCALL                        pcall 1 ; [+2]
       13 GETIMPORT                        R3 K1 [pcall]
       15 CALL                             R3 1 2
       16 JUMPIFNOT                        R3 ; [+6]
       17 GETUPVAL                         R5 1
       18 GETTABLEKS                       R5 R5 K3 ["reportSignUpBrowserOpenedSuccess"]
       20 MOVE                             R6 R2
       21 CALL                             R5 1 0
       22 RETURN                           R0 0
       23 GETUPVAL                         R5 1
       24 GETTABLEKS                       R5 R5 K4 ["reportSignUpBrowserOpenedFailed"]
       26 MOVE                             R6 R2
       27 FASTCALL1                        TOSTRING R4 ; [+3]
       28 MOVE                             R8 R4
       29 GETIMPORT                        R7 K6 [tostring]
       31 CALL                             R7 1 1
       32 CALL                             R5 2 0
       33 GETIMPORT                        R5 K8 [warn]
       35 LOADK                            R7 K9 ["OpenSignUpInExternalBrowserAsync failed: "]
       36 FASTCALL1                        TOSTRING R4 ; [+3]
       37 MOVE                             R9 R4
       38 GETIMPORT                        R8 K6 [tostring]
       40 CALL                             R8 1 1
       41 CONCAT                           R6 R7 R8
       42 CALL                             R5 1 0
       43 RETURN                           R0 0

PROTO_9:
        0 GETIMPORT                        R0 K2 [task.spawn]
        2 NEWCLOSURE                       R1 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_10:
        0 NEWCLOSURE                       R10 P0
        1 CAPTURE                          VAL R8
        2 CAPTURE                          UPVAL U0
        3 GETUPVAL                         R11 1
        4 GETTABLEKS                       R11 R11 K0 ["createElement"]
        6 LOADK                            R12 K1 ["Frame"]
        7 DUPTABLE                         R13 K11 [{["Size"], ["AutomaticSize"], ["AnchorPoint"], ["Position"], ["LayoutOrder"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
        8 GETIMPORT                        R14 K14 [UDim2.fromScale]
       10 LOADN                            R15 1
       11 LOADN                            R16 0
       12 CALL                             R14 2 1
       13 SETTABLEKS                       R14 R13 K2 ["Size"]
       15 GETIMPORT                        R14 K17 [Enum.AutomaticSize.Y]
       17 SETTABLEKS                       R14 R13 K3 ["AutomaticSize"]
       19 SETTABLEKS                       R5 R13 K4 ["AnchorPoint"]
       21 SETTABLEKS                       R6 R13 K5 ["Position"]
       23 SETTABLEKS                       R9 R13 K6 ["LayoutOrder"]
       25 DUPTABLE                         R14 K22 [{"Layout", "Padding", "HeadingBody", "FirstStep"}]
       26 GETUPVAL                         R15 1
       27 GETTABLEKS                       R15 R15 K0 ["createElement"]
       29 LOADK                            R16 K23 ["UIListLayout"]
       30 DUPTABLE                         R17 K27 [{"SortOrder", "FillDirection", "HorizontalAlignment", "Padding"}]
       31 GETIMPORT                        R18 K28 [Enum.SortOrder.LayoutOrder]
       33 SETTABLEKS                       R18 R17 K24 ["SortOrder"]
       35 GETIMPORT                        R18 K30 [Enum.FillDirection.Vertical]
       37 SETTABLEKS                       R18 R17 K25 ["FillDirection"]
       39 GETIMPORT                        R18 K32 [Enum.HorizontalAlignment.Left]
       41 SETTABLEKS                       R18 R17 K26 ["HorizontalAlignment"]
       43 GETIMPORT                        R18 K35 [UDim.new]
       45 LOADN                            R19 0
       46 MOVE                             R20 R3
       47 CALL                             R18 2 1
       48 SETTABLEKS                       R18 R17 K19 ["Padding"]
       50 CALL                             R15 2 1
       51 SETTABLEKS                       R15 R14 K18 ["Layout"]
       53 GETUPVAL                         R15 1
       54 GETTABLEKS                       R15 R15 K0 ["createElement"]
       56 LOADK                            R16 K36 ["UIPadding"]
       57 DUPTABLE                         R17 K39 [{"PaddingLeft", "PaddingRight"}]
       58 GETIMPORT                        R18 K35 [UDim.new]
       60 LOADN                            R19 0
       61 MOVE                             R20 R2
       62 CALL                             R18 2 1
       63 SETTABLEKS                       R18 R17 K37 ["PaddingLeft"]
       65 GETIMPORT                        R18 K35 [UDim.new]
       67 LOADN                            R19 0
       68 MOVE                             R20 R2
       69 CALL                             R18 2 1
       70 SETTABLEKS                       R18 R17 K38 ["PaddingRight"]
       72 CALL                             R15 2 1
       73 SETTABLEKS                       R15 R14 K19 ["Padding"]
       75 GETUPVAL                         R15 1
       76 GETTABLEKS                       R15 R15 K0 ["createElement"]
       78 LOADK                            R16 K1 ["Frame"]
       79 DUPTABLE                         R17 K40 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"] = 1}]
       80 GETIMPORT                        R18 K14 [UDim2.fromScale]
       82 LOADN                            R19 1
       83 LOADN                            R20 0
       84 CALL                             R18 2 1
       85 SETTABLEKS                       R18 R17 K2 ["Size"]
       87 GETIMPORT                        R18 K17 [Enum.AutomaticSize.Y]
       89 SETTABLEKS                       R18 R17 K3 ["AutomaticSize"]
       91 DUPTABLE                         R18 K44 [{"HeadingBodyLayout", "Heading", "Body"}]
       92 GETUPVAL                         R19 1
       93 GETTABLEKS                       R19 R19 K0 ["createElement"]
       95 LOADK                            R20 K23 ["UIListLayout"]
       96 DUPTABLE                         R21 K45 [{"SortOrder", "FillDirection", "Padding"}]
       97 GETIMPORT                        R22 K28 [Enum.SortOrder.LayoutOrder]
       99 SETTABLEKS                       R22 R21 K24 ["SortOrder"]
      101 GETIMPORT                        R22 K30 [Enum.FillDirection.Vertical]
      103 SETTABLEKS                       R22 R21 K25 ["FillDirection"]
      105 GETIMPORT                        R22 K35 [UDim.new]
      107 LOADN                            R23 0
      108 GETTABLEKS                       R24 R0 K19 ["Padding"]
      110 GETTABLEKS                       R24 R24 K46 ["XSmall"]
      112 CALL                             R22 2 1
      113 SETTABLEKS                       R22 R21 K19 ["Padding"]
      115 CALL                             R19 2 1
      116 SETTABLEKS                       R19 R18 K41 ["HeadingBodyLayout"]
      118 GETUPVAL                         R19 1
      119 GETTABLEKS                       R19 R19 K0 ["createElement"]
      121 LOADK                            R20 K47 ["TextLabel"]
      122 DUPTABLE                         R21 K53 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["Text"], ["TextColor3"], ["Font"], ["TextSize"], ["TextXAlignment"], ["LayoutOrder"] = 1}]
      123 GETIMPORT                        R22 K14 [UDim2.fromScale]
      125 LOADN                            R23 1
      126 LOADN                            R24 0
      127 CALL                             R22 2 1
      128 SETTABLEKS                       R22 R21 K2 ["Size"]
      130 GETIMPORT                        R22 K17 [Enum.AutomaticSize.Y]
      132 SETTABLEKS                       R22 R21 K3 ["AutomaticSize"]
      134 LOADK                            R24 K42 ["Heading"]
      135 LOADK                            R25 K54 ["SignIn"]
      136 NAMECALL                         R22 R1 K55 ["getText"]
      138 CALL                             R22 3 1
      139 SETTABLEKS                       R22 R21 K48 ["Text"]
      141 GETTABLEKS                       R22 R0 K56 ["DarkMode"]
      143 GETTABLEKS                       R22 R22 K57 ["Content"]
      145 GETTABLEKS                       R22 R22 K58 ["Emphasis"]
      147 GETTABLEKS                       R22 R22 K59 ["Color3"]
      149 SETTABLEKS                       R22 R21 K49 ["TextColor3"]
      151 GETIMPORT                        R22 K61 [Enum.Font.BuilderSansBold]
      153 SETTABLEKS                       R22 R21 K50 ["Font"]
      155 GETTABLEKS                       R22 R0 K62 ["Typography"]
      157 GETTABLEKS                       R22 R22 K63 ["HeadingLarge"]
      159 GETTABLEKS                       R22 R22 K64 ["FontSize"]
      161 SETTABLEKS                       R22 R21 K51 ["TextSize"]
      163 GETIMPORT                        R22 K65 [Enum.TextXAlignment.Left]
      165 SETTABLEKS                       R22 R21 K52 ["TextXAlignment"]
      167 CALL                             R19 2 1
      168 SETTABLEKS                       R19 R18 K42 ["Heading"]
      170 GETUPVAL                         R19 1
      171 GETTABLEKS                       R19 R19 K0 ["createElement"]
      173 LOADK                            R20 K47 ["TextLabel"]
      174 DUPTABLE                         R21 K68 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["Text"], ["TextColor3"], ["FontFace"], ["TextSize"], ["TextXAlignment"], ["LayoutOrder"] = 2}]
      175 GETIMPORT                        R22 K14 [UDim2.fromScale]
      177 LOADN                            R23 1
      178 LOADN                            R24 0
      179 CALL                             R22 2 1
      180 SETTABLEKS                       R22 R21 K2 ["Size"]
      182 GETIMPORT                        R22 K17 [Enum.AutomaticSize.Y]
      184 SETTABLEKS                       R22 R21 K3 ["AutomaticSize"]
      186 LOADK                            R24 K42 ["Heading"]
      187 LOADK                            R25 K69 ["SignInUpsell"]
      188 NAMECALL                         R22 R1 K55 ["getText"]
      190 CALL                             R22 3 1
      191 SETTABLEKS                       R22 R21 K48 ["Text"]
      193 GETTABLEKS                       R22 R0 K56 ["DarkMode"]
      195 GETTABLEKS                       R22 R22 K57 ["Content"]
      197 GETTABLEKS                       R22 R22 K70 ["Default"]
      199 GETTABLEKS                       R22 R22 K59 ["Color3"]
      201 SETTABLEKS                       R22 R21 K49 ["TextColor3"]
      203 GETUPVAL                         R22 2
      204 GETTABLEKS                       R23 R0 K62 ["Typography"]
      206 GETTABLEKS                       R23 R23 K71 ["BodyLarge"]
      208 GETTABLEKS                       R23 R23 K50 ["Font"]
      210 CALL                             R22 1 1
      211 SETTABLEKS                       R22 R21 K66 ["FontFace"]
      213 GETTABLEKS                       R22 R0 K62 ["Typography"]
      215 GETTABLEKS                       R22 R22 K71 ["BodyLarge"]
      217 GETTABLEKS                       R22 R22 K64 ["FontSize"]
      219 SETTABLEKS                       R22 R21 K51 ["TextSize"]
      221 GETIMPORT                        R22 K65 [Enum.TextXAlignment.Left]
      223 SETTABLEKS                       R22 R21 K52 ["TextXAlignment"]
      225 CALL                             R19 2 1
      226 SETTABLEKS                       R19 R18 K43 ["Body"]
      228 CALL                             R15 3 1
      229 SETTABLEKS                       R15 R14 K20 ["HeadingBody"]
      231 GETUPVAL                         R15 1
      232 GETTABLEKS                       R15 R15 K0 ["createElement"]
      234 LOADK                            R16 K1 ["Frame"]
      235 DUPTABLE                         R17 K72 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"] = 2}]
      236 GETIMPORT                        R18 K14 [UDim2.fromScale]
      238 LOADN                            R19 1
      239 LOADN                            R20 0
      240 CALL                             R18 2 1
      241 SETTABLEKS                       R18 R17 K2 ["Size"]
      243 GETIMPORT                        R18 K17 [Enum.AutomaticSize.Y]
      245 SETTABLEKS                       R18 R17 K3 ["AutomaticSize"]
      247 DUPTABLE                         R18 K76 [{"FirstStepLayout", "SignInButton", "CreateAccountRow"}]
      248 GETUPVAL                         R19 1
      249 GETTABLEKS                       R19 R19 K0 ["createElement"]
      251 LOADK                            R20 K23 ["UIListLayout"]
      252 DUPTABLE                         R21 K27 [{"SortOrder", "FillDirection", "HorizontalAlignment", "Padding"}]
      253 GETIMPORT                        R22 K28 [Enum.SortOrder.LayoutOrder]
      255 SETTABLEKS                       R22 R21 K24 ["SortOrder"]
      257 GETIMPORT                        R22 K30 [Enum.FillDirection.Vertical]
      259 SETTABLEKS                       R22 R21 K25 ["FillDirection"]
      261 GETIMPORT                        R22 K78 [Enum.HorizontalAlignment.Center]
      263 SETTABLEKS                       R22 R21 K26 ["HorizontalAlignment"]
      265 GETIMPORT                        R22 K35 [UDim.new]
      267 LOADN                            R23 0
      268 MOVE                             R24 R4
      269 CALL                             R22 2 1
      270 SETTABLEKS                       R22 R21 K19 ["Padding"]
      272 CALL                             R19 2 1
      273 SETTABLEKS                       R19 R18 K73 ["FirstStepLayout"]
      275 GETUPVAL                         R19 1
      276 GETTABLEKS                       R19 R19 K0 ["createElement"]
      278 LOADK                            R20 K79 ["TextButton"]
      279 NEWTABLE                         R21 8 0
      281 GETIMPORT                        R22 K80 [UDim2.new]
      283 LOADN                            R23 1
      284 LOADN                            R24 0
      285 LOADN                            R25 0
      286 GETTABLEKS                       R26 R0 K2 ["Size"]
      288 GETTABLEKS                       R26 R26 K81 ["Size_1000"]
      290 CALL                             R22 4 1
      291 SETTABLEKS                       R22 R21 K2 ["Size"]
      293 GETTABLEKS                       R22 R0 K56 ["DarkMode"]
      295 GETTABLEKS                       R22 R22 K82 ["ActionEmphasis"]
      297 GETTABLEKS                       R22 R22 K83 ["Background"]
      299 GETTABLEKS                       R22 R22 K59 ["Color3"]
      301 SETTABLEKS                       R22 R21 K84 ["BackgroundColor3"]
      303 GETTABLEKS                       R22 R0 K56 ["DarkMode"]
      305 GETTABLEKS                       R22 R22 K82 ["ActionEmphasis"]
      307 GETTABLEKS                       R22 R22 K83 ["Background"]
      309 GETTABLEKS                       R22 R22 K85 ["Transparency"]
      311 SETTABLEKS                       R22 R21 K7 ["BackgroundTransparency"]
      313 LOADK                            R22 K86 [""]
      314 SETTABLEKS                       R22 R21 K48 ["Text"]
      316 LOADB                            R22 1
      317 SETTABLEKS                       R22 R21 K87 ["AutoButtonColor"]
      319 LOADN                            R22 1
      320 SETTABLEKS                       R22 R21 K6 ["LayoutOrder"]
      322 GETUPVAL                         R22 1
      323 GETTABLEKS                       R22 R22 K88 ["Event"]
      325 GETTABLEKS                       R22 R22 K89 ["Activated"]
      327 SETTABLE                         R10 R21 R22
      328 DUPTABLE                         R22 K94 [{"Corner", "ButtonLayout", "ButtonIcon", "ButtonText"}]
      329 GETUPVAL                         R23 1
      330 GETTABLEKS                       R23 R23 K0 ["createElement"]
      332 LOADK                            R24 K95 ["UICorner"]
      333 DUPTABLE                         R25 K97 [{"CornerRadius"}]
      334 GETIMPORT                        R26 K35 [UDim.new]
      336 LOADN                            R27 0
      337 GETTABLEKS                       R28 R0 K98 ["Radius"]
      339 GETTABLEKS                       R28 R28 K99 ["Medium"]
      341 CALL                             R26 2 1
      342 SETTABLEKS                       R26 R25 K96 ["CornerRadius"]
      344 CALL                             R23 2 1
      345 SETTABLEKS                       R23 R22 K90 ["Corner"]
      347 GETUPVAL                         R23 1
      348 GETTABLEKS                       R23 R23 K0 ["createElement"]
      350 LOADK                            R24 K23 ["UIListLayout"]
      351 DUPTABLE                         R25 K101 [{"SortOrder", "FillDirection", "HorizontalAlignment", "VerticalAlignment", "Padding"}]
      352 GETIMPORT                        R26 K28 [Enum.SortOrder.LayoutOrder]
      354 SETTABLEKS                       R26 R25 K24 ["SortOrder"]
      356 GETIMPORT                        R26 K103 [Enum.FillDirection.Horizontal]
      358 SETTABLEKS                       R26 R25 K25 ["FillDirection"]
      360 GETIMPORT                        R26 K78 [Enum.HorizontalAlignment.Center]
      362 SETTABLEKS                       R26 R25 K26 ["HorizontalAlignment"]
      364 GETIMPORT                        R26 K104 [Enum.VerticalAlignment.Center]
      366 SETTABLEKS                       R26 R25 K100 ["VerticalAlignment"]
      368 GETIMPORT                        R26 K35 [UDim.new]
      370 LOADN                            R27 0
      371 GETTABLEKS                       R28 R0 K19 ["Padding"]
      373 GETTABLEKS                       R28 R28 K105 ["Small"]
      375 CALL                             R26 2 1
      376 SETTABLEKS                       R26 R25 K19 ["Padding"]
      378 CALL                             R23 2 1
      379 SETTABLEKS                       R23 R22 K91 ["ButtonLayout"]
      381 GETUPVAL                         R23 1
      382 GETTABLEKS                       R23 R23 K0 ["createElement"]
      384 GETUPVAL                         R24 3
      385 DUPTABLE                         R25 K110 [{["name"] = "arrow-up-right-from-square", ["style"], ["size"], ["LayoutOrder"] = 1}]
      386 GETTABLEKS                       R26 R0 K56 ["DarkMode"]
      388 GETTABLEKS                       R26 R26 K82 ["ActionEmphasis"]
      390 GETTABLEKS                       R26 R26 K111 ["Foreground"]
      392 SETTABLEKS                       R26 R25 K108 ["style"]
      394 GETUPVAL                         R26 4
      395 GETTABLEKS                       R26 R26 K99 ["Medium"]
      397 SETTABLEKS                       R26 R25 K109 ["size"]
      399 CALL                             R23 2 1
      400 SETTABLEKS                       R23 R22 K92 ["ButtonIcon"]
      402 GETUPVAL                         R23 1
      403 GETTABLEKS                       R23 R23 K0 ["createElement"]
      405 LOADK                            R24 K47 ["TextLabel"]
      406 DUPTABLE                         R25 K112 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["Text"], ["TextColor3"], ["FontFace"], ["TextSize"], ["LayoutOrder"] = 2}]
      407 GETIMPORT                        R26 K114 [UDim2.fromOffset]
      409 LOADN                            R27 0
      410 LOADN                            R28 0
      411 CALL                             R26 2 1
      412 SETTABLEKS                       R26 R25 K2 ["Size"]
      414 GETIMPORT                        R26 K116 [Enum.AutomaticSize.XY]
      416 SETTABLEKS                       R26 R25 K3 ["AutomaticSize"]
      418 LOADK                            R28 K117 ["Button"]
      419 LOADK                            R29 K54 ["SignIn"]
      420 NAMECALL                         R26 R1 K55 ["getText"]
      422 CALL                             R26 3 1
      423 SETTABLEKS                       R26 R25 K48 ["Text"]
      425 GETTABLEKS                       R26 R0 K56 ["DarkMode"]
      427 GETTABLEKS                       R26 R26 K82 ["ActionEmphasis"]
      429 GETTABLEKS                       R26 R26 K111 ["Foreground"]
      431 GETTABLEKS                       R26 R26 K59 ["Color3"]
      433 SETTABLEKS                       R26 R25 K49 ["TextColor3"]
      435 GETUPVAL                         R26 5
      436 SETTABLEKS                       R26 R25 K66 ["FontFace"]
      438 GETTABLEKS                       R26 R0 K62 ["Typography"]
      440 GETTABLEKS                       R26 R26 K118 ["LabelMedium"]
      442 GETTABLEKS                       R26 R26 K64 ["FontSize"]
      444 SETTABLEKS                       R26 R25 K51 ["TextSize"]
      446 CALL                             R23 2 1
      447 SETTABLEKS                       R23 R22 K93 ["ButtonText"]
      449 CALL                             R19 3 1
      450 SETTABLEKS                       R19 R18 K74 ["SignInButton"]
      452 GETUPVAL                         R19 1
      453 GETTABLEKS                       R19 R19 K0 ["createElement"]
      455 GETUPVAL                         R20 6
      456 DUPTABLE                         R21 K121 [{["tag"] = "row align-y-center gap-xsmall auto-x", ["Size"], ["LayoutOrder"] = 2}]
      457 GETIMPORT                        R22 K114 [UDim2.fromOffset]
      459 LOADN                            R23 0
      460 GETTABLEKS                       R24 R0 K2 ["Size"]
      462 GETTABLEKS                       R24 R24 K81 ["Size_1000"]
      464 CALL                             R22 2 1
      465 SETTABLEKS                       R22 R21 K2 ["Size"]
      467 DUPTABLE                         R22 K124 [{"Prompt", "CreateOne"}]
      468 GETUPVAL                         R23 1
      469 GETTABLEKS                       R23 R23 K0 ["createElement"]
      471 GETUPVAL                         R24 7
      472 DUPTABLE                         R25 K127 [{["tag"] = "auto-xy text-label-medium", ["Text"], ["fontStyle"], ["LayoutOrder"] = 1}]
      473 LOADK                            R28 K128 ["Label"]
      474 LOADK                            R29 K129 ["SignUp1"]
      475 NAMECALL                         R26 R1 K55 ["getText"]
      477 CALL                             R26 3 1
      478 SETTABLEKS                       R26 R25 K48 ["Text"]
      480 DUPTABLE                         R26 K130 [{"Font"}]
      481 GETUPVAL                         R27 5
      482 SETTABLEKS                       R27 R26 K50 ["Font"]
      484 SETTABLEKS                       R26 R25 K126 ["fontStyle"]
      486 CALL                             R23 2 1
      487 SETTABLEKS                       R23 R22 K122 ["Prompt"]
      489 GETUPVAL                         R23 1
      490 GETTABLEKS                       R23 R23 K0 ["createElement"]
      492 GETUPVAL                         R24 7
      493 DUPTABLE                         R25 K136 [{["tag"] = "auto-xy text-label-medium", ["Text"], ["RichText"] = True, ["fontStyle"], ["onActivated"], ["onStateChanged"], ["stateLayer"], ["LayoutOrder"] = 2}]
      494 LOADK                            R27 K137 ["<u>"]
      495 LOADK                            R30 K128 ["Label"]
      496 LOADK                            R31 K138 ["SignUp2"]
      497 NAMECALL                         R28 R1 K55 ["getText"]
      499 CALL                             R28 3 1
      500 LOADK                            R29 K139 ["</u>"]
      501 CONCAT                           R26 R27 R29
      502 SETTABLEKS                       R26 R25 K48 ["Text"]
      504 DUPTABLE                         R26 K130 [{"Font"}]
      505 GETUPVAL                         R27 5
      506 SETTABLEKS                       R27 R26 K50 ["Font"]
      508 SETTABLEKS                       R26 R25 K126 ["fontStyle"]
      510 NEWCLOSURE                       R26 P1
      511 CAPTURE                          VAL R8
      512 CAPTURE                          UPVAL U0
      513 SETTABLEKS                       R26 R25 K133 ["onActivated"]
      515 GETTABLEKS                       R26 R7 K134 ["onStateChanged"]
      517 SETTABLEKS                       R26 R25 K134 ["onStateChanged"]
      519 GETTABLEKS                       R26 R7 K135 ["stateLayer"]
      521 SETTABLEKS                       R26 R25 K135 ["stateLayer"]
      523 CALL                             R23 2 1
      524 SETTABLEKS                       R23 R22 K123 ["CreateOne"]
      526 CALL                             R19 3 1
      527 SETTABLEKS                       R19 R18 K75 ["CreateAccountRow"]
      529 CALL                             R15 3 1
      530 SETTABLEKS                       R15 R14 K21 ["FirstStep"]
      532 CALL                             R11 3 -1
      533 RETURN                           R11 -1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R4 R0 K0 ["AbsoluteContentSize"]
        4 GETTABLEKS                       R4 R4 K1 ["Y"]
        6 ADD                              R2 R3 R4
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["useContext"]
        5 GETUPVAL                         R3 2
        6 GETTABLEKS                       R3 R3 K1 ["Context"]
        8 CALL                             R2 1 1
        9 GETTABLEKS                       R3 R1 K2 ["Margin"]
       11 GETTABLEKS                       R3 R3 K3 ["Large"]
       13 GETTABLEKS                       R4 R1 K4 ["Padding"]
       15 GETTABLEKS                       R4 R4 K5 ["XXLarge"]
       17 GETTABLEKS                       R5 R1 K4 ["Padding"]
       19 GETTABLEKS                       R5 R5 K6 ["Small"]
       21 GETUPVAL                         R6 3
       22 CALL                             R6 0 1
       23 GETUPVAL                         R7 4
       24 GETTABLEKS                       R7 R7 K7 ["useImage"]
       26 GETUPVAL                         R8 4
       27 GETTABLEKS                       R8 R8 K8 ["STUDIO_LOCKUP_IMAGE"]
       29 GETIMPORT                        R9 K12 [Enum.ScaleType.Fit]
       31 CALL                             R7 2 1
       32 GETTABLEKS                       R8 R0 K13 ["isNarrow"]
       34 JUMPIFNOT                        R8 ; [+125]
       35 GETTABLEKS                       R8 R0 K14 ["onMinHeightChanged"]
       37 GETUPVAL                         R9 1
       38 GETTABLEKS                       R9 R9 K15 ["createElement"]
       40 LOADK                            R10 K16 ["Frame"]
       41 DUPTABLE                         R11 K23 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
       42 GETTABLEKS                       R12 R0 K17 ["Position"]
       44 SETTABLEKS                       R12 R11 K17 ["Position"]
       46 GETTABLEKS                       R12 R0 K18 ["Size"]
       48 SETTABLEKS                       R12 R11 K18 ["Size"]
       50 DUPTABLE                         R12 K28 [{"RootPadding", "Layout", "StudioLogo", "SignInPrompt"}]
       51 GETUPVAL                         R13 1
       52 GETTABLEKS                       R13 R13 K15 ["createElement"]
       54 LOADK                            R14 K29 ["UIPadding"]
       55 DUPTABLE                         R15 K33 [{"PaddingLeft", "PaddingTop", "PaddingRight"}]
       56 GETIMPORT                        R16 K36 [UDim.new]
       58 LOADN                            R17 0
       59 MOVE                             R18 R3
       60 CALL                             R16 2 1
       61 SETTABLEKS                       R16 R15 K30 ["PaddingLeft"]
       63 GETIMPORT                        R16 K36 [UDim.new]
       65 LOADN                            R17 0
       66 MOVE                             R18 R3
       67 CALL                             R16 2 1
       68 SETTABLEKS                       R16 R15 K31 ["PaddingTop"]
       70 GETIMPORT                        R16 K36 [UDim.new]
       72 LOADN                            R17 0
       73 MOVE                             R18 R3
       74 CALL                             R16 2 1
       75 SETTABLEKS                       R16 R15 K32 ["PaddingRight"]
       77 CALL                             R13 2 1
       78 SETTABLEKS                       R13 R12 K24 ["RootPadding"]
       80 GETUPVAL                         R13 1
       81 GETTABLEKS                       R13 R13 K15 ["createElement"]
       83 LOADK                            R14 K37 ["UIListLayout"]
       84 NEWTABLE                         R15 8 0
       86 GETIMPORT                        R16 K40 [Enum.SortOrder.LayoutOrder]
       88 SETTABLEKS                       R16 R15 K38 ["SortOrder"]
       90 GETIMPORT                        R16 K43 [Enum.FillDirection.Vertical]
       92 SETTABLEKS                       R16 R15 K41 ["FillDirection"]
       94 GETIMPORT                        R16 K36 [UDim.new]
       96 LOADN                            R17 0
       97 MOVE                             R18 R4
       98 CALL                             R16 2 1
       99 SETTABLEKS                       R16 R15 K4 ["Padding"]
      101 GETIMPORT                        R16 K46 [Enum.HorizontalAlignment.Left]
      103 SETTABLEKS                       R16 R15 K44 ["HorizontalAlignment"]
      105 GETUPVAL                         R16 1
      106 GETTABLEKS                       R16 R16 K47 ["Change"]
      108 GETTABLEKS                       R16 R16 K48 ["AbsoluteContentSize"]
      110 JUMPIFNOT                        R8 ; [+4]
      111 NEWCLOSURE                       R17 P0
      112 CAPTURE                          VAL R8
      113 CAPTURE                          VAL R3
      114 JUMP                             ; [+1]
      115 LOADNIL                          R17
      116 SETTABLE                         R17 R15 R16
      117 CALL                             R13 2 1
      118 SETTABLEKS                       R13 R12 K25 ["Layout"]
      120 GETUPVAL                         R14 5
      121 GETTABLEKS                       R14 R14 K49 ["getFFlagLoginPageEnableBlankImageFallback"]
      123 CALL                             R14 0 1
      124 JUMPIFNOT                        R14 ; [+5]
      125 GETUPVAL                         R13 6
      126 MOVE                             R14 R7
      127 DUPTABLE                         R15 K50 [{["LayoutOrder"] = 1}]
      128 CALL                             R13 2 1
      129 JUMP                             ; [+3]
      130 GETUPVAL                         R13 7
      131 DUPTABLE                         R14 K50 [{["LayoutOrder"] = 1}]
      132 CALL                             R13 1 1
      133 SETTABLEKS                       R13 R12 K26 ["StudioLogo"]
      135 GETUPVAL                         R13 8
      136 MOVE                             R14 R1
      137 MOVE                             R15 R2
      138 LOADN                            R16 0
      139 MOVE                             R17 R4
      140 MOVE                             R18 R5
      141 GETIMPORT                        R19 K52 [Vector2.new]
      143 LOADN                            R20 0
      144 LOADN                            R21 0
      145 CALL                             R19 2 1
      146 GETIMPORT                        R20 K55 [UDim2.fromOffset]
      148 LOADN                            R21 0
      149 LOADN                            R22 0
      150 CALL                             R20 2 1
      151 MOVE                             R21 R6
      152 GETTABLEKS                       R22 R0 K56 ["LoginPluginBridge"]
      154 LOADN                            R23 2
      155 CALL                             R13 10 1
      156 SETTABLEKS                       R13 R12 K27 ["SignInPrompt"]
      158 CALL                             R9 3 -1
      159 RETURN                           R9 -1
      160 GETUPVAL                         R8 1
      161 GETTABLEKS                       R8 R8 K15 ["createElement"]
      163 LOADK                            R9 K16 ["Frame"]
      164 DUPTABLE                         R10 K23 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
      165 GETTABLEKS                       R11 R0 K17 ["Position"]
      167 SETTABLEKS                       R11 R10 K17 ["Position"]
      169 GETTABLEKS                       R11 R0 K18 ["Size"]
      171 SETTABLEKS                       R11 R10 K18 ["Size"]
      173 DUPTABLE                         R11 K58 [{"StudioLogo", "SignInPrompt", "TermsPrivacy"}]
      174 GETUPVAL                         R13 5
      175 GETTABLEKS                       R13 R13 K49 ["getFFlagLoginPageEnableBlankImageFallback"]
      177 CALL                             R13 0 1
      178 JUMPIFNOT                        R13 ; [+12]
      179 GETUPVAL                         R12 6
      180 MOVE                             R13 R7
      181 DUPTABLE                         R14 K59 [{"Position"}]
      182 GETIMPORT                        R15 K55 [UDim2.fromOffset]
      184 MOVE                             R16 R3
      185 MOVE                             R17 R3
      186 CALL                             R15 2 1
      187 SETTABLEKS                       R15 R14 K17 ["Position"]
      189 CALL                             R12 2 1
      190 JUMP                             ; [+10]
      191 GETUPVAL                         R12 7
      192 DUPTABLE                         R13 K59 [{"Position"}]
      193 GETIMPORT                        R14 K55 [UDim2.fromOffset]
      195 MOVE                             R15 R3
      196 MOVE                             R16 R3
      197 CALL                             R14 2 1
      198 SETTABLEKS                       R14 R13 K17 ["Position"]
      200 CALL                             R12 1 1
      201 SETTABLEKS                       R12 R11 K26 ["StudioLogo"]
      203 GETUPVAL                         R12 8
      204 MOVE                             R13 R1
      205 MOVE                             R14 R2
      206 MOVE                             R15 R3
      207 MOVE                             R16 R4
      208 MOVE                             R17 R5
      209 GETIMPORT                        R18 K52 [Vector2.new]
      211 LOADN                            R19 0
      212 LOADK                            R20 K60 [0.5]
      213 CALL                             R18 2 1
      214 GETIMPORT                        R19 K62 [UDim2.fromScale]
      216 LOADN                            R20 0
      217 LOADK                            R21 K60 [0.5]
      218 CALL                             R19 2 1
      219 MOVE                             R20 R6
      220 GETTABLEKS                       R21 R0 K56 ["LoginPluginBridge"]
      222 CALL                             R12 9 1
      223 SETTABLEKS                       R12 R11 K27 ["SignInPrompt"]
      225 GETUPVAL                         R12 1
      226 GETTABLEKS                       R12 R12 K15 ["createElement"]
      228 GETUPVAL                         R13 9
      229 DUPTABLE                         R14 K65 [{["layout"] = "webPanelBottom"}]
      230 CALL                             R12 2 1
      231 SETTABLEKS                       R12 R11 K57 ["TermsPrivacy"]
      233 CALL                             R8 3 -1
      234 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["LoginPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["Hooks"]
       23 GETTABLEKS                       R3 R3 K10 ["useTokens"]
       25 GETTABLEKS                       R4 R2 K11 ["Icon"]
       27 GETTABLEKS                       R5 R2 K12 ["Enums"]
       29 GETTABLEKS                       R5 R5 K13 ["IconSize"]
       31 GETTABLEKS                       R6 R2 K14 ["Text"]
       33 GETTABLEKS                       R7 R2 K15 ["View"]
       35 GETTABLEKS                       R8 R2 K16 ["Utility"]
       37 GETTABLEKS                       R8 R8 K17 ["normalizeFontFace"]
       39 GETIMPORT                        R9 K5 [require]
       41 GETTABLEKS                       R10 R0 K6 ["Packages"]
       43 GETTABLEKS                       R10 R10 K18 ["StudioFoundation"]
       45 CALL                             R9 1 1
       46 GETTABLEKS                       R10 R9 K19 ["Contexts"]
       48 GETTABLEKS                       R10 R10 K20 ["Localization"]
       50 GETIMPORT                        R11 K5 [require]
       52 GETIMPORT                        R12 K1 [script]
       54 GETTABLEKS                       R12 R12 K21 ["Parent"]
       56 GETTABLEKS                       R12 R12 K22 ["TermsPrivacyLinks"]
       58 CALL                             R11 1 1
       59 GETIMPORT                        R12 K5 [require]
       61 GETTABLEKS                       R13 R0 K23 ["Src"]
       63 GETTABLEKS                       R13 R13 K9 ["Hooks"]
       65 GETTABLEKS                       R13 R13 K24 ["useLinkInteractions"]
       67 CALL                             R12 1 1
       68 GETIMPORT                        R13 K5 [require]
       70 GETTABLEKS                       R14 R0 K23 ["Src"]
       72 GETTABLEKS                       R14 R14 K25 ["Util"]
       74 GETTABLEKS                       R14 R14 K26 ["Analytics"]
       76 CALL                             R13 1 1
       77 GETIMPORT                        R14 K5 [require]
       79 GETTABLEKS                       R15 R0 K23 ["Src"]
       81 GETTABLEKS                       R15 R15 K25 ["Util"]
       83 GETTABLEKS                       R15 R15 K27 ["LoginPageImages"]
       85 CALL                             R14 1 1
       86 GETIMPORT                        R15 K5 [require]
       88 GETTABLEKS                       R16 R0 K28 ["Bin"]
       90 GETTABLEKS                       R16 R16 K29 ["Common"]
       92 GETTABLEKS                       R16 R16 K30 ["defineLuaFlags"]
       94 CALL                             R15 1 1
       95 GETIMPORT                        R16 K33 [Font.new]
       97 LOADK                            R17 K34 ["rbxasset://fonts/families/BuilderSans.json"]
       98 GETIMPORT                        R18 K38 [Enum.FontWeight.SemiBold]
      100 CALL                             R16 2 1
      101 GETTABLEKS                       R17 R2 K39 ["Image"]
      103 DUPCLOSURE                       R18 K40 [PROTO_0]
      104 CAPTURE                          VAL R1
      105 CAPTURE                          VAL R17
      106 DUPCLOSURE                       R19 K41 [PROTO_1]
      107 CAPTURE                          VAL R1
      108 CAPTURE                          VAL R14
      109 DUPCLOSURE                       R20 K42 [PROTO_10]
      110 CAPTURE                          VAL R13
      111 CAPTURE                          VAL R1
      112 CAPTURE                          VAL R8
      113 CAPTURE                          VAL R4
      114 CAPTURE                          VAL R5
      115 CAPTURE                          VAL R16
      116 CAPTURE                          VAL R7
      117 CAPTURE                          VAL R6
      118 DUPCLOSURE                       R21 K43 [PROTO_12]
      119 CAPTURE                          VAL R3
      120 CAPTURE                          VAL R1
      121 CAPTURE                          VAL R10
      122 CAPTURE                          VAL R12
      123 CAPTURE                          VAL R14
      124 CAPTURE                          VAL R15
      125 CAPTURE                          VAL R18
      126 CAPTURE                          VAL R19
      127 CAPTURE                          VAL R20
      128 CAPTURE                          VAL R11
      129 RETURN                           R21 1
