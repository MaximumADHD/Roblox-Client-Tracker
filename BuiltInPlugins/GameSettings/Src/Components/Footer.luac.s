PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["OnClose"]
        5 GETUPVAL                         R1 1
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 GETTABLEKS                       R3 R2 K1 ["Localization"]
        4 GETTABLEKS                       R4 R2 K2 ["Dialog"]
        6 GETTABLEKS                       R5 R0 K0 ["props"]
        8 GETTABLEKS                       R5 R5 K3 ["SaveAllSettings"]
       10 MOVE                             R6 R1
       11 MOVE                             R7 R3
       12 MOVE                             R8 R4
       13 CALL                             R5 3 1
       14 NEWCLOSURE                       R7 P0
       15 CAPTURE                          VAL R0
       16 CAPTURE                          VAL R1
       17 NAMECALL                         R5 R5 K4 ["andThen"]
       19 CALL                             R5 2 0
       20 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["CurrentOptInLocations"]
        5 GETTABLEKS                       R2 R0 K2 ["ChangedOptInLocations"]
        7 JUMPIF                           R1 ; [+7]
        8 NOT                              R4 R2
        9 FASTCALL1                        ASSERT R4 ; [+2]
       10 GETIMPORT                        R3 K4 [assert]
       12 CALL                             R3 1 0
       13 LOADB                            R3 0
       14 RETURN                           R3 1
       15 GETUPVAL                         R5 1
       16 GETTABLE                         R4 R1 R5
       17 GETUPVAL                         R5 2
       18 GETTABLE                         R3 R4 R5
       19 JUMPIF                           R3 ; [+13]
       20 JUMPIFNOT                        R2 ; [+12]
       21 GETUPVAL                         R6 1
       22 GETTABLE                         R5 R2 R6
       23 GETUPVAL                         R6 2
       24 GETTABLE                         R4 R5 R6
       25 FASTCALL2K                       ASSERT R4 K5 ; [+4]
       27 LOADK                            R5 K5 ["China should be selected in Changed"]
       28 GETIMPORT                        R3 K4 [assert]
       30 CALL                             R3 2 0
       31 LOADB                            R3 1
       32 RETURN                           R3 1
       33 LOADB                            R3 0
       34 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K5 [{[1] = False, ["userPressedSave"] = False, ["bottomText"] = ""}]
        2 NAMECALL                         R0 R0 K6 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["props"]
        3 GETTABLEKS                       R3 R3 K1 ["Localization"]
        5 JUMPIFEQKS                       R0 K2 ["Submit"] ; [+2]
        7 LOADB                            R4 0 +1
        8 LOADB                            R4 1
        9 JUMPIFNOT                        R4 ; [+64]
       10 JUMPIFNOTEQ                      R1 R2 ; [+50]
       12 NEWTABLE                         R5 2 0
       14 GETUPVAL                         R6 1
       15 GETUPVAL                         R7 2
       16 SETTABLE                         R7 R5 R6
       17 GETUPVAL                         R6 3
       18 LOADB                            R7 1
       19 SETTABLE                         R7 R5 R6
       20 GETUPVAL                         R6 4
       21 GETUPVAL                         R7 5
       22 GETUPVAL                         R8 6
       23 GETUPVAL                         R9 7
       24 MOVE                             R10 R5
       25 CALL                             R6 4 0
       26 GETUPVAL                         R6 0
       27 GETTABLEKS                       R6 R6 K0 ["props"]
       29 GETTABLEKS                       R6 R6 K3 ["PostContactEmail"]
       31 MOVE                             R7 R1
       32 CALL                             R6 1 1
       33 JUMPIF                           R6 ; [+15]
       34 GETUPVAL                         R7 0
       35 GETUPVAL                         R9 0
       36 GETTABLEKS                       R9 R9 K4 ["state"]
       38 GETTABLEKS                       R9 R9 K5 ["userPressedSave"]
       40 NAMECALL                         R7 R7 K6 ["saveAllSettings"]
       42 CALL                             R7 2 0
       43 GETUPVAL                         R7 0
       44 DUPTABLE                         R9 K11 [{["showEmailDialog"] = False, ["userPressedSave"] = False, ["bottomText"] = ""}]
       45 NAMECALL                         R7 R7 K12 ["setState"]
       47 CALL                             R7 2 0
       48 RETURN                           R0 0
       49 GETUPVAL                         R10 1
       50 LOADK                            R11 K13 ["EmailSubmitFailure"]
       51 NAMECALL                         R8 R3 K14 ["getText"]
       53 CALL                             R8 3 1
       54 MOVE                             R9 R6
       55 CONCAT                           R7 R8 R9
       56 GETIMPORT                        R8 K16 [warn]
       58 MOVE                             R9 R7
       59 CALL                             R8 1 0
       60 RETURN                           R0 0
       61 GETUPVAL                         R5 0
       62 DUPTABLE                         R7 K17 [{"bottomText"}]
       63 GETUPVAL                         R10 1
       64 LOADK                            R11 K18 ["ErrorEmailNotEqual"]
       65 NAMECALL                         R8 R3 K14 ["getText"]
       67 CALL                             R8 3 1
       68 SETTABLEKS                       R8 R7 K9 ["bottomText"]
       70 NAMECALL                         R5 R5 K12 ["setState"]
       72 CALL                             R5 2 0
       73 RETURN                           R0 0
       74 GETUPVAL                         R5 0
       75 DUPTABLE                         R7 K11 [{["showEmailDialog"] = False, ["userPressedSave"] = False, ["bottomText"] = ""}]
       76 NAMECALL                         R5 R5 K12 ["setState"]
       78 CALL                             R5 2 0
       79 RETURN                           R0 0

