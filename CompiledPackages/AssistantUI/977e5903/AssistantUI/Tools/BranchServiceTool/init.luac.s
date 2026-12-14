PROTO_0:
        0 DUPTABLE                         R1 K1 [{"id"}]
        1 FASTCALL1                        TOSTRING R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K3 [tostring]
        5 CALL                             R2 1 1
        6 SETTABLEKS                       R2 R1 K0 ["id"]
        8 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["GetPropertyNames"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_2:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          VAL R1
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R2 K1 [pcall]
        6 CALL                             R2 1 2
        7 JUMPIFNOT                        R2 ; [+2]
        8 MOVE                             R4 R3
        9 RETURN                           R4 1
       10 LOADNIL                          R4
       11 RETURN                           R4 1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["getPlaceId"]
        2 CALL                             R1 0 1
        3 JUMPIFNOTEQKN                    R1 K1 [0] ; [+2]
        5 LOADB                            R3 0 +1
        6 LOADB                            R3 1
        7 FASTCALL2K                       ASSERT R3 K2 ; [+4]
        9 LOADK                            R4 K2 ["BranchService is unavailable here: the current place has no placeId. Branching requires a published Team Create place; templates, local files, and unpublished places are not supported."]
       10 GETIMPORT                        R2 K4 [assert]
       12 CALL                             R2 2 0
       13 RETURN                           R1 1

PROTO_4:
        0 GETTABLEKS                       R2 R0 K0 ["getBranchService"]
        2 CALL                             R2 0 1
        3 GETTABLEKS                       R3 R0 K1 ["getPlaceId"]
        5 CALL                             R3 0 1
        6 JUMPIFNOTEQKN                    R3 K2 [0] ; [+2]
        8 LOADB                            R5 0 +1
        9 LOADB                            R5 1
       10 FASTCALL2K                       ASSERT R5 K3 ; [+4]
       12 LOADK                            R6 K3 ["BranchService is unavailable here: the current place has no placeId. Branching requires a published Team Create place; templates, local files, and unpublished places are not supported."]
       13 GETIMPORT                        R4 K5 [assert]
       15 CALL                             R4 2 0
       16 NEWTABLE                         R4 0 2
       18 LOADB                            R7 0
       19 LOADB                            R8 1
       20 SETLIST                          R4 R7 2 [1]
       22 LOADNIL                          R5
       23 LOADNIL                          R6
       24 FORGPREP                         R4
       25 MOVE                             R11 R3
       26 MOVE                             R12 R8
       27 NAMECALL                         R9 R2 K6 ["GetBranchesAsync"]
       29 CALL                             R9 3 1
       30 FASTCALL1                        TYPEOF R9 ; [+3]
       31 MOVE                             R11 R9
       32 GETIMPORT                        R10 K8 [typeof]
       34 CALL                             R10 1 1
       35 JUMPIFNOTEQKS                    R10 K9 ["table"] ; [+43]
       37 GETTABLEKS                       R10 R9 K10 ["isBranch"]
       39 JUMPIFNOT                        R10 ; [+14]
       40 GETTABLEKS                       R10 R9 K11 ["placeId"]
       42 JUMPIFNOT                        R10 ; [+11]
       43 GETTABLEKS                       R10 R9 K11 ["placeId"]
       45 JUMPIFEQ                         R10 R3 ; [+8]
       47 GETTABLEKS                       R12 R9 K11 ["placeId"]
       49 MOVE                             R13 R8
       50 NAMECALL                         R10 R2 K6 ["GetBranchesAsync"]
       52 CALL                             R10 3 1
       53 MOVE                             R9 R10
       54 FASTCALL1                        TYPEOF R9 ; [+3]
       55 MOVE                             R12 R9
       56 GETIMPORT                        R11 K8 [typeof]
       58 CALL                             R11 1 1
       59 JUMPIFNOTEQKS                    R11 K9 ["table"] ; [+4]
       61 GETTABLEKS                       R10 R9 K12 ["branches"]
       63 JUMP                             ; [+1]
       64 LOADNIL                          R10
       65 JUMPIFNOT                        R10 ; [+13]
       66 MOVE                             R11 R10
       67 LOADNIL                          R12
       68 LOADNIL                          R13
       69 FORGPREP                         R11
       70 GETTABLEKS                       R16 R15 K13 ["branchPlaceId"]
       72 JUMPIFNOTEQ                      R16 R1 ; [+4]
       74 GETTABLEKS                       R16 R15 K14 ["name"]
       76 RETURN                           R16 1
       77 FORGLOOP                         R11 2 ; [-8]
       79 FORGLOOP                         R4 2 ; [-55]
       81 LOADNIL                          R4
       82 RETURN                           R4 1

PROTO_5:
        0 GETTABLEKS                       R2 R0 K1 ["offset"]
        2 ORK                              R1 R2 K0 [0]
        3 GETTABLEKS                       R3 R0 K3 ["limit"]
        5 ORK                              R2 R3 K2 [100]
        6 LOADB                            R4 0
        7 LOADN                            R5 0
        8 JUMPIFNOTLE                      R5 R1 ; [+6]
       10 MODK                             R5 R1 K4 [1]
       11 JUMPIFEQKN                       R5 K0 [0] ; [+2]
       13 LOADB                            R4 0 +1
       14 LOADB                            R4 1
       15 FASTCALL2K                       ASSERT R4 K5 ; [+4]
       17 LOADK                            R5 K5 ["offset must be a non-negative integer"]
       18 GETIMPORT                        R3 K7 [assert]
       20 CALL                             R3 2 0
       21 LOADB                            R4 0
       22 LOADN                            R5 1
       23 JUMPIFNOTLE                      R5 R2 ; [+10]
       25 LOADB                            R4 0
       26 LOADN                            R5 100
       27 JUMPIFNOTLE                      R2 R5 ; [+6]
       29 MODK                             R5 R2 K4 [1]
       30 JUMPIFEQKN                       R5 K0 [0] ; [+2]
       32 LOADB                            R4 0 +1
       33 LOADB                            R4 1
       34 LOADK                            R5 K8 ["limit must be an integer from 1 to %*"]
       35 LOADN                            R7 100
       36 NAMECALL                         R5 R5 K9 ["format"]
       38 CALL                             R5 2 1
       39 FASTCALL2                        ASSERT R4 R5 ; [+3]
       41 GETIMPORT                        R3 K7 [assert]
       43 CALL                             R3 2 0
       44 RETURN                           R1 2

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["GetChangeType"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_7:
        0 NEWTABLE                         R3 0 0
        2 NAMECALL                         R4 R0 K0 ["GetMergeChanges"]
        4 CALL                             R4 1 1
        5 NAMECALL                         R5 R4 K1 ["GetIdentities"]
        7 CALL                             R5 1 1
        8 LENGTH                           R6 R5
        9 LOADN                            R7 0
       10 LOADN                            R8 0
       11 LOADN                            R9 0
       12 LOADN                            R10 0
       13 ADDK                             R11 R1 K2 [1]
       14 ADD                              R12 R1 R2
       15 MOVE                             R13 R5
       16 LOADNIL                          R14
       17 LOADNIL                          R15
       18 FORGPREP                         R13
       19 NEWCLOSURE                       R19 P0
       20 CAPTURE                          VAL R4
       21 CAPTURE                          VAL R17
       22 FASTPCALL                        pcall 1 ; [+2]
       23 GETIMPORT                        R18 K4 [pcall]
       25 CALL                             R18 1 2
       26 JUMPIFNOT                        R18 ; [+4]
       27 JUMPIFNOT                        R19 ; [+3]
       28 GETTABLEKS                       R20 R19 K5 ["Name"]
       30 JUMP                             ; [+1]
       31 LOADK                            R20 K6 ["Unknown"]
       32 JUMPIFEQKS                       R20 K7 ["Add"] ; [+3]
       34 JUMPIFNOTEQKS                    R20 K8 ["AddPackage"] ; [+3]
       36 ADDK                             R7 R7 K2 [1]
       37 JUMP                             ; [+9]
       38 JUMPIFNOTEQKS                    R20 K9 ["Modify"] ; [+3]
       40 ADDK                             R8 R8 K2 [1]
       41 JUMP                             ; [+5]
       42 JUMPIFNOTEQKS                    R20 K10 ["Remove"] ; [+3]
       44 ADDK                             R9 R9 K2 [1]
       45 JUMP                             ; [+1]
       46 ADDK                             R10 R10 K2 [1]
       47 JUMPIFNOTLE                      R11 R16 ; [+33]
       49 JUMPIFNOTLE                      R16 R12 ; [+31]
       51 DUPTABLE                         R21 K12 [{"id"}]
       52 FASTCALL1                        TOSTRING R17 ; [+3]
       53 MOVE                             R23 R17
       54 GETIMPORT                        R22 K14 [tostring]
       56 CALL                             R22 1 1
       57 SETTABLEKS                       R22 R21 K11 ["id"]
       59 SETTABLEKS                       R20 R21 K15 ["changeType"]
       61 NEWCLOSURE                       R24 P1
       62 CAPTURE                          VAL R4
       63 CAPTURE                          VAL R17
       64 FASTPCALL                        pcall 1 ; [+2]
       65 GETIMPORT                        R23 K4 [pcall]
       67 CALL                             R23 1 2
       68 JUMPIFNOT                        R23 ; [+2]
       69 MOVE                             R22 R24
       70 JUMP                             ; [+1]
       71 LOADNIL                          R22
       72 SETTABLEKS                       R22 R21 K16 ["propertyNames"]
       74 FASTCALL2                        TABLE_INSERT R3 R21 ; [+5]
       76 MOVE                             R23 R3
       77 MOVE                             R24 R21
       78 GETIMPORT                        R22 K19 [table.insert]
       80 CALL                             R22 2 0
       81 FORGLOOP                         R13 2 ; [-63]
       83 LENGTH                           R14 R3
       84 ADD                              R13 R1 R14
       85 JUMPIFLT                         R13 R6 ; [+2]
       87 LOADB                            R14 0 +1
       88 LOADB                            R14 1
       89 DUPTABLE                         R15 K30 [{"changeCount", "added", "modified", "removed", "unknown", "offset", "limit", "hasMore", "nextOffset", "changes"}]
       90 SETTABLEKS                       R6 R15 K20 ["changeCount"]
       92 SETTABLEKS                       R7 R15 K21 ["added"]
       94 SETTABLEKS                       R8 R15 K22 ["modified"]
       96 SETTABLEKS                       R9 R15 K23 ["removed"]
       98 SETTABLEKS                       R10 R15 K24 ["unknown"]
      100 SETTABLEKS                       R1 R15 K25 ["offset"]
      102 SETTABLEKS                       R2 R15 K26 ["limit"]
      104 SETTABLEKS                       R14 R15 K27 ["hasMore"]
      106 JUMPIFNOT                        R14 ; [+2]
      107 MOVE                             R16 R13
      108 JUMP                             ; [+1]
      109 LOADNIL                          R16
      110 SETTABLEKS                       R16 R15 K28 ["nextOffset"]
      112 SETTABLEKS                       R3 R15 K29 ["changes"]
      114 RETURN                           R15 1

PROTO_8:
        0 GETTABLEKS                       R2 R0 K0 ["place_id"]
        2 JUMPIFEQKNIL                     R2 ; [+3]
        4 JUMPIFNOTEQKN                    R2 K1 [0] ; [+17]
        6 GETTABLEKS                       R3 R1 K2 ["environment"]
        8 GETTABLEKS                       R4 R3 K3 ["getPlaceId"]
       10 CALL                             R4 0 1
       11 MOVE                             R2 R4
       12 JUMPIFNOTEQKN                    R2 K1 [0] ; [+2]
       14 LOADB                            R5 0 +1
       15 LOADB                            R5 1
       16 FASTCALL2K                       ASSERT R5 K4 ; [+4]
       18 LOADK                            R6 K4 ["BranchService is unavailable here: the current place has no placeId. Branching requires a published Team Create place; templates, local files, and unpublished places are not supported."]
       19 GETIMPORT                        R4 K6 [assert]
       21 CALL                             R4 2 0
       22 GETTABLEKS                       R3 R1 K2 ["environment"]
       24 GETTABLEKS                       R3 R3 K7 ["getBranchService"]
       26 CALL                             R3 0 1
       27 MOVE                             R5 R2
       28 GETTABLEKS                       R7 R0 K9 ["archived"]
       30 ORK                              R6 R7 K8 [False]
       31 NAMECALL                         R3 R3 K10 ["GetBranchesAsync"]
       33 CALL                             R3 3 -1
       34 RETURN                           R3 -1

PROTO_9:
        0 GETTABLEKS                       R3 R0 K0 ["name"]
        2 FASTCALL2K                       ASSERT R3 K1 ; [+4]
        4 LOADK                            R4 K1 ["name is required for create_branch"]
        5 GETIMPORT                        R2 K3 [assert]
        7 CALL                             R2 2 0
        8 GETTABLEKS                       R2 R0 K4 ["source_place_id"]
       10 JUMPIFEQKNIL                     R2 ; [+3]
       12 JUMPIFNOTEQKN                    R2 K5 [0] ; [+17]
       14 GETTABLEKS                       R3 R1 K6 ["environment"]
       16 GETTABLEKS                       R4 R3 K7 ["getPlaceId"]
       18 CALL                             R4 0 1
       19 MOVE                             R2 R4
       20 JUMPIFNOTEQKN                    R2 K5 [0] ; [+2]
       22 LOADB                            R5 0 +1
       23 LOADB                            R5 1
       24 FASTCALL2K                       ASSERT R5 K8 ; [+4]
       26 LOADK                            R6 K8 ["BranchService is unavailable here: the current place has no placeId. Branching requires a published Team Create place; templates, local files, and unpublished places are not supported."]
       27 GETIMPORT                        R4 K3 [assert]
       29 CALL                             R4 2 0
       30 GETTABLEKS                       R3 R1 K6 ["environment"]
       32 GETTABLEKS                       R3 R3 K9 ["getBranchService"]
       34 CALL                             R3 0 1
       35 MOVE                             R6 R2
       36 GETTABLEKS                       R7 R0 K10 ["source_version_number"]
       38 GETTABLEKS                       R8 R0 K0 ["name"]
       40 NAMECALL                         R4 R3 K11 ["CreateBranchAsync"]
       42 CALL                             R4 4 -1
       43 RETURN                           R4 -1

PROTO_10:
        0 GETTABLEKS                       R3 R0 K0 ["branch_place_id"]
        2 FASTCALL2K                       ASSERT R3 K1 ; [+4]
        4 LOADK                            R4 K1 ["branch_place_id is required for update_branch"]
        5 GETIMPORT                        R2 K3 [assert]
        7 CALL                             R2 2 0
        8 GETTABLEKS                       R3 R0 K4 ["status"]
       10 FASTCALL2K                       ASSERT R3 K5 ; [+4]
       12 LOADK                            R4 K5 ["status is required for update_branch"]
       13 GETIMPORT                        R2 K3 [assert]
       15 CALL                             R2 2 0
       16 GETUPVAL                         R4 0
       17 GETTABLEKS                       R5 R0 K4 ["status"]
       19 GETTABLE                         R3 R4 R5
       20 LOADK                            R4 K6 ["invalid status \"%*\" (expected Draft/ReadyToMerge/Merged/Archived)"]
       21 GETTABLEKS                       R7 R0 K4 ["status"]
       23 FASTCALL1                        TOSTRING R7 ; [+2]
       24 GETIMPORT                        R6 K8 [tostring]
       26 CALL                             R6 1 1
       27 NAMECALL                         R4 R4 K9 ["format"]
       29 CALL                             R4 2 1
       30 FASTCALL2                        ASSERT R3 R4 ; [+3]
       32 GETIMPORT                        R2 K3 [assert]
       34 CALL                             R2 2 0
       35 GETIMPORT                        R3 K11 [Enum]
       37 GETTABLEKS                       R3 R3 K12 ["BranchStatus"]
       39 GETTABLEKS                       R4 R0 K4 ["status"]
       41 GETTABLE                         R2 R3 R4
       42 GETTABLEKS                       R3 R0 K13 ["name"]
       44 JUMPIF                           R3 ; [+6]
       45 GETUPVAL                         R3 1
       46 GETTABLEKS                       R4 R1 K14 ["environment"]
       48 GETTABLEKS                       R5 R0 K0 ["branch_place_id"]
       50 CALL                             R3 2 1
       51 LOADK                            R6 K15 ["could not resolve current name for branch %*; pass \"name\" explicitly"]
       52 GETTABLEKS                       R8 R0 K0 ["branch_place_id"]
       54 NAMECALL                         R6 R6 K9 ["format"]
       56 CALL                             R6 2 1
       57 FASTCALL2                        ASSERT R3 R6 ; [+4]
       59 MOVE                             R5 R3
       60 GETIMPORT                        R4 K3 [assert]
       62 CALL                             R4 2 0
       63 GETTABLEKS                       R4 R1 K14 ["environment"]
       65 GETTABLEKS                       R4 R4 K16 ["getBranchService"]
       67 CALL                             R4 0 1
       68 GETTABLEKS                       R6 R0 K0 ["branch_place_id"]
       70 MOVE                             R7 R2
       71 MOVE                             R8 R3
       72 NAMECALL                         R4 R4 K17 ["UpdateBranchAsync"]
       74 CALL                             R4 4 -1
       75 RETURN                           R4 -1

PROTO_11:
        0 GETTABLEKS                       R3 R0 K0 ["branch_place_id"]
        2 FASTCALL2K                       ASSERT R3 K1 ; [+4]
        4 LOADK                            R4 K1 ["branch_place_id is required for archive_branch"]
        5 GETIMPORT                        R2 K3 [assert]
        7 CALL                             R2 2 0
        8 GETTABLEKS                       R2 R1 K4 ["environment"]
       10 GETTABLEKS                       R2 R2 K5 ["getBranchService"]
       12 CALL                             R2 0 1
       13 GETTABLEKS                       R4 R0 K0 ["branch_place_id"]
       15 NAMECALL                         R2 R2 K6 ["ArchiveBranchAsync"]
       17 CALL                             R2 2 0
       18 DUPTABLE                         R2 K10 [{["archived"] = True, ["branchPlaceId"]}]
       19 GETTABLEKS                       R3 R0 K0 ["branch_place_id"]
       21 SETTABLEKS                       R3 R2 K9 ["branchPlaceId"]
       23 RETURN                           R2 1

PROTO_12:
        0 GETTABLEKS                       R3 R0 K0 ["branch_place_id"]
        2 FASTCALL2K                       ASSERT R3 K1 ; [+4]
        4 LOADK                            R4 K1 ["branch_place_id is required for restore_branch"]
        5 GETIMPORT                        R2 K3 [assert]
        7 CALL                             R2 2 0
        8 GETTABLEKS                       R2 R1 K4 ["environment"]
       10 GETTABLEKS                       R2 R2 K5 ["getBranchService"]
       12 CALL                             R2 0 1
       13 GETTABLEKS                       R4 R0 K0 ["branch_place_id"]
       15 NAMECALL                         R2 R2 K6 ["RestoreBranchAsync"]
       17 CALL                             R2 2 0
       18 DUPTABLE                         R2 K10 [{["restored"] = True, ["branchPlaceId"]}]
       19 GETTABLEKS                       R3 R0 K0 ["branch_place_id"]
       21 SETTABLEKS                       R3 R2 K9 ["branchPlaceId"]
       23 RETURN                           R2 1

PROTO_13:
        0 GETTABLEKS                       R4 R1 K0 ["awaitSettled"]
        2 CALL                             R4 0 1
        3 JUMPIFEQKS                       R4 K1 ["Merging"] ; [+12]
        5 DUPTABLE                         R5 K4 [{"status", "note"}]
        6 SETTABLEKS                       R4 R5 K2 ["status"]
        8 LOADK                            R6 K5 ["start_merge was accepted, but the merge status is %*, not Merging, so its changes and conflicts were not read. Check merge_status, then call merge_changes and merge_conflicts."]
        9 MOVE                             R8 R4
       10 NAMECALL                         R6 R6 K6 ["format"]
       12 CALL                             R6 2 1
       13 SETTABLEKS                       R6 R5 K3 ["note"]
       15 RETURN                           R5 1
       16 GETUPVAL                         R5 0
       17 MOVE                             R6 R0
       18 MOVE                             R7 R2
       19 MOVE                             R8 R3
       20 CALL                             R5 3 1
       21 GETTABLEKS                       R6 R1 K7 ["list"]
       23 NEWTABLE                         R7 0 0
       25 CALL                             R6 1 1
       26 DUPTABLE                         R7 K22 [{"status", "changeCount", "added", "modified", "removed", "unknown", "offset", "limit", "hasMore", "nextOffset", "changes", "conflictCount", "conflicts", "conflictsHasMore", "valuesUnavailable"}]
       27 SETTABLEKS                       R4 R7 K2 ["status"]
       29 GETTABLEKS                       R8 R5 K8 ["changeCount"]
       31 SETTABLEKS                       R8 R7 K8 ["changeCount"]
       33 GETTABLEKS                       R8 R5 K9 ["added"]
       35 SETTABLEKS                       R8 R7 K9 ["added"]
       37 GETTABLEKS                       R8 R5 K10 ["modified"]
       39 SETTABLEKS                       R8 R7 K10 ["modified"]
       41 GETTABLEKS                       R8 R5 K11 ["removed"]
       43 SETTABLEKS                       R8 R7 K11 ["removed"]
       45 GETTABLEKS                       R8 R5 K12 ["unknown"]
       47 SETTABLEKS                       R8 R7 K12 ["unknown"]
       49 GETTABLEKS                       R8 R5 K13 ["offset"]
       51 SETTABLEKS                       R8 R7 K13 ["offset"]
       53 GETTABLEKS                       R8 R5 K14 ["limit"]
       55 SETTABLEKS                       R8 R7 K14 ["limit"]
       57 GETTABLEKS                       R8 R5 K15 ["hasMore"]
       59 SETTABLEKS                       R8 R7 K15 ["hasMore"]
       61 GETTABLEKS                       R8 R5 K16 ["nextOffset"]
       63 SETTABLEKS                       R8 R7 K16 ["nextOffset"]
       65 GETTABLEKS                       R8 R5 K17 ["changes"]
       67 SETTABLEKS                       R8 R7 K17 ["changes"]
       69 GETTABLEKS                       R8 R6 K18 ["conflictCount"]
       71 SETTABLEKS                       R8 R7 K18 ["conflictCount"]
       73 GETTABLEKS                       R8 R6 K19 ["conflicts"]
       75 SETTABLEKS                       R8 R7 K19 ["conflicts"]
       77 GETTABLEKS                       R8 R6 K15 ["hasMore"]
       79 SETTABLEKS                       R8 R7 K20 ["conflictsHasMore"]
       81 GETTABLEKS                       R8 R6 K21 ["valuesUnavailable"]
       83 SETTABLEKS                       R8 R7 K21 ["valuesUnavailable"]
       85 RETURN                           R7 1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETTABLEKS                       R2 R2 K0 ["conflicts"]
        5 CALL                             R2 0 1
        6 GETUPVAL                         R3 3
        7 GETUPVAL                         R4 4
        8 CALL                             R0 4 1
        9 RETURN                           R0 1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetMergeStatus"]
        3 CALL                             R0 1 1
        4 GETTABLEKS                       R0 R0 K1 ["Name"]
        6 RETURN                           R0 1

PROTO_16:
        0 GETTABLEKS                       R3 R0 K0 ["branch_place_id"]
        2 FASTCALL2K                       ASSERT R3 K1 ; [+4]
        4 LOADK                            R4 K1 ["branch_place_id is required for start_merge"]
        5 GETIMPORT                        R2 K3 [assert]
        7 CALL                             R2 2 0
        8 GETTABLEKS                       R3 R0 K4 ["ancestor_version"]
       10 FASTCALL2K                       ASSERT R3 K5 ; [+4]
       12 LOADK                            R4 K5 ["ancestor_version is required for start_merge"]
       13 GETIMPORT                        R2 K3 [assert]
       15 CALL                             R2 2 0
       16 GETTABLEKS                       R5 R0 K7 ["offset"]
       18 ORK                              R4 R5 K6 [0]
       19 GETTABLEKS                       R6 R0 K9 ["limit"]
       21 ORK                              R5 R6 K8 [100]
       22 LOADB                            R7 0
       23 LOADN                            R8 0
       24 JUMPIFNOTLE                      R8 R4 ; [+6]
       26 MODK                             R8 R4 K10 [1]
       27 JUMPIFEQKN                       R8 K6 [0] ; [+2]
       29 LOADB                            R7 0 +1
       30 LOADB                            R7 1
       31 FASTCALL2K                       ASSERT R7 K11 ; [+4]
       33 LOADK                            R8 K11 ["offset must be a non-negative integer"]
       34 GETIMPORT                        R6 K3 [assert]
       36 CALL                             R6 2 0
       37 LOADB                            R7 0
       38 LOADN                            R8 1
       39 JUMPIFNOTLE                      R8 R5 ; [+10]
       41 LOADB                            R7 0
       42 LOADN                            R8 100
       43 JUMPIFNOTLE                      R5 R8 ; [+6]
       45 MODK                             R8 R5 K10 [1]
       46 JUMPIFEQKN                       R8 K6 [0] ; [+2]
       48 LOADB                            R7 0 +1
       49 LOADB                            R7 1
       50 LOADK                            R8 K12 ["limit must be an integer from 1 to %*"]
       51 LOADN                            R10 100
       52 NAMECALL                         R8 R8 K13 ["format"]
       54 CALL                             R8 2 1
       55 FASTCALL2                        ASSERT R7 R8 ; [+3]
       57 GETIMPORT                        R6 K3 [assert]
       59 CALL                             R6 2 0
       60 MOVE                             R2 R4
       61 MOVE                             R3 R5
       62 GETTABLEKS                       R4 R1 K14 ["environment"]
       64 GETTABLEKS                       R4 R4 K15 ["getBranchService"]
       66 CALL                             R4 0 1
       67 GETTABLEKS                       R7 R0 K0 ["branch_place_id"]
       69 GETTABLEKS                       R8 R0 K4 ["ancestor_version"]
       71 NAMECALL                         R5 R4 K16 ["StartMergeAsync"]
       73 CALL                             R5 3 0
       74 NEWCLOSURE                       R6 P0
       75 CAPTURE                          UPVAL U0
       76 CAPTURE                          VAL R4
       77 CAPTURE                          VAL R1
       78 CAPTURE                          VAL R2
       79 CAPTURE                          VAL R3
       80 FASTPCALL                        pcall 1 ; [+2]
       81 GETIMPORT                        R5 K18 [pcall]
       83 CALL                             R5 1 2
       84 JUMPIFNOT                        R5 ; [+1]
       85 RETURN                           R6 1
       86 NEWCLOSURE                       R8 P1
       87 CAPTURE                          VAL R4
       88 FASTPCALL                        pcall 1 ; [+2]
       89 GETIMPORT                        R7 K18 [pcall]
       91 CALL                             R7 1 2
       92 DUPTABLE                         R9 K21 [{"status", "note"}]
       93 JUMPIFNOT                        R7 ; [+2]
       94 MOVE                             R10 R8
       95 JUMP                             ; [+1]
       96 LOADK                            R10 K22 ["Unknown"]
       97 SETTABLEKS                       R10 R9 K19 ["status"]
       99 LOADK                            R10 K23 ["start_merge was accepted, but reading the merge failed: %*. Check merge_status, then call merge_changes and merge_conflicts."]
      100 FASTCALL1                        TOSTRING R6 ; [+3]
      101 MOVE                             R13 R6
      102 GETIMPORT                        R12 K25 [tostring]
      104 CALL                             R12 1 1
      105 NAMECALL                         R10 R10 K13 ["format"]
      107 CALL                             R10 2 1
      108 SETTABLEKS                       R10 R9 K20 ["note"]
      110 RETURN                           R9 1

PROTO_17:
        0 GETTABLEKS                       R2 R1 K0 ["environment"]
        2 GETTABLEKS                       R2 R2 K1 ["getBranchService"]
        4 CALL                             R2 0 1
        5 NAMECALL                         R3 R2 K2 ["GetMergeStatus"]
        7 CALL                             R3 1 1
        8 DUPTABLE                         R4 K6 [{"status", "value", "conflictCount"}]
        9 GETTABLEKS                       R5 R3 K7 ["Name"]
       11 SETTABLEKS                       R5 R4 K3 ["status"]
       13 GETTABLEKS                       R5 R3 K8 ["Value"]
       15 SETTABLEKS                       R5 R4 K4 ["value"]
       17 GETTABLEKS                       R6 R3 K7 ["Name"]
       19 JUMPIFNOTEQKS                    R6 K9 ["Merging"] ; [+6]
       21 NAMECALL                         R6 R2 K10 ["GetInstanceConflicts"]
       23 CALL                             R6 1 1
       24 LENGTH                           R5 R6
       25 JUMP                             ; [+1]
       26 LOADNIL                          R5
       27 SETTABLEKS                       R5 R4 K5 ["conflictCount"]
       29 RETURN                           R4 1

PROTO_18:
        0 GETTABLEKS                       R5 R0 K1 ["offset"]
        2 ORK                              R4 R5 K0 [0]
        3 GETTABLEKS                       R6 R0 K3 ["limit"]
        5 ORK                              R5 R6 K2 [100]
        6 LOADB                            R7 0
        7 LOADN                            R8 0
        8 JUMPIFNOTLE                      R8 R4 ; [+6]
       10 MODK                             R8 R4 K4 [1]
       11 JUMPIFEQKN                       R8 K0 [0] ; [+2]
       13 LOADB                            R7 0 +1
       14 LOADB                            R7 1
       15 FASTCALL2K                       ASSERT R7 K5 ; [+4]
       17 LOADK                            R8 K5 ["offset must be a non-negative integer"]
       18 GETIMPORT                        R6 K7 [assert]
       20 CALL                             R6 2 0
       21 LOADB                            R7 0
       22 LOADN                            R8 1
       23 JUMPIFNOTLE                      R8 R5 ; [+10]
       25 LOADB                            R7 0
       26 LOADN                            R8 100
       27 JUMPIFNOTLE                      R5 R8 ; [+6]
       29 MODK                             R8 R5 K4 [1]
       30 JUMPIFEQKN                       R8 K0 [0] ; [+2]
       32 LOADB                            R7 0 +1
       33 LOADB                            R7 1
       34 LOADK                            R8 K8 ["limit must be an integer from 1 to %*"]
       35 LOADN                            R10 100
       36 NAMECALL                         R8 R8 K9 ["format"]
       38 CALL                             R8 2 1
       39 FASTCALL2                        ASSERT R7 R8 ; [+3]
       41 GETIMPORT                        R6 K7 [assert]
       43 CALL                             R6 2 0
       44 MOVE                             R2 R4
       45 MOVE                             R3 R5
       46 GETUPVAL                         R4 0
       47 GETTABLEKS                       R5 R1 K10 ["environment"]
       49 GETTABLEKS                       R5 R5 K11 ["getBranchService"]
       51 CALL                             R5 0 1
       52 MOVE                             R6 R2
       53 MOVE                             R7 R3
       54 CALL                             R4 3 1
       55 RETURN                           R4 1

PROTO_19:
        0 GETTABLEKS                       R3 R0 K0 ["branch_place_id"]
        2 FASTCALL2K                       ASSERT R3 K1 ; [+4]
        4 LOADK                            R4 K1 ["branch_place_id is required for open_branch"]
        5 GETIMPORT                        R2 K3 [assert]
        7 CALL                             R2 2 0
        8 GETTABLEKS                       R2 R1 K4 ["environment"]
       10 GETTABLEKS                       R2 R2 K5 ["tools"]
       12 GETTABLEKS                       R2 R2 K6 ["placeSession"]
       14 GETTABLEKS                       R3 R2 K7 ["openPlaceAsync"]
       16 GETTABLEKS                       R4 R0 K0 ["branch_place_id"]
       18 GETTABLEKS                       R5 R2 K8 ["getUniverseIdAsync"]
       20 GETTABLEKS                       R6 R0 K0 ["branch_place_id"]
       22 CALL                             R5 1 -1
       23 CALL                             R3 -1 0
       24 DUPTABLE                         R3 K12 [{["openedInNewWindow"] = True, ["branchPlaceId"]}]
       25 GETTABLEKS                       R4 R0 K0 ["branch_place_id"]
       27 SETTABLEKS                       R4 R3 K11 ["branchPlaceId"]
       29 RETURN                           R3 1

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["tools"]
        3 GETTABLEKS                       R0 R0 K1 ["placeSession"]
        5 GETTABLEKS                       R0 R0 K2 ["closePlaceAsync"]
        7 LOADB                            R1 0
        8 LOADB                            R2 1
        9 CALL                             R0 2 0
       10 RETURN                           R0 0

PROTO_21:
        0 GETTABLEKS                       R3 R0 K0 ["branch_place_id"]
        2 FASTCALL2K                       ASSERT R3 K1 ; [+4]
        4 LOADK                            R4 K1 ["branch_place_id is required for close_branch"]
        5 GETIMPORT                        R2 K3 [assert]
        7 CALL                             R2 2 0
        8 GETTABLEKS                       R4 R1 K4 ["isClosing"]
       10 NOT                              R3 R4
       11 FASTCALL2K                       ASSERT R3 K5 ; [+4]
       13 LOADK                            R4 K5 ["close_branch is already closing this window. Wait for it to return."]
       14 GETIMPORT                        R2 K3 [assert]
       16 CALL                             R2 2 0
       17 GETTABLEKS                       R2 R1 K6 ["environment"]
       19 GETTABLEKS                       R3 R2 K7 ["getPlaceId"]
       21 CALL                             R3 0 1
       22 JUMPIFNOTEQKN                    R3 K8 [0] ; [+2]
       24 LOADB                            R5 0 +1
       25 LOADB                            R5 1
       26 FASTCALL2K                       ASSERT R5 K9 ; [+4]
       28 LOADK                            R6 K9 ["BranchService is unavailable here: the current place has no placeId. Branching requires a published Team Create place; templates, local files, and unpublished places are not supported."]
       29 GETIMPORT                        R4 K3 [assert]
       31 CALL                             R4 2 0
       32 GETTABLEKS                       R6 R0 K0 ["branch_place_id"]
       34 JUMPIFEQ                         R3 R6 ; [+2]
       36 LOADB                            R5 0 +1
       37 LOADB                            R5 1
       38 LOADK                            R6 K10 ["this Studio has place %* open, not branch %*; call close_branch with the studio_id of the branch's window (see list_roblox_studios)"]
       39 MOVE                             R8 R3
       40 GETTABLEKS                       R9 R0 K0 ["branch_place_id"]
       42 NAMECALL                         R6 R6 K11 ["format"]
       44 CALL                             R6 3 1
       45 FASTCALL2                        ASSERT R5 R6 ; [+3]
       47 GETIMPORT                        R4 K3 [assert]
       49 CALL                             R4 2 0
       50 GETTABLEKS                       R4 R2 K12 ["getBranchService"]
       52 CALL                             R4 0 1
       53 MOVE                             R6 R3
       54 LOADB                            R7 0
       55 NAMECALL                         R4 R4 K13 ["GetBranchesAsync"]
       57 CALL                             R4 3 1
       58 LOADB                            R6 0
       59 FASTCALL1                        TYPEOF R4 ; [+3]
       60 MOVE                             R8 R4
       61 GETIMPORT                        R7 K15 [typeof]
       63 CALL                             R7 1 1
       64 JUMPIFNOTEQKS                    R7 K16 ["table"] ; [+3]
       66 GETTABLEKS                       R6 R4 K17 ["isBranch"]
       68 LOADK                            R7 K18 ["close_branch only closes branch windows; place %* is not a branch"]
       69 MOVE                             R9 R3
       70 NAMECALL                         R7 R7 K11 ["format"]
       72 CALL                             R7 2 1
       73 FASTCALL2                        ASSERT R6 R7 ; [+3]
       75 GETIMPORT                        R5 K3 [assert]
       77 CALL                             R5 2 0
       78 LOADB                            R5 1
       79 SETTABLEKS                       R5 R1 K4 ["isClosing"]
       81 NEWCLOSURE                       R6 P0
       82 CAPTURE                          VAL R2
       83 FASTPCALL                        pcall 1 ; [+2]
       84 GETIMPORT                        R5 K20 [pcall]
       86 CALL                             R5 1 2
       87 LOADB                            R7 0
       88 SETTABLEKS                       R7 R1 K4 ["isClosing"]
       90 JUMPIF                           R5 ; [+18]
       91 GETIMPORT                        R7 K23 [string.find]
       93 FASTCALL1                        TOSTRING R6 ; [+3]
       94 MOVE                             R9 R6
       95 GETIMPORT                        R8 K25 [tostring]
       97 CALL                             R8 1 1
       98 LOADK                            R9 K26 ["SaveDialogPending"]
       99 LOADN                            R10 1
      100 LOADB                            R11 1
      101 CALL                             R7 4 1
      102 JUMPIFNOT                        R7 ; [+6]
      103 DUPTABLE                         R7 K30 [{["closing"] = "pending_user", ["branchPlaceId"]}]
      104 GETTABLEKS                       R8 R0 K0 ["branch_place_id"]
      106 SETTABLEKS                       R8 R7 K29 ["branchPlaceId"]
      108 RETURN                           R7 1
      109 FASTCALL2                        ASSERT R5 R6 ; [+5]
      111 MOVE                             R8 R5
      112 MOVE                             R9 R6
      113 GETIMPORT                        R7 K3 [assert]
      115 CALL                             R7 2 0
      116 DUPTABLE                         R7 K32 [{["closing"] = True, ["branchPlaceId"]}]
      117 GETTABLEKS                       R8 R0 K0 ["branch_place_id"]
      119 SETTABLEKS                       R8 R7 K29 ["branchPlaceId"]
      121 RETURN                           R7 1

PROTO_22:
        0 GETTABLEKS                       R3 R0 K0 ["place_id"]
        2 FASTCALL2K                       ASSERT R3 K1 ; [+4]
        4 LOADK                            R4 K1 ["place_id is required for replace_place"]
        5 GETIMPORT                        R2 K3 [assert]
        7 CALL                             R2 2 0
        8 GETTABLEKS                       R2 R1 K4 ["environment"]
       10 GETTABLEKS                       R2 R2 K5 ["tools"]
       12 GETTABLEKS                       R2 R2 K6 ["placeSession"]
       14 GETTABLEKS                       R3 R2 K7 ["replacePlaceAsync"]
       16 GETTABLEKS                       R4 R0 K0 ["place_id"]
       18 GETTABLEKS                       R5 R2 K8 ["getUniverseIdAsync"]
       20 GETTABLEKS                       R6 R0 K0 ["place_id"]
       22 CALL                             R5 1 -1
       23 CALL                             R3 -1 0
       24 DUPTABLE                         R3 K12 [{["replaced"] = True, ["placeId"]}]
       25 GETTABLEKS                       R4 R0 K0 ["place_id"]
       27 SETTABLEKS                       R4 R3 K11 ["placeId"]
       29 RETURN                           R3 1

PROTO_23:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["savePlace"]
        3 GETTABLEKS                       R3 R1 K1 ["environment"]
        5 NEWTABLE                         R4 0 0
        7 CALL                             R2 2 1
        8 GETTABLEKS                       R5 R2 K2 ["status"]
       10 JUMPIFNOTEQKS                    R5 K3 ["Failed"] ; [+2]
       12 LOADB                            R4 0 +1
       13 LOADB                            R4 1
       14 LOADK                            R5 K4 ["save_place failed: %*"]
       15 GETTABLEKS                       R7 R2 K5 ["message"]
       17 NAMECALL                         R5 R5 K6 ["format"]
       19 CALL                             R5 2 1
       20 FASTCALL2                        ASSERT R4 R5 ; [+3]
       22 GETIMPORT                        R3 K8 [assert]
       24 CALL                             R3 2 0
       25 DUPTABLE                         R3 K12 [{"saved", "status", "message", "placeId", "version"}]
       26 GETTABLEKS                       R5 R2 K2 ["status"]
       28 JUMPIFEQKS                       R5 K13 ["Saved"] ; [+2]
       30 LOADB                            R4 0 +1
       31 LOADB                            R4 1
       32 SETTABLEKS                       R4 R3 K9 ["saved"]
       34 GETTABLEKS                       R4 R2 K2 ["status"]
       36 SETTABLEKS                       R4 R3 K2 ["status"]
       38 GETTABLEKS                       R4 R2 K5 ["message"]
       40 SETTABLEKS                       R4 R3 K5 ["message"]
       42 GETTABLEKS                       R4 R1 K1 ["environment"]
       44 GETTABLEKS                       R4 R4 K14 ["getPlaceId"]
       46 CALL                             R4 0 1
       47 SETTABLEKS                       R4 R3 K10 ["placeId"]
       49 GETTABLEKS                       R4 R2 K11 ["version"]
       51 SETTABLEKS                       R4 R3 K11 ["version"]
       53 RETURN                           R3 1

PROTO_24:
        0 GETTABLEKS                       R2 R1 K0 ["conflicts"]
        2 CALL                             R2 0 1
        3 GETTABLEKS                       R2 R2 K1 ["list"]
        5 MOVE                             R3 R0
        6 CALL                             R2 1 -1
        7 RETURN                           R2 -1

PROTO_25:
        0 GETTABLEKS                       R2 R1 K0 ["conflicts"]
        2 CALL                             R2 0 1
        3 GETTABLEKS                       R2 R2 K1 ["details"]
        5 MOVE                             R3 R0
        6 CALL                             R2 1 -1
        7 RETURN                           R2 -1

PROTO_26:
        0 GETTABLEKS                       R2 R1 K0 ["conflicts"]
        2 CALL                             R2 0 1
        3 GETTABLEKS                       R2 R2 K1 ["resolve"]
        5 MOVE                             R3 R0
        6 CALL                             R2 1 -1
        7 RETURN                           R2 -1

PROTO_27:
        0 GETTABLEKS                       R2 R1 K0 ["conflicts"]
        2 CALL                             R2 0 1
        3 GETTABLEKS                       R2 R2 K1 ["complete"]
        5 CALL                             R2 0 -1
        6 RETURN                           R2 -1

PROTO_28:
        0 GETTABLEKS                       R2 R1 K0 ["conflicts"]
        2 CALL                             R2 0 1
        3 GETTABLEKS                       R2 R2 K1 ["cancel"]
        5 CALL                             R2 0 -1
        6 RETURN                           R2 -1

PROTO_29:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+13]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["new"]
        6 GETUPVAL                         R1 2
        7 GETTABLEKS                       R1 R1 K1 ["getBranchService"]
        9 CALL                             R1 0 1
       10 GETUPVAL                         R2 3
       11 GETIMPORT                        R3 K3 [typeof]
       13 CALL                             R0 3 1
       14 SETUPVAL                         R0 0
       15 GETUPVAL                         R0 0
       16 RETURN                           R0 1

PROTO_30:
        0 LOADNIL                          R1
        1 DUPTABLE                         R2 K4 [{[1], ["conflicts"], ["isClosing"] = False}]
        2 SETTABLEKS                       R0 R2 K0 ["environment"]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          REF R1
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 SETTABLEKS                       R3 R2 K1 ["conflicts"]
       11 CLOSEUPVALS                      R1
       12 RETURN                           R2 1

PROTO_31:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["unknown action \"%*\""]
        2 GETUPVAL                         R5 1
        3 GETTABLEKS                       R5 R5 K1 ["action"]
        5 FASTCALL1                        TOSTRING R5 ; [+2]
        6 GETIMPORT                        R4 K3 [tostring]
        8 CALL                             R4 1 1
        9 NAMECALL                         R2 R2 K4 ["format"]
       11 CALL                             R2 2 1
       12 FASTCALL2                        ASSERT R1 R2 ; [+3]
       14 GETIMPORT                        R0 K6 [assert]
       16 CALL                             R0 2 0
       17 GETUPVAL                         R0 0
       18 GETUPVAL                         R1 1
       19 GETUPVAL                         R2 2
       20 CALL                             R0 2 -1
       21 RETURN                           R0 -1

PROTO_32:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R4 R0 K0 ["action"]
        3 GETTABLE                         R2 R3 R4
        4 NEWCLOSURE                       R4 P0
        5 CAPTURE                          VAL R2
        6 CAPTURE                          VAL R0
        7 CAPTURE                          VAL R1
        8 FASTPCALL                        pcall 1 ; [+2]
        9 GETIMPORT                        R3 K2 [pcall]
       11 CALL                             R3 1 -1
       12 RETURN                           R3 -1

PROTO_33:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["replaceTokens"]
        3 MOVE                             R3 R0
        4 JUMPIFNOT                        R1 ; [+2]
        5 GETUPVAL                         R4 1
        6 JUMP                             ; [+1]
        7 GETUPVAL                         R4 2
        8 CALL                             R2 2 -1
        9 RETURN                           R2 -1

PROTO_34:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 GETUPVAL                         R4 1
        3 CALL                             R2 2 -1
        4 RETURN                           R2 -1

PROTO_35:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_36:
        0 GETTABLEKS                       R2 R0 K0 ["action"]
        2 JUMPIFNOTEQKS                    R2 K1 ["help"] ; [+30]
        4 GETUPVAL                         R2 0
        5 CALL                             R2 0 1
        6 GETUPVAL                         R4 1
        7 LOADK                            R5 K2 ["manage_branches reference: every action with its arguments and results, and how to finish a merge.\nActions:\n- help: this reference. No args.\n- get_branches: list branches for a place. Args: place_id (integer, optional; defaults to the current place), archived (boolean, optional; default false).\n- create_branch: create a new branch. Args: name (string), source_place_id (integer, optional; defaults to the current place), source_version_number (integer, optional). Omit source_version_number to branch from the latest content: for the current place in Team Create, the place is saved first, unsaved edits included, and the branch starts from that save; for any other place it is the latest published version. This is the usual choice. Pass source_version_number only to branch from a specific older version.\n- update_branch: set a branch's status, and optionally rename it. Args: branch_place_id (integer), status (Draft | ReadyToMerge | Merged | Archived; required, pass the current status to only rename), name (string, optional; omit to keep the current name).\n- archive_branch: archive a branch. Args: branch_place_id (integer).\n- restore_branch: restore a previously archived branch. Args: branch_place_id (integer).\n- start_merge: begin merging a branch into the current place. Args: branch_place_id (integer), ancestor_version (integer, from a branch's ancestorPlaceVersion), offset and limit (optional change-page controls). Waits for the merge to load, then returns the merge status, a bounded change page, and the first merge_conflicts page as conflictCount, conflicts, and conflictsHasMore. changeCount and the added/modified/removed/unknown counts cover the full merge; offset, limit, hasMore, and nextOffset describe the change page. Each change carries the identity, changeType (Add/Modify/Remove), and changed propertyNames when the merge diff exposes them.\n- merge_status: get the current merge status (None | Loading | Merging | Recovering), plus conflictCount while Merging.\n- merge_conflicts: page through the instances that still have undecided properties, ordered by id. Args: offset (optional, default 0), limit (optional, default 20, maximum 50). Returns status, conflictCount, offset, limit, hasMore, nextOffset, and conflicts. Each conflict is { id, path, className, changeType, conflicts, properties }; conflicts lists why the instance is in conflict as { type, property, attribute, related }, where type is DivergedProperty (both sides changed property, or attribute key of the attribute table), RemovedModifiedInstance (one side removed the instance and the other modified it), Cycle (the merged parents would form a loop), DanglingParent or DanglingReference (a parent or reference would point at an instance the merge removes), property is absent for the instance's own presence, and related lists the ids of the other instances in the same conflict; each property is { name, resolution, branch, main }, and resolution None means undecided. The attribute table (name \"Attributes\") lists its changed keys as attributes: [{ key, branch, main }] instead; a missing side means the attribute does not exist there. Each side is { text } capped at 200 characters; truncated = true with bytes (the full size) marks a value that was cut or omitted. valuesUnavailable, when present, says why values could not be read; names and resolutions are still listed.\n- conflict_details: one conflict in the same shape with values up to 16000 characters, e.g. a long script Source. Args: id.\n- resolve_conflicts: Args: resolutions (1 to 50 of { id, property, keep }; omit property to resolve every undecided property of that instance) or keep_all (\"branch\" | \"main\") to resolve every remaining conflict, at most 150 per call. keep \"branch\" takes the branch value, \"main\" keeps main's value, \"manual\" keeps whatever the place holds now (use after editing it by hand). A Team Create server that resolves whole instances refuses a resolution that names a property, with an error saying so: send it again without property, and the choice applies to every field of the instance. Each result's outcome is resolved, pending (sent, but the Team Create server has not confirmed it yet), or failed (with error). Returns the resolved, pending, and failed counts and remainingConflictCount; if the merge ended before the remaining conflicts could be read, remainingConflictCount is absent and note says why.\n- merge_changes: page through the current merge's changes, in the same shape as start_merge's change page, without changing the merge. Args: offset (optional, default 0), limit (optional, default and maximum 100).\n- complete_merge: finalize the merge. Refuses while conflicts remain. Waits for the server and returns completed and status.\n- cancel_merge: abandon the merge, restoring what it changed. Also ends a merge stuck Recovering after its recovery failed. Returns cancelled and status.\n- open_branch: open a branch in a NEW Studio window, leaving the current place open. Args: branch_place_id (integer). Each window is a separate Studio in list_roblox_studios; pass its studio_id to act on it.\n- close_branch: close the branch open in the targeted window and exit that Studio. Args: branch_place_id (integer; must be the place open in that window). Refuses a different or non-branch place, and fails with Studio's reason if Studio refuses. Call save_place first. Returns closing = true, after which that Studio disconnects from MCP, or closing = \"pending_user\" while a save dialog waits for the user.\n- replace_place: swap this window's place for another, saving the outgoing one in Team Create. Args: place_id (integer). Use to return to main after editing a branch, or when the user asks to switch places in this window.\n- save_place: save the current place without navigating away, as the save_place tool does. Returns saved, status, message, and version. No args.\n{WINDOW_ACTIONS_NOTE}\nIn a conflict, branch is the incoming branch's value and main is the place's value when the merge applied. A conflict whose changeType is Add or Remove and whose properties are empty is a whole-instance choice, resolved by id without property: keep \"branch\" takes the branch's add or removal, and keep \"main\" leaves the place as it was.\n\nTo finish a merge:\n1. Read the conflicts with merge_conflicts (or start_merge's first page). Use conflict_details for one conflict's full values.\n2. Decide. If the user's request already settles it (\"take everything from my branch\"), call resolve_conflicts with keep_all or resolutions directly. Otherwise {ASK} before resolving: one question per conflicting property (one question can cover conflicts that share a choice), with options like \"Keep main: <main text>\" and \"Take branch: <branch text>\" {OPTION_DETAIL}. For a whole-instance conflict, word the options like \"Keep main: <path> stays\" and \"Take branch: remove <path>\". Never guess.\n3. Call resolve_conflicts with the answers, then re-read merge_conflicts until conflictCount is 0.\n4. Call complete_merge, or cancel_merge to abandon the merge.\n\nReturns the branch/merge data as JSON. Requires Team Create / plugin permissions."]
        8 LOADB                            R6 0
        9 JUMPIFEQKNIL                     R1 ; [+7]
       11 GETTABLEKS                       R7 R1 K3 ["isThirdPartyRequest"]
       13 JUMPIFEQKB                       R7 TRUE ; [+2]
       15 LOADB                            R6 0 +1
       16 LOADB                            R6 1
       17 CALL                             R4 2 -1
       18 NAMECALL                         R2 R2 K4 ["addText"]
       20 CALL                             R2 -1 1
       21 DUPTABLE                         R4 K7 [{[1], ["success"] = True}]
       22 GETTABLEKS                       R5 R0 K0 ["action"]
       24 SETTABLEKS                       R5 R4 K0 ["action"]
       26 NAMECALL                         R2 R2 K8 ["setStructuredContent"]
       28 CALL                             R2 2 1
       29 NAMECALL                         R2 R2 K9 ["build"]
       31 CALL                             R2 1 -1
       32 RETURN                           R2 -1
       33 GETUPVAL                         R3 2
       34 GETTABLEKS                       R4 R0 K0 ["action"]
       36 GETTABLE                         R2 R3 R4
       37 JUMPIFNOT                        R2 ; [+31]
       38 JUMPIFNOT                        R1 ; [+3]
       39 GETTABLEKS                       R2 R1 K3 ["isThirdPartyRequest"]
       41 JUMPIF                           R2 ; [+27]
       42 GETUPVAL                         R2 0
       43 CALL                             R2 0 1
       44 LOADK                            R4 K10 ["%* opens, closes, or replaces a Studio place window, which is not supported in the Studio Assistant. Tell the user this action needs to be called from an external agent connected via MCP. That is the only alternative to offer: don't suggest opening, closing, or switching places another way (Studio UI, menus, or doing it by hand)."]
       45 GETTABLEKS                       R6 R0 K0 ["action"]
       47 NAMECALL                         R4 R4 K11 ["format"]
       49 CALL                             R4 2 1
       50 NAMECALL                         R2 R2 K4 ["addText"]
       52 CALL                             R2 2 1
       53 DUPTABLE                         R4 K14 [{[1], ["success"] = False, ["unsupportedInAssistant"] = True}]
       54 GETTABLEKS                       R5 R0 K0 ["action"]
       56 SETTABLEKS                       R5 R4 K0 ["action"]
       58 NAMECALL                         R2 R2 K8 ["setStructuredContent"]
       60 CALL                             R2 2 1
       61 LOADB                            R4 1
       62 NAMECALL                         R2 R2 K15 ["setError"]
       64 CALL                             R2 2 1
       65 NAMECALL                         R2 R2 K9 ["build"]
       67 CALL                             R2 1 -1
       68 RETURN                           R2 -1
       69 GETUPVAL                         R2 3
       70 GETUPVAL                         R4 4
       71 GETTABLEKS                       R4 R4 K16 ["FOCUSED"]
       73 MOVE                             R5 R0
       74 NAMECALL                         R2 R2 K17 ["InvokeAsync"]
       76 CALL                             R2 3 2
       77 JUMPIF                           R2 ; [+36]
       78 GETUPVAL                         R4 0
       79 CALL                             R4 0 1
       80 LOADK                            R6 K18 ["BranchService %* failed: %*"]
       81 GETTABLEKS                       R9 R0 K0 ["action"]
       83 FASTCALL1                        TOSTRING R9 ; [+2]
       84 GETIMPORT                        R8 K20 [tostring]
       86 CALL                             R8 1 1
       87 FASTCALL1                        TOSTRING R3 ; [+3]
       88 MOVE                             R10 R3
       89 GETIMPORT                        R9 K20 [tostring]
       91 CALL                             R9 1 1
       92 NAMECALL                         R6 R6 K11 ["format"]
       94 CALL                             R6 3 1
       95 NAMECALL                         R4 R4 K4 ["addText"]
       97 CALL                             R4 2 1
       98 DUPTABLE                         R6 K21 [{[1], ["success"] = False}]
       99 GETTABLEKS                       R7 R0 K0 ["action"]
      101 SETTABLEKS                       R7 R6 K0 ["action"]
      103 NAMECALL                         R4 R4 K8 ["setStructuredContent"]
      105 CALL                             R4 2 1
      106 LOADB                            R6 1
      107 NAMECALL                         R4 R4 K15 ["setError"]
      109 CALL                             R4 2 1
      110 NAMECALL                         R4 R4 K9 ["build"]
      112 CALL                             R4 1 -1
      113 RETURN                           R4 -1
      114 GETUPVAL                         R5 5
      115 GETTABLEKS                       R5 R5 K22 ["JSONEncode"]
      117 GETUPVAL                         R6 5
      118 MOVE                             R7 R3
      119 FASTPCALL                        pcall 3 ; [+2]
      120 GETIMPORT                        R4 K24 [pcall]
      122 CALL                             R4 3 2
      123 JUMPIF                           R4 ; [+36]
      124 GETUPVAL                         R6 0
      125 CALL                             R6 0 1
      126 LOADK                            R8 K25 ["BranchService %* ran, but its result could not be encoded as JSON: %*. Do not assume it failed: re-read the state (get_branches or merge_status) before retrying."]
      127 GETTABLEKS                       R11 R0 K0 ["action"]
      129 FASTCALL1                        TOSTRING R11 ; [+2]
      130 GETIMPORT                        R10 K20 [tostring]
      132 CALL                             R10 1 1
      133 FASTCALL1                        TOSTRING R5 ; [+3]
      134 MOVE                             R12 R5
      135 GETIMPORT                        R11 K20 [tostring]
      137 CALL                             R11 1 1
      138 NAMECALL                         R8 R8 K11 ["format"]
      140 CALL                             R8 3 1
      141 NAMECALL                         R6 R6 K4 ["addText"]
      143 CALL                             R6 2 1
      144 DUPTABLE                         R8 K21 [{[1], ["success"] = False}]
      145 GETTABLEKS                       R9 R0 K0 ["action"]
      147 SETTABLEKS                       R9 R8 K0 ["action"]
      149 NAMECALL                         R6 R6 K8 ["setStructuredContent"]
      151 CALL                             R6 2 1
      152 LOADB                            R8 1
      153 NAMECALL                         R6 R6 K15 ["setError"]
      155 CALL                             R6 2 1
      156 NAMECALL                         R6 R6 K9 ["build"]
      158 CALL                             R6 1 -1
      159 RETURN                           R6 -1
      160 GETUPVAL                         R6 0
      161 CALL                             R6 0 1
      162 MOVE                             R8 R5
      163 NAMECALL                         R6 R6 K4 ["addText"]
      165 CALL                             R6 2 1
      166 DUPTABLE                         R8 K7 [{[1], ["success"] = True}]
      167 GETTABLEKS                       R9 R0 K0 ["action"]
      169 SETTABLEKS                       R9 R8 K0 ["action"]
      171 NAMECALL                         R6 R6 K8 ["setStructuredContent"]
      173 CALL                             R6 2 1
      174 NAMECALL                         R6 R6 K9 ["build"]
      176 CALL                             R6 1 -1
      177 RETURN                           R6 -1

PROTO_37:
        0 LOADK                            R0 K0 ["List Team Create branches for a place (defaults to the current place)"]
        1 RETURN                           R0 1

PROTO_38:
        0 DUPTABLE                         R1 K2 [{"name", "arguments"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K3 ["BranchService"]
        4 SETTABLEKS                       R2 R1 K0 ["name"]
        6 GETUPVAL                         R2 1
        7 SETTABLEKS                       R2 R1 K1 ["arguments"]
        9 RETURN                           R1 1

PROTO_39:
        0 ORK                              R1 R0 K0 [""]
        1 LOADK                            R3 K1 ["%s"]
        2 LOADK                            R4 K0 [""]
        3 NAMECALL                         R1 R1 K2 ["gsub"]
        5 CALL                             R1 3 1
        6 DUPTABLE                         R2 K7 [{["action"] = "get_branches", ["archived"] = False}]
        7 FASTCALL1                        TONUMBER R1 ; [+3]
        8 MOVE                             R4 R1
        9 GETIMPORT                        R3 K9 [tonumber]
       11 CALL                             R3 1 1
       12 JUMPIFNOT                        R3 ; [+2]
       13 SETTABLEKS                       R3 R2 K10 ["place_id"]
       15 NEWCLOSURE                       R4 P0
       16 CAPTURE                          UPVAL U0
       17 CAPTURE                          VAL R2
       18 NEWTABLE                         R5 0 1
       20 MOVE                             R6 R4
       21 SETLIST                          R5 R6 1 [1]
       23 RETURN                           R5 1

PROTO_40:
        0 LOADK                            R0 K0 ["Show merge status, conflicts, or changes (defaults to status)"]
        1 RETURN                           R0 1

PROTO_41:
        0 DUPTABLE                         R1 K2 [{"name", "arguments"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K3 ["BranchService"]
        4 SETTABLEKS                       R2 R1 K0 ["name"]
        6 DUPTABLE                         R2 K5 [{"action"}]
        7 GETUPVAL                         R5 1
        8 GETUPVAL                         R6 2
        9 GETTABLE                         R4 R5 R6
       10 ORK                              R3 R4 K6 ["merge_status"]
       11 SETTABLEKS                       R3 R2 K4 ["action"]
       13 SETTABLEKS                       R2 R1 K1 ["arguments"]
       15 RETURN                           R1 1

PROTO_42:
        0 ORK                              R2 R0 K0 [""]
        1 LOADK                            R4 K1 ["^%s*(%S*)"]
        2 NAMECALL                         R2 R2 K2 ["match"]
        4 CALL                             R2 2 1
        5 ORK                              R1 R2 K0 [""]
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          UPVAL U0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          VAL R1
       10 NEWTABLE                         R3 0 1
       12 MOVE                             R4 R2
       13 SETLIST                          R3 R4 1 [1]
       15 RETURN                           R3 1

PROTO_43:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Manage Roblox place branches in Team Create via BranchService: fork a place, work on the branch in isolation, then merge it back. Call action \"help\" for every action's arguments and results and the full conflict-resolution workflow.\n\nActions:\n- help: full reference for this tool.\n- get_branches: list a place's branches (defaults to the current place).\n- create_branch: create a branch. Omit source_version_number to save the current place and branch from that save.\n- update_branch: set a branch's status, and optionally rename it.\n- archive_branch / restore_branch: archive a branch, or bring an archived one back as Draft.\n- open_branch: open a branch in a NEW Studio window (a separate Studio in list_roblox_studios; pass its studio_id to act on it).\n- close_branch: close the targeted branch window and exit that Studio. Call save_place first.\n- replace_place: swap this window to another place, saving the outgoing one.\n- save_place: save the current place without navigating away.\n{WINDOW_ACTIONS_NOTE}\n- start_merge: merge a branch into the current place; returns the changes and the first conflicts.\n- merge_status / merge_changes / merge_conflicts / conflict_details: read the current merge.\n- resolve_conflicts: decide conflicts (keep branch, main, or manual).\n- complete_merge / cancel_merge: finish the merge (refuses while conflicts remain) or abandon it.\n\nNever guess a conflict: unless the user's request already settles it, {ASK} before resolve_conflicts. Returns JSON. Requires Team Create / plugin permissions."]
        2 LOADB                            R3 0
        3 JUMPIFEQKNIL                     R0 ; [+4]
        5 GETTABLEKS                       R4 R0 K1 ["internal"]
        7 NOT                              R3 R4
        8 CALL                             R1 2 -1
        9 RETURN                           R1 -1

PROTO_44:
        0 GETTABLEKS                       R1 R0 K0 ["net"]
        2 GETTABLEKS                       R2 R0 K1 ["destroying"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["invoke"]
        7 MOVE                             R4 R1
        8 LOADK                            R5 K3 ["BranchServiceTool.run"]
        9 CALL                             R3 2 1
       10 DUPTABLE                         R6 K6 [{["unreachableTimeout"] = 120}]
       11 NAMECALL                         R4 R3 K7 ["WithConfig"]
       13 CALL                             R4 2 1
       14 GETUPVAL                         R5 1
       15 GETTABLEKS                       R5 R5 K8 ["new"]
       17 CALL                             R5 0 1
       18 NAMECALL                         R6 R1 K9 ["GetIdentity"]
       20 CALL                             R6 1 1
       21 GETUPVAL                         R7 2
       22 GETTABLEKS                       R7 R7 K10 ["Identity"]
       24 GETTABLEKS                       R7 R7 K11 ["Standalone"]
       26 JUMPIFEQ                         R6 R7 ; [+24]
       28 GETTABLEKS                       R7 R0 K12 ["environment"]
       30 LOADNIL                          R8
       31 DUPTABLE                         R6 K16 [{["environment"], ["conflicts"], ["isClosing"] = False}]
       32 SETTABLEKS                       R7 R6 K12 ["environment"]
       34 NEWCLOSURE                       R9 P0
       35 CAPTURE                          REF R8
       36 CAPTURE                          UPVAL U3
       37 CAPTURE                          VAL R7
       38 CAPTURE                          UPVAL U4
       39 SETTABLEKS                       R9 R6 K13 ["conflicts"]
       41 CLOSEUPVALS                      R8
       42 NEWCLOSURE                       R11 P1
       43 CAPTURE                          UPVAL U5
       44 CAPTURE                          VAL R6
       45 NAMECALL                         R9 R3 K17 ["Connect"]
       47 CALL                             R9 2 -1
       48 NAMECALL                         R7 R5 K18 ["Add"]
       50 CALL                             R7 -1 0
       51 NEWCLOSURE                       R8 P2
       52 CAPTURE                          VAL R5
       53 NAMECALL                         R6 R2 K19 ["Once"]
       55 CALL                             R6 2 0
       56 NEWCLOSURE                       R6 P3
       57 CAPTURE                          UPVAL U6
       58 CAPTURE                          UPVAL U7
       59 CAPTURE                          UPVAL U8
       60 CAPTURE                          VAL R4
       61 CAPTURE                          UPVAL U2
       62 CAPTURE                          UPVAL U9
       63 GETUPVAL                         R7 10
       64 GETTABLEKS                       R7 R7 K20 ["define"]
       66 CALL                             R7 0 1
       67 GETUPVAL                         R9 11
       68 GETTABLEKS                       R9 R9 K21 ["BranchService"]
       70 NAMECALL                         R7 R7 K22 ["setName"]
       72 CALL                             R7 2 1
       73 GETUPVAL                         R9 7
       74 LOADK                            R10 K23 ["Manage Roblox place branches in Team Create via BranchService: fork a place, work on the branch in isolation, then merge it back. Call action \"help\" for every action's arguments and results and the full conflict-resolution workflow.\n\nActions:\n- help: full reference for this tool.\n- get_branches: list a place's branches (defaults to the current place).\n- create_branch: create a branch. Omit source_version_number to save the current place and branch from that save.\n- update_branch: set a branch's status, and optionally rename it.\n- archive_branch / restore_branch: archive a branch, or bring an archived one back as Draft.\n- open_branch: open a branch in a NEW Studio window (a separate Studio in list_roblox_studios; pass its studio_id to act on it).\n- close_branch: close the targeted branch window and exit that Studio. Call save_place first.\n- replace_place: swap this window to another place, saving the outgoing one.\n- save_place: save the current place without navigating away.\n{WINDOW_ACTIONS_NOTE}\n- start_merge: merge a branch into the current place; returns the changes and the first conflicts.\n- merge_status / merge_changes / merge_conflicts / conflict_details: read the current merge.\n- resolve_conflicts: decide conflicts (keep branch, main, or manual).\n- complete_merge / cancel_merge: finish the merge (refuses while conflicts remain) or abandon it.\n\nNever guess a conflict: unless the user's request already settles it, {ASK} before resolve_conflicts. Returns JSON. Requires Team Create / plugin permissions."]
       75 LOADB                            R11 0
       76 CALL                             R9 2 -1
       77 NAMECALL                         R7 R7 K24 ["setDescription"]
       79 CALL                             R7 -1 1
       80 LOADK                            R9 K25 ["action"]
       81 DUPTABLE                         R10 K31 [{["type"] = "string", ["enum"], ["description"] = "Which BranchService operation to perform. Call help for each action's arguments and results."}]
       82 NEWTABLE                         R11 0 18
       84 LOADK                            R12 K32 ["help"]
       85 LOADK                            R13 K33 ["get_branches"]
       86 LOADK                            R14 K34 ["create_branch"]
       87 LOADK                            R15 K35 ["update_branch"]
       88 LOADK                            R16 K36 ["archive_branch"]
       89 LOADK                            R17 K37 ["restore_branch"]
       90 LOADK                            R18 K38 ["start_merge"]
       91 LOADK                            R19 K39 ["merge_status"]
       92 LOADK                            R20 K40 ["merge_conflicts"]
       93 LOADK                            R21 K41 ["conflict_details"]
       94 LOADK                            R22 K42 ["resolve_conflicts"]
       95 LOADK                            R23 K43 ["merge_changes"]
       96 LOADK                            R24 K44 ["complete_merge"]
       97 LOADK                            R25 K45 ["cancel_merge"]
       98 LOADK                            R26 K46 ["open_branch"]
       99 LOADK                            R27 K47 ["close_branch"]
      100 SETLIST                          R11 R12 16 [1]
      102 LOADK                            R12 K48 ["replace_place"]
      103 LOADK                            R13 K49 ["save_place"]
      104 SETLIST                          R11 R12 2 [17]
      106 SETTABLEKS                       R11 R10 K28 ["enum"]
      108 NAMECALL                         R7 R7 K50 ["addArgument"]
      110 CALL                             R7 3 1
      111 LOADK                            R9 K51 ["place_id"]
      112 DUPTABLE                         R10 K54 [{["type"] = "integer", ["description"] = "get_branches: the placeId to list branches for. Omit to use the current place."}]
      113 NAMECALL                         R7 R7 K55 ["addOptionalArgument"]
      115 CALL                             R7 3 1
      116 LOADK                            R9 K56 ["archived"]
      117 DUPTABLE                         R10 K59 [{["type"] = "boolean", ["description"] = "get_branches: if true, list archived branches instead of active ones. Default false."}]
      118 NAMECALL                         R7 R7 K55 ["addOptionalArgument"]
      120 CALL                             R7 3 1
      121 LOADK                            R9 K60 ["source_place_id"]
      122 DUPTABLE                         R10 K62 [{["type"] = "integer", ["description"] = "create_branch: the placeId to branch from. Omit to use the current place."}]
      123 NAMECALL                         R7 R7 K55 ["addOptionalArgument"]
      125 CALL                             R7 3 1
      126 LOADK                            R9 K63 ["source_version_number"]
      127 DUPTABLE                         R10 K65 [{["type"] = "integer", ["description"] = "create_branch: a specific version of the source place to branch from. Omit to branch from the latest content (the current place is saved first in Team Create)."}]
      128 NAMECALL                         R7 R7 K55 ["addOptionalArgument"]
      130 CALL                             R7 3 1
      131 LOADK                            R9 K66 ["branch_place_id"]
      132 DUPTABLE                         R10 K68 [{["type"] = "integer", ["description"] = "update_branch / archive_branch / restore_branch / start_merge / open_branch / close_branch: the placeId of the branch to operate on (for start_merge, the branch to merge in; for close_branch, the branch open in the targeted window)."}]
      133 NAMECALL                         R7 R7 K55 ["addOptionalArgument"]
      135 CALL                             R7 3 1
      136 LOADK                            R9 K69 ["ancestor_version"]
      137 DUPTABLE                         R10 K71 [{["type"] = "integer", ["description"] = "start_merge: the branch's ancestor place version (a branch's ancestorPlaceVersion from get_branches)."}]
      138 NAMECALL                         R7 R7 K55 ["addOptionalArgument"]
      140 CALL                             R7 3 1
      141 LOADK                            R9 K72 ["offset"]
      142 DUPTABLE                         R10 K74 [{["type"] = "integer", ["description"] = "start_merge or merge_changes: zero-based change offset. merge_conflicts: zero-based conflict offset. Default 0."}]
      143 NAMECALL                         R7 R7 K55 ["addOptionalArgument"]
      145 CALL                             R7 3 1
      146 LOADK                            R9 K75 ["limit"]
      147 DUPTABLE                         R10 K77 [{["type"] = "integer", ["description"] = "start_merge or merge_changes: number of changes to return, default and maximum 100. merge_conflicts: number of conflicts to return, default 20, maximum 50."}]
      148 NAMECALL                         R7 R7 K55 ["addOptionalArgument"]
      150 CALL                             R7 3 1
      151 LOADK                            R9 K78 ["id"]
      152 DUPTABLE                         R10 K80 [{["type"] = "string", ["description"] = "conflict_details: a conflict id from merge_conflicts."}]
      153 NAMECALL                         R7 R7 K55 ["addOptionalArgument"]
      155 CALL                             R7 3 1
      156 LOADK                            R9 K81 ["resolutions"]
      157 DUPTABLE                         R10 K85 [{["type"] = "array", ["description"] = "resolve_conflicts: 1 to 50 decisions. Pass this or keep_all.", ["items"]}]
      158 DUPTABLE                         R11 K89 [{["type"] = "object", ["properties"], ["required"]}]
      159 DUPTABLE                         R12 K92 [{"id", "property", "keep"}]
      160 DUPTABLE                         R13 K94 [{["type"] = "string", ["description"] = "A conflict id from merge_conflicts."}]
      161 SETTABLEKS                       R13 R12 K78 ["id"]
      163 DUPTABLE                         R13 K96 [{["type"] = "string", ["description"] = "The property name from the conflict. Omit to resolve every undecided property of the instance."}]
      164 SETTABLEKS                       R13 R12 K90 ["property"]
      166 DUPTABLE                         R13 K98 [{["type"] = "string", ["enum"], ["description"] = "branch takes the branch value, main keeps main's value, manual keeps the place's current value."}]
      167 NEWTABLE                         R14 0 3
      169 LOADK                            R15 K99 ["branch"]
      170 LOADK                            R16 K100 ["main"]
      171 LOADK                            R17 K101 ["manual"]
      172 SETLIST                          R14 R15 3 [1]
      174 SETTABLEKS                       R14 R13 K28 ["enum"]
      176 SETTABLEKS                       R13 R12 K91 ["keep"]
      178 SETTABLEKS                       R12 R11 K87 ["properties"]
      180 NEWTABLE                         R12 0 2
      182 LOADK                            R13 K78 ["id"]
      183 LOADK                            R14 K91 ["keep"]
      184 SETLIST                          R12 R13 2 [1]
      186 SETTABLEKS                       R12 R11 K88 ["required"]
      188 SETTABLEKS                       R11 R10 K84 ["items"]
      190 NAMECALL                         R7 R7 K55 ["addOptionalArgument"]
      192 CALL                             R7 3 1
      193 LOADK                            R9 K102 ["keep_all"]
      194 DUPTABLE                         R10 K104 [{["type"] = "string", ["enum"], ["description"] = "resolve_conflicts: resolve every remaining conflict with this side, at most 150 per call. Pass this or resolutions."}]
      195 NEWTABLE                         R11 0 2
      197 LOADK                            R12 K99 ["branch"]
      198 LOADK                            R13 K100 ["main"]
      199 SETLIST                          R11 R12 2 [1]
      201 SETTABLEKS                       R11 R10 K28 ["enum"]
      203 NAMECALL                         R7 R7 K55 ["addOptionalArgument"]
      205 CALL                             R7 3 1
      206 LOADK                            R9 K105 ["name"]
      207 DUPTABLE                         R10 K107 [{["type"] = "string", ["description"] = "create_branch (required): the new branch's display name. update_branch (optional): a new name to rename the branch; if omitted, the branch's current name is preserved."}]
      208 NAMECALL                         R7 R7 K55 ["addOptionalArgument"]
      210 CALL                             R7 3 1
      211 LOADK                            R9 K108 ["status"]
      212 DUPTABLE                         R10 K110 [{["type"] = "string", ["enum"], ["description"] = "update_branch: the new BranchStatus for the branch."}]
      213 NEWTABLE                         R11 0 4
      215 LOADK                            R12 K111 ["Draft"]
      216 LOADK                            R13 K112 ["ReadyToMerge"]
      217 LOADK                            R14 K113 ["Merged"]
      218 LOADK                            R15 K114 ["Archived"]
      219 SETLIST                          R11 R12 4 [1]
      221 SETTABLEKS                       R11 R10 K28 ["enum"]
      223 NAMECALL                         R7 R7 K55 ["addOptionalArgument"]
      225 CALL                             R7 3 1
      226 LOADK                            R9 K115 ["Manage Place Branches"]
      227 NAMECALL                         R7 R7 K116 ["setTitle"]
      229 CALL                             R7 2 1
      230 DUPTABLE                         R9 K123 [{["title"] = "Manage Place Branches", ["readOnlyHint"] = False, ["destructiveHint"] = True, ["idempotentHint"] = False, ["openWorldHint"] = True}]
      231 NAMECALL                         R7 R7 K124 ["setAnnotations"]
      233 CALL                             R7 2 1
      234 MOVE                             R9 R6
      235 NAMECALL                         R7 R7 K125 ["setHandler"]
      237 CALL                             R7 2 1
      238 NAMECALL                         R7 R7 K126 ["build"]
      240 CALL                             R7 1 1
      241 DUPTABLE                         R8 K132 [{["command"] = "branches", ["continueWithLLM"] = True, ["getDescription"], ["runToolChain"]}]
      242 DUPCLOSURE                       R9 K133 [PROTO_37]
      243 SETTABLEKS                       R9 R8 K130 ["getDescription"]
      245 DUPCLOSURE                       R9 K134 [PROTO_39]
      246 CAPTURE                          UPVAL U11
      247 SETTABLEKS                       R9 R8 K131 ["runToolChain"]
      249 NEWTABLE                         R9 4 0
      251 LOADK                            R10 K39 ["merge_status"]
      252 SETTABLEKS                       R10 R9 K135 [""]
      254 LOADK                            R10 K39 ["merge_status"]
      255 SETTABLEKS                       R10 R9 K108 ["status"]
      257 LOADK                            R10 K40 ["merge_conflicts"]
      258 SETTABLEKS                       R10 R9 K13 ["conflicts"]
      260 LOADK                            R10 K43 ["merge_changes"]
      261 SETTABLEKS                       R10 R9 K136 ["changes"]
      263 DUPTABLE                         R10 K138 [{["command"] = "merge", ["continueWithLLM"] = True, ["getDescription"], ["runToolChain"]}]
      264 DUPCLOSURE                       R11 K139 [PROTO_40]
      265 SETTABLEKS                       R11 R10 K130 ["getDescription"]
      267 NEWCLOSURE                       R11 P7
      268 CAPTURE                          UPVAL U11
      269 CAPTURE                          VAL R9
      270 SETTABLEKS                       R11 R10 K131 ["runToolChain"]
      272 DUPTABLE                         R11 K142 [{"definition", "getDescription", "slashCommands"}]
      273 SETTABLEKS                       R7 R11 K140 ["definition"]
      275 DUPCLOSURE                       R12 K143 [PROTO_43]
      276 CAPTURE                          UPVAL U7
      277 SETTABLEKS                       R12 R11 K130 ["getDescription"]
      279 NEWTABLE                         R12 0 2
      281 MOVE                             R13 R8
      282 MOVE                             R14 R10
      283 SETLIST                          R12 R13 2 [1]
      285 SETTABLEKS                       R12 R11 K141 ["slashCommands"]
      287 RETURN                           R11 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["HttpService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Parent"]
       17 GETTABLEKS                       R3 R3 K11 ["Bin"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R0 K10 ["Parent"]
       24 GETTABLEKS                       R4 R4 K12 ["DMNetworking"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R0 K13 ["Guest"]
       31 GETTABLEKS                       R5 R5 K14 ["Environment"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETIMPORT                        R6 K1 [script]
       38 GETTABLEKS                       R6 R6 K15 ["MergeConflicts"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K9 [require]
       43 GETTABLEKS                       R7 R0 K10 ["Parent"]
       45 GETTABLEKS                       R7 R7 K16 ["ModelContextProtocol"]
       47 CALL                             R6 1 1
       48 GETIMPORT                        R7 K9 [require]
       50 GETTABLEKS                       R8 R0 K17 ["Actions"]
       52 GETTABLEKS                       R8 R8 K18 ["PlaceSaveActions"]
       54 CALL                             R7 1 1
       55 GETIMPORT                        R8 K9 [require]
       57 GETTABLEKS                       R9 R0 K19 ["Tools"]
       59 GETTABLEKS                       R9 R9 K20 ["ToolTypes"]
       61 CALL                             R8 1 1
       62 GETTABLEKS                       R9 R3 K21 ["Remote"]
       64 GETTABLEKS                       R10 R6 K22 ["Util"]
       66 GETTABLEKS                       R10 R10 K23 ["ToolBuilder"]
       68 GETTABLEKS                       R11 R6 K22 ["Util"]
       70 GETTABLEKS                       R11 R11 K24 ["ToolResult"]
       72 GETTABLEKS                       R12 R8 K25 ["ToolNames"]
       74 DUPTABLE                         R13 K31 [{["Draft"] = True, ["ReadyToMerge"] = True, ["Merged"] = True, ["Archived"] = True}]
       75 DUPTABLE                         R14 K34 [{"wait", "clock"}]
       76 GETIMPORT                        R15 K36 [task.wait]
       78 SETTABLEKS                       R15 R14 K32 ["wait"]
       80 GETIMPORT                        R15 K38 [os.clock]
       82 SETTABLEKS                       R15 R14 K33 ["clock"]
       84 DUPCLOSURE                       R15 K39 [PROTO_0]
       85 DUPCLOSURE                       R16 K40 [PROTO_2]
       86 DUPCLOSURE                       R17 K41 [PROTO_3]
       87 DUPCLOSURE                       R18 K42 [PROTO_4]
       88 DUPCLOSURE                       R19 K43 [PROTO_5]
       89 DUPCLOSURE                       R20 K44 [PROTO_7]
       90 DUPCLOSURE                       R21 K45 [PROTO_8]
       91 DUPCLOSURE                       R22 K46 [PROTO_9]
       92 DUPCLOSURE                       R23 K47 [PROTO_10]
       93 CAPTURE                          VAL R13
       94 CAPTURE                          VAL R18
       95 DUPCLOSURE                       R24 K48 [PROTO_11]
       96 DUPCLOSURE                       R25 K49 [PROTO_12]
       97 DUPCLOSURE                       R26 K50 [PROTO_13]
       98 CAPTURE                          VAL R20
       99 DUPCLOSURE                       R27 K51 [PROTO_16]
      100 CAPTURE                          VAL R26
      101 DUPCLOSURE                       R28 K52 [PROTO_17]
      102 DUPCLOSURE                       R29 K53 [PROTO_18]
      103 CAPTURE                          VAL R20
      104 DUPCLOSURE                       R30 K54 [PROTO_19]
      105 DUPCLOSURE                       R31 K55 [PROTO_21]
      106 DUPCLOSURE                       R32 K56 [PROTO_22]
      107 DUPCLOSURE                       R33 K57 [PROTO_23]
      108 CAPTURE                          VAL R7
      109 DUPTABLE                         R34 K75 [{"get_branches", "create_branch", "update_branch", "archive_branch", "restore_branch", "start_merge", "merge_status", "merge_conflicts", "conflict_details", "resolve_conflicts", "merge_changes", "complete_merge", "cancel_merge", "open_branch", "close_branch", "replace_place", "save_place"}]
      110 SETTABLEKS                       R21 R34 K58 ["get_branches"]
      112 SETTABLEKS                       R22 R34 K59 ["create_branch"]
      114 SETTABLEKS                       R23 R34 K60 ["update_branch"]
      116 SETTABLEKS                       R24 R34 K61 ["archive_branch"]
      118 SETTABLEKS                       R25 R34 K62 ["restore_branch"]
      120 SETTABLEKS                       R27 R34 K63 ["start_merge"]
      122 SETTABLEKS                       R28 R34 K64 ["merge_status"]
      124 DUPCLOSURE                       R35 K76 [PROTO_24]
      125 SETTABLEKS                       R35 R34 K65 ["merge_conflicts"]
      127 DUPCLOSURE                       R35 K77 [PROTO_25]
      128 SETTABLEKS                       R35 R34 K66 ["conflict_details"]
      130 DUPCLOSURE                       R35 K78 [PROTO_26]
      131 SETTABLEKS                       R35 R34 K67 ["resolve_conflicts"]
      133 SETTABLEKS                       R29 R34 K68 ["merge_changes"]
      135 DUPCLOSURE                       R35 K79 [PROTO_27]
      136 SETTABLEKS                       R35 R34 K69 ["complete_merge"]
      138 DUPCLOSURE                       R35 K80 [PROTO_28]
      139 SETTABLEKS                       R35 R34 K70 ["cancel_merge"]
      141 SETTABLEKS                       R30 R34 K71 ["open_branch"]
      143 SETTABLEKS                       R31 R34 K72 ["close_branch"]
      145 SETTABLEKS                       R32 R34 K73 ["replace_place"]
      147 SETTABLEKS                       R33 R34 K74 ["save_place"]
      149 DUPCLOSURE                       R35 K81 [PROTO_30]
      150 CAPTURE                          VAL R5
      151 CAPTURE                          VAL R14
      152 DUPCLOSURE                       R36 K82 [PROTO_32]
      153 CAPTURE                          VAL R34
      154 DUPTABLE                         R37 K83 [{["open_branch"] = True, ["close_branch"] = True, ["replace_place"] = True}]
      155 DUPTABLE                         R38 K89 [{["ASK"], ["OPTION_DETAIL"] = "whose clarificationText names the instance path and property", ["WINDOW_ACTIONS_NOTE"] = "\nopen_branch, close_branch, and replace_place work only from external agents via MCP, not from the Studio Assistant: tell the user to run them from an external agent, and don't suggest another way to open, close, or switch places.\n"}]
      156 LOADK                            R39 K90 ["ask with %*"]
      157 GETTABLEKS                       R41 R12 K91 ["QuestionAnswer"]
      159 NAMECALL                         R39 R39 K92 ["format"]
      161 CALL                             R39 2 1
      162 SETTABLEKS                       R39 R38 K84 ["ASK"]
      164 DUPTABLE                         R39 K96 [{["ASK"] = "ask the user", ["OPTION_DETAIL"] = "that name the instance path and property", ["WINDOW_ACTIONS_NOTE"] = ""}]
      165 DUPCLOSURE                       R40 K97 [PROTO_33]
      166 CAPTURE                          VAL R12
      167 CAPTURE                          VAL R39
      168 CAPTURE                          VAL R38
      169 DUPCLOSURE                       R41 K98 [PROTO_44]
      170 CAPTURE                          VAL R9
      171 CAPTURE                          VAL R2
      172 CAPTURE                          VAL R3
      173 CAPTURE                          VAL R5
      174 CAPTURE                          VAL R14
      175 CAPTURE                          VAL R36
      176 CAPTURE                          VAL R11
      177 CAPTURE                          VAL R40
      178 CAPTURE                          VAL R37
      179 CAPTURE                          VAL R1
      180 CAPTURE                          VAL R10
      181 CAPTURE                          VAL R12
      182 RETURN                           R41 1
