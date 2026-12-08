PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["use"]
        3 CALL                             R0 1 1
        4 NEWTABLE                         R1 0 4
        6 DUPTABLE                         R2 K5 [{["DropdownLabel"], ["Key"] = "GameName", ["Query"]}]
        7 LOADK                            R5 K6 ["Plugin"]
        8 LOADK                            R6 K7 ["SortOptions.Alphabetical"]
        9 NAMECALL                         R3 R0 K8 ["getText"]
       11 CALL                             R3 3 1
       12 SETTABLEKS                       R3 R2 K1 ["DropdownLabel"]
       14 DUPTABLE                         R3 K11 [{"sortParam", "sortOrder"}]
       15 GETUPVAL                         R4 1
       16 GETTABLEKS                       R4 R4 K3 ["GameName"]
       18 SETTABLEKS                       R4 R3 K9 ["sortParam"]
       20 GETUPVAL                         R4 1
       21 GETTABLEKS                       R4 R4 K12 ["Asc"]
       23 SETTABLEKS                       R4 R3 K10 ["sortOrder"]
       25 SETTABLEKS                       R3 R2 K4 ["Query"]
       27 DUPTABLE                         R3 K14 [{["DropdownLabel"], ["Key"] = "GameCreatedAsc", ["Query"]}]
       28 LOADK                            R6 K6 ["Plugin"]
       29 LOADK                            R7 K15 ["SortOptions.Created"]
       30 NAMECALL                         R4 R0 K8 ["getText"]
       32 CALL                             R4 3 1
       33 SETTABLEKS                       R4 R3 K1 ["DropdownLabel"]
       35 DUPTABLE                         R4 K11 [{"sortParam", "sortOrder"}]
       36 GETUPVAL                         R5 1
       37 GETTABLEKS                       R5 R5 K16 ["GameCreated"]
       39 SETTABLEKS                       R5 R4 K9 ["sortParam"]
       41 GETUPVAL                         R5 1
       42 GETTABLEKS                       R5 R5 K12 ["Asc"]
       44 SETTABLEKS                       R5 R4 K10 ["sortOrder"]
       46 SETTABLEKS                       R4 R3 K4 ["Query"]
       48 DUPTABLE                         R4 K18 [{["DropdownLabel"], ["Key"] = "GameCreatedDesc", ["Query"]}]
       49 LOADK                            R7 K6 ["Plugin"]
       50 LOADK                            R8 K19 ["SortOptions.CreatedDescending"]
       51 NAMECALL                         R5 R0 K8 ["getText"]
       53 CALL                             R5 3 1
       54 SETTABLEKS                       R5 R4 K1 ["DropdownLabel"]
       56 DUPTABLE                         R5 K11 [{"sortParam", "sortOrder"}]
       57 GETUPVAL                         R6 1
       58 GETTABLEKS                       R6 R6 K16 ["GameCreated"]
       60 SETTABLEKS                       R6 R5 K9 ["sortParam"]
       62 GETUPVAL                         R6 1
       63 GETTABLEKS                       R6 R6 K20 ["Desc"]
       65 SETTABLEKS                       R6 R5 K10 ["sortOrder"]
       67 SETTABLEKS                       R5 R4 K4 ["Query"]
       69 DUPTABLE                         R5 K22 [{["DropdownLabel"], ["Key"] = "LastUpdated", ["Query"]}]
       70 LOADK                            R8 K6 ["Plugin"]
       71 LOADK                            R9 K23 ["SortOptions.Modified"]
       72 NAMECALL                         R6 R0 K8 ["getText"]
       74 CALL                             R6 3 1
       75 SETTABLEKS                       R6 R5 K1 ["DropdownLabel"]
       77 DUPTABLE                         R6 K11 [{"sortParam", "sortOrder"}]
       78 GETUPVAL                         R7 1
       79 GETTABLEKS                       R7 R7 K21 ["LastUpdated"]
       81 SETTABLEKS                       R7 R6 K9 ["sortParam"]
       83 GETUPVAL                         R7 1
       84 GETTABLEKS                       R7 R7 K20 ["Desc"]
       86 SETTABLEKS                       R7 R6 K10 ["sortOrder"]
       88 SETTABLEKS                       R6 R5 K4 ["Query"]
       90 SETLIST                          R1 R2 4 [1]
       92 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["Id"]
        2 JUMPIFNOT                        R1 ; [+31]
        3 GETUPVAL                         R1 0
        4 GETUPVAL                         R2 1
        5 NAMECALL                         R2 R2 K1 ["GetUserId"]
        7 CALL                             R2 1 1
        8 GETTABLEKS                       R3 R0 K0 ["Id"]
       10 GETTABLEKS                       R4 R0 K2 ["RootPlaceId"]
       12 GETTABLEKS                       R5 R0 K2 ["RootPlaceId"]
       14 GETUPVAL                         R6 2
       15 GETTABLEKS                       R6 R6 K3 ["showVerifyAge"]
       17 GETUPVAL                         R7 2
       18 GETTABLEKS                       R7 R7 K4 ["showAgeRestricted"]
       20 GETTABLEKS                       R8 R0 K5 ["IsTeamCreateEnabled"]
       22 GETUPVAL                         R9 3
       23 GETUPVAL                         R10 4
       24 GETUPVAL                         R11 5
       25 CALL                             R1 10 0
       26 GETUPVAL                         R1 6
       27 JUMPIFNOT                        R1 ; [+6]
       28 GETUPVAL                         R1 7
       29 GETUPVAL                         R3 8
       30 DUPTABLE                         R4 K12 [{["telemetryType"] = "interaction", ["telemetrySubtype"] = "place_open", ["action"] = "archive_page"}]
       31 NAMECALL                         R1 R1 K13 ["log"]
       33 CALL                             R1 3 0
       34 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETUPVAL                         R3 2
        6 CALL                             R2 1 1
        7 GETUPVAL                         R3 3
        8 GETTABLEKS                       R3 R3 K1 ["getDialogManager"]
       10 CALL                             R3 0 1
       11 GETUPVAL                         R4 4
       12 NAMECALL                         R4 R4 K0 ["use"]
       14 CALL                             R4 1 1
       15 GETUPVAL                         R5 3
       16 GETTABLEKS                       R5 R5 K2 ["getActionsBridge"]
       18 CALL                             R5 0 1
       19 GETUPVAL                         R6 5
       20 GETTABLEKS                       R6 R6 K3 ["createElement"]
       22 GETUPVAL                         R7 6
       23 GETUPVAL                         R8 7
       24 MOVE                             R9 R0
       25 DUPTABLE                         R10 K13 [{["ImageSize"], ["OnClick"], ["IsPrivacyVisible"] = True, ["IsDateModifiedVisible"] = True, ["IsDropdownMenuVisible"] = True, ["IsCreatorNameVisible"] = False, ["KebabMenu"]}]
       26 GETUPVAL                         R11 8
       27 SETTABLEKS                       R11 R10 K4 ["ImageSize"]
       29 NEWCLOSURE                       R11 P0
       30 CAPTURE                          UPVAL U9
       31 CAPTURE                          UPVAL U10
       32 CAPTURE                          VAL R2
       33 CAPTURE                          VAL R5
       34 CAPTURE                          VAL R3
       35 CAPTURE                          VAL R4
       36 CAPTURE                          UPVAL U11
       37 CAPTURE                          VAL R1
       38 CAPTURE                          UPVAL U12
       39 SETTABLEKS                       R11 R10 K5 ["OnClick"]
       41 GETUPVAL                         R11 13
       42 SETTABLEKS                       R11 R10 K12 ["KebabMenu"]
       44 CALL                             R8 2 -1
       45 CALL                             R6 -1 -1
       46 RETURN                           R6 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R3 R0 K0 ["BaseQuery"]
        4 JUMPIF                           R3 ; [+2]
        5 NEWTABLE                         R3 0 0
        7 CALL                             R1 2 1
        8 GETUPVAL                         R2 2
        9 GETTABLEKS                       R2 R2 K1 ["createElement"]
       11 GETUPVAL                         R3 3
       12 GETUPVAL                         R4 0
       13 DUPTABLE                         R5 K7 [{"Query", "CellSize", "CellComponent", "FetchItems", "AdjustQuery"}]
       14 GETUPVAL                         R6 0
       15 MOVE                             R7 R1
       16 GETTABLEKS                       R8 R0 K8 ["NetworkQuery"]
       18 CALL                             R6 2 1
       19 SETTABLEKS                       R6 R5 K2 ["Query"]
       21 GETUPVAL                         R6 4
       22 SETTABLEKS                       R6 R5 K3 ["CellSize"]
       24 GETUPVAL                         R6 5
       25 SETTABLEKS                       R6 R5 K4 ["CellComponent"]
       27 GETUPVAL                         R6 6
       28 SETTABLEKS                       R6 R5 K5 ["FetchItems"]
       30 NEWCLOSURE                       R6 P0
       31 CAPTURE                          UPVAL U0
       32 CAPTURE                          VAL R1
       33 SETTABLEKS                       R6 R5 K6 ["AdjustQuery"]
       35 GETTABLEKS                       R6 R0 K9 ["NetworkViewProps"]
       37 CALL                             R4 2 -1
       38 CALL                             R2 -1 1
       39 GETUPVAL                         R4 7
       40 JUMPIF                           R4 ; [+2]
       41 GETUPVAL                         R4 8
       42 JUMPIFNOT                        R4 ; [+13]
       43 GETUPVAL                         R3 2
       44 GETTABLEKS                       R3 R3 K1 ["createElement"]
       46 GETUPVAL                         R4 9
       47 GETTABLEKS                       R4 R4 K10 ["Provider"]
       49 DUPTABLE                         R5 K12 [{"value"}]
       50 GETUPVAL                         R6 10
       51 SETTABLEKS                       R6 R5 K11 ["value"]
       53 MOVE                             R6 R2
       54 CALL                             R3 3 1
       55 RETURN                           R3 1
       56 MOVE                             R3 R2
       57 RETURN                           R3 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 2
        4 GETTABLEKS                       R2 R2 K0 ["createElement"]
        6 GETUPVAL                         R3 3
        7 DUPTABLE                         R4 K4 [{"BaseQuery", "NetworkQuery", "NetworkViewProps"}]
        8 GETTABLEKS                       R5 R0 K1 ["BaseQuery"]
       10 SETTABLEKS                       R5 R4 K1 ["BaseQuery"]
       12 JUMPIFNOT                        R1 ; [+5]
       13 GETUPVAL                         R5 4
       14 GETTABLEKS                       R6 R1 K5 ["selectedCreator"]
       16 CALL                             R5 1 1
       17 JUMP                             ; [+11]
       18 DUPTABLE                         R5 K9 [{["creatorType"] = "User", ["creatorTargetId"]}]
       19 GETUPVAL                         R7 5
       20 NAMECALL                         R7 R7 K10 ["GetUserId"]
       22 CALL                             R7 1 -1
       23 FASTCALL                         TOSTRING ; [+2]
       24 GETIMPORT                        R6 K12 [tostring]
       26 CALL                             R6 -1 1
       27 SETTABLEKS                       R6 R5 K8 ["creatorTargetId"]
       29 SETTABLEKS                       R5 R4 K2 ["NetworkQuery"]
       31 SETTABLEKS                       R0 R4 K3 ["NetworkViewProps"]
       33 CALL                             R2 2 -1
       34 RETURN                           R2 -1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["use"]
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 1
        5 GETUPVAL                         R2 2
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 3
        8 CALL                             R2 0 1
        9 LOADB                            R3 0
       10 JUMPIFEQKNIL                     R1 ; [+11]
       12 GETTABLEKS                       R4 R1 K1 ["selectedCreator"]
       14 GETTABLEKS                       R4 R4 K2 ["creatorType"]
       16 GETIMPORT                        R5 K6 [Enum.CreatorType.Group]
       18 JUMPIFEQ                         R4 R5 ; [+2]
       20 LOADB                            R3 0 +1
       21 LOADB                            R3 1
       22 NEWTABLE                         R4 0 1
       24 DUPTABLE                         R5 K13 [{["Title"], ["FailedTitle"], ["Key"] = "Owned", ["PageComponent"], ["Dropdowns"]}]
       25 LOADK                            R8 K14 ["Plugin"]
       26 LOADK                            R9 K15 ["PageMenu.Archive"]
       27 NAMECALL                         R6 R0 K16 ["getText"]
       29 CALL                             R6 3 1
       30 SETTABLEKS                       R6 R5 K7 ["Title"]
       32 LOADK                            R8 K14 ["Plugin"]
       33 LOADK                            R9 K17 ["NoExperiencesToDisplay"]
       34 NAMECALL                         R6 R0 K16 ["getText"]
       36 CALL                             R6 3 1
       37 SETTABLEKS                       R6 R5 K8 ["FailedTitle"]
       39 GETUPVAL                         R6 4
       40 SETTABLEKS                       R6 R5 K11 ["PageComponent"]
       42 DUPTABLE                         R6 K21 [{["SortDropdown"], ["DefaultSortIndex"] = 4}]
       43 SETTABLEKS                       R2 R6 K18 ["SortDropdown"]
       45 SETTABLEKS                       R6 R5 K12 ["Dropdowns"]
       47 SETLIST                          R4 R5 1 [1]
       49 GETUPVAL                         R5 5
       50 GETTABLEKS                       R5 R5 K22 ["createElement"]
       52 GETUPVAL                         R6 6
       53 DUPTABLE                         R7 K33 [{["key"], ["PageName"] = "Archive", ["Tabs"], ["HideTabs"] = True, ["CanSwapBetweenViews"] = True, ["IsDefaultGridView"] = True, ["HasSearchBar"] = True, ["CellPadding"]}]
       54 JUMPIFNOT                        R3 ; [+2]
       55 LOADK                            R8 K34 ["group"]
       56 JUMP                             ; [+1]
       57 LOADK                            R8 K35 ["user"]
       58 SETTABLEKS                       R8 R7 K23 ["key"]
       60 SETTABLEKS                       R4 R7 K26 ["Tabs"]
       62 GETIMPORT                        R8 K38 [UDim2.new]
       64 LOADN                            R9 0
       65 LOADN                            R10 16
       66 LOADN                            R11 0
       67 LOADN                            R12 16
       68 CALL                             R8 4 1
       69 SETTABLEKS                       R8 R7 K32 ["CellPadding"]
       71 CALL                             R5 2 -1
       72 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["useContext"]
       16 GETIMPORT                        R3 K5 [require]
       18 GETTABLEKS                       R4 R0 K9 ["Src"]
       20 GETTABLEKS                       R4 R4 K10 ["SharedFlags"]
       22 GETTABLEKS                       R4 R4 K11 ["getFFlagLuaStartPageTableContextMenu"]
       24 CALL                             R3 1 1
       25 CALL                             R3 0 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K9 ["Src"]
       30 GETTABLEKS                       R5 R5 K10 ["SharedFlags"]
       32 GETTABLEKS                       R5 R5 K12 ["getFFlagLuaStartPageAddKebabMenuToListView"]
       34 CALL                             R4 1 1
       35 CALL                             R4 0 1
       36 GETIMPORT                        R5 K5 [require]
       38 GETTABLEKS                       R6 R0 K6 ["Packages"]
       40 GETTABLEKS                       R6 R6 K13 ["Framework"]
       42 CALL                             R5 1 1
       43 GETTABLEKS                       R6 R5 K14 ["ContextServices"]
       45 GETTABLEKS                       R6 R6 K15 ["Localization"]
       47 GETIMPORT                        R7 K5 [require]
       49 GETTABLEKS                       R8 R0 K6 ["Packages"]
       51 GETTABLEKS                       R8 R8 K16 ["Dash"]
       53 CALL                             R7 1 1
       54 GETTABLEKS                       R8 R7 K17 ["join"]
       56 GETIMPORT                        R9 K5 [require]
       58 GETTABLEKS                       R10 R0 K9 ["Src"]
       60 GETTABLEKS                       R10 R10 K18 ["Util"]
       62 GETTABLEKS                       R10 R10 K19 ["Services"]
       64 CALL                             R9 1 1
       65 GETIMPORT                        R10 K5 [require]
       67 GETTABLEKS                       R11 R0 K9 ["Src"]
       69 GETTABLEKS                       R11 R11 K20 ["Types"]
       71 CALL                             R10 1 1
       72 GETIMPORT                        R11 K5 [require]
       74 GETTABLEKS                       R12 R0 K9 ["Src"]
       76 GETTABLEKS                       R12 R12 K21 ["Components"]
       78 GETTABLEKS                       R12 R12 K22 ["InfoTile"]
       80 CALL                             R11 1 1
       81 GETIMPORT                        R12 K5 [require]
       83 GETTABLEKS                       R13 R0 K9 ["Src"]
       85 GETTABLEKS                       R13 R13 K21 ["Components"]
       87 GETTABLEKS                       R13 R13 K23 ["NetworkView"]
       89 CALL                             R12 1 1
       90 GETIMPORT                        R13 K5 [require]
       92 GETTABLEKS                       R14 R0 K9 ["Src"]
       94 GETTABLEKS                       R14 R14 K24 ["Foundation"]
       96 GETTABLEKS                       R14 R14 K21 ["Components"]
       98 GETTABLEKS                       R14 R14 K25 ["GamePage"]
      100 CALL                             R13 1 1
      101 GETIMPORT                        R14 K5 [require]
      103 GETTABLEKS                       R15 R0 K9 ["Src"]
      105 GETTABLEKS                       R15 R15 K26 ["Contexts"]
      107 GETTABLEKS                       R15 R15 K27 ["ContextMenuActions"]
      109 CALL                             R14 1 1
      110 GETIMPORT                        R15 K5 [require]
      112 GETTABLEKS                       R16 R0 K9 ["Src"]
      114 GETTABLEKS                       R16 R16 K26 ["Contexts"]
      116 GETTABLEKS                       R16 R16 K28 ["SelectedCreator"]
      118 CALL                             R15 1 1
      119 GETIMPORT                        R16 K5 [require]
      121 GETTABLEKS                       R17 R0 K9 ["Src"]
      123 GETTABLEKS                       R17 R17 K18 ["Util"]
      125 GETTABLEKS                       R17 R17 K29 ["creatorIdentityToQuery"]
      127 CALL                             R16 1 1
      128 GETIMPORT                        R17 K5 [require]
      130 GETTABLEKS                       R18 R0 K9 ["Src"]
      132 GETTABLEKS                       R18 R18 K30 ["Network"]
      134 GETTABLEKS                       R18 R18 K31 ["DiscoverExperiences"]
      136 CALL                             R17 1 1
      137 GETIMPORT                        R18 K5 [require]
      139 GETTABLEKS                       R19 R0 K9 ["Src"]
      141 GETTABLEKS                       R19 R19 K30 ["Network"]
      143 GETTABLEKS                       R19 R19 K32 ["DiscoverCreatorEligibilityAndCheckTCAndOpenPlace"]
      145 CALL                             R18 1 1
      146 GETIMPORT                        R19 K5 [require]
      148 GETTABLEKS                       R20 R0 K9 ["Src"]
      150 GETTABLEKS                       R20 R20 K18 ["Util"]
      152 GETTABLEKS                       R20 R20 K33 ["SortingOptions"]
      154 CALL                             R19 1 1
      155 GETIMPORT                        R20 K5 [require]
      157 GETTABLEKS                       R21 R0 K9 ["Src"]
      159 GETTABLEKS                       R21 R21 K18 ["Util"]
      161 GETTABLEKS                       R21 R21 K34 ["Dialogs"]
      163 CALL                             R20 1 1
      164 GETIMPORT                        R21 K5 [require]
      166 GETTABLEKS                       R22 R0 K9 ["Src"]
      168 GETTABLEKS                       R22 R22 K10 ["SharedFlags"]
      170 GETTABLEKS                       R22 R22 K35 ["getFFlagLuaStartPagePlaceOpenAttributionTelemetry"]
      172 CALL                             R21 1 1
      173 CALL                             R21 0 1
      174 GETTABLEKS                       R22 R9 K36 ["StudioService"]
      176 GETIMPORT                        R23 K5 [require]
      178 GETTABLEKS                       R24 R0 K9 ["Src"]
      180 GETTABLEKS                       R24 R24 K18 ["Util"]
      182 GETTABLEKS                       R24 R24 K37 ["Telemetry"]
      184 GETTABLEKS                       R24 R24 K38 ["TelemetryContext"]
      186 CALL                             R23 1 1
      187 GETIMPORT                        R24 K5 [require]
      189 GETTABLEKS                       R25 R0 K9 ["Src"]
      191 GETTABLEKS                       R25 R25 K18 ["Util"]
      193 GETTABLEKS                       R25 R25 K37 ["Telemetry"]
      195 GETTABLEKS                       R25 R25 K39 ["StartPageTelemetryEvent"]
      197 CALL                             R24 1 1
      198 GETIMPORT                        R25 K42 [UDim2.new]
      200 LOADN                            R26 0
      201 LOADN                            R27 200
      202 LOADN                            R28 0
      203 LOADN                            R29 200
      204 CALL                             R25 4 1
      205 GETIMPORT                        R26 K42 [UDim2.new]
      207 LOADN                            R27 0
      208 LOADN                            R28 225
      209 LOADN                            R29 0
      210 LOADN                            R30 325
      211 CALL                             R26 4 1
      212 DUPCLOSURE                       R27 K43 [PROTO_0]
      213 CAPTURE                          VAL R6
      214 CAPTURE                          VAL R19
      215 DUPTABLE                         R28 K52 [{["searchKey"] = "Archive", ["isArchived"] = True, ["isTemplates"] = False, ["pageSize"] = 30}]
      216 NEWTABLE                         R29 0 2
      218 LOADK                            R30 K53 ["RestoreArchive"]
      219 LOADK                            R31 K54 ["SaveAs"]
      220 SETLIST                          R29 R30 2 [1]
      222 DUPCLOSURE                       R30 K55 [PROTO_2]
      223 CAPTURE                          VAL R23
      224 CAPTURE                          VAL R2
      225 CAPTURE                          VAL R20
      226 CAPTURE                          VAL R9
      227 CAPTURE                          VAL R6
      228 CAPTURE                          VAL R1
      229 CAPTURE                          VAL R11
      230 CAPTURE                          VAL R8
      231 CAPTURE                          VAL R25
      232 CAPTURE                          VAL R18
      233 CAPTURE                          VAL R22
      234 CAPTURE                          VAL R21
      235 CAPTURE                          VAL R24
      236 CAPTURE                          VAL R29
      237 DUPCLOSURE                       R31 K56 [PROTO_4]
      238 CAPTURE                          VAL R8
      239 CAPTURE                          VAL R28
      240 CAPTURE                          VAL R1
      241 CAPTURE                          VAL R12
      242 CAPTURE                          VAL R26
      243 CAPTURE                          VAL R30
      244 CAPTURE                          VAL R17
      245 CAPTURE                          VAL R3
      246 CAPTURE                          VAL R4
      247 CAPTURE                          VAL R14
      248 CAPTURE                          VAL R29
      249 DUPCLOSURE                       R32 K57 [PROTO_5]
      250 CAPTURE                          VAL R2
      251 CAPTURE                          VAL R15
      252 CAPTURE                          VAL R1
      253 CAPTURE                          VAL R31
      254 CAPTURE                          VAL R16
      255 CAPTURE                          VAL R22
      256 DUPCLOSURE                       R33 K58 [PROTO_6]
      257 CAPTURE                          VAL R6
      258 CAPTURE                          VAL R2
      259 CAPTURE                          VAL R15
      260 CAPTURE                          VAL R27
      261 CAPTURE                          VAL R32
      262 CAPTURE                          VAL R1
      263 CAPTURE                          VAL R13
      264 RETURN                           R33 1
