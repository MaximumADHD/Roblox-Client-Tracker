PROTO_0:
        0 DUPTABLE                         R2 K1 [{"assetCount"}]
        1 ORK                              R3 R0 K2 [10]
        2 SETTABLEKS                       R3 R2 K0 ["assetCount"]
        4 GETUPVAL                         R3 0
        5 FASTCALL2                        SETMETATABLE R2 R3 ; [+3]
        7 GETIMPORT                        R1 K4 [setmetatable]
        9 CALL                             R1 2 1
       10 RETURN                           R1 1

PROTO_1:
        0 DUPTABLE                         R1 K4 [{"asset", "creator", "thumbnail", "voting"}]
        1 DUPTABLE                         R2 K20 [{["id"], ["name"], ["duration"] = 0, ["typeId"] = 10, ["isEndorsed"] = True, ["description"] = "mocked asset item", ["createdUtc"] = "2018-05-10T02:28:14.227Z", ["updatedUtc"] = "2018-06-10T02:28:14.24Z", ["assetGenres"]}]
        2 SETTABLEKS                       R0 R2 K5 ["id"]
        4 LOADK                            R4 K21 ["Observation Tower Mock"]
        5 MOVE                             R5 R0
        6 CONCAT                           R3 R4 R5
        7 SETTABLEKS                       R3 R2 K6 ["name"]
        9 NEWTABLE                         R3 0 0
       11 SETTABLEKS                       R3 R2 K19 ["assetGenres"]
       13 SETTABLEKS                       R2 R1 K0 ["asset"]
       15 DUPTABLE                         R2 K25 [{["id"], ["name"] = "JUSTforTEST", ["type"] = 1}]
       16 SETTABLEKS                       R0 R2 K5 ["id"]
       18 SETTABLEKS                       R2 R1 K1 ["creator"]
       20 DUPTABLE                         R2 K34 [{["final"] = True, ["Url"] = "rbxasset://textures/StudioToolbox/Animation.png", ["retryUrl"] = , ["userId"] = 0, ["endpointType"] = "Avatar"}]
       21 SETTABLEKS                       R2 R1 K2 ["thumbnail"]
       23 DUPTABLE                         R2 K46 [{["showVotes"] = True, ["upVotes"] = 4506, ["downVotes"] = 581, ["canVote"] = True, ["userVote"] = "", ["hasVoted"] = False, ["reasonForNotVoteable"] = ""}]
       24 SETTABLEKS                       R2 R1 K3 ["voting"]
       26 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 1
        3 RETURN                           R2 1

PROTO_3:
        0 DUPTABLE                         R1 K3 [{[1], ["itemType"] = "Asset"}]
        1 SETTABLEKS                       R0 R1 K0 ["id"]
        3 RETURN                           R1 1

PROTO_4:
        0 DUPTABLE                         R2 K3 [{[1], ["itemType"] = "Asset"}]
        1 SETTABLEKS                       R1 R2 K0 ["id"]
        3 RETURN                           R2 1

PROTO_5:
        0 DUPTABLE                         R1 K3 [{[1], ["name"] = "Dummy"}]
        1 SETTABLEKS                       R0 R1 K0 ["assetId"]
        3 RETURN                           R1 1

PROTO_6:
        0 GETIMPORT                        R2 K1 [ipairs]
        2 GETIMPORT                        R3 K3 [game]
        4 LOADK                            R5 K4 ["CoreGui"]
        5 NAMECALL                         R3 R3 K5 ["GetService"]
        7 CALL                             R3 2 1
        8 NAMECALL                         R3 R3 K6 ["GetChildren"]
       10 CALL                             R3 1 -1
       11 CALL                             R2 -1 3
       12 FORGPREP_INEXT                   R2
       13 GETTABLEKS                       R7 R6 K7 ["Name"]
       15 JUMPIFNOTEQKS                    R7 K8 ["CategoryVerification"] ; [+4]
       17 NAMECALL                         R7 R6 K9 ["Destroy"]
       19 CALL                             R7 1 0
       20 FORGLOOP                         R2 2 [inext] ; [-8]
       22 GETIMPORT                        R2 K12 [Instance.new]
       24 LOADK                            R3 K13 ["StringValue"]
       25 GETIMPORT                        R4 K3 [game]
       27 LOADK                            R6 K4 ["CoreGui"]
       28 NAMECALL                         R4 R4 K5 ["GetService"]
       30 CALL                             R4 2 -1
       31 CALL                             R2 -1 1
       32 LOADK                            R3 K8 ["CategoryVerification"]
       33 SETTABLEKS                       R3 R2 K7 ["Name"]
       35 GETIMPORT                        R3 K12 [Instance.new]
       37 LOADK                            R4 K13 ["StringValue"]
       38 GETIMPORT                        R5 K3 [game]
       40 LOADK                            R7 K4 ["CoreGui"]
       41 NAMECALL                         R5 R5 K5 ["GetService"]
       43 CALL                             R5 2 1
       44 GETTABLEKS                       R5 R5 K8 ["CategoryVerification"]
       46 CALL                             R3 2 1
       47 SETTABLEKS                       R0 R3 K14 ["Value"]
       49 LOADK                            R4 K15 ["Category"]
       50 SETTABLEKS                       R4 R3 K7 ["Name"]
       52 JUMPIFNOT                        R1 ; [+17]
       53 GETIMPORT                        R4 K12 [Instance.new]
       55 LOADK                            R5 K13 ["StringValue"]
       56 GETIMPORT                        R6 K3 [game]
       58 LOADK                            R8 K4 ["CoreGui"]
       59 NAMECALL                         R6 R6 K5 ["GetService"]
       61 CALL                             R6 2 1
       62 GETTABLEKS                       R6 R6 K8 ["CategoryVerification"]
       64 CALL                             R4 2 1
       65 SETTABLEKS                       R1 R4 K14 ["Value"]
       67 LOADK                            R5 K16 ["Sort"]
       68 SETTABLEKS                       R5 R4 K7 ["Name"]
       70 RETURN                           R2 1

PROTO_7:
        0 DUPTABLE                         R2 K1 [{"responseBody"}]
        1 DUPTABLE                         R3 K3 [{"TotalResults"}]
        2 GETTABLEKS                       R4 R0 K4 ["assetCount"]
        4 SETTABLEKS                       R4 R3 K2 ["TotalResults"]
        6 SETTABLEKS                       R3 R2 K0 ["responseBody"]
        8 NEWTABLE                         R3 0 0
       10 LOADN                            R6 1
       11 LOADN                            R4 10
       12 LOADN                            R5 1
       13 FORNPREP                         R4
       14 GETUPVAL                         R7 0
       15 MOVE                             R8 R6
       16 CALL                             R7 1 1
       17 SETTABLE                         R7 R3 R6
       18 FORNLOOP                         R4
       19 GETTABLEKS                       R4 R2 K0 ["responseBody"]
       21 SETTABLEKS                       R3 R4 K5 ["Results"]
       23 GETUPVAL                         R4 1
       24 GETTABLEKS                       R4 R4 K6 ["resolve"]
       26 MOVE                             R5 R2
       27 CALL                             R4 1 -1
       28 RETURN                           R4 -1

