PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
        8 MOVE                             R8 R1
        9 MOVE                             R9 R6
       10 GETIMPORT                        R7 K2 [table.insert]
       12 CALL                             R7 2 0
       13 FORGLOOP                         R2 2 ; [-8]
       15 RETURN                           R1 1

PROTO_1:
        0 JUMPIFLT                         R0 R1 ; [+2]
        2 LOADB                            R2 0 +1
        3 LOADB                            R2 1
        4 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["asList"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETIMPORT                        R2 K3 [table.sort]
        7 MOVE                             R3 R1
        8 DUPCLOSURE                       R4 K4 [PROTO_1]
        9 CALL                             R2 2 0
       10 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 16 0
        3 DUPCLOSURE                       R1 K0 [PROTO_0]
        4 SETTABLEKS                       R1 R0 K1 ["asList"]
        6 DUPCLOSURE                       R1 K2 [PROTO_2]
        7 CAPTURE                          VAL R0
        8 SETTABLEKS                       R1 R0 K3 ["asSortedList"]
       10 DUPTABLE                         R1 K11 [{["User"] = "User", ["Group"] = "Group", ["Universe"] = "Universe", ["ProjectPlaces"] = "ProjectPlaces", ["Folder"] = "Folder", ["Header"] = "Header", ["RecentUploads"] = "RecentUploads"}]
       11 SETTABLEKS                       R1 R0 K12 ["ScopeType"]
       13 DUPTABLE                         R2 K28 [{["Archived"] = "Archived", ["AssetId"] = "AssetId", ["AssetType"] = "AssetType", ["BranchSourcePlaceId"] = "BranchSourcePlaceId", ["Created"] = "Created", ["Creator"] = "Creator", ["DisplayName"] = "DisplayName", ["IsPackage"] = "IsPackage", ["ModerationStatus"] = "ModerationStatus", ["DraftStatus"] = "DraftStatus", ["Modified"] = "Modified", ["Path"] = "Path", ["SearchRank"] = "SearchRank", ["Source"] = "Source", ["VersionNumber"] = "VersionNumber"}]
       14 SETTABLEKS                       R2 R0 K29 ["ItemInfoField"]
       16 DUPTABLE                         R3 K43 [{["Animation"] = "Animation", ["AnimatedImage"] = "AnimatedImage", ["Audio"] = "Audio", ["Decal"] = "Decal", ["FontFamily"] = "FontFamily", ["Image"] = "Image", ["Mesh"] = "Mesh", ["MeshPart"] = "MeshPart", ["Model"] = "Model", ["Place"] = "Place", ["Plugin"] = "Plugin", ["TextDocument"] = "TextDocument", ["Video"] = "Video", ["Folder"] = "Folder"}]
       17 SETTABLEKS                       R3 R0 K44 ["CreatorInventoryItemType"]
       19 DUPTABLE                         R4 K49 [{["Uploaded"] = "Uploaded", ["CreatorStore"] = "CreatorStore", ["SharedWithMe"] = "SharedWithMe", ["Unknown"] = "Unknown"}]
       20 SETTABLEKS                       R4 R0 K50 ["ItemSource"]
       22 DUPTABLE                         R5 K55 [{["Reviewing"] = "Reviewing", ["Rejected"] = "Rejected", ["Approved"] = "Approved", ["Placeholder"] = "Placeholder"}]
       23 SETTABLEKS                       R5 R0 K21 ["ModerationStatus"]
       25 DUPTABLE                         R6 K59 [{["Draft"] = "Draft", ["Published"] = "Published", ["Unspecified"] = "Unspecified"}]
       26 SETTABLEKS                       R6 R0 K22 ["DraftStatus"]
       28 DUPTABLE                         R7 K63 [{["Invalid"] = "Invalid", ["User"] = "User", ["Group"] = "Group", ["GroupRoleset"] = "GroupRoleset", ["All"] = "All", ["Universe"] = "Universe"}]
       29 SETTABLEKS                       R7 R0 K64 ["PermissionsSubject"]
       31 DUPTABLE                         R8 K74 [{["Invalid"] = "Invalid", ["Edit"] = "Edit", ["Use"] = "Use", ["Download"] = "Download", ["CreateAssetVersion"] = "CreateAssetVersion", ["UpdateAssetText"] = "UpdateAssetText", ["GrantAssetPermissions"] = "GrantAssetPermissions", ["CreateAssetFromAsset"] = "CreateAssetFromAsset", ["CopyFromRcc"] = "CopyFromRcc", ["UpdateFromRcc"] = "UpdateFromRcc"}]
       32 SETTABLEKS                       R8 R0 K75 ["PermissionsAction"]
       34 DUPTABLE                         R9 K80 [{["UnknownError"] = "UnknownError", ["HasPermission"] = "HasPermission", ["NoPermission"] = "NoPermission", ["AssetNotFound"] = "AssetNotFound"}]
       35 SETTABLEKS                       R9 R0 K81 ["ApiPermissionStatus"]
       37 DUPTABLE                         R10 K90 [{["TriangleCount"] = "TriangleCount", ["VertexCount"] = "VertexCount", ["ScriptCount"] = "ScriptCount", ["MeshPartCount"] = "MeshPartCount", ["AnimationCount"] = "AnimationCount", ["AudioCount"] = "AudioCount", ["DecalCount"] = "DecalCount", ["ToolCount"] = "ToolCount"}]
       38 SETTABLEKS                       R10 R0 K91 ["AssetTechnicalDetailCount"]
       40 DUPTABLE                         R11 K95 [{["Restricted"] = "Restricted", ["Shared"] = "Shared", ["OpenUse"] = "OpenUse"}]
       41 SETTABLEKS                       R11 R0 K96 ["AssetPrivacy"]
       43 DUPTABLE                         R12 K99 [{["FoldersReady"] = "FoldersReady", ["FoldersNotReady"] = "FoldersNotReady", ["Invalid"] = "Invalid"}]
       44 SETTABLEKS                       R12 R0 K100 ["InventoryFolderStatus"]
       46 RETURN                           R0 1
