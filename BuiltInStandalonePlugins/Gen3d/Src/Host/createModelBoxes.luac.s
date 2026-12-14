PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Get"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["Set"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["TextureGen"]
        2 MOVE                             R5 R0
        3 NAMECALL                         R2 R2 K1 ["getText"]
        5 CALL                             R2 3 1
        6 GETUPVAL                         R3 1
        7 MOVE                             R5 R2
        8 MOVE                             R6 R2
        9 NAMECALL                         R3 R3 K2 ["TryBeginRecording"]
       11 CALL                             R3 3 1
       12 MOVE                             R4 R1
       13 CALL                             R4 0 0
       14 JUMPIFNOT                        R3 ; [+7]
       15 GETUPVAL                         R4 1
       16 MOVE                             R6 R3
       17 GETIMPORT                        R7 K6 [Enum.FinishRecordingOperation.Commit]
       19 NAMECALL                         R4 R4 K7 ["FinishRecording"]
       21 CALL                             R4 3 0
       22 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 DUPTABLE                         R1 K3 [{"getSelection", "setSelection", "record"}]
        3 DUPCLOSURE                       R2 K4 [PROTO_0]
        4 CAPTURE                          UPVAL U1
        5 SETTABLEKS                       R2 R1 K0 ["getSelection"]
        7 DUPCLOSURE                       R2 K5 [PROTO_1]
        8 CAPTURE                          UPVAL U1
        9 SETTABLEKS                       R2 R1 K1 ["setSelection"]
       11 NEWCLOSURE                       R2 P2
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U2
       14 SETTABLEKS                       R2 R1 K2 ["record"]
       16 RETURN                           R1 1

PROTO_4:
        0 LOADK                            R4 K0 ["MeshPart"]
        1 NAMECALL                         R2 R0 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 JUMPIF                           R2 ; [+5]
        5 LOADK                            R3 K2 ["Model"]
        6 NAMECALL                         R1 R0 K1 ["IsA"]
        8 CALL                             R1 2 1
        9 JUMPIFNOT                        R1 ; [+4]
       10 GETUPVAL                         R3 0
       11 NAMECALL                         R1 R0 K3 ["IsDescendantOf"]
       13 CALL                             R1 2 1
       14 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getSelection"]
        3 CALL                             R0 0 3
        4 FORGPREP                         R0
        5 LOADK                            R8 K1 ["MeshPart"]
        6 NAMECALL                         R6 R4 K2 ["IsA"]
        8 CALL                             R6 2 1
        9 JUMPIF                           R6 ; [+5]
       10 LOADK                            R7 K3 ["Model"]
       11 NAMECALL                         R5 R4 K2 ["IsA"]
       13 CALL                             R5 2 1
       14 JUMPIFNOT                        R5 ; [+4]
       15 GETUPVAL                         R7 1
       16 NAMECALL                         R5 R4 K4 ["IsDescendantOf"]
       18 CALL                             R5 2 1
       19 JUMPIFNOT                        R5 ; [+31]
       20 GETUPVAL                         R5 2
       21 JUMPIFNOTEQKNIL                  R5 ; [+25]
       23 SETUPVAL                         R4 2
       24 GETUPVAL                         R7 3
       25 NAMECALL                         R5 R4 K5 ["HasTag"]
       27 CALL                             R5 2 1
       28 JUMPIF                           R5 ; [+18]
       29 GETUPVAL                         R5 4
       30 LOADNIL                          R6
       31 LOADNIL                          R7
       32 FORGPREP                         R5
       33 MOVE                             R12 R8
       34 MOVE                             R13 R9
       35 NAMECALL                         R10 R4 K6 ["SetAttribute"]
       37 CALL                             R10 3 0
       38 FORGLOOP                         R5 2 ; [-6]
       40 LOADK                            R7 K7 ["RBX_Gen3dTextureTargetId"]
       41 NAMECALL                         R8 R4 K8 ["GetDebugId"]
       43 CALL                             R8 1 -1
       44 NAMECALL                         R5 R4 K6 ["SetAttribute"]
       46 CALL                             R5 -1 0
       47 GETUPVAL                         R7 3
       48 NAMECALL                         R5 R4 K9 ["AddTag"]
       50 CALL                             R5 2 0
       51 FORGLOOP                         R0 2 ; [-47]
       53 RETURN                           R0 0

PROTO_6:
        0 LOADNIL                          R2
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K0 ["record"]
        4 LOADK                            R4 K1 ["StartSessionWaypoint"]
        5 NEWCLOSURE                       R5 P0
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          REF R2
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          VAL R0
       11 CALL                             R3 2 0
       12 CLOSEUPVALS                      R2
       13 RETURN                           R2 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["create"]
        3 CALL                             R0 0 1
        4 GETTABLEKS                       R0 R0 K1 ["release"]
        6 GETUPVAL                         R1 1
        7 CALL                             R0 1 0
        8 GETUPVAL                         R0 1
        9 GETUPVAL                         R2 2
       10 NAMECALL                         R0 R0 K2 ["RemoveTag"]
       12 CALL                             R0 2 0
       13 GETUPVAL                         R0 1
       14 NAMECALL                         R0 R0 K3 ["GetAttributes"]
       16 CALL                             R0 1 3
       17 FORGPREP                         R0
       18 LOADN                            R7 1
       19 LOADN                            R8 9
       20 FASTCALL3                        STRING_SUB R3 R7 R8
       22 MOVE                             R6 R3
       23 GETIMPORT                        R5 K6 [string.sub]
       25 CALL                             R5 3 1
       26 JUMPIFNOTEQKS                    R5 K7 ["RBX_Gen3d"] ; [+7]
       28 GETUPVAL                         R5 1
       29 MOVE                             R7 R3
       30 LOADNIL                          R8
       31 NAMECALL                         R5 R5 K8 ["SetAttribute"]
       33 CALL                             R5 3 0
       34 FORGLOOP                         R0 1 ; [-17]
       36 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["record"]
        3 LOADK                            R2 K1 ["EndSessionWaypoint"]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          VAL R0
        7 CAPTURE                          UPVAL U2
        8 CALL                             R1 2 0
        9 RETURN                           R0 0