PROTO_8:
        0 DUPTABLE                         R3 K1 [{"responseBody"}]
        1 DUPTABLE                         R4 K4 [{["TotalResults"] = 11}]
        2 SETTABLEKS                       R4 R3 K0 ["responseBody"]
        4 NEWTABLE                         R4 0 11
        6 DUPTABLE                         R5 K11 [{["action"] = "Use", ["assetId"] = 7327, ["status"] = "HasPermission"}]
        7 DUPTABLE                         R6 K13 [{["action"] = "Edit", ["assetId"] = 7327, ["status"] = "HasPermission"}]
        8 DUPTABLE                         R7 K15 [{["action"] = "GrantAssetPermissions", ["assetId"] = 7327, ["status"] = "HasPermission"}]
        9 DUPTABLE                         R8 K17 [{["action"] = "Use", ["assetId"] = 3127, ["status"] = "HasPermission"}]
       10 DUPTABLE                         R9 K18 [{["action"] = "Edit", ["assetId"] = 3127, ["status"] = "HasPermission"}]
       11 DUPTABLE                         R10 K20 [{["action"] = "GrantAssetPermissions", ["assetId"] = 3127, ["status"] = "NoPermission"}]
       12 DUPTABLE                         R11 K23 [{["action"] = "GrantAssetPermissions", ["assetId"] = 2134, ["status"] = "AssetNotFound"}]
       13 DUPTABLE                         R12 K26 [{["action"] = "Edit", ["assetId"] = 9765, ["status"] = "UnknownError"}]
       14 DUPTABLE                         R13 K28 [{["action"] = "Use", ["assetId"] = 7340, ["status"] = "NoPermission"}]
       15 DUPTABLE                         R14 K29 [{["action"] = "Edit", ["assetId"] = 7340, ["status"] = "NoPermission"}]
       16 DUPTABLE                         R15 K30 [{["action"] = "GrantAssetPermissions", ["assetId"] = 7340, ["status"] = "NoPermission"}]
       17 SETLIST                          R4 R5 11 [1]
       19 GETTABLEKS                       R5 R3 K0 ["responseBody"]
       21 SETTABLEKS                       R4 R5 K31 ["results"]
       23 GETUPVAL                         R5 0
       24 GETTABLEKS                       R5 R5 K32 ["resolve"]
       26 MOVE                             R6 R3
       27 CALL                             R5 1 -1
       28 RETURN                           R5 -1

PROTO_9:
        0 GETTABLEKS                       R2 R1 K0 ["categoryName"]
        2 GETTABLEKS                       R3 R1 K1 ["sortType"]
        4 GETUPVAL                         R4 0
        5 MOVE                             R5 R2
        6 MOVE                             R6 R3
        7 CALL                             R4 2 0
        8 DUPTABLE                         R4 K3 [{"responseBody"}]
        9 DUPTABLE                         R5 K6 [{["totalResults"], ["nextPageCursor"] = "nextPageCursor"}]
       10 GETTABLEKS                       R6 R0 K7 ["assetCount"]
       12 SETTABLEKS                       R6 R5 K4 ["totalResults"]
       14 SETTABLEKS                       R5 R4 K2 ["responseBody"]
       16 NEWTABLE                         R5 0 0
       18 LOADN                            R8 1
       19 GETTABLEKS                       R6 R0 K7 ["assetCount"]
       21 LOADN                            R7 1
       22 FORNPREP                         R6
       23 DUPTABLE                         R9 K11 [{["id"], ["itemType"] = "Asset"}]
       24 SETTABLEKS                       R8 R9 K8 ["id"]
       26 SETTABLE                         R9 R5 R8
       27 FORNLOOP                         R6
       28 GETTABLEKS                       R6 R4 K2 ["responseBody"]
       30 SETTABLEKS                       R5 R6 K12 ["data"]
       32 GETUPVAL                         R6 1
       33 GETTABLEKS                       R6 R6 K13 ["resolve"]
       35 MOVE                             R7 R4
       36 CALL                             R6 1 -1
       37 RETURN                           R6 -1

PROTO_10:
        0 NEWTABLE                         R2 0 0
        2 GETIMPORT                        R3 K1 [ipairs]
        4 MOVE                             R4 R1
        5 CALL                             R3 1 3
        6 FORGPREP_INEXT                   R3
        7 GETUPVAL                         R8 0
        8 GETTABLEKS                       R9 R7 K2 ["id"]
       10 CALL                             R8 1 1
       11 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       13 MOVE                             R10 R2
       14 MOVE                             R11 R8
       15 GETIMPORT                        R9 K5 [table.insert]
       17 CALL                             R9 2 0
       18 FORGLOOP                         R3 2 [inext] ; [-12]
       20 GETUPVAL                         R3 1
       21 GETTABLEKS                       R3 R3 K6 ["resolve"]
       23 DUPTABLE                         R4 K8 [{"responseBody"}]
       24 DUPTABLE                         R5 K10 [{"data"}]
       25 SETTABLEKS                       R2 R5 K9 ["data"]
       27 SETTABLEKS                       R5 R4 K7 ["responseBody"]
       29 CALL                             R3 1 -1
       30 RETURN                           R3 -1

PROTO_11:
        0 NEWTABLE                         R2 0 0
        2 GETIMPORT                        R3 K1 [ipairs]
        4 MOVE                             R4 R1
        5 CALL                             R3 1 3
        6 FORGPREP_INEXT                   R3
        7 GETUPVAL                         R8 0
        8 MOVE                             R9 R7
        9 CALL                             R8 1 1
       10 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       12 MOVE                             R10 R2
       13 MOVE                             R11 R8
       14 GETIMPORT                        R9 K4 [table.insert]
       16 CALL                             R9 2 0
       17 FORGLOOP                         R3 2 [inext] ; [-11]
       19 GETUPVAL                         R3 1
       20 GETTABLEKS                       R3 R3 K5 ["resolve"]
       22 DUPTABLE                         R4 K7 [{"responseBody"}]
       23 DUPTABLE                         R5 K9 [{"data"}]
       24 SETTABLEKS                       R2 R5 K8 ["data"]
       26 SETTABLEKS                       R5 R4 K6 ["responseBody"]
       28 CALL                             R3 1 -1
       29 RETURN                           R3 -1

