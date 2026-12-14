PROTO_0:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"selected"}]
        2 SETTABLEKS                       R0 R3 K0 ["selected"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["ChangedOptInLocations"]
        5 JUMPIFNOT                        R1 ; [+7]
        6 GETUPVAL                         R3 1
        7 GETTABLE                         R2 R1 R3
        8 JUMPIFEQKNIL                     R2 ; [+4]
       10 GETUPVAL                         R3 1
       11 GETTABLE                         R2 R1 R3
       12 RETURN                           R2 1
       13 LOADB                            R2 0
       14 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K4 [{[1] = False, ["bottomText"] = ""}]
        2 NAMECALL                         R0 R0 K5 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["props"]
        3 GETTABLEKS                       R4 R3 K1 ["Localization"]
        5 GETTABLEKS                       R5 R3 K2 ["Changed"]
        7 JUMPIFEQKS                       R0 K3 ["Submit"] ; [+2]
        9 LOADB                            R6 0 +1
       10 LOADB                            R6 1
       11 JUMPIFNOT                        R6 ; [+63]
       12 NEWTABLE                         R7 2 0
       14 GETUPVAL                         R8 1
       15 GETUPVAL                         R9 2
       16 SETTABLE                         R9 R7 R8
       17 GETUPVAL                         R8 3
       18 LOADB                            R9 1
       19 SETTABLE                         R9 R7 R8
       20 GETUPVAL                         R8 4
       21 GETUPVAL                         R9 5
       22 GETUPVAL                         R10 6
       23 GETUPVAL                         R11 7
       24 MOVE                             R12 R7
       25 CALL                             R8 4 0
       26 JUMPIFNOTEQ                      R1 R2 ; [+35]
       28 GETUPVAL                         R8 0
       29 DUPTABLE                         R10 K8 [{["showEmailDialog"] = False, ["bottomText"] = ""}]
       30 NAMECALL                         R8 R8 K9 ["setState"]
       32 CALL                             R8 2 0
       33 GETTABLEKS                       R8 R3 K10 ["OnCreateNewGame"]
       35 JUMPIFNOT                        R8 ; [+5]
       36 GETTABLEKS                       R8 R3 K10 ["OnCreateNewGame"]
       38 GETTABLEKS                       R9 R5 K11 ["teamCreateEnabled"]
       40 CALL                             R8 1 0
       41 GETTABLEKS                       R8 R3 K12 ["dispatchSetIsPublishing"]
       43 LOADB                            R9 1
       44 CALL                             R8 1 0
       45 GETUPVAL                         R8 8
       46 GETTABLEKS                       R8 R8 K13 ["saveAll"]
       48 MOVE                             R9 R5
       49 MOVE                             R10 R4
       50 GETTABLEKS                       R11 R3 K14 ["API"]
       52 NAMECALL                         R11 R11 K15 ["get"]
       54 CALL                             R11 1 1
       55 MOVE                             R12 R1
       56 GETTABLEKS                       R13 R3 K16 ["IsPublish"]
       58 GETTABLEKS                       R14 R3 K17 ["OwnedGroups"]
       60 CALL                             R8 6 0
       61 RETURN                           R0 0
       62 GETUPVAL                         R8 0
       63 DUPTABLE                         R10 K18 [{"bottomText"}]
       64 GETUPVAL                         R13 1
       65 LOADK                            R14 K19 ["ErrorEmailNotEqual"]
       66 NAMECALL                         R11 R4 K20 ["getText"]
       68 CALL                             R11 3 1
       69 SETTABLEKS                       R11 R10 K6 ["bottomText"]
       71 NAMECALL                         R8 R8 K9 ["setState"]
       73 CALL                             R8 2 0
       74 RETURN                           R0 0
       75 GETUPVAL                         R7 0
       76 DUPTABLE                         R9 K8 [{["showEmailDialog"] = False, ["bottomText"] = ""}]
       77 NAMECALL                         R7 R7 K9 ["setState"]
       79 CALL                             R7 2 0
       80 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isFirstPublish"]
        3 GETTABLEKS                       R2 R0 K1 ["props"]
        5 GETTABLEKS                       R2 R2 K2 ["IsPublish"]
        7 GETIMPORT                        R3 K4 [game]
        9 GETTABLEKS                       R3 R3 K5 ["GameId"]
       11 CALL                             R1 2 1
       12 SETTABLEKS                       R1 R0 K0 ["isFirstPublish"]
       14 DUPTABLE                         R1 K12 [{["selected"] = 1, ["showEmailDialog"] = False, ["bottomText"] = ""}]
       15 SETTABLEKS                       R1 R0 K13 ["state"]
       17 LOADNIL                          R1
       18 SETTABLEKS                       R1 R0 K14 ["finishedConnection"]
       20 NEWCLOSURE                       R1 P0
       21 CAPTURE                          VAL R0
       22 SETTABLEKS                       R1 R0 K15 ["changeSelection"]
       24 GETUPVAL                         R1 1
       25 GETTABLEKS                       R1 R1 K16 ["createRef"]
       27 CALL                             R1 0 1
       28 SETTABLEKS                       R1 R0 K17 ["scrollingFrameRef"]
       30 NEWCLOSURE                       R1 P1
       31 CAPTURE                          VAL R0
       32 CAPTURE                          UPVAL U2
       33 SETTABLEKS                       R1 R0 K18 ["shouldShowEmailDialog"]
       35 NEWCLOSURE                       R1 P2
       36 CAPTURE                          VAL R0
       37 SETTABLEKS                       R1 R0 K19 ["closeEmailDialog"]
       39 NEWCLOSURE                       R1 P3
       40 CAPTURE                          VAL R0
       41 CAPTURE                          UPVAL U3
       42 CAPTURE                          UPVAL U2
       43 CAPTURE                          UPVAL U4
       44 CAPTURE                          UPVAL U5
       45 CAPTURE                          UPVAL U6
       46 CAPTURE                          UPVAL U7
       47 CAPTURE                          UPVAL U8
       48 CAPTURE                          UPVAL U9
       49 SETTABLEKS                       R1 R0 K20 ["onEmailDialogButtonPressed"]
       51 RETURN                           R0 0

PROTO_5:
        0 JUMPIFNOT                        R0 ; [+22]
        1 JUMPIFEQKN                       R1 K0 [0] ; [+21]
        3 GETUPVAL                         R2 0
        4 CALL                             R2 0 1
        5 JUMPIFNOT                        R2 ; [+5]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["isFirstPublish"]
        9 JUMPIFNOT                        R2 ; [+1]
       10 RETURN                           R0 0
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K2 ["props"]
       14 GETTABLEKS                       R2 R2 K3 ["OpenPublishSuccessfulPage"]
       16 GETUPVAL                         R3 1
       17 GETTABLEKS                       R3 R3 K2 ["props"]
       19 GETTABLEKS                       R3 R3 K4 ["Changed"]
       21 CALL                             R2 1 0
       22 RETURN                           R0 0
       23 GETUPVAL                         R2 1
       24 GETTABLEKS                       R2 R2 K2 ["props"]
       26 GETTABLEKS                       R2 R2 K5 ["OpenPublishFailPage"]
       28 GETUPVAL                         R3 1
       29 GETTABLEKS                       R3 R3 K2 ["props"]
       31 GETTABLEKS                       R3 R3 K4 ["Changed"]
       33 CALL                             R2 1 0
       34 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["GamePublishFinished"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 NAMECALL                         R1 R1 K1 ["connect"]
        8 CALL                             R1 2 1
        9 SETTABLEKS                       R1 R0 K2 ["finishedConnection"]
       11 GETTABLEKS                       R1 R0 K3 ["props"]
       13 GETTABLEKS                       R1 R1 K4 ["DispatchLoadGroups"]
       15 GETTABLEKS                       R2 R0 K3 ["props"]
       17 GETTABLEKS                       R2 R2 K5 ["IsPublish"]
       19 CALL                             R1 1 0
       20 GETTABLEKS                       R1 R0 K3 ["props"]
       22 GETTABLEKS                       R1 R1 K6 ["DispatchDataSharingDefault"]
       24 CALL                             R1 0 0
       25 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["finishedConnection"]
        2 JUMPIFNOT                        R1 ; [+5]
        3 GETTABLEKS                       R1 R0 K0 ["finishedConnection"]
        5 NAMECALL                         R1 R1 K1 ["disconnect"]
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onEmailDialogButtonPressed"]
        3 LOADK                            R2 K1 ["Submit"]
        4 GETTABLEN                        R3 R0 1
        5 GETTABLEN                        R4 R0 2
        6 CALL                             R1 3 0
        7 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["closeEmailDialog"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+11]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["shouldShowEmailDialog"]
        6 CALL                             R0 0 1
        7 JUMPIFNOT                        R0 ; [+6]
        8 GETUPVAL                         R0 1
        9 DUPTABLE                         R2 K3 [{["showEmailDialog"] = True}]
       10 NAMECALL                         R0 R0 K4 ["setState"]
       12 CALL                             R0 2 0
       13 RETURN                           R0 0
       14 GETUPVAL                         R0 0
       15 CALL                             R0 0 1
       16 JUMPIFNOT                        R0 ; [+14]
       17 NEWTABLE                         R0 2 0
       19 GETUPVAL                         R1 2
       20 GETUPVAL                         R2 3
       21 SETTABLE                         R2 R0 R1
       22 GETUPVAL                         R1 4
       23 LOADB                            R2 0
       24 SETTABLE                         R2 R0 R1
       25 GETUPVAL                         R1 5
       26 GETUPVAL                         R2 6
       27 GETUPVAL                         R3 7
       28 GETUPVAL                         R4 8
       29 MOVE                             R5 R0
       30 CALL                             R1 4 0
       31 GETUPVAL                         R0 9
       32 GETTABLEKS                       R0 R0 K5 ["OnCreateNewGame"]
       34 JUMPIFNOT                        R0 ; [+7]
       35 GETUPVAL                         R0 9
       36 GETTABLEKS                       R0 R0 K5 ["OnCreateNewGame"]
       38 GETUPVAL                         R1 10
       39 GETTABLEKS                       R1 R1 K6 ["teamCreateEnabled"]
       41 CALL                             R0 1 0
       42 GETUPVAL                         R0 11
       43 LOADB                            R1 1
       44 CALL                             R0 1 0
       45 GETUPVAL                         R0 12
       46 GETTABLEKS                       R0 R0 K7 ["saveAll"]
       48 GETUPVAL                         R1 10
       49 GETUPVAL                         R2 13
       50 GETUPVAL                         R3 14
       51 LOADNIL                          R4
       52 GETUPVAL                         R5 15
       53 GETUPVAL                         R6 9
       54 GETTABLEKS                       R6 R6 K8 ["OwnedGroups"]
       56 CALL                             R0 6 0
       57 RETURN                           R0 0

PROTO_11:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["API"]
        8 NAMECALL                         R4 R4 K4 ["get"]
       10 CALL                             R4 1 1
       11 GETTABLEKS                       R5 R1 K5 ["OnClose"]
       13 GETTABLEKS                       R6 R1 K6 ["ReadyToSave"]
       15 GETTABLEKS                       R7 R1 K7 ["IsPublishing"]
       17 GETTABLEKS                       R8 R1 K8 ["Changed"]
       19 GETTABLEKS                       R9 R1 K9 ["IsPublish"]
       21 GETTABLEKS                       R10 R1 K10 ["dispatchSetIsPublishing"]
       23 GETTABLEKS                       R11 R0 K11 ["state"]
       25 GETTABLEKS                       R11 R11 K12 ["selected"]
       27 GETUPVAL                         R13 0
       28 CALL                             R13 0 1
       29 JUMPIFNOT                        R13 ; [+2]
       30 LOADN                            R12 0
       31 JUMP                             ; [+2]
       32 GETTABLEKS                       R12 R2 K13 ["MENU_BAR_WIDTH"]
       34 GETUPVAL                         R13 1
       35 CALL                             R13 0 1
       36 JUMPIFNOT                        R13 ; [+11]
       37 GETTABLEKS                       R13 R0 K14 ["isFirstPublish"]
       39 JUMPIFNOT                        R13 ; [+8]
       40 JUMPIFNOT                        R7 ; [+7]
       41 GETUPVAL                         R13 2
       42 GETTABLEKS                       R13 R13 K15 ["createElement"]
       44 GETUPVAL                         R14 3
       45 DUPTABLE                         R15 K18 [{["WaitForPublish"] = True}]
       46 CALL                             R13 2 -1
       47 RETURN                           R13 -1
       48 LOADNIL                          R13
       49 GETUPVAL                         R14 1
       50 CALL                             R14 0 1
       51 JUMPIFNOT                        R14 ; [+5]
       52 GETTABLEKS                       R14 R0 K14 ["isFirstPublish"]
       54 JUMPIFNOT                        R14 ; [+2]
       55 LOADK                            R13 K19 ["Next"]
       56 JUMP                             ; [+4]
       57 JUMPIFNOT                        R9 ; [+2]
       58 LOADK                            R13 K20 ["Create"]
       59 JUMP                             ; [+1]
       60 LOADK                            R13 K21 ["Save"]
       61 GETUPVAL                         R15 4
       62 JUMPIFNOT                        R15 ; [+2]
       63 LOADK                            R14 K22 ["UpdateExistingExperience"]
       64 JUMP                             ; [+1]
       65 LOADK                            R14 K23 ["UpdateExistingGame"]
       66 LOADNIL                          R15
       67 GETUPVAL                         R16 5
       68 JUMPIFNOT                        R16 ; [+109]
       69 GETTABLEKS                       R16 R0 K11 ["state"]
       71 GETTABLEKS                       R16 R16 K24 ["showEmailDialog"]
       73 JUMPIFNOT                        R16 ; [+220]
       74 GETUPVAL                         R18 6
       75 LOADK                            R19 K25 ["EmailDialogHeader"]
       76 NAMECALL                         R16 R3 K26 ["getText"]
       78 CALL                             R16 3 1
       79 GETUPVAL                         R17 2
       80 GETTABLEKS                       R17 R17 K15 ["createElement"]
       82 GETUPVAL                         R18 7
       83 DUPTABLE                         R19 K37 [{"uri", "windowTitle", "title", "description", "width", "inputs", "submitText", "cancelText", "onSubmit", "onCancel"}]
       84 GETUPVAL                         R20 8
       85 GETTABLEKS                       R20 R20 K38 ["join"]
       87 GETTABLEKS                       R21 R1 K39 ["Plugin"]
       89 NAMECALL                         R21 R21 K4 ["get"]
       91 CALL                             R21 1 1
       92 NAMECALL                         R21 R21 K40 ["GetUri"]
       94 CALL                             R21 1 1
       95 DUPTABLE                         R22 K45 [{["Category"] = "Widget", ["ItemId"] = "Dialog/EmailInput"}]
       96 CALL                             R20 2 1
       97 SETTABLEKS                       R20 R19 K27 ["uri"]
       99 SETTABLEKS                       R16 R19 K28 ["windowTitle"]
      101 SETTABLEKS                       R16 R19 K29 ["title"]
      103 GETUPVAL                         R23 6
      104 LOADK                            R24 K46 ["EmailDialogBody"]
      105 NAMECALL                         R21 R3 K26 ["getText"]
      107 CALL                             R21 3 1
      108 LOADK                            R22 K47 ["\n\n"]
      109 GETUPVAL                         R25 6
      110 LOADK                            R26 K48 ["EmailDialogDescription"]
      111 NAMECALL                         R23 R3 K26 ["getText"]
      113 CALL                             R23 3 1
      114 CONCAT                           R20 R21 R23
      115 SETTABLEKS                       R20 R19 K30 ["description"]
      117 GETTABLEKS                       R20 R2 K49 ["emailDialog"]
      119 GETTABLEKS                       R20 R20 K50 ["Size"]
      121 GETTABLEKS                       R20 R20 K51 ["X"]
      123 SETTABLEKS                       R20 R19 K31 ["width"]
      125 NEWTABLE                         R20 0 2
      127 DUPTABLE                         R21 K53 [{"placeholder"}]
      128 GETUPVAL                         R24 6
      129 LOADK                            R25 K54 ["EmailAddress"]
      130 NAMECALL                         R22 R3 K26 ["getText"]
      132 CALL                             R22 3 1
      133 SETTABLEKS                       R22 R21 K52 ["placeholder"]
      135 DUPTABLE                         R22 K56 [{"placeholder", "error"}]
      136 GETUPVAL                         R25 6
      137 LOADK                            R26 K57 ["ConfirmEmailAddress"]
      138 NAMECALL                         R23 R3 K26 ["getText"]
      140 CALL                             R23 3 1
      141 SETTABLEKS                       R23 R22 K52 ["placeholder"]
      143 GETTABLEKS                       R23 R0 K11 ["state"]
      145 GETTABLEKS                       R23 R23 K58 ["bottomText"]
      147 SETTABLEKS                       R23 R22 K55 ["error"]
      149 SETLIST                          R20 R21 2 [1]
      151 SETTABLEKS                       R20 R19 K32 ["inputs"]
      153 LOADK                            R22 K59 ["Button"]
      154 LOADK                            R23 K60 ["Submit"]
      155 NAMECALL                         R20 R3 K26 ["getText"]
      157 CALL                             R20 3 1
      158 SETTABLEKS                       R20 R19 K33 ["submitText"]
      160 LOADK                            R22 K59 ["Button"]
      161 LOADK                            R23 K61 ["Cancel"]
      162 NAMECALL                         R20 R3 K26 ["getText"]
      164 CALL                             R20 3 1
      165 SETTABLEKS                       R20 R19 K34 ["cancelText"]
      167 NEWCLOSURE                       R20 P0
      168 CAPTURE                          VAL R0
      169 SETTABLEKS                       R20 R19 K35 ["onSubmit"]
      171 NEWCLOSURE                       R20 P1
      172 CAPTURE                          VAL R0
      173 SETTABLEKS                       R20 R19 K36 ["onCancel"]
      175 CALL                             R17 2 1
      176 MOVE                             R15 R17
      177 JUMP                             ; [+116]
      178 GETUPVAL                         R16 2
      179 GETTABLEKS                       R16 R16 K15 ["createElement"]
      181 GETUPVAL                         R17 9
      182 DUPTABLE                         R18 K70 [{"Enabled", "Size", "Title", "Header", "Buttons", "Body", "Description", "TextInput", "OnClose", "OnButtonPressed"}]
      183 GETTABLEKS                       R19 R0 K11 ["state"]
      185 GETTABLEKS                       R19 R19 K24 ["showEmailDialog"]
      187 SETTABLEKS                       R19 R18 K62 ["Enabled"]
      189 GETIMPORT                        R19 K73 [Vector2.new]
      191 GETTABLEKS                       R20 R2 K49 ["emailDialog"]
      193 GETTABLEKS                       R20 R20 K50 ["Size"]
      195 GETTABLEKS                       R20 R20 K51 ["X"]
      197 GETTABLEKS                       R21 R2 K49 ["emailDialog"]
      199 GETTABLEKS                       R21 R21 K50 ["Size"]
      201 GETTABLEKS                       R21 R21 K74 ["Y"]
      203 CALL                             R19 2 1
      204 SETTABLEKS                       R19 R18 K50 ["Size"]
      206 GETUPVAL                         R21 6
      207 LOADK                            R22 K25 ["EmailDialogHeader"]
      208 NAMECALL                         R19 R3 K26 ["getText"]
      210 CALL                             R19 3 1
      211 SETTABLEKS                       R19 R18 K63 ["Title"]
      213 GETUPVAL                         R21 6
      214 LOADK                            R22 K25 ["EmailDialogHeader"]
      215 NAMECALL                         R19 R3 K26 ["getText"]
      217 CALL                             R19 3 1
      218 SETTABLEKS                       R19 R18 K64 ["Header"]
      220 NEWTABLE                         R19 0 2
      222 DUPTABLE                         R20 K77 [{["Key"] = "Submit", ["Text"]}]
      223 LOADK                            R23 K59 ["Button"]
      224 LOADK                            R24 K60 ["Submit"]
      225 NAMECALL                         R21 R3 K26 ["getText"]
      227 CALL                             R21 3 1
      228 SETTABLEKS                       R21 R20 K76 ["Text"]
      230 DUPTABLE                         R21 K78 [{["Key"] = "Cancel", ["Text"]}]
      231 LOADK                            R24 K59 ["Button"]
      232 LOADK                            R25 K61 ["Cancel"]
      233 NAMECALL                         R22 R3 K26 ["getText"]
      235 CALL                             R22 3 1
      236 SETTABLEKS                       R22 R21 K76 ["Text"]
      238 SETLIST                          R19 R20 2 [1]
      240 SETTABLEKS                       R19 R18 K65 ["Buttons"]
      242 GETUPVAL                         R21 6
      243 LOADK                            R22 K46 ["EmailDialogBody"]
      244 NAMECALL                         R19 R3 K26 ["getText"]
      246 CALL                             R19 3 1
      247 SETTABLEKS                       R19 R18 K66 ["Body"]
      249 GETUPVAL                         R21 6
      250 LOADK                            R22 K48 ["EmailDialogDescription"]
      251 NAMECALL                         R19 R3 K26 ["getText"]
      253 CALL                             R19 3 1
      254 SETTABLEKS                       R19 R18 K67 ["Description"]
      256 NEWTABLE                         R19 0 2
      258 DUPTABLE                         R20 K80 [{"PlaceholderText"}]
      259 GETUPVAL                         R23 6
      260 LOADK                            R24 K54 ["EmailAddress"]
      261 NAMECALL                         R21 R3 K26 ["getText"]
      263 CALL                             R21 3 1
      264 SETTABLEKS                       R21 R20 K79 ["PlaceholderText"]
      266 DUPTABLE                         R21 K82 [{"PlaceholderText", "BottomText"}]
      267 GETUPVAL                         R24 6
      268 LOADK                            R25 K57 ["ConfirmEmailAddress"]
      269 NAMECALL                         R22 R3 K26 ["getText"]
      271 CALL                             R22 3 1
      272 SETTABLEKS                       R22 R21 K79 ["PlaceholderText"]
      274 GETTABLEKS                       R22 R0 K11 ["state"]
      276 GETTABLEKS                       R22 R22 K58 ["bottomText"]
      278 SETTABLEKS                       R22 R21 K81 ["BottomText"]
      280 SETLIST                          R19 R20 2 [1]
      282 SETTABLEKS                       R19 R18 K68 ["TextInput"]
      284 GETTABLEKS                       R19 R0 K83 ["closeEmailDialog"]
      286 SETTABLEKS                       R19 R18 K5 ["OnClose"]
      288 GETTABLEKS                       R19 R0 K84 ["onEmailDialogButtonPressed"]
      290 SETTABLEKS                       R19 R18 K69 ["OnButtonPressed"]
      292 CALL                             R16 2 1
      293 MOVE                             R15 R16
      294 DUPTABLE                         R16 K88 [{"MenuBar", "Separator", "Footer"}]
      295 LOADN                            R18 0
      296 JUMPIFNOTLT                      R18 R12 ; [+17]
      298 GETUPVAL                         R17 2
      299 GETTABLEKS                       R17 R17 K15 ["createElement"]
      301 GETUPVAL                         R18 10
      302 DUPTABLE                         R19 K92 [{"Entries", "Selected", "SelectionChanged"}]
      303 GETUPVAL                         R20 11
      304 SETTABLEKS                       R20 R19 K89 ["Entries"]
      306 SETTABLEKS                       R11 R19 K90 ["Selected"]
      308 GETTABLEKS                       R20 R0 K93 ["changeSelection"]
      310 SETTABLEKS                       R20 R19 K91 ["SelectionChanged"]
      312 CALL                             R17 2 1
      313 JUMP                             ; [+1]
      314 LOADNIL                          R17
      315 SETTABLEKS                       R17 R16 K85 ["MenuBar"]
      317 LOADN                            R18 0
      318 JUMPIFNOTLT                      R18 R12 ; [+21]
      320 GETUPVAL                         R17 2
      321 GETTABLEKS                       R17 R17 K15 ["createElement"]
      323 GETUPVAL                         R18 12
      324 DUPTABLE                         R19 K96 [{"Position", "DominantAxis"}]
      325 GETIMPORT                        R20 K98 [UDim2.new]
      327 LOADN                            R21 0
      328 MOVE                             R22 R12
      329 LOADK                            R23 K99 [0.5]
      330 LOADN                            R24 0
      331 CALL                             R20 4 1
      332 SETTABLEKS                       R20 R19 K94 ["Position"]
      334 GETIMPORT                        R20 K102 [Enum.DominantAxis.Height]
      336 SETTABLEKS                       R20 R19 K95 ["DominantAxis"]
      338 CALL                             R17 2 1
      339 JUMP                             ; [+1]
      340 LOADNIL                          R17
      341 SETTABLEKS                       R17 R16 K86 ["Separator"]
      343 GETUPVAL                         R17 2
      344 GETTABLEKS                       R17 R17 K15 ["createElement"]
      346 GETUPVAL                         R18 13
      347 DUPTABLE                         R19 K106 [{"MainButton", "OnClose", "NextScreen", "NextScreenText", "IsPublish"}]
      348 DUPTABLE                         R20 K110 [{"Name", "Active", "OnActivated"}]
      349 SETTABLEKS                       R13 R20 K107 ["Name"]
      351 MOVE                             R21 R6
      352 JUMPIFNOT                        R21 ; [+1]
      353 NOT                              R21 R7
      354 SETTABLEKS                       R21 R20 K108 ["Active"]
      356 NEWCLOSURE                       R21 P2
      357 CAPTURE                          UPVAL U14
      358 CAPTURE                          VAL R0
      359 CAPTURE                          UPVAL U6
      360 CAPTURE                          UPVAL U15
      361 CAPTURE                          UPVAL U16
      362 CAPTURE                          UPVAL U17
      363 CAPTURE                          UPVAL U18
      364 CAPTURE                          UPVAL U19
      365 CAPTURE                          UPVAL U20
      366 CAPTURE                          VAL R1
      367 CAPTURE                          VAL R8
      368 CAPTURE                          VAL R10
      369 CAPTURE                          UPVAL U21
      370 CAPTURE                          VAL R3
      371 CAPTURE                          VAL R4
      372 CAPTURE                          VAL R9
      373 SETTABLEKS                       R21 R20 K109 ["OnActivated"]
      375 SETTABLEKS                       R20 R19 K103 ["MainButton"]
      377 SETTABLEKS                       R5 R19 K5 ["OnClose"]
      379 GETUPVAL                         R20 22
      380 GETTABLEKS                       R20 R20 K111 ["SCREENS"]
      382 GETTABLEKS                       R20 R20 K112 ["CHOOSE_GAME"]
      384 SETTABLEKS                       R20 R19 K104 ["NextScreen"]
      386 SETTABLEKS                       R14 R19 K105 ["NextScreenText"]
      388 SETTABLEKS                       R9 R19 K9 ["IsPublish"]
      390 DUPTABLE                         R20 K114 [{"EmailDialog"}]
      391 SETTABLEKS                       R15 R20 K113 ["EmailDialog"]
      393 CALL                             R17 3 1
      394 SETTABLEKS                       R17 R16 K87 ["Footer"]
      396 GETUPVAL                         R17 2
      397 GETTABLEKS                       R17 R17 K15 ["createElement"]
      399 GETUPVAL                         R18 23
      400 NEWTABLE                         R19 8 0
      402 LOADN                            R20 1
      403 SETTABLEKS                       R20 R19 K115 ["BackgroundTransparency"]
      405 GETIMPORT                        R20 K117 [UDim2.fromOffset]
      407 MOVE                             R21 R12
      408 LOADN                            R22 0
      409 CALL                             R20 2 1
      410 SETTABLEKS                       R20 R19 K94 ["Position"]
      412 GETIMPORT                        R20 K98 [UDim2.new]
      414 LOADN                            R21 1
      415 MINUS                            R22 R12
      416 LOADN                            R23 1
      417 GETTABLEKS                       R25 R2 K118 ["FOOTER_HEIGHT"]
      419 MINUS                            R24 R25
      420 CALL                             R20 4 1
      421 SETTABLEKS                       R20 R19 K50 ["Size"]
      423 GETUPVAL                         R21 24
      424 CALL                             R21 0 1
      425 JUMPIFNOT                        R21 ; [+4]
      426 GETIMPORT                        R20 K98 [UDim2.new]
      428 CALL                             R20 0 1
      429 JUMP                             ; [+7]
      430 GETIMPORT                        R20 K98 [UDim2.new]
      432 LOADN                            R21 1
      433 MINUS                            R22 R12
      434 LOADN                            R23 0
      435 LOADN                            R24 0
      436 CALL                             R20 4 1
      437 SETTABLEKS                       R20 R19 K119 ["CanvasSize"]
      439 GETIMPORT                        R20 K121 [Enum.AutomaticSize.Y]
      441 SETTABLEKS                       R20 R19 K122 ["AutomaticCanvasSize"]
      443 GETUPVAL                         R20 2
      444 GETTABLEKS                       R20 R20 K123 ["Ref"]
      446 GETTABLEKS                       R21 R0 K124 ["scrollingFrameRef"]
      448 SETTABLE                         R21 R19 R20
      449 NEWTABLE                         R20 0 1
      451 GETUPVAL                         R21 2
      452 GETTABLEKS                       R21 R21 K15 ["createElement"]
      454 GETUPVAL                         R22 25
      455 DUPTABLE                         R23 K125 [{"IsPublish"}]
      456 SETTABLEKS                       R9 R23 K9 ["IsPublish"]
      458 CALL                             R21 2 -1
      459 SETLIST                          R20 R21 -1 [1]
      461 CALL                             R17 3 1
      462 SETTABLEKS                       R17 R16 K126 ["Page"]
      464 GETUPVAL                         R17 2
      465 GETTABLEKS                       R17 R17 K15 ["createElement"]
      467 LOADK                            R18 K127 ["Frame"]
      468 DUPTABLE                         R19 K129 [{"Size", "BackgroundColor3"}]
      469 GETIMPORT                        R20 K131 [UDim2.fromScale]
      471 LOADN                            R21 1
      472 LOADN                            R22 1
      473 CALL                             R20 2 1
      474 SETTABLEKS                       R20 R19 K50 ["Size"]
      476 GETTABLEKS                       R20 R2 K132 ["backgroundColor"]
      478 SETTABLEKS                       R20 R19 K128 ["BackgroundColor3"]
      480 MOVE                             R20 R16
      481 CALL                             R17 3 -1
      482 RETURN                           R17 -1

PROTO_12:
        0 GETTABLEKS                       R2 R0 K0 ["NewGameSettings"]
        2 GETTABLEKS                       R3 R0 K1 ["GroupsHavePermission"]
        4 GETTABLEKS                       R3 R3 K2 ["groupInfo"]
        6 GETTABLEKS                       R3 R3 K3 ["ownedGroups"]
        8 DUPTABLE                         R4 K9 [{"Changed", "ReadyToSave", "IsPublishing", "ChangedOptInLocations", "OwnedGroups"}]
        9 GETTABLEKS                       R5 R2 K10 ["changed"]
       11 SETTABLEKS                       R5 R4 K4 ["Changed"]
       13 GETIMPORT                        R6 K12 [next]
       15 GETTABLEKS                       R7 R2 K13 ["errors"]
       17 CALL                             R6 1 1
       18 JUMPIFEQKNIL                     R6 ; [+2]
       20 LOADB                            R5 0 +1
       21 LOADB                            R5 1
       22 SETTABLEKS                       R5 R4 K5 ["ReadyToSave"]
       24 GETTABLEKS                       R5 R0 K14 ["PublishedPlace"]
       26 GETTABLEKS                       R5 R5 K15 ["isPublishing"]
       28 SETTABLEKS                       R5 R4 K6 ["IsPublishing"]
       30 GETTABLEKS                       R5 R2 K10 ["changed"]
       32 GETTABLEKS                       R5 R5 K16 ["OptInLocations"]
       34 SETTABLEKS                       R5 R4 K7 ["ChangedOptInLocations"]
       36 SETTABLEKS                       R3 R4 K8 ["OwnedGroups"]
       38 RETURN                           R4 1

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 DUPTABLE                         R3 K3 [{"id", "name", "parentGameName"}]
        3 GETIMPORT                        R4 K5 [game]
        5 GETTABLEKS                       R4 R4 K6 ["GameId"]
        7 SETTABLEKS                       R4 R3 K0 ["id"]
        9 GETTABLEKS                       R4 R0 K1 ["name"]
       11 SETTABLEKS                       R4 R3 K1 ["name"]
       13 GETTABLEKS                       R4 R0 K1 ["name"]
       15 SETTABLEKS                       R4 R3 K2 ["parentGameName"]
       17 CALL                             R2 1 -1
       18 CALL                             R1 -1 0
       19 GETUPVAL                         R1 0
       20 GETUPVAL                         R2 2
       21 GETUPVAL                         R3 3
       22 GETTABLEKS                       R3 R3 K7 ["SCREENS"]
       24 GETTABLEKS                       R3 R3 K8 ["PUBLISH_SUCCESSFUL"]
       26 CALL                             R2 1 -1
       27 CALL                             R1 -1 0
       28 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 DUPTABLE                         R3 K8 [{[1], ["name"], ["parentGameName"], ["parentGameId"] = 0, ["settings"], ["failed"] = True}]
        3 GETIMPORT                        R4 K10 [game]
        5 GETTABLEKS                       R4 R4 K11 ["GameId"]
        7 SETTABLEKS                       R4 R3 K0 ["id"]
        9 GETTABLEKS                       R4 R0 K1 ["name"]
       11 SETTABLEKS                       R4 R3 K1 ["name"]
       13 GETTABLEKS                       R4 R0 K1 ["name"]
       15 SETTABLEKS                       R4 R3 K2 ["parentGameName"]
       17 SETTABLEKS                       R0 R3 K5 ["settings"]
       19 CALL                             R2 1 -1
       20 CALL                             R1 -1 0
       21 GETUPVAL                         R1 0
       22 GETUPVAL                         R2 2
       23 GETUPVAL                         R3 3
       24 GETTABLEKS                       R3 R3 K12 ["SCREENS"]
       26 GETTABLEKS                       R3 R3 K13 ["PUBLISH_FAIL"]
       28 CALL                             R2 1 -1
       29 CALL                             R1 -1 0
       30 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 LOADB                            R4 1
        4 CALL                             R2 2 -1
        5 CALL                             R1 -1 0
        6 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R1 0 -1
        3 CALL                             R0 -1 0
        4 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 LOADK                            R3 K0 ["name"]
        3 GETTABLEKS                       R4 R0 K0 ["name"]
        5 CALL                             R2 2 -1
        6 CALL                             R1 -1 0
        7 GETTABLEKS                       R1 R0 K1 ["description"]
        9 JUMPIFNOT                        R1 ; [+7]
       10 GETUPVAL                         R1 0
       11 GETUPVAL                         R2 1
       12 LOADK                            R3 K1 ["description"]
       13 GETTABLEKS                       R4 R0 K1 ["description"]
       15 CALL                             R2 2 -1
       16 CALL                             R1 -1 0
       17 GETTABLEKS                       R1 R0 K2 ["genre"]
       19 JUMPIFNOT                        R1 ; [+7]
       20 GETUPVAL                         R1 0
       21 GETUPVAL                         R2 1
       22 LOADK                            R3 K2 ["genre"]
       23 GETTABLEKS                       R4 R0 K2 ["genre"]
       25 CALL                             R2 2 -1
       26 CALL                             R1 -1 0
       27 RETURN                           R0 0

PROTO_19:
        0 DUPTABLE                         R1 K6 [{"OpenPublishSuccessfulPage", "OpenPublishFailPage", "DispatchLoadGroups", "DispatchDataSharingDefault", "dispatchSetIsPublishing", "dispatchSetExistingUniverseConfiguration"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 SETTABLEKS                       R2 R1 K0 ["OpenPublishSuccessfulPage"]
        8 NEWCLOSURE                       R2 P1
        9 CAPTURE                          VAL R0
       10 CAPTURE                          UPVAL U0
       11 CAPTURE                          UPVAL U1
       12 CAPTURE                          UPVAL U2
       13 SETTABLEKS                       R2 R1 K1 ["OpenPublishFailPage"]
       15 NEWCLOSURE                       R2 P2
       16 CAPTURE                          VAL R0
       17 CAPTURE                          UPVAL U3
       18 SETTABLEKS                       R2 R1 K2 ["DispatchLoadGroups"]
       20 NEWCLOSURE                       R2 P3
       21 CAPTURE                          VAL R0
       22 CAPTURE                          UPVAL U4
       23 SETTABLEKS                       R2 R1 K3 ["DispatchDataSharingDefault"]
       25 NEWCLOSURE                       R2 P4
       26 CAPTURE                          VAL R0
       27 CAPTURE                          UPVAL U5
       28 SETTABLEKS                       R2 R1 K4 ["dispatchSetIsPublishing"]
       30 NEWCLOSURE                       R2 P5
       31 CAPTURE                          VAL R0
       32 CAPTURE                          UPVAL U6
       33 SETTABLEKS                       R2 R1 K5 ["dispatchSetExistingUniverseConfiguration"]
       35 RETURN                           R1 1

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
       20 GETTABLEKS                       R3 R3 K7 ["RoactRodux"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K5 ["Packages"]
       27 GETTABLEKS                       R4 R4 K8 ["Framework"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K4 [require]
       32 GETTABLEKS                       R5 R0 K5 ["Packages"]
       34 GETTABLEKS                       R5 R5 K9 ["StudioFoundation"]
       36 CALL                             R4 1 1
       37 GETTABLEKS                       R5 R3 K10 ["ContextServices"]
       39 GETTABLEKS                       R6 R5 K11 ["withContext"]
       41 GETTABLEKS                       R7 R3 K12 ["UI"]
       43 GETTABLEKS                       R8 R7 K13 ["ScrollingFrame"]
       45 GETTABLEKS                       R9 R4 K14 ["Components"]
       47 GETTABLEKS                       R9 R9 K15 ["TextInputDialog"]
       49 GETTABLEKS                       R10 R4 K16 ["Util"]
       51 GETTABLEKS                       R10 R10 K17 ["StudioUri"]
       53 GETIMPORT                        R11 K4 [require]
       55 GETTABLEKS                       R12 R0 K18 ["Src"]
       57 GETTABLEKS                       R12 R12 K19 ["Network"]
       59 GETTABLEKS                       R12 R12 K20 ["Requests"]
       61 GETTABLEKS                       R12 R12 K21 ["SettingsImpl"]
       63 CALL                             R11 1 1
       64 GETIMPORT                        R12 K4 [require]
       66 GETTABLEKS                       R13 R0 K18 ["Src"]
       68 GETTABLEKS                       R13 R13 K22 ["Resources"]
       70 GETTABLEKS                       R13 R13 K23 ["Constants"]
       72 CALL                             R12 1 1
       73 GETTABLEKS                       R13 R3 K12 ["UI"]
       75 GETTABLEKS                       R13 R13 K24 ["Separator"]
       77 GETIMPORT                        R14 K4 [require]
       79 GETTABLEKS                       R15 R0 K18 ["Src"]
       81 GETTABLEKS                       R15 R15 K14 ["Components"]
       83 GETTABLEKS                       R15 R15 K25 ["Menu"]
       85 GETTABLEKS                       R15 R15 K26 ["MenuBar"]
       87 CALL                             R14 1 1
       88 GETIMPORT                        R15 K4 [require]
       90 GETTABLEKS                       R16 R0 K18 ["Src"]
       92 GETTABLEKS                       R16 R16 K14 ["Components"]
       94 GETTABLEKS                       R16 R16 K27 ["Footer"]
       96 CALL                             R15 1 1
       97 GETIMPORT                        R16 K4 [require]
       99 GETTABLEKS                       R17 R0 K18 ["Src"]
      101 GETTABLEKS                       R17 R17 K14 ["Components"]
      103 GETTABLEKS                       R17 R17 K28 ["BasicInfo"]
      105 CALL                             R16 1 1
      106 GETIMPORT                        R17 K4 [require]
      108 GETTABLEKS                       R18 R0 K18 ["Src"]
      110 GETTABLEKS                       R18 R18 K14 ["Components"]
      112 GETTABLEKS                       R18 R18 K29 ["ScreenPublishInProgress"]
      114 CALL                             R17 1 1
      115 GETIMPORT                        R18 K4 [require]
      117 GETTABLEKS                       R19 R0 K18 ["Src"]
      119 GETTABLEKS                       R19 R19 K30 ["Actions"]
      121 GETTABLEKS                       R19 R19 K31 ["AddChange"]
      123 CALL                             R18 1 1
      124 GETIMPORT                        R19 K4 [require]
      126 GETTABLEKS                       R20 R0 K18 ["Src"]
      128 GETTABLEKS                       R20 R20 K30 ["Actions"]
      130 GETTABLEKS                       R20 R20 K32 ["SetIsPublishing"]
      132 CALL                             R19 1 1
      133 GETIMPORT                        R20 K4 [require]
      135 GETTABLEKS                       R21 R0 K18 ["Src"]
      137 GETTABLEKS                       R21 R21 K30 ["Actions"]
      139 GETTABLEKS                       R21 R21 K33 ["SetScreen"]
      141 CALL                             R20 1 1
      142 GETIMPORT                        R21 K4 [require]
      144 GETTABLEKS                       R22 R0 K18 ["Src"]
      146 GETTABLEKS                       R22 R22 K30 ["Actions"]
      148 GETTABLEKS                       R22 R22 K34 ["SetPublishInfo"]
      150 CALL                             R21 1 1
      151 GETIMPORT                        R22 K4 [require]
      153 GETTABLEKS                       R23 R0 K18 ["Src"]
      155 GETTABLEKS                       R23 R23 K35 ["Thunks"]
      157 GETTABLEKS                       R23 R23 K36 ["LoadGroups"]
      159 CALL                             R22 1 1
      160 GETIMPORT                        R23 K4 [require]
      162 GETTABLEKS                       R24 R0 K18 ["Src"]
      164 GETTABLEKS                       R24 R24 K35 ["Thunks"]
      166 GETTABLEKS                       R24 R24 K37 ["LoadDataSharingDefault"]
      168 CALL                             R23 1 1
      169 GETIMPORT                        R24 K4 [require]
      171 GETTABLEKS                       R25 R0 K18 ["Src"]
      173 GETTABLEKS                       R25 R25 K16 ["Util"]
      175 GETTABLEKS                       R25 R25 K38 ["PublishPlaceAsUtilities"]
      177 CALL                             R24 1 1
      178 GETTABLEKS                       R24 R24 K39 ["shouldShowDevPublishLocations"]
      180 GETIMPORT                        R25 K4 [require]
      182 GETTABLEKS                       R26 R0 K18 ["Src"]
      184 GETTABLEKS                       R26 R26 K16 ["Util"]
      186 GETTABLEKS                       R26 R26 K38 ["PublishPlaceAsUtilities"]
      188 CALL                             R25 1 1
      189 GETTABLEKS                       R25 R25 K40 ["sendAnalyticsToKibana"]
      191 GETIMPORT                        R26 K42 [game]
      193 LOADK                            R28 K43 ["LuobuDevPublishAnalyticsHundredthsPercentage"]
      194 NAMECALL                         R26 R26 K44 ["GetFastInt"]
      196 CALL                             R26 2 1
      197 GETIMPORT                        R27 K4 [require]
      199 GETTABLEKS                       R28 R0 K18 ["Src"]
      201 GETTABLEKS                       R28 R28 K45 ["Flags"]
      203 GETTABLEKS                       R28 R28 K46 ["getFFlagPublishPlaceAsGameToExperience"]
      205 CALL                             R27 1 1
      206 CALL                             R27 0 1
      207 GETIMPORT                        R28 K4 [require]
      209 GETTABLEKS                       R29 R0 K18 ["Src"]
      211 GETTABLEKS                       R29 R29 K45 ["Flags"]
      213 GETTABLEKS                       R29 R29 K47 ["getFFlagSTUDIOPLAT45359RemoveSaveExperienceSidebar"]
      215 CALL                             R28 1 1
      216 GETIMPORT                        R29 K4 [require]
      218 GETTABLEKS                       R30 R0 K18 ["Src"]
      220 GETTABLEKS                       R30 R30 K45 ["Flags"]
      222 GETTABLEKS                       R30 R30 K48 ["getEngineFeatureStudioUnifiedPublishAction"]
      224 CALL                             R29 1 1
      225 GETIMPORT                        R30 K4 [require]
      227 GETTABLEKS                       R31 R0 K18 ["Src"]
      229 GETTABLEKS                       R31 R31 K45 ["Flags"]
      231 GETTABLEKS                       R31 R31 K49 ["getFFlagSTUDIOPLAT45990FixCompactPublishLayout"]
      233 CALL                             R30 1 1
      234 GETIMPORT                        R31 K4 [require]
      236 GETTABLEKS                       R32 R0 K18 ["Src"]
      238 GETTABLEKS                       R32 R32 K45 ["Flags"]
      240 GETTABLEKS                       R32 R32 K50 ["getFFlagPublishPlaceAsMigrateStyledDialog"]
      242 CALL                             R31 1 1
      243 CALL                             R31 0 1
      244 GETIMPORT                        R32 K4 [require]
      246 GETTABLEKS                       R33 R0 K18 ["Src"]
      248 GETTABLEKS                       R33 R33 K16 ["Util"]
      250 GETTABLEKS                       R33 R33 K51 ["FirstPublishFlow"]
      252 CALL                             R32 1 1
      253 GETTABLEKS                       R33 R3 K12 ["UI"]
      255 GETTABLEKS                       R33 R33 K15 ["TextInputDialog"]
      257 GETIMPORT                        R34 K4 [require]
      259 GETTABLEKS                       R35 R0 K18 ["Src"]
      261 GETTABLEKS                       R35 R35 K16 ["Util"]
      263 GETTABLEKS                       R35 R35 K52 ["KeyProvider"]
      265 CALL                             R34 1 1
      266 GETTABLEKS                       R35 R34 K53 ["getOptInLocationsKeyName"]
      268 CALL                             R35 0 1
      269 GETTABLEKS                       R36 R34 K54 ["getChinaKeyName"]
      271 CALL                             R36 0 1
      272 GETTABLEKS                       R37 R34 K55 ["getLuobuStudioDevPublishKeyName"]
      274 CALL                             R37 0 1
      275 GETTABLEKS                       R38 R34 K56 ["getSelectedKeyName"]
      277 CALL                             R38 0 1
      278 GETTABLEKS                       R39 R34 K57 ["getCreateNewGameKeyName"]
      280 CALL                             R39 0 1
      281 GETIMPORT                        R40 K42 [game]
      283 LOADK                            R42 K58 ["StudioPublishService"]
      284 NAMECALL                         R40 R40 K59 ["GetService"]
      286 CALL                             R40 2 1
      287 NEWTABLE                         R41 0 1
      289 LOADK                            R42 K28 ["BasicInfo"]
      290 SETLIST                          R41 R42 1 [1]
      292 GETTABLEKS                       R42 R1 K60 ["PureComponent"]
      294 LOADK                            R44 K61 ["ScreenCreateNewGame"]
      295 NAMECALL                         R42 R42 K62 ["extend"]
      297 CALL                             R42 2 1
      298 DUPCLOSURE                       R43 K63 [PROTO_4]
      299 CAPTURE                          VAL R32
      300 CAPTURE                          VAL R1
      301 CAPTURE                          VAL R36
      302 CAPTURE                          VAL R35
      303 CAPTURE                          VAL R38
      304 CAPTURE                          VAL R25
      305 CAPTURE                          VAL R37
      306 CAPTURE                          VAL R26
      307 CAPTURE                          VAL R39
      308 CAPTURE                          VAL R11
      309 SETTABLEKS                       R43 R42 K64 ["init"]
      311 DUPCLOSURE                       R43 K65 [PROTO_6]
      312 CAPTURE                          VAL R40
      313 CAPTURE                          VAL R29
      314 SETTABLEKS                       R43 R42 K66 ["didMount"]
      316 DUPCLOSURE                       R43 K67 [PROTO_7]
      317 SETTABLEKS                       R43 R42 K68 ["willUnmount"]
      319 DUPCLOSURE                       R43 K69 [PROTO_11]
      320 CAPTURE                          VAL R28
      321 CAPTURE                          VAL R29
      322 CAPTURE                          VAL R1
      323 CAPTURE                          VAL R17
      324 CAPTURE                          VAL R27
      325 CAPTURE                          VAL R31
      326 CAPTURE                          VAL R35
      327 CAPTURE                          VAL R9
      328 CAPTURE                          VAL R10
      329 CAPTURE                          VAL R33
      330 CAPTURE                          VAL R14
      331 CAPTURE                          VAL R41
      332 CAPTURE                          VAL R13
      333 CAPTURE                          VAL R15
      334 CAPTURE                          VAL R24
      335 CAPTURE                          VAL R36
      336 CAPTURE                          VAL R38
      337 CAPTURE                          VAL R25
      338 CAPTURE                          VAL R37
      339 CAPTURE                          VAL R26
      340 CAPTURE                          VAL R39
      341 CAPTURE                          VAL R11
      342 CAPTURE                          VAL R12
      343 CAPTURE                          VAL R8
      344 CAPTURE                          VAL R30
      345 CAPTURE                          VAL R16
      346 SETTABLEKS                       R43 R42 K70 ["render"]
      348 MOVE                             R43 R6
      349 DUPTABLE                         R44 K75 [{"Stylizer", "Localization", "API", "Plugin"}]
      350 GETTABLEKS                       R45 R5 K71 ["Stylizer"]
      352 SETTABLEKS                       R45 R44 K71 ["Stylizer"]
      354 GETTABLEKS                       R45 R5 K72 ["Localization"]
      356 SETTABLEKS                       R45 R44 K72 ["Localization"]
      358 GETTABLEKS                       R45 R5 K73 ["API"]
      360 SETTABLEKS                       R45 R44 K73 ["API"]
      362 GETTABLEKS                       R45 R5 K74 ["Plugin"]
      364 SETTABLEKS                       R45 R44 K74 ["Plugin"]
      366 CALL                             R43 1 1
      367 MOVE                             R44 R42
      368 CALL                             R43 1 1
      369 MOVE                             R42 R43
      370 DUPCLOSURE                       R43 K76 [PROTO_12]
      371 DUPCLOSURE                       R44 K77 [PROTO_19]
      372 CAPTURE                          VAL R21
      373 CAPTURE                          VAL R20
      374 CAPTURE                          VAL R12
      375 CAPTURE                          VAL R22
      376 CAPTURE                          VAL R23
      377 CAPTURE                          VAL R19
      378 CAPTURE                          VAL R18
      379 GETTABLEKS                       R45 R2 K78 ["connect"]
      381 MOVE                             R46 R43
      382 MOVE                             R47 R44
      383 CALL                             R45 2 1
      384 MOVE                             R46 R42
      385 CALL                             R45 1 -1
      386 RETURN                           R45 -1
