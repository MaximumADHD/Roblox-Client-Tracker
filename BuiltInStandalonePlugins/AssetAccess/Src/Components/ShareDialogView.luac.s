PROTO_0:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 MOVE                             R3 R1
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 FORGPREP                         R3
        8 SETTABLE                         R7 R2 R6
        9 FORGLOOP                         R3 2 ; [-2]
       11 RETURN                           R2 1

PROTO_1:
        0 DUPTABLE                         R0 K2 [{"DialogComponent", "DialogUri"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["DialogComponent"]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K3 ["join"]
        7 GETUPVAL                         R2 2
        8 NAMECALL                         R2 R2 K4 ["GetUri"]
       10 CALL                             R2 1 1
       11 DUPTABLE                         R3 K9 [{["Category"] = "Widget", ["ItemId"] = "Dialog/SharePrompt"}]
       12 CALL                             R1 2 1
       13 SETTABLEKS                       R1 R0 K1 ["DialogUri"]
       15 RETURN                           R0 1

PROTO_2:
        0 DUPTABLE                         R0 K2 [{"DialogComponent", "DialogUri"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["DialogComponent"]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K3 ["join"]
        7 GETUPVAL                         R2 2
        8 NAMECALL                         R2 R2 K4 ["GetUri"]
       10 CALL                             R2 1 1
       11 DUPTABLE                         R3 K9 [{["Category"] = "Widget", ["ItemId"] = "Dialog/CantShare"}]
       12 CALL                             R1 2 1
       13 SETTABLEKS                       R1 R0 K1 ["DialogUri"]
       15 RETURN                           R0 1

PROTO_3:
        0 DUPTABLE                         R0 K2 [{"DialogComponent", "DialogUri"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["DialogComponent"]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K3 ["join"]
        7 GETUPVAL                         R2 2
        8 NAMECALL                         R2 R2 K4 ["GetUri"]
       10 CALL                             R2 1 1
       11 DUPTABLE                         R3 K9 [{["Category"] = "Widget", ["ItemId"] = "Dialog/UnexpectedError"}]
       12 CALL                             R1 2 1
       13 SETTABLEKS                       R1 R0 K1 ["DialogUri"]
       15 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 2
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+5]
        2 GETUPVAL                         R0 0
        3 GETTABLEKS                       R0 R0 K0 ["state"]
        5 JUMPIFNOTEQKS                    R0 K1 ["Inactive"] ; [+2]
        7 RETURN                           R0 0
        8 GETUPVAL                         R0 0
        9 GETTABLEKS                       R0 R0 K0 ["state"]
       11 JUMPIFEQKS                       R0 K2 ["Prompt"] ; [+6]
       13 GETUPVAL                         R0 0
       14 GETTABLEKS                       R0 R0 K0 ["state"]
       16 JUMPIFNOTEQKS                    R0 K3 ["Sharing"] ; [+4]
       18 GETUPVAL                         R0 1
       19 CALL                             R0 0 0
       20 JUMP                             ; [+15]
       21 GETUPVAL                         R0 0
       22 GETTABLEKS                       R0 R0 K0 ["state"]
       24 JUMPIFNOTEQKS                    R0 K4 ["CantShare"] ; [+4]
       26 GETUPVAL                         R0 2
       27 CALL                             R0 0 0
       28 JUMP                             ; [+7]
       29 GETUPVAL                         R0 0
       30 GETTABLEKS                       R0 R0 K0 ["state"]
       32 JUMPIFNOTEQKS                    R0 K5 ["UnexpectedError"] ; [+3]
       34 GETUPVAL                         R0 3
       35 CALL                             R0 0 0
       36 NEWCLOSURE                       R0 P0
       37 CAPTURE                          UPVAL U4
       38 CAPTURE                          UPVAL U5
       39 CAPTURE                          UPVAL U6
       40 RETURN                           R0 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["use"]
        3 CALL                             R0 0 1
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K0 ["use"]
        7 CALL                             R1 0 1
        8 NAMECALL                         R1 R1 K1 ["get"]
       10 CALL                             R1 1 1
       11 GETUPVAL                         R2 2
       12 CALL                             R2 0 3
       13 NEWTABLE                         R5 0 0
       15 JUMPIFNOT                        R2 ; [+14]
       16 GETTABLEKS                       R6 R2 K2 ["state"]
       18 JUMPIFEQKS                       R6 K3 ["Prompt"] ; [+9]
       20 GETTABLEKS                       R6 R2 K2 ["state"]
       22 JUMPIFEQKS                       R6 K4 ["Sharing"] ; [+5]
       24 GETTABLEKS                       R6 R2 K2 ["state"]
       26 JUMPIFNOTEQKS                    R6 K5 ["CantShare"] ; [+3]
       28 GETTABLEKS                       R5 R2 K6 ["assetModels"]
       30 GETUPVAL                         R6 3
       31 GETTABLEKS                       R6 R6 K7 ["useMemo"]
       33 NEWCLOSURE                       R7 P0
       34 CAPTURE                          UPVAL U4
       35 CAPTURE                          UPVAL U5
       36 CAPTURE                          VAL R1
       37 NEWTABLE                         R8 0 1
       39 MOVE                             R9 R1
       40 SETLIST                          R8 R9 1 [1]
       42 CALL                             R6 2 1
       43 GETUPVAL                         R7 3
       44 GETTABLEKS                       R7 R7 K7 ["useMemo"]
       46 NEWCLOSURE                       R8 P1
       47 CAPTURE                          UPVAL U4
       48 CAPTURE                          UPVAL U5
       49 CAPTURE                          VAL R1
       50 NEWTABLE                         R9 0 1
       52 MOVE                             R10 R1
       53 SETLIST                          R9 R10 1 [1]
       55 CALL                             R7 2 1
       56 GETUPVAL                         R8 3
       57 GETTABLEKS                       R8 R8 K7 ["useMemo"]
       59 NEWCLOSURE                       R9 P2
       60 CAPTURE                          UPVAL U4
       61 CAPTURE                          UPVAL U5
       62 CAPTURE                          VAL R1
       63 NEWTABLE                         R10 0 1
       65 MOVE                             R11 R1
       66 SETLIST                          R10 R11 1 [1]
       68 CALL                             R8 2 1
       69 GETUPVAL                         R9 6
       70 DUPTABLE                         R10 K21 [{["Intent"] = "Warning", ["Heading"], ["Body"], ["Contents"], ["ActionPrimary"], ["ActionSecondary"], ["Modal"] = True, ["OnClosed"], ["Width"] = 727, ["MigrateToStudioFoundation"]}]
       71 LOADK                            R13 K22 ["ShareDialogView"]
       72 LOADK                            R14 K23 ["PromptHeading"]
       73 NAMECALL                         R11 R0 K24 ["getText"]
       75 CALL                             R11 3 1
       76 SETTABLEKS                       R11 R10 K10 ["Heading"]
       78 LOADK                            R13 K22 ["ShareDialogView"]
       79 LOADK                            R14 K25 ["PromptBody"]
       80 NAMECALL                         R11 R0 K24 ["getText"]
       82 CALL                             R11 3 1
       83 SETTABLEKS                       R11 R10 K11 ["Body"]
       85 GETUPVAL                         R11 3
       86 GETTABLEKS                       R11 R11 K26 ["createElement"]
       88 GETUPVAL                         R12 7
       89 DUPTABLE                         R13 K28 [{"AssetModels"}]
       90 SETTABLEKS                       R5 R13 K27 ["AssetModels"]
       92 CALL                             R11 2 1
       93 SETTABLEKS                       R11 R10 K12 ["Contents"]
       95 JUMPIFNOT                        R2 ; [+25]
       96 GETTABLEKS                       R12 R2 K2 ["state"]
       98 JUMPIFNOTEQKS                    R12 K3 ["Prompt"] ; [+22]
      100 DUPTABLE                         R11 K32 [{"Label", "OnActivated", "Enabled"}]
      101 LOADK                            R14 K22 ["ShareDialogView"]
      102 LOADK                            R15 K33 ["PromptActionShare"]
      103 NAMECALL                         R12 R0 K24 ["getText"]
      105 CALL                             R12 3 1
      106 SETTABLEKS                       R12 R11 K29 ["Label"]
      108 SETTABLEKS                       R3 R11 K30 ["OnActivated"]
      110 GETIMPORT                        R13 K35 [next]
      112 MOVE                             R14 R5
      113 CALL                             R13 1 1
      114 JUMPIFNOTEQKNIL                  R13 ; [+2]
      116 LOADB                            R12 0 +1
      117 LOADB                            R12 1
      118 SETTABLEKS                       R12 R11 K31 ["Enabled"]
      120 JUMP                             ; [+15]
      121 JUMPIFNOT                        R2 ; [+13]
      122 GETTABLEKS                       R12 R2 K2 ["state"]
      124 JUMPIFNOTEQKS                    R12 K4 ["Sharing"] ; [+10]
      126 DUPTABLE                         R11 K37 [{["Label"], ["Enabled"] = False}]
      127 LOADK                            R14 K22 ["ShareDialogView"]
      128 LOADK                            R15 K38 ["PromptActionSharing"]
      129 NAMECALL                         R12 R0 K24 ["getText"]
      131 CALL                             R12 3 1
      132 SETTABLEKS                       R12 R11 K29 ["Label"]
      134 JUMP                             ; [+1]
      135 LOADNIL                          R11
      136 SETTABLEKS                       R11 R10 K13 ["ActionPrimary"]
      138 GETUPVAL                         R12 8
      139 GETTABLEKS                       R12 R12 K39 ["CLOSE"]
      141 DUPTABLE                         R13 K40 [{"OnActivated"}]
      142 SETTABLEKS                       R4 R13 K30 ["OnActivated"]
      144 GETIMPORT                        R14 K43 [table.clone]
      146 MOVE                             R15 R12
      147 CALL                             R14 1 1
      148 MOVE                             R11 R14
      149 MOVE                             R14 R13
      150 LOADNIL                          R15
      151 LOADNIL                          R16
      152 FORGPREP                         R14
      153 SETTABLE                         R18 R11 R17
      154 FORGLOOP                         R14 2 ; [-2]
      156 SETTABLEKS                       R11 R10 K14 ["ActionSecondary"]
      158 SETTABLEKS                       R4 R10 K17 ["OnClosed"]
      160 SETTABLEKS                       R6 R10 K20 ["MigrateToStudioFoundation"]
      162 CALL                             R9 1 2
      163 GETUPVAL                         R11 6
      164 DUPTABLE                         R12 K45 [{["Intent"] = "Error", ["Heading"], ["Body"], ["Contents"], ["ActionPrimary"], ["Modal"] = True, ["OnClosed"], ["Width"] = 727, ["MigrateToStudioFoundation"]}]
      165 LOADK                            R15 K22 ["ShareDialogView"]
      166 LOADK                            R16 K46 ["CantShareHeading"]
      167 NAMECALL                         R13 R0 K24 ["getText"]
      169 CALL                             R13 3 1
      170 SETTABLEKS                       R13 R12 K10 ["Heading"]
      172 LOADK                            R15 K22 ["ShareDialogView"]
      173 LOADK                            R16 K47 ["CantShareBody"]
      174 NAMECALL                         R13 R0 K24 ["getText"]
      176 CALL                             R13 3 1
      177 SETTABLEKS                       R13 R12 K11 ["Body"]
      179 GETUPVAL                         R13 3
      180 GETTABLEKS                       R13 R13 K26 ["createElement"]
      182 GETUPVAL                         R14 7
      183 DUPTABLE                         R15 K28 [{"AssetModels"}]
      184 SETTABLEKS                       R5 R15 K27 ["AssetModels"]
      186 CALL                             R13 2 1
      187 SETTABLEKS                       R13 R12 K12 ["Contents"]
      189 GETUPVAL                         R14 8
      190 GETTABLEKS                       R14 R14 K48 ["OK"]
      192 DUPTABLE                         R15 K40 [{"OnActivated"}]
      193 SETTABLEKS                       R4 R15 K30 ["OnActivated"]
      195 GETIMPORT                        R16 K43 [table.clone]
      197 MOVE                             R17 R14
      198 CALL                             R16 1 1
      199 MOVE                             R13 R16
      200 MOVE                             R16 R15
      201 LOADNIL                          R17
      202 LOADNIL                          R18
      203 FORGPREP                         R16
      204 SETTABLE                         R20 R13 R19
      205 FORGLOOP                         R16 2 ; [-2]
      207 SETTABLEKS                       R13 R12 K13 ["ActionPrimary"]
      209 SETTABLEKS                       R4 R12 K17 ["OnClosed"]
      211 SETTABLEKS                       R7 R12 K20 ["MigrateToStudioFoundation"]
      213 CALL                             R11 1 2
      214 GETUPVAL                         R13 6
      215 DUPTABLE                         R14 K49 [{["Intent"] = "Error", ["Heading"], ["Body"], ["ActionPrimary"], ["Modal"] = True, ["OnClosed"], ["MigrateToStudioFoundation"]}]
      216 LOADK                            R17 K22 ["ShareDialogView"]
      217 LOADK                            R18 K50 ["UnexpectedErrorHeading"]
      218 NAMECALL                         R15 R0 K24 ["getText"]
      220 CALL                             R15 3 1
      221 SETTABLEKS                       R15 R14 K10 ["Heading"]
      223 LOADK                            R17 K22 ["ShareDialogView"]
      224 LOADK                            R18 K51 ["UnexpectedErrorBody"]
      225 NAMECALL                         R15 R0 K24 ["getText"]
      227 CALL                             R15 3 1
      228 SETTABLEKS                       R15 R14 K11 ["Body"]
      230 GETUPVAL                         R16 8
      231 GETTABLEKS                       R16 R16 K48 ["OK"]
      233 DUPTABLE                         R17 K40 [{"OnActivated"}]
      234 SETTABLEKS                       R4 R17 K30 ["OnActivated"]
      236 GETIMPORT                        R18 K43 [table.clone]
      238 MOVE                             R19 R16
      239 CALL                             R18 1 1
      240 MOVE                             R15 R18
      241 MOVE                             R18 R17
      242 LOADNIL                          R19
      243 LOADNIL                          R20
      244 FORGPREP                         R18
      245 SETTABLE                         R22 R15 R21
      246 FORGLOOP                         R18 2 ; [-2]
      248 SETTABLEKS                       R15 R14 K13 ["ActionPrimary"]
      250 SETTABLEKS                       R4 R14 K17 ["OnClosed"]
      252 SETTABLEKS                       R8 R14 K20 ["MigrateToStudioFoundation"]
      254 CALL                             R13 1 2
      255 GETUPVAL                         R15 3
      256 GETTABLEKS                       R15 R15 K52 ["useEffect"]
      258 NEWCLOSURE                       R16 P3
      259 CAPTURE                          VAL R2
      260 CAPTURE                          VAL R9
      261 CAPTURE                          VAL R11
      262 CAPTURE                          VAL R13
      263 CAPTURE                          VAL R10
      264 CAPTURE                          VAL R12
      265 CAPTURE                          VAL R14
      266 NEWTABLE                         R17 0 1
      268 JUMPIFNOT                        R2 ; [+3]
      269 GETTABLEKS                       R18 R2 K2 ["state"]
      271 JUMP                             ; [+1]
      272 LOADK                            R18 K53 ["Inactive"]
      273 SETLIST                          R17 R18 1 [1]
      275 CALL                             R15 2 0
      276 LOADNIL                          R15
      277 RETURN                           R15 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetAccess"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R1 K10 ["Util"]
       30 GETTABLEKS                       R4 R4 K11 ["DialogAction"]
       32 GETTABLEKS                       R5 R1 K12 ["ContextServices"]
       34 GETTABLEKS                       R5 R5 K13 ["Localization"]
       36 GETTABLEKS                       R6 R1 K12 ["ContextServices"]
       38 GETTABLEKS                       R6 R6 K14 ["Plugin"]
       40 GETTABLEKS                       R7 R1 K15 ["UI"]
       42 GETTABLEKS                       R7 R7 K16 ["Hooks"]
       44 GETTABLEKS                       R7 R7 K17 ["RESTRICTED_useDialog"]
       46 GETTABLEKS                       R8 R3 K18 ["Components"]
       48 GETTABLEKS                       R8 R8 K19 ["Dialog"]
       50 GETTABLEKS                       R9 R3 K10 ["Util"]
       52 GETTABLEKS                       R9 R9 K20 ["StudioUri"]
       54 GETIMPORT                        R10 K5 [require]
       56 GETTABLEKS                       R11 R0 K21 ["Src"]
       58 GETTABLEKS                       R11 R11 K18 ["Components"]
       60 GETTABLEKS                       R11 R11 K22 ["AssetMetadataTable"]
       62 CALL                             R10 1 1
       63 GETIMPORT                        R11 K5 [require]
       65 GETTABLEKS                       R12 R0 K21 ["Src"]
       67 GETTABLEKS                       R12 R12 K16 ["Hooks"]
       69 GETTABLEKS                       R12 R12 K23 ["useShareDialogModel"]
       71 CALL                             R11 1 1
       72 DUPCLOSURE                       R12 K24 [PROTO_0]
       73 DUPCLOSURE                       R13 K25 [PROTO_6]
       74 CAPTURE                          VAL R5
       75 CAPTURE                          VAL R6
       76 CAPTURE                          VAL R11
       77 CAPTURE                          VAL R2
       78 CAPTURE                          VAL R8
       79 CAPTURE                          VAL R9
       80 CAPTURE                          VAL R7
       81 CAPTURE                          VAL R10
       82 CAPTURE                          VAL R4
       83 RETURN                           R13 1
