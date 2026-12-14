PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETIMPORT                        R3 K1 [select]
        3 LOADN                            R4 2
        4 GETUPVAL                         R6 1
        5 GETTABLEKS                       R6 R6 K2 ["throwError"]
        7 MOVE                             R7 R0
        8 FASTPCALL                        pcall 2 ; [+2]
        9 GETIMPORT                        R5 K4 [pcall]
       11 CALL                             R5 2 -1
       12 CALL                             R3 -1 1
       13 MOVE                             R4 R1
       14 CALL                             R2 2 -1
       15 RETURN                           R2 -1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["type"]
        2 JUMPIFNOTEQKS                    R1 K1 ["custom"] ; [+4]
        4 GETTABLEKS                       R1 R0 K2 ["names"]
        6 RETURN                           R1 1
        7 GETTABLEKS                       R1 R0 K0 ["type"]
        9 JUMPIFNOTEQKS                    R1 K3 ["number"] ; [+19]
       11 GETIMPORT                        R1 K6 [table.create]
       13 GETTABLEKS                       R2 R0 K7 ["count"]
       15 CALL                             R1 1 1
       16 LOADN                            R4 1
       17 GETTABLEKS                       R2 R0 K7 ["count"]
       19 LOADN                            R3 1
       20 FORNPREP                         R2
       21 LOADK                            R5 K8 ["Part%*"]
       22 MOVE                             R7 R4
       23 NAMECALL                         R5 R5 K9 ["format"]
       25 CALL                             R5 2 1
       26 SETTABLE                         R5 R1 R4
       27 FORNLOOP                         R2
       28 RETURN                           R1 1
       29 LOADNIL                          R1
       30 RETURN                           R1 1

PROTO_2:
        0 LENGTH                           R3 R0
        1 LOADN                            R4 0
        2 JUMPIFLT                         R4 R3 ; [+2]
        4 LOADB                            R2 0 +1
        5 LOADB                            R2 1
        6 FASTCALL2K                       ASSERT R2 K0 ; [+4]
        8 LOADK                            R3 K0 ["No instances were loaded from the published asset"]
        9 GETIMPORT                        R1 K2 [assert]
       11 CALL                             R1 2 0
       12 LOADNIL                          R1
       13 GETTABLEN                        R2 R0 1
       14 LENGTH                           R3 R0
       15 JUMPIFNOTEQKN                    R3 K3 [1] ; [+8]
       17 LOADK                            R5 K4 ["PVInstance"]
       18 NAMECALL                         R3 R2 K5 ["IsA"]
       20 CALL                             R3 2 1
       21 JUMPIFNOT                        R3 ; [+2]
       22 MOVE                             R1 R2
       23 JUMP                             ; [+13]
       24 GETIMPORT                        R3 K8 [Instance.new]
       26 LOADK                            R4 K9 ["Model"]
       27 CALL                             R3 1 1
       28 MOVE                             R1 R3
       29 MOVE                             R3 R0
       30 LOADNIL                          R4
       31 LOADNIL                          R5
       32 FORGPREP                         R3
       33 SETTABLEKS                       R1 R7 K10 ["Parent"]
       35 FORGLOOP                         R3 2 ; [-3]
       37 LOADK                            R5 K9 ["Model"]
       38 NAMECALL                         R3 R1 K5 ["IsA"]
       40 CALL                             R3 2 1
       41 JUMPIFNOT                        R3 ; [+25]
       42 GETUPVAL                         R5 0
       43 GETTABLEKS                       R5 R5 K11 ["MeshGenConstants"]
       45 GETTABLEKS                       R5 R5 K12 ["WORLD_CHILD_NAME"]
       47 NAMECALL                         R3 R1 K13 ["FindFirstChild"]
       49 CALL                             R3 2 1
       50 JUMPIFNOT                        R3 ; [+16]
       51 LOADK                            R6 K9 ["Model"]
       52 NAMECALL                         R4 R3 K5 ["IsA"]
       54 CALL                             R4 2 1
       55 JUMPIFNOT                        R4 ; [+11]
       56 NAMECALL                         R4 R3 K14 ["GetChildren"]
       58 CALL                             R4 1 3
       59 FORGPREP                         R4
       60 SETTABLEKS                       R1 R8 K10 ["Parent"]
       62 FORGLOOP                         R4 2 ; [-3]
       64 NAMECALL                         R4 R3 K15 ["Destroy"]
       66 CALL                             R4 1 0
       67 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["CurrentCamera"]
        3 JUMPIFNOTEQKNIL                  R1 ; [+2]
        5 RETURN                           R0 0
        6 GETIMPORT                        R2 K3 [Instance.new]
        8 LOADK                            R3 K4 ["Model"]
        9 CALL                             R2 1 1
       10 SETTABLEKS                       R2 R0 K5 ["Parent"]
       12 NAMECALL                         R3 R2 K6 ["GetBoundingBox"]
       14 CALL                             R3 1 2
       15 LOADNIL                          R5
       16 SETTABLEKS                       R5 R0 K5 ["Parent"]
       18 NAMECALL                         R5 R2 K7 ["Destroy"]
       20 CALL                             R5 1 0
       21 GETUPVAL                         R5 1
       22 GETTABLEKS                       R5 R5 K8 ["PlacementOps"]
       24 GETTABLEKS                       R5 R5 K9 ["computeDropCFrame"]
       26 MOVE                             R6 R1
       27 MOVE                             R7 R4
       28 LOADK                            R8 K10 ["TerrainAndParts"]
       29 CALL                             R5 3 1
       30 NAMECALL                         R9 R0 K11 ["GetPivot"]
       32 CALL                             R9 1 1
       33 GETTABLEKS                       R11 R5 K12 ["Position"]
       35 GETTABLEKS                       R12 R3 K12 ["Position"]
       37 SUB                              R10 R11 R12
       38 ADD                              R8 R9 R10
       39 NAMECALL                         R6 R0 K13 ["PivotTo"]
       41 CALL                             R6 2 0
       42 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["PlacementOps"]
        3 GETTABLEKS                       R2 R2 K1 ["computeBoundsFromInstance"]
        5 MOVE                             R3 R0
        6 CALL                             R2 1 2
        7 GETTABLEKS                       R6 R1 K2 ["X"]
        9 GETTABLEKS                       R7 R3 K2 ["X"]
       11 DIV                              R5 R6 R7
       12 GETTABLEKS                       R7 R1 K3 ["Y"]
       14 GETTABLEKS                       R8 R3 K3 ["Y"]
       16 DIV                              R6 R7 R8
       17 GETTABLEKS                       R8 R1 K4 ["Z"]
       19 GETTABLEKS                       R9 R3 K4 ["Z"]
       21 DIV                              R7 R8 R9
       22 FASTCALL                         MATH_MIN ; [+2]
       23 GETIMPORT                        R4 K7 [math.min]
       25 CALL                             R4 3 1
       26 LOADN                            R5 0
       27 JUMPIFLE                         R4 R5 ; [+5]
       29 JUMPIFEQKN                       R4 K8 [Infinity] ; [+3]
       31 JUMPIFEQ                         R4 R4 ; [+2]
       33 RETURN                           R0 0
       34 LOADK                            R7 K9 ["Model"]
       35 NAMECALL                         R5 R0 K10 ["IsA"]
       37 CALL                             R5 2 1
       38 JUMPIFNOT                        R5 ; [+8]
       39 NAMECALL                         R8 R0 K11 ["GetScale"]
       41 CALL                             R8 1 1
       42 MUL                              R7 R8 R4
       43 NAMECALL                         R5 R0 K12 ["ScaleTo"]
       45 CALL                             R5 2 0
       46 RETURN                           R0 0
       47 LOADK                            R7 K13 ["BasePart"]
       48 NAMECALL                         R5 R0 K10 ["IsA"]
       50 CALL                             R5 2 1
       51 JUMPIFNOT                        R5 ; [+5]
       52 GETTABLEKS                       R5 R0 K14 ["Size"]
       54 MUL                              R5 R5 R4
       55 SETTABLEKS                       R5 R0 K14 ["Size"]
       57 RETURN                           R0 0

