PROTO_0:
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
       29 NEWTABLE                         R1 0 0
       31 RETURN                           R1 1

PROTO_1:
        0 LENGTH                           R2 R0
        1 LOADN                            R3 0
        2 JUMPIFNOTLT                      R3 R2 ; [+5]
        4 DUPTABLE                         R1 K3 [{[1] = "custom", ["names"]}]
        5 SETTABLEKS                       R0 R1 K2 ["names"]
        7 RETURN                           R1 1
        8 DUPTABLE                         R1 K5 [{[1] = "one"}]
        9 RETURN                           R1 1

PROTO_2:
        0 LOADB                            R1 0
        1 JUMPIFEQKNIL                     R0 ; [+10]
        3 GETTABLEKS                       R2 R0 K0 ["status"]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["Publishing"]
        8 JUMPIFEQ                         R2 R3 ; [+2]
       10 LOADB                            R1 0 +1
       11 LOADB                            R1 1
       12 RETURN                           R1 1

PROTO_3:
        0 LOADB                            R1 0
        1 JUMPIFEQKNIL                     R0 ; [+29]
        3 LOADB                            R1 1
        4 GETTABLEKS                       R2 R0 K0 ["status"]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K1 ["Generating"]
        9 JUMPIFEQ                         R2 R3 ; [+21]
       11 LOADB                            R1 1
       12 GETTABLEKS                       R2 R0 K0 ["status"]
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K2 ["Materializing"]
       17 JUMPIFEQ                         R2 R3 ; [+13]
       19 LOADB                            R1 0
       20 JUMPIFEQKNIL                     R0 ; [+10]
       22 GETTABLEKS                       R2 R0 K0 ["status"]
       24 GETUPVAL                         R3 1
       25 GETTABLEKS                       R3 R3 K3 ["Publishing"]
       27 JUMPIFEQ                         R2 R3 ; [+2]
       29 LOADB                            R1 0 +1
       30 LOADB                            R1 1
       31 RETURN                           R1 1

PROTO_4:
        0 LOADB                            R1 0
        1 JUMPIFEQKNIL                     R0 ; [+18]
        3 LOADB                            R1 1
        4 GETTABLEKS                       R2 R0 K0 ["status"]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K1 ["Materialized"]
        9 JUMPIFEQ                         R2 R3 ; [+10]
       11 GETTABLEKS                       R2 R0 K0 ["status"]
       13 GETUPVAL                         R3 1
       14 GETTABLEKS                       R3 R3 K2 ["PublishFailed"]
       16 JUMPIFEQ                         R2 R3 ; [+2]
       18 LOADB                            R1 0 +1
       19 LOADB                            R1 1
       20 RETURN                           R1 1

PROTO_5:
        0 LOADN                            R1 0
        1 MOVE                             R2 R0
        2 LOADNIL                          R3
        3 LOADNIL                          R4
        4 FORGPREP                         R2
        5 FASTCALL2                        MATH_MAX R1 R5 ; [+5]
        7 MOVE                             R8 R1
        8 MOVE                             R9 R5
        9 GETIMPORT                        R7 K2 [math.max]
       11 CALL                             R7 2 1
       12 MOVE                             R1 R7
       13 FORGLOOP                         R2 1 ; [-9]
       15 JUMPIFNOTEQKN                    R1 K3 [0] ; [+3]
       17 LOADNIL                          R2
       18 RETURN                           R2 1
       19 GETIMPORT                        R2 K6 [table.create]
       21 MOVE                             R3 R1
       22 LOADK                            R4 K7 [""]
       23 CALL                             R2 2 1
       24 MOVE                             R3 R0
       25 LOADNIL                          R4
       26 LOADNIL                          R5
       27 FORGPREP                         R3
       28 SETTABLE                         R7 R2 R6
       29 FORGLOOP                         R3 2 ; [-2]
       31 GETUPVAL                         R3 0
       32 MOVE                             R5 R2
       33 NAMECALL                         R3 R3 K8 ["JSONEncode"]
       35 CALL                             R3 2 -1
       36 RETURN                           R3 -1

