PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 SETTABLEKS                       R1 R0 K0 ["state"]
        4 LOADNIL                          R1
        5 SETTABLEKS                       R1 R0 K1 ["finishedConnection"]
        7 LOADB                            R1 0
        8 SETTABLEKS                       R1 R0 K2 ["isMounted"]
       10 GETIMPORT                        R1 K5 [string.format]
       12 LOADK                            R2 K6 ["rbxthumb://type=Asset&id=%i&w=%i&h=%i"]
       13 GETTABLEKS                       R3 R0 K7 ["props"]
       15 GETTABLEKS                       R3 R3 K8 ["Id"]
       17 LOADN                            R4 150
       18 LOADN                            R5 150
       19 CALL                             R1 4 1
       20 SETTABLEKS                       R1 R0 K9 ["thumbnailUrl"]
       22 RETURN                           R0 0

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
        0 JUMPIFNOT                        R0 ; [+21]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["props"]
        4 GETTABLEKS                       R1 R1 K1 ["OpenPublishSuccessfulPage"]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K0 ["props"]
        9 GETTABLEKS                       R2 R2 K2 ["Id"]
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K0 ["props"]
       14 GETTABLEKS                       R3 R3 K3 ["Name"]
       16 GETUPVAL                         R4 0
       17 GETTABLEKS                       R4 R4 K0 ["props"]
       19 GETTABLEKS                       R4 R4 K4 ["ParentGameName"]
       21 CALL                             R1 3 0
       22 RETURN                           R0 0

PROTO_4:
        0 LOADB                            R1 1
        1 SETTABLEKS                       R1 R0 K0 ["isMounted"]
        3 GETIMPORT                        R1 K2 [spawn]
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          VAL R0
        7 CAPTURE                          UPVAL U0
        8 CALL                             R1 1 0
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K3 ["GamePublishFinished"]
       12 NEWCLOSURE                       R3 P1
       13 CAPTURE                          VAL R0
       14 NAMECALL                         R1 R1 K4 ["connect"]
       16 CALL                             R1 2 1
       17 SETTABLEKS                       R1 R0 K5 ["finishedConnection"]
       19 RETURN                           R0 0

