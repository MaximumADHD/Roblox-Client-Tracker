PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETTABLEKS                       R2 R0 K2 ["text"]
        8 JUMPIFNOTEQKS                    R2 K3 [""] ; [+3]
       10 LOADNIL                          R2
       11 RETURN                           R2 1
       12 GETTABLEKS                       R2 R0 K4 ["role"]
       14 JUMPIFNOTEQKS                    R2 K5 ["user"] ; [+56]
       16 GETTABLEKS                       R2 R1 K6 ["Typography"]
       18 GETTABLEKS                       R2 R2 K7 ["BodySmall"]
       20 GETTABLEKS                       R3 R1 K8 ["Color"]
       22 GETTABLEKS                       R3 R3 K9 ["Content"]
       24 GETTABLEKS                       R3 R3 K10 ["Emphasis"]
       26 GETUPVAL                         R4 1
       27 LOADK                            R5 K11 ["TextBox"]
       28 DUPTABLE                         R6 K31 [{["Text"], ["AutomaticSize"], ["FontFace"], ["TextSize"], ["LineHeight"], ["TextColor3"], ["TextTransparency"], ["TextXAlignment"], ["TextWrapped"] = True, ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["ClearTextOnFocus"] = False, ["TextEditable"] = False, ["RichText"] = True, ["LayoutOrder"]}]
       29 GETUPVAL                         R7 2
       30 GETTABLEKS                       R8 R0 K2 ["text"]
       32 CALL                             R7 1 1
       33 SETTABLEKS                       R7 R6 K12 ["Text"]
       35 GETIMPORT                        R7 K34 [Enum.AutomaticSize.XY]
       37 SETTABLEKS                       R7 R6 K13 ["AutomaticSize"]
       39 GETUPVAL                         R7 3
       40 GETTABLEKS                       R8 R2 K35 ["Font"]
       42 CALL                             R7 1 1
       43 SETTABLEKS                       R7 R6 K14 ["FontFace"]
       45 GETTABLEKS                       R7 R2 K36 ["FontSize"]
       47 SETTABLEKS                       R7 R6 K15 ["TextSize"]
       49 GETTABLEKS                       R7 R2 K16 ["LineHeight"]
       51 SETTABLEKS                       R7 R6 K16 ["LineHeight"]
       53 GETTABLEKS                       R7 R3 K37 ["Color3"]
       55 SETTABLEKS                       R7 R6 K17 ["TextColor3"]
       57 GETTABLEKS                       R7 R3 K38 ["Transparency"]
       59 SETTABLEKS                       R7 R6 K18 ["TextTransparency"]
       61 GETIMPORT                        R7 K40 [Enum.TextXAlignment.Left]
       63 SETTABLEKS                       R7 R6 K19 ["TextXAlignment"]
       65 GETTABLEKS                       R7 R0 K30 ["LayoutOrder"]
       67 SETTABLEKS                       R7 R6 K30 ["LayoutOrder"]
       69 CALL                             R4 2 -1
       70 RETURN                           R4 -1
       71 GETUPVAL                         R2 1
       72 GETUPVAL                         R3 4
       73 DUPTABLE                         R4 K44 [{"markdown", "messageId", "isStreaming", "LayoutOrder"}]
       74 GETTABLEKS                       R5 R0 K2 ["text"]
       76 SETTABLEKS                       R5 R4 K41 ["markdown"]
       78 GETTABLEKS                       R5 R0 K42 ["messageId"]
       80 SETTABLEKS                       R5 R4 K42 ["messageId"]
       82 GETUPVAL                         R6 5
       83 GETTABLEKS                       R6 R6 K45 ["FFlagAssistantMarkdownStreaming"]
       85 JUMPIFNOT                        R6 ; [+4]
       86 GETUPVAL                         R5 6
       87 MOVE                             R6 R0
       88 CALL                             R5 1 1
       89 JUMP                             ; [+1]
       90 LOADNIL                          R5
       91 SETTABLEKS                       R5 R4 K43 ["isStreaming"]
       93 GETTABLEKS                       R5 R0 K30 ["LayoutOrder"]
       95 SETTABLEKS                       R5 R4 K30 ["LayoutOrder"]
       97 CALL                             R2 2 -1
       98 RETURN                           R2 -1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["text"]
        2 RETURN                           R1 1