PROTO_6:
        0 MOVE                             R3 R2
        1 JUMPIF                           R3 ; [+1]
        2 GETUPVAL                         R3 0
        3 NEWTABLE                         R4 8 0
        5 SETTABLEKS                       R0 R4 K0 ["RBX_Gen3dMeshPrompt"]
        7 GETTABLEKS                       R5 R1 K1 ["output"]
        9 SETTABLEKS                       R5 R4 K2 ["RBX_Gen3dMeshOutput"]
       11 GETUPVAL                         R5 1
       12 GETTABLEKS                       R7 R1 K3 ["parts"]
       14 NAMECALL                         R5 R5 K4 ["JSONEncode"]
       16 CALL                             R5 2 1
       17 SETTABLEKS                       R5 R4 K5 ["RBX_Gen3dMeshParts"]
       19 GETTABLEKS                       R5 R1 K6 ["maxTriangles"]
       21 SETTABLEKS                       R5 R4 K7 ["RBX_Gen3dMeshMaxTriangles"]
       23 GETUPVAL                         R5 2
       24 GETTABLEKS                       R6 R3 K8 ["referenceIds"]
       26 CALL                             R5 1 1
       27 SETTABLEKS                       R5 R4 K9 ["RBX_Gen3dMeshReferenceIds"]
       29 GETTABLEKS                       R5 R3 K10 ["selectedReferenceIndex"]
       31 SETTABLEKS                       R5 R4 K11 ["RBX_Gen3dMeshSelectedReference"]
       33 GETTABLEKS                       R6 R3 K12 ["isNamingParts"]
       35 JUMPIFNOT                        R6 ; [+2]
       36 LOADB                            R5 1
       37 JUMP                             ; [+1]
       38 LOADNIL                          R5
       39 SETTABLEKS                       R5 R4 K13 ["RBX_Gen3dMeshNamingParts"]
       41 GETTABLEKS                       R5 R3 K14 ["generationId"]
       43 SETTABLEKS                       R5 R4 K15 ["RBX_Gen3dMeshGenerationId"]
       45 RETURN                           R4 1

PROTO_7:
        0 NEWTABLE                         R2 0 0
        2 GETTABLEKS                       R3 R0 K0 ["referenceSlots"]
        4 LOADNIL                          R4
        5 LOADNIL                          R5
        6 FORGPREP                         R3
        7 GETTABLE                         R8 R1 R6
        8 JUMPIFNOT                        R8 ; [+5]
        9 GETTABLEKS                       R9 R7 K1 ["status"]
       11 JUMPIFEQKS                       R9 K2 ["Failed"] ; [+2]
       13 SETTABLE                         R8 R2 R6
       14 FORGLOOP                         R3 2 ; [-8]
       16 GETTABLEKS                       R3 R0 K3 ["generation"]
       18 LOADB                            R4 0
       19 JUMPIFEQKNIL                     R3 ; [+23]
       21 LOADB                            R4 0
       22 GETTABLEKS                       R5 R3 K4 ["generationId"]
       24 JUMPIFEQKNIL                     R5 ; [+18]
       26 LOADB                            R4 0
       27 GETTABLEKS                       R5 R3 K1 ["status"]
       29 GETUPVAL                         R6 0
       30 GETTABLEKS                       R6 R6 K5 ["GenerationFailed"]
       32 JUMPIFEQ                         R5 R6 ; [+10]
       34 GETTABLEKS                       R5 R3 K1 ["status"]
       36 GETUPVAL                         R6 0
       37 GETTABLEKS                       R6 R6 K6 ["MaterializeFailed"]
       39 JUMPIFNOTEQ                      R5 R6 ; [+2]
       41 LOADB                            R4 0 +1
       42 LOADB                            R4 1
       43 DUPTABLE                         R5 K10 [{"referenceIds", "selectedReferenceIndex", "isNamingParts", "generationId"}]
       44 SETTABLEKS                       R2 R5 K7 ["referenceIds"]
       46 GETTABLEKS                       R6 R0 K8 ["selectedReferenceIndex"]
       48 SETTABLEKS                       R6 R5 K8 ["selectedReferenceIndex"]
       50 GETTABLEKS                       R7 R0 K9 ["isNamingParts"]
       52 JUMPIFNOT                        R7 ; [+2]
       53 LOADB                            R6 1
       54 JUMP                             ; [+1]
       55 LOADNIL                          R6
       56 SETTABLEKS                       R6 R5 K9 ["isNamingParts"]
       58 JUMPIFNOT                        R4 ; [+4]
       59 JUMPIFNOT                        R3 ; [+3]
       60 GETTABLEKS                       R6 R3 K4 ["generationId"]
       62 JUMP                             ; [+1]
       63 LOADNIL                          R6
       64 SETTABLEKS                       R6 R5 K4 ["generationId"]
       66 RETURN                           R5 1

