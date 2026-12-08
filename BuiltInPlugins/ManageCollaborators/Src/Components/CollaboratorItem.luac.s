PROTO_0:
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+2]
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Enabled"]
        4 GETTABLEKS                       R3 R1 K2 ["OnClicked"]
        6 GETTABLEKS                       R4 R1 K3 ["Stylizer"]
        8 GETTABLEKS                       R6 R0 K4 ["state"]
       10 GETTABLEKS                       R6 R6 K5 ["isHovered"]
       12 JUMPIFNOT                        R6 ; [+2]
       13 LOADN                            R5 0
       14 JUMP                             ; [+1]
       15 LOADN                            R5 1
       16 GETUPVAL                         R6 0
       17 GETTABLEKS                       R6 R6 K6 ["createElement"]
       19 LOADK                            R7 K7 ["ImageButton"]
       20 NEWTABLE                         R8 16 0
       22 GETIMPORT                        R9 K10 [UDim2.fromOffset]
       24 GETTABLEKS                       R10 R4 K11 ["collaboratorItem"]
       26 GETTABLEKS                       R10 R10 K12 ["deleteButton"]
       28 GETTABLEKS                       R10 R10 K13 ["size"]
       30 GETTABLEKS                       R11 R4 K11 ["collaboratorItem"]
       32 GETTABLEKS                       R11 R11 K12 ["deleteButton"]
       34 GETTABLEKS                       R11 R11 K13 ["size"]
       36 CALL                             R9 2 1
       37 SETTABLEKS                       R9 R8 K14 ["Size"]
       39 GETIMPORT                        R9 K16 [UDim2.new]
       41 LOADN                            R10 1
       42 GETTABLEKS                       R11 R4 K11 ["collaboratorItem"]
       44 GETTABLEKS                       R11 R11 K17 ["xOffset"]
       46 LOADK                            R12 K18 [0.5]
       47 LOADN                            R13 0
       48 CALL                             R9 4 1
       49 SETTABLEKS                       R9 R8 K19 ["Position"]
       51 GETIMPORT                        R9 K21 [Vector2.new]
       53 LOADN                            R10 1
       54 LOADK                            R11 K18 [0.5]
       55 CALL                             R9 2 1
       56 SETTABLEKS                       R9 R8 K22 ["AnchorPoint"]
       58 GETTABLEKS                       R9 R4 K23 ["deleteIcon"]
       60 SETTABLEKS                       R9 R8 K24 ["Image"]
       62 SETTABLEKS                       R5 R8 K25 ["BackgroundTransparency"]
       64 GETTABLEKS                       R9 R4 K11 ["collaboratorItem"]
       66 GETTABLEKS                       R9 R9 K12 ["deleteButton"]
       68 GETTABLEKS                       R9 R9 K26 ["hovered"]
       70 SETTABLEKS                       R9 R8 K27 ["BackgroundColor3"]
       72 GETUPVAL                         R9 0
       73 GETTABLEKS                       R9 R9 K28 ["Event"]
       75 GETTABLEKS                       R9 R9 K29 ["Activated"]
       77 NEWCLOSURE                       R10 P0
       78 CAPTURE                          VAL R2
       79 CAPTURE                          VAL R3
       80 SETTABLE                         R10 R8 R9
       81 GETUPVAL                         R9 0
       82 GETTABLEKS                       R9 R9 K28 ["Event"]
       84 GETTABLEKS                       R9 R9 K30 ["MouseEnter"]
       86 NEWCLOSURE                       R10 P1
       87 CAPTURE                          VAL R0
       88 SETTABLE                         R10 R8 R9
       89 GETUPVAL                         R9 0
       90 GETTABLEKS                       R9 R9 K28 ["Event"]
       92 GETTABLEKS                       R9 R9 K31 ["MouseLeave"]
       94 NEWCLOSURE                       R10 P2
       95 CAPTURE                          VAL R0
       96 SETTABLE                         R10 R8 R9
       97 CALL                             R6 2 -1
       98 RETURN                           R6 -1

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["HidePermissionEditor"]
        4 JUMPIFNOT                        R2 ; [+2]
        5 LOADK                            R2 K2 [""]
        6 RETURN                           R2 1
        7 GETTABLEKS                       R2 R1 K3 ["CurrentPermission"]
        9 GETTABLEKS                       R3 R1 K4 ["AvailablePermissions"]
       11 GETTABLEKS                       R4 R1 K5 ["Localization"]
       13 GETUPVAL                         R5 0
       14 GETTABLEKS                       R5 R5 K6 ["MultipleKey"]
       16 JUMPIFNOTEQ                      R2 R5 ; [+7]
       18 LOADK                            R7 K7 ["PermissionLabels"]
       19 LOADK                            R8 K8 ["Multiple"]
       20 NAMECALL                         R5 R4 K9 ["getText"]
       22 CALL                             R5 3 -1
       23 RETURN                           R5 -1
       24 MOVE                             R5 R3
       25 LOADNIL                          R6
       26 LOADNIL                          R7
       27 FORGPREP                         R5
       28 GETTABLEKS                       R10 R9 K10 ["Key"]
       30 JUMPIFNOTEQ                      R10 R2 ; [+4]
       32 GETTABLEKS                       R10 R9 K11 ["Display"]
       34 RETURN                           R10 1
       35 FORGLOOP                         R5 2 ; [-8]
       37 GETUPVAL                         R5 1
       38 JUMPIFNOT                        R5 ; [+34]
       39 GETUPVAL                         R5 2
       40 JUMPIFNOT                        R5 ; [+26]
       41 GETUPVAL                         R6 3
       42 GETTABLE                         R5 R6 R2
       43 NEWTABLE                         R6 0 0
       45 MOVE                             R7 R3
       46 LOADNIL                          R8
       47 LOADNIL                          R9
       48 FORGPREP                         R7
       49 GETUPVAL                         R15 3
       50 GETTABLEKS                       R16 R11 K10 ["Key"]
       52 GETTABLE                         R14 R15 R16
       53 FASTCALL2                        TABLE_INSERT R6 R14 ; [+4]
       55 MOVE                             R13 R6
       56 GETIMPORT                        R12 K14 [table.insert]
       58 CALL                             R12 2 0
       59 FORGLOOP                         R7 2 ; [-11]
       61 GETUPVAL                         R7 4
       62 GETTABLEKS                       R7 R7 K15 ["reportUnknownPermission"]
       64 MOVE                             R8 R5
       65 MOVE                             R9 R6
       66 CALL                             R7 2 0
       67 LOADK                            R7 K7 ["PermissionLabels"]
       68 LOADK                            R8 K16 ["Edit"]
       69 NAMECALL                         R5 R4 K9 ["getText"]
       71 CALL                             R5 3 -1
       72 RETURN                           R5 -1
       73 LOADB                            R6 0
       74 FASTCALL1                        ASSERT R6 ; [+2]
       75 GETIMPORT                        R5 K18 [assert]
       77 CALL                             R5 1 0
       78 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R5 0
        1 GETTABLEKS                       R5 R5 K0 ["createElement"]
        3 GETUPVAL                         R6 1
        4 DUPTABLE                         R7 K8 [{["LayoutOrder"], ["Size"], ["Style"], ["Text"], ["TextWrapped"] = True, ["TextXAlignment"]}]
        5 SETTABLEKS                       R4 R7 K1 ["LayoutOrder"]
        7 GETIMPORT                        R8 K11 [UDim2.new]
        9 LOADN                            R9 1
       10 LOADN                            R10 0
       11 LOADN                            R11 0
       12 MOVE                             R12 R2
       13 CALL                             R8 4 1
       14 SETTABLEKS                       R8 R7 K2 ["Size"]
       16 SETTABLEKS                       R1 R7 K3 ["Style"]
       18 SETTABLEKS                       R0 R7 K4 ["Text"]
       20 GETIMPORT                        R8 K14 [Enum.TextXAlignment.Left]
       22 SETTABLEKS                       R8 R7 K7 ["TextXAlignment"]
       24 DUPTABLE                         R8 K16 [{"Padding"}]
       25 GETUPVAL                         R9 0
       26 GETTABLEKS                       R9 R9 K0 ["createElement"]
       28 LOADK                            R10 K17 ["UIPadding"]
       29 DUPTABLE                         R11 K20 [{"PaddingTop", "PaddingLeft"}]
       30 GETIMPORT                        R12 K22 [UDim.new]
       32 LOADN                            R13 0
       33 MOVE                             R14 R3
       34 CALL                             R12 2 1
       35 SETTABLEKS                       R12 R11 K18 ["PaddingTop"]
       37 GETIMPORT                        R12 K22 [UDim.new]
       39 LOADN                            R13 0
       40 MOVE                             R14 R3
       41 CALL                             R12 2 1
       42 SETTABLEKS                       R12 R11 K19 ["PaddingLeft"]
       44 CALL                             R9 2 1
       45 SETTABLEKS                       R9 R8 K15 ["Padding"]
       47 CALL                             R5 3 -1
       48 RETURN                           R5 -1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["Writable"]
        5 JUMPIFNOT                        R1 ; [+17]
        6 GETTABLEKS                       R1 R0 K2 ["Key"]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K0 ["props"]
       11 GETTABLEKS                       R2 R2 K3 ["CurrentPermission"]
       13 JUMPIFEQ                         R1 R2 ; [+9]
       15 GETUPVAL                         R1 0
       16 GETTABLEKS                       R1 R1 K0 ["props"]
       18 GETTABLEKS                       R1 R1 K4 ["OnPermissionChanged"]
       20 GETTABLEKS                       R2 R0 K2 ["Key"]
       22 CALL                             R1 1 0
       23 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["props"]
        3 GETTABLEKS                       R3 R3 K1 ["Stylizer"]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K0 ["props"]
        8 GETTABLEKS                       R4 R4 K2 ["DropdownItemTooltipText"]
       10 GETTABLEKS                       R5 R0 K3 ["Display"]
       12 GETTABLEKS                       R6 R0 K4 ["Description"]
       14 DUPTABLE                         R7 K8 [{"UILayout", "MainTextLabel", "DescriptionTextLabel"}]
       15 GETUPVAL                         R8 1
       16 GETTABLEKS                       R8 R8 K9 ["createElement"]
       18 LOADK                            R9 K10 ["UIListLayout"]
       19 DUPTABLE                         R10 K15 [{"FillDirection", "Padding", "SortOrder", "VerticalAlignment"}]
       20 GETIMPORT                        R11 K18 [Enum.FillDirection.Vertical]
       22 SETTABLEKS                       R11 R10 K11 ["FillDirection"]
       24 GETIMPORT                        R11 K21 [UDim.new]
       26 LOADN                            R12 0
       27 LOADN                            R13 0
       28 CALL                             R11 2 1
       29 SETTABLEKS                       R11 R10 K12 ["Padding"]
       31 GETIMPORT                        R11 K23 [Enum.SortOrder.LayoutOrder]
       33 SETTABLEKS                       R11 R10 K13 ["SortOrder"]
       35 GETIMPORT                        R11 K25 [Enum.VerticalAlignment.Top]
       37 SETTABLEKS                       R11 R10 K14 ["VerticalAlignment"]
       39 CALL                             R8 2 1
       40 SETTABLEKS                       R8 R7 K5 ["UILayout"]
       42 GETGLOBAL                        R8 K26 ["createTextLabel"]
       44 MOVE                             R9 R5
       45 LOADK                            R10 K27 ["Normal"]
       46 GETTABLEKS                       R11 R3 K28 ["fontStyle"]
       48 GETTABLEKS                       R11 R11 K27 ["Normal"]
       50 GETTABLEKS                       R11 R11 K29 ["TextSize"]
       52 GETTABLEKS                       R12 R3 K30 ["selectInput"]
       54 GETTABLEKS                       R12 R12 K31 ["padding"]
       56 LOADN                            R13 0
       57 CALL                             R8 5 1
       58 SETTABLEKS                       R8 R7 K6 ["MainTextLabel"]
       60 GETGLOBAL                        R8 K26 ["createTextLabel"]
       62 MOVE                             R9 R6
       63 LOADK                            R10 K32 ["SubText"]
       64 GETTABLEKS                       R11 R3 K28 ["fontStyle"]
       66 GETTABLEKS                       R11 R11 K33 ["Subtext"]
       68 GETTABLEKS                       R11 R11 K29 ["TextSize"]
       70 GETTABLEKS                       R12 R3 K30 ["selectInput"]
       72 GETTABLEKS                       R12 R12 K31 ["padding"]
       74 LOADN                            R13 1
       75 CALL                             R8 5 1
       76 SETTABLEKS                       R8 R7 K7 ["DescriptionTextLabel"]
       78 GETUPVAL                         R8 0
       79 GETTABLEKS                       R8 R8 K0 ["props"]
       81 GETTABLEKS                       R8 R8 K34 ["DropdownTooltipItemKey"]
       83 JUMPIFNOT                        R4 ; [+57]
       84 JUMPIFNOT                        R8 ; [+56]
       85 GETTABLEKS                       R9 R0 K35 ["Key"]
       87 JUMPIFNOTEQ                      R9 R8 ; [+53]
       89 GETUPVAL                         R9 1
       90 GETTABLEKS                       R9 R9 K9 ["createElement"]
       92 LOADK                            R10 K36 ["Frame"]
       93 DUPTABLE                         R11 K40 [{["Size"], ["LayoutOrder"], ["BackgroundTransparency"] = 1}]
       94 GETIMPORT                        R12 K42 [UDim2.new]
       96 LOADN                            R13 1
       97 LOADN                            R14 0
       98 LOADN                            R15 0
       99 GETTABLEKS                       R16 R3 K30 ["selectInput"]
      101 GETTABLEKS                       R16 R16 K43 ["button"]
      103 GETTABLEKS                       R16 R16 K44 ["height"]
      105 CALL                             R12 4 1
      106 SETTABLEKS                       R12 R11 K37 ["Size"]
      108 SETTABLEKS                       R1 R11 K22 ["LayoutOrder"]
      110 DUPTABLE                         R12 K47 [{"ItemButton", "ItemTooltip"}]
      111 GETUPVAL                         R13 1
      112 GETTABLEKS                       R13 R13 K9 ["createElement"]
      114 GETUPVAL                         R14 2
      115 DUPTABLE                         R15 K49 [{"Size", "OnClick"}]
      116 GETIMPORT                        R16 K51 [UDim2.fromScale]
      118 LOADN                            R17 1
      119 LOADN                            R18 1
      120 CALL                             R16 2 1
      121 SETTABLEKS                       R16 R15 K37 ["Size"]
      123 SETTABLEKS                       R2 R15 K48 ["OnClick"]
      125 MOVE                             R16 R7
      126 CALL                             R13 3 1
      127 SETTABLEKS                       R13 R12 K45 ["ItemButton"]
      129 GETUPVAL                         R13 1
      130 GETTABLEKS                       R13 R13 K9 ["createElement"]
      132 GETUPVAL                         R14 3
      133 DUPTABLE                         R15 K53 [{"Text"}]
      134 SETTABLEKS                       R4 R15 K52 ["Text"]
      136 CALL                             R13 2 1
      137 SETTABLEKS                       R13 R12 K46 ["ItemTooltip"]
      139 CALL                             R9 3 -1
      140 RETURN                           R9 -1
      141 GETUPVAL                         R9 1
      142 GETTABLEKS                       R9 R9 K9 ["createElement"]
      144 GETUPVAL                         R10 2
      145 DUPTABLE                         R11 K54 [{"Size", "LayoutOrder", "OnClick"}]
      146 GETIMPORT                        R12 K42 [UDim2.new]
      148 LOADN                            R13 1
      149 LOADN                            R14 0
      150 LOADN                            R15 0
      151 GETTABLEKS                       R16 R3 K30 ["selectInput"]
      153 GETTABLEKS                       R16 R16 K43 ["button"]
      155 GETTABLEKS                       R16 R16 K44 ["height"]
      157 CALL                             R12 4 1
      158 SETTABLEKS                       R12 R11 K37 ["Size"]
      160 SETTABLEKS                       R1 R11 K22 ["LayoutOrder"]
      162 SETTABLEKS                       R2 R11 K48 ["OnClick"]
      164 MOVE                             R12 R7
      165 CALL                             R9 3 -1
      166 RETURN                           R9 -1