PROTO_2:
        0 NEWTABLE                         R1 0 0
        2 RETURN                           R1 1

PROTO_3:
        0 LOADK                            R2 K0 [""]
        1 GETTABLEKS                       R3 R1 K1 ["textContent"]
        3 JUMPIFNOT                        R3 ; [+4]
        4 GETTABLEKS                       R3 R1 K1 ["textContent"]
        6 GETTABLEKS                       R2 R3 K2 ["text"]
        8 DUPTABLE                         R3 K5 [{["type"] = "Text", ["text"]}]
        9 SETTABLEKS                       R2 R3 K2 ["text"]
       11 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Foundation"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["React"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R0 K9 ["Flags"]
       23 CALL                             R4 1 1
       24 GETTABLEKS                       R5 R2 K10 ["Utility"]
       26 GETTABLEKS                       R5 R5 K11 ["normalizeFontFace"]
       28 GETIMPORT                        R6 K6 [require]
       30 GETTABLEKS                       R7 R0 K12 ["Components"]
       32 GETTABLEKS                       R7 R7 K13 ["MarkdownText"]
       34 CALL                             R6 1 1
       35 GETIMPORT                        R7 K6 [require]
       37 GETTABLEKS                       R8 R0 K14 ["Util"]
       39 GETTABLEKS                       R8 R8 K15 ["Serializer"]
       41 GETTABLEKS                       R8 R8 K16 ["SerializerTypes"]
       43 CALL                             R7 1 1
       44 GETIMPORT                        R8 K6 [require]
       46 GETTABLEKS                       R9 R0 K17 ["Types"]
       48 CALL                             R8 1 1
       49 GETIMPORT                        R9 K6 [require]
       51 GETTABLEKS                       R10 R0 K14 ["Util"]
       53 GETTABLEKS                       R10 R10 K18 ["capDisplayText"]
       55 CALL                             R9 1 1
       56 GETIMPORT                        R10 K6 [require]
       58 GETTABLEKS                       R11 R0 K14 ["Util"]
       60 GETTABLEKS                       R11 R11 K19 ["isContentStreaming"]
       62 CALL                             R10 1 1
       63 GETTABLEKS                       R11 R3 K20 ["createElement"]
       65 DUPCLOSURE                       R12 K21 [PROTO_0]
       66 CAPTURE                          VAL R2
       67 CAPTURE                          VAL R11
       68 CAPTURE                          VAL R9
       69 CAPTURE                          VAL R5
       70 CAPTURE                          VAL R6
       71 CAPTURE                          VAL R4
       72 CAPTURE                          VAL R10
       73 DUPTABLE                         R13 K25 [{"getText", "toMeta", "fromMeta"}]
       74 DUPCLOSURE                       R14 K26 [PROTO_1]
       75 SETTABLEKS                       R14 R13 K22 ["getText"]
       77 DUPCLOSURE                       R14 K27 [PROTO_2]
       78 SETTABLEKS                       R14 R13 K23 ["toMeta"]
       80 DUPCLOSURE                       R14 K28 [PROTO_3]
       81 SETTABLEKS                       R14 R13 K24 ["fromMeta"]
       83 DUPTABLE                         R14 K33 [{["Type"] = "Text", ["ContentWidget"], ["Serialization"]}]
       84 GETTABLEKS                       R15 R3 K34 ["memo"]
       86 MOVE                             R16 R12
       87 CALL                             R15 1 1
       88 SETTABLEKS                       R15 R14 K31 ["ContentWidget"]
       90 SETTABLEKS                       R13 R14 K32 ["Serialization"]
       92 RETURN                           R14 1