PROTO_8:
        0 GETTABLEKS                       R2 R0 K0 ["referenceSlots"]
        2 LOADNIL                          R3
        3 LOADNIL                          R4
        4 FORGPREP                         R2
        5 GETTABLEKS                       R7 R6 K1 ["status"]
        7 JUMPIFEQKS                       R7 K2 ["Failed"] ; [+10]
        9 GETTABLEKS                       R7 R6 K1 ["status"]
       11 JUMPIFEQKS                       R7 K3 ["Cancelled"] ; [+6]
       13 GETTABLE                         R7 R1 R5
       14 JUMPIFNOTEQKNIL                  R7 ; [+3]
       16 LOADB                            R7 1
       17 RETURN                           R7 1
       18 FORGLOOP                         R2 2 ; [-14]
       20 LOADB                            R2 0
       21 RETURN                           R2 1

PROTO_9:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 CALL                             R3 1 1
        3 GETUPVAL                         R4 0
        4 MOVE                             R5 R1
        5 CALL                             R4 1 1
        6 JUMPIFEQ                         R3 R4 ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 RETURN                           R2 1

PROTO_10:
        0 LOADK                            R1 K0 ["%*|%*"]
        1 GETUPVAL                         R4 0
        2 GETTABLEKS                       R5 R0 K2 ["referenceIds"]
        4 CALL                             R4 1 1
        5 ORK                              R3 R4 K1 [""]
        6 GETTABLEKS                       R5 R0 K3 ["selectedReferenceIndex"]
        8 ORK                              R4 R5 K1 [""]
        9 NAMECALL                         R1 R1 K4 ["format"]
       11 CALL                             R1 3 1
       12 LOADK                            R2 K5 ["%*|%*|%*"]
       13 MOVE                             R4 R1
       14 GETTABLEKS                       R6 R0 K6 ["isNamingParts"]
       16 JUMPIFNOT                        R6 ; [+2]
       17 LOADK                            R5 K7 ["parts"]
       18 JUMP                             ; [+1]
       19 LOADK                            R5 K1 [""]
       20 GETTABLEKS                       R7 R0 K8 ["generationId"]
       22 ORK                              R6 R7 K1 [""]
       23 NAMECALL                         R2 R2 K4 ["format"]
       25 CALL                             R2 4 1
       26 RETURN                           R2 1

PROTO_11:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["RBX_Gen3dMeshReferenceIds"]
        4 FASTCALL1                        TYPEOF R2 ; [+3]
        5 MOVE                             R4 R2
        6 GETIMPORT                        R3 K2 [typeof]
        8 CALL                             R3 1 1
        9 JUMPIFNOTEQKS                    R3 K3 ["string"] ; [+41]
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K4 ["JSONDecode"]
       14 GETUPVAL                         R5 0
       15 MOVE                             R6 R2
       16 FASTPCALL                        pcall 3 ; [+2]
       17 GETIMPORT                        R3 K6 [pcall]
       19 CALL                             R3 3 2
       20 JUMPIFNOT                        R3 ; [+30]
       21 FASTCALL1                        TYPEOF R4 ; [+3]
       22 MOVE                             R6 R4
       23 GETIMPORT                        R5 K2 [typeof]
       25 CALL                             R5 1 1
       26 JUMPIFNOTEQKS                    R5 K7 ["table"] ; [+24]
       28 MOVE                             R5 R4
       29 LOADNIL                          R6
       30 LOADNIL                          R7
       31 FORGPREP                         R5
       32 FASTCALL1                        TYPEOF R8 ; [+3]
       33 MOVE                             R11 R8
       34 GETIMPORT                        R10 K2 [typeof]
       36 CALL                             R10 1 1
       37 JUMPIFNOTEQKS                    R10 K8 ["number"] ; [+11]
       39 FASTCALL1                        TYPEOF R9 ; [+3]
       40 MOVE                             R11 R9
       41 GETIMPORT                        R10 K2 [typeof]
       43 CALL                             R10 1 1
       44 JUMPIFNOTEQKS                    R10 K3 ["string"] ; [+4]
       46 JUMPIFEQKS                       R9 K9 [""] ; [+2]
       48 SETTABLE                         R9 R1 R8
       49 FORGLOOP                         R5 2 ; [-18]
       51 GETTABLEKS                       R3 R0 K10 ["RBX_Gen3dMeshSelectedReference"]
       53 GETTABLEKS                       R4 R0 K11 ["RBX_Gen3dMeshGenerationId"]
       55 FASTCALL1                        TYPEOF R3 ; [+3]
       56 MOVE                             R7 R3
       57 GETIMPORT                        R6 K2 [typeof]
       59 CALL                             R6 1 1
       60 JUMPIFNOTEQKS                    R6 K8 ["number"] ; [+5]
       62 GETTABLE                         R6 R1 R3
       63 JUMPIFNOT                        R6 ; [+2]
       64 MOVE                             R5 R3
       65 JUMP                             ; [+1]
       66 LOADNIL                          R5
       67 DUPTABLE                         R6 K16 [{"referenceIds", "selectedReferenceIndex", "isNamingParts", "generationId"}]
       68 SETTABLEKS                       R1 R6 K12 ["referenceIds"]
       70 SETTABLEKS                       R5 R6 K13 ["selectedReferenceIndex"]
       72 JUMPIFNOT                        R5 ; [+6]
       73 GETTABLEKS                       R8 R0 K17 ["RBX_Gen3dMeshNamingParts"]
       75 JUMPIFNOTEQKB                    R8 TRUE ; [+3]
       77 LOADB                            R7 1
       78 JUMP                             ; [+1]
       79 LOADNIL                          R7
       80 SETTABLEKS                       R7 R6 K14 ["isNamingParts"]
       82 FASTCALL1                        TYPEOF R4 ; [+3]
       83 MOVE                             R9 R4
       84 GETIMPORT                        R8 K2 [typeof]
       86 CALL                             R8 1 1
       87 JUMPIFNOTEQKS                    R8 K3 ["string"] ; [+5]
       89 JUMPIFEQKS                       R4 K9 [""] ; [+3]
       91 MOVE                             R7 R4
       92 JUMP                             ; [+1]
       93 LOADNIL                          R7
       94 SETTABLEKS                       R7 R6 K15 ["generationId"]
       96 RETURN                           R6 1