PROTO_5:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["rbxassetid://%*"]
        3 MOVE                             R5 R0
        4 NAMECALL                         R3 R3 K3 ["format"]
        6 CALL                             R3 2 1
        7 NAMECALL                         R1 R1 K4 ["GetObjectsAsync"]
        9 CALL                             R1 2 -1
       10 RETURN                           R1 -1

PROTO_6:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+4]
        7 GETTABLEKS                       R1 R0 K3 ["result"]
        9 JUMP                             ; [+1]
       10 LOADNIL                          R1
       11 FASTCALL1                        TYPEOF R1 ; [+3]
       12 MOVE                             R4 R1
       13 GETIMPORT                        R3 K1 [typeof]
       15 CALL                             R3 1 1
       16 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+4]
       18 GETTABLEKS                       R2 R1 K4 ["modelRbxmUrl"]
       20 RETURN                           R2 1
       21 LOADNIL                          R2
       22 RETURN                           R2 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 SETTABLE                         R2 R1 R0
        3 RETURN                           R0 1

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["parts"]
        2 GETTABLEKS                       R1 R1 K1 ["type"]
        4 JUMPIFNOTEQKS                    R1 K2 ["auto"] ; [+34]
        6 GETTABLEKS                       R1 R0 K3 ["textPrompt"]
        8 LOADK                            R3 K4 ["%S"]
        9 NAMECALL                         R1 R1 K5 ["match"]
       11 CALL                             R1 2 1
       12 JUMPIFNOTEQKNIL                  R1 ; [+3]
       14 LOADNIL                          R1
       15 RETURN                           R1 1
       16 GETUPVAL                         R2 0
       17 GETTABLEKS                       R2 R2 K6 ["suggestPartsAsync"]
       19 GETTABLEKS                       R3 R0 K3 ["textPrompt"]
       21 FASTPCALL                        pcall 2 ; [+2]
       22 GETIMPORT                        R1 K8 [pcall]
       24 CALL                             R1 2 2
       25 JUMPIF                           R1 ; [+12]
       26 GETIMPORT                        R3 K10 [error]
       28 FASTCALL1                        TOSTRING R2 ; [+3]
       29 MOVE                             R5 R2
       30 GETIMPORT                        R4 K12 [tostring]
       32 CALL                             R4 1 1
       33 GETUPVAL                         R5 1
       34 LOADB                            R6 1
       35 SETTABLE                         R6 R5 R4
       36 LOADN                            R5 0
       37 CALL                             R3 2 0
       38 RETURN                           R2 1
       39 GETUPVAL                         R1 2
       40 GETTABLEKS                       R2 R0 K0 ["parts"]
       42 CALL                             R1 1 1
       43 RETURN                           R1 1

