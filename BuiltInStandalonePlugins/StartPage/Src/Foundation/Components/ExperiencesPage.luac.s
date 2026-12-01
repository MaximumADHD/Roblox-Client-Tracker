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
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["OnClick"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 MOVE                             R4 R0
        6 DUPTABLE                         R5 K8 [{"ImageSize", "OnClick", "IsPrivacyVisible", "IsDateModifiedVisible", "IsDropdownMenuVisible", "IsCreatorNameVisible", "KebabMenu"}]
        7 GETUPVAL                         R6 3
        8 SETTABLEKS                       R6 R5 K1 ["ImageSize"]
       10 NEWCLOSURE                       R6 P0
       11 CAPTURE                          UPVAL U4
       12 SETTABLEKS                       R6 R5 K2 ["OnClick"]
       14 GETUPVAL                         R6 4
       15 GETTABLEKS                       R6 R6 K3 ["IsPrivacyVisible"]
       17 SETTABLEKS                       R6 R5 K3 ["IsPrivacyVisible"]
       19 GETUPVAL                         R6 4
       20 GETTABLEKS                       R6 R6 K4 ["IsDateModifiedVisible"]
       22 SETTABLEKS                       R6 R5 K4 ["IsDateModifiedVisible"]
       24 GETUPVAL                         R6 4
       25 GETTABLEKS                       R6 R6 K5 ["IsDropdownMenuVisible"]
       27 SETTABLEKS                       R6 R5 K5 ["IsDropdownMenuVisible"]
       29 GETUPVAL                         R6 4
       30 GETTABLEKS                       R6 R6 K6 ["IsCreatorNameVisible"]
       32 SETTABLEKS                       R6 R5 K6 ["IsCreatorNameVisible"]
       34 GETUPVAL                         R6 4
       35 GETTABLEKS                       R6 R6 K7 ["KebabMenu"]
       37 SETTABLEKS                       R6 R5 K7 ["KebabMenu"]
       39 CALL                             R3 2 -1
       40 CALL                             R1 -1 -1
       41 RETURN                           R1 -1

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
       21 GETTABLEKS                       R6 R0 K3 ["CellSize"]
       23 SETTABLEKS                       R6 R5 K3 ["CellSize"]
       25 NEWCLOSURE                       R6 P0
       26 CAPTURE                          UPVAL U2
       27 CAPTURE                          UPVAL U4
       28 CAPTURE                          UPVAL U0
       29 CAPTURE                          UPVAL U5
       30 CAPTURE                          VAL R0
       31 SETTABLEKS                       R6 R5 K4 ["CellComponent"]
       33 GETTABLEKS                       R6 R0 K5 ["FetchItems"]
       35 SETTABLEKS                       R6 R5 K5 ["FetchItems"]
       37 NEWCLOSURE                       R6 P1
       38 CAPTURE                          UPVAL U0
       39 CAPTURE                          VAL R1
       40 SETTABLEKS                       R6 R5 K6 ["AdjustQuery"]
       42 GETTABLEKS                       R6 R0 K9 ["NetworkViewProps"]
       44 CALL                             R4 2 -1
       45 CALL                             R2 -1 1
       46 GETUPVAL                         R4 6
       47 JUMPIF                           R4 ; [+4]
       48 GETUPVAL                         R4 7
       49 JUMPIF                           R4 ; [+2]
       50 GETUPVAL                         R4 8
       51 JUMPIFNOT                        R4 ; [+14]
       52 GETUPVAL                         R3 2
       53 GETTABLEKS                       R3 R3 K1 ["createElement"]
       55 GETUPVAL                         R4 9
       56 GETTABLEKS                       R4 R4 K10 ["Provider"]
       58 DUPTABLE                         R5 K12 [{"value"}]
       59 GETTABLEKS                       R6 R0 K13 ["KebabMenu"]
       61 SETTABLEKS                       R6 R5 K11 ["value"]
       63 MOVE                             R6 R2
       64 CALL                             R3 3 1
       65 RETURN                           R3 1
       66 MOVE                             R3 R2
       67 RETURN                           R3 1

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["IsPlaceholder"]
        2 JUMPIF                           R1 ; [+66]
        3 GETTABLEKS                       R1 R0 K1 ["Id"]
        5 JUMPIFNOT                        R1 ; [+63]
        6 GETTABLEKS                       R1 R0 K2 ["RootPlaceId"]
        8 JUMPIFNOT                        R1 ; [+60]
        9 GETUPVAL                         R1 0
       10 GETUPVAL                         R2 1
       11 NAMECALL                         R2 R2 K3 ["GetUserId"]
       13 CALL                             R2 1 1
       14 GETTABLEKS                       R3 R0 K1 ["Id"]
       16 GETTABLEKS                       R4 R0 K2 ["RootPlaceId"]
       18 GETTABLEKS                       R5 R0 K2 ["RootPlaceId"]
       20 GETUPVAL                         R6 2
       21 GETTABLEKS                       R6 R6 K4 ["showVerifyAge"]
       23 GETUPVAL                         R7 2
       24 GETTABLEKS                       R7 R7 K5 ["showAgeRestricted"]
       26 GETTABLEKS                       R8 R0 K6 ["IsTeamCreateEnabled"]
       28 GETUPVAL                         R9 3
       29 GETUPVAL                         R10 4
       30 GETUPVAL                         R11 5
       31 CALL                             R1 10 0
       32 GETUPVAL                         R1 6
       33 JUMPIFNOT                        R1 ; [+35]
       34 LOADB                            R1 0
       35 GETUPVAL                         R2 7
       36 JUMPIFEQKNIL                     R2 ; [+12]
       38 GETUPVAL                         R2 7
       39 GETTABLEKS                       R2 R2 K7 ["selectedCreator"]
       41 GETTABLEKS                       R2 R2 K8 ["creatorType"]
       43 GETIMPORT                        R3 K12 [Enum.CreatorType.Group]
       45 JUMPIFEQ                         R2 R3 ; [+2]
       47 LOADB                            R1 0 +1
       48 LOADB                            R1 1
       49 GETUPVAL                         R2 8
       50 GETUPVAL                         R4 9
       51 DUPTABLE                         R5 K19 [{["telemetryType"] = "interaction", ["telemetrySubtype"] = "place_open", ["action"], ["isBuildGame"]}]
       52 JUMPIFNOT                        R1 ; [+2]
       53 LOADK                            R6 K20 ["experiences_group_tab"]
       54 JUMP                             ; [+1]
       55 LOADK                            R6 K21 ["experiences_owned_tab"]
       56 SETTABLEKS                       R6 R5 K17 ["action"]
       58 GETUPVAL                         R7 10
       59 JUMPIFNOT                        R7 ; [+3]
       60 GETTABLEKS                       R6 R0 K22 ["IsBuildSealed"]
       62 JUMP                             ; [+1]
       63 LOADNIL                          R6
       64 SETTABLEKS                       R6 R5 K18 ["isBuildGame"]
       66 NAMECALL                         R2 R2 K23 ["log"]
       68 CALL                             R2 3 0
       69 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETUPVAL                         R3 2
        6 CALL                             R2 1 1
        7 GETUPVAL                         R3 1
        8 GETUPVAL                         R4 3
        9 CALL                             R3 1 1
       10 GETUPVAL                         R4 4
       11 GETTABLEKS                       R4 R4 K1 ["getDialogManager"]
       13 CALL                             R4 0 1
       14 GETUPVAL                         R5 5
       15 NAMECALL                         R5 R5 K0 ["use"]
       17 CALL                             R5 1 1
       18 GETUPVAL                         R6 4
       19 GETTABLEKS                       R6 R6 K2 ["getActionsBridge"]
       21 CALL                             R6 0 1
       22 GETUPVAL                         R7 6
       23 GETTABLEKS                       R7 R7 K3 ["createElement"]
       25 GETUPVAL                         R8 7
       26 DUPTABLE                         R9 K17 [{["BaseQuery"], ["IsPrivacyVisible"] = True, ["IsDateModifiedVisible"] = True, ["IsDropdownMenuVisible"] = True, ["IsCreatorNameVisible"] = False, ["KebabMenu"], ["CellSize"], ["FetchItems"], ["NetworkQuery"], ["OnClick"], ["NetworkViewProps"]}]
       27 GETTABLEKS                       R10 R0 K4 ["BaseQuery"]
       29 SETTABLEKS                       R10 R9 K4 ["BaseQuery"]
       31 NEWTABLE                         R10 0 8
       33 LOADK                            R11 K18 ["ConfigureExperience"]
       34 GETUPVAL                         R13 8
       35 JUMPIFNOT                        R13 ; [+2]
       36 LOADK                            R12 K19 ["ViewPlaces"]
       37 JUMP                             ; [+1]
       38 LOADK                            R12 K20 [""]
       39 LOADK                            R13 K21 ["ConfigurePlace"]
       40 LOADK                            R14 K22 ["OpenPlace"]
       41 LOADK                            R15 K23 ["OpenACopy"]
       42 LOADK                            R16 K24 ["Archive"]
       43 GETUPVAL                         R18 9
       44 JUMPIFNOT                        R18 ; [+2]
       45 LOADK                            R17 K25 ["DisableTeamCreate"]
       46 JUMP                             ; [+1]
       47 LOADK                            R17 K20 [""]
       48 LOADK                            R18 K26 ["SaveAs"]
       49 SETLIST                          R10 R11 8 [1]
       51 SETTABLEKS                       R10 R9 K11 ["KebabMenu"]
       53 GETUPVAL                         R10 10
       54 SETTABLEKS                       R10 R9 K12 ["CellSize"]
       56 GETUPVAL                         R10 11
       57 SETTABLEKS                       R10 R9 K13 ["FetchItems"]
       59 JUMPIFNOT                        R3 ; [+5]
       60 GETUPVAL                         R10 12
       61 GETTABLEKS                       R11 R3 K27 ["selectedCreator"]
       63 CALL                             R10 1 1
       64 JUMP                             ; [+11]
       65 DUPTABLE                         R10 K31 [{["creatorType"] = "User", ["creatorTargetId"]}]
       66 GETUPVAL                         R12 13
       67 NAMECALL                         R12 R12 K32 ["GetUserId"]
       69 CALL                             R12 1 -1
       70 FASTCALL                         TOSTRING ; [+2]
       71 GETIMPORT                        R11 K34 [tostring]
       73 CALL                             R11 -1 1
       74 SETTABLEKS                       R11 R10 K30 ["creatorTargetId"]
       76 SETTABLEKS                       R10 R9 K14 ["NetworkQuery"]
       78 NEWCLOSURE                       R10 P0
       79 CAPTURE                          UPVAL U14
       80 CAPTURE                          UPVAL U13
       81 CAPTURE                          VAL R2
       82 CAPTURE                          VAL R6
       83 CAPTURE                          VAL R4
       84 CAPTURE                          VAL R5
       85 CAPTURE                          UPVAL U15
       86 CAPTURE                          VAL R3
       87 CAPTURE                          VAL R1
       88 CAPTURE                          UPVAL U16
       89 CAPTURE                          UPVAL U17
       90 SETTABLEKS                       R10 R9 K15 ["OnClick"]
       92 SETTABLEKS                       R0 R9 K16 ["NetworkViewProps"]
       94 CALL                             R7 2 -1
       95 RETURN                           R7 -1

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["IsPlaceholder"]
        2 JUMPIF                           R1 ; [+45]
        3 GETTABLEKS                       R1 R0 K1 ["Id"]
        5 JUMPIFNOT                        R1 ; [+42]
        6 GETTABLEKS                       R1 R0 K2 ["RootPlaceId"]
        8 JUMPIFNOT                        R1 ; [+39]
        9 GETUPVAL                         R1 0
       10 GETUPVAL                         R2 1
       11 NAMECALL                         R2 R2 K3 ["GetUserId"]
       13 CALL                             R2 1 1
       14 GETTABLEKS                       R3 R0 K1 ["Id"]
       16 GETTABLEKS                       R4 R0 K2 ["RootPlaceId"]
       18 GETTABLEKS                       R5 R0 K2 ["RootPlaceId"]
       20 GETUPVAL                         R6 2
       21 GETTABLEKS                       R6 R6 K4 ["showVerifyAge"]
       23 GETUPVAL                         R7 2
       24 GETTABLEKS                       R7 R7 K5 ["showAgeRestricted"]
       26 GETTABLEKS                       R8 R0 K6 ["IsTeamCreateEnabled"]
       28 GETUPVAL                         R9 3
       29 GETUPVAL                         R10 4
       30 GETUPVAL                         R11 5
       31 CALL                             R1 10 0
       32 GETUPVAL                         R1 6
       33 JUMPIFNOT                        R1 ; [+14]
       34 GETUPVAL                         R1 7
       35 GETUPVAL                         R3 8
       36 DUPTABLE                         R4 K14 [{["telemetryType"] = "interaction", ["telemetrySubtype"] = "place_open", ["action"] = "experiences_shared_tab", ["isBuildGame"]}]
       37 GETUPVAL                         R6 9
       38 JUMPIFNOT                        R6 ; [+3]
       39 GETTABLEKS                       R5 R0 K15 ["IsBuildSealed"]
       41 JUMP                             ; [+1]
       42 LOADNIL                          R5
       43 SETTABLEKS                       R5 R4 K13 ["isBuildGame"]
       45 NAMECALL                         R1 R1 K16 ["log"]
       47 CALL                             R1 3 0
       48 RETURN                           R0 0

PROTO_8:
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
       23 DUPTABLE                         R8 K16 [{["BaseQuery"], ["IsPrivacyVisible"] = True, ["IsDateModifiedVisible"] = True, ["IsDropdownMenuVisible"] = True, ["IsCreatorNameVisible"] = True, ["KebabMenu"], ["CellSize"], ["FetchItems"], ["NetworkQuery"], ["OnClick"], ["NetworkViewProps"]}]
       24 GETTABLEKS                       R9 R0 K4 ["BaseQuery"]
       26 SETTABLEKS                       R9 R8 K4 ["BaseQuery"]
       28 NEWTABLE                         R9 0 6
       30 LOADK                            R10 K17 ["OpenPlace"]
       31 GETUPVAL                         R12 7
       32 JUMPIFNOT                        R12 ; [+2]
       33 LOADK                            R11 K18 ["ViewPlaces"]
       34 JUMP                             ; [+1]
       35 LOADK                            R11 K19 [""]
       36 LOADK                            R12 K20 ["OpenACopy"]
       37 LOADK                            R13 K21 ["RemoveShared"]
       38 GETUPVAL                         R15 8
       39 JUMPIFNOT                        R15 ; [+2]
       40 LOADK                            R14 K22 ["DisableTeamCreate"]
       41 JUMP                             ; [+1]
       42 LOADK                            R14 K19 [""]
       43 LOADK                            R15 K23 ["SaveAs"]
       44 SETLIST                          R9 R10 6 [1]
       46 SETTABLEKS                       R9 R8 K10 ["KebabMenu"]
       48 GETUPVAL                         R9 9
       49 SETTABLEKS                       R9 R8 K11 ["CellSize"]
       51 GETUPVAL                         R9 10
       52 SETTABLEKS                       R9 R8 K12 ["FetchItems"]
       54 DUPTABLE                         R9 K29 [{["searchKey"] = "Experiences", ["creatorType"] = "Team", ["creatorTargetId"]}]
       55 GETUPVAL                         R11 11
       56 NAMECALL                         R11 R11 K30 ["GetUserId"]
       58 CALL                             R11 1 -1
       59 FASTCALL                         TOSTRING ; [+2]
       60 GETIMPORT                        R10 K32 [tostring]
       62 CALL                             R10 -1 1
       63 SETTABLEKS                       R10 R9 K28 ["creatorTargetId"]
       65 SETTABLEKS                       R9 R8 K13 ["NetworkQuery"]
       67 NEWCLOSURE                       R9 P0
       68 CAPTURE                          UPVAL U12
       69 CAPTURE                          UPVAL U11
       70 CAPTURE                          VAL R2
       71 CAPTURE                          VAL R5
       72 CAPTURE                          VAL R3
       73 CAPTURE                          VAL R4
       74 CAPTURE                          UPVAL U13
       75 CAPTURE                          VAL R1
       76 CAPTURE                          UPVAL U14
       77 CAPTURE                          UPVAL U15
       78 SETTABLEKS                       R9 R8 K14 ["OnClick"]
       80 SETTABLEKS                       R0 R8 K15 ["NetworkViewProps"]
       82 CALL                             R6 2 -1
       83 RETURN                           R6 -1

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["IsPlaceholder"]
        2 JUMPIF                           R1 ; [+15]
        3 GETTABLEKS                       R1 R0 K1 ["FilePath"]
        5 JUMPIFNOT                        R1 ; [+12]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R2 R0 K1 ["FilePath"]
        9 CALL                             R1 1 0
       10 GETUPVAL                         R1 1
       11 JUMPIFNOT                        R1 ; [+6]
       12 GETUPVAL                         R1 2
       13 GETUPVAL                         R3 3
       14 DUPTABLE                         R4 K8 [{["telemetryType"] = "interaction", ["telemetrySubtype"] = "place_open", ["action"] = "experiences_local_tab"}]
       15 NAMECALL                         R1 R1 K9 ["log"]
       17 CALL                             R1 3 0
       18 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["createElement"]
        7 GETUPVAL                         R3 2
        8 DUPTABLE                         R4 K15 [{["BaseQuery"], ["IsPrivacyVisible"] = True, ["IsDateModifiedVisible"] = True, ["IsDropdownMenuVisible"] = False, ["IsCreatorNameVisible"] = False, ["KebabMenu"], ["CellSize"], ["FetchItems"], ["NetworkQuery"], ["OnClick"], ["NetworkViewProps"]}]
        9 GETTABLEKS                       R5 R0 K2 ["BaseQuery"]
       11 SETTABLEKS                       R5 R4 K2 ["BaseQuery"]
       13 GETUPVAL                         R6 3
       14 JUMPIFNOT                        R6 ; [+3]
       15 NEWTABLE                         R5 0 0
       17 JUMP                             ; [+5]
       18 NEWTABLE                         R5 0 1
       20 LOADK                            R6 K16 ["RemoveRecent"]
       21 SETLIST                          R5 R6 1 [1]
       23 SETTABLEKS                       R5 R4 K9 ["KebabMenu"]
       25 GETUPVAL                         R5 4
       26 SETTABLEKS                       R5 R4 K10 ["CellSize"]
       28 GETUPVAL                         R5 5
       29 SETTABLEKS                       R5 R4 K11 ["FetchItems"]
       31 DUPTABLE                         R5 K21 [{["searchKey"] = "Local", ["getRecentLocalFiles"] = True, ["getRecentAPIGames"] = False}]
       32 SETTABLEKS                       R5 R4 K12 ["NetworkQuery"]
       34 NEWCLOSURE                       R5 P0
       35 CAPTURE                          UPVAL U6
       36 CAPTURE                          UPVAL U7
       37 CAPTURE                          VAL R1
       38 CAPTURE                          UPVAL U8
       39 SETTABLEKS                       R5 R4 K13 ["OnClick"]
       41 SETTABLEKS                       R0 R4 K14 ["NetworkViewProps"]
       43 CALL                             R2 2 -1
       44 RETURN                           R2 -1

PROTO_11:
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
       26 LOADK                            R9 K15 ["ExperiencesPage.Owned"]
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
       49 JUMPIF                           R3 ; [+57]
       50 DUPTABLE                         R7 K23 [{["Title"], ["FailedTitle"], ["Key"] = "Shared", ["PageComponent"], ["Dropdowns"]}]
       51 LOADK                            R10 K14 ["Plugin"]
       52 LOADK                            R11 K24 ["ExperiencesPage.Shared"]
       53 NAMECALL                         R8 R0 K16 ["getText"]
       55 CALL                             R8 3 1
       56 SETTABLEKS                       R8 R7 K7 ["Title"]
       58 LOADK                            R10 K14 ["Plugin"]
       59 LOADK                            R11 K25 ["NoSharedExperiencesToDisplay"]
       60 NAMECALL                         R8 R0 K16 ["getText"]
       62 CALL                             R8 3 1
       63 SETTABLEKS                       R8 R7 K8 ["FailedTitle"]
       65 GETUPVAL                         R8 5
       66 SETTABLEKS                       R8 R7 K11 ["PageComponent"]
       68 DUPTABLE                         R8 K21 [{["SortDropdown"], ["DefaultSortIndex"] = 4}]
       69 SETTABLEKS                       R2 R8 K18 ["SortDropdown"]
       71 SETTABLEKS                       R8 R7 K12 ["Dropdowns"]
       73 FASTCALL2                        TABLE_INSERT R4 R7 ; [+4]
       75 MOVE                             R6 R4
       76 GETIMPORT                        R5 K28 [table.insert]
       78 CALL                             R5 2 0
       79 DUPTABLE                         R7 K30 [{["Title"], ["FailedTitle"], ["Key"] = "Local", ["PageComponent"], ["Dropdowns"]}]
       80 LOADK                            R10 K14 ["Plugin"]
       81 LOADK                            R11 K31 ["ExperiencesPage.Local"]
       82 NAMECALL                         R8 R0 K16 ["getText"]
       84 CALL                             R8 3 1
       85 SETTABLEKS                       R8 R7 K7 ["Title"]
       87 LOADK                            R10 K14 ["Plugin"]
       88 LOADK                            R11 K32 ["NoLocalFilesToDisplay"]
       89 NAMECALL                         R8 R0 K16 ["getText"]
       91 CALL                             R8 3 1
       92 SETTABLEKS                       R8 R7 K8 ["FailedTitle"]
       94 GETUPVAL                         R8 6
       95 SETTABLEKS                       R8 R7 K11 ["PageComponent"]
       97 NEWTABLE                         R8 0 0
       99 SETTABLEKS                       R8 R7 K12 ["Dropdowns"]
      101 FASTCALL2                        TABLE_INSERT R4 R7 ; [+4]
      103 MOVE                             R6 R4
      104 GETIMPORT                        R5 K28 [table.insert]
      106 CALL                             R5 2 0
      107 GETUPVAL                         R5 7
      108 GETTABLEKS                       R5 R5 K33 ["createElement"]
      110 GETUPVAL                         R6 8
      111 DUPTABLE                         R7 K43 [{["key"], ["PageName"] = "Experiences", ["Tabs"], ["HideTabs"], ["CanSwapBetweenViews"] = True, ["IsDefaultGridView"] = True, ["HasSearchBar"] = True}]
      112 JUMPIFNOT                        R3 ; [+2]
      113 LOADK                            R8 K44 ["group"]
      114 JUMP                             ; [+1]
      115 LOADK                            R8 K45 ["user"]
      116 SETTABLEKS                       R8 R7 K34 ["key"]
      118 SETTABLEKS                       R4 R7 K37 ["Tabs"]
      120 SETTABLEKS                       R3 R7 K38 ["HideTabs"]
      122 CALL                             R5 2 -1
      123 RETURN                           R5 -1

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
       22 GETTABLEKS                       R4 R4 K11 ["getFFlagLuaStartPagePlaceOpenAttributionTelemetry"]
       24 CALL                             R3 1 1
       25 CALL                             R3 0 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K9 ["Src"]
       30 GETTABLEKS                       R5 R5 K10 ["SharedFlags"]
       32 GETTABLEKS                       R5 R5 K12 ["getFFlagStartPageBuildGameClickTelemetry"]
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
       60 GETTABLEKS                       R10 R10 K18 ["Types"]
       62 CALL                             R9 1 1
       63 GETIMPORT                        R10 K5 [require]
       65 GETTABLEKS                       R11 R0 K9 ["Src"]
       67 GETTABLEKS                       R11 R11 K19 ["Components"]
       69 GETTABLEKS                       R11 R11 K20 ["InfoTile"]
       71 CALL                             R10 1 1
       72 GETIMPORT                        R11 K5 [require]
       74 GETTABLEKS                       R12 R0 K9 ["Src"]
       76 GETTABLEKS                       R12 R12 K19 ["Components"]
       78 GETTABLEKS                       R12 R12 K21 ["NetworkView"]
       80 CALL                             R11 1 1
       81 GETIMPORT                        R12 K5 [require]
       83 GETTABLEKS                       R13 R0 K9 ["Src"]
       85 GETTABLEKS                       R13 R13 K22 ["Foundation"]
       87 GETTABLEKS                       R13 R13 K19 ["Components"]
       89 GETTABLEKS                       R13 R13 K23 ["GamePage"]
       91 CALL                             R12 1 1
       92 GETIMPORT                        R13 K5 [require]
       94 GETTABLEKS                       R14 R0 K9 ["Src"]
       96 GETTABLEKS                       R14 R14 K24 ["Network"]
       98 GETTABLEKS                       R14 R14 K25 ["DiscoverExperiences"]
      100 CALL                             R13 1 1
      101 GETIMPORT                        R14 K5 [require]
      103 GETTABLEKS                       R15 R0 K9 ["Src"]
      105 GETTABLEKS                       R15 R15 K24 ["Network"]
      107 GETTABLEKS                       R15 R15 K26 ["DiscoverRecents"]
      109 CALL                             R14 1 1
      110 GETIMPORT                        R15 K5 [require]
      112 GETTABLEKS                       R16 R0 K9 ["Src"]
      114 GETTABLEKS                       R16 R16 K24 ["Network"]
      116 GETTABLEKS                       R16 R16 K27 ["DiscoverCreatorEligibilityAndCheckTCAndOpenPlace"]
      118 CALL                             R15 1 1
      119 GETIMPORT                        R16 K5 [require]
      121 GETTABLEKS                       R17 R0 K9 ["Src"]
      123 GETTABLEKS                       R17 R17 K10 ["SharedFlags"]
      125 GETTABLEKS                       R17 R17 K28 ["getFFlagLuaStartPageTableContextMenu"]
      127 CALL                             R16 1 1
      128 CALL                             R16 0 1
      129 GETIMPORT                        R17 K5 [require]
      131 GETTABLEKS                       R18 R0 K9 ["Src"]
      133 GETTABLEKS                       R18 R18 K10 ["SharedFlags"]
      135 GETTABLEKS                       R18 R18 K29 ["getFFlagLuaStartPageAddKebabMenuToListView"]
      137 CALL                             R17 1 1
      138 CALL                             R17 0 1
      139 GETIMPORT                        R18 K5 [require]
      141 GETTABLEKS                       R19 R0 K9 ["Src"]
      143 GETTABLEKS                       R19 R19 K10 ["SharedFlags"]
      145 GETTABLEKS                       R19 R19 K30 ["getFFlagLuaStartPageNewListView"]
      147 CALL                             R18 1 1
      148 CALL                             R18 0 1
      149 GETIMPORT                        R19 K5 [require]
      151 GETTABLEKS                       R20 R0 K9 ["Src"]
      153 GETTABLEKS                       R20 R20 K10 ["SharedFlags"]
      155 GETTABLEKS                       R20 R20 K31 ["getFFlagStartPageAllowDisableTeamCreate"]
      157 CALL                             R19 1 1
      158 CALL                             R19 0 1
      159 GETIMPORT                        R20 K5 [require]
      161 GETTABLEKS                       R21 R0 K9 ["Src"]
      163 GETTABLEKS                       R21 R21 K10 ["SharedFlags"]
      165 GETTABLEKS                       R21 R21 K32 ["getFFlagLuaStartPageViewPlacesDialog"]
      167 CALL                             R20 1 1
      168 CALL                             R20 0 1
      169 GETIMPORT                        R21 K5 [require]
      171 GETTABLEKS                       R22 R0 K9 ["Src"]
      173 GETTABLEKS                       R22 R22 K33 ["Contexts"]
      175 GETTABLEKS                       R22 R22 K34 ["ContextMenuActions"]
      177 CALL                             R21 1 1
      178 GETIMPORT                        R22 K5 [require]
      180 GETTABLEKS                       R23 R0 K9 ["Src"]
      182 GETTABLEKS                       R23 R23 K33 ["Contexts"]
      184 GETTABLEKS                       R23 R23 K35 ["SelectedCreator"]
      186 CALL                             R22 1 1
      187 GETIMPORT                        R23 K5 [require]
      189 GETTABLEKS                       R24 R0 K9 ["Src"]
      191 GETTABLEKS                       R24 R24 K36 ["Util"]
      193 GETTABLEKS                       R24 R24 K37 ["creatorIdentityToQuery"]
      195 CALL                             R23 1 1
      196 GETIMPORT                        R24 K5 [require]
      198 GETTABLEKS                       R25 R0 K9 ["Src"]
      200 GETTABLEKS                       R25 R25 K36 ["Util"]
      202 GETTABLEKS                       R25 R25 K38 ["Dialogs"]
      204 CALL                             R24 1 1
      205 GETIMPORT                        R25 K5 [require]
      207 GETTABLEKS                       R26 R0 K9 ["Src"]
      209 GETTABLEKS                       R26 R26 K36 ["Util"]
      211 GETTABLEKS                       R26 R26 K39 ["SortingOptions"]
      213 CALL                             R25 1 1
      214 GETIMPORT                        R26 K5 [require]
      216 GETTABLEKS                       R27 R0 K9 ["Src"]
      218 GETTABLEKS                       R27 R27 K36 ["Util"]
      220 GETTABLEKS                       R27 R27 K40 ["Services"]
      222 CALL                             R26 1 1
      223 GETIMPORT                        R27 K5 [require]
      225 GETTABLEKS                       R28 R0 K9 ["Src"]
      227 GETTABLEKS                       R28 R28 K36 ["Util"]
      229 GETTABLEKS                       R28 R28 K41 ["openLocalFile"]
      231 CALL                             R27 1 1
      232 GETTABLEKS                       R28 R26 K42 ["StudioService"]
      234 GETIMPORT                        R29 K5 [require]
      236 GETTABLEKS                       R30 R0 K9 ["Src"]
      238 GETTABLEKS                       R30 R30 K36 ["Util"]
      240 GETTABLEKS                       R30 R30 K43 ["Telemetry"]
      242 GETTABLEKS                       R30 R30 K44 ["TelemetryContext"]
      244 CALL                             R29 1 1
      245 GETIMPORT                        R30 K5 [require]
      247 GETTABLEKS                       R31 R0 K9 ["Src"]
      249 GETTABLEKS                       R31 R31 K36 ["Util"]
      251 GETTABLEKS                       R31 R31 K43 ["Telemetry"]
      253 GETTABLEKS                       R31 R31 K45 ["StartPageTelemetryEvent"]
      255 CALL                             R30 1 1
      256 GETIMPORT                        R31 K48 [UDim2.new]
      258 LOADN                            R32 0
      259 LOADN                            R33 200
      260 LOADN                            R34 0
      261 LOADN                            R35 200
      262 CALL                             R31 4 1
      263 GETIMPORT                        R32 K48 [UDim2.new]
      265 LOADN                            R33 0
      266 LOADN                            R34 225
      267 LOADN                            R35 0
      268 LOADN                            R36 325
      269 CALL                             R32 4 1
      270 GETIMPORT                        R33 K48 [UDim2.new]
      272 LOADN                            R34 0
      273 LOADN                            R35 225
      274 LOADN                            R36 0
      275 LOADN                            R37 348
      276 CALL                             R33 4 1
      277 DUPCLOSURE                       R34 K49 [PROTO_0]
      278 CAPTURE                          VAL R6
      279 CAPTURE                          VAL R25
      280 DUPTABLE                         R35 K57 [{["searchKey"] = "Experiences", ["isArchived"] = False, ["isTemplates"] = False, ["pageSize"] = 30}]
      281 DUPCLOSURE                       R36 K58 [PROTO_4]
      282 CAPTURE                          VAL R8
      283 CAPTURE                          VAL R35
      284 CAPTURE                          VAL R1
      285 CAPTURE                          VAL R11
      286 CAPTURE                          VAL R10
      287 CAPTURE                          VAL R31
      288 CAPTURE                          VAL R16
      289 CAPTURE                          VAL R17
      290 CAPTURE                          VAL R18
      291 CAPTURE                          VAL R21
      292 DUPCLOSURE                       R37 K59 [PROTO_6]
      293 CAPTURE                          VAL R29
      294 CAPTURE                          VAL R2
      295 CAPTURE                          VAL R24
      296 CAPTURE                          VAL R22
      297 CAPTURE                          VAL R26
      298 CAPTURE                          VAL R6
      299 CAPTURE                          VAL R1
      300 CAPTURE                          VAL R36
      301 CAPTURE                          VAL R20
      302 CAPTURE                          VAL R19
      303 CAPTURE                          VAL R32
      304 CAPTURE                          VAL R13
      305 CAPTURE                          VAL R23
      306 CAPTURE                          VAL R28
      307 CAPTURE                          VAL R15
      308 CAPTURE                          VAL R3
      309 CAPTURE                          VAL R30
      310 CAPTURE                          VAL R4
      311 DUPCLOSURE                       R38 K60 [PROTO_8]
      312 CAPTURE                          VAL R29
      313 CAPTURE                          VAL R2
      314 CAPTURE                          VAL R24
      315 CAPTURE                          VAL R26
      316 CAPTURE                          VAL R6
      317 CAPTURE                          VAL R1
      318 CAPTURE                          VAL R36
      319 CAPTURE                          VAL R20
      320 CAPTURE                          VAL R19
      321 CAPTURE                          VAL R33
      322 CAPTURE                          VAL R13
      323 CAPTURE                          VAL R28
      324 CAPTURE                          VAL R15
      325 CAPTURE                          VAL R3
      326 CAPTURE                          VAL R30
      327 CAPTURE                          VAL R4
      328 DUPCLOSURE                       R39 K61 [PROTO_10]
      329 CAPTURE                          VAL R29
      330 CAPTURE                          VAL R1
      331 CAPTURE                          VAL R36
      332 CAPTURE                          VAL R17
      333 CAPTURE                          VAL R32
      334 CAPTURE                          VAL R14
      335 CAPTURE                          VAL R27
      336 CAPTURE                          VAL R3
      337 CAPTURE                          VAL R30
      338 DUPCLOSURE                       R40 K62 [PROTO_11]
      339 CAPTURE                          VAL R6
      340 CAPTURE                          VAL R2
      341 CAPTURE                          VAL R22
      342 CAPTURE                          VAL R34
      343 CAPTURE                          VAL R37
      344 CAPTURE                          VAL R38
      345 CAPTURE                          VAL R39
      346 CAPTURE                          VAL R1
      347 CAPTURE                          VAL R12
      348 RETURN                           R40 1