PROTO_12:
        0 DUPTABLE                         R2 K1 [{"responseBody"}]
        1 DUPTABLE                         R3 K4 [{"totalResults", "results"}]
        2 GETTABLEKS                       R4 R0 K5 ["assetCount"]
        4 SETTABLEKS                       R4 R3 K2 ["totalResults"]
        6 NEWTABLE                         R4 0 0
        8 SETTABLEKS                       R4 R3 K3 ["results"]
       10 SETTABLEKS                       R3 R2 K0 ["responseBody"]
       12 NEWTABLE                         R3 0 0
       14 LOADN                            R6 1
       15 GETTABLEKS                       R4 R0 K5 ["assetCount"]
       17 LOADN                            R5 1
       18 FORNPREP                         R4
       19 DUPTABLE                         R7 K9 [{["id"], ["itemType"] = "Asset"}]
       20 SETTABLEKS                       R6 R7 K6 ["id"]
       22 SETTABLE                         R7 R3 R6
       23 FORNLOOP                         R4
       24 GETTABLEKS                       R4 R2 K0 ["responseBody"]
       26 GETTABLEKS                       R4 R4 K3 ["results"]
       28 SETTABLEKS                       R3 R4 K10 ["data"]
       30 GETUPVAL                         R4 0
       31 GETTABLEKS                       R4 R4 K11 ["resolve"]
       33 MOVE                             R5 R2
       34 CALL                             R4 1 -1
       35 RETURN                           R4 -1

PROTO_13:
        0 DUPTABLE                         R0 K1 [{"responseBody"}]
        1 NEWTABLE                         R1 0 0
        3 SETTABLEKS                       R1 R0 K0 ["responseBody"]
        5 NEWTABLE                         R1 0 0
        7 LOADN                            R4 1
        8 LOADN                            R2 10
        9 LOADN                            R3 1
       10 FORNPREP                         R2
       11 DUPTABLE                         R5 K5 [{["assetId"], ["name"] = "Dummy"}]
       12 SETTABLEKS                       R4 R5 K2 ["assetId"]
       14 SETTABLE                         R5 R1 R4
       15 FORNLOOP                         R2
       16 GETTABLEKS                       R2 R0 K0 ["responseBody"]
       18 SETTABLEKS                       R1 R2 K6 ["data"]
       20 GETUPVAL                         R2 0
       21 GETTABLEKS                       R2 R2 K7 ["resolve"]
       23 MOVE                             R3 R0
       24 CALL                             R2 1 -1
       25 RETURN                           R2 -1

PROTO_14:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 -1
        2 RETURN                           R2 -1

PROTO_15:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 -1
        2 RETURN                           R2 -1

PROTO_16:
        0 NEWTABLE                         R1 0 5
        2 LOADN                            R4 1
        3 LOADN                            R2 5
        4 LOADN                            R3 1
        5 FORNPREP                         R2
        6 DUPTABLE                         R5 K1 [{"assetItem"}]
        7 DUPTABLE                         R6 K3 [{"asset"}]
        8 DUPTABLE                         R7 K6 [{"assetId", "displayName"}]
        9 SETTABLEKS                       R4 R7 K4 ["assetId"]
       11 LOADK                            R9 K7 ["Asset "]
       12 MOVE                             R10 R4
       13 CONCAT                           R8 R9 R10
       14 SETTABLEKS                       R8 R7 K5 ["displayName"]
       16 SETTABLEKS                       R7 R6 K2 ["asset"]
       18 SETTABLEKS                       R6 R5 K0 ["assetItem"]
       20 SETTABLE                         R5 R1 R4
       21 FORNLOOP                         R2
       22 LOADN                            R4 6
       23 LOADN                            R2 10
       24 LOADN                            R3 1
       25 FORNPREP                         R2
       26 DUPTABLE                         R5 K1 [{"assetItem"}]
       27 DUPTABLE                         R6 K3 [{"asset"}]
       28 DUPTABLE                         R7 K10 [{["assetId"], ["displayName"], ["assetSubType"] = "AnimationGraph"}]
       29 SETTABLEKS                       R4 R7 K4 ["assetId"]
       31 LOADK                            R9 K7 ["Asset "]
       32 MOVE                             R10 R4
       33 CONCAT                           R8 R9 R10
       34 SETTABLEKS                       R8 R7 K5 ["displayName"]
       36 SETTABLEKS                       R7 R6 K2 ["asset"]
       38 SETTABLEKS                       R6 R5 K0 ["assetItem"]
       40 SETTABLE                         R5 R1 R4
       41 FORNLOOP                         R2
       42 MOVE                             R2 R1
       43 JUMPIFNOTEQKS                    R0 K11 ["Animation"] ; [+25]
       45 NEWTABLE                         R2 0 0
       47 MOVE                             R3 R1
       48 LOADNIL                          R4
       49 LOADNIL                          R5
       50 FORGPREP                         R3
       51 GETTABLEKS                       R8 R7 K0 ["assetItem"]
       53 GETTABLEKS                       R8 R8 K2 ["asset"]
       55 GETTABLEKS                       R8 R8 K8 ["assetSubType"]
       57 JUMPIFNOTEQKNIL                  R8 ; [+8]
       59 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       61 MOVE                             R9 R2
       62 MOVE                             R10 R7
       63 GETIMPORT                        R8 K14 [table.insert]
       65 CALL                             R8 2 0
       66 FORGLOOP                         R3 2 ; [-16]
       68 JUMP                             ; [+25]
       69 JUMPIFNOTEQKS                    R0 K9 ["AnimationGraph"] ; [+24]
       71 NEWTABLE                         R2 0 0
       73 MOVE                             R3 R1
       74 LOADNIL                          R4
       75 LOADNIL                          R5
       76 FORGPREP                         R3
       77 GETTABLEKS                       R8 R7 K0 ["assetItem"]
       79 GETTABLEKS                       R8 R8 K2 ["asset"]
       81 GETTABLEKS                       R8 R8 K8 ["assetSubType"]
       83 JUMPIFNOTEQKS                    R8 K9 ["AnimationGraph"] ; [+8]
       85 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       87 MOVE                             R9 R2
       88 MOVE                             R10 R7
       89 GETIMPORT                        R8 K14 [table.insert]
       91 CALL                             R8 2 0
       92 FORGLOOP                         R3 2 ; [-16]
       94 GETUPVAL                         R3 0
       95 GETTABLEKS                       R3 R3 K15 ["resolve"]
       97 DUPTABLE                         R4 K17 [{"responseBody"}]
       98 DUPTABLE                         R5 K19 [{"items"}]
       99 SETTABLEKS                       R2 R5 K18 ["items"]
      101 SETTABLEKS                       R5 R4 K16 ["responseBody"]
      103 CALL                             R3 1 -1
      104 RETURN                           R3 -1

PROTO_17:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R1 K0 ["assetType"]
        3 CALL                             R2 1 -1
        4 RETURN                           R2 -1

PROTO_18:
        0 DUPTABLE                         R3 K1 [{"responseBody"}]
        1 DUPTABLE                         R4 K6 [{["id"] = "1010101", ["name"] = "testAccount"}]
        2 SETTABLEKS                       R4 R3 K0 ["responseBody"]
        4 GETUPVAL                         R4 0
        5 GETTABLEKS                       R4 R4 K7 ["resolve"]
        7 MOVE                             R5 R3
        8 CALL                             R4 1 -1
        9 RETURN                           R4 -1

