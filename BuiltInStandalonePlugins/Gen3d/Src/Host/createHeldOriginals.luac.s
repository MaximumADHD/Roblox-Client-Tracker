PROTO_0:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 LOADN                            R8 1
        5 LENGTH                           R9 R5
        6 FASTCALL3                        STRING_SUB R0 R8 R9
        8 MOVE                             R7 R0
        9 GETIMPORT                        R6 K2 [string.sub]
       11 CALL                             R6 3 1
       12 JUMPIFNOTEQ                      R6 R5 ; [+3]
       14 LOADB                            R6 1
       15 RETURN                           R6 1
       16 FORGLOOP                         R1 2 ; [-13]
       18 LOADB                            R1 0
       19 RETURN                           R1 1

PROTO_1:
        0 NAMECALL                         R1 R0 K0 ["GetAttributes"]
        2 CALL                             R1 1 3
        3 FORGPREP                         R1
        4 GETUPVAL                         R7 0
        5 LOADNIL                          R8
        6 LOADNIL                          R9
        7 FORGPREP                         R7
        8 LOADN                            R14 1
        9 LENGTH                           R15 R11
       10 FASTCALL3                        STRING_SUB R4 R14 R15
       12 MOVE                             R13 R4
       13 GETIMPORT                        R12 K3 [string.sub]
       15 CALL                             R12 3 1
       16 JUMPIFNOTEQ                      R12 R11 ; [+3]
       18 LOADB                            R6 1
       19 JUMP                             ; [+3]
       20 FORGLOOP                         R7 2 ; [-13]
       22 LOADB                            R6 0
       23 JUMPIFNOT                        R6 ; [+5]
       24 MOVE                             R8 R4
       25 LOADNIL                          R9
       26 NAMECALL                         R6 R0 K4 ["SetAttribute"]
       28 CALL                             R6 3 0
       29 FORGLOOP                         R1 1 ; [-26]
       31 GETUPVAL                         R1 1
       32 MOVE                             R3 R0
       33 NAMECALL                         R1 R1 K5 ["GetTags"]
       35 CALL                             R1 2 3
       36 FORGPREP                         R1
       37 GETUPVAL                         R7 0
       38 LOADNIL                          R8
       39 LOADNIL                          R9
       40 FORGPREP                         R7
       41 LOADN                            R14 1
       42 LENGTH                           R15 R11
       43 FASTCALL3                        STRING_SUB R5 R14 R15
       45 MOVE                             R13 R5
       46 GETIMPORT                        R12 K3 [string.sub]
       48 CALL                             R12 3 1
       49 JUMPIFNOTEQ                      R12 R11 ; [+3]
       51 LOADB                            R6 1
       52 JUMP                             ; [+3]
       53 FORGLOOP                         R7 2 ; [-13]
       55 LOADB                            R6 0
       56 JUMPIFNOT                        R6 ; [+4]
       57 MOVE                             R8 R5
       58 NAMECALL                         R6 R0 K6 ["RemoveTag"]
       60 CALL                             R6 2 0
       61 FORGLOOP                         R1 2 ; [-25]
       63 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["RBX_Gen3dTextureOriginals"]
        2 NAMECALL                         R0 R0 K1 ["FindFirstChild"]
        4 CALL                             R0 2 1
        5 JUMPIFNOT                        R0 ; [+7]
        6 LOADK                            R4 K2 ["Folder"]
        7 NAMECALL                         R2 R0 K3 ["IsA"]
        9 CALL                             R2 2 1
       10 JUMPIFNOT                        R2 ; [+2]
       11 MOVE                             R1 R0
       12 RETURN                           R1 1
       13 LOADNIL                          R1
       14 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["RBX_Gen3dTextureOriginals"]
        2 NAMECALL                         R1 R1 K1 ["FindFirstChild"]
        4 CALL                             R1 2 1
        5 JUMPIFNOT                        R1 ; [+7]
        6 LOADK                            R4 K2 ["Folder"]
        7 NAMECALL                         R2 R1 K3 ["IsA"]
        9 CALL                             R2 2 1
       10 JUMPIFNOT                        R2 ; [+2]
       11 MOVE                             R0 R1
       12 JUMP                             ; [+1]
       13 LOADNIL                          R0
       14 JUMPIFNOT                        R0 ; [+1]
       15 RETURN                           R0 1
       16 GETIMPORT                        R1 K6 [Instance.new]
       18 LOADK                            R2 K2 ["Folder"]
       19 CALL                             R1 1 1
       20 LOADK                            R2 K0 ["RBX_Gen3dTextureOriginals"]
       21 SETTABLEKS                       R2 R1 K7 ["Name"]
       23 GETUPVAL                         R2 0
       24 SETTABLEKS                       R2 R1 K8 ["Parent"]
       26 RETURN                           R1 1