PROTO_9:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 SETTABLEKS                       R1 R0 K0 ["onItemActivated"]
        4 NEWCLOSURE                       R1 P1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          UPVAL U2
        9 SETTABLEKS                       R1 R0 K1 ["onRenderItem"]
       11 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["fflagManageCollaboratorsAgeGatingTelemetry"]
        3 JUMPIF                           R2 ; [+1]
        4 RETURN                           R0 0
        5 GETTABLEKS                       R2 R1 K1 ["CanCollaborateResponse"]
        7 JUMPIFNOTEQKNIL                  R2 ; [+7]
        9 GETTABLEKS                       R2 R0 K2 ["props"]
       11 GETTABLEKS                       R2 R2 K1 ["CanCollaborateResponse"]
       13 JUMPIFNOTEQKNIL                  R2 ; [+2]
       15 RETURN                           R0 0
       16 GETTABLEKS                       R2 R0 K2 ["props"]
       18 GETUPVAL                         R4 1
       19 JUMPIF                           R4 ; [+3]
       20 GETTABLEKS                       R3 R2 K3 ["hidePermissionsForNonGroupOwner"]
       22 JUMP                             ; [+1]
       23 LOADNIL                          R3
       24 GETUPVAL                         R5 1
       25 JUMPIFNOT                        R5 ; [+4]
       26 NAMECALL                         R4 R0 K4 ["getCurrentPermissionLabel"]
       28 CALL                             R4 1 1
       29 JUMP                             ; [+6]
       30 JUMPIFNOT                        R3 ; [+2]
       31 LOADK                            R4 K5 [""]
       32 JUMP                             ; [+3]
       33 NAMECALL                         R4 R0 K4 ["getCurrentPermissionLabel"]
       35 CALL                             R4 1 1
       36 GETUPVAL                         R5 0
       37 GETTABLEKS                       R5 R5 K6 ["fflagManageCollaboratorsOwnerCountryBlocked"]
       39 JUMPIFNOT                        R5 ; [+12]
       40 LOADB                            R5 0
       41 GETTABLEKS                       R6 R2 K7 ["CanCollaborateErrorEnum"]
       43 GETUPVAL                         R7 2
       44 GETTABLEKS                       R7 R7 K8 ["AgeVerificationCountryBlocked"]
       46 JUMPIFNOTEQ                      R6 R7 ; [+5]
       48 JUMPIFEQKS                       R4 K9 ["Edit"] ; [+2]
       50 LOADB                            R5 0 +1
       51 LOADB                            R5 1
       52 GETUPVAL                         R7 0
       53 GETTABLEKS                       R7 R7 K10 ["fflagManageCollaboratorsActionNeededLabel"]
       55 JUMPIFNOT                        R7 ; [+10]
       56 LOADB                            R6 0
       57 GETTABLEKS                       R7 R2 K1 ["CanCollaborateResponse"]
       59 JUMPIFNOTEQKB                    R7 FALSE ; [+7]
       61 LOADB                            R6 0
       62 JUMPIFNOTEQKS                    R4 K9 ["Edit"] ; [+4]
       64 NOT                              R6 R5
       65 JUMP                             ; [+1]
       66 LOADB                            R6 0
       67 JUMPIFNOT                        R5 ; [+24]
       68 GETUPVAL                         R7 3
       69 GETUPVAL                         R9 4
       70 DUPTABLE                         R10 K18 [{["userId"], ["telemetryType"] = "load", ["upsellEntrySurface"] = "manage_collaborators_region_not_supported_label", ["placeId"], ["universeId"]}]
       71 GETUPVAL                         R11 5
       72 NAMECALL                         R11 R11 K19 ["GetUserId"]
       74 CALL                             R11 1 1
       75 SETTABLEKS                       R11 R10 K11 ["userId"]
       77 GETIMPORT                        R11 K21 [game]
       79 GETTABLEKS                       R11 R11 K22 ["PlaceId"]
       81 SETTABLEKS                       R11 R10 K16 ["placeId"]
       83 GETIMPORT                        R11 K21 [game]
       85 GETTABLEKS                       R11 R11 K23 ["GameId"]
       87 SETTABLEKS                       R11 R10 K17 ["universeId"]
       89 NAMECALL                         R7 R7 K24 ["logRobloxTelemetryEvent"]
       91 CALL                             R7 3 0
       92 JUMPIFNOT                        R6 ; [+24]
       93 GETUPVAL                         R7 3
       94 GETUPVAL                         R9 4
       95 DUPTABLE                         R10 K26 [{["userId"], ["telemetryType"] = "load", ["upsellEntrySurface"] = "manage_collaborators_action_needed_label", ["placeId"], ["universeId"]}]
       96 GETUPVAL                         R11 5
       97 NAMECALL                         R11 R11 K19 ["GetUserId"]
       99 CALL                             R11 1 1
      100 SETTABLEKS                       R11 R10 K11 ["userId"]
      102 GETIMPORT                        R11 K21 [game]
      104 GETTABLEKS                       R11 R11 K22 ["PlaceId"]
      106 SETTABLEKS                       R11 R10 K16 ["placeId"]
      108 GETIMPORT                        R11 K21 [game]
      110 GETTABLEKS                       R11 R11 K23 ["GameId"]
      112 SETTABLEKS                       R11 R10 K17 ["universeId"]
      114 NAMECALL                         R7 R7 K24 ["logRobloxTelemetryEvent"]
      116 CALL                             R7 3 0
      117 RETURN                           R0 0

