PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["Active"]
        2 GETTABLEKS                       R3 R1 K0 ["Active"]
        4 JUMPIFEQ                         R2 R3 ; [+11]
        6 GETTABLEKS                       R2 R0 K0 ["Active"]
        8 JUMPIFNOT                        R2 ; [+2]
        9 LOADB                            R2 1
       10 RETURN                           R2 1
       11 GETTABLEKS                       R2 R1 K0 ["Active"]
       13 JUMPIFNOT                        R2 ; [+2]
       14 LOADB                            R2 0
       15 RETURN                           R2 1
       16 GETTABLEKS                       R3 R0 K1 ["Key"]
       18 NAMECALL                         R3 R3 K2 ["upper"]
       20 CALL                             R3 1 1
       21 GETTABLEKS                       R4 R1 K1 ["Key"]
       23 NAMECALL                         R4 R4 K2 ["upper"]
       25 CALL                             R4 1 1
       26 JUMPIFLT                         R3 R4 ; [+2]
       28 LOADB                            R2 0 +1
       29 LOADB                            R2 1
       30 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["DeveloperSubscriptions"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["OnDeveloperSubscriptionEdited"]
        8 GETTABLEKS                       R3 R0 K0 ["props"]
       10 GETTABLEKS                       R3 R3 K3 ["OnDeveloperSubscriptionCreated"]
       12 GETTABLEKS                       R5 R0 K0 ["props"]
       14 GETTABLEKS                       R5 R5 K5 ["ListItemHeight"]
       16 ORK                              R4 R5 K4 [32]
       17 GETTABLEKS                       R5 R0 K0 ["props"]
       19 GETTABLEKS                       R5 R5 K6 ["Stylizer"]
       21 GETTABLEKS                       R6 R0 K0 ["props"]
       23 GETTABLEKS                       R6 R6 K7 ["Localization"]
       25 GETTABLEKS                       R7 R0 K0 ["props"]
       27 GETTABLEKS                       R7 R7 K8 ["LayoutOrder"]
       29 LOADK                            R10 K9 ["General"]
       30 LOADK                            R11 K10 ["DevSubsCreateAction"]
       31 NAMECALL                         R8 R6 K11 ["getText"]
       33 CALL                             R8 3 1
       34 GETUPVAL                         R9 0
       35 MOVE                             R10 R8
       36 GETTABLEKS                       R11 R5 K12 ["fontStyle"]
       38 GETTABLEKS                       R11 R11 K13 ["Normal"]
       40 GETTABLEKS                       R11 R11 K14 ["TextSize"]
       42 GETTABLEKS                       R12 R5 K12 ["fontStyle"]
       44 GETTABLEKS                       R12 R12 K13 ["Normal"]
       46 GETTABLEKS                       R12 R12 K15 ["Font"]
       48 CALL                             R9 3 1
       49 DUPTABLE                         R10 K18 [{"Header", "ListHeader"}]
       50 GETUPVAL                         R11 1
       51 GETTABLEKS                       R11 R11 K19 ["createElement"]
       53 LOADK                            R12 K20 ["TextLabel"]
       54 GETUPVAL                         R13 2
       55 GETTABLEKS                       R13 R13 K21 ["Dictionary"]
       57 GETTABLEKS                       R13 R13 K22 ["join"]
       59 GETTABLEKS                       R14 R5 K12 ["fontStyle"]
       61 GETTABLEKS                       R14 R14 K23 ["Title"]
       63 DUPTABLE                         R15 K33 [{["Size"], ["Text"], ["TextColor3"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["TextXAlignment"], ["TextYAlignment"], ["LayoutOrder"] = 0}]
       64 GETIMPORT                        R16 K36 [UDim2.new]
       66 LOADN                            R17 1
       67 LOADN                            R18 0
       68 LOADN                            R19 0
       69 GETUPVAL                         R20 3
       70 GETTABLEKS                       R20 R20 K37 ["HEADER_HEIGHT"]
       72 CALL                             R16 4 1
       73 SETTABLEKS                       R16 R15 K24 ["Size"]
       75 LOADK                            R18 K9 ["General"]
       76 LOADK                            R19 K38 ["DevSubsListHeader"]
       77 NAMECALL                         R16 R6 K11 ["getText"]
       79 CALL                             R16 3 1
       80 SETTABLEKS                       R16 R15 K25 ["Text"]
       82 GETIMPORT                        R16 K41 [Color3.fromRGB]
       84 LOADN                            R17 170
       85 LOADN                            R18 170
       86 LOADN                            R19 170
       87 CALL                             R16 3 1
       88 SETTABLEKS                       R16 R15 K26 ["TextColor3"]
       90 GETIMPORT                        R16 K44 [Enum.TextXAlignment.Left]
       92 SETTABLEKS                       R16 R15 K31 ["TextXAlignment"]
       94 GETIMPORT                        R16 K46 [Enum.TextYAlignment.Center]
       96 SETTABLEKS                       R16 R15 K32 ["TextYAlignment"]
       98 CALL                             R13 2 1
       99 DUPTABLE                         R14 K50 [{"Padding", "Layout", "CreateButton"}]
      100 GETUPVAL                         R15 1
      101 GETTABLEKS                       R15 R15 K19 ["createElement"]
      103 LOADK                            R16 K51 ["UIPadding"]
      104 DUPTABLE                         R17 K53 [{"PaddingRight"}]
      105 GETIMPORT                        R18 K55 [UDim.new]
      107 LOADN                            R19 0
      108 LOADN                            R20 12
      109 CALL                             R18 2 1
      110 SETTABLEKS                       R18 R17 K52 ["PaddingRight"]
      112 CALL                             R15 2 1
      113 SETTABLEKS                       R15 R14 K47 ["Padding"]
      115 GETUPVAL                         R15 1
      116 GETTABLEKS                       R15 R15 K19 ["createElement"]
      118 LOADK                            R16 K56 ["UIListLayout"]
      119 DUPTABLE                         R17 K59 [{"HorizontalAlignment", "VerticalAlignment"}]
      120 GETIMPORT                        R18 K61 [Enum.HorizontalAlignment.Right]
      122 SETTABLEKS                       R18 R17 K57 ["HorizontalAlignment"]
      124 GETIMPORT                        R18 K63 [Enum.VerticalAlignment.Bottom]
      126 SETTABLEKS                       R18 R17 K58 ["VerticalAlignment"]
      128 CALL                             R15 2 1
      129 SETTABLEKS                       R15 R14 K48 ["Layout"]
      131 GETUPVAL                         R15 1
      132 GETTABLEKS                       R15 R15 K19 ["createElement"]
      134 GETUPVAL                         R16 4
      135 DUPTABLE                         R17 K67 [{["Style"] = "GameSettingsPrimaryButton", ["Text"], ["Size"], ["OnClick"]}]
      136 LOADK                            R20 K9 ["General"]
      137 LOADK                            R21 K10 ["DevSubsCreateAction"]
      138 NAMECALL                         R18 R6 K11 ["getText"]
      140 CALL                             R18 3 1
      141 SETTABLEKS                       R18 R17 K25 ["Text"]
      143 GETIMPORT                        R18 K69 [UDim2.fromOffset]
      145 GETTABLEKS                       R20 R9 K70 ["X"]
      147 GETTABLEKS                       R21 R5 K71 ["createButton"]
      149 GETTABLEKS                       R21 R21 K72 ["PaddingX"]
      151 ADD                              R19 R20 R21
      152 GETTABLEKS                       R21 R9 K73 ["Y"]
      154 GETTABLEKS                       R22 R5 K71 ["createButton"]
      156 GETTABLEKS                       R22 R22 K74 ["PaddingY"]
      158 ADD                              R20 R21 R22
      159 CALL                             R18 2 1
      160 SETTABLEKS                       R18 R17 K24 ["Size"]
      162 SETTABLEKS                       R3 R17 K66 ["OnClick"]
      164 CALL                             R15 2 1
      165 SETTABLEKS                       R15 R14 K49 ["CreateButton"]
      167 CALL                             R11 3 1
      168 SETTABLEKS                       R11 R10 K16 ["Header"]
      170 GETUPVAL                         R11 1
      171 GETTABLEKS                       R11 R11 K19 ["createElement"]
      173 LOADK                            R12 K75 ["Frame"]
      174 DUPTABLE                         R13 K76 [{["BackgroundTransparency"] = 1, ["Size"], ["LayoutOrder"] = 1}]
      175 GETIMPORT                        R14 K36 [UDim2.new]
      177 LOADN                            R15 1
      178 LOADN                            R16 0
      179 LOADN                            R17 0
      180 MOVE                             R18 R4
      181 CALL                             R14 4 1
      182 SETTABLEKS                       R14 R13 K24 ["Size"]
      184 DUPTABLE                         R14 K81 [{"Padding", "Layout", "IdText", "NameText", "SubscribersText", "CreationDateText"}]
      185 GETUPVAL                         R15 1
      186 GETTABLEKS                       R15 R15 K19 ["createElement"]
      188 LOADK                            R16 K51 ["UIPadding"]
      189 DUPTABLE                         R17 K83 [{"PaddingLeft", "PaddingRight"}]
      190 GETIMPORT                        R18 K55 [UDim.new]
      192 LOADN                            R19 0
      193 LOADN                            R20 4
      194 CALL                             R18 2 1
      195 SETTABLEKS                       R18 R17 K82 ["PaddingLeft"]
      197 GETIMPORT                        R18 K55 [UDim.new]
      199 LOADN                            R19 0
      200 LOADN                            R20 24
      201 CALL                             R18 2 1
      202 SETTABLEKS                       R18 R17 K52 ["PaddingRight"]
      204 CALL                             R15 2 1
      205 SETTABLEKS                       R15 R14 K47 ["Padding"]
      207 GETUPVAL                         R15 1
      208 GETTABLEKS                       R15 R15 K19 ["createElement"]
      210 LOADK                            R16 K56 ["UIListLayout"]
      211 DUPTABLE                         R17 K86 [{"SortOrder", "FillDirection"}]
      212 GETIMPORT                        R18 K87 [Enum.SortOrder.LayoutOrder]
      214 SETTABLEKS                       R18 R17 K84 ["SortOrder"]
      216 GETIMPORT                        R18 K89 [Enum.FillDirection.Horizontal]
      218 SETTABLEKS                       R18 R17 K85 ["FillDirection"]
      220 CALL                             R15 2 1
      221 SETTABLEKS                       R15 R14 K48 ["Layout"]
      223 GETUPVAL                         R15 1
      224 GETTABLEKS                       R15 R15 K19 ["createElement"]
      226 GETUPVAL                         R16 5
      227 DUPTABLE                         R17 K91 [{["Size"], ["Text"], ["LayoutOrder"] = 1, ["Alignment"]}]
      228 GETIMPORT                        R18 K93 [UDim2.fromScale]
      230 LOADK                            R19 K94 [0.25]
      231 LOADN                            R20 1
      232 CALL                             R18 2 1
      233 SETTABLEKS                       R18 R17 K24 ["Size"]
      235 LOADK                            R20 K9 ["General"]
      236 LOADK                            R21 K95 ["DevSubsPlanID"]
      237 NAMECALL                         R18 R6 K11 ["getText"]
      239 CALL                             R18 3 1
      240 SETTABLEKS                       R18 R17 K25 ["Text"]
      242 GETIMPORT                        R18 K44 [Enum.TextXAlignment.Left]
      244 SETTABLEKS                       R18 R17 K90 ["Alignment"]
      246 CALL                             R15 2 1
      247 SETTABLEKS                       R15 R14 K77 ["IdText"]
      249 GETUPVAL                         R15 1
      250 GETTABLEKS                       R15 R15 K19 ["createElement"]
      252 GETUPVAL                         R16 5
      253 DUPTABLE                         R17 K97 [{["Size"], ["Text"], ["LayoutOrder"] = 2, ["Alignment"]}]
      254 GETIMPORT                        R18 K93 [UDim2.fromScale]
      256 LOADK                            R19 K94 [0.25]
      257 LOADN                            R20 1
      258 CALL                             R18 2 1
      259 SETTABLEKS                       R18 R17 K24 ["Size"]
      261 LOADK                            R20 K9 ["General"]
      262 LOADK                            R21 K98 ["DevSubsName"]
      263 NAMECALL                         R18 R6 K11 ["getText"]
      265 CALL                             R18 3 1
      266 SETTABLEKS                       R18 R17 K25 ["Text"]
      268 GETIMPORT                        R18 K44 [Enum.TextXAlignment.Left]
      270 SETTABLEKS                       R18 R17 K90 ["Alignment"]
      272 CALL                             R15 2 1
      273 SETTABLEKS                       R15 R14 K78 ["NameText"]
      275 GETUPVAL                         R15 1
      276 GETTABLEKS                       R15 R15 K19 ["createElement"]
      278 GETUPVAL                         R16 5
      279 DUPTABLE                         R17 K100 [{["Size"], ["Text"], ["LayoutOrder"] = 3, ["Alignment"]}]
      280 GETIMPORT                        R18 K93 [UDim2.fromScale]
      282 LOADK                            R19 K101 [0.2]
      283 LOADN                            R20 1
      284 CALL                             R18 2 1
      285 SETTABLEKS                       R18 R17 K24 ["Size"]
      287 LOADK                            R20 K9 ["General"]
      288 LOADK                            R21 K102 ["DevSubsSubscribers"]
      289 NAMECALL                         R18 R6 K11 ["getText"]
      291 CALL                             R18 3 1
      292 SETTABLEKS                       R18 R17 K25 ["Text"]
      294 GETIMPORT                        R18 K44 [Enum.TextXAlignment.Left]
      296 SETTABLEKS                       R18 R17 K90 ["Alignment"]
      298 CALL                             R15 2 1
      299 SETTABLEKS                       R15 R14 K79 ["SubscribersText"]
      301 GETUPVAL                         R15 1
      302 GETTABLEKS                       R15 R15 K19 ["createElement"]
      304 GETUPVAL                         R16 5
      305 DUPTABLE                         R17 K104 [{["Size"], ["Text"], ["LayoutOrder"] = 4, ["Alignment"]}]
      306 GETIMPORT                        R18 K93 [UDim2.fromScale]
      308 LOADK                            R19 K101 [0.2]
      309 LOADN                            R20 1
      310 CALL                             R18 2 1
      311 SETTABLEKS                       R18 R17 K24 ["Size"]
      313 LOADK                            R20 K9 ["General"]
      314 LOADK                            R21 K105 ["DevSubsCreationDate"]
      315 NAMECALL                         R18 R6 K11 ["getText"]
      317 CALL                             R18 3 1
      318 SETTABLEKS                       R18 R17 K25 ["Text"]
      320 GETIMPORT                        R18 K44 [Enum.TextXAlignment.Left]
      322 SETTABLEKS                       R18 R17 K90 ["Alignment"]
      324 CALL                             R15 2 1
      325 SETTABLEKS                       R15 R14 K80 ["CreationDateText"]
      327 CALL                             R11 3 1
      328 SETTABLEKS                       R11 R10 K17 ["ListHeader"]
      330 NEWTABLE                         R11 0 0
      332 GETIMPORT                        R12 K107 [pairs]
      334 MOVE                             R13 R1
      335 CALL                             R12 1 3
      336 FORGPREP_NEXT                    R12
      337 FASTCALL2                        TABLE_INSERT R11 R16 ; [+5]
      339 MOVE                             R18 R11
      340 MOVE                             R19 R16
      341 GETIMPORT                        R17 K110 [table.insert]
      343 CALL                             R17 2 0
      344 FORGLOOP                         R12 2 ; [-8]
      346 GETIMPORT                        R12 K112 [table.sort]
      348 MOVE                             R13 R11
      349 DUPCLOSURE                       R14 K113 [PROTO_0]
      350 CALL                             R12 2 0
      351 LOADN                            R12 1
      352 GETIMPORT                        R13 K115 [ipairs]
      354 MOVE                             R14 R11
      355 CALL                             R13 1 3
      356 FORGPREP_INEXT                   R13
      357 NEWCLOSURE                       R18 P1
      358 CAPTURE                          VAL R2
      359 CAPTURE                          VAL R17
      360 GETTABLEKS                       R19 R17 K116 ["Key"]
      362 GETUPVAL                         R20 1
      363 GETTABLEKS                       R20 R20 K19 ["createElement"]
      365 GETUPVAL                         R21 6
      366 DUPTABLE                         R22 K125 [{"Name", "Id", "Subscribers", "Active", "LayoutOrder", "OnEditButtonActivated", "Height", "HasError", "CreationDate"}]
      367 GETTABLEKS                       R24 R17 K117 ["Name"]
      369 ORK                              R23 R24 K126 [""]
      370 SETTABLEKS                       R23 R22 K117 ["Name"]
      372 GETTABLEKS                       R23 R17 K118 ["Id"]
      374 SETTABLEKS                       R23 R22 K118 ["Id"]
      376 GETTABLEKS                       R23 R17 K119 ["Subscribers"]
      378 SETTABLEKS                       R23 R22 K119 ["Subscribers"]
      380 GETTABLEKS                       R23 R17 K120 ["Active"]
      382 SETTABLEKS                       R23 R22 K120 ["Active"]
      384 ADDK                             R23 R12 K28 [1]
      385 SETTABLEKS                       R23 R22 K8 ["LayoutOrder"]
      387 SETTABLEKS                       R18 R22 K121 ["OnEditButtonActivated"]
      389 SETTABLEKS                       R4 R22 K122 ["Height"]
      391 GETTABLEKS                       R25 R0 K0 ["props"]
      393 GETTABLEKS                       R25 R25 K127 ["DevSubsErrors"]
      395 GETTABLEKS                       R26 R17 K116 ["Key"]
      397 GETTABLE                         R24 R25 R26
      398 JUMPIFNOTEQKNIL                  R24 ; [+2]
      400 LOADB                            R23 0 +1
      401 LOADB                            R23 1
      402 SETTABLEKS                       R23 R22 K123 ["HasError"]
      404 GETTABLEKS                       R24 R17 K124 ["CreationDate"]
      406 ORK                              R23 R24 K126 [""]
      407 SETTABLEKS                       R23 R22 K124 ["CreationDate"]
      409 CALL                             R20 2 1
      410 SETTABLE                         R20 R10 R19
      411 ADDK                             R12 R12 K28 [1]
      412 FORGLOOP                         R13 2 [inext] ; [-56]
      414 GETUPVAL                         R13 1
      415 GETTABLEKS                       R13 R13 K19 ["createElement"]
      417 LOADK                            R14 K75 ["Frame"]
      418 DUPTABLE                         R15 K128 [{["BackgroundTransparency"] = 1, ["Size"], ["LayoutOrder"]}]
      419 GETIMPORT                        R16 K93 [UDim2.fromScale]
      421 LOADN                            R17 1
      422 LOADN                            R18 0
      423 CALL                             R16 2 1
      424 SETTABLEKS                       R16 R15 K24 ["Size"]
      426 ADDK                             R16 R12 K28 [1]
      427 SETTABLEKS                       R16 R15 K8 ["LayoutOrder"]
      429 CALL                             R13 2 1
      430 SETTABLEKS                       R13 R10 K129 ["Space"]
      432 GETUPVAL                         R13 1
      433 GETTABLEKS                       R13 R13 K19 ["createElement"]
      435 GETUPVAL                         R14 7
      436 DUPTABLE                         R15 K132 [{"Layout", "LayoutOrder", "AutomaticSize", "Spacing"}]
      437 GETIMPORT                        R16 K134 [Enum.FillDirection.Vertical]
      439 SETTABLEKS                       R16 R15 K48 ["Layout"]
      441 SETTABLEKS                       R7 R15 K8 ["LayoutOrder"]
      443 GETIMPORT                        R16 K135 [Enum.AutomaticSize.Y]
      445 SETTABLEKS                       R16 R15 K130 ["AutomaticSize"]
      447 GETIMPORT                        R16 K55 [UDim.new]
      449 LOADN                            R17 0
      450 LOADN                            R18 10
      451 CALL                             R16 2 1
      452 SETTABLEKS                       R16 R15 K131 ["Spacing"]
      454 MOVE                             R16 R10
      455 CALL                             R13 3 -1
      456 RETURN                           R13 -1

PROTO_3:
        0 GETTABLEKS                       R2 R0 K0 ["Settings"]
        2 GETTABLEKS                       R2 R2 K1 ["Errors"]
        4 GETTABLEKS                       R3 R0 K0 ["Settings"]
        6 GETTABLEKS                       R3 R3 K2 ["Current"]
        8 JUMPIF                           R3 ; [+2]
        9 NEWTABLE                         R3 0 0
       11 GETTABLEKS                       R4 R3 K3 ["DeveloperSubscriptions"]
       13 JUMPIF                           R4 ; [+2]
       14 NEWTABLE                         R4 0 0
       16 MOVE                             R3 R4
       17 GETTABLEKS                       R4 R0 K0 ["Settings"]
       19 GETTABLEKS                       R4 R4 K4 ["Changed"]
       21 JUMPIF                           R4 ; [+2]
       22 NEWTABLE                         R4 0 0
       24 GETTABLEKS                       R5 R4 K3 ["DeveloperSubscriptions"]
       26 JUMPIF                           R5 ; [+2]
       27 NEWTABLE                         R5 0 0
       29 MOVE                             R4 R5
       30 DUPTABLE                         R5 K7 [{"DeveloperSubscriptions", "ModeratedDevSubs", "DevSubsErrors"}]
       31 GETUPVAL                         R6 0
       32 GETTABLEKS                       R6 R6 K8 ["Merge"]
       34 MOVE                             R7 R3
       35 MOVE                             R8 R4
       36 CALL                             R6 2 1
       37 JUMPIF                           R6 ; [+2]
       38 NEWTABLE                         R6 0 0
       40 SETTABLEKS                       R6 R5 K3 ["DeveloperSubscriptions"]
       42 GETTABLEKS                       R6 R0 K9 ["DevSubModeration"]
       44 JUMPIF                           R6 ; [+2]
       45 NEWTABLE                         R6 0 0
       47 SETTABLEKS                       R6 R5 K5 ["ModeratedDevSubs"]
       49 GETTABLEKS                       R6 R2 K3 ["DeveloperSubscriptions"]
       51 JUMPIF                           R6 ; [+2]
       52 NEWTABLE                         R6 0 0
       54 SETTABLEKS                       R6 R5 K6 ["DevSubsErrors"]
       56 RETURN                           R5 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 LOADK                            R3 K0 ["isEditingSubscription"]
        3 LOADB                            R4 1
        4 CALL                             R2 2 -1
        5 CALL                             R1 -1 0
        6 GETUPVAL                         R1 0
        7 GETUPVAL                         R2 1
        8 LOADK                            R3 K1 ["editedSubscriptionKey"]
        9 GETTABLEKS                       R4 R0 K2 ["Key"]
       11 CALL                             R2 2 -1
       12 CALL                             R1 -1 0
       13 RETURN                           R0 0

PROTO_5:
        0 DUPTABLE                         R1 K1 [{"OnDeveloperSubscriptionEdited"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["OnDeveloperSubscriptionEdited"]
        6 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["Roact"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Packages"]
       22 GETTABLEKS                       R3 R3 K7 ["Cryo"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K5 ["Packages"]
       29 GETTABLEKS                       R4 R4 K8 ["RoactRodux"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K4 [require]
       34 GETTABLEKS                       R5 R0 K5 ["Packages"]
       36 GETTABLEKS                       R5 R5 K9 ["Framework"]
       38 CALL                             R4 1 1
       39 GETTABLEKS                       R5 R4 K10 ["Util"]
       41 GETTABLEKS                       R6 R5 K11 ["GetTextSize"]
       43 GETTABLEKS                       R7 R4 K12 ["UI"]
       45 GETTABLEKS                       R8 R7 K13 ["Button"]
       47 GETTABLEKS                       R9 R7 K14 ["Pane"]
       49 GETTABLEKS                       R10 R4 K15 ["ContextServices"]
       51 GETTABLEKS                       R11 R10 K16 ["withContext"]
       53 GETIMPORT                        R12 K4 [require]
       55 GETIMPORT                        R13 K1 [script]
       57 GETTABLEKS                       R13 R13 K2 ["Parent"]
       59 GETTABLEKS                       R13 R13 K17 ["DevSubListItem"]
       61 CALL                             R12 1 1
       62 GETIMPORT                        R13 K4 [require]
       64 GETIMPORT                        R14 K1 [script]
       66 GETTABLEKS                       R14 R14 K2 ["Parent"]
       68 GETTABLEKS                       R14 R14 K18 ["DevSubListHeaderText"]
       70 CALL                             R13 1 1
       71 GETIMPORT                        R14 K4 [require]
       73 GETTABLEKS                       R15 R0 K19 ["Src"]
       75 GETTABLEKS                       R15 R15 K10 ["Util"]
       77 GETTABLEKS                       R15 R15 K20 ["DEPRECATED_Constants"]
       79 CALL                             R14 1 1
       80 GETIMPORT                        R15 K4 [require]
       82 GETTABLEKS                       R16 R0 K19 ["Src"]
       84 GETTABLEKS                       R16 R16 K10 ["Util"]
       86 GETTABLEKS                       R16 R16 K21 ["DeepMergeTables"]
       88 CALL                             R15 1 1
       89 GETIMPORT                        R16 K4 [require]
       91 GETTABLEKS                       R17 R0 K19 ["Src"]
       93 GETTABLEKS                       R17 R17 K22 ["Actions"]
       95 GETTABLEKS                       R17 R17 K23 ["AddChange"]
       97 CALL                             R16 1 1
       98 GETTABLEKS                       R17 R1 K24 ["Component"]
      100 LOADK                            R19 K25 ["DeveloperSubscriptionList"]
      101 NAMECALL                         R17 R17 K26 ["extend"]
      103 CALL                             R17 2 1
      104 DUPCLOSURE                       R18 K27 [PROTO_2]
      105 CAPTURE                          VAL R6
      106 CAPTURE                          VAL R1
      107 CAPTURE                          VAL R2
      108 CAPTURE                          VAL R14
      109 CAPTURE                          VAL R8
      110 CAPTURE                          VAL R13
      111 CAPTURE                          VAL R12
      112 CAPTURE                          VAL R9
      113 SETTABLEKS                       R18 R17 K28 ["render"]
      115 MOVE                             R18 R11
      116 DUPTABLE                         R19 K31 [{"Stylizer", "Localization"}]
      117 GETTABLEKS                       R20 R10 K29 ["Stylizer"]
      119 SETTABLEKS                       R20 R19 K29 ["Stylizer"]
      121 GETTABLEKS                       R20 R10 K30 ["Localization"]
      123 SETTABLEKS                       R20 R19 K30 ["Localization"]
      125 CALL                             R18 1 1
      126 MOVE                             R19 R17
      127 CALL                             R18 1 1
      128 MOVE                             R17 R18
      129 GETTABLEKS                       R18 R3 K32 ["connect"]
      131 DUPCLOSURE                       R19 K33 [PROTO_3]
      132 CAPTURE                          VAL R15
      133 DUPCLOSURE                       R20 K34 [PROTO_5]
      134 CAPTURE                          VAL R16
      135 CALL                             R18 2 1
      136 MOVE                             R19 R17
      137 CALL                             R18 1 -1
      138 RETURN                           R18 -1