PROTO_4:
        0 LOADK                            R3 K0 ["RBX_Gen3dTextureOriginalId"]
        1 NAMECALL                         R1 R0 K1 ["GetAttribute"]
        3 CALL                             R1 2 1
        4 GETUPVAL                         R3 0
        5 LOADK                            R5 K2 ["RBX_Gen3dTextureOriginals"]
        6 NAMECALL                         R3 R3 K3 ["FindFirstChild"]
        8 CALL                             R3 2 1
        9 JUMPIFNOT                        R3 ; [+7]
       10 LOADK                            R6 K4 ["Folder"]
       11 NAMECALL                         R4 R3 K5 ["IsA"]
       13 CALL                             R4 2 1
       14 JUMPIFNOT                        R4 ; [+2]
       15 MOVE                             R2 R3
       16 JUMP                             ; [+1]
       17 LOADNIL                          R2
       18 FASTCALL1                        TYPEOF R1 ; [+3]
       19 MOVE                             R4 R1
       20 GETIMPORT                        R3 K7 [typeof]
       22 CALL                             R3 1 1
       23 JUMPIFNOTEQKS                    R3 K8 ["string"] ; [+3]
       25 JUMPIFNOTEQKNIL                  R2 ; [+3]
       27 LOADNIL                          R3
       28 RETURN                           R3 1
       29 NAMECALL                         R3 R2 K9 ["GetChildren"]
       31 CALL                             R3 1 3
       32 FORGPREP                         R3
       33 LOADK                            R10 K0 ["RBX_Gen3dTextureOriginalId"]
       34 NAMECALL                         R8 R7 K1 ["GetAttribute"]
       36 CALL                             R8 2 1
       37 JUMPIFNOTEQ                      R8 R1 ; [+7]
       39 LOADK                            R10 K10 ["PVInstance"]
       40 NAMECALL                         R8 R7 K5 ["IsA"]
       42 CALL                             R8 2 1
       43 JUMPIFNOT                        R8 ; [+1]
       44 RETURN                           R7 1
       45 FORGLOOP                         R3 2 ; [-13]
       47 LOADNIL                          R3
       48 RETURN                           R3 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 LOADK                            R4 K0 ["RBX_Gen3dTextureOriginalId"]
        4 LOADNIL                          R5
        5 NAMECALL                         R2 R0 K1 ["SetAttribute"]
        7 CALL                             R2 3 0
        8 JUMPIFNOT                        R1 ; [+3]
        9 LOADNIL                          R2
       10 SETTABLEKS                       R2 R1 K2 ["Parent"]
       12 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["GenerationUtils"]
        3 GETTABLEKS                       R2 R2 K1 ["cloneAsArchivable"]
        5 MOVE                             R3 R0
        6 LOADB                            R4 1
        7 FASTPCALL                        pcall 3 ; [+2]
        8 GETIMPORT                        R1 K3 [pcall]
       10 CALL                             R1 3 2
       11 JUMPIFNOT                        R1 ; [+2]
       12 JUMPIFNOTEQKNIL                  R2 ; [+3]
       14 LOADNIL                          R3
       15 RETURN                           R3 1
       16 GETUPVAL                         R3 1
       17 MOVE                             R4 R2
       18 CALL                             R3 1 0
       19 RETURN                           R2 1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 LOADB                            R4 0
        2 NAMECALL                         R2 R2 K0 ["GenerateGUID"]
        4 CALL                             R2 2 1
        5 LOADK                            R5 K1 ["RBX_Gen3dTextureOriginalId"]
        6 MOVE                             R6 R2
        7 NAMECALL                         R3 R0 K2 ["SetAttribute"]
        9 CALL                             R3 3 0
       10 GETUPVAL                         R5 1
       11 LOADK                            R7 K3 ["RBX_Gen3dTextureOriginals"]
       12 NAMECALL                         R5 R5 K4 ["FindFirstChild"]
       14 CALL                             R5 2 1
       15 JUMPIFNOT                        R5 ; [+7]
       16 LOADK                            R8 K5 ["Folder"]
       17 NAMECALL                         R6 R5 K6 ["IsA"]
       19 CALL                             R6 2 1
       20 JUMPIFNOT                        R6 ; [+2]
       21 MOVE                             R4 R5
       22 JUMP                             ; [+1]
       23 LOADNIL                          R4
       24 JUMPIFNOT                        R4 ; [+2]
       25 MOVE                             R3 R4
       26 JUMP                             ; [+11]
       27 GETIMPORT                        R5 K9 [Instance.new]
       29 LOADK                            R6 K5 ["Folder"]
       30 CALL                             R5 1 1
       31 LOADK                            R6 K3 ["RBX_Gen3dTextureOriginals"]
       32 SETTABLEKS                       R6 R5 K10 ["Name"]
       34 GETUPVAL                         R6 1
       35 SETTABLEKS                       R6 R5 K11 ["Parent"]
       37 MOVE                             R3 R5
       38 SETTABLEKS                       R3 R0 K11 ["Parent"]
       40 LOADK                            R5 K1 ["RBX_Gen3dTextureOriginalId"]
       41 MOVE                             R6 R2
       42 NAMECALL                         R3 R1 K2 ["SetAttribute"]
       44 CALL                             R3 3 0
       45 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFNOTEQKNIL                  R2 ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_9:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 CALL                             R3 1 1
        3 JUMPIFNOTEQKNIL                  R3 ; [+3]
        5 LOADNIL                          R4
        6 RETURN                           R4 1
        7 GETUPVAL                         R4 1
        8 LOADK                            R6 K0 ["Gen3dRevertHeldTexture"]
        9 MOVE                             R7 R1
       10 NAMECALL                         R4 R4 K1 ["TryBeginRecording"]
       12 CALL                             R4 3 1
       13 LOADK                            R7 K2 ["RBX_Gen3dTextureOriginalId"]
       14 LOADNIL                          R8
       15 NAMECALL                         R5 R3 K3 ["SetAttribute"]
       17 CALL                             R5 3 0
       18 LOADK                            R7 K2 ["RBX_Gen3dTextureOriginalId"]
       19 LOADNIL                          R8
       20 NAMECALL                         R5 R0 K3 ["SetAttribute"]
       22 CALL                             R5 3 0
       23 GETTABLEKS                       R5 R0 K4 ["Parent"]
       25 SETTABLEKS                       R5 R3 K4 ["Parent"]
       27 MOVE                             R5 R2
       28 MOVE                             R6 R3
       29 CALL                             R5 1 0
       30 LOADNIL                          R5
       31 SETTABLEKS                       R5 R0 K4 ["Parent"]
       33 JUMPIFNOT                        R4 ; [+7]
       34 GETUPVAL                         R5 1
       35 MOVE                             R7 R4
       36 GETIMPORT                        R8 K8 [Enum.FinishRecordingOperation.Commit]
       38 NAMECALL                         R5 R5 K9 ["FinishRecording"]
       40 CALL                             R5 3 0
       41 RETURN                           R3 1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetChildren"]
        3 CALL                             R0 1 3
        4 FORGPREP                         R0
        5 LOADK                            R7 K1 ["RBX_Gen3dTextureOriginalId"]
        6 NAMECALL                         R5 R4 K2 ["GetAttribute"]
        8 CALL                             R5 2 1
        9 FASTCALL1                        TYPEOF R5 ; [+3]
       10 MOVE                             R7 R5
       11 GETIMPORT                        R6 K4 [typeof]
       13 CALL                             R6 1 1
       14 JUMPIFNOTEQKS                    R6 K5 ["string"] ; [+4]
       16 GETUPVAL                         R7 1
       17 GETTABLE                         R6 R7 R5
       18 JUMPIF                           R6 ; [+3]
       19 LOADNIL                          R6
       20 SETTABLEKS                       R6 R4 K6 ["Parent"]
       22 FORGLOOP                         R0 2 ; [-18]
       24 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["RBX_Gen3dTextureOriginals"]
        2 NAMECALL                         R1 R1 K1 ["FindFirstChild"]
        4 CALL                             R1 2 1
        5 JUMPIFNOT                        R1 ; [+7]
        6 LOADK                            R4 K2 ["Folder"]
        7 NAMECALL                         R2 R1 K3 ["IsA"]
        9 CALL                             R2 2 1
       10 JUMPIFNOT                        R2 ; [+2]
       11 MOVE                             R0 R1
       12 JUMP                             ; [+1]
       13 LOADNIL                          R0
       14 JUMPIFNOTEQKNIL                  R0 ; [+2]
       16 RETURN                           R0 0
       17 NEWTABLE                         R1 0 0
       19 GETUPVAL                         R2 1
       20 NAMECALL                         R2 R2 K4 ["GetDescendants"]
       22 CALL                             R2 1 3
       23 FORGPREP                         R2
       24 LOADK                            R9 K5 ["RBX_Gen3dTextureOriginalId"]
       25 NAMECALL                         R7 R6 K6 ["GetAttribute"]
       27 CALL                             R7 2 1
       28 FASTCALL1                        TYPEOF R7 ; [+3]
       29 MOVE                             R9 R7
       30 GETIMPORT                        R8 K8 [typeof]
       32 CALL                             R8 1 1
       33 JUMPIFNOTEQKS                    R8 K9 ["string"] ; [+3]
       35 LOADB                            R8 1
       36 SETTABLE                         R8 R1 R7
       37 FORGLOOP                         R2 2 ; [-14]
       39 GETUPVAL                         R2 2
       40 NEWCLOSURE                       R3 P0
       41 CAPTURE                          VAL R0
       42 CAPTURE                          VAL R1
       43 CALL                             R2 1 0
       44 RETURN                           R0 0