PROTO_12:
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

PROTO_13:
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

PROTO_14:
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

PROTO_15:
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

PROTO_16:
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

PROTO_17:
        0 LOADB                            R1 1
        1 GETTABLEKS                       R2 R0 K0 ["status"]
        3 JUMPIFEQKS                       R2 K1 ["Pending"] ; [+7]
        5 GETTABLEKS                       R2 R0 K0 ["status"]
        7 JUMPIFEQKS                       R2 K2 ["Generating"] ; [+2]
        9 LOADB                            R1 0 +1
       10 LOADB                            R1 1
       11 RETURN                           R1 1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["MeshGen"]
        2 MOVE                             R4 R0
        3 NAMECALL                         R1 R1 K1 ["getText"]
        5 CALL                             R1 3 -1
        6 RETURN                           R1 -1

PROTO_19:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R1
        2 GETTABLEKS                       R3 R0 K0 ["generation"]
        4 JUMPIFNOT                        R3 ; [+162]
        5 LOADB                            R4 0
        6 JUMPIFEQKNIL                     R3 ; [+10]
        8 GETTABLEKS                       R5 R3 K1 ["status"]
       10 GETUPVAL                         R6 0
       11 GETTABLEKS                       R6 R6 K2 ["Publishing"]
       13 JUMPIFEQ                         R5 R6 ; [+2]
       15 LOADB                            R4 0 +1
       16 LOADB                            R4 1
       17 JUMPIFNOT                        R4 ; [+9]
       18 DUPTABLE                         R4 K5 [{["status"] = "running", ["message"]}]
       19 LOADK                            R7 K6 ["MeshGen"]
       20 LOADK                            R8 K7 ["BoxPublishing"]
       21 NAMECALL                         R5 R1 K8 ["getText"]
       23 CALL                             R5 3 1
       24 SETTABLEKS                       R5 R4 K4 ["message"]
       26 RETURN                           R4 1
       27 LOADB                            R4 0
       28 JUMPIFEQKNIL                     R3 ; [+29]
       30 LOADB                            R4 1
       31 GETTABLEKS                       R5 R3 K1 ["status"]
       33 GETUPVAL                         R6 1
       34 GETTABLEKS                       R6 R6 K9 ["Generating"]
       36 JUMPIFEQ                         R5 R6 ; [+21]
       38 LOADB                            R4 1
       39 GETTABLEKS                       R5 R3 K1 ["status"]
       41 GETUPVAL                         R6 1
       42 GETTABLEKS                       R6 R6 K10 ["Materializing"]
       44 JUMPIFEQ                         R5 R6 ; [+13]
       46 LOADB                            R4 0
       47 JUMPIFEQKNIL                     R3 ; [+10]
       49 GETTABLEKS                       R5 R3 K1 ["status"]
       51 GETUPVAL                         R6 0
       52 GETTABLEKS                       R6 R6 K2 ["Publishing"]
       54 JUMPIFEQ                         R5 R6 ; [+2]
       56 LOADB                            R4 0 +1
       57 LOADB                            R4 1
       58 JUMPIFNOT                        R4 ; [+9]
       59 DUPTABLE                         R4 K5 [{["status"] = "running", ["message"]}]
       60 LOADK                            R7 K6 ["MeshGen"]
       61 LOADK                            R8 K11 ["BoxGenerating"]
       62 NAMECALL                         R5 R1 K8 ["getText"]
       64 CALL                             R5 3 1
       65 SETTABLEKS                       R5 R4 K4 ["message"]
       67 RETURN                           R4 1
       68 GETTABLEKS                       R4 R3 K1 ["status"]
       70 GETUPVAL                         R5 0
       71 GETTABLEKS                       R5 R5 K12 ["PublishFailed"]
       73 JUMPIFNOTEQ                      R4 R5 ; [+24]
       75 DUPTABLE                         R4 K15 [{["status"] = "failed", ["message"], ["actions"]}]
       76 LOADK                            R7 K6 ["MeshGen"]
       77 LOADK                            R8 K16 ["BoxPublishFailed"]
       78 NAMECALL                         R5 R1 K8 ["getText"]
       80 CALL                             R5 3 1
       81 SETTABLEKS                       R5 R4 K4 ["message"]
       83 GETUPVAL                         R5 2
       84 GETTABLEKS                       R5 R5 K17 ["createResultBoxActions"]
       86 LOADK                            R8 K6 ["MeshGen"]
       87 LOADK                            R9 K18 ["BoxUndo"]
       88 NAMECALL                         R6 R1 K8 ["getText"]
       90 CALL                             R6 3 1
       91 MOVE                             R7 R2
       92 LOADK                            R8 K19 ["BoxKeep"]
       93 CALL                             R7 1 -1
       94 CALL                             R5 -1 1
       95 SETTABLEKS                       R5 R4 K14 ["actions"]
       97 RETURN                           R4 1
       98 GETTABLEKS                       R4 R3 K1 ["status"]
      100 GETUPVAL                         R5 0
      101 GETTABLEKS                       R5 R5 K20 ["Published"]
      103 JUMPIFNOTEQ                      R4 R5 ; [+10]
      105 DUPTABLE                         R4 K22 [{["status"] = "succeeded", ["message"]}]
      106 LOADK                            R7 K6 ["MeshGen"]
      107 LOADK                            R8 K23 ["BoxPublished"]
      108 NAMECALL                         R5 R1 K8 ["getText"]
      110 CALL                             R5 3 1
      111 SETTABLEKS                       R5 R4 K4 ["message"]
      113 RETURN                           R4 1
      114 LOADB                            R4 0
      115 JUMPIFEQKNIL                     R3 ; [+18]
      117 LOADB                            R4 1
      118 GETTABLEKS                       R5 R3 K1 ["status"]
      120 GETUPVAL                         R6 1
      121 GETTABLEKS                       R6 R6 K24 ["Materialized"]
      123 JUMPIFEQ                         R5 R6 ; [+10]
      125 GETTABLEKS                       R5 R3 K1 ["status"]
      127 GETUPVAL                         R6 0
      128 GETTABLEKS                       R6 R6 K12 ["PublishFailed"]
      130 JUMPIFEQ                         R5 R6 ; [+2]
      132 LOADB                            R4 0 +1
      133 LOADB                            R4 1
      134 JUMPIFNOT                        R4 ; [+23]
      135 DUPTABLE                         R4 K25 [{["status"] = "succeeded", ["message"], ["actions"]}]
      136 LOADK                            R7 K6 ["MeshGen"]
      137 LOADK                            R8 K26 ["BoxFinished"]
      138 NAMECALL                         R5 R1 K8 ["getText"]
      140 CALL                             R5 3 1
      141 SETTABLEKS                       R5 R4 K4 ["message"]
      143 GETUPVAL                         R5 2
      144 GETTABLEKS                       R5 R5 K17 ["createResultBoxActions"]
      146 LOADK                            R8 K6 ["MeshGen"]
      147 LOADK                            R9 K18 ["BoxUndo"]
      148 NAMECALL                         R6 R1 K8 ["getText"]
      150 CALL                             R6 3 1
      151 MOVE                             R7 R2
      152 LOADK                            R8 K19 ["BoxKeep"]
      153 CALL                             R7 1 -1
      154 CALL                             R5 -1 1
      155 SETTABLEKS                       R5 R4 K14 ["actions"]
      157 RETURN                           R4 1
      158 DUPTABLE                         R4 K27 [{["status"] = "failed", ["message"]}]
      159 LOADK                            R7 K6 ["MeshGen"]
      160 LOADK                            R8 K28 ["BoxGenerationFailed"]
      161 NAMECALL                         R5 R1 K8 ["getText"]
      163 CALL                             R5 3 1
      164 SETTABLEKS                       R5 R4 K4 ["message"]
      166 RETURN                           R4 1
      167 GETTABLEKS                       R4 R0 K29 ["isNamingParts"]
      169 JUMPIFNOT                        R4 ; [+32]
      170 LOADB                            R4 0
      171 GETTABLEKS                       R5 R0 K30 ["partSuggestion"]
      173 JUMPIFEQKNIL                     R5 ; [+9]
      175 GETTABLEKS                       R5 R0 K30 ["partSuggestion"]
      177 GETTABLEKS                       R5 R5 K1 ["status"]
      179 JUMPIFEQKS                       R5 K31 ["Suggesting"] ; [+2]
      181 LOADB                            R4 0 +1
      182 LOADB                            R4 1
      183 JUMPIFNOT                        R4 ; [+9]
      184 DUPTABLE                         R5 K5 [{["status"] = "running", ["message"]}]
      185 LOADK                            R8 K6 ["MeshGen"]
      186 LOADK                            R9 K32 ["BoxChoosingParts"]
      187 NAMECALL                         R6 R1 K8 ["getText"]
      189 CALL                             R6 3 1
      190 SETTABLEKS                       R6 R5 K4 ["message"]
      192 RETURN                           R5 1
      193 DUPTABLE                         R5 K34 [{["status"] = "pending", ["message"]}]
      194 LOADK                            R8 K6 ["MeshGen"]
      195 LOADK                            R9 K35 ["BoxSelectPartNames"]
      196 NAMECALL                         R6 R1 K8 ["getText"]
      198 CALL                             R6 3 1
      199 SETTABLEKS                       R6 R5 K4 ["message"]
      201 RETURN                           R5 1
      202 GETTABLEKS                       R4 R0 K36 ["referenceSlots"]
      204 LENGTH                           R5 R4
      205 JUMPIFNOTEQKN                    R5 K37 [0] ; [+10]
      207 DUPTABLE                         R5 K34 [{["status"] = "pending", ["message"]}]
      208 LOADK                            R8 K6 ["MeshGen"]
      209 LOADK                            R9 K38 ["BoxGenerateMesh"]
      210 NAMECALL                         R6 R1 K8 ["getText"]
      212 CALL                             R6 3 1
      213 SETTABLEKS                       R6 R5 K4 ["message"]
      215 RETURN                           R5 1
      216 MOVE                             R5 R4
      217 LOADNIL                          R6
      218 LOADNIL                          R7
      219 FORGPREP                         R5
      220 LOADB                            R10 1
      221 GETTABLEKS                       R11 R9 K1 ["status"]
      223 JUMPIFEQKS                       R11 K39 ["Pending"] ; [+7]
      225 GETTABLEKS                       R11 R9 K1 ["status"]
      227 JUMPIFEQKS                       R11 K9 ["Generating"] ; [+2]
      229 LOADB                            R10 0 +1
      230 LOADB                            R10 1
      231 JUMPIFNOT                        R10 ; [+9]
      232 DUPTABLE                         R10 K5 [{["status"] = "running", ["message"]}]
      233 LOADK                            R13 K6 ["MeshGen"]
      234 LOADK                            R14 K40 ["BoxGeneratingPreview"]
      235 NAMECALL                         R11 R1 K8 ["getText"]
      237 CALL                             R11 3 1
      238 SETTABLEKS                       R11 R10 K4 ["message"]
      240 RETURN                           R10 1
      241 FORGLOOP                         R5 2 ; [-22]
      243 DUPTABLE                         R5 K34 [{["status"] = "pending", ["message"]}]
      244 LOADK                            R8 K6 ["MeshGen"]
      245 LOADK                            R9 K41 ["BoxSelectPreview"]
      246 NAMECALL                         R6 R1 K8 ["getText"]
      248 CALL                             R6 3 1
      249 SETTABLEKS                       R6 R5 K4 ["message"]
      251 RETURN                           R5 1