PROTO_19:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["resolve"]
        3 NEWTABLE                         R5 0 0
        5 CALL                             R4 1 -1
        6 RETURN                           R4 -1

PROTO_20:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["resolve"]
        3 NEWTABLE                         R4 0 0
        5 CALL                             R3 1 -1
        6 RETURN                           R3 -1

PROTO_21:
        0 GETTABLEKS                       R3 R0 K0 ["avatarItemUpdateFailReason"]
        2 JUMPIFEQKNIL                     R3 ; [+8]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K1 ["reject"]
        7 GETTABLEKS                       R4 R0 K0 ["avatarItemUpdateFailReason"]
        9 CALL                             R3 1 -1
       10 RETURN                           R3 -1
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K2 ["resolve"]
       14 DUPTABLE                         R4 K4 [{"operationId"}]
       15 GETTABLEKS                       R5 R0 K5 ["avatarItemUpdateOperationId"]
       17 JUMPIF                           R5 ; [+7]
       18 LOADK                            R6 K6 ["mock-avatar-item-update-op-"]
       19 FASTCALL1                        TOSTRING R1 ; [+3]
       20 MOVE                             R8 R1
       21 GETIMPORT                        R7 K8 [tostring]
       23 CALL                             R7 1 1
       24 CONCAT                           R5 R6 R7
       25 SETTABLEKS                       R5 R4 K3 ["operationId"]
       27 CALL                             R3 1 -1
       28 RETURN                           R3 -1

PROTO_22:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["resolve"]
        3 DUPTABLE                         R5 K2 [{"responseBody"}]
        4 DUPTABLE                         R6 K6 [{"TotalResults", "Results", "nextPageCursor"}]
        5 MOVE                             R7 R2
        6 JUMPIF                           R7 ; [+1]
        7 LENGTH                           R7 R1
        8 SETTABLEKS                       R7 R6 K3 ["TotalResults"]
       10 SETTABLEKS                       R1 R6 K4 ["Results"]
       12 SETTABLEKS                       R3 R6 K5 ["nextPageCursor"]
       14 SETTABLEKS                       R6 R5 K1 ["responseBody"]
       16 CALL                             R4 1 -1
       17 RETURN                           R4 -1

PROTO_23:
        0 DUPTABLE                         R3 K2 [{[1] = True}]
        1 GETUPVAL                         R4 0
        2 GETTABLEKS                       R4 R4 K3 ["resolve"]
        4 MOVE                             R5 R3
        5 CALL                             R4 1 -1
        6 RETURN                           R4 -1

PROTO_24:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["resolve"]
        3 DUPTABLE                         R3 K6 [{["model"], ["success"] = True, ["message"] = "This is a test message"}]
        4 DUPTABLE                         R4 K15 [{["HasVoted"] = True, ["CanVote"] = True, ["upVotes"] = 4507, ["UserVote"] = True, ["DownVote"] = 581, ["ShowVotes"] = True}]
        5 SETTABLEKS                       R4 R3 K1 ["model"]
        7 CALL                             R2 1 -1
        8 RETURN                           R2 -1

PROTO_25:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["resolve"]
        3 DUPTABLE                         R3 K6 [{["model"], ["success"] = True, ["message"] = "This is a test message"}]
        4 DUPTABLE                         R4 K17 [{["HasVoted"] = False, ["CanVote"] = True, ["upVotes"] = 4506, ["UserVote"] = "", ["DownVote"] = 581, ["ShowVotes"] = True}]
        5 SETTABLEKS                       R4 R3 K1 ["model"]
        7 CALL                             R2 1 -1
        8 RETURN                           R2 -1

PROTO_26:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["resolve"]
        3 NEWTABLE                         R4 0 0
        5 CALL                             R3 1 -1
        6 RETURN                           R3 -1

PROTO_27:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["resolve"]
        3 NEWTABLE                         R4 0 0
        5 CALL                             R3 1 -1
        6 RETURN                           R3 -1

PROTO_28:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["resolve"]
        3 NEWTABLE                         R3 0 0
        5 CALL                             R2 1 -1
        6 RETURN                           R2 -1

PROTO_29:
        0 DUPTABLE                         R1 K1 [{"responseBody"}]
        1 DUPTABLE                         R2 K3 [{"groups"}]
        2 NEWTABLE                         R3 0 0
        4 SETTABLEKS                       R3 R2 K2 ["groups"]
        6 SETTABLEKS                       R2 R1 K0 ["responseBody"]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K4 ["resolve"]
       11 MOVE                             R3 R1
       12 CALL                             R2 1 -1
       13 RETURN                           R2 -1

PROTO_30:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["resolve"]
        3 NEWTABLE                         R4 0 0
        5 CALL                             R3 1 -1
        6 RETURN                           R3 -1

PROTO_31:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["resolve"]
        3 LOADB                            R4 1
        4 CALL                             R3 1 -1
        5 RETURN                           R3 -1

PROTO_32:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["resolve"]
        3 DUPTABLE                         R3 K2 [{"responseBody"}]
        4 DUPTABLE                         R4 K5 [{["robux"] = "16"}]
        5 SETTABLEKS                       R4 R3 K1 ["responseBody"]
        7 CALL                             R2 1 -1
        8 RETURN                           R2 -1

PROTO_33:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["resolve"]
        3 DUPTABLE                         R3 K3 [{["responseBody"] = "10"}]
        4 CALL                             R2 1 -1
        5 RETURN                           R2 -1

PROTO_34:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["resolve"]
        3 DUPTABLE                         R4 K2 [{"responseBody"}]
        4 DUPTABLE                         R5 K5 [{["totalCount"] = 0}]
        5 SETTABLEKS                       R5 R4 K1 ["responseBody"]
        7 CALL                             R3 1 -1
        8 RETURN                           R3 -1

PROTO_35:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 NEWTABLE                         R2 0 0
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1

PROTO_36:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["resolve"]
        3 NEWTABLE                         R4 0 0
        5 CALL                             R3 1 -1
        6 RETURN                           R3 -1

PROTO_37:
        0 GETUPVAL                         R8 0
        1 GETTABLEKS                       R8 R8 K0 ["resolve"]
        3 NEWTABLE                         R9 0 0
        5 CALL                             R8 1 -1
        6 RETURN                           R8 -1

PROTO_38:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["resolve"]
        3 NEWTABLE                         R4 0 0
        5 CALL                             R3 1 -1
        6 RETURN                           R3 -1

PROTO_39:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 NEWTABLE                         R2 0 0
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1

PROTO_40:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["resolve"]
        3 DUPTABLE                         R3 K2 [{"responseBody"}]
        4 DUPTABLE                         R4 K4 [{"data"}]
        5 NEWTABLE                         R5 0 1
        7 DUPTABLE                         R6 K11 [{["imageUrl"] = "fake_image_url", ["state"] = "Completed", ["targetId"] = 12345}]
        8 SETTABLEN                        R6 R5 1
        9 SETTABLEKS                       R5 R4 K3 ["data"]
       11 SETTABLEKS                       R4 R3 K1 ["responseBody"]
       13 CALL                             R2 1 -1
       14 RETURN                           R2 -1

