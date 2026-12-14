PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 SETTABLEKS                       R1 R0 K0 ["state"]
        4 LOADB                            R1 0
        5 SETTABLEKS                       R1 R0 K1 ["isMounted"]
        7 GETTABLEKS                       R1 R0 K2 ["props"]
        9 GETTABLEKS                       R1 R1 K3 ["Id"]
       11 JUMPIFNOTEQKN                    R1 K4 [0] ; [+5]
       13 GETIMPORT                        R2 K6 [game]
       15 GETTABLEKS                       R1 R2 K7 ["GameId"]
       17 GETIMPORT                        R2 K10 [string.format]
       19 LOADK                            R3 K11 ["rbxthumb://type=GameIcon&id=%i&w=%i&h=%i"]
       20 MOVE                             R4 R1
       21 LOADN                            R5 150
       22 LOADN                            R6 150
       23 CALL                             R2 4 1
       24 SETTABLEKS                       R2 R0 K12 ["thumbnailUrl"]
       26 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["isMounted"]
        3 JUMPIFNOT                        R2 ; [+7]
        4 GETUPVAL                         R2 0
        5 DUPTABLE                         R4 K2 [{"assetFetchStatus"}]
        6 SETTABLEKS                       R1 R4 K1 ["assetFetchStatus"]
        8 NAMECALL                         R2 R2 K3 ["setState"]
       10 CALL                             R2 2 0
       11 RETURN                           R0 0

PROTO_2:
        0 NEWTABLE                         R0 0 1
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["thumbnailUrl"]
        5 SETLIST                          R0 R1 1 [1]
        7 NEWCLOSURE                       R1 P0
        8 CAPTURE                          UPVAL U0
        9 GETUPVAL                         R2 1
       10 MOVE                             R4 R0
       11 MOVE                             R5 R1
       12 NAMECALL                         R2 R2 K1 ["PreloadAsync"]
       14 CALL                             R2 3 0
       15 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isMounted"]
        3 JUMPIFNOT                        R1 ; [+15]
        4 GETUPVAL                         R1 0
        5 DUPTABLE                         R3 K2 [{"isUnrated"}]
        6 GETTABLEKS                       R6 R0 K3 ["ratingByUniverse"]
        8 GETUPVAL                         R7 1
        9 GETTABLE                         R5 R6 R7
       10 JUMPIFEQKS                       R5 K4 ["unrated"] ; [+2]
       12 LOADB                            R4 0 +1
       13 LOADB                            R4 1
       14 SETTABLEKS                       R4 R3 K1 ["isUnrated"]
       16 NAMECALL                         R1 R1 K5 ["setState"]
       18 CALL                             R1 2 0
       19 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isMounted"]
        3 JUMPIFNOT                        R1 ; [+28]
        4 GETUPVAL                         R1 1
        5 CALL                             R1 0 1
        6 JUMPIFNOT                        R1 ; [+12]
        7 GETUPVAL                         R1 0
        8 DUPTABLE                         R3 K2 [{"isPublic"}]
        9 GETUPVAL                         R4 2
       10 GETTABLEKS                       R5 R0 K3 ["audiences"]
       12 CALL                             R4 1 1
       13 SETTABLEKS                       R4 R3 K1 ["isPublic"]
       15 NAMECALL                         R1 R1 K4 ["setState"]
       17 CALL                             R1 2 0
       18 RETURN                           R0 0
       19 GETUPVAL                         R1 0
       20 DUPTABLE                         R3 K2 [{"isPublic"}]
       21 GETTABLEKS                       R5 R0 K5 ["privacyType"]
       23 JUMPIFEQKS                       R5 K6 ["Public"] ; [+2]
       25 LOADB                            R4 0 +1
       26 LOADB                            R4 1
       27 SETTABLEKS                       R4 R3 K1 ["isPublic"]
       29 NAMECALL                         R1 R1 K4 ["setState"]
       31 CALL                             R1 2 0
       32 RETURN                           R0 0

PROTO_5:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["config fetch failed"]
        3 MOVE                             R3 R0
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_6:
        0 LOADB                            R1 1
        1 SETTABLEKS                       R1 R0 K0 ["isMounted"]
        3 GETIMPORT                        R1 K2 [spawn]
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          VAL R0
        7 CAPTURE                          UPVAL U0
        8 CALL                             R1 1 0
        9 GETTABLEKS                       R1 R0 K3 ["props"]
       11 GETTABLEKS                       R1 R1 K4 ["Id"]
       13 JUMPIFNOT                        R1 ; [+2]
       14 JUMPIFNOTEQKN                    R1 K5 [0] ; [+5]
       16 GETIMPORT                        R2 K7 [game]
       18 GETTABLEKS                       R1 R2 K8 ["GameId"]
       20 JUMPIFNOT                        R1 ; [+26]
       21 JUMPIFEQKN                       R1 K5 [0] ; [+25]
       23 GETUPVAL                         R2 1
       24 NEWTABLE                         R3 0 1
       26 MOVE                             R4 R1
       27 SETLIST                          R3 R4 1 [1]
       29 CALL                             R2 1 1
       30 NEWCLOSURE                       R4 P1
       31 CAPTURE                          VAL R0
       32 CAPTURE                          REF R1
       33 NAMECALL                         R2 R2 K9 ["andThen"]
       35 CALL                             R2 2 0
       36 GETUPVAL                         R2 2
       37 MOVE                             R3 R1
       38 CALL                             R2 1 1
       39 NEWCLOSURE                       R4 P2
       40 CAPTURE                          VAL R0
       41 CAPTURE                          UPVAL U3
       42 CAPTURE                          UPVAL U4
       43 DUPCLOSURE                       R5 K10 [PROTO_5]
       44 NAMECALL                         R2 R2 K9 ["andThen"]
       46 CALL                             R2 3 0
       47 CLOSEUPVALS                      R1
       48 RETURN                           R0 0

