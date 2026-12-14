PROTO_0:
        0 NEWTABLE                         R2 4 0
        2 SETTABLEKS                       R0 R2 K0 ["plugin"]
        4 JUMPIFNOT                        R1 ; [+5]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["mock"]
        8 CALL                             R3 0 1
        9 JUMP                             ; [+11]
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K2 ["new"]
       13 DUPTABLE                         R4 K7 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "AssetImporter"}]
       14 GETUPVAL                         R5 1
       15 SETTABLEKS                       R5 R4 K3 ["stringResourceTable"]
       17 GETUPVAL                         R5 2
       18 SETTABLEKS                       R5 R4 K4 ["translationResourceTable"]
       20 CALL                             R3 1 1
       21 SETTABLEKS                       R3 R2 K8 ["localization"]
       23 LOADNIL                          R3
       24 SETTABLEKS                       R3 R2 K9 ["actionConnection"]
       26 GETUPVAL                         R3 3
       27 GETTABLEKS                       R3 R3 K2 ["new"]
       29 MOVE                             R4 R0
       30 LOADNIL                          R5
       31 GETTABLEKS                       R6 R2 K8 ["localization"]
       33 MOVE                             R7 R1
       34 CALL                             R3 4 1
       35 SETTABLEKS                       R3 R2 K10 ["storelessPresetController"]
       37 GETUPVAL                         R5 4
       38 FASTCALL2                        SETMETATABLE R2 R5 ; [+4]
       40 MOVE                             R4 R2
       41 GETIMPORT                        R3 K12 [setmetatable]
       43 CALL                             R3 2 1
       44 RETURN                           R3 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["PickMeshFileWithPrompt"]
        3 CALL                             R0 1 1
        4 JUMPIFNOT                        R0 ; [+2]
        5 JUMPIFNOTEQKS                    R0 K1 [""] ; [+2]
        7 RETURN                           R0 0
        8 GETUPVAL                         R1 1
        9 MOVE                             R3 R0
       10 NAMECALL                         R1 R1 K2 ["run"]
       12 CALL                             R1 2 0
       13 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R2 R0 K0 ["plugin"]
        2 LOADK                            R4 K1 ["Actions"]
        3 NAMECALL                         R2 R2 K2 ["GetPluginComponent"]
        5 CALL                             R2 2 1
        6 DUPTABLE                         R3 K12 [{["Uri"], ["Enabled"] = True, ["Visible"] = True, ["Text"], ["Tooltip"], ["Icon"] = "3DImport", ["Shortcuts"]}]
        7 GETUPVAL                         R4 0
        8 SETTABLEKS                       R4 R3 K3 ["Uri"]
       10 GETTABLEKS                       R4 R0 K13 ["localization"]
       12 LOADK                            R6 K14 ["QuickImport"]
       13 LOADK                            R7 K15 ["ActionText"]
       14 NAMECALL                         R4 R4 K16 ["getText"]
       16 CALL                             R4 3 1
       17 SETTABLEKS                       R4 R3 K7 ["Text"]
       19 GETTABLEKS                       R4 R0 K13 ["localization"]
       21 LOADK                            R6 K14 ["QuickImport"]
       22 LOADK                            R7 K8 ["Tooltip"]
       23 NAMECALL                         R4 R4 K16 ["getText"]
       25 CALL                             R4 3 1
       26 SETTABLEKS                       R4 R3 K8 ["Tooltip"]
       28 NEWTABLE                         R4 0 1
       30 LOADK                            R5 K17 ["Alt+M"]
       31 SETLIST                          R4 R5 1 [1]
       33 SETTABLEKS                       R4 R3 K11 ["Shortcuts"]
       35 GETTABLEKS                       R4 R0 K18 ["actionConnection"]
       37 JUMPIFNOT                        R4 ; [+8]
       38 GETTABLEKS                       R4 R0 K18 ["actionConnection"]
       40 NAMECALL                         R4 R4 K19 ["Disconnect"]
       42 CALL                             R4 1 0
       43 LOADNIL                          R4
       44 SETTABLEKS                       R4 R0 K18 ["actionConnection"]
       46 MOVE                             R7 R3
       47 LOADB                            R8 1
       48 NAMECALL                         R5 R2 K20 ["CreateAsync"]
       50 CALL                             R5 3 1
       51 GETTABLEN                        R4 R5 1
       52 NEWCLOSURE                       R6 P0
       53 CAPTURE                          UPVAL U1
       54 CAPTURE                          VAL R0
       55 NAMECALL                         R4 R4 K21 ["Connect"]
       57 CALL                             R4 2 1
       58 SETTABLEKS                       R4 R0 K18 ["actionConnection"]
       60 JUMPIFNOT                        R1 ; [+2]
       61 MOVE                             R4 R1
       62 CALL                             R4 0 0
       63 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["actionConnection"]
        2 JUMPIFNOT                        R1 ; [+8]
        3 GETTABLEKS                       R1 R0 K0 ["actionConnection"]
        5 NAMECALL                         R1 R1 K1 ["Disconnect"]
        7 CALL                             R1 1 0
        8 LOADNIL                          R1
        9 SETTABLEKS                       R1 R0 K0 ["actionConnection"]
       11 GETTABLEKS                       R1 R0 K2 ["session"]
       13 JUMPIFNOT                        R1 ; [+8]
       14 GETTABLEKS                       R1 R0 K2 ["session"]
       16 NAMECALL                         R1 R1 K3 ["Cancel"]
       18 CALL                             R1 1 0
       19 LOADNIL                          R1
       20 SETTABLEKS                       R1 R0 K2 ["session"]
       22 RETURN                           R0 0