PROTO_41:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 DUPTABLE                         R2 K2 [{"responseBody"}]
        4 DUPTABLE                         R3 K5 [{["isVerifiedCreator"] = True}]
        5 SETTABLEKS                       R3 R2 K1 ["responseBody"]
        7 CALL                             R1 1 -1
        8 RETURN                           R1 -1

PROTO_42:
        0 GETIMPORT                        R2 K3 [Enum.AssetType.Audio]
        2 JUMPIFNOTEQ                      R1 R2 ; [+72]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K4 ["resolve"]
        7 DUPTABLE                         R3 K6 [{"responseBody"}]
        8 DUPTABLE                         R4 K9 [{"topKeywords", "sections"}]
        9 NEWTABLE                         R5 0 0
       11 SETTABLEKS                       R5 R4 K7 ["topKeywords"]
       13 NEWTABLE                         R5 0 1
       15 DUPTABLE                         R6 K15 [{["displayName"] = "Categories", ["name"] = "categories", ["subcategory"]}]
       16 DUPTABLE                         R7 K27 [{["name"] = "audio", ["displayName"] = "Audio", ["hidden"] = False, ["searchKeywords"] = "audio", ["queryParams"], ["path"], ["index"] = 0, ["children"], ["childCount"] = 2}]
       17 DUPTABLE                         R8 K34 [{["keyword"] = "audio", ["assetSubTypes"] = , ["creatorTargetId"] = , ["creatorType"] = , ["excludeAssetSubTypes"] = }]
       18 SETTABLEKS                       R8 R7 K20 ["queryParams"]
       20 NEWTABLE                         R8 0 1
       22 LOADK                            R9 K16 ["audio"]
       23 SETTABLEN                        R9 R8 1
       24 SETTABLEKS                       R8 R7 K21 ["path"]
       26 NEWTABLE                         R8 2 0
       28 DUPTABLE                         R9 K37 [{["name"] = "music", ["displayName"] = "Music", ["hidden"] = False, ["searchKeywords"] = "music", ["queryParams"], ["path"], ["index"] = 0, ["children"], ["childCount"] = 0}]
       29 DUPTABLE                         R10 K38 [{["keyword"] = "music", ["assetSubTypes"] = , ["creatorTargetId"] = , ["creatorType"] = , ["excludeAssetSubTypes"] = }]
       30 SETTABLEKS                       R10 R9 K20 ["queryParams"]
       32 NEWTABLE                         R10 0 2
       34 LOADK                            R11 K16 ["audio"]
       35 SETTABLEN                        R11 R10 1
       36 LOADK                            R11 K35 ["music"]
       37 SETTABLEN                        R11 R10 2
       38 SETTABLEKS                       R10 R9 K21 ["path"]
       40 NEWTABLE                         R10 0 0
       42 SETTABLEKS                       R10 R9 K24 ["children"]
       44 SETTABLEKS                       R9 R8 K35 ["music"]
       46 DUPTABLE                         R9 K42 [{["name"] = "sound-effect", ["displayName"] = "Sound Effect", ["hidden"] = False, ["searchKeywords"] = "sound-effect", ["queryParams"], ["path"], ["index"] = 1, ["children"], ["childCount"] = 0}]
       47 DUPTABLE                         R10 K43 [{["keyword"] = "sound-effect", ["assetSubTypes"] = , ["creatorTargetId"] = , ["creatorType"] = , ["excludeAssetSubTypes"] = }]
       48 SETTABLEKS                       R10 R9 K20 ["queryParams"]
       50 NEWTABLE                         R10 0 2
       52 LOADK                            R11 K16 ["audio"]
       53 SETTABLEN                        R11 R10 1
       54 LOADK                            R11 K39 ["sound-effect"]
       55 SETTABLEN                        R11 R10 2
       56 SETTABLEKS                       R10 R9 K21 ["path"]
       58 NEWTABLE                         R10 0 0
       60 SETTABLEKS                       R10 R9 K24 ["children"]
       62 SETTABLEKS                       R9 R8 K39 ["sound-effect"]
       64 SETTABLEKS                       R8 R7 K24 ["children"]
       66 SETTABLEKS                       R7 R6 K14 ["subcategory"]
       68 SETTABLEN                        R6 R5 1
       69 SETTABLEKS                       R5 R4 K8 ["sections"]
       71 SETTABLEKS                       R4 R3 K5 ["responseBody"]
       73 CALL                             R2 1 -1
       74 RETURN                           R2 -1
       75 GETUPVAL                         R2 0
       76 GETTABLEKS                       R2 R2 K4 ["resolve"]
       78 DUPTABLE                         R3 K6 [{"responseBody"}]
       79 DUPTABLE                         R4 K9 [{"topKeywords", "sections"}]
       80 NEWTABLE                         R5 0 0
       82 SETTABLEKS                       R5 R4 K7 ["topKeywords"]
       84 NEWTABLE                         R5 0 0
       86 SETTABLEKS                       R5 R4 K8 ["sections"]
       88 SETTABLEKS                       R4 R3 K5 ["responseBody"]
       90 CALL                             R2 1 -1
       91 RETURN                           R2 -1

PROTO_43:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["resolve"]
        3 DUPTABLE                         R3 K2 [{"responseBody"}]
        4 DUPTABLE                         R4 K7 [{["name"] = "Universe", ["rootPlaceId"] = 12345}]
        5 SETTABLEKS                       R4 R3 K1 ["responseBody"]
        7 CALL                             R2 1 -1
        8 RETURN                           R2 -1

PROTO_44:
        0 JUMPIFNOT                        R1 ; [+15]
        1 GETUPVAL                         R4 0
        2 GETTABLEKS                       R4 R4 K0 ["resolve"]
        4 DUPTABLE                         R5 K5 [{["actualPrice"], ["checkoutUrl"] = "http://create.roblox.com", ["purchaseTransactionStatus"]}]
        5 GETTABLEKS                       R6 R2 K6 ["expectedPrice"]
        7 SETTABLEKS                       R6 R5 K1 ["actualPrice"]
        9 GETUPVAL                         R6 1
       10 GETTABLEKS                       R6 R6 K7 ["Success"]
       12 SETTABLEKS                       R6 R5 K4 ["purchaseTransactionStatus"]
       14 CALL                             R4 1 -1
       15 RETURN                           R4 -1
       16 GETUPVAL                         R4 0
       17 GETTABLEKS                       R4 R4 K0 ["resolve"]
       19 DUPTABLE                         R5 K9 [{"responseBody"}]
       20 DUPTABLE                         R6 K12 [{["purchased"] = True}]
       21 SETTABLEKS                       R6 R5 K8 ["responseBody"]
       23 CALL                             R4 1 -1
       24 RETURN                           R4 -1