PROTO_12:
        0 DUPCLOSURE                       R0 K0 [PROTO_5]
        1 CAPTURE                          UPVAL U0
        2 DUPTABLE                         R1 K7 [{"capture", "keep", "hasOriginal", "restore", "release", "prune"}]
        3 DUPCLOSURE                       R2 K8 [PROTO_6]
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 SETTABLEKS                       R2 R1 K1 ["capture"]
        8 DUPCLOSURE                       R2 K9 [PROTO_7]
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U4
       11 SETTABLEKS                       R2 R1 K2 ["keep"]
       13 DUPCLOSURE                       R2 K10 [PROTO_8]
       14 CAPTURE                          UPVAL U0
       15 SETTABLEKS                       R2 R1 K3 ["hasOriginal"]
       17 DUPCLOSURE                       R2 K11 [PROTO_9]
       18 CAPTURE                          UPVAL U0
       19 CAPTURE                          UPVAL U5
       20 SETTABLEKS                       R2 R1 K4 ["restore"]
       22 SETTABLEKS                       R0 R1 K5 ["release"]
       24 DUPCLOSURE                       R2 K12 [PROTO_11]
       25 CAPTURE                          UPVAL U4
       26 CAPTURE                          UPVAL U6
       27 CAPTURE                          UPVAL U7
       28 SETTABLEKS                       R2 R1 K6 ["prune"]
       30 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["ChangeHistoryService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["CollectionService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["HttpService"]
       16 NAMECALL                         R2 R2 K3 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K1 [game]
       21 LOADK                            R5 K6 ["ServerStorage"]
       22 NAMECALL                         R3 R3 K3 ["GetService"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K1 [game]
       27 LOADK                            R6 K7 ["Workspace"]
       28 NAMECALL                         R4 R4 K3 ["GetService"]
       30 CALL                             R4 2 1
       31 GETIMPORT                        R5 K9 [script]
       33 LOADK                            R7 K10 ["Gen3d"]
       34 NAMECALL                         R5 R5 K11 ["FindFirstAncestor"]
       36 CALL                             R5 2 1
       37 GETIMPORT                        R6 K13 [require]
       39 GETTABLEKS                       R7 R5 K14 ["Packages"]
       41 GETTABLEKS                       R7 R7 K15 ["Gen3dCore"]
       43 CALL                             R6 1 1
       44 GETIMPORT                        R7 K13 [require]
       46 GETTABLEKS                       R8 R5 K16 ["Src"]
       48 GETTABLEKS                       R8 R8 K17 ["Host"]
       50 GETTABLEKS                       R8 R8 K18 ["recordWithLastChange"]
       52 CALL                             R7 1 1
       53 NEWTABLE                         R8 0 2
       55 LOADK                            R9 K19 ["RBX_Gen3d"]
       56 LOADK                            R10 K20 ["RBXGen3d"]
       57 SETLIST                          R8 R9 2 [1]
       59 DUPCLOSURE                       R9 K21 [PROTO_0]
       60 CAPTURE                          VAL R8
       61 DUPCLOSURE                       R10 K22 [PROTO_1]
       62 CAPTURE                          VAL R8
       63 CAPTURE                          VAL R1
       64 DUPCLOSURE                       R11 K23 [PROTO_2]
       65 CAPTURE                          VAL R3
       66 DUPCLOSURE                       R12 K24 [PROTO_3]
       67 CAPTURE                          VAL R3
       68 DUPCLOSURE                       R13 K25 [PROTO_4]
       69 CAPTURE                          VAL R3
       70 DUPCLOSURE                       R14 K26 [PROTO_12]
       71 CAPTURE                          VAL R13
       72 CAPTURE                          VAL R6
       73 CAPTURE                          VAL R10
       74 CAPTURE                          VAL R2
       75 CAPTURE                          VAL R3
       76 CAPTURE                          VAL R0
       77 CAPTURE                          VAL R4
       78 CAPTURE                          VAL R7
       79 DUPTABLE                         R15 K30 [{["create"], ["ORIGINAL_ID_ATTRIBUTE"] = "RBX_Gen3dTextureOriginalId"}]
       80 SETTABLEKS                       R14 R15 K27 ["create"]
       82 RETURN                           R15 1
