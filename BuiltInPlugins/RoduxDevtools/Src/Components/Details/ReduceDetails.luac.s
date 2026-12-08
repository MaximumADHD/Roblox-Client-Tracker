PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 LOADN                            R4 1
        3 GETTABLEKS                       R5 R0 K1 ["LineCount"]
        5 ORK                              R2 R5 K0 [5]
        6 LOADN                            R3 1
        7 FORNPREP                         R2
        8 GETUPVAL                         R5 0
        9 GETTABLEKS                       R5 R5 K2 ["createElement"]
       11 LOADK                            R6 K3 ["Frame"]
       12 DUPTABLE                         R7 K8 [{["Size"], ["BackgroundTransparency"] = 0.85, ["BackgroundColor3"]}]
       13 GETIMPORT                        R8 K11 [UDim2.fromOffset]
       15 GETIMPORT                        R9 K14 [math.random]
       17 LOADN                            R10 50
       18 LOADN                            R11 400
       19 CALL                             R9 2 1
       20 LOADN                            R10 16
       21 CALL                             R8 2 1
       22 SETTABLEKS                       R8 R7 K4 ["Size"]
       24 GETIMPORT                        R8 K17 [Color3.new]
       26 LOADN                            R9 0
       27 LOADN                            R10 0
       28 LOADN                            R11 0
       29 CALL                             R8 3 1
       30 SETTABLEKS                       R8 R7 K7 ["BackgroundColor3"]
       32 DUPTABLE                         R8 K19 [{"Corner"}]
       33 GETUPVAL                         R9 0
       34 GETTABLEKS                       R9 R9 K2 ["createElement"]
       36 LOADK                            R10 K20 ["UICorner"]
       37 DUPTABLE                         R11 K22 [{"CornerRadius"}]
       38 GETIMPORT                        R12 K24 [UDim.new]
       40 LOADN                            R13 0
       41 LOADN                            R14 8
       42 CALL                             R12 2 1
       43 SETTABLEKS                       R12 R11 K21 ["CornerRadius"]
       45 CALL                             R9 2 1
       46 SETTABLEKS                       R9 R8 K18 ["Corner"]
       48 CALL                             R5 3 1
       49 SETTABLE                         R5 R1 R4
       50 FORNLOOP                         R2
       51 GETUPVAL                         R2 0
       52 GETTABLEKS                       R2 R2 K2 ["createElement"]
       54 LOADK                            R3 K3 ["Frame"]
       55 DUPTABLE                         R4 K27 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1}]
       56 GETIMPORT                        R5 K11 [UDim2.fromOffset]
       58 LOADN                            R6 1
       59 LOADN                            R7 0
       60 CALL                             R5 2 1
       61 SETTABLEKS                       R5 R4 K4 ["Size"]
       63 GETIMPORT                        R5 K30 [Enum.AutomaticSize.Y]
       65 SETTABLEKS                       R5 R4 K25 ["AutomaticSize"]
       67 DUPTABLE                         R5 K33 [{"Layout", "Placeholders"}]
       68 GETUPVAL                         R6 0
       69 GETTABLEKS                       R6 R6 K2 ["createElement"]
       71 LOADK                            R7 K34 ["UIListLayout"]
       72 DUPTABLE                         R8 K40 [{"SortOrder", "FillDirection", "HorizontalAlignment", "VerticalAlignment", "Padding"}]
       73 GETIMPORT                        R9 K42 [Enum.SortOrder.Name]
       75 SETTABLEKS                       R9 R8 K35 ["SortOrder"]
       77 GETIMPORT                        R9 K44 [Enum.FillDirection.Vertical]
       79 SETTABLEKS                       R9 R8 K36 ["FillDirection"]
       81 GETIMPORT                        R9 K46 [Enum.HorizontalAlignment.Left]
       83 SETTABLEKS                       R9 R8 K37 ["HorizontalAlignment"]
       85 GETIMPORT                        R9 K48 [Enum.VerticalAlignment.Top]
       87 SETTABLEKS                       R9 R8 K38 ["VerticalAlignment"]
       89 GETIMPORT                        R9 K24 [UDim.new]
       91 LOADN                            R10 0
       92 LOADN                            R11 8
       93 CALL                             R9 2 1
       94 SETTABLEKS                       R9 R8 K39 ["Padding"]
       96 CALL                             R6 2 1
       97 SETTABLEKS                       R6 R5 K31 ["Layout"]
       99 GETUPVAL                         R6 0
      100 GETTABLEKS                       R6 R6 K2 ["createElement"]
      102 GETUPVAL                         R7 0
      103 GETTABLEKS                       R7 R7 K49 ["Fragment"]
      105 LOADNIL                          R8
      106 MOVE                             R9 R1
      107 CALL                             R6 3 1
      108 SETTABLEKS                       R6 R5 K32 ["Placeholders"]
      110 CALL                             R2 3 -1
      111 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{"Size", "Position", "LayoutOrder", "Layout", "HorizontalAlignment", "VerticalAlignment"}]
        5 GETTABLEKS                       R4 R0 K1 ["Size"]
        7 SETTABLEKS                       R4 R3 K1 ["Size"]
        9 GETTABLEKS                       R4 R0 K2 ["Position"]
       11 SETTABLEKS                       R4 R3 K2 ["Position"]
       13 GETTABLEKS                       R4 R0 K3 ["LayoutOrder"]
       15 SETTABLEKS                       R4 R3 K3 ["LayoutOrder"]
       17 GETIMPORT                        R4 K11 [Enum.FillDirection.Horizontal]
       19 SETTABLEKS                       R4 R3 K4 ["Layout"]
       21 GETIMPORT                        R4 K13 [Enum.HorizontalAlignment.Right]
       23 SETTABLEKS                       R4 R3 K5 ["HorizontalAlignment"]
       25 GETIMPORT                        R4 K15 [Enum.VerticalAlignment.Center]
       27 SETTABLEKS                       R4 R3 K6 ["VerticalAlignment"]
       29 DUPTABLE                         R4 K17 [{"ToggleAction"}]
       30 GETUPVAL                         R5 0
       31 GETTABLEKS                       R5 R5 K0 ["createElement"]
       33 GETUPVAL                         R6 2
       34 DUPTABLE                         R7 K26 [{["Size"], ["AutomaticSize"], ["BackgroundStyle"] = "None", ["LeftIcon"], ["Text"], ["TooltipText"], ["Disabled"], ["OnClick"]}]
       35 GETIMPORT                        R8 K29 [UDim2.fromScale]
       37 LOADN                            R9 0
       38 LOADN                            R10 1
       39 CALL                             R8 2 1
       40 SETTABLEKS                       R8 R7 K1 ["Size"]
       42 GETIMPORT                        R8 K31 [Enum.AutomaticSize.X]
       44 SETTABLEKS                       R8 R7 K18 ["AutomaticSize"]
       46 GETTABLEKS                       R9 R0 K32 ["IsUndone"]
       48 JUMPIFNOT                        R9 ; [+2]
       49 LOADK                            R8 K33 ["rbxasset://textures/RoduxDevtools/Redo.png"]
       50 JUMP                             ; [+1]
       51 LOADK                            R8 K34 ["rbxasset://textures/RoduxDevtools/Undo.png"]
       52 SETTABLEKS                       R8 R7 K21 ["LeftIcon"]
       54 GETTABLEKS                       R9 R0 K32 ["IsUndone"]
       56 JUMPIFNOT                        R9 ; [+8]
       57 GETTABLEKS                       R8 R0 K35 ["Localization"]
       59 LOADK                            R10 K36 ["ReduceDetails"]
       60 LOADK                            R11 K37 ["ToggleAction.RedoText"]
       61 NAMECALL                         R8 R8 K38 ["getText"]
       63 CALL                             R8 3 1
       64 JUMP                             ; [+7]
       65 GETTABLEKS                       R8 R0 K35 ["Localization"]
       67 LOADK                            R10 K36 ["ReduceDetails"]
       68 LOADK                            R11 K39 ["ToggleAction.UndoText"]
       69 NAMECALL                         R8 R8 K38 ["getText"]
       71 CALL                             R8 3 1
       72 SETTABLEKS                       R8 R7 K22 ["Text"]
       74 GETTABLEKS                       R9 R0 K40 ["IsDevtools"]
       76 JUMPIFNOT                        R9 ; [+8]
       77 GETTABLEKS                       R8 R0 K35 ["Localization"]
       79 LOADK                            R10 K36 ["ReduceDetails"]
       80 LOADK                            R11 K41 ["ToggleAction.IsDevtools"]
       81 NAMECALL                         R8 R8 K38 ["getText"]
       83 CALL                             R8 3 1
       84 JUMP                             ; [+18]
       85 GETTABLEKS                       R9 R0 K32 ["IsUndone"]
       87 JUMPIFNOT                        R9 ; [+8]
       88 GETTABLEKS                       R8 R0 K35 ["Localization"]
       90 LOADK                            R10 K36 ["ReduceDetails"]
       91 LOADK                            R11 K42 ["ToggleAction.RedoTooltip"]
       92 NAMECALL                         R8 R8 K38 ["getText"]
       94 CALL                             R8 3 1
       95 JUMP                             ; [+7]
       96 GETTABLEKS                       R8 R0 K35 ["Localization"]
       98 LOADK                            R10 K36 ["ReduceDetails"]
       99 LOADK                            R11 K43 ["ToggleAction.UndoTooltip"]
      100 NAMECALL                         R8 R8 K38 ["getText"]
      102 CALL                             R8 3 1
      103 SETTABLEKS                       R8 R7 K23 ["TooltipText"]
      105 GETTABLEKS                       R8 R0 K40 ["IsDevtools"]
      107 SETTABLEKS                       R8 R7 K24 ["Disabled"]
      109 GETTABLEKS                       R8 R0 K44 ["OnToggleActionClick"]
      111 SETTABLEKS                       R8 R7 K25 ["OnClick"]
      113 CALL                             R5 2 1
      114 SETTABLEKS                       R5 R4 K16 ["ToggleAction"]
      116 CALL                             R1 3 -1
      117 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{"Size", "Position", "LayoutOrder", "Layout", "HorizontalAlignment", "VerticalAlignment"}]
        5 GETTABLEKS                       R4 R0 K1 ["Size"]
        7 SETTABLEKS                       R4 R3 K1 ["Size"]
        9 GETTABLEKS                       R4 R0 K2 ["Position"]
       11 SETTABLEKS                       R4 R3 K2 ["Position"]
       13 GETTABLEKS                       R4 R0 K3 ["LayoutOrder"]
       15 SETTABLEKS                       R4 R3 K3 ["LayoutOrder"]
       17 GETIMPORT                        R4 K11 [Enum.FillDirection.Horizontal]
       19 SETTABLEKS                       R4 R3 K4 ["Layout"]
       21 GETIMPORT                        R4 K13 [Enum.HorizontalAlignment.Right]
       23 SETTABLEKS                       R4 R3 K5 ["HorizontalAlignment"]
       25 GETIMPORT                        R4 K15 [Enum.VerticalAlignment.Center]
       27 SETTABLEKS                       R4 R3 K6 ["VerticalAlignment"]
       29 DUPTABLE                         R4 K18 [{"SetState", "Tabs"}]
       30 GETUPVAL                         R5 0
       31 GETTABLEKS                       R5 R5 K0 ["createElement"]
       33 GETUPVAL                         R6 2
       34 DUPTABLE                         R7 K28 [{["LayoutOrder"] = -1, ["Size"], ["AutomaticSize"], ["BackgroundStyle"] = "None", ["LeftIcon"] = "rbxasset://textures/RoduxDevtools/SetState.png", ["Text"], ["TooltipText"], ["OnClick"]}]
       35 GETIMPORT                        R8 K31 [UDim2.fromScale]
       37 LOADN                            R9 0
       38 LOADN                            R10 1
       39 CALL                             R8 2 1
       40 SETTABLEKS                       R8 R7 K1 ["Size"]
       42 GETIMPORT                        R8 K33 [Enum.AutomaticSize.X]
       44 SETTABLEKS                       R8 R7 K20 ["AutomaticSize"]
       46 GETTABLEKS                       R8 R0 K34 ["Localization"]
       48 LOADK                            R10 K35 ["ReduceDetails"]
       49 LOADK                            R11 K36 ["SetState.Text"]
       50 NAMECALL                         R8 R8 K37 ["getText"]
       52 CALL                             R8 3 1
       53 SETTABLEKS                       R8 R7 K25 ["Text"]
       55 GETTABLEKS                       R8 R0 K34 ["Localization"]
       57 LOADK                            R10 K35 ["ReduceDetails"]
       58 LOADK                            R11 K38 ["SetState.Tooltip"]
       59 NAMECALL                         R8 R8 K37 ["getText"]
       61 CALL                             R8 3 1
       62 SETTABLEKS                       R8 R7 K26 ["TooltipText"]
       64 GETTABLEKS                       R8 R0 K39 ["OnSetStateClick"]
       66 SETTABLEKS                       R8 R7 K27 ["OnClick"]
       68 CALL                             R5 2 1
       69 SETTABLEKS                       R5 R4 K16 ["SetState"]
       71 GETUPVAL                         R5 0
       72 GETTABLEKS                       R5 R5 K0 ["createElement"]
       74 GETUPVAL                         R6 3
       75 DUPTABLE                         R7 K42 [{"Tabs", "SelectedTab", "OnTabSelected"}]
       76 GETTABLEKS                       R8 R0 K17 ["Tabs"]
       78 SETTABLEKS                       R8 R7 K17 ["Tabs"]
       80 GETTABLEKS                       R8 R0 K43 ["Selected"]
       82 SETTABLEKS                       R8 R7 K40 ["SelectedTab"]
       84 GETTABLEKS                       R8 R0 K41 ["OnTabSelected"]
       86 SETTABLEKS                       R8 R7 K41 ["OnTabSelected"]
       88 CALL                             R5 2 1
       89 SETTABLEKS                       R5 R4 K17 ["Tabs"]
       91 CALL                             R1 3 -1
       92 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"selectedStateTab"}]
        2 SETTABLEKS                       R0 R3 K0 ["selectedStateTab"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_4:
        0 NEWTABLE                         R1 0 2
        2 DUPTABLE                         R2 K6 [{[1] = "rbxasset://textures/RoduxDevtools/StateTabs/Diff.png", ["Label"] = "Diff", ["Tooltip"] = "The changes in state as a result of the reduced action"}]
        3 DUPTABLE                         R3 K10 [{[1] = "rbxasset://textures/RoduxDevtools/StateTabs/Full.png", ["Label"] = "Full", ["Tooltip"] = "The full state after the action was reduced"}]
        4 SETLIST                          R1 R2 2 [1]
        6 SETTABLEKS                       R1 R0 K11 ["stateTabs"]
        8 NEWCLOSURE                       R1 P0
        9 CAPTURE                          VAL R0
       10 SETTABLEKS                       R1 R0 K12 ["setStateTab"]
       12 DUPTABLE                         R3 K22 [{["summaryExpanded"] = True, ["actionExpanded"] = True, ["stateExpanded"] = True, ["selectedStateTab"], ["diffText"] = , ["fullText"] = , ["actionText"] = }]
       13 GETTABLEKS                       R5 R0 K11 ["stateTabs"]
       15 GETTABLEN                        R4 R5 1
       16 SETTABLEKS                       R4 R3 K17 ["selectedStateTab"]
       18 NAMECALL                         R1 R0 K23 ["setState"]
       20 CALL                             R1 2 0
       21 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["computeText"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R2 R0 K0 ["stateTabs"]
        2 GETTABLEN                        R1 R2 1
        3 GETTABLEKS                       R2 R0 K1 ["props"]
        5 GETTABLEKS                       R2 R2 K2 ["Localization"]
        7 LOADK                            R4 K3 ["ReduceDetails"]
        8 LOADK                            R5 K4 ["StateTab.Diff.Label"]
        9 NAMECALL                         R2 R2 K5 ["getText"]
       11 CALL                             R2 3 1
       12 SETTABLEKS                       R2 R1 K6 ["Label"]
       14 GETTABLEKS                       R2 R0 K0 ["stateTabs"]
       16 GETTABLEN                        R1 R2 1
       17 GETTABLEKS                       R2 R0 K1 ["props"]
       19 GETTABLEKS                       R2 R2 K2 ["Localization"]
       21 LOADK                            R4 K3 ["ReduceDetails"]
       22 LOADK                            R5 K7 ["StateTab.Diff.Tooltip"]
       23 NAMECALL                         R2 R2 K5 ["getText"]
       25 CALL                             R2 3 1
       26 SETTABLEKS                       R2 R1 K8 ["Tooltip"]
       28 GETTABLEKS                       R2 R0 K0 ["stateTabs"]
       30 GETTABLEN                        R1 R2 2
       31 GETTABLEKS                       R2 R0 K1 ["props"]
       33 GETTABLEKS                       R2 R2 K2 ["Localization"]
       35 LOADK                            R4 K3 ["ReduceDetails"]
       36 LOADK                            R5 K9 ["StateTab.Full.Label"]
       37 NAMECALL                         R2 R2 K5 ["getText"]
       39 CALL                             R2 3 1
       40 SETTABLEKS                       R2 R1 K6 ["Label"]
       42 GETTABLEKS                       R2 R0 K0 ["stateTabs"]
       44 GETTABLEN                        R1 R2 2
       45 GETTABLEKS                       R2 R0 K1 ["props"]
       47 GETTABLEKS                       R2 R2 K2 ["Localization"]
       49 LOADK                            R4 K3 ["ReduceDetails"]
       50 LOADK                            R5 K10 ["StateTab.Full.Tooltip"]
       51 NAMECALL                         R2 R2 K5 ["getText"]
       53 CALL                             R2 3 1
       54 SETTABLEKS                       R2 R1 K8 ["Tooltip"]
       56 GETIMPORT                        R1 K13 [task.defer]
       58 NEWCLOSURE                       R2 P0
       59 CAPTURE                          VAL R0
       60 CALL                             R1 1 0
       61 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Event"]
        6 JUMPIF                           R3 ; [+1]
        7 RETURN                           R0 0
        8 GETTABLEKS                       R4 R3 K3 ["isStub"]
       10 JUMPIFNOT                        R4 ; [+1]
       11 RETURN                           R0 0
       12 GETTABLEKS                       R4 R3 K0 ["props"]
       14 NEWTABLE                         R5 0 3
       16 GETTABLEKS                       R6 R2 K4 ["selectedStateTab"]
       18 GETTABLEKS                       R8 R0 K5 ["stateTabs"]
       20 GETTABLEN                        R7 R8 1
       21 JUMPIFNOTEQ                      R6 R7 ; [+6]
       23 LOADK                            R6 K6 ["diff"]
       24 SETTABLEN                        R6 R5 1
       25 LOADK                            R6 K7 ["full"]
       26 SETTABLEN                        R6 R5 2
       27 JUMP                             ; [+4]
       28 LOADK                            R6 K7 ["full"]
       29 SETTABLEN                        R6 R5 1
       30 LOADK                            R6 K6 ["diff"]
       31 SETTABLEN                        R6 R5 2
       32 GETTABLEKS                       R6 R2 K8 ["actionExpanded"]
       34 JUMPIFNOT                        R6 ; [+9]
       35 LOADN                            R8 1
       36 LOADK                            R9 K9 ["action"]
       37 FASTCALL3                        TABLE_INSERT R5 R8 R9
       39 MOVE                             R7 R5
       40 GETIMPORT                        R6 K12 [table.insert]
       42 CALL                             R6 3 0
       43 JUMP                             ; [+2]
       44 LOADK                            R6 K9 ["action"]
       45 SETTABLEN                        R6 R5 3
       46 MOVE                             R6 R5
       47 LOADNIL                          R7
       48 LOADNIL                          R8
       49 FORGPREP                         R6
       50 GETTABLEKS                       R11 R0 K0 ["props"]
       52 GETTABLEKS                       R11 R11 K2 ["Event"]
       54 JUMPIFEQ                         R11 R3 ; [+2]
       56 RETURN                           R0 0
       57 JUMPIFNOTEQKS                    R10 K9 ["action"] ; [+13]
       59 GETUPVAL                         R11 0
       60 GETTABLEKS                       R12 R4 K9 ["action"]
       62 DUPTABLE                         R13 K20 [{["depth"] = 100, ["multiline"] = True, ["maxLineLength"] = 100, ["indent"] = "  "}]
       63 CALL                             R11 2 1
       64 DUPTABLE                         R14 K22 [{"actionText"}]
       65 SETTABLEKS                       R11 R14 K21 ["actionText"]
       67 NAMECALL                         R12 R0 K23 ["setState"]
       69 CALL                             R12 2 0
       70 JUMP                             ; [+42]
       71 JUMPIFNOTEQKS                    R10 K6 ["diff"] ; [+28]
       73 GETTABLEKS                       R12 R4 K24 ["lastState"]
       75 JUMPIFEQKNIL                     R12 ; [+8]
       77 GETUPVAL                         R11 1
       78 GETTABLEKS                       R12 R4 K24 ["lastState"]
       80 GETTABLEKS                       R13 R4 K1 ["state"]
       82 CALL                             R11 2 1
       83 JUMP                             ; [+9]
       84 GETTABLEKS                       R11 R0 K0 ["props"]
       86 GETTABLEKS                       R11 R11 K25 ["Localization"]
       88 LOADK                            R13 K26 ["ReduceDetails"]
       89 LOADK                            R14 K27 ["NoPriorState"]
       90 NAMECALL                         R11 R11 K28 ["getText"]
       92 CALL                             R11 3 1
       93 DUPTABLE                         R14 K30 [{"diffText"}]
       94 SETTABLEKS                       R11 R14 K29 ["diffText"]
       96 NAMECALL                         R12 R0 K23 ["setState"]
       98 CALL                             R12 2 0
       99 JUMP                             ; [+13]
      100 JUMPIFNOTEQKS                    R10 K7 ["full"] ; [+12]
      102 GETUPVAL                         R11 0
      103 GETTABLEKS                       R12 R4 K1 ["state"]
      105 DUPTABLE                         R13 K20 [{["depth"] = 100, ["multiline"] = True, ["maxLineLength"] = 100, ["indent"] = "  "}]
      106 CALL                             R11 2 1
      107 DUPTABLE                         R14 K32 [{"fullText"}]
      108 SETTABLEKS                       R11 R14 K31 ["fullText"]
      110 NAMECALL                         R12 R0 K23 ["setState"]
      112 CALL                             R12 2 0
      113 GETIMPORT                        R11 K35 [task.wait]
      115 LOADK                            R12 K36 [0.03333333333333333]
      116 CALL                             R11 1 0
      117 FORGLOOP                         R6 2 ; [-68]
      119 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["computeText"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R2 K1 ["Event"]
        4 GETTABLEKS                       R3 R1 K1 ["Event"]
        6 JUMPIFEQ                         R2 R3 ; [+25]
        8 DUPTABLE                         R4 K5 [{"diffText", "fullText", "actionText"}]
        9 GETUPVAL                         R5 0
       10 GETTABLEKS                       R5 R5 K6 ["None"]
       12 SETTABLEKS                       R5 R4 K2 ["diffText"]
       14 GETUPVAL                         R5 0
       15 GETTABLEKS                       R5 R5 K6 ["None"]
       17 SETTABLEKS                       R5 R4 K3 ["fullText"]
       19 GETUPVAL                         R5 0
       20 GETTABLEKS                       R5 R5 K6 ["None"]
       22 SETTABLEKS                       R5 R4 K4 ["actionText"]
       24 NAMECALL                         R2 R0 K7 ["setState"]
       26 CALL                             R2 2 0
       27 GETIMPORT                        R2 K10 [task.defer]
       29 NEWCLOSURE                       R3 P0
       30 CAPTURE                          VAL R0
       31 CALL                             R2 1 0
       32 RETURN                           R0 0

PROTO_10:
        0 DUPTABLE                         R1 K1 [{"summaryExpanded"}]
        1 GETTABLEKS                       R3 R0 K0 ["summaryExpanded"]
        3 NOT                              R2 R3
        4 SETTABLEKS                       R2 R1 K0 ["summaryExpanded"]
        6 RETURN                           R1 1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_10]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_12:
        0 DUPTABLE                         R1 K1 [{"actionExpanded"}]
        1 GETTABLEKS                       R3 R0 K0 ["actionExpanded"]
        3 NOT                              R2 R3
        4 SETTABLEKS                       R2 R1 K0 ["actionExpanded"]
        6 RETURN                           R1 1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_12]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 JUMPIFNOT                        R0 ; [+19]
        5 GETUPVAL                         R0 2
        6 GETTABLEKS                       R0 R0 K0 ["props"]
        8 GETTABLEKS                       R0 R0 K1 ["OnRedoAction"]
       10 JUMPIF                           R0 ; [+1]
       11 RETURN                           R0 0
       12 GETUPVAL                         R0 2
       13 GETTABLEKS                       R0 R0 K0 ["props"]
       15 GETTABLEKS                       R0 R0 K1 ["OnRedoAction"]
       17 GETUPVAL                         R1 2
       18 GETTABLEKS                       R1 R1 K0 ["props"]
       20 GETTABLEKS                       R1 R1 K2 ["SelectedIndex"]
       22 CALL                             R0 1 0
       23 RETURN                           R0 0
       24 GETUPVAL                         R0 2
       25 GETTABLEKS                       R0 R0 K0 ["props"]
       27 GETTABLEKS                       R0 R0 K3 ["OnUndoAction"]
       29 JUMPIF                           R0 ; [+1]
       30 RETURN                           R0 0
       31 GETUPVAL                         R0 2
       32 GETTABLEKS                       R0 R0 K0 ["props"]
       34 GETTABLEKS                       R0 R0 K3 ["OnUndoAction"]
       36 GETUPVAL                         R1 2
       37 GETTABLEKS                       R1 R1 K0 ["props"]
       39 GETTABLEKS                       R1 R1 K2 ["SelectedIndex"]
       41 CALL                             R0 1 0
       42 RETURN                           R0 0

PROTO_15:
        0 DUPTABLE                         R1 K1 [{"stateExpanded"}]
        1 GETTABLEKS                       R3 R0 K0 ["stateExpanded"]
        3 NOT                              R2 R3
        4 SETTABLEKS                       R2 R1 K0 ["stateExpanded"]
        6 RETURN                           R1 1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_15]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["OnSetState"]
        5 JUMPIF                           R0 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R0 0
        8 GETTABLEKS                       R0 R0 K0 ["props"]
       10 GETTABLEKS                       R0 R0 K1 ["OnSetState"]
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K0 ["props"]
       15 GETTABLEKS                       R1 R1 K2 ["SelectedIndex"]
       17 CALL                             R0 1 0
       18 RETURN                           R0 0

