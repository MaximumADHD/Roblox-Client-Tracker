PROTO_0:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K4 ["props"]
        8 GETTABLEKS                       R0 R0 K5 ["OnClose"]
       10 CALL                             R0 0 0
       11 RETURN                           R0 0

PROTO_1:
        0 DUPTABLE                         R1 K2 [{[1] = True}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 GETIMPORT                        R1 K5 [script]
        5 LOADK                            R3 K6 ["Plugin"]
        6 NAMECALL                         R1 R1 K7 ["FindFirstAncestorOfClass"]
        8 CALL                             R1 2 1
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K8 ["new"]
       12 MOVE                             R3 R1
       13 LOADNIL                          R4
       14 CALL                             R2 2 1
       15 SETTABLEKS                       R2 R0 K9 ["environment"]
       17 NEWCLOSURE                       R2 P0
       18 CAPTURE                          VAL R0
       19 SETTABLEKS                       R2 R0 K10 ["close"]
       21 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnButtonPressed"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Key"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["DialogUri"]
        4 JUMPIF                           R2 ; [+1]
        5 GETUPVAL                         R2 0
        6 LOADNIL                          R3
        7 NEWTABLE                         R4 0 0
        9 GETTABLEKS                       R5 R1 K2 ["Buttons"]
       11 JUMPIF                           R5 ; [+2]
       12 NEWTABLE                         R5 0 0
       14 LOADNIL                          R6
       15 LOADNIL                          R7
       16 FORGPREP                         R5
       17 DUPTABLE                         R10 K7 [{"uri", "text", "disabled", "onActivated"}]
       18 GETUPVAL                         R11 1
       19 GETTABLEKS                       R11 R11 K8 ["child"]
       21 MOVE                             R12 R2
       22 GETTABLEKS                       R14 R9 K9 ["Key"]
       24 FASTCALL1                        TOSTRING R14 ; [+2]
       25 GETIMPORT                        R13 K11 [tostring]
       27 CALL                             R13 1 1
       28 CALL                             R11 2 1
       29 SETTABLEKS                       R11 R10 K3 ["uri"]
       31 GETTABLEKS                       R11 R9 K12 ["Text"]
       33 SETTABLEKS                       R11 R10 K4 ["text"]
       35 GETTABLEKS                       R12 R9 K13 ["StyleModifier"]
       37 GETUPVAL                         R13 2
       38 GETTABLEKS                       R13 R13 K14 ["Disabled"]
       40 JUMPIFEQ                         R12 R13 ; [+2]
       42 LOADB                            R11 0 +1
       43 LOADB                            R11 1
       44 SETTABLEKS                       R11 R10 K5 ["disabled"]
       46 NEWCLOSURE                       R11 P0
       47 CAPTURE                          VAL R1
       48 CAPTURE                          VAL R9
       49 SETTABLEKS                       R11 R10 K6 ["onActivated"]
       51 JUMPIFNOTEQKNIL                  R3 ; [+13]
       53 GETTABLEKS                       R11 R9 K15 ["Style"]
       55 JUMPIFNOT                        R11 ; [+9]
       56 GETIMPORT                        R11 K18 [string.find]
       58 GETTABLEKS                       R12 R9 K15 ["Style"]
       60 LOADK                            R13 K19 ["Primary"]
       61 CALL                             R11 2 1
       62 JUMPIFNOT                        R11 ; [+2]
       63 MOVE                             R3 R10
       64 JUMP                             ; [+7]
       65 FASTCALL2                        TABLE_INSERT R4 R10 ; [+5]
       67 MOVE                             R12 R4
       68 MOVE                             R13 R10
       69 GETIMPORT                        R11 K22 [table.insert]
       71 CALL                             R11 2 0
       72 FORGLOOP                         R5 2 ; [-56]
       74 JUMPIFNOTEQKNIL                  R3 ; [+7]
       76 GETIMPORT                        R5 K24 [table.remove]
       78 MOVE                             R6 R4
       79 LOADN                            R7 1
       80 CALL                             R5 2 1
       81 MOVE                             R3 R5
       82 GETUPVAL                         R5 3
       83 GETTABLEKS                       R5 R5 K25 ["createElement"]
       85 GETUPVAL                         R6 4
       86 DUPTABLE                         R7 K41 [{["uri"], ["type"] = "Default", ["title"] = , ["windowTitle"], ["modal"] = False, ["resizable"] = True, ["minSize"], ["width"], ["primaryAction"], ["secondaryAction"], ["tertiaryAction"], ["escapeAction"]}]
       87 SETTABLEKS                       R2 R7 K3 ["uri"]
       89 GETTABLEKS                       R8 R1 K42 ["Title"]
       91 SETTABLEKS                       R8 R7 K30 ["windowTitle"]
       93 GETUPVAL                         R8 5
       94 GETTABLEKS                       R9 R1 K43 ["MinContentSize"]
       96 CALL                             R8 1 1
       97 SETTABLEKS                       R8 R7 K35 ["minSize"]
       99 GETTABLEKS                       R9 R1 K43 ["MinContentSize"]
      101 GETTABLEKS                       R9 R9 K45 ["X"]
      103 ADDK                             R8 R9 K44 [40]
      104 SETTABLEKS                       R8 R7 K36 ["width"]
      106 SETTABLEKS                       R3 R7 K37 ["primaryAction"]
      108 GETTABLEN                        R8 R4 1
      109 SETTABLEKS                       R8 R7 K38 ["secondaryAction"]
      111 GETTABLEN                        R8 R4 2
      112 SETTABLEKS                       R8 R7 K39 ["tertiaryAction"]
      114 DUPTABLE                         R8 K47 [{"uri", "onClose"}]
      115 GETUPVAL                         R9 1
      116 GETTABLEKS                       R9 R9 K8 ["child"]
      118 MOVE                             R10 R2
      119 LOADK                            R11 K48 ["Escape"]
      120 CALL                             R9 2 1
      121 SETTABLEKS                       R9 R8 K3 ["uri"]
      123 GETTABLEKS                       R9 R0 K49 ["close"]
      125 SETTABLEKS                       R9 R8 K46 ["onClose"]
      127 SETTABLEKS                       R8 R7 K40 ["escapeAction"]
      129 DUPTABLE                         R8 K51 [{"Contents"}]
      130 GETUPVAL                         R9 3
      131 GETTABLEKS                       R9 R9 K25 ["createElement"]
      133 LOADK                            R10 K52 ["Frame"]
      134 DUPTABLE                         R11 K56 [{["BackgroundTransparency"] = 1, ["Size"]}]
      135 GETIMPORT                        R12 K59 [UDim2.fromScale]
      137 LOADN                            R13 1
      138 LOADN                            R14 1
      139 CALL                             R12 2 1
      140 SETTABLEKS                       R12 R11 K55 ["Size"]
      142 GETTABLEKS                       R12 R1 K60 ["children"]
      144 CALL                             R9 3 1
      145 SETTABLEKS                       R9 R8 K50 ["Contents"]
      147 CALL                             R5 3 -1
      148 RETURN                           R5 -1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 LOADNIL                          R2
        3 GETUPVAL                         R3 0
        4 CALL                             R3 0 1
        5 JUMPIFNOT                        R3 ; [+10]
        6 GETTABLEKS                       R3 R0 K1 ["state"]
        8 GETTABLEKS                       R3 R3 K2 ["enabled"]
       10 JUMPIFNOT                        R3 ; [+40]
       11 NAMECALL                         R3 R0 K3 ["_renderFoundationDialog"]
       13 CALL                             R3 1 1
       14 MOVE                             R2 R3
       15 JUMP                             ; [+35]
       16 GETUPVAL                         R3 1
       17 GETTABLEKS                       R3 R3 K4 ["createElement"]
       19 GETUPVAL                         R4 2
       20 DUPTABLE                         R5 K15 [{["Enabled"], ["Modal"] = False, ["Resizable"] = True, ["Title"], ["Buttons"], ["OnClose"], ["OnButtonPressed"], ["MinContentSize"]}]
       21 GETTABLEKS                       R6 R0 K1 ["state"]
       23 GETTABLEKS                       R6 R6 K2 ["enabled"]
       25 SETTABLEKS                       R6 R5 K5 ["Enabled"]
       27 GETTABLEKS                       R6 R1 K10 ["Title"]
       29 SETTABLEKS                       R6 R5 K10 ["Title"]
       31 GETTABLEKS                       R6 R1 K11 ["Buttons"]
       33 SETTABLEKS                       R6 R5 K11 ["Buttons"]
       35 GETTABLEKS                       R6 R0 K16 ["close"]
       37 SETTABLEKS                       R6 R5 K12 ["OnClose"]
       39 GETTABLEKS                       R6 R1 K13 ["OnButtonPressed"]
       41 SETTABLEKS                       R6 R5 K13 ["OnButtonPressed"]
       43 GETTABLEKS                       R6 R1 K14 ["MinContentSize"]
       45 SETTABLEKS                       R6 R5 K14 ["MinContentSize"]
       47 GETTABLEKS                       R6 R1 K17 ["children"]
       49 CALL                             R3 3 1
       50 MOVE                             R2 R3
       51 GETUPVAL                         R3 3
       52 GETTABLEKS                       R3 R3 K18 ["provide"]
       54 GETTABLEKS                       R4 R0 K19 ["environment"]
       56 GETTABLEKS                       R4 R4 K20 ["contextItems"]
       58 DUPTABLE                         R5 K22 [{"Dialogue"}]
       59 SETTABLEKS                       R2 R5 K21 ["Dialogue"]
       61 CALL                             R3 2 -1
       62 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetImporter"]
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
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Controllers"]
       34 GETTABLEKS                       R5 R5 K12 ["Initialization"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K10 ["Src"]
       41 GETTABLEKS                       R6 R6 K13 ["Flags"]
       43 GETTABLEKS                       R6 R6 K14 ["getFFlagAssetImporterMigrateStyledDialog"]
       45 CALL                             R5 1 1
       46 GETTABLEKS                       R6 R1 K15 ["ContextServices"]
       48 GETTABLEKS                       R7 R1 K16 ["UI"]
       50 GETTABLEKS                       R7 R7 K17 ["StyledDialog"]
       52 GETTABLEKS                       R8 R1 K18 ["Util"]
       54 GETTABLEKS                       R8 R8 K19 ["StyleModifier"]
       56 GETTABLEKS                       R9 R3 K20 ["Components"]
       58 GETTABLEKS                       R9 R9 K21 ["Dialog"]
       60 GETTABLEKS                       R10 R3 K20 ["Components"]
       62 GETTABLEKS                       R10 R10 K22 ["getResizableDialogWindowSize"]
       64 GETTABLEKS                       R11 R3 K18 ["Util"]
       66 GETTABLEKS                       R11 R11 K23 ["StudioUri"]
       68 GETTABLEKS                       R12 R11 K24 ["fromWidget"]
       70 LOADK                            R13 K2 ["AssetImporter"]
       71 LOADK                            R14 K25 ["AdHocDialogue"]
       72 CALL                             R12 2 1
       73 GETTABLEKS                       R13 R2 K26 ["PureComponent"]
       75 LOADK                            R15 K25 ["AdHocDialogue"]
       76 NAMECALL                         R13 R13 K27 ["extend"]
       78 CALL                             R13 2 1
       79 DUPCLOSURE                       R14 K28 [PROTO_1]
       80 CAPTURE                          VAL R4
       81 SETTABLEKS                       R14 R13 K29 ["init"]
       83 DUPCLOSURE                       R14 K30 [PROTO_3]
       84 CAPTURE                          VAL R12
       85 CAPTURE                          VAL R11
       86 CAPTURE                          VAL R8
       87 CAPTURE                          VAL R2
       88 CAPTURE                          VAL R9
       89 CAPTURE                          VAL R10
       90 SETTABLEKS                       R14 R13 K31 ["_renderFoundationDialog"]
       92 DUPCLOSURE                       R14 K32 [PROTO_4]
       93 CAPTURE                          VAL R5
       94 CAPTURE                          VAL R2
       95 CAPTURE                          VAL R7
       96 CAPTURE                          VAL R6
       97 SETTABLEKS                       R14 R13 K33 ["render"]
       99 RETURN                           R13 1