PROTO_5:
        0 LOADB                            R1 0
        1 SETTABLEKS                       R1 R0 K0 ["isMounted"]
        3 GETTABLEKS                       R1 R0 K1 ["finishedConnection"]
        5 JUMPIFNOT                        R1 ; [+5]
        6 GETTABLEKS                       R1 R0 K1 ["finishedConnection"]
        8 NAMECALL                         R1 R1 K2 ["disconnect"]
       10 CALL                             R1 1 0
       11 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+29]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOTEQKN                    R0 K0 [0] ; [+16]
        5 GETUPVAL                         R0 2
        6 GETTABLEKS                       R0 R0 K1 ["saveAll"]
        8 GETUPVAL                         R1 3
        9 GETUPVAL                         R2 4
       10 GETUPVAL                         R3 5
       11 LOADNIL                          R4
       12 GETUPVAL                         R5 6
       13 GETTABLEKS                       R5 R5 K2 ["IsPublish"]
       15 GETUPVAL                         R6 6
       16 GETTABLEKS                       R6 R6 K3 ["OwnedGroups"]
       18 CALL                             R0 6 0
       19 JUMP                             ; [+11]
       20 GETUPVAL                         R0 7
       21 GETUPVAL                         R2 1
       22 GETUPVAL                         R3 8
       23 LOADN                            R4 0
       24 GETUPVAL                         R5 6
       25 GETTABLEKS                       R5 R5 K2 ["IsPublish"]
       27 LOADNIL                          R6
       28 NAMECALL                         R0 R0 K4 ["PublishAs"]
       30 CALL                             R0 6 0
       31 GETUPVAL                         R0 9
       32 LOADB                            R1 1
       33 CALL                             R0 1 0
       34 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R5 R1 K3 ["Id"]
        9 GETTABLEKS                       R6 R1 K4 ["Name"]
       11 GETTABLEKS                       R7 R1 K5 ["ParentGameId"]
       13 GETTABLEKS                       R8 R1 K6 ["Settings"]
       15 GETTABLEKS                       R9 R1 K7 ["IsPublishing"]
       17 GETTABLEKS                       R10 R1 K8 ["dispatchSetIsPublishing"]
       19 LOADNIL                          R11
       20 JUMPIFNOT                        R9 ; [+7]
       21 LOADK                            R14 K9 ["PublishFail"]
       22 LOADK                            R15 K10 ["Fail"]
       23 NAMECALL                         R12 R3 K11 ["getText"]
       25 CALL                             R12 3 1
       26 MOVE                             R11 R12
       27 JUMP                             ; [+6]
       28 LOADK                            R14 K9 ["PublishFail"]
       29 LOADK                            R15 K12 ["SaveFail"]
       30 NAMECALL                         R12 R3 K11 ["getText"]
       32 CALL                             R12 3 1
       33 MOVE                             R11 R12
       34 GETTABLEKS                       R13 R1 K13 ["Message"]
       36 JUMPIFNOTEQKNIL                  R13 ; [+2]
       38 LOADB                            R12 0 +1
       39 LOADB                            R12 1
       40 NEWCLOSURE                       R13 P0
       41 CAPTURE                          VAL R9
       42 CAPTURE                          VAL R7
       43 CAPTURE                          UPVAL U1
       44 CAPTURE                          VAL R8
       45 CAPTURE                          VAL R3
       46 CAPTURE                          VAL R4
       47 CAPTURE                          VAL R1
       48 CAPTURE                          UPVAL U2
       49 CAPTURE                          VAL R5
       50 CAPTURE                          VAL R10
       51 DUPTABLE                         R14 K16 [{"Icon", "Name", "Fail", "Retry"}]
       52 GETUPVAL                         R15 3
       53 GETTABLEKS                       R15 R15 K17 ["createElement"]
       55 LOADK                            R16 K18 ["ImageLabel"]
       56 DUPTABLE                         R17 K25 [{["Position"], ["AnchorPoint"], ["Size"], ["Image"], ["BorderSizePixel"] = 0}]
       57 GETIMPORT                        R18 K28 [UDim2.fromScale]
       59 LOADK                            R19 K29 [0.5]
       60 LOADK                            R20 K30 [0.2]
       61 CALL                             R18 2 1
       62 SETTABLEKS                       R18 R17 K19 ["Position"]
       64 GETIMPORT                        R18 K33 [Vector2.new]
       66 LOADK                            R19 K29 [0.5]
       67 LOADK                            R20 K29 [0.5]
       68 CALL                             R18 2 1
       69 SETTABLEKS                       R18 R17 K20 ["AnchorPoint"]
       71 GETIMPORT                        R18 K35 [UDim2.fromOffset]
       73 LOADN                            R19 150
       74 LOADN                            R20 150
       75 CALL                             R18 2 1
       76 SETTABLEKS                       R18 R17 K21 ["Size"]
       78 GETTABLEKS                       R19 R0 K36 ["state"]
       80 GETTABLEKS                       R19 R19 K37 ["assetFetchStatus"]
       82 GETIMPORT                        R20 K41 [Enum.AssetFetchStatus.Success]
       84 JUMPIFNOTEQ                      R19 R20 ; [+4]
       86 GETTABLEKS                       R18 R0 K42 ["thumbnailUrl"]
       88 JUMPIF                           R18 ; [+4]
       89 GETTABLEKS                       R18 R2 K43 ["icons"]
       91 GETTABLEKS                       R18 R18 K44 ["thumbnailPlaceHolder"]
       93 SETTABLEKS                       R18 R17 K22 ["Image"]
       95 CALL                             R15 2 1
       96 SETTABLEKS                       R15 R14 K14 ["Icon"]
       98 GETUPVAL                         R15 3
       99 GETTABLEKS                       R15 R15 K17 ["createElement"]
      101 LOADK                            R16 K45 ["TextLabel"]
      102 DUPTABLE                         R17 K54 [{["Text"], ["Position"], ["TextSize"] = 20, ["BackgroundTransparency"] = 1, ["TextColor3"], ["TextXAlignment"], ["Font"]}]
      103 SETTABLEKS                       R6 R17 K46 ["Text"]
      105 GETIMPORT                        R18 K28 [UDim2.fromScale]
      107 LOADK                            R19 K29 [0.5]
      108 LOADK                            R20 K55 [0.35]
      109 CALL                             R18 2 1
      110 SETTABLEKS                       R18 R17 K19 ["Position"]
      112 GETTABLEKS                       R18 R2 K56 ["header"]
      114 GETTABLEKS                       R18 R18 K57 ["text"]
      116 SETTABLEKS                       R18 R17 K51 ["TextColor3"]
      118 GETIMPORT                        R18 K59 [Enum.TextXAlignment.Center]
      120 SETTABLEKS                       R18 R17 K52 ["TextXAlignment"]
      122 GETTABLEKS                       R18 R2 K56 ["header"]
      124 GETTABLEKS                       R18 R18 K60 ["font"]
      126 SETTABLEKS                       R18 R17 K53 ["Font"]
      128 CALL                             R15 2 1
      129 SETTABLEKS                       R15 R14 K4 ["Name"]
      131 GETUPVAL                         R15 3
      132 GETTABLEKS                       R15 R15 K17 ["createElement"]
      134 LOADK                            R16 K45 ["TextLabel"]
      135 DUPTABLE                         R17 K62 [{["Text"], ["Position"], ["TextSize"] = 24, ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextColor3"], ["Font"]}]
      136 SETTABLEKS                       R11 R17 K46 ["Text"]
      138 GETIMPORT                        R18 K28 [UDim2.fromScale]
      140 LOADK                            R19 K29 [0.5]
      141 LOADK                            R20 K29 [0.5]
      142 CALL                             R18 2 1
      143 SETTABLEKS                       R18 R17 K19 ["Position"]
      145 GETIMPORT                        R18 K59 [Enum.TextXAlignment.Center]
      147 SETTABLEKS                       R18 R17 K52 ["TextXAlignment"]
      149 GETTABLEKS                       R18 R2 K63 ["failText"]
      151 GETTABLEKS                       R18 R18 K57 ["text"]
      153 SETTABLEKS                       R18 R17 K51 ["TextColor3"]
      155 GETTABLEKS                       R18 R2 K63 ["failText"]
      157 GETTABLEKS                       R18 R18 K60 ["font"]
      159 SETTABLEKS                       R18 R17 K53 ["Font"]
      161 CALL                             R15 2 1
      162 SETTABLEKS                       R15 R14 K10 ["Fail"]
      164 GETUPVAL                         R15 3
      165 GETTABLEKS                       R15 R15 K17 ["createElement"]
      167 GETUPVAL                         R16 4
      168 DUPTABLE                         R17 K68 [{["AnchorPoint"], ["OnClick"], ["Position"], ["Size"], ["Style"] = "Round", ["StyleModifier"], ["Text"]}]
      169 GETIMPORT                        R18 K33 [Vector2.new]
      171 LOADK                            R19 K29 [0.5]
      172 LOADK                            R20 K29 [0.5]
      173 CALL                             R18 2 1
      174 SETTABLEKS                       R18 R17 K20 ["AnchorPoint"]
      176 SETTABLEKS                       R13 R17 K64 ["OnClick"]
      178 GETIMPORT                        R18 K28 [UDim2.fromScale]
      180 LOADK                            R19 K29 [0.5]
      181 LOADK                            R20 K69 [0.8]
      182 CALL                             R18 2 1
      183 SETTABLEKS                       R18 R17 K19 ["Position"]
      185 GETIMPORT                        R18 K35 [UDim2.fromOffset]
      187 LOADN                            R19 150
      188 LOADN                            R20 40
      189 CALL                             R18 2 1
      190 SETTABLEKS                       R18 R17 K21 ["Size"]
      192 JUMPIFNOT                        R9 ; [+4]
      193 GETUPVAL                         R18 5
      194 GETTABLEKS                       R18 R18 K70 ["Disabled"]
      196 JUMP                             ; [+1]
      197 LOADNIL                          R18
      198 SETTABLEKS                       R18 R17 K67 ["StyleModifier"]
      200 LOADK                            R20 K71 ["Button"]
      201 LOADK                            R21 K15 ["Retry"]
      202 NAMECALL                         R18 R3 K11 ["getText"]
      204 CALL                             R18 3 1
      205 SETTABLEKS                       R18 R17 K46 ["Text"]
      207 CALL                             R15 2 1
      208 SETTABLEKS                       R15 R14 K15 ["Retry"]
      210 GETUPVAL                         R15 3
      211 GETTABLEKS                       R15 R15 K17 ["createElement"]
      213 LOADK                            R16 K45 ["TextLabel"]
      214 DUPTABLE                         R17 K72 [{["Text"], ["TextSize"] = 24, ["Position"], ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextColor3"], ["Font"]}]
      215 JUMPIFNOT                        R12 ; [+3]
      216 GETTABLEKS                       R18 R1 K13 ["Message"]
      218 JUMP                             ; [+1]
      219 LOADK                            R18 K73 [""]
      220 SETTABLEKS                       R18 R17 K46 ["Text"]
      222 GETIMPORT                        R18 K74 [UDim2.new]
      224 LOADK                            R19 K29 [0.5]
      225 LOADN                            R20 0
      226 LOADK                            R21 K29 [0.5]
      227 LOADN                            R22 32
      228 CALL                             R18 4 1
      229 SETTABLEKS                       R18 R17 K19 ["Position"]
      231 GETIMPORT                        R18 K59 [Enum.TextXAlignment.Center]
      233 SETTABLEKS                       R18 R17 K52 ["TextXAlignment"]
      235 GETTABLEKS                       R18 R2 K63 ["failText"]
      237 GETTABLEKS                       R18 R18 K57 ["text"]
      239 SETTABLEKS                       R18 R17 K51 ["TextColor3"]
      241 GETTABLEKS                       R18 R2 K63 ["failText"]
      243 GETTABLEKS                       R18 R18 K60 ["font"]
      245 SETTABLEKS                       R18 R17 K53 ["Font"]
      247 CALL                             R15 2 1
      248 SETTABLEKS                       R15 R14 K13 ["Message"]
      250 GETUPVAL                         R15 3
      251 GETTABLEKS                       R15 R15 K17 ["createElement"]
      253 LOADK                            R16 K75 ["Frame"]
      254 DUPTABLE                         R17 K77 [{["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
      255 GETIMPORT                        R18 K28 [UDim2.fromScale]
      257 LOADN                            R19 1
      258 LOADN                            R20 1
      259 CALL                             R18 2 1
      260 SETTABLEKS                       R18 R17 K21 ["Size"]
      262 GETTABLEKS                       R18 R2 K78 ["backgroundColor"]
      264 SETTABLEKS                       R18 R17 K76 ["BackgroundColor3"]
      266 MOVE                             R18 R14
      267 CALL                             R15 3 -1
      268 RETURN                           R15 -1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+29]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOTEQKN                    R0 K0 [0] ; [+16]
        5 GETUPVAL                         R0 2
        6 GETTABLEKS                       R0 R0 K1 ["saveAll"]
        8 GETUPVAL                         R1 3
        9 GETUPVAL                         R2 4
       10 GETUPVAL                         R3 5
       11 LOADNIL                          R4
       12 GETUPVAL                         R5 6
       13 GETTABLEKS                       R5 R5 K2 ["IsPublish"]
       15 GETUPVAL                         R6 6
       16 GETTABLEKS                       R6 R6 K3 ["OwnedGroups"]
       18 CALL                             R0 6 0
       19 JUMP                             ; [+11]
       20 GETUPVAL                         R0 7
       21 GETUPVAL                         R2 1
       22 GETUPVAL                         R3 8
       23 LOADN                            R4 0
       24 GETUPVAL                         R5 6
       25 GETTABLEKS                       R5 R5 K2 ["IsPublish"]
       27 LOADNIL                          R6
       28 NAMECALL                         R0 R0 K4 ["PublishAs"]
       30 CALL                             R0 6 0
       31 GETUPVAL                         R0 9
       32 LOADB                            R1 1
       33 CALL                             R0 1 0
       34 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+4]
        3 NAMECALL                         R1 R0 K0 ["renderLegacy"]
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1
        7 GETTABLEKS                       R1 R0 K1 ["props"]
        9 GETTABLEKS                       R2 R1 K2 ["Stylizer"]
       11 GETTABLEKS                       R3 R1 K3 ["Localization"]
       13 GETUPVAL                         R4 1
       14 GETTABLEKS                       R5 R1 K4 ["Id"]
       16 GETTABLEKS                       R6 R1 K5 ["Name"]
       18 GETTABLEKS                       R7 R1 K6 ["ParentGameId"]
       20 GETTABLEKS                       R8 R1 K7 ["Settings"]
       22 GETTABLEKS                       R9 R1 K8 ["IsPublishing"]
       24 GETTABLEKS                       R10 R1 K9 ["dispatchSetIsPublishing"]
       26 LOADNIL                          R11
       27 GETTABLEKS                       R12 R1 K10 ["IsPublish"]
       29 JUMPIFNOT                        R12 ; [+7]
       30 LOADK                            R14 K11 ["PublishFail"]
       31 LOADK                            R15 K12 ["Fail"]
       32 NAMECALL                         R12 R3 K13 ["getText"]
       34 CALL                             R12 3 1
       35 MOVE                             R11 R12
       36 JUMP                             ; [+6]
       37 LOADK                            R14 K11 ["PublishFail"]
       38 LOADK                            R15 K14 ["SaveFail"]
       39 NAMECALL                         R12 R3 K13 ["getText"]
       41 CALL                             R12 3 1
       42 MOVE                             R11 R12
       43 GETTABLEKS                       R13 R1 K15 ["Message"]
       45 JUMPIFNOTEQKNIL                  R13 ; [+2]
       47 LOADB                            R12 0 +1
       48 LOADB                            R12 1
       49 NEWCLOSURE                       R13 P0
       50 CAPTURE                          VAL R9
       51 CAPTURE                          VAL R7
       52 CAPTURE                          UPVAL U2
       53 CAPTURE                          VAL R8
       54 CAPTURE                          VAL R3
       55 CAPTURE                          VAL R4
       56 CAPTURE                          VAL R1
       57 CAPTURE                          UPVAL U3
       58 CAPTURE                          VAL R5
       59 CAPTURE                          VAL R10
       60 GETUPVAL                         R14 4
       61 GETTABLEKS                       R14 R14 K16 ["createElement"]
       63 GETUPVAL                         R15 5
       64 DUPTABLE                         R16 K18 [{"Footer"}]
       65 GETUPVAL                         R17 4
       66 GETTABLEKS                       R17 R17 K16 ["createElement"]
       68 GETUPVAL                         R18 6
       69 DUPTABLE                         R19 K27 [{["AnchorPoint"], ["Position"], ["OnClick"], ["Size"], ["Style"] = "Round", ["StyleModifier"], ["Text"]}]
       70 GETIMPORT                        R20 K30 [Vector2.new]
       72 LOADK                            R21 K31 [0.5]
       73 LOADK                            R22 K31 [0.5]
       74 CALL                             R20 2 1
       75 SETTABLEKS                       R20 R19 K19 ["AnchorPoint"]
       77 GETIMPORT                        R20 K34 [UDim2.fromScale]
       79 LOADK                            R21 K31 [0.5]
       80 LOADK                            R22 K31 [0.5]
       81 CALL                             R20 2 1
       82 SETTABLEKS                       R20 R19 K20 ["Position"]
       84 SETTABLEKS                       R13 R19 K21 ["OnClick"]
       86 GETIMPORT                        R20 K36 [UDim2.fromOffset]
       88 LOADN                            R21 150
       89 LOADN                            R22 40
       90 CALL                             R20 2 1
       91 SETTABLEKS                       R20 R19 K22 ["Size"]
       93 JUMPIFNOT                        R9 ; [+4]
       94 GETUPVAL                         R20 7
       95 GETTABLEKS                       R20 R20 K37 ["Disabled"]
       97 JUMP                             ; [+1]
       98 LOADNIL                          R20
       99 SETTABLEKS                       R20 R19 K25 ["StyleModifier"]
      101 LOADK                            R22 K38 ["Button"]
      102 LOADK                            R23 K39 ["Retry"]
      103 NAMECALL                         R20 R3 K13 ["getText"]
      105 CALL                             R20 3 1
      106 SETTABLEKS                       R20 R19 K26 ["Text"]
      108 CALL                             R17 2 1
      109 SETTABLEKS                       R17 R16 K17 ["Footer"]
      111 DUPTABLE                         R17 K41 [{"Icon", "Name", "Fail", "Message"}]
      112 GETUPVAL                         R18 4
      113 GETTABLEKS                       R18 R18 K16 ["createElement"]
      115 LOADK                            R19 K42 ["ImageLabel"]
      116 DUPTABLE                         R20 K48 [{["LayoutOrder"] = 1, ["Size"], ["Image"], ["BorderSizePixel"] = 0}]
      117 GETIMPORT                        R21 K36 [UDim2.fromOffset]
      119 LOADN                            R22 150
      120 LOADN                            R23 150
      121 CALL                             R21 2 1
      122 SETTABLEKS                       R21 R20 K22 ["Size"]
      124 GETTABLEKS                       R22 R0 K49 ["state"]
      126 GETTABLEKS                       R22 R22 K50 ["assetFetchStatus"]
      128 GETIMPORT                        R23 K54 [Enum.AssetFetchStatus.Success]
      130 JUMPIFNOTEQ                      R22 R23 ; [+4]
      132 GETTABLEKS                       R21 R0 K55 ["thumbnailUrl"]
      134 JUMPIF                           R21 ; [+4]
      135 GETTABLEKS                       R21 R2 K56 ["icons"]
      137 GETTABLEKS                       R21 R21 K57 ["thumbnailPlaceHolder"]
      139 SETTABLEKS                       R21 R20 K45 ["Image"]
      141 CALL                             R18 2 1
      142 SETTABLEKS                       R18 R17 K40 ["Icon"]
      144 GETUPVAL                         R18 4
      145 GETTABLEKS                       R18 R18 K16 ["createElement"]
      147 LOADK                            R19 K58 ["TextLabel"]
      148 DUPTABLE                         R20 K68 [{["LayoutOrder"] = 2, ["Text"], ["Size"], ["AutomaticSize"], ["TextWrapped"] = True, ["TextSize"] = 20, ["BackgroundTransparency"] = 1, ["TextColor3"], ["Font"]}]
      149 SETTABLEKS                       R6 R20 K26 ["Text"]
      151 GETIMPORT                        R21 K34 [UDim2.fromScale]
      153 LOADN                            R22 1
      154 LOADN                            R23 0
      155 CALL                             R21 2 1
      156 SETTABLEKS                       R21 R20 K22 ["Size"]
      158 GETIMPORT                        R21 K70 [Enum.AutomaticSize.Y]
      160 SETTABLEKS                       R21 R20 K60 ["AutomaticSize"]
      162 GETTABLEKS                       R21 R2 K71 ["header"]
      164 GETTABLEKS                       R21 R21 K72 ["text"]
      166 SETTABLEKS                       R21 R20 K66 ["TextColor3"]
      168 GETTABLEKS                       R21 R2 K71 ["header"]
      170 GETTABLEKS                       R21 R21 K73 ["font"]
      172 SETTABLEKS                       R21 R20 K67 ["Font"]
      174 CALL                             R18 2 1
      175 SETTABLEKS                       R18 R17 K5 ["Name"]
      177 GETUPVAL                         R18 4
      178 GETTABLEKS                       R18 R18 K16 ["createElement"]
      180 LOADK                            R19 K58 ["TextLabel"]
      181 DUPTABLE                         R20 K76 [{["LayoutOrder"] = 3, ["Text"], ["Size"], ["AutomaticSize"], ["TextWrapped"] = True, ["TextSize"] = 24, ["BackgroundTransparency"] = 1, ["TextColor3"], ["Font"]}]
      182 SETTABLEKS                       R11 R20 K26 ["Text"]
      184 GETIMPORT                        R21 K34 [UDim2.fromScale]
      186 LOADN                            R22 1
      187 LOADN                            R23 0
      188 CALL                             R21 2 1
      189 SETTABLEKS                       R21 R20 K22 ["Size"]
      191 GETIMPORT                        R21 K70 [Enum.AutomaticSize.Y]
      193 SETTABLEKS                       R21 R20 K60 ["AutomaticSize"]
      195 GETTABLEKS                       R21 R2 K77 ["failText"]
      197 GETTABLEKS                       R21 R21 K72 ["text"]
      199 SETTABLEKS                       R21 R20 K66 ["TextColor3"]
      201 GETTABLEKS                       R21 R2 K77 ["failText"]
      203 GETTABLEKS                       R21 R21 K73 ["font"]
      205 SETTABLEKS                       R21 R20 K67 ["Font"]
      207 CALL                             R18 2 1
      208 SETTABLEKS                       R18 R17 K12 ["Fail"]
      210 MOVE                             R18 R12
      211 JUMPIFNOT                        R18 ; [+33]
      212 GETUPVAL                         R18 4
      213 GETTABLEKS                       R18 R18 K16 ["createElement"]
      215 LOADK                            R19 K58 ["TextLabel"]
      216 DUPTABLE                         R20 K80 [{["LayoutOrder"] = 4, ["Text"], ["Size"], ["AutomaticSize"], ["TextWrapped"] = True, ["TextSize"] = 18, ["BackgroundTransparency"] = 1, ["TextColor3"], ["Font"]}]
      217 GETTABLEKS                       R21 R1 K15 ["Message"]
      219 SETTABLEKS                       R21 R20 K26 ["Text"]
      221 GETIMPORT                        R21 K34 [UDim2.fromScale]
      223 LOADN                            R22 1
      224 LOADN                            R23 0
      225 CALL                             R21 2 1
      226 SETTABLEKS                       R21 R20 K22 ["Size"]
      228 GETIMPORT                        R21 K70 [Enum.AutomaticSize.Y]
      230 SETTABLEKS                       R21 R20 K60 ["AutomaticSize"]
      232 GETTABLEKS                       R21 R2 K77 ["failText"]
      234 GETTABLEKS                       R21 R21 K72 ["text"]
      236 SETTABLEKS                       R21 R20 K66 ["TextColor3"]
      238 GETTABLEKS                       R21 R2 K77 ["failText"]
      240 GETTABLEKS                       R21 R21 K73 ["font"]
      242 SETTABLEKS                       R21 R20 K67 ["Font"]
      244 CALL                             R18 2 1
      245 SETTABLEKS                       R18 R17 K15 ["Message"]
      247 CALL                             R14 3 -1
      248 RETURN                           R14 -1

PROTO_10:
        0 GETTABLEKS                       R2 R0 K0 ["PublishedPlace"]
        2 GETTABLEKS                       R2 R2 K1 ["publishInfo"]
        4 GETTABLEKS                       R3 R0 K2 ["GroupsHavePermission"]
        6 GETTABLEKS                       R3 R3 K3 ["groupInfo"]
        8 GETTABLEKS                       R3 R3 K4 ["ownedGroups"]
       10 DUPTABLE                         R4 K13 [{"Id", "Name", "ParentGameName", "ParentGameId", "Settings", "IsPublishing", "Message", "OwnedGroups"}]
       11 GETTABLEKS                       R5 R2 K14 ["id"]
       13 SETTABLEKS                       R5 R4 K5 ["Id"]
       15 GETTABLEKS                       R5 R2 K15 ["name"]
       17 SETTABLEKS                       R5 R4 K6 ["Name"]
       19 GETTABLEKS                       R5 R2 K16 ["parentGameName"]
       21 SETTABLEKS                       R5 R4 K7 ["ParentGameName"]
       23 GETTABLEKS                       R5 R2 K17 ["parentGameId"]
       25 SETTABLEKS                       R5 R4 K8 ["ParentGameId"]
       27 GETTABLEKS                       R5 R2 K18 ["settings"]
       29 SETTABLEKS                       R5 R4 K9 ["Settings"]
       31 GETTABLEKS                       R5 R0 K0 ["PublishedPlace"]
       33 GETTABLEKS                       R5 R5 K19 ["isPublishing"]
       35 SETTABLEKS                       R5 R4 K10 ["IsPublishing"]
       37 GETTABLEKS                       R5 R2 K20 ["message"]
       39 SETTABLEKS                       R5 R4 K11 ["Message"]
       41 SETTABLEKS                       R3 R4 K12 ["OwnedGroups"]
       43 RETURN                           R4 1

PROTO_11:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 DUPTABLE                         R5 K3 [{"id", "name", "parentGameName"}]
        3 SETTABLEKS                       R0 R5 K0 ["id"]
        5 SETTABLEKS                       R1 R5 K1 ["name"]
        7 SETTABLEKS                       R2 R5 K2 ["parentGameName"]
        9 CALL                             R4 1 -1
       10 CALL                             R3 -1 0
       11 GETUPVAL                         R3 0
       12 GETUPVAL                         R4 2
       13 GETUPVAL                         R5 3
       14 GETTABLEKS                       R5 R5 K4 ["SCREENS"]
       16 GETTABLEKS                       R5 R5 K5 ["PUBLISH_SUCCESSFUL"]
       18 CALL                             R4 1 -1
       19 CALL                             R3 -1 0
       20 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_13:
        0 DUPTABLE                         R1 K2 [{"OpenPublishSuccessfulPage", "dispatchSetIsPublishing"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 SETTABLEKS                       R2 R1 K0 ["OpenPublishSuccessfulPage"]
        8 NEWCLOSURE                       R2 P1
        9 CAPTURE                          VAL R0
       10 CAPTURE                          UPVAL U3
       11 SETTABLEKS                       R2 R1 K1 ["dispatchSetIsPublishing"]
       13 RETURN                           R1 1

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
       18 GETTABLEKS                       R3 R0 K7 ["Src"]
       20 GETTABLEKS                       R3 R3 K8 ["Flags"]
       22 GETTABLEKS                       R3 R3 K9 ["getFFlagSTUDIOPLAT45990FixCompactPublishLayout"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K5 ["Packages"]
       29 GETTABLEKS                       R4 R4 K10 ["RoactRodux"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K4 [require]
       34 GETTABLEKS                       R5 R0 K5 ["Packages"]
       36 GETTABLEKS                       R5 R5 K11 ["Framework"]
       38 CALL                             R4 1 1
       39 GETTABLEKS                       R5 R4 K12 ["ContextServices"]
       41 GETTABLEKS                       R6 R5 K13 ["withContext"]
       43 GETTABLEKS                       R7 R4 K14 ["RobloxAPI"]
       45 GETTABLEKS                       R8 R7 K15 ["new"]
       47 CALL                             R8 0 1
       48 GETIMPORT                        R9 K4 [require]
       50 GETTABLEKS                       R10 R0 K7 ["Src"]
       52 GETTABLEKS                       R10 R10 K16 ["Actions"]
       54 GETTABLEKS                       R10 R10 K17 ["SetPublishInfo"]
       56 CALL                             R9 1 1
       57 GETIMPORT                        R10 K4 [require]
       59 GETTABLEKS                       R11 R0 K7 ["Src"]
       61 GETTABLEKS                       R11 R11 K16 ["Actions"]
       63 GETTABLEKS                       R11 R11 K18 ["SetScreen"]
       65 CALL                             R10 1 1
       66 GETIMPORT                        R11 K4 [require]
       68 GETTABLEKS                       R12 R0 K7 ["Src"]
       70 GETTABLEKS                       R12 R12 K16 ["Actions"]
       72 GETTABLEKS                       R12 R12 K19 ["SetIsPublishing"]
       74 CALL                             R11 1 1
       75 GETIMPORT                        R12 K4 [require]
       77 GETTABLEKS                       R13 R0 K7 ["Src"]
       79 GETTABLEKS                       R13 R13 K20 ["Resources"]
       81 GETTABLEKS                       R13 R13 K21 ["Constants"]
       83 CALL                             R12 1 1
       84 GETIMPORT                        R13 K4 [require]
       86 GETTABLEKS                       R14 R0 K7 ["Src"]
       88 GETTABLEKS                       R14 R14 K22 ["Components"]
       90 GETTABLEKS                       R14 R14 K23 ["StatusScreen"]
       92 CALL                             R13 1 1
       93 GETTABLEKS                       R14 R4 K24 ["Util"]
       95 GETTABLEKS                       R15 R14 K25 ["StyleModifier"]
       97 GETTABLEKS                       R16 R4 K26 ["UI"]
       99 GETTABLEKS                       R17 R16 K27 ["Button"]
      101 GETIMPORT                        R18 K4 [require]
      103 GETTABLEKS                       R19 R0 K7 ["Src"]
      105 GETTABLEKS                       R19 R19 K28 ["Network"]
      107 GETTABLEKS                       R19 R19 K29 ["Requests"]
      109 GETTABLEKS                       R19 R19 K30 ["SettingsImpl"]
      111 CALL                             R18 1 1
      112 GETIMPORT                        R19 K32 [game]
      114 LOADK                            R21 K33 ["StudioPublishService"]
      115 NAMECALL                         R19 R19 K34 ["GetService"]
      117 CALL                             R19 2 1
      118 GETIMPORT                        R20 K32 [game]
      120 LOADK                            R22 K35 ["ContentProvider"]
      121 NAMECALL                         R20 R20 K34 ["GetService"]
      123 CALL                             R20 2 1
      124 GETTABLEKS                       R21 R1 K36 ["PureComponent"]
      126 LOADK                            R23 K37 ["ScreenPublishFail"]
      127 NAMECALL                         R21 R21 K38 ["extend"]
      129 CALL                             R21 2 1
      130 DUPCLOSURE                       R22 K39 [PROTO_0]
      131 SETTABLEKS                       R22 R21 K40 ["init"]
      133 DUPCLOSURE                       R22 K41 [PROTO_4]
      134 CAPTURE                          VAL R20
      135 CAPTURE                          VAL R19
      136 SETTABLEKS                       R22 R21 K42 ["didMount"]
      138 DUPCLOSURE                       R22 K43 [PROTO_5]
      139 SETTABLEKS                       R22 R21 K44 ["willUnmount"]
      141 DUPCLOSURE                       R22 K45 [PROTO_7]
      142 CAPTURE                          VAL R8
      143 CAPTURE                          VAL R18
      144 CAPTURE                          VAL R19
      145 CAPTURE                          VAL R1
      146 CAPTURE                          VAL R17
      147 CAPTURE                          VAL R15
      148 SETTABLEKS                       R22 R21 K46 ["renderLegacy"]
      150 DUPCLOSURE                       R22 K47 [PROTO_9]
      151 CAPTURE                          VAL R2
      152 CAPTURE                          VAL R8
      153 CAPTURE                          VAL R18
      154 CAPTURE                          VAL R19
      155 CAPTURE                          VAL R1
      156 CAPTURE                          VAL R13
      157 CAPTURE                          VAL R17
      158 CAPTURE                          VAL R15
      159 SETTABLEKS                       R22 R21 K48 ["render"]
      161 MOVE                             R22 R6
      162 DUPTABLE                         R23 K52 [{"Stylizer", "Localization", "API"}]
      163 GETTABLEKS                       R24 R5 K49 ["Stylizer"]
      165 SETTABLEKS                       R24 R23 K49 ["Stylizer"]
      167 GETTABLEKS                       R24 R5 K50 ["Localization"]
      169 SETTABLEKS                       R24 R23 K50 ["Localization"]
      171 GETTABLEKS                       R24 R5 K51 ["API"]
      173 SETTABLEKS                       R24 R23 K51 ["API"]
      175 CALL                             R22 1 1
      176 MOVE                             R23 R21
      177 CALL                             R22 1 1
      178 MOVE                             R21 R22
      179 DUPCLOSURE                       R22 K53 [PROTO_10]
      180 DUPCLOSURE                       R23 K54 [PROTO_13]
      181 CAPTURE                          VAL R9
      182 CAPTURE                          VAL R10
      183 CAPTURE                          VAL R12
      184 CAPTURE                          VAL R11
      185 GETTABLEKS                       R24 R3 K55 ["connect"]
      187 MOVE                             R25 R22
      188 MOVE                             R26 R23
      189 CALL                             R24 2 1
      190 MOVE                             R25 R21
      191 CALL                             R24 1 -1
      192 RETURN                           R24 -1