PROTO_9:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+9]
        7 GETUPVAL                         R3 0
        8 GETTABLE                         R2 R3 R0
        9 JUMPIFNOT                        R2 ; [+5]
       10 GETIMPORT                        R2 K4 [error]
       12 MOVE                             R3 R0
       13 LOADN                            R4 0
       14 CALL                             R2 2 0
       15 GETIMPORT                        R2 K4 [error]
       17 GETUPVAL                         R3 1
       18 MOVE                             R4 R0
       19 MOVE                             R5 R1
       20 CALL                             R3 2 1
       21 LOADN                            R4 0
       22 CALL                             R2 2 0
       23 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R2 0
        1 GETIMPORT                        R3 K1 [select]
        3 LOADN                            R4 2
        4 GETUPVAL                         R6 1
        5 GETTABLEKS                       R6 R6 K2 ["throwError"]
        7 MOVE                             R7 R0
        8 FASTPCALL                        pcall 2 ; [+2]
        9 GETIMPORT                        R5 K4 [pcall]
       11 CALL                             R5 2 -1
       12 CALL                             R3 -1 1
       13 MOVE                             R4 R1
       14 CALL                             R2 2 1
       15 GETUPVAL                         R3 2
       16 LOADB                            R4 1
       17 SETTABLE                         R4 R3 R2
       18 RETURN                           R2 1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["postWorkflowEndpointGenerateModel"]
        3 DUPTABLE                         R1 K2 [{"body"}]
        4 DUPTABLE                         R2 K10 [{"textPrompt", "predefinedSchema", "schemaDefinition", "imageS3Url", "suggestedSize", "maxTriangleCount", "shouldGenerateTexture"}]
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K3 ["textPrompt"]
        8 SETTABLEKS                       R3 R2 K3 ["textPrompt"]
       10 GETUPVAL                         R4 2
       11 JUMPIFNOTEQKNIL                  R4 ; [+7]
       13 GETUPVAL                         R3 3
       14 GETTABLEKS                       R3 R3 K11 ["MeshGenConstants"]
       16 GETTABLEKS                       R3 R3 K12 ["PREDEFINED_SCHEMA_BODY"]
       18 JUMP                             ; [+1]
       19 LOADNIL                          R3
       20 SETTABLEKS                       R3 R2 K4 ["predefinedSchema"]
       22 GETUPVAL                         R3 2
       23 SETTABLEKS                       R3 R2 K5 ["schemaDefinition"]
       25 GETUPVAL                         R3 1
       26 GETTABLEKS                       R3 R3 K13 ["imageUrl"]
       28 SETTABLEKS                       R3 R2 K6 ["imageS3Url"]
       30 DUPTABLE                         R3 K17 [{"x", "y", "z"}]
       31 GETUPVAL                         R4 1
       32 GETTABLEKS                       R4 R4 K18 ["size"]
       34 GETTABLEKS                       R4 R4 K19 ["X"]
       36 SETTABLEKS                       R4 R3 K14 ["x"]
       38 GETUPVAL                         R4 1
       39 GETTABLEKS                       R4 R4 K18 ["size"]
       41 GETTABLEKS                       R4 R4 K20 ["Y"]
       43 SETTABLEKS                       R4 R3 K15 ["y"]
       45 GETUPVAL                         R4 1
       46 GETTABLEKS                       R4 R4 K18 ["size"]
       48 GETTABLEKS                       R4 R4 K21 ["Z"]
       50 SETTABLEKS                       R4 R3 K16 ["z"]
       52 SETTABLEKS                       R3 R2 K7 ["suggestedSize"]
       54 GETUPVAL                         R3 1
       55 GETTABLEKS                       R3 R3 K22 ["maxTriangles"]
       57 SETTABLEKS                       R3 R2 K8 ["maxTriangleCount"]
       59 GETUPVAL                         R3 1
       60 GETTABLEKS                       R3 R3 K23 ["generateTextures"]
       62 SETTABLEKS                       R3 R2 K9 ["shouldGenerateTexture"]
       64 SETTABLEKS                       R2 R1 K1 ["body"]
       66 CALL                             R0 1 1
       67 NAMECALL                         R0 R0 K24 ["sendAsync"]
       69 CALL                             R0 1 -1
       70 RETURN                           R0 -1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K0 ["callWithOptions"]
        6 NEWCLOSURE                       R3 P0
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          VAL R0
        9 CAPTURE                          VAL R1
       10 CAPTURE                          UPVAL U3
       11 NEWTABLE                         R4 0 0
       13 CALL                             R2 2 1
       14 GETTABLEKS                       R3 R2 K1 ["success"]
       16 JUMPIF                           R3 ; [+22]
       17 GETIMPORT                        R3 K3 [error]
       19 GETUPVAL                         R4 4
       20 GETIMPORT                        R5 K5 [select]
       22 LOADN                            R6 2
       23 GETUPVAL                         R8 1
       24 GETTABLEKS                       R8 R8 K6 ["throwError"]
       26 MOVE                             R9 R2
       27 FASTPCALL                        pcall 2 ; [+2]
       28 GETIMPORT                        R7 K8 [pcall]
       30 CALL                             R7 2 -1
       31 CALL                             R5 -1 1
       32 LOADK                            R6 K9 ["Mesh generation"]
       33 CALL                             R4 2 1
       34 GETUPVAL                         R5 5
       35 LOADB                            R6 1
       36 SETTABLE                         R6 R5 R4
       37 LOADN                            R5 0
       38 CALL                             R3 2 0
       39 GETTABLEKS                       R3 R2 K10 ["data"]
       41 GETTABLEKS                       R3 R3 K11 ["jobId"]
       43 LOADB                            R5 0
       44 FASTCALL1                        TYPEOF R3 ; [+3]
       45 MOVE                             R7 R3
       46 GETIMPORT                        R6 K13 [typeof]
       48 CALL                             R6 1 1
       49 JUMPIFNOTEQKS                    R6 K14 ["string"] ; [+5]
       51 JUMPIFNOTEQKS                    R3 K15 [""] ; [+2]
       53 LOADB                            R5 0 +1
       54 LOADB                            R5 1
       55 FASTCALL2K                       ASSERT R5 K16 ; [+4]
       57 LOADK                            R6 K16 ["Expected jobId in response from ModelGeneration.postWorkflowEndpointGenerateModel"]
       58 GETIMPORT                        R4 K18 [assert]
       60 CALL                             R4 2 0
       61 RETURN                           R3 1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getWorkflowEndpointGetModelGenerationStatus"]
        3 DUPTABLE                         R1 K2 [{"id"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["id"]
        7 CALL                             R0 1 1
        8 NAMECALL                         R0 R0 K3 ["sendAsync"]
       10 CALL                             R0 1 -1
       11 RETURN                           R0 -1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["callWithOptions"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 NEWTABLE                         R3 0 0
        8 CALL                             R1 2 1
        9 GETTABLEKS                       R2 R1 K1 ["success"]
       11 JUMPIF                           R2 ; [+33]
       12 DUPTABLE                         R2 K6 [{["ok"] = False, ["statusCode"], ["errorMessage"]}]
       13 GETTABLEKS                       R4 R1 K7 ["httpDetails"]
       15 JUMPIFNOT                        R4 ; [+5]
       16 GETTABLEKS                       R3 R1 K7 ["httpDetails"]
       18 GETTABLEKS                       R3 R3 K4 ["statusCode"]
       20 JUMP                             ; [+1]
       21 LOADNIL                          R3
       22 SETTABLEKS                       R3 R2 K4 ["statusCode"]
       24 GETUPVAL                         R3 2
       25 GETIMPORT                        R4 K9 [select]
       27 LOADN                            R5 2
       28 GETUPVAL                         R7 0
       29 GETTABLEKS                       R7 R7 K10 ["throwError"]
       31 MOVE                             R8 R1
       32 FASTPCALL                        pcall 2 ; [+2]
       33 GETIMPORT                        R6 K12 [pcall]
       35 CALL                             R6 2 -1
       36 CALL                             R4 -1 1
       37 LOADK                            R5 K13 ["Mesh generation"]
       38 CALL                             R3 2 1
       39 GETUPVAL                         R4 3
       40 LOADB                            R5 1
       41 SETTABLE                         R5 R4 R3
       42 SETTABLEKS                       R3 R2 K5 ["errorMessage"]
       44 RETURN                           R2 1
       45 DUPTABLE                         R2 K17 [{["ok"] = True, ["statusCode"], ["status"], ["modelRbxmUrl"]}]
       46 GETTABLEKS                       R3 R1 K7 ["httpDetails"]
       48 GETTABLEKS                       R3 R3 K4 ["statusCode"]
       50 SETTABLEKS                       R3 R2 K4 ["statusCode"]
       52 GETTABLEKS                       R3 R1 K18 ["data"]
       54 GETTABLEKS                       R3 R3 K15 ["status"]
       56 SETTABLEKS                       R3 R2 K15 ["status"]
       58 GETTABLEKS                       R4 R1 K18 ["data"]
       60 FASTCALL1                        TYPEOF R4 ; [+3]
       61 MOVE                             R7 R4
       62 GETIMPORT                        R6 K20 [typeof]
       64 CALL                             R6 1 1
       65 JUMPIFNOTEQKS                    R6 K21 ["table"] ; [+4]
       67 GETTABLEKS                       R5 R4 K22 ["result"]
       69 JUMP                             ; [+1]
       70 LOADNIL                          R5
       71 FASTCALL1                        TYPEOF R5 ; [+3]
       72 MOVE                             R7 R5
       73 GETIMPORT                        R6 K20 [typeof]
       75 CALL                             R6 1 1
       76 JUMPIFNOTEQKS                    R6 K21 ["table"] ; [+4]
       78 GETTABLEKS                       R3 R5 K16 ["modelRbxmUrl"]
       80 JUMP                             ; [+1]
       81 LOADNIL                          R3
       82 SETTABLEKS                       R3 R2 K16 ["modelRbxmUrl"]
       84 RETURN                           R2 1

PROTO_15:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["startRecording"]
        3 MOVE                             R3 R1
        4 GETUPVAL                         R4 1
        5 LOADK                            R6 K1 ["MeshGen"]
        6 LOADK                            R7 K2 ["InsertWaypoint"]
        7 NAMECALL                         R4 R4 K3 ["getText"]
        9 CALL                             R4 3 -1
       10 CALL                             R2 -1 0
       11 GETUPVAL                         R2 2
       12 SETTABLEKS                       R2 R0 K4 ["Parent"]
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K5 ["endRecording"]
       17 MOVE                             R3 R1
       18 CALL                             R2 1 0
       19 RETURN                           R0 0

PROTO_16:
        0 GETTABLEKS                       R1 R0 K0 ["modelRbxmUrl"]
        2 RETURN                           R1 1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["MeshGen"]
        2 JUMPIFNOTEQKS                    R0 K1 ["UserCancelled"] ; [+3]
        4 MOVE                             R4 R0
        5 JUMP                             ; [+1]
        6 LOADK                            R4 K2 ["FailedToGenerate"]
        7 NAMECALL                         R1 R1 K3 ["getText"]
        9 CALL                             R1 3 1
       10 GETUPVAL                         R2 1
       11 LOADB                            R3 1
       12 SETTABLE                         R3 R2 R1
       13 RETURN                           R1 1

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["generationId"]
        3 JUMPIF                           R0 ; [+3]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 0
        6 CALL                             R0 1 1
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K1 ["onStarted"]
       10 JUMPIFNOT                        R1 ; [+5]
       11 GETUPVAL                         R1 0
       12 GETTABLEKS                       R1 R1 K1 ["onStarted"]
       14 MOVE                             R2 R0
       15 CALL                             R1 1 0
       16 GETUPVAL                         R1 2
       17 GETTABLEKS                       R1 R1 K2 ["GenerationUtils"]
       19 GETTABLEKS                       R1 R1 K3 ["pollForCompletedStatus"]
       21 GETUPVAL                         R2 3
       22 MOVE                             R3 R0
       23 DUPCLOSURE                       R4 K4 [PROTO_16]
       24 NEWCLOSURE                       R5 P1
       25 CAPTURE                          UPVAL U4
       26 CAPTURE                          UPVAL U5
       27 LOADK                            R6 K5 ["FailedToGenerate"]
       28 LOADK                            R7 K6 ["MeshGen"]
       29 CALL                             R1 6 1
       30 DUPTABLE                         R2 K8 [{"generationId", "modelRbxmUrl"}]
       31 SETTABLEKS                       R0 R2 K0 ["generationId"]
       33 SETTABLEKS                       R1 R2 K7 ["modelRbxmUrl"]
       35 RETURN                           R2 1

PROTO_19:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          UPVAL U3
        6 CAPTURE                          UPVAL U4
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R1 K1 [pcall]
       10 CALL                             R1 1 2
       11 JUMPIF                           R1 ; [+23]
       12 FASTCALL1                        TYPEOF R2 ; [+3]
       13 MOVE                             R4 R2
       14 GETIMPORT                        R3 K3 [typeof]
       16 CALL                             R3 1 1
       17 JUMPIFNOTEQKS                    R3 K4 ["string"] ; [+9]
       19 GETUPVAL                         R4 4
       20 GETTABLE                         R3 R4 R2
       21 JUMPIFNOT                        R3 ; [+5]
       22 GETIMPORT                        R3 K6 [error]
       24 MOVE                             R4 R2
       25 LOADN                            R5 0
       26 CALL                             R3 2 0
       27 GETIMPORT                        R3 K6 [error]
       29 GETUPVAL                         R4 5
       30 MOVE                             R5 R2
       31 LOADK                            R6 K7 ["Mesh generation"]
       32 CALL                             R4 2 1
       33 LOADN                            R5 0
       34 CALL                             R3 2 0
       35 RETURN                           R2 1

PROTO_20:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R1 0 1
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 GETTABLEKS                       R3 R3 K0 ["model"]
        7 GETTABLEKS                       R3 R3 K1 ["modelRbxmUrl"]
        9 CALL                             R2 1 -1
       10 SETLIST                          R1 R2 -1 [1]
       12 CALL                             R0 1 1
       13 RETURN                           R0 1

PROTO_21:
        0 GETTABLEKS                       R1 R0 K0 ["model"]
        2 GETTABLEKS                       R1 R1 K1 ["generationId"]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          VAL R0
        8 FASTPCALL                        pcall 1 ; [+2]
        9 GETIMPORT                        R2 K3 [pcall]
       11 CALL                             R2 1 2
       12 JUMPIF                           R2 ; [+23]
       13 FASTCALL1                        TYPEOF R3 ; [+3]
       14 MOVE                             R5 R3
       15 GETIMPORT                        R4 K5 [typeof]
       17 CALL                             R4 1 1
       18 JUMPIFNOTEQKS                    R4 K6 ["string"] ; [+9]
       20 GETUPVAL                         R5 2
       21 GETTABLE                         R4 R5 R3
       22 JUMPIFNOT                        R4 ; [+5]
       23 GETIMPORT                        R4 K8 [error]
       25 MOVE                             R5 R3
       26 LOADN                            R6 0
       27 CALL                             R4 2 0
       28 GETIMPORT                        R4 K8 [error]
       30 GETUPVAL                         R5 3
       31 MOVE                             R6 R3
       32 LOADK                            R7 K9 ["Mesh insert"]
       33 CALL                             R5 2 1
       34 LOADN                            R6 0
       35 CALL                             R4 2 0
       36 GETTABLEKS                       R4 R0 K10 ["name"]
       38 SETTABLEKS                       R4 R3 K11 ["Name"]
       40 GETUPVAL                         R4 4
       41 MOVE                             R5 R3
       42 GETTABLEKS                       R6 R0 K12 ["size"]
       44 CALL                             R4 2 0
       45 GETUPVAL                         R4 5
       46 GETTABLEKS                       R4 R4 K13 ["markAsAIGeneratedAsset"]
       48 MOVE                             R5 R3
       49 MOVE                             R6 R1
       50 GETUPVAL                         R7 6
       51 GETTABLEKS                       R7 R7 K14 ["Gen3dTypes"]
       53 GETTABLEKS                       R7 R7 K15 ["Enums"]
       55 GETTABLEKS                       R7 R7 K16 ["GenerationType"]
       57 GETTABLEKS                       R7 R7 K17 ["GenerateMesh"]
       59 CALL                             R4 3 0
       60 GETTABLEKS                       R4 R0 K18 ["cframe"]
       62 JUMPIFNOT                        R4 ; [+13]
       63 GETUPVAL                         R6 6
       64 GETTABLEKS                       R6 R6 K19 ["PlacementOps"]
       66 GETTABLEKS                       R6 R6 K20 ["computeCenteredPivot"]
       68 MOVE                             R7 R3
       69 GETTABLEKS                       R8 R0 K18 ["cframe"]
       71 CALL                             R6 2 -1
       72 NAMECALL                         R4 R3 K21 ["PivotTo"]
       74 CALL                             R4 -1 0
       75 JUMP                             ; [+3]
       76 GETUPVAL                         R4 7
       77 MOVE                             R5 R3
       78 CALL                             R4 1 0
       79 LOADB                            R4 0
       80 SETTABLEKS                       R4 R3 K22 ["Archivable"]
       82 LOADK                            R6 K23 ["RBX_Gen3dMeshPreview"]
       83 NAMECALL                         R4 R3 K24 ["AddTag"]
       85 CALL                             R4 2 0
       86 LOADK                            R6 K25 ["RBX_Gen3dMeshPreviewOwner"]
       87 GETUPVAL                         R7 8
       88 NAMECALL                         R7 R7 K26 ["GetUserId"]
       90 CALL                             R7 1 -1
       91 NAMECALL                         R4 R3 K27 ["SetAttribute"]
       93 CALL                             R4 -1 0
       94 GETUPVAL                         R4 9
       95 SETTABLEKS                       R4 R3 K28 ["Parent"]
       97 RETURN                           R3 1

PROTO_22:
        0 GETIMPORT                        R1 K1 [error]
        2 GETUPVAL                         R2 0
        3 GETIMPORT                        R3 K3 [select]
        5 LOADN                            R4 2
        6 GETUPVAL                         R6 1
        7 GETTABLEKS                       R6 R6 K4 ["throwError"]
        9 MOVE                             R7 R0
       10 FASTPCALL                        pcall 2 ; [+2]
       11 GETIMPORT                        R5 K6 [pcall]
       13 CALL                             R5 2 -1
       14 CALL                             R3 -1 1
       15 LOADK                            R4 K7 ["Mesh publish"]
       16 CALL                             R2 2 1
       17 GETUPVAL                         R3 2
       18 LOADB                            R4 1
       19 SETTABLE                         R4 R3 R2
       20 LOADN                            R3 0
       21 CALL                             R1 2 0
       22 RETURN                           R0 0

PROTO_23:
        0 GETIMPORT                        R1 K1 [game]
        2 GETTABLEKS                       R1 R1 K2 ["GameId"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K3 ["AssetUploadOps"]
        7 GETTABLEKS                       R3 R3 K4 ["publishAsync"]
        9 GETUPVAL                         R4 1
       10 DUPTABLE                         R5 K7 [{"generationId", "universeId"}]
       11 SETTABLEKS                       R0 R5 K5 ["generationId"]
       13 LOADN                            R7 0
       14 JUMPIFNOTLT                      R7 R1 ; [+3]
       16 MOVE                             R6 R1
       17 JUMP                             ; [+1]
       18 LOADNIL                          R6
       19 SETTABLEKS                       R6 R5 K6 ["universeId"]
       21 DUPTABLE                         R6 K10 [{"throwError", "debugLog"}]
       22 NEWCLOSURE                       R7 P0
       23 CAPTURE                          UPVAL U2
       24 CAPTURE                          UPVAL U3
       25 CAPTURE                          UPVAL U4
       26 SETTABLEKS                       R7 R6 K8 ["throwError"]
       28 GETUPVAL                         R7 5
       29 GETTABLEKS                       R7 R7 K11 ["getFFlagDebugLogAssistantUI"]
       31 CALL                             R7 0 1
       32 SETTABLEKS                       R7 R6 K9 ["debugLog"]
       34 FASTPCALL                        pcall 4 ; [+2]
       35 GETIMPORT                        R2 K13 [pcall]
       37 CALL                             R2 4 2
       38 JUMPIF                           R2 ; [+23]
       39 FASTCALL1                        TYPEOF R3 ; [+3]
       40 MOVE                             R5 R3
       41 GETIMPORT                        R4 K15 [typeof]
       43 CALL                             R4 1 1
       44 JUMPIFNOTEQKS                    R4 K16 ["string"] ; [+9]
       46 GETUPVAL                         R5 4
       47 GETTABLE                         R4 R5 R3
       48 JUMPIFNOT                        R4 ; [+5]
       49 GETIMPORT                        R4 K18 [error]
       51 MOVE                             R5 R3
       52 LOADN                            R6 0
       53 CALL                             R4 2 0
       54 GETIMPORT                        R4 K18 [error]
       56 GETUPVAL                         R5 2
       57 MOVE                             R6 R3
       58 LOADK                            R7 K19 ["Mesh publish"]
       59 CALL                             R5 2 1
       60 LOADN                            R6 0
       61 CALL                             R4 2 0
       62 GETTABLEKS                       R4 R3 K20 ["assetId"]
       64 RETURN                           R4 1

PROTO_24:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETTABLEKS                       R2 R2 K0 ["assetId"]
        5 CALL                             R1 1 -1
        6 CALL                             R0 -1 1
        7 RETURN                           R0 1

PROTO_25:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R1 K1 [pcall]
        7 CALL                             R1 1 2
        8 JUMPIF                           R1 ; [+23]
        9 FASTCALL1                        TYPEOF R2 ; [+3]
       10 MOVE                             R4 R2
       11 GETIMPORT                        R3 K3 [typeof]
       13 CALL                             R3 1 1
       14 JUMPIFNOTEQKS                    R3 K4 ["string"] ; [+9]
       16 GETUPVAL                         R4 2
       17 GETTABLE                         R3 R4 R2
       18 JUMPIFNOT                        R3 ; [+5]
       19 GETIMPORT                        R3 K6 [error]
       21 MOVE                             R4 R2
       22 LOADN                            R5 0
       23 CALL                             R3 2 0
       24 GETIMPORT                        R3 K6 [error]
       26 GETUPVAL                         R4 3
       27 MOVE                             R5 R2
       28 LOADK                            R6 K7 ["Mesh insert"]
       29 CALL                             R4 2 1
       30 LOADN                            R5 0
       31 CALL                             R3 2 0
       32 GETTABLEKS                       R3 R0 K8 ["name"]
       34 SETTABLEKS                       R3 R2 K9 ["Name"]
       36 GETUPVAL                         R3 4
       37 GETTABLEKS                       R3 R3 K10 ["markAsAIGeneratedAsset"]
       39 MOVE                             R4 R2
       40 GETTABLEKS                       R5 R0 K11 ["generationId"]
       42 GETUPVAL                         R6 5
       43 GETTABLEKS                       R6 R6 K12 ["Gen3dTypes"]
       45 GETTABLEKS                       R6 R6 K13 ["Enums"]
       47 GETTABLEKS                       R6 R6 K14 ["GenerationType"]
       49 GETTABLEKS                       R6 R6 K15 ["GenerateMesh"]
       51 CALL                             R3 3 0
       52 GETTABLEKS                       R3 R0 K16 ["preview"]
       54 GETUPVAL                         R4 5
       55 GETTABLEKS                       R4 R4 K17 ["PlacementOps"]
       57 GETTABLEKS                       R4 R4 K18 ["computeBoundsFromInstance"]
       59 MOVE                             R5 R3
       60 CALL                             R4 1 2
       61 GETUPVAL                         R6 6
       62 MOVE                             R7 R2
       63 MOVE                             R8 R5
       64 CALL                             R6 2 0
       65 GETUPVAL                         R8 5
       66 GETTABLEKS                       R8 R8 K17 ["PlacementOps"]
       68 GETTABLEKS                       R8 R8 K19 ["computeCenteredPivot"]
       70 MOVE                             R9 R2
       71 MOVE                             R10 R4
       72 CALL                             R8 2 -1
       73 NAMECALL                         R6 R2 K20 ["PivotTo"]
       75 CALL                             R6 -1 0
       76 LOADK                            R6 K21 ["MeshGen-%*"]
       77 GETTABLEKS                       R8 R0 K11 ["generationId"]
       79 NAMECALL                         R6 R6 K22 ["format"]
       81 CALL                             R6 2 1
       82 GETUPVAL                         R7 7
       83 GETTABLEKS                       R7 R7 K23 ["startRecording"]
       85 MOVE                             R8 R6
       86 GETUPVAL                         R9 8
       87 LOADK                            R11 K24 ["MeshGen"]
       88 LOADK                            R12 K25 ["InsertWaypoint"]
       89 NAMECALL                         R9 R9 K26 ["getText"]
       91 CALL                             R9 3 -1
       92 CALL                             R7 -1 0
       93 GETUPVAL                         R7 9
       94 SETTABLEKS                       R7 R2 K27 ["Parent"]
       96 GETUPVAL                         R7 7
       97 GETTABLEKS                       R7 R7 K28 ["endRecording"]
       99 MOVE                             R8 R6
      100 CALL                             R7 1 0
      101 NAMECALL                         R6 R3 K29 ["Destroy"]
      103 CALL                             R6 1 0
      104 RETURN                           R2 1

PROTO_26:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetUserId"]
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 1
        5 LOADK                            R3 K1 ["RBX_Gen3dMeshPreview"]
        6 NAMECALL                         R1 R1 K2 ["GetTagged"]
        8 CALL                             R1 2 3
        9 FORGPREP                         R1
       10 LOADK                            R8 K3 ["RBX_Gen3dMeshPreviewOwner"]
       11 NAMECALL                         R6 R5 K4 ["GetAttribute"]
       13 CALL                             R6 2 1
       14 JUMPIFNOTEQ                      R6 R0 ; [+4]
       16 NAMECALL                         R6 R5 K5 ["Destroy"]
       18 CALL                             R6 1 0
       19 FORGLOOP                         R1 2 ; [-10]
       21 RETURN                           R0 0

PROTO_27:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+2]
        2 NEWTABLE                         R1 0 0
        4 GETTABLEKS                       R2 R1 K0 ["generateModelApi"]
        6 JUMPIF                           R2 ; [+4]
        7 GETUPVAL                         R2 0
        8 CALL                             R2 0 1
        9 GETTABLEKS                       R2 R2 K1 ["ModelGeneration"]
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R4 R1 K2 ["uploadAssetApi"]
       14 CALL                             R3 1 1
       15 GETTABLEKS                       R4 R1 K3 ["loadAssetAsync"]
       17 JUMPIF                           R4 ; [+1]
       18 GETUPVAL                         R4 2
       19 GETTABLEKS                       R5 R1 K4 ["loadModelFromUrlAsync"]
       21 JUMPIF                           R5 ; [+1]
       22 GETUPVAL                         R5 3
       23 GETUPVAL                         R6 4
       24 CALL                             R6 0 1
       25 GETUPVAL                         R7 5
       26 GETTABLEKS                       R7 R7 K5 ["createGenerationSessions"]
       28 CALL                             R7 0 1
       29 GETUPVAL                         R8 6
       30 DUPTABLE                         R9 K7 [{"segmentationSuggestionApi"}]
       31 GETTABLEKS                       R10 R1 K6 ["segmentationSuggestionApi"]
       33 SETTABLEKS                       R10 R9 K6 ["segmentationSuggestionApi"]
       35 CALL                             R8 1 1
       36 GETUPVAL                         R9 7
       37 CALL                             R9 0 1
       38 NEWTABLE                         R10 0 0
       40 NEWCLOSURE                       R11 P0
       41 CAPTURE                          VAL R10
       42 NEWCLOSURE                       R12 P1
       43 CAPTURE                          VAL R8
       44 CAPTURE                          VAL R10
       45 CAPTURE                          UPVAL U8
       46 NEWCLOSURE                       R13 P2
       47 CAPTURE                          VAL R10
       48 CAPTURE                          UPVAL U9
       49 NEWCLOSURE                       R14 P3
       50 CAPTURE                          UPVAL U9
       51 CAPTURE                          UPVAL U10
       52 CAPTURE                          VAL R10
       53 NEWCLOSURE                       R15 P4
       54 CAPTURE                          VAL R12
       55 CAPTURE                          UPVAL U10
       56 CAPTURE                          VAL R2
       57 CAPTURE                          UPVAL U5
       58 CAPTURE                          UPVAL U9
       59 CAPTURE                          VAL R10
       60 NEWCLOSURE                       R16 P5
       61 CAPTURE                          UPVAL U10
       62 CAPTURE                          VAL R2
       63 CAPTURE                          UPVAL U9
       64 CAPTURE                          VAL R10
       65 NEWCLOSURE                       R17 P6
       66 CAPTURE                          VAL R6
       67 CAPTURE                          VAL R9
       68 CAPTURE                          UPVAL U11
       69 DUPTABLE                         R18 K14 [{"suggestPartsAsync", "generateModelAsync", "insertPreviewAsync", "publishModelAsync", "insertAssetAsync", "destroyLeftoverPreviews"}]
       70 GETTABLEKS                       R19 R8 K8 ["suggestPartsAsync"]
       72 SETTABLEKS                       R19 R18 K8 ["suggestPartsAsync"]
       74 NEWCLOSURE                       R19 P7
       75 CAPTURE                          VAL R15
       76 CAPTURE                          UPVAL U5
       77 CAPTURE                          VAL R16
       78 CAPTURE                          VAL R9
       79 CAPTURE                          VAL R10
       80 CAPTURE                          UPVAL U9
       81 SETTABLEKS                       R19 R18 K9 ["generateModelAsync"]
       83 NEWCLOSURE                       R19 P8
       84 CAPTURE                          UPVAL U12
       85 CAPTURE                          VAL R5
       86 CAPTURE                          VAL R10
       87 CAPTURE                          UPVAL U9
       88 CAPTURE                          UPVAL U13
       89 CAPTURE                          VAL R7
       90 CAPTURE                          UPVAL U5
       91 CAPTURE                          UPVAL U14
       92 CAPTURE                          UPVAL U15
       93 CAPTURE                          UPVAL U11
       94 SETTABLEKS                       R19 R18 K10 ["insertPreviewAsync"]
       96 NEWCLOSURE                       R19 P9
       97 CAPTURE                          UPVAL U5
       98 CAPTURE                          VAL R3
       99 CAPTURE                          UPVAL U9
      100 CAPTURE                          UPVAL U10
      101 CAPTURE                          VAL R10
      102 CAPTURE                          UPVAL U16
      103 SETTABLEKS                       R19 R18 K11 ["publishModelAsync"]
      105 NEWCLOSURE                       R19 P10
      106 CAPTURE                          UPVAL U12
      107 CAPTURE                          VAL R4
      108 CAPTURE                          VAL R10
      109 CAPTURE                          UPVAL U9
      110 CAPTURE                          VAL R7
      111 CAPTURE                          UPVAL U5
      112 CAPTURE                          UPVAL U13
      113 CAPTURE                          VAL R6
      114 CAPTURE                          VAL R9
      115 CAPTURE                          UPVAL U11
      116 SETTABLEKS                       R19 R18 K12 ["insertAssetAsync"]
      118 DUPCLOSURE                       R19 K15 [PROTO_26]
      119 CAPTURE                          UPVAL U15
      120 CAPTURE                          UPVAL U17
      121 SETTABLEKS                       R19 R18 K13 ["destroyLeftoverPreviews"]
      123 RETURN                           R18 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["CollectionService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["StudioService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["Workspace"]
       16 NAMECALL                         R2 R2 K3 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K7 [script]
       21 LOADK                            R5 K8 ["Gen3d"]
       22 NAMECALL                         R3 R3 K9 ["FindFirstAncestor"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K11 [require]
       27 GETTABLEKS                       R5 R3 K12 ["Packages"]
       29 GETTABLEKS                       R5 R5 K13 ["Gen3dCore"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K11 [require]
       34 GETTABLEKS                       R6 R3 K14 ["Src"]
       36 GETTABLEKS                       R6 R6 K15 ["Util"]
       38 GETTABLEKS                       R6 R6 K16 ["MeshGenViewModel"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K11 [require]
       43 GETTABLEKS                       R7 R3 K14 ["Src"]
       45 GETTABLEKS                       R7 R7 K15 ["Util"]
       47 GETTABLEKS                       R7 R7 K17 ["StudioEndpointUtil"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K11 [require]
       52 GETTABLEKS                       R8 R3 K14 ["Src"]
       54 GETTABLEKS                       R8 R8 K15 ["Util"]
       56 GETTABLEKS                       R8 R8 K18 ["createLocalization"]
       58 CALL                             R7 1 1
       59 GETIMPORT                        R8 K11 [require]
       61 GETTABLEKS                       R9 R3 K14 ["Src"]
       63 GETTABLEKS                       R9 R9 K19 ["Host"]
       65 GETTABLEKS                       R9 R9 K20 ["Services"]
       67 GETTABLEKS                       R9 R9 K21 ["createRecordingService"]
       69 CALL                             R8 1 1
       70 GETIMPORT                        R9 K11 [require]
       72 GETTABLEKS                       R10 R3 K14 ["Src"]
       74 GETTABLEKS                       R10 R10 K19 ["Host"]
       76 GETTABLEKS                       R10 R10 K20 ["Services"]
       78 GETTABLEKS                       R10 R10 K22 ["createAssetUploadApi"]
       80 CALL                             R9 1 1
       81 GETIMPORT                        R10 K11 [require]
       83 GETTABLEKS                       R11 R3 K14 ["Src"]
       85 GETTABLEKS                       R11 R11 K19 ["Host"]
       87 GETTABLEKS                       R11 R11 K20 ["Services"]
       89 GETTABLEKS                       R11 R11 K23 ["createSegmentationSuggestionService"]
       91 CALL                             R10 1 1
       92 GETIMPORT                        R11 K11 [require]
       94 GETTABLEKS                       R12 R3 K14 ["Src"]
       96 GETTABLEKS                       R12 R12 K15 ["Util"]
       98 GETTABLEKS                       R12 R12 K24 ["createGatewayClient"]
      100 CALL                             R11 1 1
      101 GETIMPORT                        R12 K11 [require]
      103 GETTABLEKS                       R13 R3 K25 ["Bin"]
      105 GETTABLEKS                       R13 R13 K26 ["Common"]
      107 GETTABLEKS                       R13 R13 K27 ["defineLuaFlags"]
      109 CALL                             R12 1 1
      110 GETIMPORT                        R13 K11 [require]
      112 GETTABLEKS                       R14 R3 K14 ["Src"]
      114 GETTABLEKS                       R14 R14 K15 ["Util"]
      116 GETTABLEKS                       R14 R14 K28 ["formatBackendError"]
      118 CALL                             R13 1 1
      119 GETIMPORT                        R14 K11 [require]
      121 GETTABLEKS                       R15 R3 K14 ["Src"]
      123 GETTABLEKS                       R15 R15 K15 ["Util"]
      125 GETTABLEKS                       R15 R15 K29 ["loadGeneratedModelAsync"]
      127 CALL                             R14 1 1
      128 DUPCLOSURE                       R15 K30 [PROTO_0]
      129 CAPTURE                          VAL R13
      130 CAPTURE                          VAL R6
      131 DUPCLOSURE                       R16 K31 [PROTO_1]
      132 DUPCLOSURE                       R17 K32 [PROTO_2]
      133 CAPTURE                          VAL R4
      134 DUPCLOSURE                       R18 K33 [PROTO_3]
      135 CAPTURE                          VAL R2
      136 CAPTURE                          VAL R4
      137 DUPCLOSURE                       R19 K34 [PROTO_4]
      138 CAPTURE                          VAL R4
      139 DUPCLOSURE                       R20 K35 [PROTO_5]
      140 DUPCLOSURE                       R21 K36 [PROTO_6]
      141 DUPCLOSURE                       R22 K37 [PROTO_27]
      142 CAPTURE                          VAL R11
      143 CAPTURE                          VAL R9
      144 CAPTURE                          VAL R20
      145 CAPTURE                          VAL R14
      146 CAPTURE                          VAL R8
      147 CAPTURE                          VAL R4
      148 CAPTURE                          VAL R10
      149 CAPTURE                          VAL R7
      150 CAPTURE                          VAL R16
      151 CAPTURE                          VAL R13
      152 CAPTURE                          VAL R6
      153 CAPTURE                          VAL R2
      154 CAPTURE                          VAL R17
      155 CAPTURE                          VAL R19
      156 CAPTURE                          VAL R18
      157 CAPTURE                          VAL R1
      158 CAPTURE                          VAL R12
      159 CAPTURE                          VAL R0
      160 RETURN                           R22 1
