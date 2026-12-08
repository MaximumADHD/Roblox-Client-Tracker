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
        0 LOADB                            R1 0
        1 JUMPIFEQKNIL                     R0 ; [+10]
        3 GETTABLEKS                       R2 R0 K0 ["status"]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["Materialized"]
        8 JUMPIFEQ                         R2 R3 ; [+2]
       10 LOADB                            R1 0 +1
       11 LOADB                            R1 1
       12 RETURN                           R1 1

PROTO_2:
        0 NEWTABLE                         R2 4 0
        2 SETTABLEKS                       R0 R2 K0 ["RBX_Gen3dMeshPrompt"]
        4 GETTABLEKS                       R3 R1 K1 ["output"]
        6 SETTABLEKS                       R3 R2 K2 ["RBX_Gen3dMeshOutput"]
        8 GETUPVAL                         R3 0
        9 GETTABLEKS                       R5 R1 K3 ["parts"]
       11 NAMECALL                         R3 R3 K4 ["JSONEncode"]
       13 CALL                             R3 2 1
       14 SETTABLEKS                       R3 R2 K5 ["RBX_Gen3dMeshParts"]
       16 GETTABLEKS                       R3 R1 K6 ["maxTriangles"]
       18 SETTABLEKS                       R3 R2 K7 ["RBX_Gen3dMeshMaxTriangles"]
       20 RETURN                           R2 1

PROTO_3:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["table"] ; [+3]
        7 LOADNIL                          R1
        8 RETURN                           R1 1
        9 LENGTH                           R1 R0
       10 JUMPIFNOTEQKN                    R1 K3 [0] ; [+3]
       12 LOADNIL                          R1
       13 RETURN                           R1 1
       14 GETIMPORT                        R1 K5 [table.create]
       16 LENGTH                           R2 R0
       17 CALL                             R1 1 1
       18 MOVE                             R2 R0
       19 LOADNIL                          R3
       20 LOADNIL                          R4
       21 FORGPREP                         R2
       22 FASTCALL1                        TYPEOF R6 ; [+3]
       23 MOVE                             R8 R6
       24 GETIMPORT                        R7 K1 [typeof]
       26 CALL                             R7 1 1
       27 JUMPIFEQKS                       R7 K6 ["string"] ; [+3]
       29 LOADNIL                          R7
       30 RETURN                           R7 1
       31 SETTABLE                         R6 R1 R5
       32 FORGLOOP                         R2 2 ; [-11]
       34 RETURN                           R1 1

PROTO_4:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["table"] ; [+3]
        7 LOADNIL                          R1
        8 RETURN                           R1 1
        9 GETTABLEKS                       R1 R0 K3 ["type"]
       11 JUMPIFNOTEQKS                    R1 K4 ["auto"] ; [+3]
       13 DUPTABLE                         R1 K5 [{["type"] = "auto"}]
       14 RETURN                           R1 1
       15 GETTABLEKS                       R1 R0 K3 ["type"]
       17 JUMPIFNOTEQKS                    R1 K6 ["one"] ; [+3]
       19 DUPTABLE                         R1 K7 [{["type"] = "one"}]
       20 RETURN                           R1 1
       21 GETTABLEKS                       R1 R0 K3 ["type"]
       23 JUMPIFNOTEQKS                    R1 K8 ["number"] ; [+26]
       25 GETTABLEKS                       R1 R0 K9 ["count"]
       27 FASTCALL1                        TYPEOF R1 ; [+3]
       28 MOVE                             R3 R1
       29 GETIMPORT                        R2 K1 [typeof]
       31 CALL                             R2 1 1
       32 JUMPIFNOTEQKS                    R2 K8 ["number"] ; [+11]
       34 LOADN                            R2 2
       35 JUMPIFLT                         R1 R2 ; [+8]
       37 GETUPVAL                         R2 0
       38 GETTABLEKS                       R2 R2 K10 ["MeshGenConstants"]
       40 GETTABLEKS                       R2 R2 K11 ["MAX_PARTS"]
       42 JUMPIFNOTLT                      R2 R1 ; [+3]
       44 LOADNIL                          R2
       45 RETURN                           R2 1
       46 DUPTABLE                         R2 K12 [{["type"] = "number", ["count"]}]
       47 SETTABLEKS                       R1 R2 K9 ["count"]
       49 RETURN                           R2 1
       50 GETTABLEKS                       R1 R0 K3 ["type"]
       52 JUMPIFNOTEQKS                    R1 K13 ["custom"] ; [+12]
       54 GETUPVAL                         R1 1
       55 GETTABLEKS                       R2 R0 K14 ["names"]
       57 CALL                             R1 1 1
       58 JUMPIFNOT                        R1 ; [+4]
       59 DUPTABLE                         R2 K15 [{["type"] = "custom", ["names"]}]
       60 SETTABLEKS                       R1 R2 K14 ["names"]
       62 RETURN                           R2 1
       63 LOADNIL                          R2
       64 RETURN                           R2 1
       65 LOADNIL                          R1
       66 RETURN                           R1 1

