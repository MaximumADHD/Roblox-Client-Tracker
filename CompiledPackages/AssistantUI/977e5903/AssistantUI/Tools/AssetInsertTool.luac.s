PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["insertAsset"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["forTarget"]
        6 GETUPVAL                         R3 2
        7 JUMPIFNOT                        R3 ; [+3]
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K2 ["targetDataModel"]
       11 CALL                             R2 1 1
       12 DUPTABLE                         R3 K7 [{"assetId", "assetName", "assetType", "parentPath"}]
       13 GETUPVAL                         R4 3
       14 GETTABLEKS                       R4 R4 K3 ["assetId"]
       16 SETTABLEKS                       R4 R3 K3 ["assetId"]
       18 GETUPVAL                         R4 3
       19 GETTABLEKS                       R4 R4 K4 ["assetName"]
       21 SETTABLEKS                       R4 R3 K4 ["assetName"]
       23 GETUPVAL                         R4 3
       24 GETTABLEKS                       R4 R4 K5 ["assetType"]
       26 SETTABLEKS                       R4 R3 K5 ["assetType"]
       28 GETUPVAL                         R4 3
       29 GETTABLEKS                       R4 R4 K6 ["parentPath"]
       31 SETTABLEKS                       R4 R3 K6 ["parentPath"]
       33 NAMECALL                         R0 R0 K8 ["InvokeAsync"]
       35 CALL                             R0 3 -1
       36 RETURN                           R0 -1

PROTO_1:
        0 LOADNIL                          R2
        1 LOADNIL                          R3
        2 NEWCLOSURE                       R5 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R1
        6 CAPTURE                          VAL R0
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R4 K1 [pcall]
       10 CALL                             R4 1 2
       11 MOVE                             R2 R4
       12 MOVE                             R3 R5
       13 JUMPIF                           R2 ; [+33]
       14 GETUPVAL                         R4 2
       15 LOADK                            R5 K2 ["[AssetInsertTool] insertAssetAsync: ERROR: %*"]
       16 FASTCALL1                        TOSTRING R3 ; [+3]
       17 MOVE                             R8 R3
       18 GETIMPORT                        R7 K4 [tostring]
       20 CALL                             R7 1 1
       21 NAMECALL                         R5 R5 K5 ["format"]
       23 CALL                             R5 2 1
       24 CALL                             R4 1 0
       25 GETUPVAL                         R4 3
       26 CALL                             R4 0 1
       27 LOADK                            R6 K6 ["Failed to insert asset: %*"]
       28 FASTCALL1                        TOSTRING R3 ; [+3]
       29 MOVE                             R9 R3
       30 GETIMPORT                        R8 K4 [tostring]
       32 CALL                             R8 1 1
       33 NAMECALL                         R6 R6 K5 ["format"]
       35 CALL                             R6 2 1
       36 NAMECALL                         R4 R4 K7 ["addText"]
       38 CALL                             R4 2 1
       39 LOADB                            R6 1
       40 NAMECALL                         R4 R4 K8 ["setError"]
       42 CALL                             R4 2 1
       43 NAMECALL                         R4 R4 K9 ["build"]
       45 CALL                             R4 1 -1
       46 RETURN                           R4 -1
       47 GETTABLEKS                       R4 R3 K10 ["responseInfo"]
       49 JUMPIFNOT                        R4 ; [+26]
       50 GETTABLEKS                       R4 R3 K10 ["responseInfo"]
       52 DUPTABLE                         R5 K13 [{"tag", "assetName"}]
       53 GETTABLEKS                       R6 R4 K11 ["tag"]
       55 SETTABLEKS                       R6 R5 K11 ["tag"]
       57 GETTABLEKS                       R6 R4 K12 ["assetName"]
       59 SETTABLEKS                       R6 R5 K12 ["assetName"]
       61 GETUPVAL                         R6 3
       62 CALL                             R6 0 1
       63 GETTABLEKS                       R8 R3 K14 ["result"]
       65 NAMECALL                         R6 R6 K7 ["addText"]
       67 CALL                             R6 2 1
       68 MOVE                             R8 R5
       69 NAMECALL                         R6 R6 K15 ["setStructuredContent"]
       71 CALL                             R6 2 1
       72 NAMECALL                         R6 R6 K9 ["build"]
       74 CALL                             R6 1 -1
       75 RETURN                           R6 -1
       76 GETUPVAL                         R4 3
       77 CALL                             R4 0 1
       78 GETTABLEKS                       R6 R3 K14 ["result"]
       80 NAMECALL                         R4 R4 K7 ["addText"]
       82 CALL                             R4 2 1
       83 LOADB                            R6 1
       84 NAMECALL                         R4 R4 K8 ["setError"]
       86 CALL                             R4 2 1
       87 NAMECALL                         R4 R4 K9 ["build"]
       89 CALL                             R4 1 -1
       90 RETURN                           R4 -1

PROTO_2:
        0 LOADK                            R0 K0 ["Insert an asset into the scene by ID"]
        1 RETURN                           R0 1

PROTO_3:
        0 DUPTABLE                         R1 K2 [{"name", "arguments"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K3 ["AssetInsert"]
        4 SETTABLEKS                       R2 R1 K0 ["name"]
        6 DUPTABLE                         R2 K6 [{"assetId", "datamodel_type"}]
        7 GETUPVAL                         R3 1
        8 SETTABLEKS                       R3 R2 K4 ["assetId"]
       10 GETUPVAL                         R4 2
       11 GETTABLEKS                       R4 R4 K7 ["FFlagAssistantEditDataModelDuringPlay"]
       13 JUMPIFNOT                        R4 ; [+6]
       14 GETUPVAL                         R3 3
       15 GETTABLEKS                       R3 R3 K8 ["Types"]
       17 GETTABLEKS                       R3 R3 K9 ["Edit"]
       19 JUMP                             ; [+1]
       20 LOADNIL                          R3
       21 SETTABLEKS                       R3 R2 K5 ["datamodel_type"]
       23 SETTABLEKS                       R2 R1 K1 ["arguments"]
       25 RETURN                           R1 1

PROTO_4:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 NEWTABLE                         R2 0 1
        7 MOVE                             R3 R1
        8 SETLIST                          R2 R3 1 [1]
       10 RETURN                           R2 1

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["net"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["new"]
        5 MOVE                             R3 R1
        6 CALL                             R2 1 1
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          VAL R2
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U3
       12 GETUPVAL                         R4 4
       13 GETTABLEKS                       R4 R4 K2 ["define"]
       15 CALL                             R4 0 1
       16 GETUPVAL                         R6 5
       17 GETTABLEKS                       R6 R6 K3 ["AssetInsert"]
       19 NAMECALL                         R4 R4 K4 ["setName"]
       21 CALL                             R4 2 1
       22 GETUPVAL                         R6 5
       23 GETTABLEKS                       R6 R6 K5 ["replaceTokens"]
       25 LOADK                            R7 K6 ["Inserts an asset into the game by its numeric Roblox asset ID.\nUse this tool when you have a specific asset ID to insert directly, rather than searching the Creator Store.\nThe asset will be loaded, validated, and placed in the scene.\nAlways provide assetName when you know the name of the asset (e.g. from search results or user request). The inserted instance will be named using assetName — if omitted, it defaults to a generic name.\nSupports models, meshes, images/decals, audio, video, animations, and packages.\n"]
       26 CALL                             R6 1 -1
       27 NAMECALL                         R4 R4 K7 ["setDescription"]
       29 CALL                             R4 -1 1
       30 LOADK                            R6 K8 ["assetId"]
       31 DUPTABLE                         R7 K13 [{["type"] = "string", ["description"] = "Numeric Roblox asset ID to insert."}]
       32 NAMECALL                         R4 R4 K14 ["addArgument"]
       34 CALL                             R4 3 1
       35 LOADK                            R6 K15 ["assetName"]
       36 DUPTABLE                         R7 K17 [{["type"] = "string", ["description"] = "Name for the inserted instance in the game tree. Always provide this when you know the asset name (e.g. from search_asset results). If omitted, defaults to a generic name."}]
       37 NAMECALL                         R4 R4 K18 ["addOptionalArgument"]
       39 CALL                             R4 3 1
       40 LOADK                            R6 K19 ["assetType"]
       41 DUPTABLE                         R7 K22 [{["type"] = "string", ["enum"], ["description"] = "Asset type hint. If provided, skips the metadata API lookup and uses this type directly. Use when the caller already knows the asset type (e.g. from inventory search results). 'Image' and 'Decal' both insert as a Decal instance."}]
       42 NEWTABLE                         R8 0 9
       44 LOADK                            R9 K23 ["Model"]
       45 LOADK                            R10 K24 ["Package"]
       46 LOADK                            R11 K25 ["Mesh"]
       47 LOADK                            R12 K26 ["MeshPart"]
       48 LOADK                            R13 K27 ["Image"]
       49 LOADK                            R14 K28 ["Decal"]
       50 LOADK                            R15 K29 ["Audio"]
       51 LOADK                            R16 K30 ["Video"]
       52 LOADK                            R17 K31 ["Animation"]
       53 SETLIST                          R8 R9 9 [1]
       55 SETTABLEKS                       R8 R7 K20 ["enum"]
       57 NAMECALL                         R4 R4 K18 ["addOptionalArgument"]
       59 CALL                             R4 3 1
       60 LOADK                            R6 K32 ["parentPath"]
       61 DUPTABLE                         R7 K34 [{["type"] = "string", ["description"] = "DataModel path to parent the asset under (e.g. game.Workspace.Folder1). Defaults to workspace."}]
       62 NAMECALL                         R4 R4 K18 ["addOptionalArgument"]
       64 CALL                             R4 3 1
       65 MOVE                             R6 R3
       66 NAMECALL                         R4 R4 K35 ["setHandler"]
       68 CALL                             R4 2 1
       69 LOADK                            R6 K36 ["Insert Asset"]
       70 NAMECALL                         R4 R4 K37 ["setTitle"]
       72 CALL                             R4 2 1
       73 DUPTABLE                         R6 K45 [{["title"] = "Insert Asset", ["readOnlyHint"] = False, ["destructiveHint"] = False, ["idempotentHint"] = False, ["openWorldHint"] = True}]
       74 NAMECALL                         R4 R4 K46 ["setAnnotations"]
       76 CALL                             R4 2 1
       77 NAMECALL                         R4 R4 K47 ["build"]
       79 CALL                             R4 1 1
       80 DUPTABLE                         R5 K52 [{["command"] = "insert_asset", ["getDescription"], ["runToolChain"]}]
       81 DUPCLOSURE                       R6 K53 [PROTO_2]
       82 SETTABLEKS                       R6 R5 K50 ["getDescription"]
       84 DUPCLOSURE                       R6 K54 [PROTO_4]
       85 CAPTURE                          UPVAL U5
       86 CAPTURE                          UPVAL U6
       87 CAPTURE                          UPVAL U7
       88 SETTABLEKS                       R6 R5 K51 ["runToolChain"]
       90 DUPTABLE                         R6 K58 [{"availableDataModelTypes", "definition", "slashCommands"}]
       91 GETUPVAL                         R8 6
       92 GETTABLEKS                       R8 R8 K59 ["FFlagAssistantEditDataModelDuringPlay"]
       94 JUMPIFNOT                        R8 ; [+10]
       95 NEWTABLE                         R7 0 1
       97 GETUPVAL                         R8 7
       98 GETTABLEKS                       R8 R8 K60 ["Types"]
      100 GETTABLEKS                       R8 R8 K61 ["Edit"]
      102 SETLIST                          R7 R8 1 [1]
      104 JUMP                             ; [+1]
      105 LOADNIL                          R7
      106 SETTABLEKS                       R7 R6 K55 ["availableDataModelTypes"]
      108 SETTABLEKS                       R4 R6 K56 ["definition"]
      110 NEWTABLE                         R7 0 1
      112 MOVE                             R8 R5
      113 SETLIST                          R7 R8 1 [1]
      115 SETTABLEKS                       R7 R6 K57 ["slashCommands"]
      117 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Remotes"]
       11 GETTABLEKS                       R2 R2 K7 ["AssetInsertRemotes"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Util"]
       18 GETTABLEKS                       R3 R3 K9 ["AssetManagement"]
       20 GETTABLEKS                       R3 R3 K10 ["AssetManagementUtils"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Util"]
       27 GETTABLEKS                       R4 R4 K11 ["DataModelType"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K12 ["Flags"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K13 ["Parent"]
       39 GETTABLEKS                       R6 R6 K14 ["ModelContextProtocol"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K8 ["Util"]
       46 GETTABLEKS                       R7 R7 K15 ["NetworkingIdentity"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K5 [require]
       51 GETTABLEKS                       R8 R0 K16 ["Tools"]
       53 GETTABLEKS                       R8 R8 K17 ["ToolTypes"]
       55 CALL                             R7 1 1
       56 GETIMPORT                        R8 K5 [require]
       58 GETTABLEKS                       R9 R0 K18 ["Types"]
       60 CALL                             R8 1 1
       61 GETTABLEKS                       R9 R5 K8 ["Util"]
       63 GETTABLEKS                       R9 R9 K19 ["ToolBuilder"]
       65 GETTABLEKS                       R10 R5 K8 ["Util"]
       67 GETTABLEKS                       R10 R10 K20 ["ToolResult"]
       69 GETTABLEKS                       R11 R7 K21 ["ToolNames"]
       71 GETTABLEKS                       R12 R2 K22 ["debugPrint"]
       73 DUPCLOSURE                       R13 K23 [PROTO_5]
       74 CAPTURE                          VAL R1
       75 CAPTURE                          VAL R6
       76 CAPTURE                          VAL R12
       77 CAPTURE                          VAL R10
       78 CAPTURE                          VAL R9
       79 CAPTURE                          VAL R11
       80 CAPTURE                          VAL R4
       81 CAPTURE                          VAL R3
       82 RETURN                           R13 1