PROTO_5:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 SETTABLEKS                       R1 R0 K0 ["shouldShowEmailDialog"]
        6 DUPTABLE                         R1 K6 [{["showEmailDialog"] = False, ["userPressedSave"] = False, ["bottomText"] = ""}]
        7 SETTABLEKS                       R1 R0 K7 ["state"]
        9 NEWCLOSURE                       R1 P1
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R1 R0 K8 ["closeEmailDialog"]
       13 NEWCLOSURE                       R1 P2
       14 CAPTURE                          VAL R0
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          UPVAL U0
       17 CAPTURE                          UPVAL U1
       18 CAPTURE                          UPVAL U3
       19 CAPTURE                          UPVAL U4
       20 CAPTURE                          UPVAL U5
       21 CAPTURE                          UPVAL U6
       22 SETTABLEKS                       R1 R0 K9 ["onEmailDialogButtonPressed"]
       24 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onEmailDialogButtonPressed"]
        3 LOADK                            R2 K1 ["Submit"]
        4 GETTABLEN                        R3 R0 1
        5 GETTABLEN                        R4 R0 2
        6 CALL                             R1 3 0
        7 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["closeEmailDialog"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_8:
        0 GETIMPORT                        R3 K2 [Vector2.new]
        2 LOADN                            R4 5000
        3 LOADN                            R5 5000
        4 CALL                             R3 2 1
        5 GETIMPORT                        R4 K4 [game]
        7 LOADK                            R6 K5 ["TextService"]
        8 NAMECALL                         R4 R4 K6 ["GetService"]
       10 CALL                             R4 2 1
       11 MOVE                             R6 R0
       12 MOVE                             R7 R1
       13 MOVE                             R8 R2
       14 MOVE                             R9 R3
       15 NAMECALL                         R4 R4 K7 ["GetTextSize"]
       17 CALL                             R4 5 -1
       18 RETURN                           R4 -1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 LOADK                            R4 K0 ["{}"]
        3 LOADK                            R5 K1 ["%*"]
        4 GETUPVAL                         R7 2
        5 NAMECALL                         R5 R5 K2 ["format"]
        7 CALL                             R5 2 1
        8 NAMECALL                         R2 R2 K3 ["gsub"]
       10 CALL                             R2 3 -1
       11 NAMECALL                         R0 R0 K4 ["OpenBrowserWindow"]
       13 CALL                             R0 -1 0
       14 RETURN                           R0 0

PROTO_10:
        0 JUMPIFNOT                        R0 ; [+16]
        1 GETUPVAL                         R1 0
        2 CALL                             R1 0 1
        3 JUMPIFNOT                        R1 ; [+13]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K0 ["shouldShowEmailDialog"]
        7 CALL                             R1 0 1
        8 JUMPIFNOT                        R1 ; [+8]
        9 GETUPVAL                         R1 1
       10 DUPTABLE                         R3 K4 [{["showEmailDialog"] = True, ["userPressedSave"]}]
       11 SETTABLEKS                       R0 R3 K3 ["userPressedSave"]
       13 NAMECALL                         R1 R1 K5 ["setState"]
       15 CALL                             R1 2 0
       16 RETURN                           R0 0
       17 JUMPIFNOT                        R0 ; [+57]
       18 GETUPVAL                         R1 0
       19 CALL                             R1 0 1
       20 JUMPIFNOT                        R1 ; [+54]
       21 GETUPVAL                         R1 1
       22 GETTABLEKS                       R1 R1 K6 ["props"]
       24 GETTABLEKS                       R1 R1 K7 ["CurrentOptInLocations"]
       26 JUMPIFNOT                        R1 ; [+48]
       27 GETUPVAL                         R3 1
       28 GETTABLEKS                       R3 R3 K6 ["props"]
       30 GETTABLEKS                       R3 R3 K7 ["CurrentOptInLocations"]
       32 GETUPVAL                         R4 2
       33 GETTABLE                         R2 R3 R4
       34 GETUPVAL                         R3 3
       35 GETTABLE                         R1 R2 R3
       36 JUMPIFNOT                        R1 ; [+38]
       37 NEWTABLE                         R1 1 0
       39 GETUPVAL                         R2 4
       40 GETUPVAL                         R3 2
       41 SETTABLE                         R3 R1 R2
       42 GETUPVAL                         R2 1
       43 GETTABLEKS                       R2 R2 K6 ["props"]
       45 GETTABLEKS                       R2 R2 K8 ["ChangedOptInLocations"]
       47 JUMPIF                           R2 ; [+4]
       48 LOADB                            R2 1
       49 SETTABLEKS                       R2 R1 K9 ["selected"]
       51 JUMP                             ; [+17]
       52 GETUPVAL                         R6 1
       53 GETTABLEKS                       R6 R6 K6 ["props"]
       55 GETTABLEKS                       R6 R6 K8 ["ChangedOptInLocations"]
       57 GETUPVAL                         R7 2
       58 GETTABLE                         R5 R6 R7
       59 GETUPVAL                         R6 3
       60 GETTABLE                         R4 R5 R6
       61 NOT                              R3 R4
       62 FASTCALL1                        ASSERT R3 ; [+2]
       63 GETIMPORT                        R2 K11 [assert]
       65 CALL                             R2 1 0
       66 LOADB                            R2 0
       67 SETTABLEKS                       R2 R1 K9 ["selected"]
       69 GETUPVAL                         R2 5
       70 GETUPVAL                         R3 6
       71 GETUPVAL                         R4 7
       72 GETUPVAL                         R5 8
       73 MOVE                             R6 R1
       74 CALL                             R2 4 0
       75 GETUPVAL                         R1 1
       76 MOVE                             R3 R0
       77 NAMECALL                         R1 R1 K12 ["saveAllSettings"]
       79 CALL                             R1 2 0
       80 RETURN                           R0 0

PROTO_11:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["SaveActive"]
        8 GETTABLEKS                       R5 R1 K4 ["CancelActive"]
       10 LOADNIL                          R6
       11 GETUPVAL                         R7 0
       12 JUMPIFNOT                        R7 ; [+109]
       13 GETTABLEKS                       R7 R0 K5 ["state"]
       15 GETTABLEKS                       R7 R7 K6 ["showEmailDialog"]
       17 JUMPIFNOT                        R7 ; [+220]
       18 GETUPVAL                         R9 1
       19 LOADK                            R10 K7 ["EmailDialogHeader"]
       20 NAMECALL                         R7 R3 K8 ["getText"]
       22 CALL                             R7 3 1
       23 GETUPVAL                         R8 2
       24 GETTABLEKS                       R8 R8 K9 ["createElement"]
       26 GETUPVAL                         R9 3
       27 DUPTABLE                         R10 K20 [{"uri", "windowTitle", "title", "description", "width", "inputs", "submitText", "cancelText", "onSubmit", "onCancel"}]
       28 GETUPVAL                         R11 4
       29 GETTABLEKS                       R11 R11 K21 ["join"]
       31 GETTABLEKS                       R12 R1 K22 ["Plugin"]
       33 NAMECALL                         R12 R12 K23 ["get"]
       35 CALL                             R12 1 1
       36 NAMECALL                         R12 R12 K24 ["GetUri"]
       38 CALL                             R12 1 1
       39 DUPTABLE                         R13 K29 [{["Category"] = "Widget", ["ItemId"] = "Dialog/Email"}]
       40 CALL                             R11 2 1
       41 SETTABLEKS                       R11 R10 K10 ["uri"]
       43 SETTABLEKS                       R7 R10 K11 ["windowTitle"]
       45 SETTABLEKS                       R7 R10 K12 ["title"]
       47 GETUPVAL                         R14 1
       48 LOADK                            R15 K30 ["EmailDialogBody"]
       49 NAMECALL                         R12 R3 K8 ["getText"]
       51 CALL                             R12 3 1
       52 LOADK                            R13 K31 ["\n\n"]
       53 GETUPVAL                         R16 1
       54 LOADK                            R17 K32 ["EmailDialogDescription"]
       55 NAMECALL                         R14 R3 K8 ["getText"]
       57 CALL                             R14 3 1
       58 CONCAT                           R11 R12 R14
       59 SETTABLEKS                       R11 R10 K13 ["description"]
       61 GETTABLEKS                       R11 R2 K33 ["emailDialog"]
       63 GETTABLEKS                       R11 R11 K34 ["Size"]
       65 GETTABLEKS                       R11 R11 K35 ["X"]
       67 SETTABLEKS                       R11 R10 K14 ["width"]
       69 NEWTABLE                         R11 0 2
       71 DUPTABLE                         R12 K37 [{"placeholder"}]
       72 GETUPVAL                         R15 1
       73 LOADK                            R16 K38 ["EmailAddress"]
       74 NAMECALL                         R13 R3 K8 ["getText"]
       76 CALL                             R13 3 1
       77 SETTABLEKS                       R13 R12 K36 ["placeholder"]
       79 DUPTABLE                         R13 K40 [{"placeholder", "error"}]
       80 GETUPVAL                         R16 1
       81 LOADK                            R17 K41 ["ConfirmEmailAddress"]
       82 NAMECALL                         R14 R3 K8 ["getText"]
       84 CALL                             R14 3 1
       85 SETTABLEKS                       R14 R13 K36 ["placeholder"]
       87 GETTABLEKS                       R14 R0 K5 ["state"]
       89 GETTABLEKS                       R14 R14 K42 ["bottomText"]
       91 SETTABLEKS                       R14 R13 K39 ["error"]
       93 SETLIST                          R11 R12 2 [1]
       95 SETTABLEKS                       R11 R10 K15 ["inputs"]
       97 LOADK                            R13 K43 ["General"]
       98 LOADK                            R14 K44 ["ButtonSubmit"]
       99 NAMECALL                         R11 R3 K8 ["getText"]
      101 CALL                             R11 3 1
      102 SETTABLEKS                       R11 R10 K16 ["submitText"]
      104 LOADK                            R13 K43 ["General"]
      105 LOADK                            R14 K45 ["ButtonCancel"]
      106 NAMECALL                         R11 R3 K8 ["getText"]
      108 CALL                             R11 3 1
      109 SETTABLEKS                       R11 R10 K17 ["cancelText"]
      111 NEWCLOSURE                       R11 P0
      112 CAPTURE                          VAL R0
      113 SETTABLEKS                       R11 R10 K18 ["onSubmit"]
      115 NEWCLOSURE                       R11 P1
      116 CAPTURE                          VAL R0
      117 SETTABLEKS                       R11 R10 K19 ["onCancel"]
      119 CALL                             R8 2 1
      120 MOVE                             R6 R8
      121 JUMP                             ; [+116]
      122 GETUPVAL                         R7 2
      123 GETTABLEKS                       R7 R7 K9 ["createElement"]
      125 GETUPVAL                         R8 5
      126 DUPTABLE                         R9 K55 [{"Enabled", "Size", "Title", "Header", "Buttons", "Body", "Description", "TextInput", "OnClose", "OnButtonPressed"}]
      127 GETTABLEKS                       R10 R0 K5 ["state"]
      129 GETTABLEKS                       R10 R10 K6 ["showEmailDialog"]
      131 SETTABLEKS                       R10 R9 K46 ["Enabled"]
      133 GETIMPORT                        R10 K58 [Vector2.new]
      135 GETTABLEKS                       R11 R2 K33 ["emailDialog"]
      137 GETTABLEKS                       R11 R11 K34 ["Size"]
      139 GETTABLEKS                       R11 R11 K35 ["X"]
      141 GETTABLEKS                       R12 R2 K33 ["emailDialog"]
      143 GETTABLEKS                       R12 R12 K34 ["Size"]
      145 GETTABLEKS                       R12 R12 K59 ["Y"]
      147 CALL                             R10 2 1
      148 SETTABLEKS                       R10 R9 K34 ["Size"]
      150 GETUPVAL                         R12 1
      151 LOADK                            R13 K7 ["EmailDialogHeader"]
      152 NAMECALL                         R10 R3 K8 ["getText"]
      154 CALL                             R10 3 1
      155 SETTABLEKS                       R10 R9 K47 ["Title"]
      157 GETUPVAL                         R12 1
      158 LOADK                            R13 K7 ["EmailDialogHeader"]
      159 NAMECALL                         R10 R3 K8 ["getText"]
      161 CALL                             R10 3 1
      162 SETTABLEKS                       R10 R9 K48 ["Header"]
      164 NEWTABLE                         R10 0 2
      166 DUPTABLE                         R11 K63 [{["Key"] = "Submit", ["Text"]}]
      167 LOADK                            R14 K43 ["General"]
      168 LOADK                            R15 K44 ["ButtonSubmit"]
      169 NAMECALL                         R12 R3 K8 ["getText"]
      171 CALL                             R12 3 1
      172 SETTABLEKS                       R12 R11 K62 ["Text"]
      174 DUPTABLE                         R12 K65 [{["Key"] = "Cancel", ["Text"]}]
      175 LOADK                            R15 K43 ["General"]
      176 LOADK                            R16 K45 ["ButtonCancel"]
      177 NAMECALL                         R13 R3 K8 ["getText"]
      179 CALL                             R13 3 1
      180 SETTABLEKS                       R13 R12 K62 ["Text"]
      182 SETLIST                          R10 R11 2 [1]
      184 SETTABLEKS                       R10 R9 K49 ["Buttons"]
      186 GETUPVAL                         R12 1
      187 LOADK                            R13 K30 ["EmailDialogBody"]
      188 NAMECALL                         R10 R3 K8 ["getText"]
      190 CALL                             R10 3 1
      191 SETTABLEKS                       R10 R9 K50 ["Body"]
      193 GETUPVAL                         R12 1
      194 LOADK                            R13 K32 ["EmailDialogDescription"]
      195 NAMECALL                         R10 R3 K8 ["getText"]
      197 CALL                             R10 3 1
      198 SETTABLEKS                       R10 R9 K51 ["Description"]
      200 NEWTABLE                         R10 0 2
      202 DUPTABLE                         R11 K67 [{"PlaceholderText"}]
      203 GETUPVAL                         R14 1
      204 LOADK                            R15 K38 ["EmailAddress"]
      205 NAMECALL                         R12 R3 K8 ["getText"]
      207 CALL                             R12 3 1
      208 SETTABLEKS                       R12 R11 K66 ["PlaceholderText"]
      210 DUPTABLE                         R12 K69 [{"PlaceholderText", "BottomText"}]
      211 GETUPVAL                         R15 1
      212 LOADK                            R16 K41 ["ConfirmEmailAddress"]
      213 NAMECALL                         R13 R3 K8 ["getText"]
      215 CALL                             R13 3 1
      216 SETTABLEKS                       R13 R12 K66 ["PlaceholderText"]
      218 GETTABLEKS                       R13 R0 K5 ["state"]
      220 GETTABLEKS                       R13 R13 K42 ["bottomText"]
      222 SETTABLEKS                       R13 R12 K68 ["BottomText"]
      224 SETLIST                          R10 R11 2 [1]
      226 SETTABLEKS                       R10 R9 K52 ["TextInput"]
      228 GETTABLEKS                       R10 R0 K70 ["closeEmailDialog"]
      230 SETTABLEKS                       R10 R9 K53 ["OnClose"]
      232 GETTABLEKS                       R10 R0 K71 ["onEmailDialogButtonPressed"]
      234 SETTABLEKS                       R10 R9 K54 ["OnButtonPressed"]
      236 CALL                             R7 2 1
      237 MOVE                             R6 R7
      238 LOADNIL                          R7
      239 LOADNIL                          R8
      240 LOADNIL                          R9
      241 GETUPVAL                         R10 6
      242 JUMPIFNOT                        R10 ; [+32]
      243 DUPCLOSURE                       R10 K72 [PROTO_8]
      244 LOADK                            R13 K43 ["General"]
      245 LOADK                            R14 K73 ["CreatorHubManageLink"]
      246 NAMECALL                         R11 R3 K8 ["getText"]
      248 CALL                             R11 3 1
      249 MOVE                             R7 R11
      250 GETIMPORT                        R11 K75 [game]
      252 GETTABLEKS                       R8 R11 K76 ["GameId"]
      254 GETIMPORT                        R12 K80 [Enum.Font.SourceSans]
      256 GETIMPORT                        R13 K58 [Vector2.new]
      258 LOADN                            R14 5000
      259 LOADN                            R15 5000
      260 CALL                             R13 2 1
      261 GETIMPORT                        R14 K75 [game]
      263 LOADK                            R16 K81 ["TextService"]
      264 NAMECALL                         R14 R14 K82 ["GetService"]
      266 CALL                             R14 2 1
      267 MOVE                             R16 R7
      268 LOADN                            R17 22
      269 MOVE                             R18 R12
      270 MOVE                             R19 R13
      271 NAMECALL                         R14 R14 K83 ["GetTextSize"]
      273 CALL                             R14 5 1
      274 MOVE                             R9 R14
      275 GETUPVAL                         R10 2
      276 GETTABLEKS                       R10 R10 K9 ["createElement"]
      278 LOADK                            R11 K84 ["Frame"]
      279 DUPTABLE                         R12 K90 [{["BackgroundColor3"], ["BorderSizePixel"] = 0, ["Size"], ["ZIndex"] = 2}]
      280 GETTABLEKS                       R13 R2 K91 ["backgroundColor"]
      282 SETTABLEKS                       R13 R12 K85 ["BackgroundColor3"]
      284 GETIMPORT                        R13 K94 [UDim2.fromScale]
      286 LOADN                            R14 1
      287 LOADN                            R15 1
      288 CALL                             R13 2 1
      289 SETTABLEKS                       R13 R12 K34 ["Size"]
      291 DUPTABLE                         R13 K98 [{"Gradient", "CreatorDocsLink", "SaveSettings"}]
      292 GETUPVAL                         R14 2
      293 GETTABLEKS                       R14 R14 K9 ["createElement"]
      295 LOADK                            R15 K99 ["ImageLabel"]
      296 DUPTABLE                         R16 K108 [{["Size"], ["AnchorPoint"], ["Image"], ["ImageRectSize"], ["BorderSizePixel"] = 0, ["BackgroundTransparency"] = 1, ["ImageColor3"], ["ImageTransparency"] = 0.9, ["ZIndex"] = 1}]
      297 GETIMPORT                        R17 K109 [UDim2.new]
      299 LOADN                            R18 1
      300 LOADN                            R19 0
      301 LOADN                            R20 0
      302 LOADN                            R21 3
      303 CALL                             R17 4 1
      304 SETTABLEKS                       R17 R16 K34 ["Size"]
      306 GETIMPORT                        R17 K58 [Vector2.new]
      308 LOADN                            R18 0
      309 LOADN                            R19 1
      310 CALL                             R17 2 1
      311 SETTABLEKS                       R17 R16 K100 ["AnchorPoint"]
      313 GETUPVAL                         R17 7
      314 GETTABLEKS                       R17 R17 K110 ["GRADIENT_IMAGE"]
      316 SETTABLEKS                       R17 R16 K101 ["Image"]
      318 GETUPVAL                         R17 7
      319 GETTABLEKS                       R17 R17 K111 ["GRADIENT_RECT_SIZE"]
      321 SETTABLEKS                       R17 R16 K102 ["ImageRectSize"]
      323 GETTABLEKS                       R17 R2 K112 ["footer"]
      325 GETTABLEKS                       R17 R17 K113 ["gradient"]
      327 SETTABLEKS                       R17 R16 K105 ["ImageColor3"]
      329 CALL                             R14 2 1
      330 SETTABLEKS                       R14 R13 K95 ["Gradient"]
      332 GETUPVAL                         R15 6
      333 JUMPIFNOT                        R15 ; [+57]
      334 GETUPVAL                         R14 2
      335 GETTABLEKS                       R14 R14 K9 ["createElement"]
      337 LOADK                            R15 K84 ["Frame"]
      338 DUPTABLE                         R16 K116 [{["AutomaticSize"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
      339 GETIMPORT                        R17 K118 [Enum.AutomaticSize.XY]
      341 SETTABLEKS                       R17 R16 K114 ["AutomaticSize"]
      343 GETIMPORT                        R17 K58 [Vector2.new]
      345 LOADN                            R18 0
      346 LOADK                            R19 K119 [0.5]
      347 CALL                             R17 2 1
      348 SETTABLEKS                       R17 R16 K100 ["AnchorPoint"]
      350 GETIMPORT                        R17 K109 [UDim2.new]
      352 LOADN                            R18 0
      353 LOADN                            R19 16
      354 LOADK                            R20 K119 [0.5]
      355 LOADN                            R21 0
      356 CALL                             R17 4 1
      357 SETTABLEKS                       R17 R16 K115 ["Position"]
      359 DUPTABLE                         R17 K121 [{"Hyperlink"}]
      360 GETUPVAL                         R18 2
      361 GETTABLEKS                       R18 R18 K9 ["createElement"]
      363 GETUPVAL                         R19 8
      364 DUPTABLE                         R20 K127 [{["Text"], ["TextSize"] = 20, ["Size"], ["Enabled"] = True, ["Mouse"], ["OnClick"]}]
      365 SETTABLEKS                       R7 R20 K62 ["Text"]
      367 GETIMPORT                        R21 K129 [UDim2.fromOffset]
      369 GETTABLEKS                       R22 R9 K35 ["X"]
      371 GETTABLEKS                       R23 R9 K59 ["Y"]
      373 CALL                             R21 2 1
      374 SETTABLEKS                       R21 R20 K34 ["Size"]
      376 GETTABLEKS                       R21 R1 K125 ["Mouse"]
      378 SETTABLEKS                       R21 R20 K125 ["Mouse"]
      380 NEWCLOSURE                       R21 P3
      381 CAPTURE                          UPVAL U9
      382 CAPTURE                          UPVAL U10
      383 CAPTURE                          REF R8
      384 SETTABLEKS                       R21 R20 K126 ["OnClick"]
      386 CALL                             R18 2 1
      387 SETTABLEKS                       R18 R17 K120 ["Hyperlink"]
      389 CALL                             R14 3 1
      390 JUMP                             ; [+1]
      391 LOADNIL                          R14
      392 SETTABLEKS                       R14 R13 K96 ["CreatorDocsLink"]
      394 GETUPVAL                         R14 2
      395 GETTABLEKS                       R14 R14 K9 ["createElement"]
      397 GETUPVAL                         R15 11
      398 DUPTABLE                         R16 K132 [{["ZIndex"] = 2, ["Buttons"], ["HorizontalAlignment"], ["ButtonClicked"]}]
      399 NEWTABLE                         R17 0 2
      401 DUPTABLE                         R18 K137 [{["Name"], ["Active"], ["Value"] = False}]
      402 LOADK                            R21 K43 ["General"]
      403 LOADK                            R22 K45 ["ButtonCancel"]
      404 NAMECALL                         R19 R3 K8 ["getText"]
      406 CALL                             R19 3 1
      407 SETTABLEKS                       R19 R18 K133 ["Name"]
      409 SETTABLEKS                       R5 R18 K134 ["Active"]
      411 DUPTABLE                         R19 K139 [{["Name"], ["Default"] = True, ["Active"], ["Value"] = True}]
      412 LOADK                            R22 K43 ["General"]
      413 LOADK                            R23 K140 ["ButtonSave"]
      414 NAMECALL                         R20 R3 K8 ["getText"]
      416 CALL                             R20 3 1
      417 SETTABLEKS                       R20 R19 K133 ["Name"]
      419 SETTABLEKS                       R4 R19 K134 ["Active"]
      421 SETLIST                          R17 R18 2 [1]
      423 SETTABLEKS                       R17 R16 K49 ["Buttons"]
      425 GETIMPORT                        R17 K142 [Enum.HorizontalAlignment.Right]
      427 SETTABLEKS                       R17 R16 K130 ["HorizontalAlignment"]
      429 NEWCLOSURE                       R17 P4
      430 CAPTURE                          UPVAL U12
      431 CAPTURE                          VAL R0
      432 CAPTURE                          UPVAL U13
      433 CAPTURE                          UPVAL U14
      434 CAPTURE                          UPVAL U1
      435 CAPTURE                          UPVAL U15
      436 CAPTURE                          UPVAL U16
      437 CAPTURE                          UPVAL U17
      438 CAPTURE                          UPVAL U18
      439 SETTABLEKS                       R17 R16 K131 ["ButtonClicked"]
      441 DUPTABLE                         R17 K144 [{"EmailDialog"}]
      442 SETTABLEKS                       R6 R17 K143 ["EmailDialog"]
      444 CALL                             R14 3 1
      445 SETTABLEKS                       R14 R13 K97 ["SaveSettings"]
      447 CALL                             R10 3 -1
      448 CLOSEUPVALS                      R8
      449 RETURN                           R10 -1

PROTO_12:
        0 JUMPIF                           R0 ; [+1]
        1 RETURN                           R0 0
        2 DUPTABLE                         R2 K4 [{"SaveActive", "CancelActive", "CurrentOptInLocations", "ChangedOptInLocations"}]
        3 GETTABLEKS                       R4 R0 K5 ["EditAsset"]
        5 GETTABLEKS                       R4 R4 K6 ["editSecretId"]
        7 JUMPIF                           R4 ; [+8]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R5 R0 K7 ["Settings"]
       11 GETTABLEKS                       R5 R5 K8 ["Changed"]
       13 CALL                             R4 1 1
       14 NOT                              R3 R4
       15 JUMPIFNOT                        R3 ; [+14]
       16 LOADB                            R3 0
       17 GETTABLEKS                       R4 R0 K9 ["Status"]
       19 GETUPVAL                         R5 1
       20 GETTABLEKS                       R5 R5 K10 ["Open"]
       22 JUMPIFNOTEQ                      R4 R5 ; [+7]
       24 GETUPVAL                         R3 0
       25 GETTABLEKS                       R4 R0 K7 ["Settings"]
       27 GETTABLEKS                       R4 R4 K11 ["Errors"]
       29 CALL                             R3 1 1
       30 SETTABLEKS                       R3 R2 K0 ["SaveActive"]
       32 GETTABLEKS                       R4 R0 K9 ["Status"]
       34 GETUPVAL                         R5 1
       35 GETTABLEKS                       R5 R5 K10 ["Open"]
       37 JUMPIFEQ                         R4 R5 ; [+2]
       39 LOADB                            R3 0 +1
       40 LOADB                            R3 1
       41 SETTABLEKS                       R3 R2 K1 ["CancelActive"]
       43 GETTABLEKS                       R4 R0 K7 ["Settings"]
       45 GETTABLEKS                       R4 R4 K12 ["Current"]
       47 GETUPVAL                         R5 2
       48 GETTABLE                         R3 R4 R5
       49 SETTABLEKS                       R3 R2 K2 ["CurrentOptInLocations"]
       51 GETTABLEKS                       R4 R0 K7 ["Settings"]
       53 GETTABLEKS                       R4 R4 K8 ["Changed"]
       55 GETUPVAL                         R5 2
       56 GETTABLE                         R3 R4 R5
       57 SETTABLEKS                       R3 R2 K3 ["ChangedOptInLocations"]
       59 RETURN                           R2 1

PROTO_13:
        0 PREPVARARGS                      1
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R1 0
        3 GETUPVAL                         R2 1
        4 GETVARARGS                       R3 -1
        5 CALL                             R2 -1 -1
        6 CALL                             R1 -1 -1
        7 RETURN                           R1 -1
        8 GETUPVAL                         R1 2
        9 GETTABLEKS                       R1 R1 K0 ["resolve"]
       11 CALL                             R1 0 -1
       12 RETURN                           R1 -1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 -1
        5 RETURN                           R1 -1

PROTO_15:
        0 DUPTABLE                         R1 K2 [{"SaveAllSettings", "PostContactEmail"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 SETTABLEKS                       R2 R1 K0 ["SaveAllSettings"]
        7 NEWCLOSURE                       R2 P1
        8 CAPTURE                          VAL R0
        9 CAPTURE                          UPVAL U2
       10 SETTABLEKS                       R2 R1 K1 ["PostContactEmail"]
       12 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["LuobuDevPublishAnalyticsHundredthsPercentage"]
        4 NAMECALL                         R0 R0 K3 ["GetFastInt"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["GameSettingsAddCreatorHubLinkToFooter"]
       10 NAMECALL                         R1 R1 K5 ["GetFastFlag"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K6 ["GameSettingsCreatorHubManageExperienceLink"]
       16 NAMECALL                         R2 R2 K7 ["GetFastString"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K9 [script]
       21 GETTABLEKS                       R3 R3 K10 ["Parent"]
       23 GETTABLEKS                       R3 R3 K10 ["Parent"]
       25 GETTABLEKS                       R3 R3 K10 ["Parent"]
       27 GETIMPORT                        R4 K12 [require]
       29 GETTABLEKS                       R5 R3 K13 ["Src"]
       31 GETTABLEKS                       R5 R5 K14 ["Flags"]
       33 GETTABLEKS                       R5 R5 K15 ["getFFlagGameSettingsMigrateStyledDialog"]
       35 CALL                             R4 1 1
       36 CALL                             R4 0 1
       37 GETIMPORT                        R5 K12 [require]
       39 GETTABLEKS                       R6 R3 K16 ["Packages"]
       41 GETTABLEKS                       R6 R6 K17 ["Roact"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K12 [require]
       46 GETTABLEKS                       R7 R3 K16 ["Packages"]
       48 GETTABLEKS                       R7 R7 K18 ["RoactRodux"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K12 [require]
       53 GETTABLEKS                       R8 R3 K16 ["Packages"]
       55 GETTABLEKS                       R8 R8 K19 ["Framework"]
       57 CALL                             R7 1 1
       58 GETTABLEKS                       R8 R7 K20 ["Util"]
       60 GETTABLEKS                       R9 R8 K21 ["Promise"]
       62 GETIMPORT                        R10 K12 [require]
       64 GETTABLEKS                       R11 R3 K16 ["Packages"]
       66 GETTABLEKS                       R11 R11 K22 ["StudioFoundation"]
       68 CALL                             R10 1 1
       69 GETTABLEKS                       R11 R10 K23 ["Components"]
       71 GETTABLEKS                       R11 R11 K24 ["TextInputDialog"]
       73 GETTABLEKS                       R12 R10 K20 ["Util"]
       75 GETTABLEKS                       R12 R12 K25 ["StudioUri"]
       77 GETTABLEKS                       R13 R3 K26 ["RoactStudioWidgets"]
       79 GETIMPORT                        R14 K12 [require]
       81 GETTABLEKS                       R15 R13 K27 ["Hyperlink"]
       83 CALL                             R14 1 1
       84 GETTABLEKS                       R15 R7 K28 ["ContextServices"]
       86 GETTABLEKS                       R16 R15 K29 ["withContext"]
       88 GETIMPORT                        R17 K12 [require]
       90 GETTABLEKS                       R18 R3 K13 ["Src"]
       92 GETTABLEKS                       R18 R18 K28 ["ContextServices"]
       94 GETTABLEKS                       R18 R18 K30 ["Dialog"]
       96 CALL                             R17 1 1
       97 GETIMPORT                        R18 K12 [require]
       99 GETTABLEKS                       R19 R3 K13 ["Src"]
      101 GETTABLEKS                       R19 R19 K20 ["Util"]
      103 GETTABLEKS                       R19 R19 K31 ["DEPRECATED_Constants"]
      105 CALL                             R18 1 1
      106 GETIMPORT                        R19 K12 [require]
      108 GETTABLEKS                       R20 R3 K13 ["Src"]
      110 GETTABLEKS                       R20 R20 K20 ["Util"]
      112 GETTABLEKS                       R20 R20 K32 ["isEmpty"]
      114 CALL                             R19 1 1
      115 GETIMPORT                        R20 K12 [require]
      117 GETTABLEKS                       R21 R3 K13 ["Src"]
      119 GETTABLEKS                       R21 R21 K23 ["Components"]
      121 GETTABLEKS                       R21 R21 K33 ["ButtonBar"]
      123 CALL                             R20 1 1
      124 GETIMPORT                        R21 K12 [require]
      126 GETTABLEKS                       R22 R3 K13 ["Src"]
      128 GETTABLEKS                       R22 R22 K34 ["Thunks"]
      130 GETTABLEKS                       R22 R22 K35 ["ConfirmAndSaveChanges"]
      132 CALL                             R21 1 1
      133 GETIMPORT                        R22 K12 [require]
      135 GETTABLEKS                       R23 R3 K13 ["Src"]
      137 GETTABLEKS                       R23 R23 K34 ["Thunks"]
      139 GETTABLEKS                       R23 R23 K36 ["PostContactEmail"]
      141 CALL                             R22 1 1
      142 GETIMPORT                        R23 K12 [require]
      144 GETTABLEKS                       R24 R3 K13 ["Src"]
      146 GETTABLEKS                       R24 R24 K20 ["Util"]
      148 GETTABLEKS                       R24 R24 K37 ["CurrentStatus"]
      150 CALL                             R23 1 1
      151 GETTABLEKS                       R24 R7 K38 ["UI"]
      153 GETTABLEKS                       R24 R24 K24 ["TextInputDialog"]
      155 GETIMPORT                        R25 K12 [require]
      157 GETTABLEKS                       R26 R3 K13 ["Src"]
      159 GETTABLEKS                       R26 R26 K20 ["Util"]
      161 GETTABLEKS                       R26 R26 K39 ["GameSettingsUtilities"]
      163 CALL                             R25 1 1
      164 GETTABLEKS                       R25 R25 K40 ["shouldShowDevPublishLocations"]
      166 GETIMPORT                        R26 K12 [require]
      168 GETTABLEKS                       R27 R3 K13 ["Src"]
      170 GETTABLEKS                       R27 R27 K20 ["Util"]
      172 GETTABLEKS                       R27 R27 K39 ["GameSettingsUtilities"]
      174 CALL                             R26 1 1
      175 GETTABLEKS                       R26 R26 K41 ["sendAnalyticsToKibana"]
      177 GETIMPORT                        R27 K12 [require]
      179 GETTABLEKS                       R28 R3 K13 ["Src"]
      181 GETTABLEKS                       R28 R28 K20 ["Util"]
      183 GETTABLEKS                       R28 R28 K42 ["KeyProvider"]
      185 CALL                             R27 1 1
      186 GETTABLEKS                       R28 R27 K43 ["getOptInLocationsKeyName"]
      188 CALL                             R28 0 1
      189 GETTABLEKS                       R29 R27 K44 ["getChinaKeyName"]
      191 CALL                             R29 0 1
      192 GETTABLEKS                       R30 R27 K45 ["getSelectedKeyName"]
      194 CALL                             R30 0 1
      195 GETTABLEKS                       R31 R27 K46 ["getFooterKeyName"]
      197 CALL                             R31 0 1
      198 GETTABLEKS                       R32 R27 K47 ["getLuobuStudioDevPublishKeyName"]
      200 CALL                             R32 0 1
      201 GETTABLEKS                       R33 R5 K48 ["PureComponent"]
      203 LOADK                            R35 K49 ["Footer"]
      204 NAMECALL                         R33 R33 K50 ["extend"]
      206 CALL                             R33 2 1
      207 GETIMPORT                        R34 K1 [game]
      209 LOADK                            R36 K51 ["GuiService"]
      210 NAMECALL                         R34 R34 K52 ["GetService"]
      212 CALL                             R34 2 1
      213 DUPCLOSURE                       R35 K53 [PROTO_1]
      214 SETTABLEKS                       R35 R33 K54 ["saveAllSettings"]
      216 DUPCLOSURE                       R35 K55 [PROTO_5]
      217 CAPTURE                          VAL R29
      218 CAPTURE                          VAL R30
      219 CAPTURE                          VAL R28
      220 CAPTURE                          VAL R26
      221 CAPTURE                          VAL R32
      222 CAPTURE                          VAL R0
      223 CAPTURE                          VAL R31
      224 SETTABLEKS                       R35 R33 K56 ["init"]
      226 DUPCLOSURE                       R35 K57 [PROTO_11]
      227 CAPTURE                          VAL R4
      228 CAPTURE                          VAL R28
      229 CAPTURE                          VAL R5
      230 CAPTURE                          VAL R11
      231 CAPTURE                          VAL R12
      232 CAPTURE                          VAL R24
      233 CAPTURE                          VAL R1
      234 CAPTURE                          VAL R18
      235 CAPTURE                          VAL R14
      236 CAPTURE                          VAL R34
      237 CAPTURE                          VAL R2
      238 CAPTURE                          VAL R20
      239 CAPTURE                          VAL R25
      240 CAPTURE                          VAL R29
      241 CAPTURE                          VAL R30
      242 CAPTURE                          VAL R26
      243 CAPTURE                          VAL R32
      244 CAPTURE                          VAL R0
      245 CAPTURE                          VAL R31
      246 SETTABLEKS                       R35 R33 K58 ["render"]
      248 MOVE                             R35 R16
      249 DUPTABLE                         R36 K62 [{"Stylizer", "Localization", "Dialog", "Plugin"}]
      250 GETTABLEKS                       R37 R15 K59 ["Stylizer"]
      252 SETTABLEKS                       R37 R36 K59 ["Stylizer"]
      254 GETTABLEKS                       R37 R15 K60 ["Localization"]
      256 SETTABLEKS                       R37 R36 K60 ["Localization"]
      258 SETTABLEKS                       R17 R36 K30 ["Dialog"]
      260 GETTABLEKS                       R37 R15 K61 ["Plugin"]
      262 SETTABLEKS                       R37 R36 K61 ["Plugin"]
      264 CALL                             R35 1 1
      265 MOVE                             R36 R33
      266 CALL                             R35 1 1
      267 MOVE                             R33 R35
      268 GETTABLEKS                       R35 R6 K63 ["connect"]
      270 DUPCLOSURE                       R36 K64 [PROTO_12]
      271 CAPTURE                          VAL R19
      272 CAPTURE                          VAL R23
      273 CAPTURE                          VAL R28
      274 DUPCLOSURE                       R37 K65 [PROTO_15]
      275 CAPTURE                          VAL R21
      276 CAPTURE                          VAL R9
      277 CAPTURE                          VAL R22
      278 CALL                             R35 2 1
      279 MOVE                             R36 R33
      280 CALL                             R35 1 1
      281 MOVE                             R33 R35
      282 RETURN                           R33 1