PROTO_11:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["LayoutOrder"]
        4 GETTABLEKS                       R3 R1 K2 ["Name"]
        6 GETTABLEKS                       R4 R1 K3 ["Icon"]
        8 GETTABLEKS                       R5 R1 K4 ["Writable"]
       10 GETTABLEKS                       R6 R1 K5 ["Loading"]
       12 GETTABLEKS                       R7 R1 K6 ["Removable"]
       14 GETTABLEKS                       R8 R1 K7 ["OnRemoved"]
       16 GETTABLEKS                       R9 R1 K8 ["AvailablePermissions"]
       18 GETTABLEKS                       R10 R1 K9 ["IsRolesetCollaborator"]
       20 GETTABLEKS                       R11 R1 K10 ["HideSeparator"]
       22 GETUPVAL                         R13 0
       23 JUMPIF                           R13 ; [+3]
       24 GETTABLEKS                       R12 R1 K11 ["hidePermissionsForNonGroupOwner"]
       26 JUMP                             ; [+1]
       27 LOADNIL                          R12
       28 GETUPVAL                         R14 0
       29 JUMPIFNOT                        R14 ; [+3]
       30 GETTABLEKS                       R13 R1 K12 ["TooltipText"]
       32 JUMP                             ; [+1]
       33 LOADNIL                          R13
       34 GETUPVAL                         R15 0
       35 JUMPIFNOT                        R15 ; [+3]
       36 GETTABLEKS                       R14 R1 K13 ["IsOwner"]
       38 JUMP                             ; [+1]
       39 LOADNIL                          R14
       40 GETTABLEKS                       R15 R1 K14 ["SubText"]
       42 GETTABLEKS                       R16 R1 K15 ["Localization"]
       44 GETTABLEKS                       R17 R1 K16 ["Stylizer"]
       46 GETUPVAL                         R19 1
       47 GETTABLEKS                       R19 R19 K17 ["fflagManageCollaboratorsOwnerCountryBlocked"]
       49 JUMPIF                           R19 ; [+4]
       50 GETUPVAL                         R19 1
       51 GETTABLEKS                       R19 R19 K18 ["fflagManageCollaboratorsOwnerAgeVerificationBanner"]
       53 JUMPIFNOT                        R19 ; [+3]
       54 GETTABLEKS                       R18 R1 K19 ["DisableEditPermission"]
       56 JUMP                             ; [+1]
       57 LOADB                            R18 0
       58 GETUPVAL                         R20 0
       59 JUMPIFNOT                        R20 ; [+4]
       60 MOVE                             R19 R5
       61 JUMPIFNOT                        R19 ; [+10]
       62 NOT                              R19 R18
       63 JUMP                             ; [+8]
       64 MOVE                             R19 R5
       65 JUMPIFNOT                        R19 ; [+6]
       66 LOADB                            R19 0
       67 LENGTH                           R20 R9
       68 LOADN                            R21 1
       69 JUMPIFNOTLT                      R21 R20 ; [+2]
       71 NOT                              R19 R18
       72 GETUPVAL                         R21 0
       73 JUMPIFNOT                        R21 ; [+2]
       74 MOVE                             R20 R7
       75 JUMP                             ; [+1]
       76 AND                              R20 R5 R7
       77 JUMPIFNOT                        R10 ; [+5]
       78 GETTABLEKS                       R21 R17 K20 ["collaboratorItem"]
       80 GETTABLEKS                       R21 R21 K21 ["rolesetFrame"]
       82 JUMP                             ; [+4]
       83 GETTABLEKS                       R21 R17 K20 ["collaboratorItem"]
       85 GETTABLEKS                       R21 R21 K22 ["nonRolesetFrame"]
       87 JUMPIF                           R10 ; [+1]
       88 JUMPIF                           R20 ; [+2]
       89 LOADN                            R22 0
       90 JUMP                             ; [+1]
       91 LOADN                            R22 -24
       92 JUMPIFNOT                        R4 ; [+9]
       93 GETTABLEKS                       R23 R17 K20 ["collaboratorItem"]
       95 GETTABLEKS                       R23 R23 K23 ["collaboratorName"]
       97 GETTABLEKS                       R23 R23 K24 ["withIcon"]
       99 GETTABLEKS                       R23 R23 K25 ["xOffset"]
      101 JUMP                             ; [+8]
      102 GETTABLEKS                       R23 R17 K20 ["collaboratorItem"]
      104 GETTABLEKS                       R23 R23 K23 ["collaboratorName"]
      106 GETTABLEKS                       R23 R23 K26 ["withoutIcon"]
      108 GETTABLEKS                       R23 R23 K25 ["xOffset"]
      110 JUMPIFNOT                        R15 ; [+9]
      111 GETTABLEKS                       R24 R17 K20 ["collaboratorItem"]
      113 GETTABLEKS                       R24 R24 K23 ["collaboratorName"]
      115 GETTABLEKS                       R24 R24 K27 ["withSubtext"]
      117 GETTABLEKS                       R24 R24 K28 ["yOffset"]
      119 JUMP                             ; [+8]
      120 GETTABLEKS                       R24 R17 K20 ["collaboratorItem"]
      122 GETTABLEKS                       R24 R24 K23 ["collaboratorName"]
      124 GETTABLEKS                       R24 R24 K29 ["withoutSubtext"]
      126 GETTABLEKS                       R24 R24 K28 ["yOffset"]
      128 JUMPIFNOT                        R4 ; [+9]
      129 GETTABLEKS                       R25 R17 K20 ["collaboratorItem"]
      131 GETTABLEKS                       R25 R25 K30 ["collaboratorSubText"]
      133 GETTABLEKS                       R25 R25 K24 ["withIcon"]
      135 GETTABLEKS                       R25 R25 K25 ["xOffset"]
      137 JUMP                             ; [+8]
      138 GETTABLEKS                       R25 R17 K20 ["collaboratorItem"]
      140 GETTABLEKS                       R25 R25 K30 ["collaboratorSubText"]
      142 GETTABLEKS                       R25 R25 K26 ["withoutIcon"]
      144 GETTABLEKS                       R25 R25 K25 ["xOffset"]
      146 JUMPIFNOT                        R4 ; [+9]
      147 GETTABLEKS                       R26 R17 K20 ["collaboratorItem"]
      149 GETTABLEKS                       R26 R26 K30 ["collaboratorSubText"]
      151 GETTABLEKS                       R26 R26 K24 ["withIcon"]
      153 GETTABLEKS                       R26 R26 K31 ["size"]
      155 JUMP                             ; [+8]
      156 GETTABLEKS                       R26 R17 K20 ["collaboratorItem"]
      158 GETTABLEKS                       R26 R26 K30 ["collaboratorSubText"]
      160 GETTABLEKS                       R26 R26 K26 ["withoutIcon"]
      162 GETTABLEKS                       R26 R26 K31 ["size"]
      164 GETTABLEKS                       R27 R17 K20 ["collaboratorItem"]
      166 GETTABLEKS                       R27 R27 K30 ["collaboratorSubText"]
      168 GETTABLEKS                       R27 R27 K28 ["yOffset"]
      170 GETUPVAL                         R28 2
      171 GETTABLEKS                       R28 R28 K32 ["new"]
      173 CALL                             R28 0 1
      174 LOADNIL                          R29
      175 LOADNIL                          R30
      176 GETUPVAL                         R31 0
      177 JUMPIF                           R31 ; [+27]
      178 MOVE                             R31 R12
      179 JUMPIF                           R31 ; [+1]
      180 NOT                              R31 R19
      181 MOVE                             R29 R31
      182 JUMPIFNOT                        R12 ; [+7]
      183 LOADK                            R33 K33 ["PermissionDescriptions"]
      184 LOADK                            R34 K34 ["CannotViewGroupRoles"]
      185 NAMECALL                         R31 R16 K35 ["getText"]
      187 CALL                             R31 3 1
      188 MOVE                             R30 R31
      189 JUMP                             ; [+15]
      190 GETUPVAL                         R31 3
      191 JUMPIFNOT                        R31 ; [+7]
      192 LOADK                            R33 K33 ["PermissionDescriptions"]
      193 LOADK                            R34 K36 ["ConnectionToEdit"]
      194 NAMECALL                         R31 R16 K35 ["getText"]
      196 CALL                             R31 3 1
      197 MOVE                             R30 R31
      198 JUMP                             ; [+6]
      199 LOADK                            R33 K33 ["PermissionDescriptions"]
      200 LOADK                            R34 K37 ["FriendToEdit"]
      201 NAMECALL                         R31 R16 K35 ["getText"]
      203 CALL                             R31 3 1
      204 MOVE                             R30 R31
      205 GETUPVAL                         R32 0
      206 JUMPIFNOT                        R32 ; [+2]
      207 MOVE                             R31 R14
      208 JUMP                             ; [+3]
      209 NOT                              R31 R7
      210 JUMPIFNOT                        R31 ; [+1]
      211 NOT                              R31 R10
      212 GETUPVAL                         R33 0
      213 JUMPIFNOT                        R33 ; [+4]
      214 NAMECALL                         R32 R0 K38 ["getCurrentPermissionLabel"]
      216 CALL                             R32 1 1
      217 JUMP                             ; [+6]
      218 JUMPIFNOT                        R12 ; [+2]
      219 LOADK                            R32 K39 [""]
      220 JUMP                             ; [+3]
      221 NAMECALL                         R32 R0 K38 ["getCurrentPermissionLabel"]
      223 CALL                             R32 1 1
      224 GETUPVAL                         R33 1
      225 GETTABLEKS                       R33 R33 K17 ["fflagManageCollaboratorsOwnerCountryBlocked"]
      227 JUMPIFNOT                        R33 ; [+12]
      228 LOADB                            R33 0
      229 GETTABLEKS                       R34 R1 K40 ["CanCollaborateErrorEnum"]
      231 GETUPVAL                         R35 4
      232 GETTABLEKS                       R35 R35 K41 ["AgeVerificationCountryBlocked"]
      234 JUMPIFNOTEQ                      R34 R35 ; [+5]
      236 JUMPIFEQKS                       R32 K42 ["Edit"] ; [+2]
      238 LOADB                            R33 0 +1
      239 LOADB                            R33 1
      240 GETUPVAL                         R35 1
      241 GETTABLEKS                       R35 R35 K43 ["fflagManageCollaboratorsActionNeededLabel"]
      243 JUMPIFNOT                        R35 ; [+10]
      244 LOADB                            R34 0
      245 GETTABLEKS                       R35 R1 K44 ["CanCollaborateResponse"]
      247 JUMPIFNOTEQKB                    R35 FALSE ; [+7]
      249 LOADB                            R34 0
      250 JUMPIFNOTEQKS                    R32 K42 ["Edit"] ; [+4]
      252 NOT                              R34 R33
      253 JUMP                             ; [+1]
      254 LOADB                            R34 0
      255 OR                               R35 R34 R33
      256 GETTABLEKS                       R37 R1 K45 ["HidePermissionEditor"]
      258 JUMPIFEQKB                       R37 TRUE ; [+2]
      260 LOADB                            R36 0 +1
      261 LOADB                            R36 1
      262 JUMPIFNOT                        R36 ; [+2]
      263 LOADB                            R37 0
      264 JUMP                             ; [+10]
      265 GETUPVAL                         R38 0
      266 JUMPIFNOT                        R38 ; [+4]
      267 NOT                              R37 R14
      268 JUMPIFNOT                        R37 ; [+6]
      269 NOT                              R37 R35
      270 JUMP                             ; [+4]
      271 JUMPIF                           R7 ; [+2]
      272 MOVE                             R37 R10
      273 JUMPIFNOT                        R37 ; [+1]
      274 NOT                              R37 R35
      275 GETUPVAL                         R39 0
      276 JUMPIFNOT                        R39 ; [+2]
      277 MOVE                             R38 R13
      278 JUMP                             ; [+1]
      279 MOVE                             R38 R29
      280 GETUPVAL                         R39 5
      281 GETTABLEKS                       R39 R39 K46 ["createElement"]
      283 LOADK                            R40 K47 ["Frame"]
      284 DUPTABLE                         R41 K55 [{["Size"], ["LayoutOrder"], ["BackgroundTransparency"] = 1, ["Position"], ["AnchorPoint"], ["BorderSizePixel"] = 0}]
      285 GETIMPORT                        R42 K58 [UDim2.fromOffset]
      287 GETTABLEKS                       R43 R21 K59 ["width"]
      289 GETTABLEKS                       R44 R21 K60 ["height"]
      291 CALL                             R42 2 1
      292 SETTABLEKS                       R42 R41 K48 ["Size"]
      294 SETTABLEKS                       R2 R41 K1 ["LayoutOrder"]
      296 GETTABLEKS                       R42 R21 K61 ["position"]
      298 SETTABLEKS                       R42 R41 K51 ["Position"]
      300 GETTABLEKS                       R42 R21 K62 ["anchorPoint"]
      302 SETTABLEKS                       R42 R41 K52 ["AnchorPoint"]
      304 DUPTABLE                         R42 K73 [{"IconContainer", "CollaboratorName", "CollaboratorSubText", "OwnerLabel", "ActionNeededLabel", "RegionNotSupportedLabel", "CantInviteLabel", "PermissionEditor", "Delete", "Separator"}]
      305 MOVE                             R43 R4
      306 JUMPIFNOT                        R43 ; [+67]
      307 GETUPVAL                         R43 5
      308 GETTABLEKS                       R43 R43 K46 ["createElement"]
      310 GETUPVAL                         R45 1
      311 GETTABLEKS                       R45 R45 K43 ["fflagManageCollaboratorsActionNeededLabel"]
      313 JUMPIF                           R45 ; [+4]
      314 GETUPVAL                         R45 1
      315 GETTABLEKS                       R45 R45 K17 ["fflagManageCollaboratorsOwnerCountryBlocked"]
      317 JUMPIFNOT                        R45 ; [+2]
      318 LOADK                            R44 K74 ["CanvasGroup"]
      319 JUMP                             ; [+1]
      320 LOADK                            R44 K47 ["Frame"]
      321 DUPTABLE                         R45 K76 [{["LayoutOrder"], ["Size"], ["Position"], ["AnchorPoint"], ["BackgroundTransparency"] = 1, ["GroupTransparency"]}]
      322 NAMECALL                         R46 R28 K77 ["getNextOrder"]
      324 CALL                             R46 1 1
      325 SETTABLEKS                       R46 R45 K1 ["LayoutOrder"]
      327 GETIMPORT                        R46 K58 [UDim2.fromOffset]
      329 GETTABLEKS                       R47 R17 K20 ["collaboratorItem"]
      331 GETTABLEKS                       R47 R47 K78 ["iconContainerSize"]
      333 GETTABLEKS                       R48 R17 K20 ["collaboratorItem"]
      335 GETTABLEKS                       R48 R48 K78 ["iconContainerSize"]
      337 CALL                             R46 2 1
      338 SETTABLEKS                       R46 R45 K48 ["Size"]
      340 GETIMPORT                        R46 K80 [UDim2.fromScale]
      342 LOADN                            R47 0
      343 LOADK                            R48 K81 [0.5]
      344 CALL                             R46 2 1
      345 SETTABLEKS                       R46 R45 K51 ["Position"]
      347 GETIMPORT                        R46 K83 [Vector2.new]
      349 LOADN                            R47 0
      350 LOADK                            R48 K81 [0.5]
      351 CALL                             R46 2 1
      352 SETTABLEKS                       R46 R45 K52 ["AnchorPoint"]
      354 GETUPVAL                         R47 1
      355 GETTABLEKS                       R47 R47 K43 ["fflagManageCollaboratorsActionNeededLabel"]
      357 JUMPIF                           R47 ; [+4]
      358 GETUPVAL                         R47 1
      359 GETTABLEKS                       R47 R47 K17 ["fflagManageCollaboratorsOwnerCountryBlocked"]
      361 JUMPIFNOT                        R47 ; [+5]
      362 JUMPIFNOT                        R35 ; [+2]
      363 LOADK                            R46 K84 [0.6]
      364 JUMP                             ; [+3]
      365 LOADN                            R46 0
      366 JUMP                             ; [+1]
      367 LOADNIL                          R46
      368 SETTABLEKS                       R46 R45 K75 ["GroupTransparency"]
      370 DUPTABLE                         R46 K85 [{"Icon"}]
      371 SETTABLEKS                       R4 R46 K3 ["Icon"]
      373 CALL                             R43 3 1
      374 SETTABLEKS                       R43 R42 K63 ["IconContainer"]
      376 GETUPVAL                         R43 5
      377 GETTABLEKS                       R43 R43 K46 ["createElement"]
      379 LOADK                            R44 K86 ["TextLabel"]
      380 GETUPVAL                         R45 6
      381 GETTABLEKS                       R45 R45 K87 ["Dictionary"]
      383 GETTABLEKS                       R45 R45 K88 ["join"]
      385 GETTABLEKS                       R46 R17 K89 ["fontStyle"]
      387 GETTABLEKS                       R46 R46 K90 ["Normal"]
      389 DUPTABLE                         R47 K94 [{["LayoutOrder"], ["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1, ["Text"], ["TextXAlignment"], ["TextTransparency"]}]
      390 NAMECALL                         R48 R28 K77 ["getNextOrder"]
      392 CALL                             R48 1 1
      393 SETTABLEKS                       R48 R47 K1 ["LayoutOrder"]
      395 JUMPIFNOT                        R4 ; [+9]
      396 GETTABLEKS                       R48 R17 K20 ["collaboratorItem"]
      398 GETTABLEKS                       R48 R48 K23 ["collaboratorName"]
      400 GETTABLEKS                       R48 R48 K24 ["withIcon"]
      402 GETTABLEKS                       R48 R48 K31 ["size"]
      404 JUMP                             ; [+8]
      405 GETTABLEKS                       R48 R17 K20 ["collaboratorItem"]
      407 GETTABLEKS                       R48 R48 K23 ["collaboratorName"]
      409 GETTABLEKS                       R48 R48 K26 ["withoutIcon"]
      411 GETTABLEKS                       R48 R48 K31 ["size"]
      413 SETTABLEKS                       R48 R47 K48 ["Size"]
      415 GETIMPORT                        R48 K83 [Vector2.new]
      417 LOADN                            R49 0
      418 LOADK                            R50 K81 [0.5]
      419 CALL                             R48 2 1
      420 SETTABLEKS                       R48 R47 K52 ["AnchorPoint"]
      422 GETIMPORT                        R48 K95 [UDim2.new]
      424 LOADN                            R49 0
      425 MOVE                             R50 R23
      426 LOADK                            R51 K81 [0.5]
      427 MOVE                             R52 R24
      428 CALL                             R48 4 1
      429 SETTABLEKS                       R48 R47 K51 ["Position"]
      431 SETTABLEKS                       R3 R47 K91 ["Text"]
      433 GETIMPORT                        R48 K98 [Enum.TextXAlignment.Left]
      435 SETTABLEKS                       R48 R47 K92 ["TextXAlignment"]
      437 GETUPVAL                         R49 1
      438 GETTABLEKS                       R49 R49 K43 ["fflagManageCollaboratorsActionNeededLabel"]
      440 JUMPIF                           R49 ; [+4]
      441 GETUPVAL                         R49 1
      442 GETTABLEKS                       R49 R49 K17 ["fflagManageCollaboratorsOwnerCountryBlocked"]
      444 JUMPIFNOT                        R49 ; [+5]
      445 JUMPIFNOT                        R35 ; [+2]
      446 LOADK                            R48 K84 [0.6]
      447 JUMP                             ; [+3]
      448 LOADN                            R48 0
      449 JUMP                             ; [+1]
      450 LOADNIL                          R48
      451 SETTABLEKS                       R48 R47 K93 ["TextTransparency"]
      453 CALL                             R45 2 -1
      454 CALL                             R43 -1 1
      455 SETTABLEKS                       R43 R42 K64 ["CollaboratorName"]
      457 JUMPIFNOT                        R15 ; [+46]
      458 GETUPVAL                         R43 5
      459 GETTABLEKS                       R43 R43 K46 ["createElement"]
      461 LOADK                            R44 K86 ["TextLabel"]
      462 GETUPVAL                         R45 6
      463 GETTABLEKS                       R45 R45 K87 ["Dictionary"]
      465 GETTABLEKS                       R45 R45 K88 ["join"]
      467 GETTABLEKS                       R46 R17 K89 ["fontStyle"]
      469 GETTABLEKS                       R46 R46 K99 ["Subtext"]
      471 DUPTABLE                         R47 K100 [{["LayoutOrder"], ["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1, ["Text"], ["TextXAlignment"]}]
      472 NAMECALL                         R48 R28 K77 ["getNextOrder"]
      474 CALL                             R48 1 1
      475 SETTABLEKS                       R48 R47 K1 ["LayoutOrder"]
      477 SETTABLEKS                       R26 R47 K48 ["Size"]
      479 GETIMPORT                        R48 K83 [Vector2.new]
      481 LOADN                            R49 0
      482 LOADK                            R50 K81 [0.5]
      483 CALL                             R48 2 1
      484 SETTABLEKS                       R48 R47 K52 ["AnchorPoint"]
      486 GETIMPORT                        R48 K95 [UDim2.new]
      488 LOADN                            R49 0
      489 MOVE                             R50 R25
      490 LOADK                            R51 K81 [0.5]
      491 MOVE                             R52 R27
      492 CALL                             R48 4 1
      493 SETTABLEKS                       R48 R47 K51 ["Position"]
      495 SETTABLEKS                       R15 R47 K91 ["Text"]
      497 GETIMPORT                        R48 K98 [Enum.TextXAlignment.Left]
      499 SETTABLEKS                       R48 R47 K92 ["TextXAlignment"]
      501 CALL                             R45 2 -1
      502 CALL                             R43 -1 1
      503 JUMP                             ; [+1]
      504 LOADNIL                          R43
      505 SETTABLEKS                       R43 R42 K65 ["CollaboratorSubText"]
      507 JUMPIFNOT                        R31 ; [+64]
      508 GETUPVAL                         R43 5
      509 GETTABLEKS                       R43 R43 K46 ["createElement"]
      511 LOADK                            R44 K86 ["TextLabel"]
      512 GETUPVAL                         R45 6
      513 GETTABLEKS                       R45 R45 K87 ["Dictionary"]
      515 GETTABLEKS                       R45 R45 K88 ["join"]
      517 GETTABLEKS                       R46 R17 K89 ["fontStyle"]
      519 GETTABLEKS                       R46 R46 K90 ["Normal"]
      521 DUPTABLE                         R47 K101 [{["LayoutOrder"], ["Size"], ["Position"], ["AnchorPoint"], ["BackgroundTransparency"] = 1, ["Text"], ["TextXAlignment"]}]
      522 NAMECALL                         R48 R28 K77 ["getNextOrder"]
      524 CALL                             R48 1 1
      525 SETTABLEKS                       R48 R47 K1 ["LayoutOrder"]
      527 JUMPIFNOT                        R4 ; [+7]
      528 GETTABLEKS                       R48 R17 K20 ["collaboratorItem"]
      530 GETTABLEKS                       R48 R48 K102 ["ownerLabel"]
      532 GETTABLEKS                       R48 R48 K103 ["withIconSize"]
      534 JUMP                             ; [+6]
      535 GETTABLEKS                       R48 R17 K20 ["collaboratorItem"]
      537 GETTABLEKS                       R48 R48 K102 ["ownerLabel"]
      539 GETTABLEKS                       R48 R48 K104 ["withoutIconSize"]
      541 SETTABLEKS                       R48 R47 K48 ["Size"]
      543 GETTABLEKS                       R48 R17 K20 ["collaboratorItem"]
      545 GETTABLEKS                       R48 R48 K102 ["ownerLabel"]
      547 GETTABLEKS                       R48 R48 K61 ["position"]
      549 SETTABLEKS                       R48 R47 K51 ["Position"]
      551 GETIMPORT                        R48 K83 [Vector2.new]
      553 LOADN                            R49 1
      554 LOADK                            R50 K81 [0.5]
      555 CALL                             R48 2 1
      556 SETTABLEKS                       R48 R47 K52 ["AnchorPoint"]
      558 LOADK                            R50 K105 ["CollaboratorTypes"]
      559 LOADK                            R51 K106 ["Owner"]
      560 NAMECALL                         R48 R16 K35 ["getText"]
      562 CALL                             R48 3 1
      563 SETTABLEKS                       R48 R47 K91 ["Text"]
      565 GETIMPORT                        R48 K108 [Enum.TextXAlignment.Right]
      567 SETTABLEKS                       R48 R47 K92 ["TextXAlignment"]
      569 CALL                             R45 2 -1
      570 CALL                             R43 -1 1
      571 JUMP                             ; [+1]
      572 LOADNIL                          R43
      573 SETTABLEKS                       R43 R42 K66 ["OwnerLabel"]
      575 GETUPVAL                         R44 1
      576 GETTABLEKS                       R44 R44 K43 ["fflagManageCollaboratorsActionNeededLabel"]
      578 JUMPIFNOT                        R44 ; [+58]
      579 JUMPIFNOT                        R34 ; [+57]
      580 GETUPVAL                         R43 5
      581 GETTABLEKS                       R43 R43 K46 ["createElement"]
      583 LOADK                            R44 K86 ["TextLabel"]
      584 GETUPVAL                         R45 6
      585 GETTABLEKS                       R45 R45 K87 ["Dictionary"]
      587 GETTABLEKS                       R45 R45 K88 ["join"]
      589 GETTABLEKS                       R46 R17 K89 ["fontStyle"]
      591 GETTABLEKS                       R46 R46 K90 ["Normal"]
      593 DUPTABLE                         R47 K109 [{["LayoutOrder"], ["Position"], ["AnchorPoint"], ["BackgroundTransparency"] = 1, ["Text"], ["TextXAlignment"]}]
      594 NAMECALL                         R48 R28 K77 ["getNextOrder"]
      596 CALL                             R48 1 1
      597 SETTABLEKS                       R48 R47 K1 ["LayoutOrder"]
      599 JUMPIFNOT                        R20 ; [+8]
      600 GETIMPORT                        R48 K95 [UDim2.new]
      602 LOADN                            R49 1
      603 LOADN                            R50 -20
      604 LOADK                            R51 K81 [0.5]
      605 LOADN                            R52 0
      606 CALL                             R48 4 1
      607 JUMP                             ; [+6]
      608 GETTABLEKS                       R48 R17 K20 ["collaboratorItem"]
      610 GETTABLEKS                       R48 R48 K102 ["ownerLabel"]
      612 GETTABLEKS                       R48 R48 K61 ["position"]
      614 SETTABLEKS                       R48 R47 K51 ["Position"]
      616 GETIMPORT                        R48 K83 [Vector2.new]
      618 LOADN                            R49 1
      619 LOADK                            R50 K81 [0.5]
      620 CALL                             R48 2 1
      621 SETTABLEKS                       R48 R47 K52 ["AnchorPoint"]
      623 LOADK                            R50 K105 ["CollaboratorTypes"]
      624 LOADK                            R51 K110 ["ActionNeeded"]
      625 NAMECALL                         R48 R16 K35 ["getText"]
      627 CALL                             R48 3 1
      628 SETTABLEKS                       R48 R47 K91 ["Text"]
      630 GETIMPORT                        R48 K108 [Enum.TextXAlignment.Right]
      632 SETTABLEKS                       R48 R47 K92 ["TextXAlignment"]
      634 CALL                             R45 2 -1
      635 CALL                             R43 -1 1
      636 JUMP                             ; [+1]
      637 LOADNIL                          R43
      638 SETTABLEKS                       R43 R42 K67 ["ActionNeededLabel"]
      640 GETUPVAL                         R44 1
      641 GETTABLEKS                       R44 R44 K17 ["fflagManageCollaboratorsOwnerCountryBlocked"]
      643 JUMPIFNOT                        R44 ; [+58]
      644 JUMPIFNOT                        R33 ; [+57]
      645 GETUPVAL                         R43 5
      646 GETTABLEKS                       R43 R43 K46 ["createElement"]
      648 LOADK                            R44 K86 ["TextLabel"]
      649 GETUPVAL                         R45 6
      650 GETTABLEKS                       R45 R45 K87 ["Dictionary"]
      652 GETTABLEKS                       R45 R45 K88 ["join"]
      654 GETTABLEKS                       R46 R17 K89 ["fontStyle"]
      656 GETTABLEKS                       R46 R46 K90 ["Normal"]
      658 DUPTABLE                         R47 K109 [{["LayoutOrder"], ["Position"], ["AnchorPoint"], ["BackgroundTransparency"] = 1, ["Text"], ["TextXAlignment"]}]
      659 NAMECALL                         R48 R28 K77 ["getNextOrder"]
      661 CALL                             R48 1 1
      662 SETTABLEKS                       R48 R47 K1 ["LayoutOrder"]
      664 JUMPIFNOT                        R20 ; [+8]
      665 GETIMPORT                        R48 K95 [UDim2.new]
      667 LOADN                            R49 1
      668 LOADN                            R50 -20
      669 LOADK                            R51 K81 [0.5]
      670 LOADN                            R52 0
      671 CALL                             R48 4 1
      672 JUMP                             ; [+6]
      673 GETTABLEKS                       R48 R17 K20 ["collaboratorItem"]
      675 GETTABLEKS                       R48 R48 K102 ["ownerLabel"]
      677 GETTABLEKS                       R48 R48 K61 ["position"]
      679 SETTABLEKS                       R48 R47 K51 ["Position"]
      681 GETIMPORT                        R48 K83 [Vector2.new]
      683 LOADN                            R49 1
      684 LOADK                            R50 K81 [0.5]
      685 CALL                             R48 2 1
      686 SETTABLEKS                       R48 R47 K52 ["AnchorPoint"]
      688 LOADK                            R50 K105 ["CollaboratorTypes"]
      689 LOADK                            R51 K111 ["RegionNotSupported"]
      690 NAMECALL                         R48 R16 K35 ["getText"]
      692 CALL                             R48 3 1
      693 SETTABLEKS                       R48 R47 K91 ["Text"]
      695 GETIMPORT                        R48 K108 [Enum.TextXAlignment.Right]
      697 SETTABLEKS                       R48 R47 K92 ["TextXAlignment"]
      699 CALL                             R45 2 -1
      700 CALL                             R43 -1 1
      701 JUMP                             ; [+1]
      702 LOADNIL                          R43
      703 SETTABLEKS                       R43 R42 K68 ["RegionNotSupportedLabel"]
      705 GETTABLEKS                       R44 R1 K112 ["ShowCantInviteLabel"]
      707 JUMPIFNOT                        R44 ; [+51]
      708 GETUPVAL                         R43 5
      709 GETTABLEKS                       R43 R43 K46 ["createElement"]
      711 LOADK                            R44 K47 ["Frame"]
      712 DUPTABLE                         R45 K114 [{["LayoutOrder"], ["Position"], ["AnchorPoint"], ["AutomaticSize"], ["BackgroundTransparency"] = 1}]
      713 NAMECALL                         R46 R28 K77 ["getNextOrder"]
      715 CALL                             R46 1 1
      716 SETTABLEKS                       R46 R45 K1 ["LayoutOrder"]
      718 JUMPIFNOT                        R20 ; [+8]
      719 GETIMPORT                        R46 K95 [UDim2.new]
      721 LOADN                            R47 1
      722 LOADN                            R48 -20
      723 LOADK                            R49 K81 [0.5]
      724 LOADN                            R50 0
      725 CALL                             R46 4 1
      726 JUMP                             ; [+6]
      727 GETTABLEKS                       R46 R17 K20 ["collaboratorItem"]
      729 GETTABLEKS                       R46 R46 K102 ["ownerLabel"]
      731 GETTABLEKS                       R46 R46 K61 ["position"]
      733 SETTABLEKS                       R46 R45 K51 ["Position"]
      735 GETIMPORT                        R46 K83 [Vector2.new]
      737 LOADN                            R47 1
      738 LOADK                            R48 K81 [0.5]
      739 CALL                             R46 2 1
      740 SETTABLEKS                       R46 R45 K52 ["AnchorPoint"]
      742 GETIMPORT                        R46 K116 [Enum.AutomaticSize.XY]
      744 SETTABLEKS                       R46 R45 K113 ["AutomaticSize"]
      746 DUPTABLE                         R46 K118 [{"Label"}]
      747 GETUPVAL                         R47 5
      748 GETTABLEKS                       R47 R47 K46 ["createElement"]
      750 GETUPVAL                         R48 7
      751 DUPTABLE                         R49 K119 [{"Localization"}]
      752 SETTABLEKS                       R16 R49 K15 ["Localization"]
      754 CALL                             R47 2 1
      755 SETTABLEKS                       R47 R46 K117 ["Label"]
      757 CALL                             R43 3 1
      758 JUMP                             ; [+1]
      759 LOADNIL                          R43
      760 SETTABLEKS                       R43 R42 K69 ["CantInviteLabel"]
      762 JUMPIFNOT                        R37 ; [+128]
      763 GETUPVAL                         R43 5
      764 GETTABLEKS                       R43 R43 K46 ["createElement"]
      766 LOADK                            R44 K47 ["Frame"]
      767 DUPTABLE                         R45 K120 [{["LayoutOrder"], ["BackgroundTransparency"] = 1, ["Size"], ["Position"], ["AnchorPoint"]}]
      768 NAMECALL                         R46 R28 K77 ["getNextOrder"]
      770 CALL                             R46 1 1
      771 SETTABLEKS                       R46 R45 K1 ["LayoutOrder"]
      773 GETIMPORT                        R46 K58 [UDim2.fromOffset]
      775 GETTABLEKS                       R47 R17 K121 ["selectInput"]
      777 GETTABLEKS                       R47 R47 K59 ["width"]
      779 GETTABLEKS                       R48 R17 K20 ["collaboratorItem"]
      781 GETTABLEKS                       R48 R48 K122 ["permissionEditor"]
      783 GETTABLEKS                       R48 R48 K123 ["heightOffset"]
      785 CALL                             R46 2 1
      786 SETTABLEKS                       R46 R45 K48 ["Size"]
      788 GETIMPORT                        R46 K95 [UDim2.new]
      790 LOADN                            R47 1
      791 LOADN                            R48 0
      792 LOADK                            R49 K81 [0.5]
      793 GETTABLEKS                       R50 R17 K20 ["collaboratorItem"]
      795 GETTABLEKS                       R50 R50 K122 ["permissionEditor"]
      797 GETTABLEKS                       R50 R50 K28 ["yOffset"]
      799 CALL                             R46 4 1
      800 SETTABLEKS                       R46 R45 K51 ["Position"]
      802 GETIMPORT                        R46 K83 [Vector2.new]
      804 LOADN                            R47 1
      805 LOADK                            R48 K81 [0.5]
      806 CALL                             R46 2 1
      807 SETTABLEKS                       R46 R45 K52 ["AnchorPoint"]
      809 DUPTABLE                         R46 K127 [{"LoadingIndicator", "PermissionsDropdown", "Tooltip"}]
      810 MOVE                             R47 R6
      811 JUMPIFNOT                        R47 ; [+13]
      812 GETUPVAL                         R47 5
      813 GETTABLEKS                       R47 R47 K46 ["createElement"]
      815 GETUPVAL                         R48 8
      816 DUPTABLE                         R49 K128 [{"Size"}]
      817 GETIMPORT                        R50 K80 [UDim2.fromScale]
      819 LOADN                            R51 1
      820 LOADN                            R52 1
      821 CALL                             R50 2 1
      822 SETTABLEKS                       R50 R49 K48 ["Size"]
      824 CALL                             R47 2 1
      825 SETTABLEKS                       R47 R46 K124 ["LoadingIndicator"]
      827 JUMPIF                           R6 ; [+40]
      828 GETUPVAL                         R47 5
      829 GETTABLEKS                       R47 R47 K46 ["createElement"]
      831 GETUPVAL                         R48 9
      832 DUPTABLE                         R49 K136 [{"Enabled", "Items", "OnItemActivated", "OnRenderItem", "PlaceholderText", "Width", "Style"}]
      833 GETUPVAL                         R51 0
      834 JUMPIFNOT                        R51 ; [+2]
      835 MOVE                             R50 R19
      836 JUMP                             ; [+2]
      837 NOT                              R51 R12
      838 AND                              R50 R51 R19
      839 SETTABLEKS                       R50 R49 K129 ["Enabled"]
      841 SETTABLEKS                       R9 R49 K130 ["Items"]
      843 GETTABLEKS                       R50 R0 K137 ["onItemActivated"]
      845 SETTABLEKS                       R50 R49 K131 ["OnItemActivated"]
      847 GETTABLEKS                       R50 R0 K138 ["onRenderItem"]
      849 SETTABLEKS                       R50 R49 K132 ["OnRenderItem"]
      851 SETTABLEKS                       R32 R49 K133 ["PlaceholderText"]
      853 GETTABLEKS                       R51 R17 K121 ["selectInput"]
      855 GETTABLEKS                       R51 R51 K59 ["width"]
      857 ADD                              R50 R51 R22
      858 SETTABLEKS                       R50 R49 K134 ["Width"]
      860 JUMPIFNOT                        R19 ; [+2]
      861 LOADK                            R50 K139 ["Editable"]
      862 JUMP                             ; [+1]
      863 LOADK                            R50 K140 ["NonEditable"]
      864 SETTABLEKS                       R50 R49 K135 ["Style"]
      866 CALL                             R47 2 1
      867 JUMPIF                           R47 ; [+1]
      868 LOADNIL                          R47
      869 SETTABLEKS                       R47 R46 K125 ["PermissionsDropdown"]
      871 JUMPIFNOT                        R38 ; [+14]
      872 GETUPVAL                         R47 5
      873 GETTABLEKS                       R47 R47 K46 ["createElement"]
      875 GETUPVAL                         R48 10
      876 DUPTABLE                         R49 K141 [{"Text"}]
      877 GETUPVAL                         R51 0
      878 JUMPIFNOT                        R51 ; [+2]
      879 MOVE                             R50 R13
      880 JUMP                             ; [+1]
      881 MOVE                             R50 R30
      882 SETTABLEKS                       R50 R49 K91 ["Text"]
      884 CALL                             R47 2 1
      885 JUMP                             ; [+1]
      886 LOADNIL                          R47
      887 SETTABLEKS                       R47 R46 K126 ["Tooltip"]
      889 CALL                             R43 3 1
      890 JUMP                             ; [+1]
      891 LOADNIL                          R43
      892 SETTABLEKS                       R43 R42 K70 ["PermissionEditor"]
      894 MOVE                             R43 R20
      895 JUMPIFNOT                        R43 ; [+22]
      896 GETUPVAL                         R43 5
      897 GETTABLEKS                       R43 R43 K46 ["createElement"]
      899 GETUPVAL                         R44 11
      900 DUPTABLE                         R45 K143 [{"LayoutOrder", "Enabled", "OnClicked"}]
      901 NAMECALL                         R46 R28 K77 ["getNextOrder"]
      903 CALL                             R46 1 1
      904 SETTABLEKS                       R46 R45 K1 ["LayoutOrder"]
      906 GETUPVAL                         R47 0
      907 JUMPIFNOT                        R47 ; [+2]
      908 NOT                              R46 R6
      909 JUMP                             ; [+3]
      910 MOVE                             R46 R5
      911 JUMPIFNOT                        R46 ; [+1]
      912 NOT                              R46 R6
      913 SETTABLEKS                       R46 R45 K129 ["Enabled"]
      915 SETTABLEKS                       R8 R45 K142 ["OnClicked"]
      917 CALL                             R43 2 1
      918 SETTABLEKS                       R43 R42 K71 ["Delete"]
      920 GETUPVAL                         R44 12
      921 NOT                              R43 R44
      922 JUMPIFNOT                        R43 ; [+20]
      923 NOT                              R43 R11
      924 JUMPIFNOT                        R43 ; [+18]
      925 GETUPVAL                         R43 5
      926 GETTABLEKS                       R43 R43 K46 ["createElement"]
      928 GETUPVAL                         R44 13
      929 DUPTABLE                         R45 K144 [{"Position", "LayoutOrder"}]
      930 GETIMPORT                        R46 K80 [UDim2.fromScale]
      932 LOADK                            R47 K81 [0.5]
      933 LOADN                            R48 1
      934 CALL                             R46 2 1
      935 SETTABLEKS                       R46 R45 K51 ["Position"]
      937 NAMECALL                         R46 R28 K77 ["getNextOrder"]
      939 CALL                             R46 1 1
      940 SETTABLEKS                       R46 R45 K1 ["LayoutOrder"]
      942 CALL                             R43 2 1
      943 SETTABLEKS                       R43 R42 K72 ["Separator"]
      945 CALL                             R39 3 -1
      946 RETURN                           R39 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["COLLAB2850_FixMcTooltips"]
        4 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["Collab7855_HandleUnknownPermission2"]
       10 NAMECALL                         R1 R1 K3 ["GetFastFlag"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["Collab7855_LogUnknownPermissions"]
       16 NAMECALL                         R2 R2 K3 ["GetFastFlag"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K7 [script]
       21 GETTABLEKS                       R3 R3 K8 ["Parent"]
       23 GETTABLEKS                       R3 R3 K8 ["Parent"]
       25 GETTABLEKS                       R3 R3 K8 ["Parent"]
       27 GETIMPORT                        R4 K10 [require]
       29 GETTABLEKS                       R5 R3 K11 ["Packages"]
       31 GETTABLEKS                       R5 R5 K12 ["Roact"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K10 [require]
       36 GETTABLEKS                       R6 R3 K11 ["Packages"]
       38 GETTABLEKS                       R6 R6 K13 ["Cryo"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K10 [require]
       43 GETTABLEKS                       R7 R3 K14 ["Bin"]
       45 GETTABLEKS                       R7 R7 K15 ["defineLuaFlags"]
       47 CALL                             R6 1 1
       48 GETIMPORT                        R7 K10 [require]
       50 GETTABLEKS                       R8 R3 K11 ["Packages"]
       52 GETTABLEKS                       R8 R8 K16 ["Framework"]
       54 CALL                             R7 1 1
       55 GETTABLEKS                       R8 R7 K17 ["Style"]
       57 GETTABLEKS                       R8 R8 K18 ["Stylizer"]
       59 GETTABLEKS                       R9 R7 K19 ["ContextServices"]
       61 GETTABLEKS                       R10 R9 K20 ["withContext"]
       63 GETTABLEKS                       R11 R9 K21 ["Localization"]
       65 GETTABLEKS                       R12 R7 K22 ["UI"]
       67 GETTABLEKS                       R13 R7 K23 ["Util"]
       69 GETTABLEKS                       R14 R12 K24 ["SelectInput"]
       71 GETTABLEKS                       R15 R12 K25 ["Button"]
       73 GETTABLEKS                       R16 R12 K26 ["TextLabel"]
       75 GETTABLEKS                       R17 R12 K27 ["Separator"]
       77 GETTABLEKS                       R18 R12 K28 ["Tooltip"]
       79 GETTABLEKS                       R19 R7 K22 ["UI"]
       81 GETTABLEKS                       R19 R19 K29 ["LoadingIndicator"]
       83 GETTABLEKS                       R20 R13 K30 ["LayoutOrderIterator"]
       85 JUMPIFNOT                        R1 ; [+10]
       86 GETIMPORT                        R21 K10 [require]
       88 GETTABLEKS                       R22 R3 K31 ["Src"]
       90 GETTABLEKS                       R22 R22 K23 ["Util"]
       92 GETTABLEKS                       R22 R22 K32 ["Analytics"]
       94 CALL                             R21 1 1
       95 JUMP                             ; [+1]
       96 LOADNIL                          R21
       97 GETIMPORT                        R22 K1 [game]
       99 LOADK                            R24 K33 ["StudioService"]
      100 NAMECALL                         R22 R22 K34 ["GetService"]
      102 CALL                             R22 2 1
      103 GETIMPORT                        R23 K10 [require]
      105 GETTABLEKS                       R24 R3 K11 ["Packages"]
      107 GETTABLEKS                       R24 R24 K35 ["TelemetryProtocol"]
      109 CALL                             R23 1 1
      110 GETIMPORT                        R24 K10 [require]
      112 GETTABLEKS                       R25 R3 K31 ["Src"]
      114 GETTABLEKS                       R25 R25 K23 ["Util"]
      116 GETTABLEKS                       R25 R25 K36 ["Telemetry"]
      118 GETTABLEKS                       R25 R25 K37 ["SafetyUpsellBannerShownEvent"]
      120 CALL                             R24 1 1
      121 GETTABLEKS                       R25 R23 K38 ["new"]
      123 CALL                             R25 0 1
      124 GETIMPORT                        R26 K10 [require]
      126 GETTABLEKS                       R27 R3 K31 ["Src"]
      128 GETTABLEKS                       R27 R27 K23 ["Util"]
      130 GETTABLEKS                       R27 R27 K39 ["PermissionsConstants"]
      132 CALL                             R26 1 1
      133 GETIMPORT                        R27 K10 [require]
      135 GETTABLEKS                       R28 R3 K31 ["Src"]
      137 GETTABLEKS                       R28 R28 K40 ["Components"]
      139 GETTABLEKS                       R28 R28 K41 ["EarlyTesters"]
      141 GETTABLEKS                       R28 R28 K42 ["CantInviteLabel"]
      143 CALL                             R27 1 1
      144 GETIMPORT                        R28 K10 [require]
      146 GETTABLEKS                       R29 R3 K31 ["Src"]
      148 GETTABLEKS                       R29 R29 K43 ["Enums"]
      150 GETTABLEKS                       R29 R29 K44 ["CanCollaborateError"]
      152 CALL                             R28 1 1
      153 GETTABLEKS                       R29 R4 K45 ["PureComponent"]
      155 LOADK                            R31 K46 ["DeleteButton"]
      156 NAMECALL                         R29 R29 K47 ["extend"]
      158 CALL                             R29 2 1
      159 GETIMPORT                        R30 K1 [game]
      161 LOADK                            R32 K48 ["StudioFriendToConnection"]
      162 NAMECALL                         R30 R30 K3 ["GetFastFlag"]
      164 CALL                             R30 2 1
      165 GETIMPORT                        R31 K1 [game]
      167 LOADK                            R33 K49 ["UpsellCollabSafety2"]
      168 NAMECALL                         R31 R31 K3 ["GetFastFlag"]
      170 CALL                             R31 2 1
      171 NEWTABLE                         R32 8 0
      173 GETTABLEKS                       R33 R26 K50 ["OwnerKey"]
      175 LOADK                            R34 K51 ["Owner"]
      176 SETTABLE                         R34 R32 R33
      177 GETTABLEKS                       R33 R26 K52 ["PlayKey"]
      179 LOADK                            R34 K53 ["Play"]
      180 SETTABLE                         R34 R32 R33
      181 GETTABLEKS                       R33 R26 K54 ["PlayTestKey"]
      183 LOADK                            R34 K55 ["PlayTest"]
      184 SETTABLE                         R34 R32 R33
      185 GETTABLEKS                       R33 R26 K56 ["EditKey"]
      187 LOADK                            R34 K57 ["Edit"]
      188 SETTABLE                         R34 R32 R33
      189 GETTABLEKS                       R33 R26 K58 ["NoAccessKey"]
      191 LOADK                            R34 K59 ["NoAccess"]
      192 SETTABLE                         R34 R32 R33
      193 GETTABLEKS                       R33 R26 K60 ["AdminKey"]
      195 LOADK                            R34 K61 ["Admin"]
      196 SETTABLE                         R34 R32 R33
      197 DUPCLOSURE                       R33 K62 [PROTO_0]
      198 SETTABLEKS                       R33 R29 K63 ["init"]
      200 DUPCLOSURE                       R33 K64 [PROTO_4]
      201 CAPTURE                          VAL R4
      202 SETTABLEKS                       R33 R29 K65 ["render"]
      204 MOVE                             R33 R10
      205 DUPTABLE                         R34 K66 [{"Stylizer"}]
      206 SETTABLEKS                       R8 R34 K18 ["Stylizer"]
      208 CALL                             R33 1 1
      209 MOVE                             R34 R29
      210 CALL                             R33 1 1
      211 MOVE                             R29 R33
      212 GETTABLEKS                       R33 R4 K45 ["PureComponent"]
      214 LOADK                            R35 K67 ["CollaboratorItem"]
      215 NAMECALL                         R33 R33 K47 ["extend"]
      217 CALL                             R33 2 1
      218 DUPTABLE                         R34 K72 [{["Writable"] = True, ["Loading"] = False}]
      219 SETTABLEKS                       R34 R33 K73 ["defaultProps"]
      221 DUPCLOSURE                       R34 K74 [PROTO_5]
      222 CAPTURE                          VAL R26
      223 CAPTURE                          VAL R1
      224 CAPTURE                          VAL R2
      225 CAPTURE                          VAL R32
      226 CAPTURE                          VAL R21
      227 SETTABLEKS                       R34 R33 K75 ["getCurrentPermissionLabel"]
      229 DUPCLOSURE                       R34 K76 [PROTO_6]
      230 CAPTURE                          VAL R4
      231 CAPTURE                          VAL R16
      232 SETGLOBAL                        R34 K77 ["createTextLabel"]
      234 DUPCLOSURE                       R34 K78 [PROTO_9]
      235 CAPTURE                          VAL R4
      236 CAPTURE                          VAL R15
      237 CAPTURE                          VAL R18
      238 SETTABLEKS                       R34 R33 K63 ["init"]
      240 DUPCLOSURE                       R34 K79 [PROTO_10]
      241 CAPTURE                          VAL R6
      242 CAPTURE                          VAL R0
      243 CAPTURE                          VAL R28
      244 CAPTURE                          VAL R25
      245 CAPTURE                          VAL R24
      246 CAPTURE                          VAL R22
      247 SETTABLEKS                       R34 R33 K80 ["didUpdate"]
      249 NEWCLOSURE                       R34 P6
      250 CAPTURE                          VAL R0
      251 CAPTURE                          VAL R6
      252 CAPTURE                          VAL R20
      253 CAPTURE                          VAL R30
      254 CAPTURE                          VAL R28
      255 CAPTURE                          VAL R4
      256 CAPTURE                          VAL R5
      257 CAPTURE                          VAL R27
      258 CAPTURE                          VAL R19
      259 CAPTURE                          VAL R14
      260 CAPTURE                          VAL R18
      261 CAPTURE                          REF R29
      262 CAPTURE                          VAL R31
      263 CAPTURE                          VAL R17
      264 SETTABLEKS                       R34 R33 K65 ["render"]
      266 MOVE                             R34 R10
      267 DUPTABLE                         R35 K81 [{"Stylizer", "Localization"}]
      268 SETTABLEKS                       R8 R35 K18 ["Stylizer"]
      270 SETTABLEKS                       R11 R35 K21 ["Localization"]
      272 CALL                             R34 1 1
      273 MOVE                             R35 R33
      274 CALL                             R34 1 1
      275 MOVE                             R33 R34
      276 CLOSEUPVALS                      R29
      277 RETURN                           R33 1