PROTO_9:
        0 LOADK                            R4 K0 ["RBX_Gen3dTextureTargetId"]
        1 NAMECALL                         R2 R0 K1 ["GetAttribute"]
        3 CALL                             R2 2 1
        4 JUMPIF                           R1 ; [+9]
        5 FASTCALL1                        TYPEOF R2 ; [+3]
        6 MOVE                             R4 R2
        7 GETIMPORT                        R3 K3 [typeof]
        9 CALL                             R3 1 1
       10 JUMPIFNOTEQKS                    R3 K4 ["string"] ; [+3]
       12 JUMPIFNOTEQKS                    R2 K5 [""] ; [+8]
       14 LOADK                            R5 K0 ["RBX_Gen3dTextureTargetId"]
       15 NAMECALL                         R6 R0 K6 ["GetDebugId"]
       17 CALL                             R6 1 -1
       18 NAMECALL                         R3 R0 K7 ["SetAttribute"]
       20 CALL                             R3 -1 0
       21 JUMPIFNOT                        R1 ; [+5]
       22 GETUPVAL                         R5 0
       23 LOADNIL                          R6
       24 NAMECALL                         R3 R0 K7 ["SetAttribute"]
       26 CALL                             R3 3 0
       27 GETUPVAL                         R3 1
       28 MOVE                             R4 R0
       29 CALL                             R3 1 0
       30 RETURN                           R0 0

PROTO_10:
        0 GETIMPORT                        R1 K2 [table.find]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K3 ["getSelection"]
        5 CALL                             R2 0 1
        6 MOVE                             R3 R0
        7 CALL                             R1 2 1
        8 JUMPIFNOTEQKNIL                  R1 ; [+10]
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K4 ["setSelection"]
       13 NEWTABLE                         R2 0 1
       15 MOVE                             R3 R0
       16 SETLIST                          R2 R3 1 [1]
       18 CALL                             R1 1 0
       19 RETURN                           R0 0

PROTO_11:
        0 MOVE                             R3 R2
        1 JUMPIF                           R3 ; [+2]
        2 GETUPVAL                         R3 0
        3 CALL                             R3 0 1
        4 DUPTABLE                         R4 K5 [{"tag", "spawnBox", "removeBox", "followBox", "focusBox"}]
        5 SETTABLEKS                       R0 R4 K0 ["tag"]
        7 NEWCLOSURE                       R5 P0
        8 CAPTURE                          VAL R3
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R5 R4 K1 ["spawnBox"]
       13 NEWCLOSURE                       R5 P1
       14 CAPTURE                          VAL R3
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          VAL R0
       17 SETTABLEKS                       R5 R4 K2 ["removeBox"]
       19 NEWCLOSURE                       R5 P2
       20 CAPTURE                          UPVAL U3
       21 CAPTURE                          VAL R1
       22 SETTABLEKS                       R5 R4 K3 ["followBox"]
       24 NEWCLOSURE                       R5 P3
       25 CAPTURE                          VAL R3
       26 SETTABLEKS                       R5 R4 K4 ["focusBox"]
       28 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["ChangeHistoryService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["Selection"]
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
       27 GETTABLEKS                       R5 R3 K12 ["Src"]
       29 GETTABLEKS                       R5 R5 K13 ["Util"]
       31 GETTABLEKS                       R5 R5 K14 ["BoxSessionsViewModel"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K11 [require]
       36 GETTABLEKS                       R6 R3 K12 ["Src"]
       38 GETTABLEKS                       R6 R6 K15 ["Host"]
       40 GETTABLEKS                       R6 R6 K16 ["createBoxSessionsHost"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K11 [require]
       45 GETTABLEKS                       R7 R3 K12 ["Src"]
       47 GETTABLEKS                       R7 R7 K15 ["Host"]
       49 GETTABLEKS                       R7 R7 K17 ["createHeldOriginals"]
       51 CALL                             R6 1 1
       52 GETTABLEKS                       R7 R6 K18 ["ORIGINAL_ID_ATTRIBUTE"]
       54 GETIMPORT                        R8 K11 [require]
       56 GETTABLEKS                       R9 R3 K12 ["Src"]
       58 GETTABLEKS                       R9 R9 K13 ["Util"]
       60 GETTABLEKS                       R9 R9 K19 ["createLocalization"]
       62 CALL                             R8 1 1
       63 DUPCLOSURE                       R9 K20 [PROTO_3]
       64 CAPTURE                          VAL R8
       65 CAPTURE                          VAL R1
       66 CAPTURE                          VAL R0
       67 DUPCLOSURE                       R10 K21 [PROTO_4]
       68 CAPTURE                          VAL R2
       69 DUPCLOSURE                       R11 K22 [PROTO_11]
       70 CAPTURE                          VAL R9
       71 CAPTURE                          VAL R2
       72 CAPTURE                          VAL R6
       73 CAPTURE                          VAL R7
       74 DUPTABLE                         R12 K26 [{["create"], ["TARGET_ID_ATTRIBUTE"] = "RBX_Gen3dTextureTargetId"}]
       75 SETTABLEKS                       R11 R12 K23 ["create"]
       77 RETURN                           R12 1