PROTO_4:
        0 GETIMPORT                        R3 K2 [Instance.new]
        2 LOADK                            R4 K3 ["Frame"]
        3 CALL                             R3 1 1
        4 GETUPVAL                         R4 0
        5 GETTABLEKS                       R4 R4 K4 ["createRoot"]
        7 MOVE                             R5 R3
        8 CALL                             R4 1 1
        9 MOVE                             R7 R4
       10 MOVE                             R8 R1
       11 MOVE                             R9 R2
       12 NAMECALL                         R5 R0 K5 ["_createFailureDialog"]
       14 CALL                             R5 4 1
       15 MOVE                             R8 R5
       16 NAMECALL                         R6 R4 K6 ["render"]
       18 CALL                             R6 2 0
       19 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R2
        2 NAMECALL                         R0 R0 K0 ["render"]
        4 CALL                             R0 2 0
        5 LOADNIL                          R0
        6 SETUPVAL                         R0 0
        7 RETURN                           R0 0

PROTO_6:
        0 JUMPIFNOTEQKS                    R0 K0 ["Retry"] ; [+14]
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R3
        4 NAMECALL                         R1 R1 K1 ["render"]
        6 CALL                             R1 2 0
        7 LOADNIL                          R1
        8 SETUPVAL                         R1 0
        9 GETUPVAL                         R1 1
       10 GETUPVAL                         R3 2
       11 NAMECALL                         R1 R1 K2 ["run"]
       13 CALL                             R1 2 0
       14 RETURN                           R0 0
       15 JUMPIFNOTEQKS                    R0 K3 ["Close"] ; [+8]
       17 GETUPVAL                         R1 0
       18 LOADNIL                          R3
       19 NAMECALL                         R1 R1 K1 ["render"]
       21 CALL                             R1 2 0
       22 LOADNIL                          R1
       23 SETUPVAL                         R1 0
       24 RETURN                           R0 0