PROTO_45:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["resolve"]
        3 DUPTABLE                         R3 K2 [{"responseBody"}]
        4 DUPTABLE                         R4 K6 [{["isEligible"] = True, ["configurations"]}]
        5 NEWTABLE                         R5 0 1
        7 DUPTABLE                         R6 K11 [{["type"] = "AvatarBundles", ["isOptOut"] = False}]
        8 SETTABLEN                        R6 R5 1
        9 SETTABLEKS                       R5 R4 K5 ["configurations"]
       11 SETTABLEKS                       R4 R3 K1 ["responseBody"]
       13 CALL                             R2 1 -1
       14 RETURN                           R2 -1

PROTO_46:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["resolve"]
        3 DUPTABLE                         R4 K3 [{["responseCode"] = 200}]
        4 CALL                             R3 1 -1
        5 RETURN                           R3 -1

PROTO_47:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 DUPTABLE                         R2 K2 [{"responseBody"}]
        4 DUPTABLE                         R3 K4 [{"purchaserStatus"}]
        5 GETUPVAL                         R4 1
        6 GETTABLEKS                       R4 R4 K5 ["Allowed"]
        8 SETTABLEKS                       R4 R3 K3 ["purchaserStatus"]
       10 SETTABLEKS                       R3 R2 K1 ["responseBody"]
       12 CALL                             R1 1 -1
       13 RETURN                           R1 -1

PROTO_48:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["resolve"]
        3 DUPTABLE                         R4 K2 [{"responseBody"}]
        4 GETUPVAL                         R5 1
        5 GETTABLEKS                       R5 R5 K3 ["getDefaultFiatProduct"]
        7 CALL                             R5 0 1
        8 SETTABLEKS                       R5 R4 K1 ["responseBody"]
       10 CALL                             R3 1 -1
       11 RETURN                           R3 -1

PROTO_49:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["resolve"]
        3 DUPTABLE                         R4 K3 [{["responseBody"] = False}]
        4 CALL                             R3 1 -1
        5 RETURN                           R3 -1

PROTO_50:
        0 LOADB                            R2 0
        1 RETURN                           R2 1

PROTO_51:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 DUPTABLE                         R2 K2 [{"responseBody"}]
        4 DUPTABLE                         R3 K4 [{"data"}]
        5 NEWTABLE                         R4 0 1
        7 DUPTABLE                         R5 K7 [{["versionId"] = 1}]
        8 SETTABLEN                        R5 R4 1
        9 SETTABLEKS                       R4 R3 K3 ["data"]
       11 SETTABLEKS                       R3 R2 K1 ["responseBody"]
       13 CALL                             R1 1 -1
       14 RETURN                           R1 -1

PROTO_52:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["resolve"]
        3 DUPTABLE                         R3 K2 [{"responseBody"}]
        4 DUPTABLE                         R4 K7 [{["price"] = 750, ["canAfford"] = True}]
        5 SETTABLEKS                       R4 R3 K1 ["responseBody"]
        7 CALL                             R2 1 -1
        8 RETURN                           R2 -1

PROTO_53:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["resolve"]
        3 DUPTABLE                         R3 K2 [{"responseBody"}]
        4 DUPTABLE                         R4 K5 [{["autoPublishEnabled"] = True}]
        5 SETTABLEKS                       R4 R3 K1 ["responseBody"]
        7 CALL                             R2 1 -1
        8 RETURN                           R2 -1

PROTO_54:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["resolve"]
        3 DUPTABLE                         R3 K2 [{"responseBody"}]
        4 DUPTABLE                         R4 K5 [{["publishingFeeInRobux"] = 1000}]
        5 SETTABLEKS                       R4 R3 K1 ["responseBody"]
        7 CALL                             R2 1 -1
        8 RETURN                           R2 -1

PROTO_55:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["resolve"]
        3 DUPTABLE                         R4 K2 [{"responseBody"}]
        4 DUPTABLE                         R5 K4 [{"metadataPermissions"}]
        5 NEWTABLE                         R6 0 0
        7 SETTABLEKS                       R6 R5 K3 ["metadataPermissions"]
        9 SETTABLEKS                       R5 R4 K1 ["responseBody"]
       11 CALL                             R3 1 -1
       12 RETURN                           R3 -1

PROTO_56:
        0 DUPTABLE                         R2 K1 [{"data"}]
        1 NEWTABLE                         R3 0 1
        3 DUPTABLE                         R4 K13 [{["assetId"], ["name"] = "Test Asset", ["description"] = "Test Description", ["assetType"] = "Models", ["created"] = "2019-08-09T21:41:51.97Z", ["updated"] = "2021-05-06T19:56:54.437Z"}]
        4 SETTABLEKS                       R1 R4 K2 ["assetId"]
        6 SETLIST                          R3 R4 1 [1]
        8 SETTABLEKS                       R3 R2 K0 ["data"]
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K14 ["resolve"]
       13 DUPTABLE                         R4 K16 [{"responseBody"}]
       14 GETUPVAL                         R5 1
       15 MOVE                             R7 R2
       16 NAMECALL                         R5 R5 K17 ["JSONEncode"]
       18 CALL                             R5 2 1
       19 SETTABLEKS                       R5 R4 K15 ["responseBody"]
       21 CALL                             R3 1 -1
       22 RETURN                           R3 -1

PROTO_57:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["resolve"]
        3 DUPTABLE                         R4 K2 [{"responseBody"}]
        4 NEWTABLE                         R5 0 1
        6 DUPTABLE                         R6 K14 [{["assetId"], ["name"] = "Test Asset", ["description"] = "Test Description", ["assetType"] = "Models", ["created"] = "2019-08-09T21:41:51.97Z", ["updated"] = "2021-05-06T19:56:54.437Z"}]
        7 FASTCALL1                        TONUMBER R2 ; [+3]
        8 MOVE                             R8 R2
        9 GETIMPORT                        R7 K16 [tonumber]
       11 CALL                             R7 1 1
       12 SETTABLEKS                       R7 R6 K3 ["assetId"]
       14 SETLIST                          R5 R6 1 [1]
       16 SETTABLEKS                       R5 R4 K1 ["responseBody"]
       18 CALL                             R3 1 -1
       19 RETURN                           R3 -1

