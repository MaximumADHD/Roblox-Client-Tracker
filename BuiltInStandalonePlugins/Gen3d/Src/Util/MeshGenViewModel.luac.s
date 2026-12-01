PROTO_0:
        0 LOADB                            R1 0
        1 JUMPIFEQKNIL                     R0 ; [+18]
        3 LOADB                            R1 1
        4 GETTABLEKS                       R2 R0 K0 ["status"]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K1 ["Generating"]
        9 JUMPIFEQ                         R2 R3 ; [+10]
       11 GETTABLEKS                       R2 R0 K0 ["status"]
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K2 ["Materializing"]
       16 JUMPIFEQ                         R2 R3 ; [+2]
       18 LOADB                            R1 0 +1
       19 LOADB                            R1 1
       20 RETURN                           R1 1

PROTO_1:
        0 LOADK                            R4 K0 ["Gen3dMeshViewModel"]
        1 MOVE                             R5 R1
        2 NAMECALL                         R2 R0 K1 ["SetItem"]
        4 CALL                             R2 3 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 LOADK                            R6 K0 ["Gen3dMeshIntent:"]
        1 MOVE                             R7 R1
        2 CONCAT                           R5 R6 R7
        3 MOVE                             R6 R2
        4 NAMECALL                         R3 R0 K1 ["OnInvoke"]
        6 CALL                             R3 3 1
        7 NEWCLOSURE                       R4 P0
        8 CAPTURE                          VAL R3
        9 RETURN                           R4 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_5:
        0 LOADK                            R4 K0 ["Gen3dMeshViewModel"]
        1 NAMECALL                         R2 R0 K1 ["GetItem"]
        3 CALL                             R2 2 1
        4 JUMPIFEQKNIL                     R2 ; [+4]
        6 MOVE                             R3 R1
        7 MOVE                             R4 R2
        8 CALL                             R3 1 0
        9 LOADK                            R5 K0 ["Gen3dMeshViewModel"]
       10 MOVE                             R6 R1
       11 NAMECALL                         R3 R0 K2 ["OnSetItem"]
       13 CALL                             R3 3 1
       14 NEWCLOSURE                       R4 P0
       15 CAPTURE                          VAL R3
       16 RETURN                           R4 1

PROTO_6:
        0 PREPVARARGS                      2
        1 LOADK                            R5 K0 ["Gen3dMeshIntent:"]
        2 MOVE                             R6 R1
        3 CONCAT                           R4 R5 R6
        4 GETVARARGS                       R5 -1
        5 NAMECALL                         R2 R0 K1 ["Invoke"]
        7 CALL                             R2 -1 0
        8 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Gen3dCore"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["Gen3dTypes"]
       16 GETTABLEKS                       R2 R2 K9 ["Enums"]
       18 GETTABLEKS                       R2 R2 K10 ["PreviewState"]
       20 DUPTABLE                         R3 K29 [{["SetPrompt"] = "setPrompt", ["AddPromptImage"] = "addPromptImage", ["RemovePromptImage"] = "removePromptImage", ["SetOptions"] = "setOptions", ["GenerateReferences"] = "generateReferences", ["SelectReference"] = "selectReference", ["Generate"] = "generate", ["Cancel"] = "cancel", ["Close"] = "close"}]
       21 DUPTABLE                         R4 K32 [{["type"] = "auto"}]
       22 GETIMPORT                        R5 K35 [table.freeze]
       24 DUPTABLE                         R6 K39 [{["imageIds"], ["isLoading"] = False}]
       25 GETIMPORT                        R7 K35 [table.freeze]
       27 NEWTABLE                         R8 0 0
       29 CALL                             R7 1 1
       30 SETTABLEKS                       R7 R6 K36 ["imageIds"]
       32 CALL                             R5 1 1
       33 GETIMPORT                        R6 K35 [table.freeze]
       35 DUPTABLE                         R7 K44 [{["output"] = "meshAndTexture", ["parts"], ["maxTriangles"]}]
       36 GETIMPORT                        R8 K35 [table.freeze]
       38 MOVE                             R9 R4
       39 CALL                             R8 1 1
       40 SETTABLEKS                       R8 R7 K42 ["parts"]
       42 GETTABLEKS                       R8 R1 K45 ["MeshGenConstants"]
       44 GETTABLEKS                       R8 R8 K46 ["DEFAULT_MAX_TRIANGLES"]
       46 SETTABLEKS                       R8 R7 K43 ["maxTriangles"]
       48 CALL                             R6 1 1
       49 DUPCLOSURE                       R7 K47 [PROTO_0]
       50 CAPTURE                          VAL R2
       51 NEWTABLE                         R8 2 0
       53 DUPCLOSURE                       R9 K48 [PROTO_1]
       54 SETTABLEKS                       R9 R8 K49 ["publish"]
       56 DUPCLOSURE                       R9 K50 [PROTO_3]
       57 SETTABLEKS                       R9 R8 K51 ["onIntent"]
       59 NEWTABLE                         R9 2 0
       61 DUPCLOSURE                       R10 K52 [PROTO_5]
       62 SETTABLEKS                       R10 R9 K53 ["subscribe"]
       64 DUPCLOSURE                       R10 K54 [PROTO_6]
       65 SETTABLEKS                       R10 R9 K55 ["sendIntent"]
       67 DUPTABLE                         R10 K66 [{["Model"], ["View"], ["Intents"], ["DEFAULT_OPTIONS"], ["NO_PROMPT_IMAGES"], ["MAX_PROMPT_IMAGES"] = 4, ["isInProgress"], ["REFERENCE_COUNT"] = 3}]
       68 SETTABLEKS                       R8 R10 K56 ["Model"]
       70 SETTABLEKS                       R9 R10 K57 ["View"]
       72 SETTABLEKS                       R3 R10 K58 ["Intents"]
       74 SETTABLEKS                       R6 R10 K59 ["DEFAULT_OPTIONS"]
       76 SETTABLEKS                       R5 R10 K60 ["NO_PROMPT_IMAGES"]
       78 SETTABLEKS                       R7 R10 K63 ["isInProgress"]
       80 RETURN                           R10 1