PROTO_5:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["number"] ; [+18]
        7 MODK                             R1 R0 K3 [1]
        8 JUMPIFNOTEQKN                    R1 K4 [0] ; [+15]
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K5 ["MeshGenConstants"]
       13 GETTABLEKS                       R1 R1 K6 ["MAX_TRIANGLES_LOWER_BOUND"]
       15 JUMPIFLT                         R0 R1 ; [+8]
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K5 ["MeshGenConstants"]
       20 GETTABLEKS                       R1 R1 K7 ["MAX_TRIANGLES_UPPER_BOUND"]
       22 JUMPIFNOTLT                      R1 R0 ; [+3]
       24 LOADNIL                          R1
       25 RETURN                           R1 1
       26 RETURN                           R0 1

PROTO_6:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["string"] ; [+3]
        7 LOADNIL                          R1
        8 RETURN                           R1 1
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K3 ["JSONDecode"]
       12 GETUPVAL                         R3 0
       13 MOVE                             R4 R0
       14 FASTPCALL                        pcall 3 ; [+2]
       15 GETIMPORT                        R1 K5 [pcall]
       17 CALL                             R1 3 2
       18 JUMPIFNOT                        R1 ; [+4]
       19 GETUPVAL                         R3 1
       20 MOVE                             R4 R2
       21 CALL                             R3 1 1
       22 RETURN                           R3 1
       23 LOADNIL                          R3
       24 RETURN                           R3 1

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["RBX_Gen3dMeshPrompt"]
        2 GETTABLEKS                       R2 R0 K1 ["RBX_Gen3dMeshOutput"]
        4 FASTCALL1                        TYPEOF R1 ; [+3]
        5 MOVE                             R5 R1
        6 GETIMPORT                        R4 K3 [typeof]
        8 CALL                             R4 1 1
        9 JUMPIFNOTEQKS                    R4 K4 ["string"] ; [+3]
       11 MOVE                             R3 R1
       12 JUMP                             ; [+1]
       13 LOADK                            R3 K5 [""]
       14 DUPTABLE                         R4 K9 [{"output", "parts", "maxTriangles"}]
       15 FASTCALL1                        TYPEOF R2 ; [+3]
       16 MOVE                             R7 R2
       17 GETIMPORT                        R6 K3 [typeof]
       19 CALL                             R6 1 1
       20 JUMPIFNOTEQKS                    R6 K4 ["string"] ; [+3]
       22 MOVE                             R5 R2
       23 JUMP                             ; [+3]
       24 GETUPVAL                         R5 0
       25 GETTABLEKS                       R5 R5 K6 ["output"]
       27 SETTABLEKS                       R5 R4 K6 ["output"]
       29 GETTABLEKS                       R6 R0 K10 ["RBX_Gen3dMeshParts"]
       31 FASTCALL1                        TYPEOF R6 ; [+3]
       32 MOVE                             R8 R6
       33 GETIMPORT                        R7 K3 [typeof]
       35 CALL                             R7 1 1
       36 JUMPIFEQKS                       R7 K4 ["string"] ; [+3]
       38 LOADNIL                          R5
       39 JUMP                             ; [+16]
       40 GETUPVAL                         R8 1
       41 GETTABLEKS                       R8 R8 K11 ["JSONDecode"]
       43 GETUPVAL                         R9 1
       44 MOVE                             R10 R6
       45 FASTPCALL                        pcall 3 ; [+2]
       46 GETIMPORT                        R7 K13 [pcall]
       48 CALL                             R7 3 2
       49 JUMPIFNOT                        R7 ; [+5]
       50 GETUPVAL                         R9 2
       51 MOVE                             R10 R8
       52 CALL                             R9 1 1
       53 MOVE                             R5 R9
       54 JUMP                             ; [+1]
       55 LOADNIL                          R5
       56 JUMPIF                           R5 ; [+3]
       57 GETUPVAL                         R5 0
       58 GETTABLEKS                       R5 R5 K7 ["parts"]
       60 SETTABLEKS                       R5 R4 K7 ["parts"]
       62 GETTABLEKS                       R6 R0 K14 ["RBX_Gen3dMeshMaxTriangles"]
       64 FASTCALL1                        TYPEOF R6 ; [+3]
       65 MOVE                             R8 R6
       66 GETIMPORT                        R7 K3 [typeof]
       68 CALL                             R7 1 1
       69 JUMPIFNOTEQKS                    R7 K15 ["number"] ; [+18]
       71 MODK                             R7 R6 K16 [1]
       72 JUMPIFNOTEQKN                    R7 K17 [0] ; [+15]
       74 GETUPVAL                         R7 3
       75 GETTABLEKS                       R7 R7 K18 ["MeshGenConstants"]
       77 GETTABLEKS                       R7 R7 K19 ["MAX_TRIANGLES_LOWER_BOUND"]
       79 JUMPIFLT                         R6 R7 ; [+8]
       81 GETUPVAL                         R7 3
       82 GETTABLEKS                       R7 R7 K18 ["MeshGenConstants"]
       84 GETTABLEKS                       R7 R7 K20 ["MAX_TRIANGLES_UPPER_BOUND"]
       86 JUMPIFNOTLT                      R7 R6 ; [+3]
       88 LOADNIL                          R5
       89 JUMP                             ; [+1]
       90 MOVE                             R5 R6
       91 JUMPIF                           R5 ; [+3]
       92 GETUPVAL                         R5 0
       93 GETTABLEKS                       R5 R5 K8 ["maxTriangles"]
       95 SETTABLEKS                       R5 R4 K8 ["maxTriangles"]
       97 RETURN                           R3 2