PROTO_58:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["resolve"]
        3 DUPTABLE                         R3 K2 [{"responseBody"}]
        4 DUPTABLE                         R4 K4 [{"results"}]
        5 NEWTABLE                         R5 0 2
        7 DUPTABLE                         R6 K10 [{["action"] = "Use", ["assetId"], ["status"] = "HasPermission"}]
        8 SETTABLEKS                       R1 R6 K7 ["assetId"]
       10 DUPTABLE                         R7 K12 [{["action"] = "Edit", ["assetId"], ["status"] = "HasPermission"}]
       11 SETTABLEKS                       R1 R7 K7 ["assetId"]
       13 SETLIST                          R5 R6 2 [1]
       15 SETTABLEKS                       R5 R4 K3 ["results"]
       17 SETTABLEKS                       R4 R3 K1 ["responseBody"]
       19 CALL                             R2 1 -1
       20 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [game]
       11 LOADK                            R3 K5 ["HttpService"]
       12 NAMECALL                         R1 R1 K6 ["GetService"]
       14 CALL                             R1 2 1
       15 GETTABLEKS                       R2 R0 K7 ["Packages"]
       17 GETIMPORT                        R3 K9 [require]
       19 GETTABLEKS                       R4 R2 K10 ["Framework"]
       21 CALL                             R3 1 1
       22 GETTABLEKS                       R3 R3 K11 ["Util"]
       24 GETTABLEKS                       R3 R3 K12 ["Promise"]
       26 GETIMPORT                        R4 K9 [require]
       28 GETTABLEKS                       R5 R0 K13 ["Src"]
       30 GETTABLEKS                       R5 R5 K14 ["Types"]
       32 GETTABLEKS                       R5 R5 K15 ["AssetQuotaTypes"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K9 [require]
       37 GETTABLEKS                       R6 R0 K13 ["Src"]
       39 GETTABLEKS                       R6 R6 K14 ["Types"]
       41 GETTABLEKS                       R6 R6 K16 ["BuyerStatus"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K9 [require]
       46 GETTABLEKS                       R7 R0 K13 ["Src"]
       48 GETTABLEKS                       R7 R7 K11 ["Util"]
       50 GETTABLEKS                       R7 R7 K17 ["FiatUtil"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K9 [require]
       55 GETTABLEKS                       R8 R0 K13 ["Src"]
       57 GETTABLEKS                       R8 R8 K14 ["Types"]
       59 GETTABLEKS                       R8 R8 K18 ["PurchaseTransactionStatus"]
       61 CALL                             R7 1 1
       62 GETIMPORT                        R8 K9 [require]
       64 GETTABLEKS                       R9 R0 K13 ["Src"]
       66 GETTABLEKS                       R9 R9 K19 ["Flags"]
       68 GETTABLEKS                       R9 R9 K20 ["getFFlagToolboxRemoveLegacyCatalogUpload"]
       70 CALL                             R8 1 1
       71 NEWTABLE                         R9 64 0
       73 SETTABLEKS                       R9 R9 K21 ["__index"]
       75 DUPCLOSURE                       R10 K22 [PROTO_0]
       76 CAPTURE                          VAL R9
       77 SETTABLEKS                       R10 R9 K23 ["new"]
       79 DUPCLOSURE                       R10 K24 [PROTO_1]
       80 DUPCLOSURE                       R11 K25 [PROTO_2]
       81 CAPTURE                          VAL R10
       82 SETTABLEKS                       R11 R9 K26 ["fakeAssetFactory"]
       84 DUPCLOSURE                       R11 K27 [PROTO_3]
       85 DUPCLOSURE                       R12 K28 [PROTO_4]
       86 SETTABLEKS                       R12 R9 K29 ["fakeToolboxItemFactory"]
       88 DUPCLOSURE                       R12 K30 [PROTO_5]
       89 DUPCLOSURE                       R13 K31 [PROTO_6]
       90 DUPCLOSURE                       R14 K32 [PROTO_7]
       91 CAPTURE                          VAL R10
       92 CAPTURE                          VAL R3
       93 SETTABLEKS                       R14 R9 K33 ["getAssets"]
       95 DUPCLOSURE                       R14 K34 [PROTO_8]
       96 CAPTURE                          VAL R3
       97 SETTABLEKS                       R14 R9 K35 ["postAssetCheckPermissions"]
       99 DUPCLOSURE                       R14 K36 [PROTO_9]
      100 CAPTURE                          VAL R13
      101 CAPTURE                          VAL R3
      102 SETTABLEKS                       R14 R9 K37 ["getToolboxItems"]
      104 DUPCLOSURE                       R14 K38 [PROTO_10]
      105 CAPTURE                          VAL R10
      106 CAPTURE                          VAL R3
      107 SETTABLEKS                       R14 R9 K39 ["getItemDetails"]
      109 DUPCLOSURE                       R14 K40 [PROTO_11]
      110 CAPTURE                          VAL R10
      111 CAPTURE                          VAL R3
      112 SETTABLEKS                       R14 R9 K41 ["getItemDetailsAssetIds"]
      114 DUPCLOSURE                       R14 K42 [PROTO_12]
      115 CAPTURE                          VAL R3
      116 SETTABLEKS                       R14 R9 K43 ["getDevelopAsset"]
      118 DUPCLOSURE                       R14 K44 [PROTO_13]
      119 CAPTURE                          VAL R3
      120 DUPCLOSURE                       R15 K45 [PROTO_14]
      121 CAPTURE                          VAL R14
      122 SETTABLEKS                       R15 R9 K46 ["getAssetCreations"]
      124 DUPCLOSURE                       R15 K47 [PROTO_15]
      125 CAPTURE                          VAL R14
      126 SETTABLEKS                       R15 R9 K48 ["getAssetGroupCreations"]
      128 DUPCLOSURE                       R15 K49 [PROTO_16]
      129 CAPTURE                          VAL R3
      130 DUPCLOSURE                       R16 K50 [PROTO_17]
      131 CAPTURE                          VAL R15
      132 SETTABLEKS                       R16 R9 K51 ["requestCreatorInventoryAssets"]
      134 DUPCLOSURE                       R16 K52 [PROTO_18]
      135 CAPTURE                          VAL R3
      136 SETTABLEKS                       R16 R9 K53 ["getCreatorInfo"]
      138 DUPCLOSURE                       R16 K54 [PROTO_19]
      139 CAPTURE                          VAL R3
      140 SETTABLEKS                       R16 R9 K55 ["configureSales"]
      142 DUPCLOSURE                       R16 K56 [PROTO_20]
      143 CAPTURE                          VAL R3
      144 SETTABLEKS                       R16 R9 K57 ["updateSales"]
      146 DUPCLOSURE                       R16 K58 [PROTO_21]
      147 CAPTURE                          VAL R3
      148 SETTABLEKS                       R16 R9 K59 ["createAvatarItemUpdateContext"]
      150 DUPCLOSURE                       R16 K60 [PROTO_22]
      151 CAPTURE                          VAL R3
      152 SETTABLEKS                       R16 R9 K61 ["resolveAssets"]
      154 DUPCLOSURE                       R16 K62 [PROTO_23]
      155 CAPTURE                          VAL R3
      156 SETTABLEKS                       R16 R9 K63 ["getVote"]
      158 DUPCLOSURE                       R16 K64 [PROTO_24]
      159 CAPTURE                          VAL R3
      160 SETTABLEKS                       R16 R9 K65 ["postVote"]
      162 DUPCLOSURE                       R16 K66 [PROTO_25]
      163 CAPTURE                          VAL R3
      164 SETTABLEKS                       R16 R9 K67 ["postUnvote"]
      166 DUPCLOSURE                       R16 K68 [PROTO_26]
      167 CAPTURE                          VAL R3
      168 SETTABLEKS                       R16 R9 K69 ["postFavorite"]
      170 DUPCLOSURE                       R16 K70 [PROTO_27]
      171 CAPTURE                          VAL R3
      172 SETTABLEKS                       R16 R9 K71 ["deleteFavorite"]
      174 DUPCLOSURE                       R16 K72 [PROTO_28]
      175 CAPTURE                          VAL R3
      176 SETTABLEKS                       R16 R9 K73 ["postInsertAsset"]
      178 DUPCLOSURE                       R16 K74 [PROTO_29]
      179 CAPTURE                          VAL R3
      180 SETTABLEKS                       R16 R9 K75 ["getManageableGroups"]
      182 DUPCLOSURE                       R16 K76 [PROTO_30]
      183 CAPTURE                          VAL R3
      184 SETTABLEKS                       R16 R9 K77 ["getUsers"]
      186 DUPCLOSURE                       R16 K78 [PROTO_31]
      187 CAPTURE                          VAL R3
      188 SETTABLEKS                       R16 R9 K79 ["getHasEditPermissionForAsset"]
      190 DUPCLOSURE                       R16 K80 [PROTO_32]
      191 CAPTURE                          VAL R3
      192 SETTABLEKS                       R16 R9 K81 ["getRobuxBalance"]
      194 DUPCLOSURE                       R16 K82 [PROTO_33]
      195 CAPTURE                          VAL R3
      196 SETTABLEKS                       R16 R9 K83 ["getFavoriteCounts"]
      198 DUPCLOSURE                       R16 K84 [PROTO_34]
      199 CAPTURE                          VAL R3
      200 SETTABLEKS                       R16 R9 K85 ["getSave"]
      202 DUPCLOSURE                       R16 K86 [PROTO_35]
      203 CAPTURE                          VAL R3
      204 SETTABLEKS                       R16 R9 K87 ["getAllowedItemTypes"]
      206 MOVE                             R16 R8
      207 CALL                             R16 0 1
      208 JUMPIF                           R16 ; [+8]
      209 DUPCLOSURE                       R16 K88 [PROTO_36]
      210 CAPTURE                          VAL R3
      211 SETTABLEKS                       R16 R9 K89 ["uploadCatalogItem"]
      213 DUPCLOSURE                       R16 K90 [PROTO_37]
      214 CAPTURE                          VAL R3
      215 SETTABLEKS                       R16 R9 K91 ["uploadCatalogItemFormat"]
      217 DUPCLOSURE                       R16 K92 [PROTO_38]
      218 CAPTURE                          VAL R3
      219 SETTABLEKS                       R16 R9 K93 ["getCreatorMarketplaceQuotas"]
      221 DUPCLOSURE                       R16 K94 [PROTO_39]
      222 CAPTURE                          VAL R3
      223 SETTABLEKS                       R16 R9 K95 ["getPublishingRequirements"]
      225 DUPCLOSURE                       R16 K96 [PROTO_40]
      226 CAPTURE                          VAL R3
      227 SETTABLEKS                       R16 R9 K97 ["getThumbnailStatus"]
      229 DUPCLOSURE                       R16 K98 [PROTO_41]
      230 CAPTURE                          VAL R3
      231 SETTABLEKS                       R16 R9 K99 ["getIsVerifiedCreator"]
      233 DUPCLOSURE                       R16 K100 [PROTO_42]
      234 CAPTURE                          VAL R3
      235 SETTABLEKS                       R16 R9 K101 ["getHomeConfiguration"]
      237 DUPCLOSURE                       R16 K102 [PROTO_43]
      238 CAPTURE                          VAL R3
      239 SETTABLEKS                       R16 R9 K103 ["getUniverseInfo"]
      241 DUPCLOSURE                       R16 K104 [PROTO_44]
      242 CAPTURE                          VAL R3
      243 CAPTURE                          VAL R7
      244 SETTABLEKS                       R16 R9 K105 ["purchaseAsset"]
      246 DUPCLOSURE                       R16 K106 [PROTO_45]
      247 CAPTURE                          VAL R3
      248 SETTABLEKS                       R16 R9 K107 ["getDefaultCreateBundleDataSharing"]
      250 DUPCLOSURE                       R16 K108 [PROTO_46]
      251 CAPTURE                          VAL R3
      252 SETTABLEKS                       R16 R9 K109 ["postCreateBundleDataSharing"]
      254 DUPCLOSURE                       R16 K110 [PROTO_47]
      255 CAPTURE                          VAL R3
      256 CAPTURE                          VAL R5
      257 SETTABLEKS                       R16 R9 K111 ["getPurchaserStatus"]
      259 DUPCLOSURE                       R16 K112 [PROTO_48]
      260 CAPTURE                          VAL R3
      261 CAPTURE                          VAL R6
      262 SETTABLEKS                       R16 R9 K113 ["getFiatProduct"]
      264 DUPCLOSURE                       R16 K114 [PROTO_49]
      265 CAPTURE                          VAL R3
      266 SETTABLEKS                       R16 R9 K115 ["getIsOwnedByUser"]
      268 DUPCLOSURE                       R16 K116 [PROTO_50]
      269 SETTABLEKS                       R16 R9 K117 ["getIsAssetOpenForUse"]
      271 DUPCLOSURE                       R16 K118 [PROTO_51]
      272 CAPTURE                          VAL R3
      273 SETTABLEKS                       R16 R9 K119 ["getPluginInfo"]
      275 DUPCLOSURE                       R16 K120 [PROTO_52]
      276 CAPTURE                          VAL R3
      277 SETTABLEKS                       R16 R9 K121 ["getItemUploadFee"]
      279 DUPCLOSURE                       R16 K122 [PROTO_53]
      280 CAPTURE                          VAL R3
      281 SETTABLEKS                       R16 R9 K123 ["getPublishingPreferences"]
      283 DUPCLOSURE                       R16 K124 [PROTO_54]
      284 CAPTURE                          VAL R3
      285 SETTABLEKS                       R16 R9 K125 ["getPublishingFeePreview"]
      287 DUPCLOSURE                       R16 K126 [PROTO_55]
      288 CAPTURE                          VAL R3
      289 SETTABLEKS                       R16 R9 K127 ["getMetadataPermissions"]
      291 DUPCLOSURE                       R16 K128 [PROTO_56]
      292 CAPTURE                          VAL R3
      293 CAPTURE                          VAL R1
      294 SETTABLEKS                       R16 R9 K129 ["getDevelopAssetMetadata"]
      296 DUPCLOSURE                       R16 K130 [PROTO_57]
      297 CAPTURE                          VAL R3
      298 SETTABLEKS                       R16 R9 K131 ["getItem"]
      300 DUPCLOSURE                       R16 K132 [PROTO_58]
      301 CAPTURE                          VAL R3
      302 SETTABLEKS                       R16 R9 K133 ["getAssetPermissions"]
      304 RETURN                           R9 1