PROTO_20:
        0 LOADK                            R4 K0 ["Gen3dMeshPopup"]
        1 MOVE                             R5 R1
        2 NAMECALL                         R2 R0 K1 ["SetItem"]
        4 CALL                             R2 3 0
        5 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_22:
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

PROTO_23:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_24:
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

PROTO_25:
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
       29 GETIMPORT                        R4 K9 [require]
       31 GETTABLEKS                       R5 R1 K12 ["Src"]
       33 GETTABLEKS                       R5 R5 K13 ["Util"]
       35 GETTABLEKS                       R5 R5 K15 ["createLocalization"]
       37 CALL                             R4 1 1
       38 GETTABLEKS                       R5 R2 K16 ["Gen3dTypes"]
       40 GETTABLEKS                       R5 R5 K17 ["Enums"]
       42 GETTABLEKS                       R5 R5 K18 ["PreviewState"]
       44 GETIMPORT                        R6 K21 [table.freeze]
       46 DUPTABLE                         R7 K25 [{["Publishing"] = "Publishing", ["PublishFailed"] = "PublishFailed", ["Published"] = "Published"}]
       47 CALL                             R6 1 1
       48 GETTABLEKS                       R7 R3 K26 ["create"]
       50 LOADK                            R8 K27 ["Mesh"]
       51 CALL                             R7 1 1
       52 DUPTABLE                         R8 K44 [{["Prompt"] = "RBX_Gen3dMeshPrompt", ["Output"] = "RBX_Gen3dMeshOutput", ["Parts"] = "RBX_Gen3dMeshParts", ["MaxTriangles"] = "RBX_Gen3dMeshMaxTriangles", ["ReferenceIds"] = "RBX_Gen3dMeshReferenceIds", ["SelectedReference"] = "RBX_Gen3dMeshSelectedReference", ["NamingParts"] = "RBX_Gen3dMeshNamingParts", ["GenerationId"] = "RBX_Gen3dMeshGenerationId"}]
       53 GETIMPORT                        R9 K21 [table.freeze]
       55 DUPTABLE                         R10 K46 [{"referenceIds"}]
       56 GETIMPORT                        R11 K21 [table.freeze]
       58 NEWTABLE                         R12 0 0
       60 CALL                             R11 1 1
       61 SETTABLEKS                       R11 R10 K45 ["referenceIds"]
       63 CALL                             R9 1 1
       64 DUPTABLE                         R10 K73 [{["SetPrompt"] = "setPrompt", ["AddPromptImage"] = "addPromptImage", ["RemovePromptImage"] = "removePromptImage", ["SetOptions"] = "setOptions", ["GenerateReferences"] = "generateReferences", ["SelectReference"] = "selectReference", ["SuggestParts"] = "suggestParts", ["SuggestPartsAgain"] = "suggestPartsAgain", ["SetSuggestsParts"] = "setSuggestsParts", ["SetPartNames"] = "setPartNames", ["Generate"] = "generate", ["Cancel"] = "cancel", ["Discard"] = "discard"}]
       65 DUPTABLE                         R11 K76 [{["type"] = "auto"}]
       66 GETIMPORT                        R12 K21 [table.freeze]
       68 DUPTABLE                         R13 K80 [{["imageIds"], ["isLoading"] = False}]
       69 GETIMPORT                        R14 K21 [table.freeze]
       71 NEWTABLE                         R15 0 0
       73 CALL                             R14 1 1
       74 SETTABLEKS                       R14 R13 K77 ["imageIds"]
       76 CALL                             R12 1 1
       77 GETIMPORT                        R13 K21 [table.freeze]
       79 DUPTABLE                         R14 K85 [{["output"] = "meshAndTexture", ["parts"], ["maxTriangles"]}]
       80 GETIMPORT                        R15 K21 [table.freeze]
       82 MOVE                             R16 R11
       83 CALL                             R15 1 1
       84 SETTABLEKS                       R15 R14 K83 ["parts"]
       86 GETTABLEKS                       R15 R2 K86 ["MeshGenConstants"]
       88 GETTABLEKS                       R15 R15 K87 ["DEFAULT_MAX_TRIANGLES"]
       90 SETTABLEKS                       R15 R14 K84 ["maxTriangles"]
       92 CALL                             R13 1 1
       93 DUPCLOSURE                       R14 K88 [PROTO_0]
       94 DUPCLOSURE                       R15 K89 [PROTO_1]
       95 DUPCLOSURE                       R16 K90 [PROTO_2]
       96 CAPTURE                          VAL R6
       97 DUPCLOSURE                       R17 K91 [PROTO_3]
       98 CAPTURE                          VAL R5
       99 CAPTURE                          VAL R6
      100 DUPCLOSURE                       R18 K92 [PROTO_4]
      101 CAPTURE                          VAL R5
      102 CAPTURE                          VAL R6
      103 DUPCLOSURE                       R19 K93 [PROTO_5]
      104 CAPTURE                          VAL R0
      105 DUPCLOSURE                       R20 K94 [PROTO_6]
      106 CAPTURE                          VAL R9
      107 CAPTURE                          VAL R0
      108 CAPTURE                          VAL R19
      109 DUPCLOSURE                       R21 K95 [PROTO_7]
      110 CAPTURE                          VAL R5
      111 DUPCLOSURE                       R22 K96 [PROTO_8]
      112 DUPCLOSURE                       R23 K97 [PROTO_9]
      113 CAPTURE                          VAL R19
      114 DUPCLOSURE                       R24 K98 [PROTO_10]
      115 CAPTURE                          VAL R19
      116 DUPCLOSURE                       R25 K99 [PROTO_11]
      117 CAPTURE                          VAL R0
      118 DUPCLOSURE                       R26 K100 [PROTO_12]
      119 DUPCLOSURE                       R27 K101 [PROTO_13]
      120 CAPTURE                          VAL R2
      121 CAPTURE                          VAL R26
      122 DUPCLOSURE                       R28 K102 [PROTO_14]
      123 CAPTURE                          VAL R2
      124 DUPCLOSURE                       R29 K103 [PROTO_15]
      125 CAPTURE                          VAL R0
      126 CAPTURE                          VAL R27
      127 DUPCLOSURE                       R30 K104 [PROTO_16]
      128 CAPTURE                          VAL R13
      129 CAPTURE                          VAL R0
      130 CAPTURE                          VAL R27
      131 CAPTURE                          VAL R2
      132 DUPCLOSURE                       R31 K105 [PROTO_17]
      133 DUPCLOSURE                       R32 K106 [PROTO_19]
      134 CAPTURE                          VAL R6
      135 CAPTURE                          VAL R5
      136 CAPTURE                          VAL R3
      137 NEWTABLE                         R33 2 0
      139 DUPCLOSURE                       R34 K107 [PROTO_20]
      140 SETTABLEKS                       R34 R33 K108 ["publishPopup"]
      142 DUPCLOSURE                       R34 K109 [PROTO_22]
      143 SETTABLEKS                       R34 R33 K110 ["onSessionIntent"]
      145 NEWTABLE                         R34 2 0
      147 DUPCLOSURE                       R35 K111 [PROTO_24]
      148 SETTABLEKS                       R35 R34 K112 ["subscribePopup"]
      150 DUPCLOSURE                       R35 K113 [PROTO_25]
      151 SETTABLEKS                       R35 R34 K114 ["sendSessionIntent"]
      153 DUPTABLE                         R35 K141 [{["Model"], ["View"], ["Intents"], ["PublishState"], ["DEFAULT_OPTIONS"], ["NO_PROMPT_IMAGES"], ["MAX_PROMPT_IMAGES"] = 4, ["isPublishing"], ["isInProgress"], ["isFinished"], ["BoxSessions"], ["toAttributes"], ["fromAttributes"], ["getProgress"], ["readProgress"], ["isStartingReferences"], ["isSameReferenceIds"], ["getProgressKey"], ["readParts"], ["getPartNames"], ["fromPartNames"], ["readMaxTriangles"], ["getBoxState"], ["REFERENCE_COUNT"] = 3}]
      154 SETTABLEKS                       R33 R35 K115 ["Model"]
      156 SETTABLEKS                       R34 R35 K116 ["View"]
      158 SETTABLEKS                       R10 R35 K117 ["Intents"]
      160 SETTABLEKS                       R6 R35 K118 ["PublishState"]
      162 SETTABLEKS                       R13 R35 K119 ["DEFAULT_OPTIONS"]
      164 SETTABLEKS                       R12 R35 K120 ["NO_PROMPT_IMAGES"]
      166 SETTABLEKS                       R16 R35 K123 ["isPublishing"]
      168 SETTABLEKS                       R17 R35 K124 ["isInProgress"]
      170 SETTABLEKS                       R18 R35 K125 ["isFinished"]
      172 SETTABLEKS                       R7 R35 K126 ["BoxSessions"]
      174 SETTABLEKS                       R20 R35 K127 ["toAttributes"]
      176 SETTABLEKS                       R30 R35 K128 ["fromAttributes"]
      178 SETTABLEKS                       R21 R35 K129 ["getProgress"]
      180 SETTABLEKS                       R25 R35 K130 ["readProgress"]
      182 SETTABLEKS                       R22 R35 K131 ["isStartingReferences"]
      184 SETTABLEKS                       R23 R35 K132 ["isSameReferenceIds"]
      186 SETTABLEKS                       R24 R35 K133 ["getProgressKey"]
      188 SETTABLEKS                       R27 R35 K134 ["readParts"]
      190 SETTABLEKS                       R14 R35 K135 ["getPartNames"]
      192 SETTABLEKS                       R15 R35 K136 ["fromPartNames"]
      194 SETTABLEKS                       R28 R35 K137 ["readMaxTriangles"]
      196 SETTABLEKS                       R32 R35 K138 ["getBoxState"]
      198 RETURN                           R35 1
