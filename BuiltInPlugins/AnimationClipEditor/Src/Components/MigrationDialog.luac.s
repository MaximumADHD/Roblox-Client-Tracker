PROTO_0:
        0 LOADNIL                          R0
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["state"]
        4 GETTABLEKS                       R1 R1 K1 ["choices"]
        6 LOADNIL                          R2
        7 LOADNIL                          R3
        8 FORGPREP                         R1
        9 JUMPIFNOTEQKS                    R5 K2 ["Migrate"] ; [+17]
       11 JUMPIFNOTEQKNIL                  R0 ; [+12]
       13 GETUPVAL                         R6 1
       14 GETTABLEKS                       R6 R6 K3 ["getAnimSavesFolder"]
       16 GETUPVAL                         R7 0
       17 GETTABLEKS                       R7 R7 K4 ["props"]
       19 GETTABLEKS                       R7 R7 K5 ["RootInstance"]
       21 LOADB                            R8 1
       22 CALL                             R6 2 1
       23 MOVE                             R0 R6
       24 SETTABLEKS                       R0 R4 K6 ["Parent"]
       26 JUMP                             ; [+5]
       27 JUMPIFNOTEQKS                    R5 K7 ["Delete"] ; [+4]
       29 NAMECALL                         R6 R4 K8 ["Destroy"]
       31 CALL                             R6 1 0
       32 FORGLOOP                         R1 2 ; [-24]
       34 GETUPVAL                         R1 0
       35 GETTABLEKS                       R1 R1 K9 ["onClose"]
       37 CALL                             R1 0 0
       38 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["ClearLegacyAnimationInstances"]
        5 CALL                             R0 0 0
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["props"]
        9 GETTABLEKS                       R0 R0 K2 ["LoadLatestAnimation"]
       11 GETUPVAL                         R1 0
       12 GETTABLEKS                       R1 R1 K0 ["props"]
       14 GETTABLEKS                       R1 R1 K3 ["RootInstance"]
       16 GETUPVAL                         R2 0
       17 GETTABLEKS                       R2 R2 K0 ["props"]
       19 GETTABLEKS                       R2 R2 K4 ["Analytics"]
       21 GETUPVAL                         R3 0
       22 GETTABLEKS                       R3 R3 K0 ["props"]
       24 GETTABLEKS                       R3 R3 K5 ["Localization"]
       26 CALL                             R0 3 0
       27 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"sizes"}]
        2 SETTABLEKS                       R0 R3 K0 ["sizes"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_3:
        0 JUMPIFNOT                        R1 ; [+18]
        1 GETUPVAL                         R2 0
        2 DUPTABLE                         R4 K1 [{"choices"}]
        3 GETUPVAL                         R5 1
        4 GETUPVAL                         R6 0
        5 GETTABLEKS                       R6 R6 K2 ["state"]
        7 GETTABLEKS                       R6 R6 K0 ["choices"]
        9 NEWTABLE                         R7 1 0
       11 SETTABLE                         R0 R7 R1
       12 CALL                             R5 2 1
       13 SETTABLEKS                       R5 R4 K0 ["choices"]
       15 NAMECALL                         R2 R2 K3 ["setState"]
       17 CALL                             R2 2 0
       18 RETURN                           R0 0
       19 NEWTABLE                         R2 0 0
       21 GETUPVAL                         R3 0
       22 GETTABLEKS                       R3 R3 K4 ["props"]
       24 GETTABLEKS                       R3 R3 K5 ["LegacyAnimationInstances"]
       26 LOADNIL                          R4
       27 LOADNIL                          R5
       28 FORGPREP                         R3
       29 GETTABLEKS                       R8 R7 K6 ["animation"]
       31 SETTABLE                         R0 R2 R8
       32 FORGLOOP                         R3 2 ; [-4]
       34 GETUPVAL                         R3 0
       35 DUPTABLE                         R5 K1 [{"choices"}]
       36 SETTABLEKS                       R2 R5 K0 ["choices"]
       38 NAMECALL                         R3 R3 K3 ["setState"]
       40 CALL                             R3 2 0
       41 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["https://create.roblox.com/docs/animation/editor#save-an-animation"]
        2 NAMECALL                         R2 R2 K1 ["OpenBrowserWindow"]
        4 CALL                             R2 2 0
        5 RETURN                           R0 0

PROTO_5:
        0 DUPTABLE                         R1 K1 [{"choices"}]
        1 NEWTABLE                         R2 0 0
        3 SETTABLEKS                       R2 R1 K0 ["choices"]
        5 SETTABLEKS                       R1 R0 K2 ["state"]
        7 NEWTABLE                         R1 0 2
        9 DUPTABLE                         R2 K6 [{["Name"] = "Animation", ["Width"]}]
       10 GETIMPORT                        R3 K9 [UDim.new]
       12 LOADK                            R4 K10 [0.5]
       13 LOADN                            R5 0
       14 CALL                             R3 2 1
       15 SETTABLEKS                       R3 R2 K5 ["Width"]
       17 DUPTABLE                         R3 K12 [{["Name"] = "Action", ["Width"]}]
       18 GETIMPORT                        R4 K9 [UDim.new]
       20 LOADK                            R5 K10 [0.5]
       21 LOADN                            R6 0
       22 CALL                             R4 2 1
       23 SETTABLEKS                       R4 R3 K5 ["Width"]
       25 SETLIST                          R1 R2 2 [1]
       27 SETTABLEKS                       R1 R0 K13 ["columns"]
       29 NEWCLOSURE                       R1 P0
       30 CAPTURE                          VAL R0
       31 CAPTURE                          UPVAL U0
       32 SETTABLEKS                       R1 R0 K14 ["onMigrate"]
       34 NEWCLOSURE                       R1 P1
       35 CAPTURE                          VAL R0
       36 SETTABLEKS                       R1 R0 K15 ["onClose"]
       38 NEWCLOSURE                       R1 P2
       39 CAPTURE                          VAL R0
       40 SETTABLEKS                       R1 R0 K16 ["onSizesChange"]
       42 NEWCLOSURE                       R1 P3
       43 CAPTURE                          VAL R0
       44 CAPTURE                          UPVAL U1
       45 SETTABLEKS                       R1 R0 K17 ["onActionClicked"]
       47 DUPCLOSURE                       R1 K18 [PROTO_4]
       48 CAPTURE                          UPVAL U2
       49 SETTABLEKS                       R1 R0 K19 ["onLearnMore"]
       51 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["Width"]
        2 GETTABLEKS                       R2 R0 K1 ["ColumnIndex"]
        4 GETTABLEKS                       R3 R0 K2 ["Style"]
        6 LOADNIL                          R4
        7 JUMPIFNOTEQKN                    R2 K3 [1] ; [+32]
        9 GETUPVAL                         R5 0
       10 GETTABLEKS                       R5 R5 K4 ["createElement"]
       12 GETUPVAL                         R6 1
       13 DUPTABLE                         R7 K9 [{"Text", "TextTruncate", "Size", "TextXAlignment"}]
       14 GETUPVAL                         R8 2
       15 LOADK                            R10 K10 ["Migration"]
       16 LOADK                            R11 K11 ["AnimationClip"]
       17 NAMECALL                         R8 R8 K12 ["getText"]
       19 CALL                             R8 3 1
       20 SETTABLEKS                       R8 R7 K5 ["Text"]
       22 GETIMPORT                        R8 K15 [Enum.TextTruncate.AtEnd]
       24 SETTABLEKS                       R8 R7 K6 ["TextTruncate"]
       26 GETIMPORT                        R8 K18 [UDim2.fromScale]
       28 LOADN                            R9 1
       29 LOADN                            R10 1
       30 CALL                             R8 2 1
       31 SETTABLEKS                       R8 R7 K7 ["Size"]
       33 GETIMPORT                        R8 K20 [Enum.TextXAlignment.Left]
       35 SETTABLEKS                       R8 R7 K8 ["TextXAlignment"]
       37 CALL                             R5 2 1
       38 MOVE                             R4 R5
       39 JUMP                             ; [+52]
       40 GETUPVAL                         R5 0
       41 GETTABLEKS                       R5 R5 K4 ["createElement"]
       43 GETUPVAL                         R6 3
       44 DUPTABLE                         R7 K25 [{"Buttons", "FillDirection", "SelectedKey", "OnClick"}]
       45 NEWTABLE                         R8 0 3
       47 DUPTABLE                         R9 K28 [{["Key"] = "Delete", ["Text"]}]
       48 GETUPVAL                         R10 2
       49 LOADK                            R12 K10 ["Migration"]
       50 LOADK                            R13 K27 ["Delete"]
       51 NAMECALL                         R10 R10 K12 ["getText"]
       53 CALL                             R10 3 1
       54 SETTABLEKS                       R10 R9 K5 ["Text"]
       56 DUPTABLE                         R10 K30 [{["Key"] = "Migrate", ["Text"]}]
       57 GETUPVAL                         R11 2
       58 LOADK                            R13 K10 ["Migration"]
       59 LOADK                            R14 K29 ["Migrate"]
       60 NAMECALL                         R11 R11 K12 ["getText"]
       62 CALL                             R11 3 1
       63 SETTABLEKS                       R11 R10 K5 ["Text"]
       65 DUPTABLE                         R11 K32 [{["Key"] = "Ignore", ["Text"]}]
       66 GETUPVAL                         R12 2
       67 LOADK                            R14 K10 ["Migration"]
       68 LOADK                            R15 K31 ["Ignore"]
       69 NAMECALL                         R12 R12 K12 ["getText"]
       71 CALL                             R12 3 1
       72 SETTABLEKS                       R12 R11 K5 ["Text"]
       74 SETLIST                          R8 R9 3 [1]
       76 SETTABLEKS                       R8 R7 K21 ["Buttons"]
       78 GETIMPORT                        R8 K34 [Enum.FillDirection.Horizontal]
       80 SETTABLEKS                       R8 R7 K22 ["FillDirection"]
       82 GETUPVAL                         R8 4
       83 SETTABLEKS                       R8 R7 K23 ["SelectedKey"]
       85 GETUPVAL                         R8 5
       86 GETTABLEKS                       R8 R8 K35 ["onActionClicked"]
       88 SETTABLEKS                       R8 R7 K24 ["OnClick"]
       90 CALL                             R5 2 1
       91 MOVE                             R4 R5
       92 GETUPVAL                         R5 0
       93 GETTABLEKS                       R5 R5 K4 ["createElement"]
       95 GETUPVAL                         R6 6
       96 GETUPVAL                         R7 7
       97 DUPTABLE                         R8 K41 [{["LayoutOrder"], ["BorderColor3"], ["BorderSizePixel"] = 1, ["Padding"], ["Style"] = "SubtleBox", ["Size"]}]
       98 SETTABLEKS                       R2 R8 K36 ["LayoutOrder"]
      100 GETTABLEKS                       R9 R3 K42 ["Border"]
      102 SETTABLEKS                       R9 R8 K37 ["BorderColor3"]
      104 GETTABLEKS                       R9 R3 K43 ["HeaderCellPadding"]
      106 SETTABLEKS                       R9 R8 K39 ["Padding"]
      108 GETIMPORT                        R9 K45 [UDim2.new]
      110 GETTABLEKS                       R10 R1 K46 ["Scale"]
      112 GETTABLEKS                       R11 R1 K47 ["Offset"]
      114 LOADN                            R12 1
      115 LOADN                            R13 0
      116 CALL                             R9 4 1
      117 SETTABLEKS                       R9 R8 K7 ["Size"]
      119 GETTABLEKS                       R9 R0 K48 ["WrapperProps"]
      121 CALL                             R7 2 1
      122 DUPTABLE                         R8 K50 [{"Content"}]
      123 SETTABLEKS                       R4 R8 K49 ["Content"]
      125 CALL                             R5 3 -1
      126 RETURN                           R5 -1

PROTO_7:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R2 K1 ["Localization"]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          VAL R2
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          VAL R1
       10 CAPTURE                          VAL R0
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U4
       13 RETURN                           R3 1

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["ColumnIndex"]
        2 GETTABLEKS                       R2 R0 K1 ["Value"]
        4 GETTABLEKS                       R3 R0 K2 ["Style"]
        6 GETTABLEKS                       R4 R0 K3 ["Width"]
        8 JUMPIF                           R4 ; [+8]
        9 GETIMPORT                        R4 K6 [UDim.new]
       11 GETTABLEKS                       R7 R0 K8 ["Columns"]
       13 LENGTH                           R6 R7
       14 DIVRK                            R5 K7 [1] R6
       15 LOADN                            R6 0
       16 CALL                             R4 2 1
       17 LOADNIL                          R5
       18 JUMPIFNOTEQKN                    R1 K7 [1] ; [+26]
       20 GETUPVAL                         R6 0
       21 GETTABLEKS                       R6 R6 K9 ["createElement"]
       23 GETUPVAL                         R7 1
       24 DUPTABLE                         R8 K14 [{"Text", "TextTruncate", "Size", "TextXAlignment"}]
       25 SETTABLEKS                       R2 R8 K10 ["Text"]
       27 GETIMPORT                        R9 K17 [Enum.TextTruncate.AtEnd]
       29 SETTABLEKS                       R9 R8 K11 ["TextTruncate"]
       31 GETIMPORT                        R9 K20 [UDim2.fromScale]
       33 LOADN                            R10 1
       34 LOADN                            R11 1
       35 CALL                             R9 2 1
       36 SETTABLEKS                       R9 R8 K12 ["Size"]
       38 GETIMPORT                        R9 K22 [Enum.TextXAlignment.Left]
       40 SETTABLEKS                       R9 R8 K13 ["TextXAlignment"]
       42 CALL                             R6 2 1
       43 MOVE                             R5 R6
       44 JUMP                             ; [+52]
       45 GETUPVAL                         R6 0
       46 GETTABLEKS                       R6 R6 K9 ["createElement"]
       48 GETUPVAL                         R7 2
       49 DUPTABLE                         R8 K27 [{"Buttons", "FillDirection", "SelectedKey", "OnClick"}]
       50 NEWTABLE                         R9 0 3
       52 DUPTABLE                         R10 K30 [{["Key"] = "Delete", ["Text"]}]
       53 GETUPVAL                         R11 3
       54 LOADK                            R13 K31 ["Migration"]
       55 LOADK                            R14 K29 ["Delete"]
       56 NAMECALL                         R11 R11 K32 ["getText"]
       58 CALL                             R11 3 1
       59 SETTABLEKS                       R11 R10 K10 ["Text"]
       61 DUPTABLE                         R11 K34 [{["Key"] = "Migrate", ["Text"]}]
       62 GETUPVAL                         R12 3
       63 LOADK                            R14 K31 ["Migration"]
       64 LOADK                            R15 K33 ["Migrate"]
       65 NAMECALL                         R12 R12 K32 ["getText"]
       67 CALL                             R12 3 1
       68 SETTABLEKS                       R12 R11 K10 ["Text"]
       70 DUPTABLE                         R12 K36 [{["Key"] = "Ignore", ["Text"]}]
       71 GETUPVAL                         R13 3
       72 LOADK                            R15 K31 ["Migration"]
       73 LOADK                            R16 K35 ["Ignore"]
       74 NAMECALL                         R13 R13 K32 ["getText"]
       76 CALL                             R13 3 1
       77 SETTABLEKS                       R13 R12 K10 ["Text"]
       79 SETLIST                          R9 R10 3 [1]
       81 SETTABLEKS                       R9 R8 K23 ["Buttons"]
       83 GETIMPORT                        R9 K38 [Enum.FillDirection.Horizontal]
       85 SETTABLEKS                       R9 R8 K24 ["FillDirection"]
       87 GETTABLEKS                       R9 R2 K25 ["SelectedKey"]
       89 SETTABLEKS                       R9 R8 K25 ["SelectedKey"]
       91 GETTABLEKS                       R9 R2 K26 ["OnClick"]
       93 SETTABLEKS                       R9 R8 K26 ["OnClick"]
       95 CALL                             R6 2 1
       96 MOVE                             R5 R6
       97 GETUPVAL                         R6 0
       98 GETTABLEKS                       R6 R6 K9 ["createElement"]
      100 GETUPVAL                         R7 4
      101 DUPTABLE                         R8 K47 [{["LayoutOrder"], ["Padding"], ["Style"] = "Box", ["BackgroundColor3"], ["BorderSizePixel"] = 1, ["BorderColor3"], ["Size"], ["ClipsDescendants"] = True}]
      102 GETTABLEKS                       R9 R0 K0 ["ColumnIndex"]
      104 SETTABLEKS                       R9 R8 K39 ["LayoutOrder"]
      106 DUPTABLE                         R9 K52 [{["Top"] = 1, ["Bottom"] = 1, ["Left"] = 5, ["Right"] = 5}]
      107 SETTABLEKS                       R9 R8 K40 ["Padding"]
      109 GETTABLEKS                       R9 R3 K53 ["BackgroundEven"]
      111 SETTABLEKS                       R9 R8 K42 ["BackgroundColor3"]
      113 GETTABLEKS                       R9 R3 K54 ["Border"]
      115 SETTABLEKS                       R9 R8 K44 ["BorderColor3"]
      117 GETIMPORT                        R9 K55 [UDim2.new]
      119 GETTABLEKS                       R10 R4 K56 ["Scale"]
      121 GETTABLEKS                       R11 R4 K57 ["Offset"]
      123 LOADN                            R12 1
      124 LOADN                            R13 0
      125 CALL                             R9 4 1
      126 SETTABLEKS                       R9 R8 K12 ["Size"]
      128 DUPTABLE                         R9 K59 [{"Content"}]
      129 SETTABLEKS                       R5 R9 K58 ["Content"]
      131 CALL                             R6 3 -1
      132 RETURN                           R6 -1

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Localization"]
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          VAL R1
        9 CAPTURE                          UPVAL U3
       10 RETURN                           R2 1

PROTO_10:
        0 LOADNIL                          R1
        1 GETTABLEKS                       R2 R0 K0 ["state"]
        3 GETTABLEKS                       R2 R2 K1 ["choices"]
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 JUMPIFEQKNIL                     R1 ; [+5]
       10 JUMPIFEQ                         R6 R1 ; [+3]
       12 LOADNIL                          R7
       13 RETURN                           R7 1
       14 MOVE                             R1 R6
       15 FORGLOOP                         R2 2 ; [-8]
       17 ORK                              R2 R1 K2 ["Ignore"]
       18 RETURN                           R2 1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onActionClicked"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["animation"]
        7 CALL                             R1 2 0
        8 RETURN                           R0 0

PROTO_12:
        0 GETTABLEKS                       R3 R0 K0 ["Animation"]
        2 GETTABLEKS                       R4 R1 K0 ["Animation"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_13:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["props"]
        4 GETTABLEKS                       R2 R2 K1 ["LegacyAnimationInstances"]
        6 LOADNIL                          R3
        7 LOADNIL                          R4
        8 FORGPREP                         R2
        9 DUPTABLE                         R9 K4 [{"Animation", "Action"}]
       10 GETTABLEKS                       R10 R6 K5 ["animation"]
       12 GETTABLEKS                       R10 R10 K6 ["Name"]
       14 SETTABLEKS                       R10 R9 K2 ["Animation"]
       16 DUPTABLE                         R10 K9 [{"SelectedKey", "OnClick"}]
       17 GETTABLEKS                       R13 R0 K11 ["state"]
       19 GETTABLEKS                       R13 R13 K12 ["choices"]
       21 GETTABLEKS                       R14 R6 K5 ["animation"]
       23 GETTABLE                         R12 R13 R14
       24 ORK                              R11 R12 K10 ["Ignore"]
       25 SETTABLEKS                       R11 R10 K7 ["SelectedKey"]
       27 NEWCLOSURE                       R11 P0
       28 CAPTURE                          VAL R0
       29 CAPTURE                          VAL R6
       30 SETTABLEKS                       R11 R10 K8 ["OnClick"]
       32 SETTABLEKS                       R10 R9 K3 ["Action"]
       34 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       36 MOVE                             R8 R1
       37 GETIMPORT                        R7 K15 [table.insert]
       39 CALL                             R7 2 0
       40 FORGLOOP                         R2 2 ; [-32]
       42 GETIMPORT                        R2 K17 [table.sort]
       44 MOVE                             R3 R1
       45 DUPCLOSURE                       R4 K18 [PROTO_12]
       46 CALL                             R2 2 0
       47 RETURN                           R1 1

PROTO_14:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["props"]
        4 GETTABLEKS                       R2 R2 K1 ["LegacyAnimationInstances"]
        6 JUMPIF                           R2 ; [+2]
        7 NEWTABLE                         R2 0 0
        9 LOADNIL                          R3
       10 LOADNIL                          R4
       11 FORGPREP                         R2
       12 GETTABLEKS                       R7 R6 K2 ["animation"]
       14 LOADK                            R8 K3 ["Ignore"]
       15 SETTABLE                         R8 R1 R7
       16 FORGLOOP                         R2 2 ; [-5]
       18 DUPTABLE                         R4 K5 [{"choices"}]
       19 SETTABLEKS                       R1 R4 K4 ["choices"]
       21 NAMECALL                         R2 R0 K6 ["setState"]
       23 CALL                             R2 2 0
       24 RETURN                           R0 0

PROTO_15:
        0 JUMPIFNOT                        R0 ; [+5]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["onMigrate"]
        4 CALL                             R1 0 0
        5 RETURN                           R0 0
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K1 ["onClose"]
        9 CALL                             R1 0 0
       10 RETURN                           R0 0

PROTO_16:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["Localization"]
        8 GETTABLEKS                       R3 R1 K3 ["dialogTheme"]
       10 NEWTABLE                         R4 0 2
       12 DUPTABLE                         R5 K9 [{["Key"] = False, ["Text"], ["Style"] = "Round"}]
       13 LOADK                            R8 K10 ["Dialog"]
       14 LOADK                            R9 K11 ["Skip"]
       15 NAMECALL                         R6 R2 K12 ["getText"]
       17 CALL                             R6 3 1
       18 SETTABLEKS                       R6 R5 K6 ["Text"]
       20 DUPTABLE                         R6 K15 [{["Key"] = True, ["Text"], ["Style"] = "RoundPrimary"}]
       21 LOADK                            R9 K10 ["Dialog"]
       22 LOADK                            R10 K16 ["Ok"]
       23 NAMECALL                         R7 R2 K12 ["getText"]
       25 CALL                             R7 3 1
       26 SETTABLEKS                       R7 R6 K6 ["Text"]
       28 SETLIST                          R4 R5 2 [1]
       30 NAMECALL                         R5 R0 K17 ["makeRows"]
       32 CALL                             R5 1 1
       33 NAMECALL                         R6 R0 K18 ["findCommonAction"]
       35 CALL                             R6 1 1
       36 NEWCLOSURE                       R7 P0
       37 CAPTURE                          VAL R0
       38 DUPTABLE                         R8 K27 [{["MinContentSize"], ["Size"], ["TextSize"], ["Resizable"] = False, ["Buttons"], ["OnButtonPressed"], ["OnClose"], ["Title"]}]
       39 GETIMPORT                        R9 K30 [Vector2.new]
       41 LOADN                            R10 600
       42 LOADN                            R11 250
       43 CALL                             R9 2 1
       44 SETTABLEKS                       R9 R8 K19 ["MinContentSize"]
       46 GETIMPORT                        R9 K30 [Vector2.new]
       48 LOADN                            R10 600
       49 LOADN                            R11 250
       50 CALL                             R9 2 1
       51 SETTABLEKS                       R9 R8 K20 ["Size"]
       53 GETTABLEKS                       R9 R3 K31 ["textSize"]
       55 SETTABLEKS                       R9 R8 K21 ["TextSize"]
       57 SETTABLEKS                       R4 R8 K23 ["Buttons"]
       59 SETTABLEKS                       R7 R8 K24 ["OnButtonPressed"]
       61 GETTABLEKS                       R9 R0 K32 ["onClose"]
       63 SETTABLEKS                       R9 R8 K25 ["OnClose"]
       65 LOADK                            R11 K26 ["Title"]
       66 LOADK                            R12 K33 ["MigrateAnimations"]
       67 NAMECALL                         R9 R2 K12 ["getText"]
       69 CALL                             R9 3 1
       70 SETTABLEKS                       R9 R8 K26 ["Title"]
       72 DUPTABLE                         R9 K37 [{"Layout", "Text", "Link", "Table"}]
       73 GETUPVAL                         R10 0
       74 GETTABLEKS                       R10 R10 K38 ["createElement"]
       76 LOADK                            R11 K39 ["UIListLayout"]
       77 DUPTABLE                         R12 K44 [{"FillDirection", "HorizontalAlignment", "SortOrder", "VerticalAlignment"}]
       78 GETIMPORT                        R13 K47 [Enum.FillDirection.Vertical]
       80 SETTABLEKS                       R13 R12 K40 ["FillDirection"]
       82 GETIMPORT                        R13 K49 [Enum.HorizontalAlignment.Left]
       84 SETTABLEKS                       R13 R12 K41 ["HorizontalAlignment"]
       86 GETIMPORT                        R13 K51 [Enum.SortOrder.LayoutOrder]
       88 SETTABLEKS                       R13 R12 K42 ["SortOrder"]
       90 GETIMPORT                        R13 K53 [Enum.VerticalAlignment.Top]
       92 SETTABLEKS                       R13 R12 K43 ["VerticalAlignment"]
       94 CALL                             R10 2 1
       95 SETTABLEKS                       R10 R9 K34 ["Layout"]
       97 GETUPVAL                         R10 0
       98 GETTABLEKS                       R10 R10 K38 ["createElement"]
      100 GETUPVAL                         R11 1
      101 DUPTABLE                         R12 K60 [{["Size"], ["TextXAlignment"], ["TextYAlignment"], ["Text"], ["TextColor3"], ["BackgroundTransparency"] = 1, ["TextWrapped"] = True, ["LayoutOrder"] = 1}]
      102 GETIMPORT                        R13 K62 [UDim2.new]
      104 LOADN                            R14 1
      105 LOADN                            R15 0
      106 LOADN                            R16 0
      107 LOADN                            R17 75
      108 CALL                             R13 4 1
      109 SETTABLEKS                       R13 R12 K20 ["Size"]
      111 GETIMPORT                        R13 K63 [Enum.TextXAlignment.Left]
      113 SETTABLEKS                       R13 R12 K54 ["TextXAlignment"]
      115 GETIMPORT                        R13 K64 [Enum.TextYAlignment.Top]
      117 SETTABLEKS                       R13 R12 K55 ["TextYAlignment"]
      119 LOADK                            R15 K65 ["Migration"]
      120 LOADK                            R16 K33 ["MigrateAnimations"]
      121 NAMECALL                         R13 R2 K12 ["getText"]
      123 CALL                             R13 3 1
      124 SETTABLEKS                       R13 R12 K6 ["Text"]
      126 GETTABLEKS                       R13 R1 K66 ["TextColor"]
      128 SETTABLEKS                       R13 R12 K56 ["TextColor3"]
      130 CALL                             R10 2 1
      131 SETTABLEKS                       R10 R9 K6 ["Text"]
      133 GETUPVAL                         R10 0
      134 GETTABLEKS                       R10 R10 K38 ["createElement"]
      136 GETUPVAL                         R11 2
      137 DUPTABLE                         R12 K69 [{["Size"], ["Text"], ["TextYAlignment"], ["OnClick"], ["LayoutOrder"] = 2}]
      138 GETIMPORT                        R13 K62 [UDim2.new]
      140 LOADN                            R14 1
      141 LOADN                            R15 0
      142 LOADN                            R16 0
      143 LOADN                            R17 30
      144 CALL                             R13 4 1
      145 SETTABLEKS                       R13 R12 K20 ["Size"]
      147 LOADK                            R15 K65 ["Migration"]
      148 LOADK                            R16 K70 ["LearnMore"]
      149 NAMECALL                         R13 R2 K12 ["getText"]
      151 CALL                             R13 3 1
      152 SETTABLEKS                       R13 R12 K6 ["Text"]
      154 GETIMPORT                        R13 K64 [Enum.TextYAlignment.Top]
      156 SETTABLEKS                       R13 R12 K55 ["TextYAlignment"]
      158 GETTABLEKS                       R13 R0 K71 ["onLearnMore"]
      160 SETTABLEKS                       R13 R12 K67 ["OnClick"]
      162 CALL                             R10 2 1
      163 SETTABLEKS                       R10 R9 K35 ["Link"]
      165 GETUPVAL                         R10 0
      166 GETTABLEKS                       R10 R10 K38 ["createElement"]
      168 GETUPVAL                         R11 3
      169 DUPTABLE                         R12 K81 [{["Size"], ["Scroll"] = True, ["UseScale"] = True, ["ClampSize"] = True, ["Columns"], ["Rows"], ["CellComponent"], ["HeaderCellComponent"], ["ShowHeader"] = True, ["LayoutOrder"] = 3}]
      170 GETIMPORT                        R13 K62 [UDim2.new]
      172 LOADN                            R14 1
      173 LOADN                            R15 0
      174 LOADN                            R16 1
      175 LOADN                            R17 -105
      176 CALL                             R13 4 1
      177 SETTABLEKS                       R13 R12 K20 ["Size"]
      179 GETTABLEKS                       R13 R0 K82 ["columns"]
      181 SETTABLEKS                       R13 R12 K75 ["Columns"]
      183 SETTABLEKS                       R5 R12 K76 ["Rows"]
      185 NAMECALL                         R13 R0 K83 ["makeCell"]
      187 CALL                             R13 1 1
      188 SETTABLEKS                       R13 R12 K77 ["CellComponent"]
      190 MOVE                             R15 R6
      191 NAMECALL                         R13 R0 K84 ["makeHeader"]
      193 CALL                             R13 2 1
      194 SETTABLEKS                       R13 R12 K78 ["HeaderCellComponent"]
      196 CALL                             R10 2 1
      197 SETTABLEKS                       R10 R9 K36 ["Table"]
      199 GETUPVAL                         R10 4
      200 JUMPIFNOT                        R10 ; [+74]
      201 GETUPVAL                         R10 5
      202 GETTABLEKS                       R10 R10 K85 ["join"]
      204 GETTABLEKS                       R11 R0 K0 ["props"]
      206 GETTABLEKS                       R11 R11 K86 ["Plugin"]
      208 NAMECALL                         R11 R11 K87 ["get"]
      210 CALL                             R11 1 1
      211 NAMECALL                         R11 R11 K88 ["GetUri"]
      213 CALL                             R11 1 1
      214 DUPTABLE                         R12 K93 [{["Category"] = "Widget", ["ItemId"] = "Dialog/MigrateAnimations"}]
      215 CALL                             R10 2 1
      216 GETUPVAL                         R11 6
      217 MOVE                             R12 R10
      218 MOVE                             R13 R4
      219 MOVE                             R14 R7
      220 CALL                             R11 3 1
      221 GETUPVAL                         R12 0
      222 GETTABLEKS                       R12 R12 K38 ["createElement"]
      224 GETUPVAL                         R13 7
      225 GETUPVAL                         R14 8
      226 GETTABLEKS                       R14 R14 K94 ["Dictionary"]
      228 GETTABLEKS                       R14 R14 K85 ["join"]
      230 MOVE                             R15 R11
      231 DUPTABLE                         R16 K106 [{["uri"], ["type"] = "Default", ["title"] = , ["windowTitle"], ["modal"] = False, ["resizable"] = False, ["width"] = 640, ["escapeAction"]}]
      232 SETTABLEKS                       R10 R16 K95 ["uri"]
      234 GETTABLEKS                       R17 R8 K26 ["Title"]
      236 SETTABLEKS                       R17 R16 K100 ["windowTitle"]
      238 DUPTABLE                         R17 K107 [{"uri", "onClose"}]
      239 GETUPVAL                         R18 5
      240 GETTABLEKS                       R18 R18 K108 ["child"]
      242 MOVE                             R19 R10
      243 LOADK                            R20 K109 ["Escape"]
      244 CALL                             R18 2 1
      245 SETTABLEKS                       R18 R17 K95 ["uri"]
      247 GETTABLEKS                       R18 R0 K32 ["onClose"]
      249 SETTABLEKS                       R18 R17 K32 ["onClose"]
      251 SETTABLEKS                       R17 R16 K105 ["escapeAction"]
      253 CALL                             R14 2 1
      254 DUPTABLE                         R15 K111 [{"Contents"}]
      255 GETUPVAL                         R16 0
      256 GETTABLEKS                       R16 R16 K38 ["createElement"]
      258 LOADK                            R17 K112 ["Frame"]
      259 DUPTABLE                         R18 K113 [{["BackgroundTransparency"] = 1, ["Size"]}]
      260 GETIMPORT                        R19 K62 [UDim2.new]
      262 LOADN                            R20 1
      263 LOADN                            R21 0
      264 LOADN                            R22 0
      265 LOADN                            R23 250
      266 CALL                             R19 4 1
      267 SETTABLEKS                       R19 R18 K20 ["Size"]
      269 MOVE                             R19 R9
      270 CALL                             R16 3 1
      271 SETTABLEKS                       R16 R15 K110 ["Contents"]
      273 CALL                             R12 3 -1
      274 RETURN                           R12 -1
      275 GETUPVAL                         R10 0
      276 GETTABLEKS                       R10 R10 K38 ["createElement"]
      278 GETUPVAL                         R11 9
      279 MOVE                             R12 R8
      280 MOVE                             R13 R9
      281 CALL                             R10 3 -1
      282 RETURN                           R10 -1

PROTO_17:
        0 GETTABLEKS                       R1 R0 K0 ["Status"]
        2 DUPTABLE                         R2 K3 [{"LegacyAnimationInstances", "RootInstance"}]
        3 GETTABLEKS                       R3 R1 K1 ["LegacyAnimationInstances"]
        5 SETTABLEKS                       R3 R2 K1 ["LegacyAnimationInstances"]
        7 GETTABLEKS                       R3 R1 K2 ["RootInstance"]
        9 SETTABLEKS                       R3 R2 K2 ["RootInstance"]
       11 RETURN                           R2 1

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 0 0
        4 CALL                             R1 1 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_20:
        0 DUPTABLE                         R1 K2 [{"ClearLegacyAnimationInstances", "LoadLatestAnimation"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["ClearLegacyAnimationInstances"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 SETTABLEKS                       R2 R1 K1 ["LoadLatestAnimation"]
       11 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["BrowserService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AnimationClipEditor"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Framework"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["Roact"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K10 ["Packages"]
       31 GETTABLEKS                       R5 R5 K13 ["RoactRodux"]
       33 CALL                             R4 1 1
       34 GETTABLEKS                       R5 R1 K14 ["Src"]
       36 GETTABLEKS                       R5 R5 K15 ["Actions"]
       38 GETIMPORT                        R6 K9 [require]
       40 GETTABLEKS                       R7 R5 K16 ["SetLegacyAnimationInstances"]
       42 CALL                             R6 1 1
       43 GETTABLEKS                       R7 R1 K14 ["Src"]
       45 GETTABLEKS                       R7 R7 K17 ["Thunks"]
       47 GETIMPORT                        R8 K9 [require]
       49 GETTABLEKS                       R9 R7 K18 ["LoadLatestAnimation"]
       51 CALL                             R8 1 1
       52 GETTABLEKS                       R9 R1 K14 ["Src"]
       54 GETTABLEKS                       R9 R9 K19 ["Util"]
       56 GETIMPORT                        R10 K9 [require]
       58 GETTABLEKS                       R11 R9 K20 ["RigUtils"]
       60 CALL                             R10 1 1
       61 GETIMPORT                        R11 K9 [require]
       63 GETTABLEKS                       R12 R1 K10 ["Packages"]
       65 GETTABLEKS                       R12 R12 K21 ["StudioFoundation"]
       67 CALL                             R11 1 1
       68 GETTABLEKS                       R12 R11 K22 ["Components"]
       70 GETTABLEKS                       R12 R12 K23 ["Dialog"]
       72 GETTABLEKS                       R13 R11 K19 ["Util"]
       74 GETTABLEKS                       R13 R13 K24 ["StudioUri"]
       76 GETIMPORT                        R14 K9 [require]
       78 GETTABLEKS                       R15 R1 K14 ["Src"]
       80 GETTABLEKS                       R15 R15 K19 ["Util"]
       82 GETTABLEKS                       R15 R15 K25 ["getFoundationDialogActions"]
       84 CALL                             R14 1 1
       85 GETIMPORT                        R15 K9 [require]
       87 GETTABLEKS                       R16 R1 K10 ["Packages"]
       89 GETTABLEKS                       R16 R16 K26 ["Cryo"]
       91 CALL                             R15 1 1
       92 GETIMPORT                        R16 K9 [require]
       94 GETTABLEKS                       R17 R1 K14 ["Src"]
       96 GETTABLEKS                       R17 R17 K27 ["Flags"]
       98 GETTABLEKS                       R17 R17 K28 ["getFFlagAnimationClipEditorMigrateStyledDialog"]
      100 CALL                             R16 1 1
      101 CALL                             R16 0 1
      102 GETTABLEKS                       R17 R2 K29 ["ContextServices"]
      104 GETTABLEKS                       R18 R17 K30 ["withContext"]
      106 GETTABLEKS                       R19 R2 K31 ["Dash"]
      108 GETTABLEKS                       R20 R19 K32 ["assign"]
      110 GETTABLEKS                       R21 R19 K33 ["join"]
      112 GETTABLEKS                       R22 R2 K34 ["UI"]
      114 GETTABLEKS                       R23 R22 K35 ["LinkText"]
      116 GETTABLEKS                       R24 R22 K36 ["Pane"]
      118 GETTABLEKS                       R25 R22 K37 ["RadioButtonList"]
      120 GETTABLEKS                       R26 R22 K38 ["Table"]
      122 GETTABLEKS                       R27 R22 K39 ["StyledDialog"]
      124 GETTABLEKS                       R28 R22 K40 ["TextLabel"]
      126 GETTABLEKS                       R29 R3 K41 ["PureComponent"]
      128 LOADK                            R31 K42 ["MigrationDialog"]
      129 NAMECALL                         R29 R29 K43 ["extend"]
      131 CALL                             R29 2 1
      132 DUPCLOSURE                       R30 K44 [PROTO_5]
      133 CAPTURE                          VAL R10
      134 CAPTURE                          VAL R21
      135 CAPTURE                          VAL R0
      136 SETTABLEKS                       R30 R29 K45 ["init"]
      138 DUPCLOSURE                       R30 K46 [PROTO_7]
      139 CAPTURE                          VAL R3
      140 CAPTURE                          VAL R28
      141 CAPTURE                          VAL R25
      142 CAPTURE                          VAL R24
      143 CAPTURE                          VAL R20
      144 SETTABLEKS                       R30 R29 K47 ["makeHeader"]
      146 DUPCLOSURE                       R30 K48 [PROTO_9]
      147 CAPTURE                          VAL R3
      148 CAPTURE                          VAL R28
      149 CAPTURE                          VAL R25
      150 CAPTURE                          VAL R24
      151 SETTABLEKS                       R30 R29 K49 ["makeCell"]
      153 DUPCLOSURE                       R30 K50 [PROTO_10]
      154 SETTABLEKS                       R30 R29 K51 ["findCommonAction"]
      156 DUPCLOSURE                       R30 K52 [PROTO_13]
      157 SETTABLEKS                       R30 R29 K53 ["makeRows"]
      159 DUPCLOSURE                       R30 K54 [PROTO_14]
      160 SETTABLEKS                       R30 R29 K55 ["didMount"]
      162 DUPCLOSURE                       R30 K56 [PROTO_16]
      163 CAPTURE                          VAL R3
      164 CAPTURE                          VAL R28
      165 CAPTURE                          VAL R23
      166 CAPTURE                          VAL R26
      167 CAPTURE                          VAL R16
      168 CAPTURE                          VAL R13
      169 CAPTURE                          VAL R14
      170 CAPTURE                          VAL R12
      171 CAPTURE                          VAL R15
      172 CAPTURE                          VAL R27
      173 SETTABLEKS                       R30 R29 K57 ["render"]
      175 DUPCLOSURE                       R30 K58 [PROTO_17]
      176 DUPCLOSURE                       R31 K59 [PROTO_20]
      177 CAPTURE                          VAL R6
      178 CAPTURE                          VAL R8
      179 MOVE                             R32 R18
      180 DUPTABLE                         R33 K64 [{"Analytics", "Localization", "Plugin", "Stylizer"}]
      181 GETTABLEKS                       R34 R17 K60 ["Analytics"]
      183 SETTABLEKS                       R34 R33 K60 ["Analytics"]
      185 GETTABLEKS                       R34 R17 K61 ["Localization"]
      187 SETTABLEKS                       R34 R33 K61 ["Localization"]
      189 GETTABLEKS                       R34 R17 K62 ["Plugin"]
      191 SETTABLEKS                       R34 R33 K62 ["Plugin"]
      193 GETTABLEKS                       R34 R17 K63 ["Stylizer"]
      195 SETTABLEKS                       R34 R33 K63 ["Stylizer"]
      197 CALL                             R32 1 1
      198 MOVE                             R33 R29
      199 CALL                             R32 1 1
      200 MOVE                             R29 R32
      201 GETTABLEKS                       R32 R4 K65 ["connect"]
      203 MOVE                             R33 R30
      204 MOVE                             R34 R31
      205 CALL                             R32 2 1
      206 MOVE                             R33 R29
      207 CALL                             R32 1 -1
      208 RETURN                           R32 -1
