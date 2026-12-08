PROTO_0:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"searchTerm"}]
        2 SETTABLEKS                       R0 R3 K0 ["searchTerm"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_1:
        0 DUPTABLE                         R1 K2 [{[1] = ""}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 LOADNIL                          R1
        4 SETTABLEKS                       R1 R0 K4 ["finishedConnection"]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K5 ["createRef"]
        9 CALL                             R1 0 1
       10 SETTABLEKS                       R1 R0 K6 ["layoutRef"]
       12 NEWCLOSURE                       R1 P0
       13 CAPTURE                          VAL R0
       14 SETTABLEKS                       R1 R0 K7 ["OnSearchRequested"]
       16 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["state"]
        3 GETTABLEKS                       R3 R3 K1 ["selectedPlace"]
        5 JUMPIFNOTEQKNIL                  R3 ; [+2]
        7 RETURN                           R0 0
        8 JUMPIFNOT                        R0 ; [+17]
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K2 ["props"]
       12 GETTABLEKS                       R3 R3 K3 ["OpenPublishSuccessfulPage"]
       14 GETUPVAL                         R4 0
       15 GETTABLEKS                       R4 R4 K0 ["state"]
       17 GETTABLEKS                       R4 R4 K1 ["selectedPlace"]
       19 GETUPVAL                         R5 0
       20 GETTABLEKS                       R5 R5 K2 ["props"]
       22 GETTABLEKS                       R5 R5 K4 ["ParentGame"]
       24 CALL                             R3 2 0
       25 RETURN                           R0 0
       26 GETUPVAL                         R3 0
       27 GETTABLEKS                       R3 R3 K2 ["props"]
       29 GETTABLEKS                       R3 R3 K5 ["OpenPublishFailPage"]
       31 GETUPVAL                         R4 0
       32 GETTABLEKS                       R4 R4 K0 ["state"]
       34 GETTABLEKS                       R4 R4 K1 ["selectedPlace"]
       36 GETUPVAL                         R5 0
       37 GETTABLEKS                       R5 R5 K2 ["props"]
       39 GETTABLEKS                       R5 R5 K4 ["ParentGame"]
       41 MOVE                             R6 R2
       42 CALL                             R3 3 0
       43 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["GamePublishFinished"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          VAL R0
        5 NAMECALL                         R1 R1 K1 ["connect"]
        7 CALL                             R1 2 1
        8 SETTABLEKS                       R1 R0 K2 ["finishedConnection"]
       10 RETURN                           R0 0

PROTO_4:
        0 GETIMPORT                        R1 K1 [pairs]
        2 GETTABLEKS                       R2 R0 K2 ["props"]
        4 GETTABLEKS                       R2 R2 K3 ["Places"]
        6 CALL                             R1 1 3
        7 FORGPREP_NEXT                    R1
        8 GETTABLEKS                       R6 R0 K2 ["props"]
       10 GETTABLEKS                       R6 R6 K3 ["Places"]
       12 LOADNIL                          R7
       13 SETTABLE                         R7 R6 R4
       14 FORGLOOP                         R1 2 ; [-7]
       16 GETTABLEKS                       R1 R0 K4 ["finishedConnection"]
       18 JUMPIFNOT                        R1 ; [+5]
       19 GETTABLEKS                       R1 R0 K4 ["finishedConnection"]
       21 NAMECALL                         R1 R1 K5 ["disconnect"]
       23 CALL                             R1 1 0
       24 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K1 [{"selectedPlace"}]
        2 GETUPVAL                         R3 1
        3 SETTABLEKS                       R3 R2 K0 ["selectedPlace"]
        5 NAMECALL                         R0 R0 K2 ["setState"]
        7 CALL                             R0 2 0
        8 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K1 [{"selectedPlace"}]
        2 DUPTABLE                         R3 K5 [{["placeId"] = 0, ["name"]}]
        3 GETUPVAL                         R4 1
        4 SETTABLEKS                       R4 R3 K4 ["name"]
        6 SETTABLEKS                       R3 R2 K0 ["selectedPlace"]
        8 NAMECALL                         R0 R0 K6 ["setState"]
       10 CALL                             R0 2 0
       11 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["BuildRobloxUrl"]
        3 LOADK                            R1 K1 ["create"]
        4 GETUPVAL                         R2 1
        5 CALL                             R2 0 -1
        6 CALL                             R0 -1 1
        7 GETUPVAL                         R1 2
        8 MOVE                             R3 R0
        9 NAMECALL                         R1 R1 K2 ["OpenBrowserWindow"]
       11 CALL                             R1 2 0
       12 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 1
        3 GETUPVAL                         R1 2
        4 GETUPVAL                         R2 0
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+21]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["state"]
        5 GETTABLEKS                       R0 R0 K1 ["selectedPlace"]
        7 GETTABLEKS                       R0 R0 K2 ["placeId"]
        9 JUMPIFEQKN                       R0 K3 [0] ; [+13]
       11 GETUPVAL                         R0 2
       12 GETUPVAL                         R1 3
       13 GETUPVAL                         R2 1
       14 GETTABLEKS                       R2 R2 K0 ["state"]
       16 GETTABLEKS                       R2 R2 K1 ["selectedPlace"]
       18 GETUPVAL                         R3 4
       19 GETTABLEKS                       R3 R3 K4 ["IsPublish"]
       21 CALL                             R0 3 0
       22 RETURN                           R0 0
       23 GETIMPORT                        R0 K6 [game]
       25 LOADK                            R2 K7 ["StudioPublishService"]
       26 NAMECALL                         R0 R0 K8 ["GetService"]
       28 CALL                             R0 2 1
       29 LOADB                            R2 0
       30 LOADK                            R3 K9 [""]
       31 NAMECALL                         R0 R0 K10 ["SetTeamCreateOnPublishInfo"]
       33 CALL                             R0 3 0
       34 GETUPVAL                         R0 1
       35 GETTABLEKS                       R0 R0 K0 ["state"]
       37 GETTABLEKS                       R0 R0 K1 ["selectedPlace"]
       39 GETTABLEKS                       R0 R0 K2 ["placeId"]
       41 JUMPIFNOTEQKN                    R0 K3 [0] ; [+10]
       43 GETUPVAL                         R0 5
       44 LOADK                            R2 K11 ["New Place"]
       45 GETUPVAL                         R3 3
       46 GETTABLEKS                       R3 R3 K12 ["name"]
       48 NAMECALL                         R0 R0 K13 ["SetUploadNames"]
       50 CALL                             R0 3 0
       51 JUMP                             ; [+14]
       52 GETUPVAL                         R0 5
       53 GETUPVAL                         R2 1
       54 GETTABLEKS                       R2 R2 K0 ["state"]
       56 GETTABLEKS                       R2 R2 K1 ["selectedPlace"]
       58 GETTABLEKS                       R2 R2 K12 ["name"]
       60 GETUPVAL                         R3 3
       61 GETTABLEKS                       R3 R3 K12 ["name"]
       63 NAMECALL                         R0 R0 K13 ["SetUploadNames"]
       65 CALL                             R0 3 0
       66 GETUPVAL                         R0 5
       67 GETUPVAL                         R2 3
       68 GETTABLEKS                       R2 R2 K14 ["universeId"]
       70 GETUPVAL                         R3 1
       71 GETTABLEKS                       R3 R3 K0 ["state"]
       73 GETTABLEKS                       R3 R3 K1 ["selectedPlace"]
       75 GETTABLEKS                       R3 R3 K2 ["placeId"]
       77 LOADN                            R4 0
       78 GETUPVAL                         R5 4
       79 GETTABLEKS                       R5 R5 K4 ["IsPublish"]
       81 LOADNIL                          R6
       82 NAMECALL                         R0 R0 K15 ["PublishAs"]
       84 CALL                             R0 6 0
       85 GETUPVAL                         R0 6
       86 LOADB                            R1 1
       87 CALL                             R0 1 0
       88 RETURN                           R0 0

PROTO_12:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["OnClose"]
        8 GETTABLEKS                       R5 R1 K4 ["NextPageCursor"]
       10 GETTABLEKS                       R6 R1 K5 ["Places"]
       12 GETTABLEKS                       R7 R1 K6 ["ParentGame"]
       14 GETTABLEKS                       R8 R1 K7 ["IsPublishing"]
       16 GETTABLEKS                       R9 R1 K8 ["SourceGameMinAge"]
       18 JUMPIFNOT                        R9 ; [+24]
       19 LOADB                            R9 0
       20 GETTABLEKS                       R10 R1 K8 ["SourceGameMinAge"]
       22 GETUPVAL                         R11 0
       23 GETTABLEKS                       R11 R11 K9 ["MINIMUM_AGE"]
       25 JUMPIFNOTLE                      R11 R10 ; [+17]
       27 GETTABLEKS                       R9 R1 K6 ["ParentGame"]
       29 GETTABLEKS                       R9 R9 K10 ["minimumAge"]
       31 JUMPIFNOT                        R9 ; [+11]
       32 GETTABLEKS                       R10 R1 K6 ["ParentGame"]
       34 GETTABLEKS                       R10 R10 K10 ["minimumAge"]
       36 GETUPVAL                         R11 0
       37 GETTABLEKS                       R11 R11 K9 ["MINIMUM_AGE"]
       39 JUMPIFLT                         R10 R11 ; [+2]
       41 LOADB                            R9 0 +1
       42 LOADB                            R9 1
       43 GETTABLEKS                       R10 R1 K11 ["DispatchLoadExistingPlaces"]
       45 GETTABLEKS                       R11 R1 K12 ["dispatchSetIsPublishing"]
       47 GETTABLEKS                       R12 R1 K13 ["OpenChooseGamePage"]
       49 GETTABLEKS                       R13 R1 K14 ["OpenPublishInProgressPage"]
       51 LOADB                            R14 0
       52 GETTABLEKS                       R15 R0 K15 ["state"]
       54 GETTABLEKS                       R15 R15 K16 ["selectedPlace"]
       56 JUMPIFEQKNIL                     R15 ; [+11]
       58 GETTABLEKS                       R15 R0 K15 ["state"]
       60 GETTABLEKS                       R15 R15 K16 ["selectedPlace"]
       62 GETTABLEKS                       R15 R15 K17 ["placeId"]
       64 JUMPIFEQKN                       R15 K18 [0] ; [+2]
       66 LOADB                            R14 0 +1
       67 LOADB                            R14 1
       68 JUMPIFNOT                        R7 ; [+3]
       69 GETTABLEKS                       R15 R7 K19 ["name"]
       71 JUMPIF                           R15 ; [+1]
       72 LOADK                            R15 K20 [""]
       73 LOADK                            R18 K21 ["ScreenHeader"]
       74 LOADK                            R19 K22 ["ChoosePlace"]
       75 NEWTABLE                         R20 0 1
       77 MOVE                             R21 R15
       78 SETLIST                          R20 R21 1 [1]
       80 NAMECALL                         R16 R3 K23 ["getText"]
       82 CALL                             R16 4 1
       83 GETUPVAL                         R18 1
       84 JUMPIFNOT                        R18 ; [+6]
       85 LOADK                            R19 K24 ["General"]
       86 LOADK                            R20 K25 ["UntitledExperience"]
       87 NAMECALL                         R17 R3 K23 ["getText"]
       89 CALL                             R17 3 1
       90 JUMP                             ; [+5]
       91 LOADK                            R19 K24 ["General"]
       92 LOADK                            R20 K26 ["UntitledGame"]
       93 NAMECALL                         R17 R3 K23 ["getText"]
       95 CALL                             R17 3 1
       96 NEWTABLE                         R18 0 1
       98 GETUPVAL                         R19 2
       99 GETTABLEKS                       R19 R19 K27 ["createElement"]
      101 LOADK                            R20 K28 ["UIListLayout"]
      102 NEWTABLE                         R21 8 0
      104 GETIMPORT                        R22 K32 [Enum.FillDirection.Vertical]
      106 SETTABLEKS                       R22 R21 K30 ["FillDirection"]
      108 GETIMPORT                        R22 K35 [Enum.HorizontalAlignment.Center]
      110 SETTABLEKS                       R22 R21 K33 ["HorizontalAlignment"]
      112 GETIMPORT                        R22 K38 [Enum.VerticalAlignment.Top]
      114 SETTABLEKS                       R22 R21 K36 ["VerticalAlignment"]
      116 GETIMPORT                        R22 K41 [Enum.SortOrder.LayoutOrder]
      118 SETTABLEKS                       R22 R21 K39 ["SortOrder"]
      120 GETIMPORT                        R22 K44 [UDim.new]
      122 LOADN                            R23 0
      123 LOADN                            R24 0
      124 CALL                             R22 2 1
      125 SETTABLEKS                       R22 R21 K45 ["Padding"]
      127 GETUPVAL                         R22 2
      128 GETTABLEKS                       R22 R22 K46 ["Ref"]
      130 GETTABLEKS                       R23 R0 K47 ["layoutRef"]
      132 SETTABLE                         R23 R21 R22
      133 CALL                             R19 2 -1
      134 SETLIST                          R18 R19 -1 [1]
      136 GETTABLEKS                       R19 R1 K48 ["PlacesQueryState"]
      138 GETUPVAL                         R20 0
      139 GETTABLEKS                       R20 R20 K49 ["QUERY_STATE"]
      141 GETTABLEKS                       R20 R20 K50 ["QUERY_STATE_SUCCESS"]
      143 JUMPIFNOTEQ                      R19 R20 ; [+93]
      145 GETIMPORT                        R19 K52 [pairs]
      147 MOVE                             R20 R6
      148 CALL                             R19 1 3
      149 FORGPREP_NEXT                    R19
      150 GETIMPORT                        R24 K55 [string.find]
      152 GETTABLEKS                       R25 R23 K19 ["name"]
      154 NAMECALL                         R25 R25 K56 ["lower"]
      156 CALL                             R25 1 1
      157 GETTABLEKS                       R26 R0 K15 ["state"]
      159 GETTABLEKS                       R26 R26 K57 ["searchTerm"]
      161 NAMECALL                         R26 R26 K56 ["lower"]
      163 CALL                             R26 1 -1
      164 CALL                             R24 -1 1
      165 JUMPIFNOT                        R24 ; [+47]
      166 GETUPVAL                         R24 2
      167 GETTABLEKS                       R24 R24 K27 ["createElement"]
      169 GETUPVAL                         R25 3
      170 DUPTABLE                         R26 K64 [{["Name"], ["Id"], ["LayoutOrder"], ["Selected"], ["LastItem"] = False, ["OnActivated"]}]
      171 GETTABLEKS                       R27 R23 K19 ["name"]
      173 SETTABLEKS                       R27 R26 K58 ["Name"]
      175 GETTABLEKS                       R27 R23 K17 ["placeId"]
      177 SETTABLEKS                       R27 R26 K59 ["Id"]
      179 LENGTH                           R28 R18
      180 ADDK                             R27 R28 K65 [1]
      181 SETTABLEKS                       R27 R26 K40 ["LayoutOrder"]
      183 LOADB                            R27 0
      184 GETTABLEKS                       R28 R0 K15 ["state"]
      186 GETTABLEKS                       R28 R28 K16 ["selectedPlace"]
      188 JUMPIFEQKNIL                     R28 ; [+13]
      190 GETTABLEKS                       R28 R0 K15 ["state"]
      192 GETTABLEKS                       R28 R28 K16 ["selectedPlace"]
      194 GETTABLEKS                       R28 R28 K17 ["placeId"]
      196 GETTABLEKS                       R29 R23 K17 ["placeId"]
      198 JUMPIFEQ                         R28 R29 ; [+2]
      200 LOADB                            R27 0 +1
      201 LOADB                            R27 1
      202 SETTABLEKS                       R27 R26 K60 ["Selected"]
      204 NEWCLOSURE                       R27 P0
      205 CAPTURE                          VAL R0
      206 CAPTURE                          VAL R23
      207 SETTABLEKS                       R27 R26 K63 ["OnActivated"]
      209 CALL                             R24 2 1
      210 LENGTH                           R26 R18
      211 ADDK                             R25 R26 K65 [1]
      212 SETTABLE                         R24 R18 R25
      213 FORGLOOP                         R19 2 ; [-64]
      215 LOADN                            R19 0
      216 GETUPVAL                         R20 2
      217 GETTABLEKS                       R20 R20 K27 ["createElement"]
      219 GETUPVAL                         R21 3
      220 DUPTABLE                         R22 K66 [{["Name"], ["LayoutOrder"] = 1, ["Selected"], ["OnActivated"]}]
      221 LOADK                            R25 K67 ["Button"]
      222 LOADK                            R26 K68 ["AddNewPlaceToGame"]
      223 NAMECALL                         R23 R3 K23 ["getText"]
      225 CALL                             R23 3 1
      226 SETTABLEKS                       R23 R22 K58 ["Name"]
      228 SETTABLEKS                       R14 R22 K60 ["Selected"]
      230 NEWCLOSURE                       R23 P1
      231 CAPTURE                          VAL R0
      232 CAPTURE                          VAL R17
      233 SETTABLEKS                       R23 R22 K63 ["OnActivated"]
      235 CALL                             R20 2 1
      236 SETTABLE                         R20 R18 R19
      237 JUMPIFNOT                        R14 ; [+2]
      238 LOADK                            R19 K69 ["Create"]
      239 JUMP                             ; [+1]
      240 LOADK                            R19 K70 ["Overwrite"]
      241 LOADN                            R20 200
      242 JUMPIFNOT                        R18 ; [+7]
      243 LENGTH                           R23 R18
      244 MULK                             R22 R23 K71 [80]
      245 FASTCALL1                        MATH_CEIL R22 ; [+2]
      246 GETIMPORT                        R21 K74 [math.ceil]
      248 CALL                             R21 1 1
      249 JUMPIF                           R21 ; [+1]
      250 LOADN                            R21 200
      251 MOVE                             R20 R21
      252 LOADN                            R21 560
      253 JUMPIFNOTLT                      R20 R21 ; [+6]
      255 JUMPIFNOT                        R5 ; [+4]
      256 MOVE                             R21 R10
      257 MOVE                             R22 R7
      258 MOVE                             R23 R5
      259 CALL                             R21 2 0
      260 GETUPVAL                         R21 2
      261 GETTABLEKS                       R21 R21 K27 ["createElement"]
      263 LOADK                            R22 K75 ["Frame"]
      264 DUPTABLE                         R23 K79 [{["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
      265 GETIMPORT                        R24 K82 [UDim2.fromScale]
      267 LOADN                            R25 1
      268 LOADN                            R26 1
      269 CALL                             R24 2 1
      270 SETTABLEKS                       R24 R23 K76 ["Size"]
      272 GETTABLEKS                       R24 R2 K83 ["backgroundColor"]
      274 SETTABLEKS                       R24 R23 K77 ["BackgroundColor3"]
      276 DUPTABLE                         R24 K94 [{"Back", "Sep1", "Header", "Warning17PlusFrame", "WarningDataSharingFrame", "SearchBar", "MainContentsSuccess", "MainContentsQuerying", "MainContentsFailed", "Footer"}]
      277 GETUPVAL                         R25 2
      278 GETTABLEKS                       R25 R25 K27 ["createElement"]
      280 LOADK                            R26 K95 ["ImageButton"]
      281 NEWTABLE                         R27 8 0
      283 GETTABLEKS                       R28 R2 K96 ["icons"]
      285 GETTABLEKS                       R28 R28 K97 ["backArrow"]
      287 SETTABLEKS                       R28 R27 K98 ["Image"]
      289 GETIMPORT                        R28 K100 [UDim2.fromOffset]
      291 LOADN                            R29 20
      292 LOADN                            R30 20
      293 CALL                             R28 2 1
      294 SETTABLEKS                       R28 R27 K76 ["Size"]
      296 GETIMPORT                        R28 K100 [UDim2.fromOffset]
      298 LOADN                            R29 30
      299 LOADN                            R30 10
      300 CALL                             R28 2 1
      301 SETTABLEKS                       R28 R27 K101 ["Position"]
      303 LOADN                            R28 0
      304 SETTABLEKS                       R28 R27 K102 ["Style"]
      306 LOADN                            R28 0
      307 SETTABLEKS                       R28 R27 K78 ["BorderSizePixel"]
      309 LOADN                            R28 1
      310 SETTABLEKS                       R28 R27 K103 ["BackgroundTransparency"]
      312 GETUPVAL                         R28 2
      313 GETTABLEKS                       R28 R28 K104 ["Event"]
      315 GETTABLEKS                       R28 R28 K105 ["Activated"]
      317 NEWCLOSURE                       R29 P2
      318 CAPTURE                          VAL R12
      319 SETTABLE                         R29 R27 R28
      320 CALL                             R25 2 1
      321 SETTABLEKS                       R25 R24 K84 ["Back"]
      323 GETUPVAL                         R25 2
      324 GETTABLEKS                       R25 R25 K27 ["createElement"]
      326 GETUPVAL                         R26 4
      327 DUPTABLE                         R27 K106 [{"Position"}]
      328 GETIMPORT                        R28 K107 [UDim2.new]
      330 LOADK                            R29 K108 [0.5]
      331 LOADN                            R30 0
      332 LOADN                            R31 0
      333 LOADN                            R32 50
      334 CALL                             R28 4 1
      335 SETTABLEKS                       R28 R27 K101 ["Position"]
      337 CALL                             R25 2 1
      338 SETTABLEKS                       R25 R24 K85 ["Sep1"]
      340 GETUPVAL                         R25 2
      341 GETTABLEKS                       R25 R25 K27 ["createElement"]
      343 LOADK                            R26 K109 ["TextLabel"]
      344 DUPTABLE                         R27 K116 [{["Text"], ["Position"], ["TextXAlignment"], ["TextSize"] = 20, ["BackgroundTransparency"] = 1, ["Font"], ["TextColor3"]}]
      345 SETTABLEKS                       R16 R27 K110 ["Text"]
      347 GETIMPORT                        R28 K100 [UDim2.fromOffset]
      349 LOADN                            R29 30
      350 LOADN                            R30 80
      351 CALL                             R28 2 1
      352 SETTABLEKS                       R28 R27 K101 ["Position"]
      354 GETIMPORT                        R28 K118 [Enum.TextXAlignment.Left]
      356 SETTABLEKS                       R28 R27 K111 ["TextXAlignment"]
      358 GETTABLEKS                       R28 R2 K119 ["header"]
      360 GETTABLEKS                       R28 R28 K120 ["font"]
      362 SETTABLEKS                       R28 R27 K114 ["Font"]
      364 GETTABLEKS                       R28 R2 K121 ["textColor"]
      366 SETTABLEKS                       R28 R27 K115 ["TextColor3"]
      368 CALL                             R25 2 1
      369 SETTABLEKS                       R25 R24 K86 ["Header"]
      371 JUMPIFNOT                        R9 ; [+106]
      372 GETUPVAL                         R25 2
      373 GETTABLEKS                       R25 R25 K27 ["createElement"]
      375 LOADK                            R26 K75 ["Frame"]
      376 DUPTABLE                         R27 K122 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1}]
      377 GETIMPORT                        R28 K100 [UDim2.fromOffset]
      379 LOADN                            R29 30
      380 LOADN                            R30 105
      381 CALL                             R28 2 1
      382 SETTABLEKS                       R28 R27 K101 ["Position"]
      384 GETIMPORT                        R28 K107 [UDim2.new]
      386 LOADN                            R29 1
      387 LOADN                            R30 -60
      388 LOADN                            R31 0
      389 LOADN                            R32 40
      390 CALL                             R28 4 1
      391 SETTABLEKS                       R28 R27 K76 ["Size"]
      393 DUPTABLE                         R28 K125 [{"WarningIcon", "WarningText"}]
      394 GETUPVAL                         R29 2
      395 GETTABLEKS                       R29 R29 K27 ["createElement"]
      397 LOADK                            R30 K126 ["ImageLabel"]
      398 DUPTABLE                         R31 K128 [{["Size"], ["Position"], ["AnchorPoint"], ["Image"], ["BackgroundTransparency"] = 1}]
      399 GETIMPORT                        R32 K100 [UDim2.fromOffset]
      401 LOADN                            R33 20
      402 LOADN                            R34 20
      403 CALL                             R32 2 1
      404 SETTABLEKS                       R32 R31 K76 ["Size"]
      406 GETIMPORT                        R32 K100 [UDim2.fromOffset]
      408 LOADN                            R33 0
      409 LOADN                            R34 10
      410 CALL                             R32 2 1
      411 SETTABLEKS                       R32 R31 K101 ["Position"]
      413 GETIMPORT                        R32 K130 [Vector2.new]
      415 LOADN                            R33 0
      416 LOADK                            R34 K108 [0.5]
      417 CALL                             R32 2 1
      418 SETTABLEKS                       R32 R31 K127 ["AnchorPoint"]
      420 GETTABLEKS                       R32 R2 K96 ["icons"]
      422 GETTABLEKS                       R32 R32 K131 ["warning"]
      424 SETTABLEKS                       R32 R31 K98 ["Image"]
      426 CALL                             R29 2 1
      427 SETTABLEKS                       R29 R28 K123 ["WarningIcon"]
      429 GETUPVAL                         R29 2
      430 GETTABLEKS                       R29 R29 K27 ["createElement"]
      432 LOADK                            R30 K109 ["TextLabel"]
      433 DUPTABLE                         R31 K135 [{["Position"], ["Size"], ["Text"], ["TextXAlignment"], ["TextYAlignment"], ["TextSize"] = 20, ["BackgroundTransparency"] = 1, ["Font"], ["TextColor3"], ["TextWrapped"] = True}]
      434 GETIMPORT                        R32 K100 [UDim2.fromOffset]
      436 LOADN                            R33 25
      437 LOADN                            R34 0
      438 CALL                             R32 2 1
      439 SETTABLEKS                       R32 R31 K101 ["Position"]
      441 GETIMPORT                        R32 K82 [UDim2.fromScale]
      443 LOADN                            R33 1
      444 LOADN                            R34 1
      445 CALL                             R32 2 1
      446 SETTABLEKS                       R32 R31 K76 ["Size"]
      448 LOADK                            R34 K21 ["ScreenHeader"]
      449 LOADK                            R35 K136 ["RestrictedContentWarning"]
      450 NAMECALL                         R32 R3 K23 ["getText"]
      452 CALL                             R32 3 1
      453 SETTABLEKS                       R32 R31 K110 ["Text"]
      455 GETIMPORT                        R32 K118 [Enum.TextXAlignment.Left]
      457 SETTABLEKS                       R32 R31 K111 ["TextXAlignment"]
      459 GETIMPORT                        R32 K137 [Enum.TextYAlignment.Top]
      461 SETTABLEKS                       R32 R31 K132 ["TextYAlignment"]
      463 GETTABLEKS                       R32 R2 K119 ["header"]
      465 GETTABLEKS                       R32 R32 K120 ["font"]
      467 SETTABLEKS                       R32 R31 K114 ["Font"]
      469 GETTABLEKS                       R32 R2 K138 ["warningTextColor"]
      471 SETTABLEKS                       R32 R31 K115 ["TextColor3"]
      473 CALL                             R29 2 1
      474 SETTABLEKS                       R29 R28 K124 ["WarningText"]
      476 CALL                             R25 3 1
      477 JUMP                             ; [+1]
      478 LOADNIL                          R25
      479 SETTABLEKS                       R25 R24 K87 ["Warning17PlusFrame"]
      481 GETUPVAL                         R26 5
      482 CALL                             R26 0 1
      483 JUMPIFNOT                        R26 ; [+174]
      484 GETIMPORT                        R26 K140 [game]
      486 GETTABLEKS                       R26 R26 K141 ["GameId"]
      488 JUMPIFEQKN                       R26 K18 [0] ; [+169]
      490 GETUPVAL                         R25 2
      491 GETTABLEKS                       R25 R25 K27 ["createElement"]
      493 GETUPVAL                         R26 6
      494 DUPTABLE                         R27 K146 [{["Position"], ["BackgroundTransparency"] = 1, ["Size"], ["AutomaticSize"], ["Layout"], ["VerticalAlignment"], ["HorizontalAlignment"], ["Spacing"] = 10}]
      495 GETIMPORT                        R28 K100 [UDim2.fromOffset]
      497 LOADN                            R29 30
      498 LOADN                            R30 125
      499 CALL                             R28 2 1
      500 SETTABLEKS                       R28 R27 K101 ["Position"]
      502 GETIMPORT                        R28 K100 [UDim2.fromOffset]
      504 LOADN                            R29 800
      505 LOADN                            R30 50
      506 CALL                             R28 2 1
      507 SETTABLEKS                       R28 R27 K76 ["Size"]
      509 GETIMPORT                        R28 K148 [Enum.AutomaticSize.Y]
      511 SETTABLEKS                       R28 R27 K142 ["AutomaticSize"]
      513 GETIMPORT                        R28 K150 [Enum.FillDirection.Horizontal]
      515 SETTABLEKS                       R28 R27 K143 ["Layout"]
      517 GETIMPORT                        R28 K38 [Enum.VerticalAlignment.Top]
      519 SETTABLEKS                       R28 R27 K36 ["VerticalAlignment"]
      521 GETIMPORT                        R28 K151 [Enum.HorizontalAlignment.Left]
      523 SETTABLEKS                       R28 R27 K33 ["HorizontalAlignment"]
      525 DUPTABLE                         R28 K153 [{"WarningIcon", "Warning"}]
      526 GETUPVAL                         R29 2
      527 GETTABLEKS                       R29 R29 K27 ["createElement"]
      529 LOADK                            R30 K126 ["ImageLabel"]
      530 DUPTABLE                         R31 K154 [{["Size"], ["AnchorPoint"], ["Image"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1}]
      531 GETIMPORT                        R32 K100 [UDim2.fromOffset]
      533 LOADN                            R33 20
      534 LOADN                            R34 20
      535 CALL                             R32 2 1
      536 SETTABLEKS                       R32 R31 K76 ["Size"]
      538 GETIMPORT                        R32 K130 [Vector2.new]
      540 LOADN                            R33 0
      541 LOADK                            R34 K108 [0.5]
      542 CALL                             R32 2 1
      543 SETTABLEKS                       R32 R31 K127 ["AnchorPoint"]
      545 GETTABLEKS                       R32 R2 K96 ["icons"]
      547 GETTABLEKS                       R32 R32 K131 ["warning"]
      549 SETTABLEKS                       R32 R31 K98 ["Image"]
      551 CALL                             R29 2 1
      552 SETTABLEKS                       R29 R28 K123 ["WarningIcon"]
      554 GETUPVAL                         R29 2
      555 GETTABLEKS                       R29 R29 K27 ["createElement"]
      557 GETUPVAL                         R30 6
      558 DUPTABLE                         R31 K156 [{["BackgroundTransparency"] = 1, ["Layout"], ["HorizontalAlignment"], ["Spacing"] = 10, ["LayoutOrder"] = 2}]
      559 GETIMPORT                        R32 K32 [Enum.FillDirection.Vertical]
      561 SETTABLEKS                       R32 R31 K143 ["Layout"]
      563 GETIMPORT                        R32 K151 [Enum.HorizontalAlignment.Left]
      565 SETTABLEKS                       R32 R31 K33 ["HorizontalAlignment"]
      567 DUPTABLE                         R32 K158 [{"WarningText", "WarningLink"}]
      568 GETUPVAL                         R33 2
      569 GETTABLEKS                       R33 R33 K27 ["createElement"]
      571 LOADK                            R34 K109 ["TextLabel"]
      572 DUPTABLE                         R35 K159 [{["Text"], ["TextXAlignment"], ["TextSize"] = 20, ["BackgroundTransparency"] = 1, ["Font"], ["TextColor3"], ["LayoutOrder"] = 1}]
      573 LOADK                            R38 K160 ["DataSharing"]
      574 LOADK                            R39 K161 ["ChoosePlaceWarning"]
      575 NAMECALL                         R36 R3 K23 ["getText"]
      577 CALL                             R36 3 1
      578 SETTABLEKS                       R36 R35 K110 ["Text"]
      580 GETIMPORT                        R36 K118 [Enum.TextXAlignment.Left]
      582 SETTABLEKS                       R36 R35 K111 ["TextXAlignment"]
      584 GETTABLEKS                       R36 R2 K119 ["header"]
      586 GETTABLEKS                       R36 R36 K120 ["font"]
      588 SETTABLEKS                       R36 R35 K114 ["Font"]
      590 GETTABLEKS                       R36 R2 K138 ["warningTextColor"]
      592 SETTABLEKS                       R36 R35 K115 ["TextColor3"]
      594 CALL                             R33 2 1
      595 SETTABLEKS                       R33 R32 K124 ["WarningText"]
      597 GETUPVAL                         R33 2
      598 GETTABLEKS                       R33 R33 K27 ["createElement"]
      600 GETUPVAL                         R34 7
      601 DUPTABLE                         R35 K164 [{["Text"], ["TextProps"], ["LinkMap"], ["HorizontalAlignment"], ["LayoutOrder"] = 2}]
      602 LOADK                            R38 K160 ["DataSharing"]
      603 LOADK                            R39 K165 ["ChoosePlaceWarning2"]
      604 NAMECALL                         R36 R3 K23 ["getText"]
      606 CALL                             R36 3 1
      607 SETTABLEKS                       R36 R35 K110 ["Text"]
      609 DUPTABLE                         R36 K167 [{["Font"], ["TextSize"] = 20, ["TextXAlignment"], ["TextColor"]}]
      610 GETTABLEKS                       R37 R2 K119 ["header"]
      612 GETTABLEKS                       R37 R37 K120 ["font"]
      614 SETTABLEKS                       R37 R36 K114 ["Font"]
      616 GETIMPORT                        R37 K118 [Enum.TextXAlignment.Left]
      618 SETTABLEKS                       R37 R36 K111 ["TextXAlignment"]
      620 GETTABLEKS                       R37 R2 K138 ["warningTextColor"]
      622 SETTABLEKS                       R37 R36 K166 ["TextColor"]
      624 SETTABLEKS                       R36 R35 K162 ["TextProps"]
      626 NEWTABLE                         R36 1 0
      628 DUPTABLE                         R37 K170 [{"LinkText", "LinkCallback"}]
      629 LOADK                            R40 K160 ["DataSharing"]
      630 LOADK                            R41 K171 ["SettingsPage"]
      631 NAMECALL                         R38 R3 K23 ["getText"]
      633 CALL                             R38 3 1
      634 SETTABLEKS                       R38 R37 K168 ["LinkText"]
      636 DUPCLOSURE                       R38 K172 [PROTO_8]
      637 CAPTURE                          UPVAL U8
      638 CAPTURE                          UPVAL U9
      639 CAPTURE                          UPVAL U10
      640 SETTABLEKS                       R38 R37 K169 ["LinkCallback"]
      642 SETTABLEKS                       R37 R36 K173 ["[hereLink]"]
      644 SETTABLEKS                       R36 R35 K163 ["LinkMap"]
      646 GETIMPORT                        R36 K151 [Enum.HorizontalAlignment.Left]
      648 SETTABLEKS                       R36 R35 K33 ["HorizontalAlignment"]
      650 CALL                             R33 2 1
      651 SETTABLEKS                       R33 R32 K157 ["WarningLink"]
      653 CALL                             R29 3 1
      654 SETTABLEKS                       R29 R28 K152 ["Warning"]
      656 CALL                             R25 3 1
      657 JUMP                             ; [+1]
      658 LOADNIL                          R25
      659 SETTABLEKS                       R25 R24 K88 ["WarningDataSharingFrame"]
      661 GETUPVAL                         R25 2
      662 GETTABLEKS                       R25 R25 K27 ["createElement"]
      664 LOADK                            R26 K75 ["Frame"]
      665 DUPTABLE                         R27 K122 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1}]
      666 GETIMPORT                        R28 K107 [UDim2.new]
      668 LOADK                            R29 K174 [0.7]
      669 LOADN                            R30 4
      670 LOADN                            R31 0
      671 LOADN                            R32 62
      672 CALL                             R28 4 1
      673 SETTABLEKS                       R28 R27 K101 ["Position"]
      675 GETIMPORT                        R28 K100 [UDim2.fromOffset]
      677 GETTABLEKS                       R30 R2 K175 ["DROPDOWN_WIDTH"]
      679 ADDK                             R29 R30 K113 [20]
      680 GETTABLEKS                       R30 R2 K176 ["DROPDOWN_HEIGHT"]
      682 CALL                             R28 2 1
      683 SETTABLEKS                       R28 R27 K76 ["Size"]
      685 NEWTABLE                         R28 0 1
      687 GETUPVAL                         R29 2
      688 GETTABLEKS                       R29 R29 K27 ["createElement"]
      690 GETUPVAL                         R30 11
      691 DUPTABLE                         R31 K181 [{["Size"], ["ShowSearchIcon"] = True, ["ShowSearchButton"] = False, ["IncrementalTextSearch"] = True, ["OnSearchRequested"]}]
      692 GETIMPORT                        R32 K82 [UDim2.fromScale]
      694 LOADK                            R33 K174 [0.7]
      695 LOADN                            R34 1
      696 CALL                             R32 2 1
      697 SETTABLEKS                       R32 R31 K76 ["Size"]
      699 GETTABLEKS                       R32 R0 K180 ["OnSearchRequested"]
      701 SETTABLEKS                       R32 R31 K180 ["OnSearchRequested"]
      703 CALL                             R29 2 -1
      704 SETLIST                          R28 R29 -1 [1]
      706 CALL                             R25 3 1
      707 SETTABLEKS                       R25 R24 K89 ["SearchBar"]
      709 LOADB                            R25 0
      710 GETTABLEKS                       R26 R1 K48 ["PlacesQueryState"]
      712 GETUPVAL                         R27 0
      713 GETTABLEKS                       R27 R27 K49 ["QUERY_STATE"]
      715 GETTABLEKS                       R27 R27 K50 ["QUERY_STATE_SUCCESS"]
      717 JUMPIFNOTEQ                      R26 R27 ; [+41]
      719 GETUPVAL                         R25 2
      720 GETTABLEKS                       R25 R25 K27 ["createElement"]
      722 GETUPVAL                         R26 12
      723 DUPTABLE                         R27 K186 [{["AutomaticCanvasSize"], ["Size"], ["Position"], ["NextPageRequestDistance"] = 100, ["NextPageFunc"]}]
      724 GETIMPORT                        R28 K148 [Enum.AutomaticSize.Y]
      726 SETTABLEKS                       R28 R27 K182 ["AutomaticCanvasSize"]
      728 GETIMPORT                        R28 K107 [UDim2.new]
      730 LOADN                            R29 1
      731 LOADN                            R30 0
      732 LOADK                            R31 K108 [0.5]
      733 GETTABLEKS                       R33 R2 K187 ["FOOTER_HEIGHT"]
      735 MULK                             R32 R33 K155 [2]
      736 CALL                             R28 4 1
      737 SETTABLEKS                       R28 R27 K76 ["Size"]
      739 GETIMPORT                        R28 K100 [UDim2.fromOffset]
      741 LOADN                            R29 0
      742 GETUPVAL                         R31 5
      743 CALL                             R31 0 1
      744 JUMPIFNOT                        R31 ; [+2]
      745 LOADN                            R30 175
      746 JUMP                             ; [+1]
      747 LOADN                            R30 135
      748 CALL                             R28 2 1
      749 SETTABLEKS                       R28 R27 K101 ["Position"]
      751 NEWCLOSURE                       R28 P4
      752 CAPTURE                          VAL R5
      753 CAPTURE                          VAL R10
      754 CAPTURE                          VAL R7
      755 SETTABLEKS                       R28 R27 K185 ["NextPageFunc"]
      757 MOVE                             R28 R18
      758 CALL                             R25 3 1
      759 SETTABLEKS                       R25 R24 K90 ["MainContentsSuccess"]
      761 LOADB                            R25 0
      762 GETTABLEKS                       R26 R1 K48 ["PlacesQueryState"]
      764 GETUPVAL                         R27 0
      765 GETTABLEKS                       R27 R27 K49 ["QUERY_STATE"]
      767 GETTABLEKS                       R27 R27 K188 ["QUERY_STATE_QUERYING"]
      769 JUMPIFNOTEQ                      R26 R27 ; [+51]
      771 GETUPVAL                         R25 2
      772 GETTABLEKS                       R25 R25 K27 ["createElement"]
      774 LOADK                            R26 K75 ["Frame"]
      775 DUPTABLE                         R27 K189 [{"Position", "Size", "BackgroundColor3"}]
      776 GETIMPORT                        R28 K100 [UDim2.fromOffset]
      778 LOADN                            R29 30
      779 LOADN                            R30 115
      780 CALL                             R28 2 1
      781 SETTABLEKS                       R28 R27 K101 ["Position"]
      783 GETIMPORT                        R28 K82 [UDim2.fromScale]
      785 LOADK                            R29 K190 [0.95]
      786 LOADK                            R30 K174 [0.7]
      787 CALL                             R28 2 1
      788 SETTABLEKS                       R28 R27 K76 ["Size"]
      790 GETTABLEKS                       R28 R2 K83 ["backgroundColor"]
      792 SETTABLEKS                       R28 R27 K77 ["BackgroundColor3"]
      794 NEWTABLE                         R28 0 1
      796 GETUPVAL                         R29 2
      797 GETTABLEKS                       R29 R29 K27 ["createElement"]
      799 GETUPVAL                         R30 13
      800 DUPTABLE                         R31 K191 [{"Position", "Size"}]
      801 GETIMPORT                        R32 K107 [UDim2.new]
      803 LOADK                            R33 K108 [0.5]
      804 LOADN                            R34 -100
      805 LOADN                            R35 0
      806 LOADN                            R36 115
      807 CALL                             R32 4 1
      808 SETTABLEKS                       R32 R31 K101 ["Position"]
      810 GETIMPORT                        R32 K100 [UDim2.fromOffset]
      812 LOADN                            R33 200
      813 LOADN                            R34 50
      814 CALL                             R32 2 1
      815 SETTABLEKS                       R32 R31 K76 ["Size"]
      817 CALL                             R29 2 -1
      818 SETLIST                          R28 R29 -1 [1]
      820 CALL                             R25 3 1
      821 SETTABLEKS                       R25 R24 K91 ["MainContentsQuerying"]
      823 LOADB                            R25 0
      824 GETTABLEKS                       R26 R1 K48 ["PlacesQueryState"]
      826 GETUPVAL                         R27 0
      827 GETTABLEKS                       R27 R27 K49 ["QUERY_STATE"]
      829 GETTABLEKS                       R27 R27 K192 ["QUERY_STATE_FAILED"]
      831 JUMPIFNOTEQ                      R26 R27 ; [+108]
      833 GETUPVAL                         R25 2
      834 GETTABLEKS                       R25 R25 K27 ["createElement"]
      836 LOADK                            R26 K75 ["Frame"]
      837 DUPTABLE                         R27 K189 [{"Position", "Size", "BackgroundColor3"}]
      838 GETIMPORT                        R28 K100 [UDim2.fromOffset]
      840 LOADN                            R29 30
      841 LOADN                            R30 115
      842 CALL                             R28 2 1
      843 SETTABLEKS                       R28 R27 K101 ["Position"]
      845 GETIMPORT                        R28 K82 [UDim2.fromScale]
      847 LOADK                            R29 K190 [0.95]
      848 LOADK                            R30 K174 [0.7]
      849 CALL                             R28 2 1
      850 SETTABLEKS                       R28 R27 K76 ["Size"]
      852 GETTABLEKS                       R28 R2 K83 ["backgroundColor"]
      854 SETTABLEKS                       R28 R27 K77 ["BackgroundColor3"]
      856 NEWTABLE                         R28 0 2
      858 GETUPVAL                         R29 2
      859 GETTABLEKS                       R29 R29 K27 ["createElement"]
      861 LOADK                            R30 K109 ["TextLabel"]
      862 DUPTABLE                         R31 K194 [{["Text"], ["Position"], ["TextSize"] = 24, ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextColor3"], ["Font"]}]
      863 LOADK                            R34 K24 ["General"]
      864 LOADK                            R35 K195 ["FetchFailed"]
      865 NAMECALL                         R32 R3 K23 ["getText"]
      867 CALL                             R32 3 1
      868 SETTABLEKS                       R32 R31 K110 ["Text"]
      870 GETIMPORT                        R32 K107 [UDim2.new]
      872 LOADK                            R33 K108 [0.5]
      873 LOADN                            R34 0
      874 LOADN                            R35 0
      875 LOADN                            R36 50
      876 CALL                             R32 4 1
      877 SETTABLEKS                       R32 R31 K101 ["Position"]
      879 GETIMPORT                        R32 K196 [Enum.TextXAlignment.Center]
      881 SETTABLEKS                       R32 R31 K111 ["TextXAlignment"]
      883 GETTABLEKS                       R32 R2 K197 ["failText"]
      885 GETTABLEKS                       R32 R32 K198 ["text"]
      887 SETTABLEKS                       R32 R31 K115 ["TextColor3"]
      889 GETTABLEKS                       R32 R2 K197 ["failText"]
      891 GETTABLEKS                       R32 R32 K120 ["font"]
      893 SETTABLEKS                       R32 R31 K114 ["Font"]
      895 CALL                             R29 2 1
      896 GETUPVAL                         R30 2
      897 GETTABLEKS                       R30 R30 K27 ["createElement"]
      899 GETUPVAL                         R31 14
      900 DUPTABLE                         R32 K201 [{["AnchorPoint"], ["OnClick"], ["Position"], ["Size"], ["Style"] = "Round", ["Text"]}]
      901 GETIMPORT                        R33 K130 [Vector2.new]
      903 LOADK                            R34 K108 [0.5]
      904 LOADK                            R35 K108 [0.5]
      905 CALL                             R33 2 1
      906 SETTABLEKS                       R33 R32 K127 ["AnchorPoint"]
      908 NEWCLOSURE                       R33 P5
      909 CAPTURE                          VAL R10
      910 CAPTURE                          VAL R7
      911 SETTABLEKS                       R33 R32 K199 ["OnClick"]
      913 GETIMPORT                        R33 K107 [UDim2.new]
      915 LOADK                            R34 K108 [0.5]
      916 LOADN                            R35 0
      917 LOADN                            R36 0
      918 LOADN                            R37 100
      919 CALL                             R33 4 1
      920 SETTABLEKS                       R33 R32 K101 ["Position"]
      922 GETIMPORT                        R33 K100 [UDim2.fromOffset]
      924 LOADN                            R34 150
      925 LOADN                            R35 75
      926 CALL                             R33 2 1
      927 SETTABLEKS                       R33 R32 K76 ["Size"]
      929 LOADK                            R35 K67 ["Button"]
      930 LOADK                            R36 K202 ["Retry"]
      931 NAMECALL                         R33 R3 K23 ["getText"]
      933 CALL                             R33 3 1
      934 SETTABLEKS                       R33 R32 K110 ["Text"]
      936 CALL                             R30 2 -1
      937 SETLIST                          R28 R29 -1 [1]
      939 CALL                             R25 3 1
      940 SETTABLEKS                       R25 R24 K92 ["MainContentsFailed"]
      942 GETUPVAL                         R25 2
      943 GETTABLEKS                       R25 R25 K27 ["createElement"]
      945 GETUPVAL                         R26 15
      946 DUPTABLE                         R27 K204 [{"MainButton", "OnClose"}]
      947 DUPTABLE                         R28 K206 [{"Name", "Active", "OnActivated"}]
      948 SETTABLEKS                       R19 R28 K58 ["Name"]
      950 MOVE                             R29 R7
      951 JUMPIFNOT                        R29 ; [+8]
      952 LOADB                            R29 0
      953 GETTABLEKS                       R30 R0 K15 ["state"]
      955 GETTABLEKS                       R30 R30 K16 ["selectedPlace"]
      957 JUMPIFEQKNIL                     R30 ; [+2]
      959 NOT                              R29 R8
      960 SETTABLEKS                       R29 R28 K205 ["Active"]
      962 NEWCLOSURE                       R29 P6
      963 CAPTURE                          UPVAL U16
      964 CAPTURE                          VAL R0
      965 CAPTURE                          VAL R13
      966 CAPTURE                          VAL R7
      967 CAPTURE                          VAL R1
      968 CAPTURE                          UPVAL U17
      969 CAPTURE                          VAL R11
      970 SETTABLEKS                       R29 R28 K63 ["OnActivated"]
      972 SETTABLEKS                       R28 R27 K203 ["MainButton"]
      974 SETTABLEKS                       R4 R27 K3 ["OnClose"]
      976 CALL                             R25 2 1
      977 SETTABLEKS                       R25 R24 K93 ["Footer"]
      979 CALL                             R21 3 -1
      980 RETURN                           R21 -1

PROTO_13:
        0 GETTABLEKS                       R2 R0 K0 ["ExistingGame"]
        2 GETTABLEKS                       R2 R2 K1 ["placeInfo"]
        4 GETTABLEKS                       R3 R0 K0 ["ExistingGame"]
        6 GETTABLEKS                       R3 R3 K2 ["selectedGame"]
        8 GETTABLEKS                       R4 R0 K0 ["ExistingGame"]
       10 GETTABLEKS                       R4 R4 K3 ["gameConfiguration"]
       12 GETTABLEKS                       R5 R0 K0 ["ExistingGame"]
       14 GETTABLEKS                       R5 R5 K4 ["gameInfo"]
       16 DUPTABLE                         R6 K11 [{"NextPageCursor", "Places", "ParentGame", "IsPublishing", "PlacesQueryState", "SourceGameMinAge"}]
       17 GETTABLEKS                       R7 R2 K12 ["nextPageCursor"]
       19 SETTABLEKS                       R7 R6 K5 ["NextPageCursor"]
       21 GETTABLEKS                       R7 R2 K13 ["places"]
       23 SETTABLEKS                       R7 R6 K6 ["Places"]
       25 SETTABLEKS                       R3 R6 K7 ["ParentGame"]
       27 GETTABLEKS                       R7 R0 K14 ["PublishedPlace"]
       29 GETTABLEKS                       R7 R7 K15 ["isPublishing"]
       31 SETTABLEKS                       R7 R6 K8 ["IsPublishing"]
       33 GETTABLEKS                       R7 R2 K16 ["queryState"]
       35 SETTABLEKS                       R7 R6 K9 ["PlacesQueryState"]
       37 GETTABLEKS                       R7 R5 K17 ["minimumAge"]
       39 SETTABLEKS                       R7 R6 K10 ["SourceGameMinAge"]
       41 RETURN                           R6 1

PROTO_14:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K1 [{"places"}]
        3 NEWTABLE                         R3 0 0
        5 SETTABLEKS                       R3 R2 K0 ["places"]
        7 CALL                             R1 1 -1
        8 CALL                             R0 -1 0
        9 GETUPVAL                         R0 0
       10 GETUPVAL                         R1 2
       11 GETUPVAL                         R2 3
       12 GETTABLEKS                       R2 R2 K2 ["SCREENS"]
       14 GETTABLEKS                       R2 R2 K3 ["CHOOSE_GAME"]
       16 CALL                             R1 1 -1
       17 CALL                             R0 -1 0
       18 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 DUPTABLE                         R5 K7 [{[1], ["place"], ["isPublish"], ["failCount"] = 0, ["requestInFlight"] = False}]
        3 SETTABLEKS                       R0 R5 K0 ["universe"]
        5 SETTABLEKS                       R1 R5 K1 ["place"]
        7 SETTABLEKS                       R2 R5 K2 ["isPublish"]
        9 CALL                             R4 1 -1
       10 CALL                             R3 -1 0
       11 GETUPVAL                         R3 0
       12 GETUPVAL                         R4 2
       13 GETUPVAL                         R5 3
       14 GETTABLEKS                       R5 R5 K8 ["SCREENS"]
       16 GETTABLEKS                       R5 R5 K9 ["PUBLISH_IN_PROGRESS"]
       18 CALL                             R4 1 -1
       19 CALL                             R3 -1 0
       20 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 DUPTABLE                         R4 K3 [{"id", "name", "parentGameName"}]
        3 GETTABLEKS                       R5 R1 K4 ["universeId"]
        5 SETTABLEKS                       R5 R4 K0 ["id"]
        7 GETTABLEKS                       R5 R0 K1 ["name"]
        9 SETTABLEKS                       R5 R4 K1 ["name"]
       11 GETTABLEKS                       R5 R1 K1 ["name"]
       13 SETTABLEKS                       R5 R4 K2 ["parentGameName"]
       15 CALL                             R3 1 -1
       16 CALL                             R2 -1 0
       17 GETUPVAL                         R2 0
       18 GETUPVAL                         R3 2
       19 GETUPVAL                         R4 3
       20 GETTABLEKS                       R4 R4 K5 ["SCREENS"]
       22 GETTABLEKS                       R4 R4 K6 ["PUBLISH_SUCCESSFUL"]
       24 CALL                             R3 1 -1
       25 CALL                             R2 -1 0
       26 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 DUPTABLE                         R5 K7 [{[1], ["name"], ["parentGameName"], ["parentGameId"], ["failed"] = True, ["message"]}]
        3 GETTABLEKS                       R6 R0 K8 ["placeId"]
        5 SETTABLEKS                       R6 R5 K0 ["id"]
        7 GETTABLEKS                       R6 R0 K1 ["name"]
        9 SETTABLEKS                       R6 R5 K1 ["name"]
       11 GETTABLEKS                       R6 R1 K1 ["name"]
       13 SETTABLEKS                       R6 R5 K2 ["parentGameName"]
       15 GETTABLEKS                       R6 R1 K9 ["universeId"]
       17 SETTABLEKS                       R6 R5 K3 ["parentGameId"]
       19 SETTABLEKS                       R2 R5 K6 ["message"]
       21 CALL                             R4 1 -1
       22 CALL                             R3 -1 0
       23 GETUPVAL                         R3 0
       24 GETUPVAL                         R4 2
       25 GETUPVAL                         R5 3
       26 GETTABLEKS                       R5 R5 K10 ["SCREENS"]
       28 GETTABLEKS                       R5 R5 K11 ["PUBLISH_FAIL"]
       30 CALL                             R4 1 -1
       31 CALL                             R3 -1 0
       32 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K1 [{"places"}]
        3 NEWTABLE                         R3 0 0
        5 SETTABLEKS                       R3 R2 K0 ["places"]
        7 CALL                             R1 1 -1
        8 CALL                             R0 -1 0
        9 RETURN                           R0 0

PROTO_21:
        0 DUPTABLE                         R1 K7 [{"DispatchLoadExistingPlaces", "dispatchSetIsPublishing", "OpenChooseGamePage", "OpenPublishInProgressPage", "OpenPublishSuccessfulPage", "OpenPublishFailPage", "ClearPlaces"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["DispatchLoadExistingPlaces"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 SETTABLEKS                       R2 R1 K1 ["dispatchSetIsPublishing"]
       11 NEWCLOSURE                       R2 P2
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 SETTABLEKS                       R2 R1 K2 ["OpenChooseGamePage"]
       18 NEWCLOSURE                       R2 P3
       19 CAPTURE                          VAL R0
       20 CAPTURE                          UPVAL U5
       21 CAPTURE                          UPVAL U3
       22 CAPTURE                          UPVAL U4
       23 SETTABLEKS                       R2 R1 K3 ["OpenPublishInProgressPage"]
       25 NEWCLOSURE                       R2 P4
       26 CAPTURE                          VAL R0
       27 CAPTURE                          UPVAL U6
       28 CAPTURE                          UPVAL U3
       29 CAPTURE                          UPVAL U4
       30 SETTABLEKS                       R2 R1 K4 ["OpenPublishSuccessfulPage"]
       32 NEWCLOSURE                       R2 P5
       33 CAPTURE                          VAL R0
       34 CAPTURE                          UPVAL U6
       35 CAPTURE                          UPVAL U3
       36 CAPTURE                          UPVAL U4
       37 SETTABLEKS                       R2 R1 K5 ["OpenPublishFailPage"]
       39 NEWCLOSURE                       R2 P6
       40 CAPTURE                          VAL R0
       41 CAPTURE                          UPVAL U2
       42 SETTABLEKS                       R2 R1 K6 ["ClearPlaces"]
       44 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["StudioPublishService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["BrowserService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K6 [script]
       15 GETTABLEKS                       R2 R2 K7 ["Parent"]
       17 GETTABLEKS                       R2 R2 K7 ["Parent"]
       19 GETTABLEKS                       R2 R2 K7 ["Parent"]
       21 GETIMPORT                        R3 K9 [require]
       23 GETTABLEKS                       R4 R2 K10 ["Packages"]
       25 GETTABLEKS                       R4 R4 K11 ["Roact"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K9 [require]
       30 GETTABLEKS                       R5 R2 K10 ["Packages"]
       32 GETTABLEKS                       R5 R5 K12 ["RoactRodux"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K9 [require]
       37 GETTABLEKS                       R6 R2 K10 ["Packages"]
       39 GETTABLEKS                       R6 R6 K13 ["Framework"]
       41 CALL                             R5 1 1
       42 GETTABLEKS                       R6 R5 K14 ["ContextServices"]
       44 GETTABLEKS                       R7 R6 K15 ["withContext"]
       46 GETIMPORT                        R8 K9 [require]
       48 GETTABLEKS                       R9 R2 K16 ["Src"]
       50 GETTABLEKS                       R9 R9 K17 ["Resources"]
       52 GETTABLEKS                       R9 R9 K18 ["Constants"]
       54 CALL                             R8 1 1
       55 GETTABLEKS                       R9 R5 K19 ["UI"]
       57 GETTABLEKS                       R10 R9 K20 ["Button"]
       59 GETTABLEKS                       R11 R9 K21 ["ScrollingFrame"]
       61 GETTABLEKS                       R12 R9 K22 ["LoadingIndicator"]
       63 GETTABLEKS                       R13 R9 K23 ["SearchBar"]
       65 GETTABLEKS                       R14 R9 K24 ["Separator"]
       67 GETTABLEKS                       R15 R9 K25 ["TextWithLinks"]
       69 GETTABLEKS                       R16 R9 K26 ["Pane"]
       71 GETIMPORT                        R17 K9 [require]
       73 GETTABLEKS                       R18 R2 K16 ["Src"]
       75 GETTABLEKS                       R18 R18 K27 ["Actions"]
       77 GETTABLEKS                       R18 R18 K28 ["SetIsPublishing"]
       79 CALL                             R17 1 1
       80 GETIMPORT                        R18 K9 [require]
       82 GETTABLEKS                       R19 R2 K16 ["Src"]
       84 GETTABLEKS                       R19 R19 K27 ["Actions"]
       86 GETTABLEKS                       R19 R19 K29 ["SetScreen"]
       88 CALL                             R18 1 1
       89 GETIMPORT                        R19 K9 [require]
       91 GETTABLEKS                       R20 R2 K16 ["Src"]
       93 GETTABLEKS                       R20 R20 K27 ["Actions"]
       95 GETTABLEKS                       R20 R20 K30 ["SetPlaceInfo"]
       97 CALL                             R19 1 1
       98 GETIMPORT                        R20 K9 [require]
      100 GETTABLEKS                       R21 R2 K16 ["Src"]
      102 GETTABLEKS                       R21 R21 K27 ["Actions"]
      104 GETTABLEKS                       R21 R21 K31 ["SetPublishInfo"]
      106 CALL                             R20 1 1
      107 GETIMPORT                        R21 K9 [require]
      109 GETTABLEKS                       R22 R2 K16 ["Src"]
      111 GETTABLEKS                       R22 R22 K27 ["Actions"]
      113 GETTABLEKS                       R22 R22 K32 ["SetPublishInProgress"]
      115 CALL                             R21 1 1
      116 GETIMPORT                        R22 K9 [require]
      118 GETTABLEKS                       R23 R2 K16 ["Src"]
      120 GETTABLEKS                       R23 R23 K33 ["Thunks"]
      122 GETTABLEKS                       R23 R23 K34 ["LoadExistingPlaces"]
      124 CALL                             R22 1 1
      125 GETIMPORT                        R23 K9 [require]
      127 GETTABLEKS                       R24 R2 K16 ["Src"]
      129 GETTABLEKS                       R24 R24 K35 ["Components"]
      131 GETTABLEKS                       R24 R24 K36 ["Footer"]
      133 CALL                             R23 1 1
      134 GETIMPORT                        R24 K9 [require]
      136 GETTABLEKS                       R25 R2 K16 ["Src"]
      138 GETTABLEKS                       R25 R25 K35 ["Components"]
      140 GETTABLEKS                       R25 R25 K37 ["TilePlace"]
      142 CALL                             R24 1 1
      143 GETIMPORT                        R25 K9 [require]
      145 GETTABLEKS                       R26 R2 K16 ["Src"]
      147 GETTABLEKS                       R26 R26 K38 ["Network"]
      149 GETTABLEKS                       R26 R26 K39 ["Http"]
      151 CALL                             R25 1 1
      152 GETTABLEKS                       R26 R3 K40 ["PureComponent"]
      154 LOADK                            R28 K41 ["ScreenChoosePlace"]
      155 NAMECALL                         R26 R26 K42 ["extend"]
      157 CALL                             R26 2 1
      158 GETIMPORT                        R27 K9 [require]
      160 GETTABLEKS                       R28 R2 K16 ["Src"]
      162 GETTABLEKS                       R28 R28 K43 ["Flags"]
      164 GETTABLEKS                       R28 R28 K44 ["getFFlagCAP1481Warning"]
      166 CALL                             R27 1 1
      167 GETIMPORT                        R28 K9 [require]
      169 GETTABLEKS                       R29 R2 K16 ["Src"]
      171 GETTABLEKS                       R29 R29 K43 ["Flags"]
      173 GETTABLEKS                       R29 R29 K45 ["getFStringCAP1107SettingsUrl"]
      175 CALL                             R28 1 1
      176 GETIMPORT                        R29 K9 [require]
      178 GETTABLEKS                       R30 R2 K16 ["Src"]
      180 GETTABLEKS                       R30 R30 K43 ["Flags"]
      182 GETTABLEKS                       R30 R30 K46 ["getFFlagPublishPlaceAsGameToExperience"]
      184 CALL                             R29 1 1
      185 CALL                             R29 0 1
      186 GETIMPORT                        R30 K1 [game]
      188 LOADK                            R32 K47 ["StudioUsePublishInProgressScreen2"]
      189 NAMECALL                         R30 R30 K48 ["GetFastFlag"]
      191 CALL                             R30 2 1
      192 DUPCLOSURE                       R31 K49 [PROTO_1]
      193 CAPTURE                          VAL R3
      194 SETTABLEKS                       R31 R26 K50 ["init"]
      196 DUPCLOSURE                       R31 K51 [PROTO_3]
      197 CAPTURE                          VAL R0
      198 SETTABLEKS                       R31 R26 K52 ["didMount"]
      200 DUPCLOSURE                       R31 K53 [PROTO_4]
      201 SETTABLEKS                       R31 R26 K54 ["willUnmount"]
      203 DUPCLOSURE                       R31 K55 [PROTO_12]
      204 CAPTURE                          VAL R8
      205 CAPTURE                          VAL R29
      206 CAPTURE                          VAL R3
      207 CAPTURE                          VAL R24
      208 CAPTURE                          VAL R14
      209 CAPTURE                          VAL R27
      210 CAPTURE                          VAL R16
      211 CAPTURE                          VAL R15
      212 CAPTURE                          VAL R25
      213 CAPTURE                          VAL R28
      214 CAPTURE                          VAL R1
      215 CAPTURE                          VAL R13
      216 CAPTURE                          VAL R11
      217 CAPTURE                          VAL R12
      218 CAPTURE                          VAL R10
      219 CAPTURE                          VAL R23
      220 CAPTURE                          VAL R30
      221 CAPTURE                          VAL R0
      222 SETTABLEKS                       R31 R26 K56 ["render"]
      224 MOVE                             R31 R7
      225 DUPTABLE                         R32 K59 [{"Stylizer", "Localization"}]
      226 GETTABLEKS                       R33 R6 K57 ["Stylizer"]
      228 SETTABLEKS                       R33 R32 K57 ["Stylizer"]
      230 GETTABLEKS                       R33 R6 K58 ["Localization"]
      232 SETTABLEKS                       R33 R32 K58 ["Localization"]
      234 CALL                             R31 1 1
      235 MOVE                             R32 R26
      236 CALL                             R31 1 1
      237 MOVE                             R26 R31
      238 DUPCLOSURE                       R31 K60 [PROTO_13]
      239 DUPCLOSURE                       R32 K61 [PROTO_21]
      240 CAPTURE                          VAL R22
      241 CAPTURE                          VAL R17
      242 CAPTURE                          VAL R19
      243 CAPTURE                          VAL R18
      244 CAPTURE                          VAL R8
      245 CAPTURE                          VAL R21
      246 CAPTURE                          VAL R20
      247 GETTABLEKS                       R33 R4 K62 ["connect"]
      249 MOVE                             R34 R31
      250 MOVE                             R35 R32
      251 CALL                             R33 2 1
      252 MOVE                             R34 R26
      253 CALL                             R33 1 -1
      254 RETURN                           R33 -1