PROTO_18:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Event"]
        4 JUMPIF                           R2 ; [+2]
        5 LOADNIL                          R3
        6 RETURN                           R3 1
        7 GETTABLEKS                       R3 R2 K0 ["props"]
        9 GETTABLEKS                       R5 R0 K2 ["state"]
       11 GETTABLEKS                       R5 R5 K3 ["selectedStateTab"]
       13 GETTABLEKS                       R7 R0 K4 ["stateTabs"]
       15 GETTABLEN                        R6 R7 1
       16 JUMPIFNOTEQ                      R5 R6 ; [+6]
       18 GETTABLEKS                       R4 R0 K2 ["state"]
       20 GETTABLEKS                       R4 R4 K5 ["diffText"]
       22 JUMP                             ; [+4]
       23 GETTABLEKS                       R4 R0 K2 ["state"]
       25 GETTABLEKS                       R4 R4 K6 ["fullText"]
       27 GETTABLEKS                       R5 R0 K2 ["state"]
       29 GETTABLEKS                       R5 R5 K7 ["actionText"]
       31 LOADB                            R6 0
       32 GETTABLEKS                       R7 R2 K8 ["altered"]
       34 JUMPIFEQKNIL                     R7 ; [+9]
       36 GETTABLEKS                       R7 R2 K8 ["altered"]
       38 GETTABLEKS                       R7 R7 K9 ["skipped"]
       40 JUMPIFEQKB                       R7 TRUE ; [+2]
       42 LOADB                            R6 0 +1
       43 LOADB                            R6 1
       44 GETTABLEKS                       R8 R3 K10 ["isDevtools"]
       46 JUMPIFEQKB                       R8 TRUE ; [+2]
       48 LOADB                            R7 0 +1
       49 LOADB                            R7 1
       50 GETUPVAL                         R8 0
       51 GETTABLEKS                       R8 R8 K11 ["createElement"]
       53 GETUPVAL                         R9 1
       54 LOADNIL                          R10
       55 DUPTABLE                         R11 K13 [{"ReduceDetails"}]
       56 GETUPVAL                         R12 0
       57 GETTABLEKS                       R12 R12 K11 ["createElement"]
       59 GETUPVAL                         R13 2
       60 DUPTABLE                         R14 K18 [{"Size", "AutomaticCanvasSize", "Layout", "Spacing"}]
       61 GETIMPORT                        R15 K21 [UDim2.fromScale]
       63 LOADN                            R16 1
       64 LOADN                            R17 1
       65 CALL                             R15 2 1
       66 SETTABLEKS                       R15 R14 K14 ["Size"]
       68 GETIMPORT                        R15 K25 [Enum.AutomaticSize.Y]
       70 SETTABLEKS                       R15 R14 K15 ["AutomaticCanvasSize"]
       72 GETIMPORT                        R15 K28 [Enum.FillDirection.Vertical]
       74 SETTABLEKS                       R15 R14 K16 ["Layout"]
       76 GETIMPORT                        R15 K31 [UDim.new]
       78 LOADN                            R16 0
       79 LOADN                            R17 5
       80 CALL                             R15 2 1
       81 SETTABLEKS                       R15 R14 K17 ["Spacing"]
       83 DUPTABLE                         R15 K37 [{"SummaryInfo", "SummarySeparator", "ActionInfo", "ActionSeparator", "StateInfo"}]
       84 GETUPVAL                         R16 0
       85 GETTABLEKS                       R16 R16 K11 ["createElement"]
       87 GETUPVAL                         R17 3
       88 DUPTABLE                         R18 K47 [{["Style"] = "Section", ["LayoutOrder"], ["Size"], ["Text"], ["ContentPadding"] = 5, ["HorizontalAlignment"], ["Expanded"], ["OnExpandedChanged"]}]
       89 GETUPVAL                         R19 4
       90 CALL                             R19 0 1
       91 SETTABLEKS                       R19 R18 K40 ["LayoutOrder"]
       93 GETIMPORT                        R19 K48 [UDim2.new]
       95 LOADN                            R20 1
       96 LOADN                            R21 0
       97 LOADN                            R22 0
       98 LOADN                            R23 32
       99 CALL                             R19 4 1
      100 SETTABLEKS                       R19 R18 K14 ["Size"]
      102 GETTABLEKS                       R19 R0 K0 ["props"]
      104 GETTABLEKS                       R19 R19 K49 ["Localization"]
      106 LOADK                            R21 K12 ["ReduceDetails"]
      107 LOADK                            R22 K50 ["SummaryTitle"]
      108 NAMECALL                         R19 R19 K51 ["getText"]
      110 CALL                             R19 3 1
      111 SETTABLEKS                       R19 R18 K41 ["Text"]
      113 GETIMPORT                        R19 K53 [Enum.HorizontalAlignment.Left]
      115 SETTABLEKS                       R19 R18 K44 ["HorizontalAlignment"]
      117 GETTABLEKS                       R19 R0 K2 ["state"]
      119 GETTABLEKS                       R19 R19 K54 ["summaryExpanded"]
      121 SETTABLEKS                       R19 R18 K45 ["Expanded"]
      123 NEWCLOSURE                       R19 P0
      124 CAPTURE                          VAL R0
      125 SETTABLEKS                       R19 R18 K46 ["OnExpandedChanged"]
      127 DUPTABLE                         R19 K56 [{"SummaryLabel"}]
      128 GETUPVAL                         R20 0
      129 GETTABLEKS                       R20 R20 K11 ["createElement"]
      131 GETUPVAL                         R21 5
      132 DUPTABLE                         R22 K60 [{["Size"], ["AutomaticSize"], ["TextXAlignment"], ["TextWrapped"] = True, ["Text"]}]
      133 GETIMPORT                        R23 K21 [UDim2.fromScale]
      135 LOADN                            R24 1
      136 LOADN                            R25 0
      137 CALL                             R23 2 1
      138 SETTABLEKS                       R23 R22 K14 ["Size"]
      140 GETIMPORT                        R23 K25 [Enum.AutomaticSize.Y]
      142 SETTABLEKS                       R23 R22 K23 ["AutomaticSize"]
      144 GETIMPORT                        R23 K61 [Enum.TextXAlignment.Left]
      146 SETTABLEKS                       R23 R22 K57 ["TextXAlignment"]
      148 GETTABLEKS                       R24 R2 K62 ["isStub"]
      150 JUMPIFNOT                        R24 ; [+10]
      151 GETTABLEKS                       R23 R0 K0 ["props"]
      153 GETTABLEKS                       R23 R23 K49 ["Localization"]
      155 LOADK                            R25 K63 ["Common"]
      156 LOADK                            R26 K64 ["LoadingStub"]
      157 NAMECALL                         R23 R23 K51 ["getText"]
      159 CALL                             R23 3 1
      160 JUMP                             ; [+36]
      161 GETTABLEKS                       R23 R0 K0 ["props"]
      163 GETTABLEKS                       R23 R23 K49 ["Localization"]
      165 LOADK                            R25 K12 ["ReduceDetails"]
      166 LOADK                            R26 K65 ["Summary"]
      167 DUPTABLE                         R27 K70 [{"action", "elapsed", "timestamp", "source"}]
      168 GETTABLEKS                       R28 R3 K66 ["action"]
      170 GETTABLEKS                       R28 R28 K71 ["type"]
      172 SETTABLEKS                       R28 R27 K66 ["action"]
      174 GETTABLEKS                       R28 R3 K72 ["elapsedMs"]
      176 SETTABLEKS                       R28 R27 K67 ["elapsed"]
      178 GETIMPORT                        R28 K75 [DateTime.fromUnixTimestampMillis]
      180 GETTABLEKS                       R29 R2 K68 ["timestamp"]
      182 CALL                             R28 1 1
      183 LOADK                            R30 K76 ["h:mm:ss.SSS a"]
      184 LOADK                            R31 K77 ["en-us"]
      185 NAMECALL                         R28 R28 K78 ["FormatLocalTime"]
      187 CALL                             R28 3 1
      188 SETTABLEKS                       R28 R27 K68 ["timestamp"]
      190 GETTABLEKS                       R28 R2 K69 ["source"]
      192 SETTABLEKS                       R28 R27 K69 ["source"]
      194 NAMECALL                         R23 R23 K51 ["getText"]
      196 CALL                             R23 4 1
      197 SETTABLEKS                       R23 R22 K41 ["Text"]
      199 CALL                             R20 2 1
      200 SETTABLEKS                       R20 R19 K55 ["SummaryLabel"]
      202 CALL                             R16 3 1
      203 SETTABLEKS                       R16 R15 K32 ["SummaryInfo"]
      205 GETUPVAL                         R16 0
      206 GETTABLEKS                       R16 R16 K11 ["createElement"]
      208 GETUPVAL                         R17 6
      209 DUPTABLE                         R18 K79 [{"LayoutOrder"}]
      210 GETUPVAL                         R19 4
      211 CALL                             R19 0 1
      212 SETTABLEKS                       R19 R18 K40 ["LayoutOrder"]
      214 CALL                             R16 2 1
      215 SETTABLEKS                       R16 R15 K33 ["SummarySeparator"]
      217 GETUPVAL                         R16 0
      218 GETTABLEKS                       R16 R16 K11 ["createElement"]
      220 GETUPVAL                         R17 3
      221 DUPTABLE                         R18 K82 [{["Style"] = "Section", ["LayoutOrder"], ["Size"], ["Text"], ["ContentPadding"] = 5, ["HorizontalAlignment"], ["Expanded"], ["OnExpandedChanged"], ["HeaderComponent"], ["HeaderComponentProps"]}]
      222 GETUPVAL                         R19 4
      223 CALL                             R19 0 1
      224 SETTABLEKS                       R19 R18 K40 ["LayoutOrder"]
      226 GETIMPORT                        R19 K48 [UDim2.new]
      228 LOADN                            R20 1
      229 LOADN                            R21 0
      230 LOADN                            R22 0
      231 LOADN                            R23 32
      232 CALL                             R19 4 1
      233 SETTABLEKS                       R19 R18 K14 ["Size"]
      235 GETTABLEKS                       R19 R0 K0 ["props"]
      237 GETTABLEKS                       R19 R19 K49 ["Localization"]
      239 LOADK                            R21 K12 ["ReduceDetails"]
      240 LOADK                            R22 K83 ["ActionTitle"]
      241 NAMECALL                         R19 R19 K51 ["getText"]
      243 CALL                             R19 3 1
      244 SETTABLEKS                       R19 R18 K41 ["Text"]
      246 GETIMPORT                        R19 K53 [Enum.HorizontalAlignment.Left]
      248 SETTABLEKS                       R19 R18 K44 ["HorizontalAlignment"]
      250 GETTABLEKS                       R19 R0 K2 ["state"]
      252 GETTABLEKS                       R19 R19 K84 ["actionExpanded"]
      254 SETTABLEKS                       R19 R18 K45 ["Expanded"]
      256 NEWCLOSURE                       R19 P1
      257 CAPTURE                          VAL R0
      258 SETTABLEKS                       R19 R18 K46 ["OnExpandedChanged"]
      260 GETUPVAL                         R19 7
      261 SETTABLEKS                       R19 R18 K80 ["HeaderComponent"]
      263 DUPTABLE                         R19 K88 [{"Localization", "IsUndone", "IsDevtools", "OnToggleActionClick"}]
      264 GETTABLEKS                       R20 R0 K0 ["props"]
      266 GETTABLEKS                       R20 R20 K49 ["Localization"]
      268 SETTABLEKS                       R20 R19 K49 ["Localization"]
      270 SETTABLEKS                       R6 R19 K85 ["IsUndone"]
      272 SETTABLEKS                       R7 R19 K86 ["IsDevtools"]
      274 NEWCLOSURE                       R20 P2
      275 CAPTURE                          VAL R7
      276 CAPTURE                          VAL R6
      277 CAPTURE                          VAL R0
      278 SETTABLEKS                       R20 R19 K87 ["OnToggleActionClick"]
      280 SETTABLEKS                       R19 R18 K81 ["HeaderComponentProps"]
      282 DUPTABLE                         R19 K90 [{"ActionLabel"}]
      283 JUMPIFEQKNIL                     R5 ; [+22]
      285 GETUPVAL                         R20 0
      286 GETTABLEKS                       R20 R20 K11 ["createElement"]
      288 GETUPVAL                         R21 8
      289 DUPTABLE                         R22 K95 [{["MaxHeight"] = 300, ["TextXAlignment"], ["TextYAlignment"], ["Font"], ["Text"]}]
      290 GETIMPORT                        R23 K61 [Enum.TextXAlignment.Left]
      292 SETTABLEKS                       R23 R22 K57 ["TextXAlignment"]
      294 GETIMPORT                        R23 K97 [Enum.TextYAlignment.Top]
      296 SETTABLEKS                       R23 R22 K93 ["TextYAlignment"]
      298 GETIMPORT                        R23 K99 [Enum.Font.RobotoMono]
      300 SETTABLEKS                       R23 R22 K94 ["Font"]
      302 SETTABLEKS                       R5 R22 K41 ["Text"]
      304 CALL                             R20 2 1
      305 JUMP                             ; [+6]
      306 GETUPVAL                         R20 0
      307 GETTABLEKS                       R20 R20 K11 ["createElement"]
      309 GETUPVAL                         R21 9
      310 DUPTABLE                         R22 K101 [{["LineCount"] = 5}]
      311 CALL                             R20 2 1
      312 SETTABLEKS                       R20 R19 K89 ["ActionLabel"]
      314 CALL                             R16 3 1
      315 SETTABLEKS                       R16 R15 K34 ["ActionInfo"]
      317 GETUPVAL                         R16 0
      318 GETTABLEKS                       R16 R16 K11 ["createElement"]
      320 GETUPVAL                         R17 6
      321 DUPTABLE                         R18 K79 [{"LayoutOrder"}]
      322 GETUPVAL                         R19 4
      323 CALL                             R19 0 1
      324 SETTABLEKS                       R19 R18 K40 ["LayoutOrder"]
      326 CALL                             R16 2 1
      327 SETTABLEKS                       R16 R15 K35 ["ActionSeparator"]
      329 GETUPVAL                         R16 0
      330 GETTABLEKS                       R16 R16 K11 ["createElement"]
      332 GETUPVAL                         R17 3
      333 DUPTABLE                         R18 K82 [{["Style"] = "Section", ["LayoutOrder"], ["Size"], ["Text"], ["ContentPadding"] = 5, ["HorizontalAlignment"], ["Expanded"], ["OnExpandedChanged"], ["HeaderComponent"], ["HeaderComponentProps"]}]
      334 GETUPVAL                         R19 4
      335 CALL                             R19 0 1
      336 SETTABLEKS                       R19 R18 K40 ["LayoutOrder"]
      338 GETIMPORT                        R19 K48 [UDim2.new]
      340 LOADN                            R20 1
      341 LOADN                            R21 0
      342 LOADN                            R22 0
      343 LOADN                            R23 32
      344 CALL                             R19 4 1
      345 SETTABLEKS                       R19 R18 K14 ["Size"]
      347 GETTABLEKS                       R19 R0 K0 ["props"]
      349 GETTABLEKS                       R19 R19 K49 ["Localization"]
      351 LOADK                            R21 K12 ["ReduceDetails"]
      352 LOADK                            R22 K102 ["StateTitle"]
      353 NAMECALL                         R19 R19 K51 ["getText"]
      355 CALL                             R19 3 1
      356 SETTABLEKS                       R19 R18 K41 ["Text"]
      358 GETIMPORT                        R19 K53 [Enum.HorizontalAlignment.Left]
      360 SETTABLEKS                       R19 R18 K44 ["HorizontalAlignment"]
      362 GETTABLEKS                       R19 R0 K2 ["state"]
      364 GETTABLEKS                       R19 R19 K103 ["stateExpanded"]
      366 SETTABLEKS                       R19 R18 K45 ["Expanded"]
      368 NEWCLOSURE                       R19 P3
      369 CAPTURE                          VAL R0
      370 SETTABLEKS                       R19 R18 K46 ["OnExpandedChanged"]
      372 GETUPVAL                         R19 10
      373 SETTABLEKS                       R19 R18 K80 ["HeaderComponent"]
      375 DUPTABLE                         R19 K108 [{"Localization", "Tabs", "Selected", "OnTabSelected", "OnSetStateClick"}]
      376 GETTABLEKS                       R20 R0 K0 ["props"]
      378 GETTABLEKS                       R20 R20 K49 ["Localization"]
      380 SETTABLEKS                       R20 R19 K49 ["Localization"]
      382 GETTABLEKS                       R20 R0 K4 ["stateTabs"]
      384 SETTABLEKS                       R20 R19 K104 ["Tabs"]
      386 GETTABLEKS                       R20 R0 K2 ["state"]
      388 GETTABLEKS                       R20 R20 K3 ["selectedStateTab"]
      390 SETTABLEKS                       R20 R19 K105 ["Selected"]
      392 GETTABLEKS                       R20 R0 K109 ["setStateTab"]
      394 SETTABLEKS                       R20 R19 K106 ["OnTabSelected"]
      396 NEWCLOSURE                       R20 P4
      397 CAPTURE                          VAL R0
      398 SETTABLEKS                       R20 R19 K107 ["OnSetStateClick"]
      400 SETTABLEKS                       R19 R18 K81 ["HeaderComponentProps"]
      402 DUPTABLE                         R19 K111 [{"StateLabel"}]
      403 JUMPIFEQKNIL                     R4 ; [+22]
      405 GETUPVAL                         R20 0
      406 GETTABLEKS                       R20 R20 K11 ["createElement"]
      408 GETUPVAL                         R21 8
      409 DUPTABLE                         R22 K114 [{["MaxHeight"] = 400, ["TextXAlignment"], ["TextYAlignment"], ["Font"], ["Text"], ["RichText"] = True}]
      410 GETIMPORT                        R23 K61 [Enum.TextXAlignment.Left]
      412 SETTABLEKS                       R23 R22 K57 ["TextXAlignment"]
      414 GETIMPORT                        R23 K97 [Enum.TextYAlignment.Top]
      416 SETTABLEKS                       R23 R22 K93 ["TextYAlignment"]
      418 GETIMPORT                        R23 K99 [Enum.Font.RobotoMono]
      420 SETTABLEKS                       R23 R22 K94 ["Font"]
      422 SETTABLEKS                       R4 R22 K41 ["Text"]
      424 CALL                             R20 2 1
      425 JUMP                             ; [+20]
      426 GETUPVAL                         R20 0
      427 GETTABLEKS                       R20 R20 K11 ["createElement"]
      429 GETUPVAL                         R21 9
      430 DUPTABLE                         R22 K115 [{"LineCount"}]
      431 GETTABLEKS                       R24 R0 K2 ["state"]
      433 GETTABLEKS                       R24 R24 K3 ["selectedStateTab"]
      435 GETTABLEKS                       R26 R0 K4 ["stateTabs"]
      437 GETTABLEN                        R25 R26 1
      438 JUMPIFNOTEQ                      R24 R25 ; [+3]
      440 LOADN                            R23 10
      441 JUMP                             ; [+1]
      442 LOADN                            R23 30
      443 SETTABLEKS                       R23 R22 K100 ["LineCount"]
      445 CALL                             R20 2 1
      446 SETTABLEKS                       R20 R19 K110 ["StateLabel"]
      448 CALL                             R16 3 1
      449 SETTABLEKS                       R16 R15 K36 ["StateInfo"]
      451 CALL                             R12 3 1
      452 SETTABLEKS                       R12 R11 K12 ["ReduceDetails"]
      454 CALL                             R8 3 -1
      455 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Src"]
       15 GETTABLEKS                       R2 R2 K6 ["Types"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K7 ["Packages"]
       22 GETTABLEKS                       R3 R3 K8 ["React"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K7 ["Packages"]
       29 GETTABLEKS                       R4 R4 K9 ["Framework"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K4 [require]
       34 GETTABLEKS                       R5 R0 K7 ["Packages"]
       36 GETTABLEKS                       R5 R5 K10 ["Dash"]
       38 CALL                             R4 1 1
       39 GETTABLEKS                       R5 R4 K11 ["pretty"]
       41 GETIMPORT                        R6 K4 [require]
       43 GETTABLEKS                       R7 R0 K5 ["Src"]
       45 GETTABLEKS                       R7 R7 K12 ["Util"]
       47 GETTABLEKS                       R7 R7 K13 ["diff"]
       49 CALL                             R6 1 1
       50 GETTABLEKS                       R7 R3 K14 ["ContextServices"]
       52 GETTABLEKS                       R8 R7 K15 ["withContext"]
       54 GETTABLEKS                       R9 R7 K16 ["Analytics"]
       56 GETTABLEKS                       R10 R7 K17 ["Localization"]
       58 GETTABLEKS                       R11 R3 K18 ["Style"]
       60 GETTABLEKS                       R11 R11 K19 ["Stylizer"]
       62 GETTABLEKS                       R12 R3 K20 ["UI"]
       64 GETTABLEKS                       R13 R12 K21 ["Pane"]
       66 GETTABLEKS                       R14 R12 K22 ["TextLabel"]
       68 GETTABLEKS                       R15 R12 K23 ["IconButton"]
       70 GETTABLEKS                       R16 R12 K24 ["Separator"]
       72 GETTABLEKS                       R17 R12 K25 ["ScrollingFrame"]
       74 GETTABLEKS                       R18 R12 K26 ["ExpandablePane"]
       76 GETTABLEKS                       R19 R12 K27 ["Tabs"]
       78 GETIMPORT                        R20 K4 [require]
       80 GETIMPORT                        R21 K1 [script]
       82 GETTABLEKS                       R21 R21 K2 ["Parent"]
       84 GETTABLEKS                       R21 R21 K2 ["Parent"]
       86 GETTABLEKS                       R21 R21 K28 ["LongText"]
       88 CALL                             R20 1 1
       89 GETIMPORT                        R21 K4 [require]
       91 GETIMPORT                        R22 K1 [script]
       93 GETTABLEKS                       R22 R22 K2 ["Parent"]
       95 GETTABLEKS                       R22 R22 K2 ["Parent"]
       97 GETTABLEKS                       R22 R22 K2 ["Parent"]
       99 GETTABLEKS                       R22 R22 K12 ["Util"]
      101 GETTABLEKS                       R22 R22 K29 ["counter"]
      103 CALL                             R21 1 1
      104 CALL                             R21 0 1
      105 DUPCLOSURE                       R22 K30 [PROTO_0]
      106 CAPTURE                          VAL R2
      107 DUPCLOSURE                       R23 K31 [PROTO_1]
      108 CAPTURE                          VAL R2
      109 CAPTURE                          VAL R13
      110 CAPTURE                          VAL R15
      111 DUPCLOSURE                       R24 K32 [PROTO_2]
      112 CAPTURE                          VAL R2
      113 CAPTURE                          VAL R13
      114 CAPTURE                          VAL R15
      115 CAPTURE                          VAL R19
      116 GETTABLEKS                       R25 R2 K33 ["PureComponent"]
      118 LOADK                            R27 K34 ["ReduceDetails"]
      119 NAMECALL                         R25 R25 K35 ["extend"]
      121 CALL                             R25 2 1
      122 DUPCLOSURE                       R26 K36 [PROTO_4]
      123 SETTABLEKS                       R26 R25 K37 ["init"]
      125 DUPCLOSURE                       R26 K38 [PROTO_6]
      126 SETTABLEKS                       R26 R25 K39 ["didMount"]
      128 DUPCLOSURE                       R26 K40 [PROTO_7]
      129 CAPTURE                          VAL R5
      130 CAPTURE                          VAL R6
      131 SETTABLEKS                       R26 R25 K41 ["computeText"]
      133 DUPCLOSURE                       R26 K42 [PROTO_9]
      134 CAPTURE                          VAL R2
      135 SETTABLEKS                       R26 R25 K43 ["didUpdate"]
      137 DUPCLOSURE                       R26 K44 [PROTO_18]
      138 CAPTURE                          VAL R2
      139 CAPTURE                          VAL R13
      140 CAPTURE                          VAL R17
      141 CAPTURE                          VAL R18
      142 CAPTURE                          VAL R21
      143 CAPTURE                          VAL R14
      144 CAPTURE                          VAL R16
      145 CAPTURE                          VAL R23
      146 CAPTURE                          VAL R20
      147 CAPTURE                          VAL R22
      148 CAPTURE                          VAL R24
      149 SETTABLEKS                       R26 R25 K45 ["render"]
      151 MOVE                             R26 R8
      152 DUPTABLE                         R27 K46 [{"Analytics", "Localization", "Stylizer"}]
      153 SETTABLEKS                       R9 R27 K16 ["Analytics"]
      155 SETTABLEKS                       R10 R27 K17 ["Localization"]
      157 SETTABLEKS                       R11 R27 K19 ["Stylizer"]
      159 CALL                             R26 1 1
      160 MOVE                             R27 R25
      161 CALL                             R26 1 1
      162 MOVE                             R25 R26
      163 RETURN                           R25 1