PROTO_8:
        0 LOADB                            R1 1
        1 GETTABLEKS                       R2 R0 K0 ["status"]
        3 JUMPIFEQKS                       R2 K1 ["Pending"] ; [+7]
        5 GETTABLEKS                       R2 R0 K0 ["status"]
        7 JUMPIFEQKS                       R2 K2 ["Generating"] ; [+2]
        9 LOADB                            R1 0 +1
       10 LOADB                            R1 1
       11 RETURN                           R1 1

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["generation"]
        2 JUMPIFNOT                        R1 ; [+45]
        3 LOADB                            R2 0
        4 JUMPIFEQKNIL                     R1 ; [+18]
        6 LOADB                            R2 1
        7 GETTABLEKS                       R3 R1 K1 ["status"]
        9 GETUPVAL                         R4 0
       10 GETTABLEKS                       R4 R4 K2 ["Generating"]
       12 JUMPIFEQ                         R3 R4 ; [+10]
       14 GETTABLEKS                       R3 R1 K1 ["status"]
       16 GETUPVAL                         R4 0
       17 GETTABLEKS                       R4 R4 K3 ["Materializing"]
       19 JUMPIFEQ                         R3 R4 ; [+2]
       21 LOADB                            R2 0 +1
       22 LOADB                            R2 1
       23 JUMPIFNOT                        R2 ; [+2]
       24 DUPTABLE                         R2 K7 [{["status"] = "running", ["message"] = "Generating..."}]
       25 RETURN                           R2 1
       26 LOADB                            R2 0
       27 JUMPIFEQKNIL                     R1 ; [+10]
       29 GETTABLEKS                       R3 R1 K1 ["status"]
       31 GETUPVAL                         R4 0
       32 GETTABLEKS                       R4 R4 K8 ["Materialized"]
       34 JUMPIFEQ                         R3 R4 ; [+2]
       36 LOADB                            R2 0 +1
       37 LOADB                            R2 1
       38 JUMPIFNOT                        R2 ; [+7]
       39 DUPTABLE                         R2 K12 [{["status"] = "succeeded", ["message"] = "Finished", ["actions"]}]
       40 GETUPVAL                         R3 1
       41 GETTABLEKS                       R3 R3 K13 ["RESULT_BOX_ACTIONS"]
       43 SETTABLEKS                       R3 R2 K11 ["actions"]
       45 RETURN                           R2 1
       46 DUPTABLE                         R2 K16 [{["status"] = "failed", ["message"] = "Generation failed"}]
       47 RETURN                           R2 1
       48 GETTABLEKS                       R2 R0 K17 ["referenceSlots"]
       50 LENGTH                           R3 R2
       51 JUMPIFNOTEQKN                    R3 K18 [0] ; [+3]
       53 DUPTABLE                         R3 K21 [{["status"] = "pending", ["message"] = "Generate mesh"}]
       54 RETURN                           R3 1
       55 LOADB                            R3 0
       56 MOVE                             R4 R2
       57 LOADNIL                          R5
       58 LOADNIL                          R6
       59 FORGPREP                         R4
       60 LOADB                            R9 1
       61 GETTABLEKS                       R10 R8 K1 ["status"]
       63 JUMPIFEQKS                       R10 K22 ["Pending"] ; [+7]
       65 GETTABLEKS                       R10 R8 K1 ["status"]
       67 JUMPIFEQKS                       R10 K2 ["Generating"] ; [+2]
       69 LOADB                            R9 0 +1
       70 LOADB                            R9 1
       71 JUMPIFNOT                        R9 ; [+2]
       72 DUPTABLE                         R9 K24 [{["status"] = "running", ["message"] = "Generating preview"}]
       73 RETURN                           R9 1
       74 MOVE                             R9 R3
       75 JUMPIF                           R9 ; [+6]
       76 GETTABLEKS                       R10 R8 K1 ["status"]
       78 JUMPIFEQKS                       R10 K25 ["Ready"] ; [+2]
       80 LOADB                            R9 0 +1
       81 LOADB                            R9 1
       82 MOVE                             R3 R9
       83 FORGLOOP                         R4 2 ; [-24]
       85 JUMPIFNOT                        R3 ; [+2]
       86 DUPTABLE                         R4 K27 [{["status"] = "pending", ["message"] = "Select preview"}]
       87 RETURN                           R4 1
       88 DUPTABLE                         R4 K16 [{["status"] = "failed", ["message"] = "Generation failed"}]
       89 RETURN                           R4 1