PROTO_7:
        0 JUMPIFNOT                        R3 ; [+3]
        1 GETTABLEKS                       R4 R3 K0 ["ErrorMessages"]
        3 JUMP                             ; [+12]
        4 NEWTABLE                         R4 1 0
        6 GETUPVAL                         R5 0
        7 DUPTABLE                         R7 K6 [{["httpResponse"], ["simpleErrorMessage"] = "Corrupted", ["operationId"] = -1}]
        8 NEWTABLE                         R8 0 0
       10 SETTABLEKS                       R8 R7 K1 ["httpResponse"]
       12 NAMECALL                         R5 R5 K7 ["JSONEncode"]
       14 CALL                             R5 2 1
       15 SETTABLE                         R5 R4 R2
       16 NEWTABLE                         R5 0 2
       18 DUPTABLE                         R6 K13 [{["Key"] = "Retry", ["Text"], ["Style"] = "RoundPrimary"}]
       19 GETTABLEKS                       R7 R0 K14 ["localization"]
       21 LOADK                            R9 K15 ["Plugin"]
       22 LOADK                            R10 K9 ["Retry"]
       23 NAMECALL                         R7 R7 K16 ["getText"]
       25 CALL                             R7 3 1
       26 SETTABLEKS                       R7 R6 K10 ["Text"]
       28 DUPTABLE                         R7 K18 [{["Key"] = "Close", ["Text"]}]
       29 GETTABLEKS                       R8 R0 K14 ["localization"]
       31 LOADK                            R10 K15 ["Plugin"]
       32 LOADK                            R11 K17 ["Close"]
       33 NAMECALL                         R8 R8 K16 ["getText"]
       35 CALL                             R8 3 1
       36 SETTABLEKS                       R8 R7 K10 ["Text"]
       38 SETLIST                          R5 R6 2 [1]
       40 NEWCLOSURE                       R6 P0
       41 CAPTURE                          REF R1
       42 NEWCLOSURE                       R7 P1
       43 CAPTURE                          REF R1
       44 CAPTURE                          VAL R0
       45 CAPTURE                          VAL R2
       46 GETUPVAL                         R8 1
       47 GETTABLEKS                       R8 R8 K19 ["createElement"]
       49 GETUPVAL                         R9 2
       50 DUPTABLE                         R10 K26 [{"Title", "Buttons", "OnClose", "OnButtonPressed", "MinContentSize", "DialogUri"}]
       51 GETTABLEKS                       R11 R0 K14 ["localization"]
       53 LOADK                            R13 K27 ["Error"]
       54 LOADK                            R14 K28 ["WindowTitle"]
       55 NAMECALL                         R11 R11 K16 ["getText"]
       57 CALL                             R11 3 1
       58 SETTABLEKS                       R11 R10 K20 ["Title"]
       60 SETTABLEKS                       R5 R10 K21 ["Buttons"]
       62 SETTABLEKS                       R6 R10 K22 ["OnClose"]
       64 SETTABLEKS                       R7 R10 K23 ["OnButtonPressed"]
       66 GETIMPORT                        R11 K31 [Vector2.new]
       68 LOADN                            R12 400
       69 LOADN                            R13 110
       70 CALL                             R11 2 1
       71 SETTABLEKS                       R11 R10 K24 ["MinContentSize"]
       73 GETUPVAL                         R11 3
       74 GETTABLEKS                       R11 R11 K32 ["fromWidget"]
       76 LOADK                            R12 K33 ["AssetImporter"]
       77 LOADK                            R13 K34 ["QuickImportFailure"]
       78 CALL                             R11 2 1
       79 SETTABLEKS                       R11 R10 K25 ["DialogUri"]
       81 DUPTABLE                         R11 K36 [{"Content"}]
       82 GETUPVAL                         R12 1
       83 GETTABLEKS                       R12 R12 K19 ["createElement"]
       85 GETUPVAL                         R13 4
       86 DUPTABLE                         R14 K42 [{["LayoutOrder"] = 1, ["ErrorMap"], ["ExistingPackageId"] = -1, ["UploadWidgetItem"]}]
       87 SETTABLEKS                       R4 R14 K39 ["ErrorMap"]
       89 GETUPVAL                         R15 5
       90 GETTABLEKS                       R15 R15 K30 ["new"]
       92 CALL                             R15 0 1
       93 SETTABLEKS                       R15 R14 K41 ["UploadWidgetItem"]
       95 CALL                             R12 2 1
       96 SETTABLEKS                       R12 R11 K35 ["Content"]
       98 CALL                             R8 3 -1
       99 CLOSEUPVALS                      R1
      100 RETURN                           R8 -1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+6]
        2 GETUPVAL                         R1 0
        3 NAMECALL                         R1 R1 K0 ["Disconnect"]
        5 CALL                             R1 1 0
        6 LOADNIL                          R1
        7 SETUPVAL                         R1 0
        8 JUMPIFNOT                        R0 ; [+13]
        9 GETTABLEKS                       R1 R0 K1 ["Succeeded"]
       11 JUMPIFEQKNIL                     R1 ; [+10]
       13 GETTABLEKS                       R1 R0 K1 ["Succeeded"]
       15 JUMPIF                           R1 ; [+6]
       16 GETUPVAL                         R1 1
       17 GETUPVAL                         R3 2
       18 MOVE                             R4 R0
       19 NAMECALL                         R1 R1 K2 ["_importFailed"]
       21 CALL                             R1 3 0
       22 GETUPVAL                         R1 3
       23 GETTABLEKS                       R2 R0 K3 ["AssetIds"]
       25 CALL                             R1 1 0
       26 GETUPVAL                         R1 4
       27 MOVE                             R2 R0
       28 GETUPVAL                         R3 5
       29 LOADB                            R4 1
       30 GETUPVAL                         R5 1
       31 GETTABLEKS                       R5 R5 K4 ["plugin"]
       33 CALL                             R1 4 1
       34 CALL                             R1 0 0
       35 GETUPVAL                         R1 6
       36 JUMPIFNOT                        R1 ; [+4]
       37 GETUPVAL                         R1 6
       38 GETTABLEKS                       R2 R0 K5 ["ErrorMessages"]
       40 CALL                             R1 1 0
       41 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["session"]
        3 NAMECALL                         R0 R0 K1 ["Upload"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R3 0
        1 MOVE                             R5 R1
        2 NAMECALL                         R3 R3 K0 ["StartSessionWithPathAsync"]
        4 CALL                             R3 2 1
        5 SETTABLEKS                       R3 R0 K1 ["session"]
        7 GETTABLEKS                       R4 R0 K1 ["session"]
        9 JUMPIFNOT                        R4 ; [+6]
       10 GETTABLEKS                       R3 R0 K1 ["session"]
       12 NAMECALL                         R3 R3 K2 ["GetImportTree"]
       14 CALL                             R3 1 1
       15 JUMP                             ; [+1]
       16 LOADNIL                          R3
       17 JUMPIF                           R3 ; [+5]
       18 MOVE                             R6 R1
       19 NAMECALL                         R4 R0 K3 ["_importFailed"]
       21 CALL                             R4 2 0
       22 RETURN                           R0 0
       23 LOADB                            R4 0
       24 SETTABLEKS                       R4 R3 K4 ["AddModelToInventory"]
       26 NAMECALL                         R4 R3 K5 ["GetDescendants"]
       28 CALL                             R4 1 3
       29 FORGPREP                         R4
       30 LOADK                            R11 K6 ["AnimationImportData"]
       31 NAMECALL                         R9 R8 K7 ["IsA"]
       33 CALL                             R9 2 1
       34 JUMPIFNOT                        R9 ; [+3]
       35 LOADB                            R9 0
       36 SETTABLEKS                       R9 R8 K8 ["ShouldImport"]
       38 FORGLOOP                         R4 2 ; [-9]
       40 GETTABLEKS                       R4 R0 K1 ["session"]
       42 LOADK                            R5 K9 ["QuickImport"]
       43 SETTABLEKS                       R5 R4 K10 ["UploadSource"]
       45 LOADNIL                          R4
       46 GETTABLEKS                       R5 R0 K1 ["session"]
       48 GETTABLEKS                       R5 R5 K11 ["UploadComplete"]
       50 NEWCLOSURE                       R7 P0
       51 CAPTURE                          REF R4
       52 CAPTURE                          VAL R0
       53 CAPTURE                          VAL R1
       54 CAPTURE                          UPVAL U1
       55 CAPTURE                          UPVAL U2
       56 CAPTURE                          VAL R3
       57 CAPTURE                          VAL R2
       58 NAMECALL                         R5 R5 K12 ["Connect"]
       60 CALL                             R5 2 1
       61 SETTABLEKS                       R5 R0 K13 ["uploadConnection"]
       63 GETIMPORT                        R5 K16 [task.spawn]
       65 NEWCLOSURE                       R6 P1
       66 CAPTURE                          VAL R0
       67 CALL                             R5 1 0
       68 CLOSEUPVALS                      R4
       69 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Utility"]
       13 GETTABLEKS                       R2 R2 K8 ["Services"]
       15 CALL                             R1 1 1
       16 GETTABLEKS                       R2 R1 K9 ["GetService"]
       18 LOADK                            R3 K10 ["AssetImportService"]
       19 CALL                             R2 1 1
       20 GETTABLEKS                       R3 R1 K9 ["GetService"]
       22 LOADK                            R4 K11 ["HttpService"]
       23 CALL                             R3 1 1
       24 GETIMPORT                        R4 K5 [require]
       26 GETTABLEKS                       R5 R0 K12 ["Packages"]
       28 GETTABLEKS                       R5 R5 K13 ["Framework"]
       30 CALL                             R4 1 1
       31 GETIMPORT                        R5 K5 [require]
       33 GETTABLEKS                       R6 R0 K12 ["Packages"]
       35 GETTABLEKS                       R6 R6 K14 ["ReactRoblox"]
       37 CALL                             R5 1 1
       38 GETIMPORT                        R6 K5 [require]
       40 GETTABLEKS                       R7 R0 K12 ["Packages"]
       42 GETTABLEKS                       R7 R7 K15 ["React"]
       44 CALL                             R6 1 1
       45 GETIMPORT                        R7 K5 [require]
       47 GETTABLEKS                       R8 R0 K12 ["Packages"]
       49 GETTABLEKS                       R8 R8 K16 ["StudioFoundation"]
       51 CALL                             R7 1 1
       52 GETTABLEKS                       R8 R4 K17 ["ContextServices"]
       54 GETTABLEKS                       R8 R8 K18 ["Localization"]
       56 GETTABLEKS                       R9 R7 K19 ["Util"]
       58 GETTABLEKS                       R9 R9 K20 ["StudioUri"]
       60 GETIMPORT                        R10 K5 [require]
       62 GETTABLEKS                       R11 R0 K6 ["Src"]
       64 GETTABLEKS                       R11 R11 K21 ["Types"]
       66 CALL                             R10 1 1
       67 GETIMPORT                        R11 K5 [require]
       69 GETTABLEKS                       R12 R0 K6 ["Src"]
       71 GETTABLEKS                       R12 R12 K22 ["Components"]
       73 GETTABLEKS                       R12 R12 K23 ["Dialogs"]
       75 GETTABLEKS                       R12 R12 K24 ["AdHocDialogue"]
       77 CALL                             R11 1 1
       78 GETIMPORT                        R12 K5 [require]
       80 GETTABLEKS                       R13 R0 K6 ["Src"]
       82 GETTABLEKS                       R13 R13 K22 ["Components"]
       84 GETTABLEKS                       R13 R13 K23 ["Dialogs"]
       86 GETTABLEKS                       R13 R13 K25 ["UploadWidgets"]
       88 GETTABLEKS                       R13 R13 K26 ["FailureWidget"]
       90 CALL                             R12 1 1
       91 GETIMPORT                        R13 K5 [require]
       93 GETTABLEKS                       R14 R0 K6 ["Src"]
       95 GETTABLEKS                       R14 R14 K21 ["Types"]
       97 GETTABLEKS                       R14 R14 K27 ["QueuedSession"]
       99 CALL                             R13 1 1
      100 GETIMPORT                        R14 K5 [require]
      102 GETTABLEKS                       R15 R0 K6 ["Src"]
      104 GETTABLEKS                       R15 R15 K28 ["Controllers"]
      106 GETTABLEKS                       R15 R15 K29 ["PresetController"]
      108 CALL                             R14 1 1
      109 GETIMPORT                        R15 K5 [require]
      111 GETTABLEKS                       R16 R0 K6 ["Src"]
      113 GETTABLEKS                       R16 R16 K30 ["Thunks"]
      115 GETTABLEKS                       R16 R16 K31 ["InsertModelInWorkspace"]
      117 CALL                             R15 1 1
      118 GETIMPORT                        R16 K5 [require]
      120 GETTABLEKS                       R17 R0 K6 ["Src"]
      122 GETTABLEKS                       R17 R17 K7 ["Utility"]
      124 GETTABLEKS                       R17 R17 K32 ["reportUploadedAssetId"]
      126 CALL                             R16 1 1
      127 GETTABLEKS                       R17 R0 K6 ["Src"]
      129 GETTABLEKS                       R17 R17 K33 ["Resources"]
      131 GETTABLEKS                       R17 R17 K18 ["Localization"]
      133 GETTABLEKS                       R17 R17 K34 ["LocalizedStrings"]
      135 GETTABLEKS                       R18 R0 K6 ["Src"]
      137 GETTABLEKS                       R18 R18 K33 ["Resources"]
      139 GETTABLEKS                       R18 R18 K18 ["Localization"]
      141 GETTABLEKS                       R18 R18 K35 ["SourceStrings"]
      143 GETIMPORT                        R19 K5 [require]
      145 GETTABLEKS                       R20 R0 K6 ["Src"]
      147 GETTABLEKS                       R20 R20 K36 ["QuickImporter"]
      149 GETTABLEKS                       R20 R20 K37 ["QuickImportActionUri"]
      151 CALL                             R19 1 1
      152 NEWTABLE                         R20 8 0
      154 SETTABLEKS                       R20 R20 K38 ["__index"]
      156 DUPCLOSURE                       R21 K39 [PROTO_0]
      157 CAPTURE                          VAL R8
      158 CAPTURE                          VAL R18
      159 CAPTURE                          VAL R17
      160 CAPTURE                          VAL R14
      161 CAPTURE                          VAL R20
      162 SETTABLEKS                       R21 R20 K40 ["new"]
      164 DUPCLOSURE                       R21 K41 [PROTO_2]
      165 CAPTURE                          VAL R19
      166 CAPTURE                          VAL R2
      167 SETTABLEKS                       R21 R20 K42 ["registerAction"]
      169 DUPCLOSURE                       R21 K43 [PROTO_3]
      170 SETTABLEKS                       R21 R20 K44 ["destroy"]
      172 DUPCLOSURE                       R21 K45 [PROTO_4]
      173 CAPTURE                          VAL R5
      174 SETTABLEKS                       R21 R20 K46 ["_importFailed"]
      176 DUPCLOSURE                       R21 K47 [PROTO_7]
      177 CAPTURE                          VAL R3
      178 CAPTURE                          VAL R6
      179 CAPTURE                          VAL R11
      180 CAPTURE                          VAL R9
      181 CAPTURE                          VAL R12
      182 CAPTURE                          VAL R13
      183 SETTABLEKS                       R21 R20 K48 ["_createFailureDialog"]
      185 DUPCLOSURE                       R21 K49 [PROTO_10]
      186 CAPTURE                          VAL R2
      187 CAPTURE                          VAL R16
      188 CAPTURE                          VAL R15
      189 SETTABLEKS                       R21 R20 K50 ["run"]
      191 RETURN                           R20 1