PROTO_7:
        0 LOADB                            R1 0
        1 SETTABLEKS                       R1 R0 K0 ["isMounted"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R3 R0 K1 ["props"]
        6 GETTABLEKS                       R3 R3 K2 ["CloseMode"]
        8 NAMECALL                         R1 R1 K3 ["CloseAfterPublish"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+13]
        2 GETUPVAL                         R1 1
        3 JUMPIFNOT                        R1 ; [+11]
        4 JUMPIFNOT                        R0 ; [+7]
        5 GETUPVAL                         R1 2
        6 GETUPVAL                         R2 3
        7 GETTABLEKS                       R2 R2 K0 ["Id"]
        9 CALL                             R1 1 1
       10 CALL                             R1 0 0
       11 RETURN                           R0 0
       12 GETUPVAL                         R1 4
       13 CALL                             R1 0 0
       14 RETURN                           R0 0
       15 JUMPIF                           R0 ; [+3]
       16 GETUPVAL                         R1 4
       17 CALL                             R1 0 0
       18 RETURN                           R0 0
       19 GETUPVAL                         R1 5
       20 CALL                             R1 0 1
       21 JUMPIFNOT                        R1 ; [+32]
       22 GETUPVAL                         R1 4
       23 CALL                             R1 0 0
       24 GETUPVAL                         R1 6
       25 GETTABLEKS                       R1 R1 K1 ["openPublishStatus"]
       27 DUPTABLE                         R2 K6 [{["publishStatusPanel"], ["source"] = "successScreen", ["entryPoint"]}]
       28 GETUPVAL                         R3 3
       29 GETTABLEKS                       R3 R3 K7 ["PublishStatusPanel"]
       31 SETTABLEKS                       R3 R2 K2 ["publishStatusPanel"]
       33 GETUPVAL                         R4 7
       34 CALL                             R4 0 1
       35 JUMPIFNOT                        R4 ; [+6]
       36 GETUPVAL                         R3 8
       37 GETTABLEKS                       R3 R3 K8 ["EntryPoint"]
       39 GETTABLEKS                       R3 R3 K9 ["ManageAudience"]
       41 JUMP                             ; [+1]
       42 LOADNIL                          R3
       43 SETTABLEKS                       R3 R2 K5 ["entryPoint"]
       45 CALL                             R1 1 1
       46 JUMPIF                           R1 ; [+13]
       47 GETUPVAL                         R1 9
       48 GETUPVAL                         R2 3
       49 GETTABLEKS                       R2 R2 K0 ["Id"]
       51 CALL                             R1 1 1
       52 CALL                             R1 0 0
       53 RETURN                           R0 0
       54 GETUPVAL                         R1 9
       55 GETUPVAL                         R2 3
       56 GETTABLEKS                       R2 R2 K0 ["Id"]
       58 CALL                             R1 1 1
       59 CALL                             R1 0 0
       60 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["OnClose"]
        8 GETTABLEKS                       R5 R1 K4 ["Name"]
       10 GETTABLEKS                       R6 R1 K5 ["ParentGameName"]
       12 LOADK                            R9 K6 ["PublishSuccess"]
       13 LOADK                            R10 K7 ["FindInGame"]
       14 NEWTABLE                         R11 0 1
       16 MOVE                             R12 R6
       17 SETLIST                          R11 R12 1 [1]
       19 NAMECALL                         R7 R3 K8 ["getText"]
       21 CALL                             R7 4 1
       22 LOADK                            R10 K6 ["PublishSuccess"]
       23 LOADK                            R11 K9 ["Success"]
       24 NAMECALL                         R8 R3 K8 ["getText"]
       26 CALL                             R8 3 1
       27 GETTABLEKS                       R9 R1 K10 ["IsPublish"]
       29 JUMPIFNOTEQKB                    R9 FALSE ; [+7]
       31 LOADK                            R11 K6 ["PublishSuccess"]
       32 LOADK                            R12 K11 ["SaveSuccess"]
       33 NAMECALL                         R9 R3 K8 ["getText"]
       35 CALL                             R9 3 1
       36 MOVE                             R8 R9
       37 GETTABLEKS                       R9 R0 K12 ["state"]
       39 GETTABLEKS                       R9 R9 K13 ["isPublic"]
       41 GETTABLEKS                       R10 R0 K12 ["state"]
       43 GETTABLEKS                       R10 R10 K14 ["isUnrated"]
       45 LOADK                            R13 K6 ["PublishSuccess"]
       46 LOADK                            R14 K15 ["Private"]
       47 NAMECALL                         R11 R3 K8 ["getText"]
       49 CALL                             R11 3 1
       50 JUMPIFNOT                        R9 ; [+14]
       51 JUMPIFNOT                        R10 ; [+7]
       52 LOADK                            R14 K6 ["PublishSuccess"]
       53 LOADK                            R15 K16 ["PublicUnrated"]
       54 NAMECALL                         R12 R3 K8 ["getText"]
       56 CALL                             R12 3 1
       57 MOVE                             R11 R12
       58 JUMP                             ; [+6]
       59 LOADK                            R14 K6 ["PublishSuccess"]
       60 LOADK                            R15 K17 ["Public"]
       61 NAMECALL                         R12 R3 K8 ["getText"]
       63 CALL                             R12 3 1
       64 MOVE                             R11 R12
       65 GETUPVAL                         R13 0
       66 CALL                             R13 0 1
       67 JUMPIFNOT                        R13 ; [+2]
       68 DUPTABLE                         R12 K22 [{["Name"] = "ViewPublishStatus", ["Default"] = True, ["Value"] = True}]
       69 JUMP                             ; [+6]
       70 DUPTABLE                         R12 K25 [{["Name"] = "ViewOnCreatorHub", ["Default"] = True, ["Value"] = True, ["LeftIcon"]}]
       71 GETUPVAL                         R14 1
       72 GETTABLEKS                       R13 R14 K26 ["icons/navigation/externallink"]
       74 SETTABLEKS                       R13 R12 K24 ["LeftIcon"]
       76 GETTABLEKS                       R14 R1 K10 ["IsPublish"]
       78 JUMPIFNOT                        R14 ; [+414]
       79 GETUPVAL                         R13 2
       80 GETTABLEKS                       R13 R13 K27 ["createElement"]
       82 LOADK                            R14 K28 ["Frame"]
       83 DUPTABLE                         R15 K33 [{["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
       84 GETIMPORT                        R16 K36 [UDim2.fromScale]
       86 LOADN                            R17 1
       87 LOADN                            R18 1
       88 CALL                             R16 2 1
       89 SETTABLEKS                       R16 R15 K29 ["Size"]
       91 GETTABLEKS                       R16 R2 K37 ["backgroundColor"]
       93 SETTABLEKS                       R16 R15 K30 ["BackgroundColor3"]
       95 DUPTABLE                         R16 K40 [{"CenterStack", "BottomBar"}]
       96 GETUPVAL                         R17 2
       97 GETTABLEKS                       R17 R17 K27 ["createElement"]
       99 LOADK                            R18 K28 ["Frame"]
      100 DUPTABLE                         R19 K44 [{["BackgroundTransparency"] = 1, ["Size"], ["Position"]}]
      101 GETIMPORT                        R20 K46 [UDim2.new]
      103 LOADN                            R21 1
      104 LOADN                            R22 0
      105 LOADN                            R23 1
      106 GETTABLEKS                       R25 R2 K47 ["FOOTER_HEIGHT"]
      108 MINUS                            R24 R25
      109 CALL                             R20 4 1
      110 SETTABLEKS                       R20 R19 K29 ["Size"]
      112 GETIMPORT                        R20 K46 [UDim2.new]
      114 LOADN                            R21 0
      115 LOADN                            R22 0
      116 LOADN                            R23 0
      117 LOADN                            R24 0
      118 CALL                             R20 4 1
      119 SETTABLEKS                       R20 R19 K43 ["Position"]
      121 DUPTABLE                         R20 K56 [{"Layout", "Success", "SpacerAfterSuccess", "Icon", "SpacerAfterIcon", "Name", "SpacerAfterName", "Rating", "SpacerAfterRating", "Description"}]
      122 GETUPVAL                         R21 2
      123 GETTABLEKS                       R21 R21 K27 ["createElement"]
      125 LOADK                            R22 K57 ["UIListLayout"]
      126 DUPTABLE                         R23 K63 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "Padding", "SortOrder"}]
      127 GETIMPORT                        R24 K66 [Enum.FillDirection.Vertical]
      129 SETTABLEKS                       R24 R23 K58 ["FillDirection"]
      131 GETIMPORT                        R24 K68 [Enum.HorizontalAlignment.Center]
      133 SETTABLEKS                       R24 R23 K59 ["HorizontalAlignment"]
      135 GETIMPORT                        R24 K69 [Enum.VerticalAlignment.Center]
      137 SETTABLEKS                       R24 R23 K60 ["VerticalAlignment"]
      139 GETIMPORT                        R24 K71 [UDim.new]
      141 LOADN                            R25 0
      142 LOADN                            R26 0
      143 CALL                             R24 2 1
      144 SETTABLEKS                       R24 R23 K61 ["Padding"]
      146 GETIMPORT                        R24 K73 [Enum.SortOrder.LayoutOrder]
      148 SETTABLEKS                       R24 R23 K62 ["SortOrder"]
      150 CALL                             R21 2 1
      151 SETTABLEKS                       R21 R20 K48 ["Layout"]
      153 GETUPVAL                         R21 2
      154 GETTABLEKS                       R21 R21 K27 ["createElement"]
      156 LOADK                            R22 K74 ["TextLabel"]
      157 DUPTABLE                         R23 K83 [{["LayoutOrder"] = 1, ["Text"], ["AutomaticSize"], ["TextSize"] = 24, ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextYAlignment"], ["TextColor3"], ["Font"]}]
      158 SETTABLEKS                       R8 R23 K75 ["Text"]
      160 GETIMPORT                        R24 K85 [Enum.AutomaticSize.XY]
      162 SETTABLEKS                       R24 R23 K76 ["AutomaticSize"]
      164 GETIMPORT                        R24 K86 [Enum.TextXAlignment.Center]
      166 SETTABLEKS                       R24 R23 K79 ["TextXAlignment"]
      168 GETIMPORT                        R24 K88 [Enum.TextYAlignment.Top]
      170 SETTABLEKS                       R24 R23 K80 ["TextYAlignment"]
      172 GETTABLEKS                       R24 R2 K89 ["successText"]
      174 GETTABLEKS                       R24 R24 K90 ["text"]
      176 SETTABLEKS                       R24 R23 K81 ["TextColor3"]
      178 GETTABLEKS                       R24 R2 K89 ["successText"]
      180 GETTABLEKS                       R24 R24 K91 ["font"]
      182 SETTABLEKS                       R24 R23 K82 ["Font"]
      184 CALL                             R21 2 1
      185 SETTABLEKS                       R21 R20 K9 ["Success"]
      187 GETUPVAL                         R21 2
      188 GETTABLEKS                       R21 R21 K27 ["createElement"]
      190 LOADK                            R22 K28 ["Frame"]
      191 DUPTABLE                         R23 K93 [{["LayoutOrder"] = 2, ["BackgroundTransparency"] = 1, ["Size"]}]
      192 GETIMPORT                        R24 K95 [UDim2.fromOffset]
      194 LOADN                            R25 0
      195 LOADN                            R26 28
      196 CALL                             R24 2 1
      197 SETTABLEKS                       R24 R23 K29 ["Size"]
      199 CALL                             R21 2 1
      200 SETTABLEKS                       R21 R20 K49 ["SpacerAfterSuccess"]
      202 GETUPVAL                         R21 2
      203 GETTABLEKS                       R21 R21 K27 ["createElement"]
      205 LOADK                            R22 K96 ["ImageLabel"]
      206 DUPTABLE                         R23 K99 [{["LayoutOrder"] = 3, ["Size"], ["BackgroundTransparency"] = 1, ["Image"], ["BorderSizePixel"] = 0}]
      207 GETIMPORT                        R24 K95 [UDim2.fromOffset]
      209 LOADN                            R25 150
      210 LOADN                            R26 150
      211 CALL                             R24 2 1
      212 SETTABLEKS                       R24 R23 K29 ["Size"]
      214 GETTABLEKS                       R25 R0 K12 ["state"]
      216 GETTABLEKS                       R25 R25 K100 ["assetFetchStatus"]
      218 GETIMPORT                        R26 K102 [Enum.AssetFetchStatus.Success]
      220 JUMPIFNOTEQ                      R25 R26 ; [+4]
      222 GETTABLEKS                       R24 R0 K103 ["thumbnailUrl"]
      224 JUMPIF                           R24 ; [+4]
      225 GETTABLEKS                       R24 R2 K104 ["icons"]
      227 GETTABLEKS                       R24 R24 K105 ["thumbnailPlaceHolder"]
      229 SETTABLEKS                       R24 R23 K98 ["Image"]
      231 CALL                             R21 2 1
      232 SETTABLEKS                       R21 R20 K50 ["Icon"]
      234 GETUPVAL                         R21 2
      235 GETTABLEKS                       R21 R21 K27 ["createElement"]
      237 LOADK                            R22 K28 ["Frame"]
      238 DUPTABLE                         R23 K107 [{["LayoutOrder"] = 4, ["BackgroundTransparency"] = 1, ["Size"]}]
      239 GETIMPORT                        R24 K95 [UDim2.fromOffset]
      241 LOADN                            R25 0
      242 LOADN                            R26 24
      243 CALL                             R24 2 1
      244 SETTABLEKS                       R24 R23 K29 ["Size"]
      246 CALL                             R21 2 1
      247 SETTABLEKS                       R21 R20 K51 ["SpacerAfterIcon"]
      249 GETUPVAL                         R21 2
      250 GETTABLEKS                       R21 R21 K27 ["createElement"]
      252 LOADK                            R22 K74 ["TextLabel"]
      253 DUPTABLE                         R23 K110 [{["LayoutOrder"] = 5, ["Text"], ["AutomaticSize"], ["TextSize"] = 20, ["BackgroundTransparency"] = 1, ["TextColor3"], ["TextXAlignment"], ["Font"]}]
      254 SETTABLEKS                       R5 R23 K75 ["Text"]
      256 GETIMPORT                        R24 K85 [Enum.AutomaticSize.XY]
      258 SETTABLEKS                       R24 R23 K76 ["AutomaticSize"]
      260 GETTABLEKS                       R24 R2 K111 ["header"]
      262 GETTABLEKS                       R24 R24 K90 ["text"]
      264 SETTABLEKS                       R24 R23 K81 ["TextColor3"]
      266 GETIMPORT                        R24 K86 [Enum.TextXAlignment.Center]
      268 SETTABLEKS                       R24 R23 K79 ["TextXAlignment"]
      270 GETTABLEKS                       R24 R2 K111 ["header"]
      272 GETTABLEKS                       R24 R24 K91 ["font"]
      274 SETTABLEKS                       R24 R23 K82 ["Font"]
      276 CALL                             R21 2 1
      277 SETTABLEKS                       R21 R20 K4 ["Name"]
      279 GETUPVAL                         R21 2
      280 GETTABLEKS                       R21 R21 K27 ["createElement"]
      282 LOADK                            R22 K28 ["Frame"]
      283 DUPTABLE                         R23 K113 [{["LayoutOrder"] = 6, ["BackgroundTransparency"] = 1, ["Size"]}]
      284 GETIMPORT                        R24 K95 [UDim2.fromOffset]
      286 LOADN                            R25 0
      287 LOADN                            R26 6
      288 CALL                             R24 2 1
      289 SETTABLEKS                       R24 R23 K29 ["Size"]
      291 CALL                             R21 2 1
      292 SETTABLEKS                       R21 R20 K52 ["SpacerAfterName"]
      294 GETUPVAL                         R21 2
      295 GETTABLEKS                       R21 R21 K27 ["createElement"]
      297 LOADK                            R22 K74 ["TextLabel"]
      298 DUPTABLE                         R23 K115 [{["LayoutOrder"] = 7, ["Text"], ["AutomaticSize"], ["TextSize"], ["BackgroundTransparency"] = 1, ["TextColor3"], ["TextXAlignment"], ["Font"]}]
      299 SETTABLEKS                       R11 R23 K75 ["Text"]
      301 GETIMPORT                        R24 K85 [Enum.AutomaticSize.XY]
      303 SETTABLEKS                       R24 R23 K76 ["AutomaticSize"]
      305 GETTABLEKS                       R25 R2 K116 ["fontStyle"]
      307 GETTABLEKS                       R25 R25 K117 ["Subtext"]
      309 GETTABLEKS                       R25 R25 K77 ["TextSize"]
      311 ORK                              R24 R25 K109 [20]
      312 SETTABLEKS                       R24 R23 K77 ["TextSize"]
      314 JUMPIFNOT                        R9 ; [+9]
      315 JUMPIFNOT                        R10 ; [+3]
      316 GETTABLEKS                       R24 R2 K118 ["errorColor"]
      318 JUMPIF                           R24 ; [+9]
      319 GETTABLEKS                       R24 R2 K89 ["successText"]
      321 GETTABLEKS                       R24 R24 K90 ["text"]
      323 JUMPIF                           R24 ; [+4]
      324 GETTABLEKS                       R24 R2 K111 ["header"]
      326 GETTABLEKS                       R24 R24 K90 ["text"]
      328 SETTABLEKS                       R24 R23 K81 ["TextColor3"]
      330 GETIMPORT                        R24 K86 [Enum.TextXAlignment.Center]
      332 SETTABLEKS                       R24 R23 K79 ["TextXAlignment"]
      334 GETTABLEKS                       R24 R2 K116 ["fontStyle"]
      336 GETTABLEKS                       R24 R24 K117 ["Subtext"]
      338 GETTABLEKS                       R24 R24 K82 ["Font"]
      340 JUMPIF                           R24 ; [+2]
      341 GETTABLEKS                       R24 R2 K91 ["font"]
      343 SETTABLEKS                       R24 R23 K82 ["Font"]
      345 CALL                             R21 2 1
      346 SETTABLEKS                       R21 R20 K53 ["Rating"]
      348 GETUPVAL                         R21 2
      349 GETTABLEKS                       R21 R21 K27 ["createElement"]
      351 LOADK                            R22 K28 ["Frame"]
      352 DUPTABLE                         R23 K120 [{["LayoutOrder"] = 8, ["BackgroundTransparency"] = 1, ["Size"]}]
      353 GETIMPORT                        R24 K95 [UDim2.fromOffset]
      355 LOADN                            R25 0
      356 LOADN                            R26 30
      357 CALL                             R24 2 1
      358 SETTABLEKS                       R24 R23 K29 ["Size"]
      360 CALL                             R21 2 1
      361 SETTABLEKS                       R21 R20 K54 ["SpacerAfterRating"]
      363 GETUPVAL                         R21 2
      364 GETTABLEKS                       R21 R21 K27 ["createElement"]
      366 LOADK                            R22 K74 ["TextLabel"]
      367 DUPTABLE                         R23 K123 [{["LayoutOrder"] = 9, ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["Text"], ["TextWrapped"] = True, ["TextXAlignment"], ["TextYAlignment"], ["Font"], ["TextSize"], ["TextColor3"]}]
      368 GETIMPORT                        R24 K85 [Enum.AutomaticSize.XY]
      370 SETTABLEKS                       R24 R23 K76 ["AutomaticSize"]
      372 JUMPIFNOT                        R9 ; [+7]
      373 JUMPIFNOT                        R10 ; [+6]
      374 LOADK                            R26 K6 ["PublishSuccess"]
      375 LOADK                            R27 K124 ["PostPublishInfoUnrated"]
      376 NAMECALL                         R24 R3 K8 ["getText"]
      378 CALL                             R24 3 1
      379 JUMP                             ; [+5]
      380 LOADK                            R26 K6 ["PublishSuccess"]
      381 LOADK                            R27 K125 ["PostPublishInfo"]
      382 NAMECALL                         R24 R3 K8 ["getText"]
      384 CALL                             R24 3 1
      385 SETTABLEKS                       R24 R23 K75 ["Text"]
      387 GETIMPORT                        R24 K86 [Enum.TextXAlignment.Center]
      389 SETTABLEKS                       R24 R23 K79 ["TextXAlignment"]
      391 GETIMPORT                        R24 K88 [Enum.TextYAlignment.Top]
      393 SETTABLEKS                       R24 R23 K80 ["TextYAlignment"]
      395 GETTABLEKS                       R24 R2 K116 ["fontStyle"]
      397 GETTABLEKS                       R24 R24 K117 ["Subtext"]
      399 GETTABLEKS                       R24 R24 K82 ["Font"]
      401 JUMPIF                           R24 ; [+2]
      402 GETTABLEKS                       R24 R2 K91 ["font"]
      404 SETTABLEKS                       R24 R23 K82 ["Font"]
      406 GETTABLEKS                       R24 R2 K116 ["fontStyle"]
      408 GETTABLEKS                       R24 R24 K117 ["Subtext"]
      410 GETTABLEKS                       R24 R24 K77 ["TextSize"]
      412 SETTABLEKS                       R24 R23 K77 ["TextSize"]
      414 GETTABLEKS                       R24 R2 K116 ["fontStyle"]
      416 GETTABLEKS                       R24 R24 K117 ["Subtext"]
      418 GETTABLEKS                       R24 R24 K81 ["TextColor3"]
      420 SETTABLEKS                       R24 R23 K81 ["TextColor3"]
      422 CALL                             R21 2 1
      423 SETTABLEKS                       R21 R20 K55 ["Description"]
      425 CALL                             R17 3 1
      426 SETTABLEKS                       R17 R16 K38 ["CenterStack"]
      428 GETUPVAL                         R17 2
      429 GETTABLEKS                       R17 R17 K27 ["createElement"]
      431 GETUPVAL                         R18 3
      432 DUPTABLE                         R19 K132 [{["AnchorPoint"], ["Position"], ["HorizontalAlignment"], ["LocalizationNamespace"] = "PublishSuccess", ["AutoWidth"] = True, ["Spacing"] = 8, ["Buttons"], ["buttonActivated"]}]
      433 GETIMPORT                        R20 K134 [Vector2.new]
      435 LOADK                            R21 K135 [0.5]
      436 LOADN                            R22 1
      437 CALL                             R20 2 1
      438 SETTABLEKS                       R20 R19 K126 ["AnchorPoint"]
      440 GETIMPORT                        R20 K46 [UDim2.new]
      442 LOADK                            R21 K135 [0.5]
      443 LOADN                            R22 0
      444 LOADN                            R23 1
      445 LOADN                            R24 -10
      446 CALL                             R20 4 1
      447 SETTABLEKS                       R20 R19 K43 ["Position"]
      449 GETIMPORT                        R20 K68 [Enum.HorizontalAlignment.Center]
      451 SETTABLEKS                       R20 R19 K59 ["HorizontalAlignment"]
      453 JUMPIFNOT                        R9 ; [+13]
      454 JUMPIFNOT                        R10 ; [+12]
      455 NEWTABLE                         R20 0 2
      457 DUPTABLE                         R21 K138 [{["Name"] = "Done", ["Default"] = False, ["Value"] = False}]
      458 DUPTABLE                         R22 K140 [{["Name"] = "ViewQuestionnaire", ["Default"] = True, ["Value"] = True, ["LeftIcon"]}]
      459 GETUPVAL                         R24 1
      460 GETTABLEKS                       R23 R24 K26 ["icons/navigation/externallink"]
      462 SETTABLEKS                       R23 R22 K24 ["LeftIcon"]
      464 SETLIST                          R20 R21 2 [1]
      466 JUMP                             ; [+6]
      467 NEWTABLE                         R20 0 2
      469 MOVE                             R21 R12
      470 DUPTABLE                         R22 K138 [{["Name"] = "Done", ["Default"] = False, ["Value"] = False}]
      471 SETLIST                          R20 R21 2 [1]
      473 SETTABLEKS                       R20 R19 K130 ["Buttons"]
      475 NEWCLOSURE                       R20 P0
      476 CAPTURE                          VAL R9
      477 CAPTURE                          VAL R10
      478 CAPTURE                          UPVAL U4
      479 CAPTURE                          VAL R1
      480 CAPTURE                          VAL R4
      481 CAPTURE                          UPVAL U0
      482 CAPTURE                          UPVAL U5
      483 CAPTURE                          UPVAL U6
      484 CAPTURE                          UPVAL U7
      485 CAPTURE                          UPVAL U8
      486 SETTABLEKS                       R20 R19 K131 ["buttonActivated"]
      488 CALL                             R17 2 1
      489 SETTABLEKS                       R17 R16 K39 ["BottomBar"]
      491 CALL                             R13 3 1
      492 RETURN                           R13 1
      493 GETUPVAL                         R13 2
      494 GETTABLEKS                       R13 R13 K27 ["createElement"]
      496 LOADK                            R14 K28 ["Frame"]
      497 DUPTABLE                         R15 K33 [{["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
      498 GETIMPORT                        R16 K36 [UDim2.fromScale]
      500 LOADN                            R17 1
      501 LOADN                            R18 1
      502 CALL                             R16 2 1
      503 SETTABLEKS                       R16 R15 K29 ["Size"]
      505 GETTABLEKS                       R16 R2 K37 ["backgroundColor"]
      507 SETTABLEKS                       R16 R15 K30 ["BackgroundColor3"]
      509 DUPTABLE                         R16 K143 [{"Icon", "Name", "Success", "ParentGame", "CloseButton"}]
      510 GETUPVAL                         R17 2
      511 GETTABLEKS                       R17 R17 K27 ["createElement"]
      513 LOADK                            R18 K96 ["ImageLabel"]
      514 DUPTABLE                         R19 K144 [{["Position"], ["AnchorPoint"], ["Size"], ["Image"], ["BorderSizePixel"] = 0}]
      515 GETIMPORT                        R20 K36 [UDim2.fromScale]
      517 LOADK                            R21 K135 [0.5]
      518 LOADK                            R22 K145 [0.2]
      519 CALL                             R20 2 1
      520 SETTABLEKS                       R20 R19 K43 ["Position"]
      522 GETIMPORT                        R20 K134 [Vector2.new]
      524 LOADK                            R21 K135 [0.5]
      525 LOADK                            R22 K135 [0.5]
      526 CALL                             R20 2 1
      527 SETTABLEKS                       R20 R19 K126 ["AnchorPoint"]
      529 GETIMPORT                        R20 K95 [UDim2.fromOffset]
      531 LOADN                            R21 150
      532 LOADN                            R22 150
      533 CALL                             R20 2 1
      534 SETTABLEKS                       R20 R19 K29 ["Size"]
      536 GETTABLEKS                       R21 R0 K12 ["state"]
      538 GETTABLEKS                       R21 R21 K100 ["assetFetchStatus"]
      540 GETIMPORT                        R22 K102 [Enum.AssetFetchStatus.Success]
      542 JUMPIFNOTEQ                      R21 R22 ; [+4]
      544 GETTABLEKS                       R20 R0 K103 ["thumbnailUrl"]
      546 JUMPIF                           R20 ; [+4]
      547 GETTABLEKS                       R20 R2 K104 ["icons"]
      549 GETTABLEKS                       R20 R20 K105 ["thumbnailPlaceHolder"]
      551 SETTABLEKS                       R20 R19 K98 ["Image"]
      553 CALL                             R17 2 1
      554 SETTABLEKS                       R17 R16 K50 ["Icon"]
      556 GETUPVAL                         R17 2
      557 GETTABLEKS                       R17 R17 K27 ["createElement"]
      559 LOADK                            R18 K74 ["TextLabel"]
      560 DUPTABLE                         R19 K146 [{["Text"], ["Position"], ["TextSize"] = 20, ["BackgroundTransparency"] = 1, ["TextColor3"], ["TextXAlignment"], ["Font"]}]
      561 SETTABLEKS                       R5 R19 K75 ["Text"]
      563 GETIMPORT                        R20 K36 [UDim2.fromScale]
      565 LOADK                            R21 K135 [0.5]
      566 LOADK                            R22 K147 [0.35]
      567 CALL                             R20 2 1
      568 SETTABLEKS                       R20 R19 K43 ["Position"]
      570 GETTABLEKS                       R20 R2 K111 ["header"]
      572 GETTABLEKS                       R20 R20 K90 ["text"]
      574 SETTABLEKS                       R20 R19 K81 ["TextColor3"]
      576 GETIMPORT                        R20 K86 [Enum.TextXAlignment.Center]
      578 SETTABLEKS                       R20 R19 K79 ["TextXAlignment"]
      580 GETTABLEKS                       R20 R2 K111 ["header"]
      582 GETTABLEKS                       R20 R20 K91 ["font"]
      584 SETTABLEKS                       R20 R19 K82 ["Font"]
      586 CALL                             R17 2 1
      587 SETTABLEKS                       R17 R16 K4 ["Name"]
      589 GETUPVAL                         R17 2
      590 GETTABLEKS                       R17 R17 K27 ["createElement"]
      592 LOADK                            R18 K74 ["TextLabel"]
      593 DUPTABLE                         R19 K148 [{["Text"], ["Position"], ["TextSize"] = 24, ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextColor3"], ["Font"]}]
      594 SETTABLEKS                       R8 R19 K75 ["Text"]
      596 GETIMPORT                        R20 K36 [UDim2.fromScale]
      598 LOADK                            R21 K135 [0.5]
      599 LOADK                            R22 K149 [0.4]
      600 CALL                             R20 2 1
      601 SETTABLEKS                       R20 R19 K43 ["Position"]
      603 GETIMPORT                        R20 K86 [Enum.TextXAlignment.Center]
      605 SETTABLEKS                       R20 R19 K79 ["TextXAlignment"]
      607 GETTABLEKS                       R20 R2 K89 ["successText"]
      609 GETTABLEKS                       R20 R20 K90 ["text"]
      611 SETTABLEKS                       R20 R19 K81 ["TextColor3"]
      613 GETTABLEKS                       R20 R2 K89 ["successText"]
      615 GETTABLEKS                       R20 R20 K91 ["font"]
      617 SETTABLEKS                       R20 R19 K82 ["Font"]
      619 CALL                             R17 2 1
      620 SETTABLEKS                       R17 R16 K9 ["Success"]
      622 GETUPVAL                         R17 2
      623 GETTABLEKS                       R17 R17 K27 ["createElement"]
      625 LOADK                            R18 K74 ["TextLabel"]
      626 DUPTABLE                         R19 K151 [{["Text"], ["Position"], ["TextSize"] = 18, ["BackgroundTransparency"] = 1, ["TextColor3"], ["TextXAlignment"], ["Font"]}]
      627 SETTABLEKS                       R7 R19 K75 ["Text"]
      629 GETIMPORT                        R20 K36 [UDim2.fromScale]
      631 LOADK                            R21 K135 [0.5]
      632 LOADK                            R22 K135 [0.5]
      633 CALL                             R20 2 1
      634 SETTABLEKS                       R20 R19 K43 ["Position"]
      636 GETTABLEKS                       R20 R2 K111 ["header"]
      638 GETTABLEKS                       R20 R20 K90 ["text"]
      640 SETTABLEKS                       R20 R19 K81 ["TextColor3"]
      642 GETIMPORT                        R20 K86 [Enum.TextXAlignment.Center]
      644 SETTABLEKS                       R20 R19 K79 ["TextXAlignment"]
      646 GETTABLEKS                       R20 R2 K111 ["header"]
      648 GETTABLEKS                       R20 R20 K91 ["font"]
      650 SETTABLEKS                       R20 R19 K82 ["Font"]
      652 CALL                             R17 2 1
      653 SETTABLEKS                       R17 R16 K141 ["ParentGame"]
      655 GETUPVAL                         R17 2
      656 GETTABLEKS                       R17 R17 K27 ["createElement"]
      658 GETUPVAL                         R18 9
      659 DUPTABLE                         R19 K155 [{["AnchorPoint"], ["OnClick"], ["Position"], ["Size"], ["Style"] = "Round", ["Text"]}]
      660 GETIMPORT                        R20 K134 [Vector2.new]
      662 LOADK                            R21 K135 [0.5]
      663 LOADK                            R22 K135 [0.5]
      664 CALL                             R20 2 1
      665 SETTABLEKS                       R20 R19 K126 ["AnchorPoint"]
      667 SETTABLEKS                       R4 R19 K152 ["OnClick"]
      669 GETIMPORT                        R20 K36 [UDim2.fromScale]
      671 LOADK                            R21 K135 [0.5]
      672 LOADK                            R22 K156 [0.9]
      673 CALL                             R20 2 1
      674 SETTABLEKS                       R20 R19 K43 ["Position"]
      676 GETIMPORT                        R20 K95 [UDim2.fromOffset]
      678 LOADN                            R21 150
      679 LOADN                            R22 30
      680 CALL                             R20 2 1
      681 SETTABLEKS                       R20 R19 K29 ["Size"]
      683 LOADK                            R22 K157 ["Button"]
      684 LOADK                            R23 K158 ["Close"]
      685 NAMECALL                         R20 R3 K8 ["getText"]
      687 CALL                             R20 3 1
      688 SETTABLEKS                       R20 R19 K75 ["Text"]
      690 CALL                             R17 2 1
      691 SETTABLEKS                       R17 R16 K142 ["CloseButton"]
      693 CALL                             R13 3 1
      694 RETURN                           R13 1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+13]
        2 GETUPVAL                         R1 1
        3 JUMPIFNOT                        R1 ; [+11]
        4 JUMPIFNOT                        R0 ; [+7]
        5 GETUPVAL                         R1 2
        6 GETUPVAL                         R2 3
        7 GETTABLEKS                       R2 R2 K0 ["Id"]
        9 CALL                             R1 1 1
       10 CALL                             R1 0 0
       11 RETURN                           R0 0
       12 GETUPVAL                         R1 4
       13 CALL                             R1 0 0
       14 RETURN                           R0 0
       15 JUMPIF                           R0 ; [+3]
       16 GETUPVAL                         R1 4
       17 CALL                             R1 0 0
       18 RETURN                           R0 0
       19 GETUPVAL                         R1 5
       20 CALL                             R1 0 1
       21 JUMPIFNOT                        R1 ; [+32]
       22 GETUPVAL                         R1 4
       23 CALL                             R1 0 0
       24 GETUPVAL                         R1 6
       25 GETTABLEKS                       R1 R1 K1 ["openPublishStatus"]
       27 DUPTABLE                         R2 K6 [{["publishStatusPanel"], ["source"] = "successScreen", ["entryPoint"]}]
       28 GETUPVAL                         R3 3
       29 GETTABLEKS                       R3 R3 K7 ["PublishStatusPanel"]
       31 SETTABLEKS                       R3 R2 K2 ["publishStatusPanel"]
       33 GETUPVAL                         R4 7
       34 CALL                             R4 0 1
       35 JUMPIFNOT                        R4 ; [+6]
       36 GETUPVAL                         R3 8
       37 GETTABLEKS                       R3 R3 K8 ["EntryPoint"]
       39 GETTABLEKS                       R3 R3 K9 ["ManageAudience"]
       41 JUMP                             ; [+1]
       42 LOADNIL                          R3
       43 SETTABLEKS                       R3 R2 K5 ["entryPoint"]
       45 CALL                             R1 1 1
       46 JUMPIF                           R1 ; [+13]
       47 GETUPVAL                         R1 9
       48 GETUPVAL                         R2 3
       49 GETTABLEKS                       R2 R2 K0 ["Id"]
       51 CALL                             R1 1 1
       52 CALL                             R1 0 0
       53 RETURN                           R0 0
       54 GETUPVAL                         R1 9
       55 GETUPVAL                         R2 3
       56 GETTABLEKS                       R2 R2 K0 ["Id"]
       58 CALL                             R1 1 1
       59 CALL                             R1 0 0
       60 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+4]
        3 NAMECALL                         R1 R0 K0 ["renderLegacy"]
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1
        7 GETTABLEKS                       R1 R0 K1 ["props"]
        9 GETTABLEKS                       R2 R1 K2 ["Stylizer"]
       11 GETTABLEKS                       R3 R1 K3 ["Localization"]
       13 GETTABLEKS                       R4 R1 K4 ["OnClose"]
       15 GETTABLEKS                       R5 R1 K5 ["Name"]
       17 GETTABLEKS                       R6 R1 K6 ["ParentGameName"]
       19 LOADK                            R9 K7 ["PublishSuccess"]
       20 LOADK                            R10 K8 ["FindInGame"]
       21 NEWTABLE                         R11 0 1
       23 MOVE                             R12 R6
       24 SETLIST                          R11 R12 1 [1]
       26 NAMECALL                         R7 R3 K9 ["getText"]
       28 CALL                             R7 4 1
       29 LOADK                            R10 K7 ["PublishSuccess"]
       30 LOADK                            R11 K10 ["Success"]
       31 NAMECALL                         R8 R3 K9 ["getText"]
       33 CALL                             R8 3 1
       34 GETTABLEKS                       R9 R1 K11 ["IsPublish"]
       36 JUMPIFNOTEQKB                    R9 FALSE ; [+7]
       38 LOADK                            R11 K7 ["PublishSuccess"]
       39 LOADK                            R12 K12 ["SaveSuccess"]
       40 NAMECALL                         R9 R3 K9 ["getText"]
       42 CALL                             R9 3 1
       43 MOVE                             R8 R9
       44 GETTABLEKS                       R9 R0 K13 ["state"]
       46 GETTABLEKS                       R9 R9 K14 ["isPublic"]
       48 GETTABLEKS                       R10 R0 K13 ["state"]
       50 GETTABLEKS                       R10 R10 K15 ["isUnrated"]
       52 LOADK                            R13 K7 ["PublishSuccess"]
       53 LOADK                            R14 K16 ["Private"]
       54 NAMECALL                         R11 R3 K9 ["getText"]
       56 CALL                             R11 3 1
       57 JUMPIFNOT                        R9 ; [+14]
       58 JUMPIFNOT                        R10 ; [+7]
       59 LOADK                            R14 K7 ["PublishSuccess"]
       60 LOADK                            R15 K17 ["PublicUnrated"]
       61 NAMECALL                         R12 R3 K9 ["getText"]
       63 CALL                             R12 3 1
       64 MOVE                             R11 R12
       65 JUMP                             ; [+6]
       66 LOADK                            R14 K7 ["PublishSuccess"]
       67 LOADK                            R15 K18 ["Public"]
       68 NAMECALL                         R12 R3 K9 ["getText"]
       70 CALL                             R12 3 1
       71 MOVE                             R11 R12
       72 GETUPVAL                         R13 1
       73 CALL                             R13 0 1
       74 JUMPIFNOT                        R13 ; [+2]
       75 DUPTABLE                         R12 K23 [{["Name"] = "ViewPublishStatus", ["Default"] = True, ["Value"] = True}]
       76 JUMP                             ; [+6]
       77 DUPTABLE                         R12 K26 [{["Name"] = "ViewOnCreatorHub", ["Default"] = True, ["Value"] = True, ["LeftIcon"]}]
       78 GETUPVAL                         R14 2
       79 GETTABLEKS                       R13 R14 K27 ["icons/navigation/externallink"]
       81 SETTABLEKS                       R13 R12 K25 ["LeftIcon"]
       83 GETTABLEKS                       R14 R1 K11 ["IsPublish"]
       85 JUMPIFNOT                        R14 ; [+46]
       86 GETUPVAL                         R13 3
       87 GETTABLEKS                       R13 R13 K28 ["createElement"]
       89 GETUPVAL                         R14 4
       90 DUPTABLE                         R15 K36 [{["HorizontalAlignment"], ["LocalizationNamespace"] = "PublishSuccess", ["AutoWidth"] = True, ["Spacing"] = 8, ["Buttons"], ["buttonActivated"]}]
       91 GETIMPORT                        R16 K39 [Enum.HorizontalAlignment.Center]
       93 SETTABLEKS                       R16 R15 K29 ["HorizontalAlignment"]
       95 JUMPIFNOT                        R9 ; [+13]
       96 JUMPIFNOT                        R10 ; [+12]
       97 NEWTABLE                         R16 0 2
       99 DUPTABLE                         R17 K42 [{["Name"] = "Done", ["Default"] = False, ["Value"] = False}]
      100 DUPTABLE                         R18 K44 [{["Name"] = "ViewQuestionnaire", ["Default"] = True, ["Value"] = True, ["LeftIcon"]}]
      101 GETUPVAL                         R20 2
      102 GETTABLEKS                       R19 R20 K27 ["icons/navigation/externallink"]
      104 SETTABLEKS                       R19 R18 K25 ["LeftIcon"]
      106 SETLIST                          R16 R17 2 [1]
      108 JUMP                             ; [+6]
      109 NEWTABLE                         R16 0 2
      111 MOVE                             R17 R12
      112 DUPTABLE                         R18 K42 [{["Name"] = "Done", ["Default"] = False, ["Value"] = False}]
      113 SETLIST                          R16 R17 2 [1]
      115 SETTABLEKS                       R16 R15 K34 ["Buttons"]
      117 NEWCLOSURE                       R16 P0
      118 CAPTURE                          VAL R9
      119 CAPTURE                          VAL R10
      120 CAPTURE                          UPVAL U5
      121 CAPTURE                          VAL R1
      122 CAPTURE                          VAL R4
      123 CAPTURE                          UPVAL U1
      124 CAPTURE                          UPVAL U6
      125 CAPTURE                          UPVAL U7
      126 CAPTURE                          UPVAL U8
      127 CAPTURE                          UPVAL U9
      128 SETTABLEKS                       R16 R15 K35 ["buttonActivated"]
      130 CALL                             R13 2 1
      131 JUMP                             ; [+36]
      132 GETUPVAL                         R13 3
      133 GETTABLEKS                       R13 R13 K28 ["createElement"]
      135 GETUPVAL                         R14 10
      136 DUPTABLE                         R15 K52 [{["AnchorPoint"], ["Position"], ["OnClick"], ["Size"], ["Style"] = "Round", ["Text"]}]
      137 GETIMPORT                        R16 K55 [Vector2.new]
      139 LOADK                            R17 K56 [0.5]
      140 LOADK                            R18 K56 [0.5]
      141 CALL                             R16 2 1
      142 SETTABLEKS                       R16 R15 K45 ["AnchorPoint"]
      144 GETIMPORT                        R16 K59 [UDim2.fromScale]
      146 LOADK                            R17 K56 [0.5]
      147 LOADK                            R18 K56 [0.5]
      148 CALL                             R16 2 1
      149 SETTABLEKS                       R16 R15 K46 ["Position"]
      151 SETTABLEKS                       R4 R15 K47 ["OnClick"]
      153 GETIMPORT                        R16 K61 [UDim2.fromOffset]
      155 LOADN                            R17 150
      156 LOADN                            R18 30
      157 CALL                             R16 2 1
      158 SETTABLEKS                       R16 R15 K48 ["Size"]
      160 LOADK                            R18 K62 ["Button"]
      161 LOADK                            R19 K63 ["Close"]
      162 NAMECALL                         R16 R3 K9 ["getText"]
      164 CALL                             R16 3 1
      165 SETTABLEKS                       R16 R15 K51 ["Text"]
      167 CALL                             R13 2 1
      168 GETUPVAL                         R14 3
      169 GETTABLEKS                       R14 R14 K28 ["createElement"]
      171 GETUPVAL                         R15 11
      172 DUPTABLE                         R16 K65 [{"Footer"}]
      173 SETTABLEKS                       R13 R16 K64 ["Footer"]
      175 DUPTABLE                         R17 K69 [{"Icon", "Name", "Success", "Rating", "Description"}]
      176 GETUPVAL                         R18 3
      177 GETTABLEKS                       R18 R18 K28 ["createElement"]
      179 LOADK                            R19 K70 ["ImageLabel"]
      180 DUPTABLE                         R20 K77 [{["LayoutOrder"], ["Size"], ["BackgroundTransparency"] = 1, ["Image"], ["BorderSizePixel"] = 0}]
      181 GETTABLEKS                       R22 R1 K11 ["IsPublish"]
      183 JUMPIFNOT                        R22 ; [+2]
      184 LOADN                            R21 2
      185 JUMP                             ; [+1]
      186 LOADN                            R21 1
      187 SETTABLEKS                       R21 R20 K71 ["LayoutOrder"]
      189 GETIMPORT                        R21 K61 [UDim2.fromOffset]
      191 LOADN                            R22 150
      192 LOADN                            R23 150
      193 CALL                             R21 2 1
      194 SETTABLEKS                       R21 R20 K48 ["Size"]
      196 GETTABLEKS                       R22 R0 K13 ["state"]
      198 GETTABLEKS                       R22 R22 K78 ["assetFetchStatus"]
      200 GETIMPORT                        R23 K80 [Enum.AssetFetchStatus.Success]
      202 JUMPIFNOTEQ                      R22 R23 ; [+4]
      204 GETTABLEKS                       R21 R0 K81 ["thumbnailUrl"]
      206 JUMPIF                           R21 ; [+4]
      207 GETTABLEKS                       R21 R2 K82 ["icons"]
      209 GETTABLEKS                       R21 R21 K83 ["thumbnailPlaceHolder"]
      211 SETTABLEKS                       R21 R20 K74 ["Image"]
      213 CALL                             R18 2 1
      214 SETTABLEKS                       R18 R17 K66 ["Icon"]
      216 GETUPVAL                         R18 3
      217 GETTABLEKS                       R18 R18 K28 ["createElement"]
      219 LOADK                            R19 K84 ["TextLabel"]
      220 DUPTABLE                         R20 K91 [{["LayoutOrder"], ["Text"], ["Size"], ["AutomaticSize"], ["TextWrapped"] = True, ["TextSize"] = 20, ["BackgroundTransparency"] = 1, ["TextColor3"], ["Font"]}]
      221 GETTABLEKS                       R22 R1 K11 ["IsPublish"]
      223 JUMPIFNOT                        R22 ; [+2]
      224 LOADN                            R21 3
      225 JUMP                             ; [+1]
      226 LOADN                            R21 2
      227 SETTABLEKS                       R21 R20 K71 ["LayoutOrder"]
      229 SETTABLEKS                       R5 R20 K51 ["Text"]
      231 GETIMPORT                        R21 K59 [UDim2.fromScale]
      233 LOADN                            R22 1
      234 LOADN                            R23 0
      235 CALL                             R21 2 1
      236 SETTABLEKS                       R21 R20 K48 ["Size"]
      238 GETIMPORT                        R21 K93 [Enum.AutomaticSize.Y]
      240 SETTABLEKS                       R21 R20 K85 ["AutomaticSize"]
      242 GETTABLEKS                       R21 R2 K94 ["header"]
      244 GETTABLEKS                       R21 R21 K95 ["text"]
      246 SETTABLEKS                       R21 R20 K89 ["TextColor3"]
      248 GETTABLEKS                       R21 R2 K94 ["header"]
      250 GETTABLEKS                       R21 R21 K96 ["font"]
      252 SETTABLEKS                       R21 R20 K90 ["Font"]
      254 CALL                             R18 2 1
      255 SETTABLEKS                       R18 R17 K5 ["Name"]
      257 GETUPVAL                         R18 3
      258 GETTABLEKS                       R18 R18 K28 ["createElement"]
      260 LOADK                            R19 K84 ["TextLabel"]
      261 DUPTABLE                         R20 K98 [{["LayoutOrder"], ["Text"], ["Size"], ["AutomaticSize"], ["TextWrapped"] = True, ["TextSize"] = 24, ["BackgroundTransparency"] = 1, ["TextColor3"], ["Font"]}]
      262 GETTABLEKS                       R22 R1 K11 ["IsPublish"]
      264 JUMPIFNOT                        R22 ; [+2]
      265 LOADN                            R21 1
      266 JUMP                             ; [+1]
      267 LOADN                            R21 3
      268 SETTABLEKS                       R21 R20 K71 ["LayoutOrder"]
      270 SETTABLEKS                       R8 R20 K51 ["Text"]
      272 GETIMPORT                        R21 K59 [UDim2.fromScale]
      274 LOADN                            R22 1
      275 LOADN                            R23 0
      276 CALL                             R21 2 1
      277 SETTABLEKS                       R21 R20 K48 ["Size"]
      279 GETIMPORT                        R21 K93 [Enum.AutomaticSize.Y]
      281 SETTABLEKS                       R21 R20 K85 ["AutomaticSize"]
      283 GETTABLEKS                       R21 R2 K99 ["successText"]
      285 GETTABLEKS                       R21 R21 K95 ["text"]
      287 SETTABLEKS                       R21 R20 K89 ["TextColor3"]
      289 GETTABLEKS                       R21 R2 K99 ["successText"]
      291 GETTABLEKS                       R21 R21 K96 ["font"]
      293 SETTABLEKS                       R21 R20 K90 ["Font"]
      295 CALL                             R18 2 1
      296 SETTABLEKS                       R18 R17 K10 ["Success"]
      298 GETTABLEKS                       R18 R1 K11 ["IsPublish"]
      300 JUMPIFNOT                        R18 ; [+55]
      301 GETUPVAL                         R18 3
      302 GETTABLEKS                       R18 R18 K28 ["createElement"]
      304 LOADK                            R19 K84 ["TextLabel"]
      305 DUPTABLE                         R20 K101 [{["LayoutOrder"] = 4, ["Text"], ["Size"], ["AutomaticSize"], ["TextWrapped"] = True, ["TextSize"], ["BackgroundTransparency"] = 1, ["TextColor3"], ["Font"]}]
      306 SETTABLEKS                       R11 R20 K51 ["Text"]
      308 GETIMPORT                        R21 K59 [UDim2.fromScale]
      310 LOADN                            R22 1
      311 LOADN                            R23 0
      312 CALL                             R21 2 1
      313 SETTABLEKS                       R21 R20 K48 ["Size"]
      315 GETIMPORT                        R21 K93 [Enum.AutomaticSize.Y]
      317 SETTABLEKS                       R21 R20 K85 ["AutomaticSize"]
      319 GETTABLEKS                       R22 R2 K102 ["fontStyle"]
      321 GETTABLEKS                       R22 R22 K103 ["Subtext"]
      323 GETTABLEKS                       R22 R22 K87 ["TextSize"]
      325 ORK                              R21 R22 K88 [20]
      326 SETTABLEKS                       R21 R20 K87 ["TextSize"]
      328 JUMPIFNOT                        R9 ; [+9]
      329 JUMPIFNOT                        R10 ; [+3]
      330 GETTABLEKS                       R21 R2 K104 ["errorColor"]
      332 JUMPIF                           R21 ; [+9]
      333 GETTABLEKS                       R21 R2 K99 ["successText"]
      335 GETTABLEKS                       R21 R21 K95 ["text"]
      337 JUMPIF                           R21 ; [+4]
      338 GETTABLEKS                       R21 R2 K94 ["header"]
      340 GETTABLEKS                       R21 R21 K95 ["text"]
      342 SETTABLEKS                       R21 R20 K89 ["TextColor3"]
      344 GETTABLEKS                       R21 R2 K102 ["fontStyle"]
      346 GETTABLEKS                       R21 R21 K103 ["Subtext"]
      348 GETTABLEKS                       R21 R21 K90 ["Font"]
      350 JUMPIF                           R21 ; [+2]
      351 GETTABLEKS                       R21 R2 K96 ["font"]
      353 SETTABLEKS                       R21 R20 K90 ["Font"]
      355 CALL                             R18 2 1
      356 SETTABLEKS                       R18 R17 K67 ["Rating"]
      358 GETUPVAL                         R18 3
      359 GETTABLEKS                       R18 R18 K28 ["createElement"]
      361 LOADK                            R19 K84 ["TextLabel"]
      362 DUPTABLE                         R20 K106 [{["LayoutOrder"] = 5, ["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["Text"], ["TextWrapped"] = True, ["Font"], ["TextSize"], ["TextColor3"]}]
      363 GETIMPORT                        R21 K59 [UDim2.fromScale]
      365 LOADN                            R22 1
      366 LOADN                            R23 0
      367 CALL                             R21 2 1
      368 SETTABLEKS                       R21 R20 K48 ["Size"]
      370 GETIMPORT                        R21 K93 [Enum.AutomaticSize.Y]
      372 SETTABLEKS                       R21 R20 K85 ["AutomaticSize"]
      374 GETTABLEKS                       R22 R1 K11 ["IsPublish"]
      376 JUMPIF                           R22 ; [+2]
      377 MOVE                             R21 R7
      378 JUMP                             ; [+13]
      379 JUMPIFNOT                        R9 ; [+7]
      380 JUMPIFNOT                        R10 ; [+6]
      381 LOADK                            R23 K7 ["PublishSuccess"]
      382 LOADK                            R24 K107 ["PostPublishInfoUnrated"]
      383 NAMECALL                         R21 R3 K9 ["getText"]
      385 CALL                             R21 3 1
      386 JUMP                             ; [+5]
      387 LOADK                            R23 K7 ["PublishSuccess"]
      388 LOADK                            R24 K108 ["PostPublishInfo"]
      389 NAMECALL                         R21 R3 K9 ["getText"]
      391 CALL                             R21 3 1
      392 SETTABLEKS                       R21 R20 K51 ["Text"]
      394 GETTABLEKS                       R22 R1 K11 ["IsPublish"]
      396 JUMPIFNOT                        R22 ; [+10]
      397 GETTABLEKS                       R21 R2 K102 ["fontStyle"]
      399 GETTABLEKS                       R21 R21 K103 ["Subtext"]
      401 GETTABLEKS                       R21 R21 K90 ["Font"]
      403 JUMPIF                           R21 ; [+7]
      404 GETTABLEKS                       R21 R2 K96 ["font"]
      406 JUMP                             ; [+4]
      407 GETTABLEKS                       R21 R2 K94 ["header"]
      409 GETTABLEKS                       R21 R21 K96 ["font"]
      411 SETTABLEKS                       R21 R20 K90 ["Font"]
      413 GETTABLEKS                       R22 R1 K11 ["IsPublish"]
      415 JUMPIFNOT                        R22 ; [+7]
      416 GETTABLEKS                       R21 R2 K102 ["fontStyle"]
      418 GETTABLEKS                       R21 R21 K103 ["Subtext"]
      420 GETTABLEKS                       R21 R21 K87 ["TextSize"]
      422 JUMP                             ; [+1]
      423 LOADN                            R21 18
      424 SETTABLEKS                       R21 R20 K87 ["TextSize"]
      426 GETTABLEKS                       R22 R1 K11 ["IsPublish"]
      428 JUMPIFNOT                        R22 ; [+7]
      429 GETTABLEKS                       R21 R2 K102 ["fontStyle"]
      431 GETTABLEKS                       R21 R21 K103 ["Subtext"]
      433 GETTABLEKS                       R21 R21 K89 ["TextColor3"]
      435 JUMP                             ; [+4]
      436 GETTABLEKS                       R21 R2 K94 ["header"]
      438 GETTABLEKS                       R21 R21 K95 ["text"]
      440 SETTABLEKS                       R21 R20 K89 ["TextColor3"]
      442 CALL                             R18 2 1
      443 SETTABLEKS                       R18 R17 K68 ["Description"]
      445 CALL                             R14 3 -1
      446 RETURN                           R14 -1

PROTO_12:
        0 GETTABLEKS                       R2 R0 K0 ["PublishedPlace"]
        2 GETTABLEKS                       R2 R2 K1 ["publishInfo"]
        4 DUPTABLE                         R3 K6 [{"Id", "Name", "ParentGameName", "ParentGameId"}]
        5 GETTABLEKS                       R4 R2 K7 ["id"]
        7 SETTABLEKS                       R4 R3 K2 ["Id"]
        9 GETTABLEKS                       R4 R2 K8 ["name"]
       11 SETTABLEKS                       R4 R3 K3 ["Name"]
       13 GETTABLEKS                       R4 R2 K9 ["parentGameName"]
       15 SETTABLEKS                       R4 R3 K4 ["ParentGameName"]
       17 GETTABLEKS                       R4 R2 K10 ["parentGameId"]
       19 SETTABLEKS                       R4 R3 K5 ["ParentGameId"]
       21 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [game]
       11 LOADK                            R3 K5 ["StudioPublishService"]
       12 NAMECALL                         R1 R1 K6 ["GetService"]
       14 CALL                             R1 2 1
       15 GETIMPORT                        R2 K4 [game]
       17 LOADK                            R4 K7 ["TextService"]
       18 NAMECALL                         R2 R2 K6 ["GetService"]
       20 CALL                             R2 2 1
       21 GETIMPORT                        R3 K9 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Packages"]
       25 GETTABLEKS                       R4 R4 K11 ["Framework"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K9 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Packages"]
       32 GETTABLEKS                       R5 R5 K12 ["Roact"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K9 [require]
       37 GETTABLEKS                       R6 R0 K10 ["Packages"]
       39 GETTABLEKS                       R6 R6 K13 ["RoactRodux"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K9 [require]
       44 GETTABLEKS                       R7 R0 K10 ["Packages"]
       46 GETTABLEKS                       R7 R7 K14 ["Foundation"]
       48 CALL                             R6 1 1
       49 GETTABLEKS                       R7 R6 K15 ["Enums"]
       51 GETIMPORT                        R8 K9 [require]
       53 GETTABLEKS                       R9 R0 K10 ["Packages"]
       55 GETTABLEKS                       R9 R9 K16 ["_Index"]
       57 GETTABLEKS                       R9 R9 K17 ["FoundationImages"]
       59 GETTABLEKS                       R9 R9 K17 ["FoundationImages"]
       61 CALL                             R8 1 1
       62 GETTABLEKS                       R9 R8 K18 ["Images"]
       64 GETTABLEKS                       R10 R3 K19 ["ContextServices"]
       66 GETTABLEKS                       R11 R10 K20 ["withContext"]
       68 GETTABLEKS                       R12 R3 K21 ["UI"]
       70 GETTABLEKS                       R13 R12 K22 ["Button"]
       72 GETIMPORT                        R14 K4 [game]
       74 LOADK                            R16 K23 ["ContentProvider"]
       75 NAMECALL                         R14 R14 K6 ["GetService"]
       77 CALL                             R14 2 1
       78 GETTABLEKS                       R15 R12 K24 ["TextWithInlineLink"]
       80 GETIMPORT                        R16 K9 [require]
       82 GETTABLEKS                       R17 R0 K10 ["Packages"]
       84 GETTABLEKS                       R17 R17 K25 ["Cryo"]
       86 CALL                             R16 1 1
       87 GETIMPORT                        R17 K9 [require]
       89 GETTABLEKS                       R18 R0 K26 ["Src"]
       91 GETTABLEKS                       R18 R18 K27 ["Util"]
       93 GETTABLEKS                       R18 R18 K28 ["BrowserUtils"]
       95 CALL                             R17 1 1
       96 GETTABLEKS                       R17 R17 K29 ["OpenExperienceQuestionnaire"]
       98 GETIMPORT                        R18 K9 [require]
      100 GETTABLEKS                       R19 R0 K26 ["Src"]
      102 GETTABLEKS                       R19 R19 K27 ["Util"]
      104 GETTABLEKS                       R19 R19 K28 ["BrowserUtils"]
      106 CALL                             R18 1 1
      107 GETTABLEKS                       R18 R18 K30 ["OpenCreatorHubSettings"]
      109 GETIMPORT                        R19 K9 [require]
      111 GETTABLEKS                       R20 R0 K26 ["Src"]
      113 GETTABLEKS                       R20 R20 K31 ["Components"]
      115 GETTABLEKS                       R20 R20 K32 ["ButtonBar"]
      117 CALL                             R19 1 1
      118 GETIMPORT                        R20 K9 [require]
      120 GETTABLEKS                       R21 R0 K26 ["Src"]
      122 GETTABLEKS                       R21 R21 K31 ["Components"]
      124 GETTABLEKS                       R21 R21 K33 ["StatusScreen"]
      126 CALL                             R20 1 1
      127 GETIMPORT                        R21 K9 [require]
      129 GETTABLEKS                       R22 R0 K26 ["Src"]
      131 GETTABLEKS                       R22 R22 K34 ["Network"]
      133 GETTABLEKS                       R22 R22 K35 ["Requests"]
      135 GETTABLEKS                       R22 R22 K36 ["ApiFetchGameAgeRecommendation"]
      137 CALL                             R21 1 1
      138 GETIMPORT                        R22 K9 [require]
      140 GETTABLEKS                       R23 R0 K26 ["Src"]
      142 GETTABLEKS                       R23 R23 K34 ["Network"]
      144 GETTABLEKS                       R23 R23 K35 ["Requests"]
      146 GETTABLEKS                       R23 R23 K37 ["ApiFetchGameConfiguration"]
      148 CALL                             R22 1 1
      149 GETIMPORT                        R23 K9 [require]
      151 GETTABLEKS                       R24 R0 K26 ["Src"]
      153 GETTABLEKS                       R24 R24 K38 ["Thunks"]
      155 GETTABLEKS                       R24 R24 K39 ["LoadGameConfiguration"]
      157 CALL                             R23 1 1
      158 GETIMPORT                        R24 K9 [require]
      160 GETTABLEKS                       R25 R0 K26 ["Src"]
      162 GETTABLEKS                       R25 R25 K27 ["Util"]
      164 GETTABLEKS                       R25 R25 K40 ["AudienceUtils"]
      166 CALL                             R24 1 1
      167 GETTABLEKS                       R25 R24 K41 ["audiencesIncludePublic"]
      169 GETIMPORT                        R26 K9 [require]
      171 GETTABLEKS                       R27 R0 K26 ["Src"]
      173 GETTABLEKS                       R27 R27 K42 ["Flags"]
      175 GETTABLEKS                       R27 R27 K43 ["getFFlagPublishPlaceAsAudiencesReplacement"]
      177 CALL                             R26 1 1
      178 GETIMPORT                        R27 K9 [require]
      180 GETTABLEKS                       R28 R0 K26 ["Src"]
      182 GETTABLEKS                       R28 R28 K42 ["Flags"]
      184 GETTABLEKS                       R28 R28 K44 ["getEngineFeatureStudioUnifiedPublishAction"]
      186 CALL                             R27 1 1
      187 GETIMPORT                        R28 K9 [require]
      189 GETTABLEKS                       R29 R0 K26 ["Src"]
      191 GETTABLEKS                       R29 R29 K42 ["Flags"]
      193 GETTABLEKS                       R29 R29 K45 ["getFFlagSTUDIOPLAT45990FixCompactPublishLayout"]
      195 CALL                             R28 1 1
      196 GETIMPORT                        R29 K9 [require]
      198 GETTABLEKS                       R30 R0 K26 ["Src"]
      200 GETTABLEKS                       R30 R30 K42 ["Flags"]
      202 GETTABLEKS                       R30 R30 K46 ["getFFlagSTUDIOPLAT45880PublishStatusDontShowAgain"]
      204 CALL                             R29 1 1
      205 GETIMPORT                        R30 K9 [require]
      207 GETTABLEKS                       R31 R0 K26 ["Src"]
      209 GETTABLEKS                       R31 R31 K27 ["Util"]
      211 GETTABLEKS                       R31 R31 K47 ["FirstPublishFlow"]
      213 CALL                             R30 1 1
      214 GETIMPORT                        R31 K9 [require]
      216 GETTABLEKS                       R32 R0 K26 ["Src"]
      218 GETTABLEKS                       R32 R32 K27 ["Util"]
      220 GETTABLEKS                       R32 R32 K48 ["PublishStatusInfo"]
      222 CALL                             R31 1 1
      223 MOVE                             R33 R27
      224 CALL                             R33 0 1
      225 JUMPIFNOT                        R33 ; [+10]
      226 GETIMPORT                        R32 K9 [require]
      228 GETTABLEKS                       R33 R0 K26 ["Src"]
      230 GETTABLEKS                       R33 R33 K27 ["Util"]
      232 GETTABLEKS                       R33 R33 K49 ["PublishStatusPanel"]
      234 CALL                             R32 1 1
      235 JUMP                             ; [+1]
      236 LOADNIL                          R32
      237 GETTABLEKS                       R33 R4 K50 ["PureComponent"]
      239 LOADK                            R35 K51 ["ScreenPublishSuccessful"]
      240 NAMECALL                         R33 R33 K52 ["extend"]
      242 CALL                             R33 2 1
      243 DUPCLOSURE                       R34 K53 [PROTO_0]
      244 SETTABLEKS                       R34 R33 K54 ["init"]
      246 DUPCLOSURE                       R34 K55 [PROTO_6]
      247 CAPTURE                          VAL R14
      248 CAPTURE                          VAL R21
      249 CAPTURE                          VAL R22
      250 CAPTURE                          VAL R26
      251 CAPTURE                          VAL R25
      252 SETTABLEKS                       R34 R33 K56 ["didMount"]
      254 DUPCLOSURE                       R34 K57 [PROTO_7]
      255 CAPTURE                          VAL R1
      256 SETTABLEKS                       R34 R33 K58 ["willUnmount"]
      258 DUPCLOSURE                       R34 K59 [PROTO_9]
      259 CAPTURE                          VAL R27
      260 CAPTURE                          VAL R9
      261 CAPTURE                          VAL R4
      262 CAPTURE                          VAL R19
      263 CAPTURE                          VAL R17
      264 CAPTURE                          VAL R30
      265 CAPTURE                          VAL R29
      266 CAPTURE                          VAL R31
      267 CAPTURE                          VAL R18
      268 CAPTURE                          VAL R13
      269 SETTABLEKS                       R34 R33 K60 ["renderLegacy"]
      271 DUPCLOSURE                       R34 K61 [PROTO_11]
      272 CAPTURE                          VAL R28
      273 CAPTURE                          VAL R27
      274 CAPTURE                          VAL R9
      275 CAPTURE                          VAL R4
      276 CAPTURE                          VAL R19
      277 CAPTURE                          VAL R17
      278 CAPTURE                          VAL R30
      279 CAPTURE                          VAL R29
      280 CAPTURE                          VAL R31
      281 CAPTURE                          VAL R18
      282 CAPTURE                          VAL R13
      283 CAPTURE                          VAL R20
      284 SETTABLEKS                       R34 R33 K62 ["render"]
      286 DUPTABLE                         R34 K65 [{"Stylizer", "Localization"}]
      287 GETTABLEKS                       R35 R10 K63 ["Stylizer"]
      289 SETTABLEKS                       R35 R34 K63 ["Stylizer"]
      291 GETTABLEKS                       R35 R10 K64 ["Localization"]
      293 SETTABLEKS                       R35 R34 K64 ["Localization"]
      295 MOVE                             R35 R27
      296 CALL                             R35 0 1
      297 JUMPIFNOT                        R35 ; [+2]
      298 SETTABLEKS                       R32 R34 K49 ["PublishStatusPanel"]
      300 MOVE                             R35 R11
      301 MOVE                             R36 R34
      302 CALL                             R35 1 1
      303 MOVE                             R36 R33
      304 CALL                             R35 1 1
      305 MOVE                             R33 R35
      306 DUPCLOSURE                       R35 K66 [PROTO_12]
      307 GETTABLEKS                       R36 R5 K67 ["connect"]
      309 MOVE                             R37 R35
      310 CALL                             R36 1 1
      311 MOVE                             R37 R33
      312 CALL                             R36 1 -1
      313 RETURN                           R36 -1