PROTO_10:
        0 LOADK                            R4 K0 ["Gen3dMeshPopup"]
        1 MOVE                             R5 R1
        2 NAMECALL                         R2 R0 K1 ["SetItem"]
        4 CALL                             R2 3 0
        5 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_12:
        0 LOADK                            R6 K0 ["Gen3dMeshSessionIntent:%*:%*"]
        1 MOVE                             R8 R1
        2 MOVE                             R9 R2
        3 NAMECALL                         R6 R6 K1 ["format"]
        5 CALL                             R6 3 1
        6 MOVE                             R7 R3
        7 NAMECALL                         R4 R0 K2 ["OnInvoke"]
        9 CALL                             R4 3 1
       10 NEWCLOSURE                       R5 P0
       11 CAPTURE                          VAL R4
       12 RETURN                           R5 1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_14:
        0 LOADK                            R4 K0 ["Gen3dMeshPopup"]
        1 NAMECALL                         R2 R0 K1 ["GetItem"]
        3 CALL                             R2 2 1
        4 JUMPIFEQKNIL                     R2 ; [+4]
        6 MOVE                             R3 R1
        7 MOVE                             R4 R2
        8 CALL                             R3 1 0
        9 LOADK                            R5 K0 ["Gen3dMeshPopup"]
       10 MOVE                             R6 R1
       11 NAMECALL                         R3 R0 K2 ["OnSetItem"]
       13 CALL                             R3 3 1
       14 NEWCLOSURE                       R4 P0
       15 CAPTURE                          VAL R3
       16 RETURN                           R4 1

PROTO_15:
        0 PREPVARARGS                      3
        1 LOADK                            R5 K0 ["Gen3dMeshSessionIntent:%*:%*"]
        2 MOVE                             R7 R1
        3 MOVE                             R8 R2
        4 NAMECALL                         R5 R5 K1 ["format"]
        6 CALL                             R5 3 1
        7 GETVARARGS                       R6 -1
        8 NAMECALL                         R3 R0 K2 ["Invoke"]
       10 CALL                             R3 -1 0
       11 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Gen3d"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Gen3dCore"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K12 ["Src"]
       24 GETTABLEKS                       R4 R4 K13 ["Util"]
       26 GETTABLEKS                       R4 R4 K14 ["BoxSessionsViewModel"]
       28 CALL                             R3 1 1
       29 GETTABLEKS                       R4 R2 K15 ["Gen3dTypes"]
       31 GETTABLEKS                       R4 R4 K16 ["Enums"]
       33 GETTABLEKS                       R4 R4 K17 ["PreviewState"]
       35 GETTABLEKS                       R5 R3 K18 ["create"]
       37 LOADK                            R6 K19 ["Mesh"]
       38 CALL                             R5 1 1
       39 DUPTABLE                         R6 K28 [{["Prompt"] = "RBX_Gen3dMeshPrompt", ["Output"] = "RBX_Gen3dMeshOutput", ["Parts"] = "RBX_Gen3dMeshParts", ["MaxTriangles"] = "RBX_Gen3dMeshMaxTriangles"}]
       40 DUPTABLE                         R7 K49 [{["SetPrompt"] = "setPrompt", ["AddPromptImage"] = "addPromptImage", ["RemovePromptImage"] = "removePromptImage", ["SetOptions"] = "setOptions", ["GenerateReferences"] = "generateReferences", ["SelectReference"] = "selectReference", ["Generate"] = "generate", ["Cancel"] = "cancel", ["Discard"] = "discard", ["Close"] = "close"}]
       41 DUPTABLE                         R8 K52 [{["type"] = "auto"}]
       42 GETIMPORT                        R9 K55 [table.freeze]
       44 DUPTABLE                         R10 K59 [{["imageIds"], ["isLoading"] = False}]
       45 GETIMPORT                        R11 K55 [table.freeze]
       47 NEWTABLE                         R12 0 0
       49 CALL                             R11 1 1
       50 SETTABLEKS                       R11 R10 K56 ["imageIds"]
       52 CALL                             R9 1 1
       53 GETIMPORT                        R10 K55 [table.freeze]
       55 DUPTABLE                         R11 K64 [{["output"] = "meshAndTexture", ["parts"], ["maxTriangles"]}]
       56 GETIMPORT                        R12 K55 [table.freeze]
       58 MOVE                             R13 R8
       59 CALL                             R12 1 1
       60 SETTABLEKS                       R12 R11 K62 ["parts"]
       62 GETTABLEKS                       R12 R2 K65 ["MeshGenConstants"]
       64 GETTABLEKS                       R12 R12 K66 ["DEFAULT_MAX_TRIANGLES"]
       66 SETTABLEKS                       R12 R11 K63 ["maxTriangles"]
       68 CALL                             R10 1 1
       69 DUPCLOSURE                       R11 K67 [PROTO_0]
       70 CAPTURE                          VAL R4
       71 DUPCLOSURE                       R12 K68 [PROTO_1]
       72 CAPTURE                          VAL R4
       73 DUPCLOSURE                       R13 K69 [PROTO_2]
       74 CAPTURE                          VAL R0
       75 DUPCLOSURE                       R14 K70 [PROTO_3]
       76 DUPCLOSURE                       R15 K71 [PROTO_4]
       77 CAPTURE                          VAL R2
       78 CAPTURE                          VAL R14
       79 DUPCLOSURE                       R16 K72 [PROTO_5]
       80 CAPTURE                          VAL R2
       81 DUPCLOSURE                       R17 K73 [PROTO_6]
       82 CAPTURE                          VAL R0
       83 CAPTURE                          VAL R15
       84 DUPCLOSURE                       R18 K74 [PROTO_7]
       85 CAPTURE                          VAL R10
       86 CAPTURE                          VAL R0
       87 CAPTURE                          VAL R15
       88 CAPTURE                          VAL R2
       89 DUPCLOSURE                       R19 K75 [PROTO_8]
       90 DUPCLOSURE                       R20 K76 [PROTO_9]
       91 CAPTURE                          VAL R4
       92 CAPTURE                          VAL R3
       93 NEWTABLE                         R21 2 0
       95 DUPCLOSURE                       R22 K77 [PROTO_10]
       96 SETTABLEKS                       R22 R21 K78 ["publishPopup"]
       98 DUPCLOSURE                       R22 K79 [PROTO_12]
       99 SETTABLEKS                       R22 R21 K80 ["onSessionIntent"]
      101 NEWTABLE                         R22 2 0
      103 DUPCLOSURE                       R23 K81 [PROTO_14]
      104 SETTABLEKS                       R23 R22 K82 ["subscribePopup"]
      106 DUPCLOSURE                       R23 K83 [PROTO_15]
      107 SETTABLEKS                       R23 R22 K84 ["sendSessionIntent"]
      109 DUPTABLE                         R23 K102 [{["Model"], ["View"], ["Intents"], ["DEFAULT_OPTIONS"], ["NO_PROMPT_IMAGES"], ["MAX_PROMPT_IMAGES"] = 4, ["isInProgress"], ["isFinished"], ["BoxSessions"], ["toAttributes"], ["fromAttributes"], ["readParts"], ["readMaxTriangles"], ["getBoxState"], ["REFERENCE_COUNT"] = 3}]
      110 SETTABLEKS                       R21 R23 K85 ["Model"]
      112 SETTABLEKS                       R22 R23 K86 ["View"]
      114 SETTABLEKS                       R7 R23 K87 ["Intents"]
      116 SETTABLEKS                       R10 R23 K88 ["DEFAULT_OPTIONS"]
      118 SETTABLEKS                       R9 R23 K89 ["NO_PROMPT_IMAGES"]
      120 SETTABLEKS                       R11 R23 K92 ["isInProgress"]
      122 SETTABLEKS                       R12 R23 K93 ["isFinished"]
      124 SETTABLEKS                       R5 R23 K94 ["BoxSessions"]
      126 SETTABLEKS                       R13 R23 K95 ["toAttributes"]
      128 SETTABLEKS                       R18 R23 K96 ["fromAttributes"]
      130 SETTABLEKS                       R15 R23 K97 ["readParts"]
      132 SETTABLEKS                       R16 R23 K98 ["readMaxTriangles"]
      134 SETTABLEKS                       R20 R23 K99 ["getBoxState"]
      136 RETURN                           R23 1
