PROTO_0:
        0 LOADNIL                          R1
        1 NAMECALL                         R2 R0 K0 ["GetChildren"]
        3 CALL                             R2 1 3
        4 FORGPREP                         R2
        5 GETTABLEKS                       R7 R6 K1 ["Name"]
        7 JUMPIFNOTEQKS                    R7 K2 ["RBX_ANNOTATIONS"] ; [+29]
        9 LOADK                            R9 K3 ["Folder"]
       10 NAMECALL                         R7 R6 K4 ["IsA"]
       12 CALL                             R7 2 1
       13 JUMPIFNOT                        R7 ; [+15]
       14 LOADK                            R9 K5 ["owner"]
       15 NAMECALL                         R7 R6 K6 ["GetAttribute"]
       17 CALL                             R7 2 1
       18 JUMPIFNOTEQKS                    R7 K7 ["AnnotationsEditor"] ; [+10]
       20 LOADK                            R9 K8 ["schemaVersion"]
       21 NAMECALL                         R7 R6 K6 ["GetAttribute"]
       23 CALL                             R7 2 1
       24 GETUPVAL                         R8 0
       25 GETTABLEKS                       R8 R8 K9 ["SCHEMA_VERSION"]
       27 JUMPIFEQ                         R7 R8 ; [+4]
       29 LOADNIL                          R7
       30 LOADK                            R8 K10 ["RBX_ANNOTATIONS is already used by another system. Rename it and try again."]
       31 RETURN                           R7 2
       32 JUMPIFNOT                        R1 ; [+3]
       33 LOADNIL                          R7
       34 LOADK                            R8 K11 ["Multiple annotation folders exist. Keep one RBX_ANNOTATIONS folder and try again."]
       35 RETURN                           R7 2
       36 MOVE                             R1 R6
       37 FORGLOOP                         R2 2 ; [-33]
       39 MOVE                             R2 R1
       40 LOADNIL                          R3
       41 RETURN                           R2 2

PROTO_1:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R2
        3 RETURN                           R2 1
        4 NAMECALL                         R2 R0 K0 ["GetChildren"]
        6 CALL                             R2 1 3
        7 FORGPREP                         R2
        8 LOADK                            R9 K1 ["id"]
        9 NAMECALL                         R7 R6 K2 ["GetAttribute"]
       11 CALL                             R7 2 1
       12 JUMPIFNOTEQ                      R7 R1 ; [+2]
       14 RETURN                           R6 1
       15 FORGLOOP                         R2 2 ; [-8]
       17 LOADNIL                          R2
       18 RETURN                           R2 1

PROTO_2:
        0 LOADK                            R8 K0 ["Workspace"]
        1 NAMECALL                         R6 R3 K1 ["GetService"]
        3 CALL                             R6 2 1
        4 GETTABLEKS                       R6 R6 K2 ["CurrentCamera"]
        6 GETTABLEKS                       R7 R0 K3 ["view"]
        8 JUMPIF                           R7 ; [+4]
        9 GETUPVAL                         R7 0
       10 MOVE                             R8 R6
       11 MOVE                             R9 R5
       12 CALL                             R7 2 1
       13 GETTABLEKS                       R8 R7 K4 ["viewportSize"]
       15 GETTABLEKS                       R8 R8 K5 ["X"]
       17 LOADN                            R9 0
       18 JUMPIFLE                         R8 R9 ; [+8]
       20 GETTABLEKS                       R8 R7 K4 ["viewportSize"]
       22 GETTABLEKS                       R8 R8 K6 ["Y"]
       24 LOADN                            R9 0
       25 JUMPIFNOTLE                      R8 R9 ; [+4]
       27 LOADNIL                          R8
       28 LOADK                            R9 K7 ["The scene viewport is unavailable. Try saving again shortly."]
       29 RETURN                           R8 2
       30 NEWTABLE                         R8 0 0
       32 GETTABLEKS                       R9 R0 K8 ["captures"]
       34 LOADNIL                          R10
       35 LOADNIL                          R11
       36 FORGPREP                         R9
       37 GETTABLEKS                       R14 R13 K9 ["context"]
       39 GETTABLEKS                       R14 R14 K10 ["kind"]
       41 GETUPVAL                         R15 1
       42 GETTABLEKS                       R15 R15 K11 ["get"]
       44 MOVE                             R16 R14
       45 CALL                             R15 1 1
       46 GETTABLEKS                       R15 R15 K12 ["capture"]
       48 GETTABLEKS                       R16 R13 K9 ["context"]
       50 CALL                             R15 1 1
       51 SETTABLE                         R15 R8 R14
       52 FORGLOOP                         R9 2 ; [-16]
       54 GETUPVAL                         R9 2
       55 GETTABLEKS                       R9 R9 K12 ["capture"]
       57 MOVE                             R10 R0
       58 MOVE                             R11 R1
       59 MOVE                             R12 R2
       60 MOVE                             R13 R3
       61 MOVE                             R14 R4
       62 MOVE                             R15 R7
       63 CALL                             R9 6 1
       64 DUPTABLE                         R10 K15 [{"metadata", "contexts"}]
       65 SETTABLEKS                       R9 R10 K13 ["metadata"]
       67 SETTABLEKS                       R8 R10 K14 ["contexts"]
       69 LOADNIL                          R11
       70 RETURN                           R10 2

PROTO_3:
        0 GETIMPORT                        R2 K2 [Instance.new]
        2 LOADK                            R3 K3 ["Configuration"]
        3 CALL                             R2 1 1
        4 GETTABLEKS                       R3 R1 K4 ["childName"]
        6 SETTABLEKS                       R3 R2 K5 ["Name"]
        8 LOADK                            R5 K6 ["kind"]
        9 GETTABLEKS                       R6 R1 K6 ["kind"]
       11 NAMECALL                         R3 R2 K7 ["SetAttribute"]
       13 CALL                             R3 3 0
       14 SETTABLEKS                       R0 R2 K8 ["Parent"]
       16 RETURN                           R2 1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["metadata"]
        2 GETIMPORT                        R2 K3 [Instance.new]
        4 LOADK                            R3 K4 ["Configuration"]
        5 CALL                             R2 1 1
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K5 ["write"]
        9 MOVE                             R4 R1
       10 MOVE                             R5 R2
       11 CALL                             R3 2 0
       12 NEWTABLE                         R3 0 0
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R4 R4 K6 ["all"]
       17 LOADNIL                          R5
       18 LOADNIL                          R6
       19 FORGPREP                         R4
       20 GETTABLEKS                       R10 R0 K7 ["contexts"]
       22 GETTABLEKS                       R11 R8 K8 ["kind"]
       24 GETTABLE                         R9 R10 R11
       25 JUMPIFEQKNIL                     R9 ; [+29]
       27 GETTABLEKS                       R10 R8 K5 ["write"]
       29 MOVE                             R11 R9
       30 GETIMPORT                        R12 K3 [Instance.new]
       32 LOADK                            R13 K4 ["Configuration"]
       33 CALL                             R12 1 1
       34 GETTABLEKS                       R13 R8 K9 ["childName"]
       36 SETTABLEKS                       R13 R12 K10 ["Name"]
       38 LOADK                            R15 K8 ["kind"]
       39 GETTABLEKS                       R16 R8 K8 ["kind"]
       41 NAMECALL                         R13 R12 K11 ["SetAttribute"]
       43 CALL                             R13 3 0
       44 SETTABLEKS                       R2 R12 K12 ["Parent"]
       46 CALL                             R10 2 0
       47 GETTABLEKS                       R12 R8 K9 ["childName"]
       49 FASTCALL2                        TABLE_INSERT R3 R12 ; [+4]
       51 MOVE                             R11 R3
       52 GETIMPORT                        R10 K15 [table.insert]
       54 CALL                             R10 2 0
       55 FORGLOOP                         R4 2 ; [-36]
       57 LOADK                            R4 K16 ["%* - %* - %*"]
       58 GETIMPORT                        R6 K18 [table.concat]
       60 MOVE                             R7 R3
       61 LOADK                            R8 K19 [" + "]
       62 CALL                             R6 2 1
       63 GETTABLEKS                       R7 R1 K20 ["userId"]
       65 GETTABLEKS                       R9 R1 K21 ["id"]
       67 LOADN                            R10 1
       68 LOADN                            R11 8
       69 FASTCALL                         STRING_SUB ; [+2]
       70 GETIMPORT                        R8 K24 [string.sub]
       72 CALL                             R8 3 1
       73 NAMECALL                         R4 R4 K25 ["format"]
       75 CALL                             R4 4 1
       76 SETTABLEKS                       R4 R2 K10 ["Name"]
       78 RETURN                           R2 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+25]
        2 GETIMPORT                        R0 K2 [Instance.new]
        4 LOADK                            R1 K3 ["Folder"]
        5 CALL                             R0 1 1
        6 SETUPVAL                         R0 1
        7 GETUPVAL                         R0 1
        8 LOADK                            R1 K4 ["RBX_ANNOTATIONS"]
        9 SETTABLEKS                       R1 R0 K5 ["Name"]
       11 LOADK                            R3 K6 ["owner"]
       12 LOADK                            R4 K7 ["AnnotationsEditor"]
       13 NAMECALL                         R1 R0 K8 ["SetAttribute"]
       15 CALL                             R1 3 0
       16 LOADK                            R3 K9 ["schemaVersion"]
       17 GETUPVAL                         R4 2
       18 GETTABLEKS                       R4 R4 K10 ["SCHEMA_VERSION"]
       20 NAMECALL                         R1 R0 K8 ["SetAttribute"]
       22 CALL                             R1 3 0
       23 GETUPVAL                         R1 3
       24 SETTABLEKS                       R1 R0 K11 ["Parent"]
       26 SETUPVAL                         R0 0
       27 GETUPVAL                         R0 4
       28 JUMPIFNOT                        R0 ; [+4]
       29 GETUPVAL                         R0 4
       30 LOADNIL                          R1
       31 SETTABLEKS                       R1 R0 K11 ["Parent"]
       33 GETUPVAL                         R0 5
       34 GETUPVAL                         R1 0
       35 SETTABLEKS                       R1 R0 K11 ["Parent"]
       37 GETUPVAL                         R0 6
       38 GETUPVAL                         R2 7
       39 GETIMPORT                        R3 K15 [Enum.FinishRecordingOperation.Commit]
       41 NAMECALL                         R0 R0 K16 ["FinishRecording"]
       43 CALL                             R0 3 0
       44 RETURN                           R0 0

PROTO_6:
        0 LOADK                            R4 K0 ["ServerStorage"]
        1 NAMECALL                         R2 R1 K1 ["GetService"]
        3 CALL                             R2 2 1
        4 GETUPVAL                         R3 0
        5 MOVE                             R4 R2
        6 CALL                             R3 1 2
        7 JUMPIFNOT                        R4 ; [+2]
        8 CLOSEUPVALS                      R3
        9 RETURN                           R4 1
       10 GETUPVAL                         R5 1
       11 MOVE                             R6 R3
       12 GETTABLEKS                       R7 R0 K2 ["metadata"]
       14 GETTABLEKS                       R7 R7 K3 ["id"]
       16 CALL                             R5 2 1
       17 GETUPVAL                         R6 2
       18 MOVE                             R7 R0
       19 CALL                             R6 1 1
       20 LOADK                            R9 K4 ["ChangeHistoryService"]
       21 NAMECALL                         R7 R1 K1 ["GetService"]
       23 CALL                             R7 2 1
       24 LOADK                            R10 K5 ["SaveAnnotation"]
       25 LOADK                            R11 K6 ["Save Annotation"]
       26 NAMECALL                         R8 R7 K7 ["TryBeginRecording"]
       28 CALL                             R8 3 1
       29 JUMPIF                           R8 ; [+6]
       30 NAMECALL                         R9 R6 K8 ["Destroy"]
       32 CALL                             R9 1 0
       33 LOADK                            R9 K9 ["Another Studio operation is in progress. Try saving again."]
       34 CLOSEUPVALS                      R3
       35 RETURN                           R9 1
       36 LOADNIL                          R9
       37 NEWCLOSURE                       R11 P0
       38 CAPTURE                          REF R3
       39 CAPTURE                          REF R9
       40 CAPTURE                          UPVAL U3
       41 CAPTURE                          VAL R2
       42 CAPTURE                          VAL R5
       43 CAPTURE                          VAL R6
       44 CAPTURE                          VAL R7
       45 CAPTURE                          VAL R8
       46 FASTPCALL                        pcall 1 ; [+2]
       47 GETIMPORT                        R10 K11 [pcall]
       49 CALL                             R10 1 2
       50 JUMPIF                           R10 ; [+31]
       51 JUMPIFNOT                        R5 ; [+2]
       52 SETTABLEKS                       R3 R5 K12 ["Parent"]
       54 NAMECALL                         R12 R6 K8 ["Destroy"]
       56 CALL                             R12 1 0
       57 JUMPIFNOT                        R9 ; [+3]
       58 NAMECALL                         R12 R9 K8 ["Destroy"]
       60 CALL                             R12 1 0
       61 MOVE                             R14 R8
       62 GETIMPORT                        R15 K16 [Enum.FinishRecordingOperation.Cancel]
       64 NAMECALL                         R12 R7 K17 ["FinishRecording"]
       66 CALL                             R12 3 0
       67 GETIMPORT                        R12 K19 [warn]
       69 LOADK                            R13 K20 ["Could not save the annotation: %*"]
       70 FASTCALL1                        TOSTRING R11 ; [+3]
       71 MOVE                             R16 R11
       72 GETIMPORT                        R15 K22 [tostring]
       74 CALL                             R15 1 1
       75 NAMECALL                         R13 R13 K23 ["format"]
       77 CALL                             R13 2 1
       78 CALL                             R12 1 0
       79 LOADK                            R12 K24 ["Could not save the annotation. Try again."]
       80 CLOSEUPVALS                      R3
       81 RETURN                           R12 1
       82 LOADNIL                          R12
       83 CLOSEUPVALS                      R3
       84 RETURN                           R12 1

PROTO_7:
        0 GETUPVAL                         R5 0
        1 MOVE                             R6 R0
        2 MOVE                             R7 R1
        3 MOVE                             R8 R2
        4 MOVE                             R9 R3
        5 LOADK                            R10 K0 ["edit"]
        6 MOVE                             R11 R4
        7 CALL                             R5 6 2
        8 JUMPIFNOTEQKNIL                  R5 ; [+2]
       10 RETURN                           R6 1
       11 GETUPVAL                         R7 1
       12 MOVE                             R8 R5
       13 MOVE                             R9 R3
       14 CALL                             R7 2 1
       15 RETURN                           R7 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R5 0
        1 LOADK                            R8 K0 ["ServerStorage"]
        2 NAMECALL                         R6 R0 K1 ["GetService"]
        4 CALL                             R6 2 -1
        5 CALL                             R5 -1 2
        6 JUMPIFEQKNIL                     R6 ; [+2]
        8 RETURN                           R6 1
        9 GETUPVAL                         R7 1
       10 MOVE                             R8 R5
       11 MOVE                             R9 R1
       12 CALL                             R7 2 1
       13 JUMPIFNOTEQKNIL                  R7 ; [+3]
       15 LOADK                            R8 K2 ["This note no longer exists."]
       16 RETURN                           R8 1
       17 LOADK                            R10 K3 ["ChangeHistoryService"]
       18 NAMECALL                         R8 R0 K1 ["GetService"]
       20 CALL                             R8 2 1
       21 MOVE                             R11 R2
       22 MOVE                             R12 R3
       23 NAMECALL                         R9 R8 K4 ["TryBeginRecording"]
       25 CALL                             R9 3 1
       26 JUMPIFNOTEQKNIL                  R9 ; [+3]
       28 LOADK                            R10 K5 ["Another Studio operation is in progress. Try again."]
       29 RETURN                           R10 1
       30 NEWCLOSURE                       R11 P0
       31 CAPTURE                          VAL R4
       32 CAPTURE                          VAL R7
       33 FASTPCALL                        pcall 1 ; [+2]
       34 GETIMPORT                        R10 K7 [pcall]
       36 CALL                             R10 1 2
       37 JUMPIF                           R10 ; [+20]
       38 MOVE                             R14 R9
       39 GETIMPORT                        R15 K11 [Enum.FinishRecordingOperation.Cancel]
       41 NAMECALL                         R12 R8 K12 ["FinishRecording"]
       43 CALL                             R12 3 0
       44 GETIMPORT                        R12 K14 [warn]
       46 LOADK                            R13 K15 ["Could not change the annotation: %*"]
       47 FASTCALL1                        TOSTRING R11 ; [+3]
       48 MOVE                             R16 R11
       49 GETIMPORT                        R15 K17 [tostring]
       51 CALL                             R15 1 1
       52 NAMECALL                         R13 R13 K18 ["format"]
       54 CALL                             R13 2 1
       55 CALL                             R12 1 0
       56 LOADK                            R12 K19 ["Could not change the annotation. Try again."]
       57 RETURN                           R12 1
       58 MOVE                             R14 R9
       59 GETIMPORT                        R15 K21 [Enum.FinishRecordingOperation.Commit]
       61 NAMECALL                         R12 R8 K12 ["FinishRecording"]
       63 CALL                             R12 3 0
       64 LOADNIL                          R12
       65 RETURN                           R12 1

PROTO_10:
        0 LOADK                            R3 K0 ["prompt"]
        1 GETUPVAL                         R4 0
        2 NAMECALL                         R1 R0 K1 ["SetAttribute"]
        4 CALL                             R1 3 0
        5 LOADK                            R3 K2 ["modifiedTimestamp"]
        6 GETIMPORT                        R4 K5 [DateTime.now]
        8 CALL                             R4 0 1
        9 GETTABLEKS                       R4 R4 K6 ["UnixTimestampMillis"]
       11 NAMECALL                         R1 R0 K1 ["SetAttribute"]
       13 CALL                             R1 3 0
       14 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 LOADK                            R6 K0 ["EditAnnotation"]
        4 LOADK                            R7 K1 ["Edit Annotation"]
        5 NEWCLOSURE                       R8 P0
        6 CAPTURE                          VAL R2
        7 CALL                             R3 5 1
        8 RETURN                           R3 1

PROTO_12:
        0 LOADK                            R3 K0 ["status"]
        1 GETUPVAL                         R5 0
        2 JUMPIFNOT                        R5 ; [+2]
        3 LOADK                            R4 K1 ["done"]
        4 JUMP                             ; [+1]
        5 LOADK                            R4 K2 ["pending"]
        6 NAMECALL                         R1 R0 K3 ["SetAttribute"]
        8 CALL                             R1 3 0
        9 LOADK                            R3 K4 ["modifiedTimestamp"]
       10 GETIMPORT                        R4 K7 [DateTime.now]
       12 CALL                             R4 0 1
       13 GETTABLEKS                       R4 R4 K8 ["UnixTimestampMillis"]
       15 NAMECALL                         R1 R0 K3 ["SetAttribute"]
       17 CALL                             R1 3 0
       18 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 JUMPIFNOT                        R2 ; [+2]
        4 LOADK                            R6 K0 ["ResolveAnnotation"]
        5 JUMP                             ; [+1]
        6 LOADK                            R6 K1 ["ReopenAnnotation"]
        7 JUMPIFNOT                        R2 ; [+2]
        8 LOADK                            R7 K2 ["Resolve Annotation"]
        9 JUMP                             ; [+1]
       10 LOADK                            R7 K3 ["Reopen Annotation"]
       11 NEWCLOSURE                       R8 P0
       12 CAPTURE                          VAL R2
       13 CALL                             R3 5 1
       14 RETURN                           R3 1

PROTO_14:
        0 LOADNIL                          R1
        1 SETTABLEKS                       R1 R0 K0 ["Parent"]
        3 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 LOADK                            R5 K0 ["DeleteAnnotation"]
        4 LOADK                            R6 K1 ["Delete Annotation"]
        5 DUPCLOSURE                       R7 K2 [PROTO_14]
        6 CALL                             R2 5 1
        7 RETURN                           R2 1

PROTO_16:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 NAMECALL                         R1 R1 K0 ["GetChildren"]
        5 CALL                             R1 1 3
        6 FORGPREP                         R1
        7 LOADK                            R8 K1 ["Configuration"]
        8 NAMECALL                         R6 R5 K2 ["IsA"]
       10 CALL                             R6 2 1
       11 JUMPIFNOT                        R6 ; [+16]
       12 GETUPVAL                         R6 1
       13 GETTABLEKS                       R6 R6 K3 ["find"]
       15 LOADK                            R9 K4 ["kind"]
       16 NAMECALL                         R7 R5 K5 ["GetAttribute"]
       18 CALL                             R7 2 1
       19 CALL                             R6 1 1
       20 JUMPIFNOT                        R6 ; [+7]
       21 GETTABLEKS                       R7 R6 K4 ["kind"]
       23 GETTABLEKS                       R8 R6 K6 ["read"]
       25 MOVE                             R9 R5
       26 CALL                             R8 1 1
       27 SETTABLE                         R8 R0 R7
       28 FORGLOOP                         R1 2 ; [-22]
       30 DUPTABLE                         R1 K9 [{"metadata", "contexts"}]
       31 GETUPVAL                         R2 2
       32 GETTABLEKS                       R2 R2 K6 ["read"]
       34 GETUPVAL                         R3 0
       35 CALL                             R2 1 1
       36 SETTABLEKS                       R2 R1 K7 ["metadata"]
       38 SETTABLEKS                       R0 R1 K8 ["contexts"]
       40 RETURN                           R1 1

PROTO_17:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R1 K1 [pcall]
        7 CALL                             R1 1 2
        8 JUMPIFNOT                        R1 ; [+2]
        9 MOVE                             R3 R2
       10 RETURN                           R3 1
       11 LOADNIL                          R3
       12 RETURN                           R3 1

PROTO_18:
        0 GETTABLEKS                       R2 R0 K0 ["metadata"]
        2 GETTABLEKS                       R2 R2 K1 ["timestamp"]
        4 GETTABLEKS                       R3 R1 K0 ["metadata"]
        6 GETTABLEKS                       R3 R3 K1 ["timestamp"]
        8 JUMPIFEQ                         R2 R3 ; [+14]
       10 GETTABLEKS                       R3 R0 K0 ["metadata"]
       12 GETTABLEKS                       R3 R3 K1 ["timestamp"]
       14 GETTABLEKS                       R4 R1 K0 ["metadata"]
       16 GETTABLEKS                       R4 R4 K1 ["timestamp"]
       18 JUMPIFLT                         R3 R4 ; [+2]
       20 LOADB                            R2 0 +1
       21 LOADB                            R2 1
       22 RETURN                           R2 1
       23 GETTABLEKS                       R3 R0 K0 ["metadata"]
       25 GETTABLEKS                       R3 R3 K2 ["id"]
       27 GETTABLEKS                       R4 R1 K0 ["metadata"]
       29 GETTABLEKS                       R4 R4 K2 ["id"]
       31 JUMPIFLT                         R3 R4 ; [+2]
       33 LOADB                            R2 0 +1
       34 LOADB                            R2 1
       35 RETURN                           R2 1

PROTO_19:
        0 GETUPVAL                         R1 0
        1 LOADK                            R4 K0 ["ServerStorage"]
        2 NAMECALL                         R2 R0 K1 ["GetService"]
        4 CALL                             R2 2 -1
        5 CALL                             R1 -1 1
        6 NEWTABLE                         R2 0 0
        8 JUMPIFNOTEQKNIL                  R1 ; [+2]
       10 RETURN                           R2 1
       11 NAMECALL                         R3 R1 K2 ["GetChildren"]
       13 CALL                             R3 1 3
       14 FORGPREP                         R3
       15 NEWCLOSURE                       R10 P0
       16 CAPTURE                          VAL R7
       17 CAPTURE                          UPVAL U1
       18 CAPTURE                          UPVAL U2
       19 FASTPCALL                        pcall 1 ; [+2]
       20 GETIMPORT                        R9 K4 [pcall]
       22 CALL                             R9 1 2
       23 JUMPIFNOT                        R9 ; [+2]
       24 MOVE                             R8 R10
       25 JUMP                             ; [+1]
       26 LOADNIL                          R8
       27 JUMPIFNOT                        R8 ; [+7]
       28 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       30 MOVE                             R10 R2
       31 MOVE                             R11 R8
       32 GETIMPORT                        R9 K7 [table.insert]
       34 CALL                             R9 2 0
       35 FORGLOOP                         R3 2 ; [-21]
       37 GETIMPORT                        R3 K9 [table.sort]
       39 MOVE                             R4 R2
       40 DUPCLOSURE                       R5 K10 [PROTO_18]
       41 CALL                             R3 2 0
       42 RETURN                           R2 1

PROTO_20:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 JUMPIF                           R0 ; [+2]
        4 GETUPVAL                         R0 2
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R0 1
        4 SETUPVAL                         R0 0
        5 GETIMPORT                        R0 K2 [task.defer]
        7 NEWCLOSURE                       R1 P0
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AttributeChanged"]
        3 GETUPVAL                         R4 1
        4 NAMECALL                         R2 R2 K1 ["Connect"]
        6 CALL                             R2 2 1
        7 SETTABLE                         R2 R1 R0
        8 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFEQKNIL                     R1 ; [+7]
        4 NAMECALL                         R2 R1 K0 ["Disconnect"]
        6 CALL                             R2 1 0
        7 GETUPVAL                         R2 0
        8 LOADNIL                          R3
        9 SETTABLE                         R3 R2 R0
       10 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["Disconnect"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 GETIMPORT                        R0 K3 [table.clear]
       11 GETUPVAL                         R1 0
       12 CALL                             R0 1 0
       13 GETUPVAL                         R0 1
       14 LOADNIL                          R1
       15 LOADNIL                          R2
       16 FORGPREP                         R0
       17 NAMECALL                         R5 R4 K0 ["Disconnect"]
       19 CALL                             R5 1 0
       20 FORGLOOP                         R0 2 ; [-4]
       22 GETIMPORT                        R0 K3 [table.clear]
       24 GETUPVAL                         R1 1
       25 CALL                             R0 1 0
       26 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 GETUPVAL                         R1 2
        4 CALL                             R0 1 1
        5 JUMPIFNOT                        R0 ; [+58]
        6 GETUPVAL                         R2 3
        7 GETTABLEKS                       R3 R0 K0 ["DescendantAdded"]
        9 GETUPVAL                         R5 4
       10 NAMECALL                         R3 R3 K1 ["Connect"]
       12 CALL                             R3 2 -1
       13 FASTCALL                         TABLE_INSERT ; [+2]
       14 GETIMPORT                        R1 K4 [table.insert]
       16 CALL                             R1 -1 0
       17 GETUPVAL                         R2 3
       18 GETTABLEKS                       R3 R0 K5 ["DescendantRemoving"]
       20 GETUPVAL                         R5 4
       21 NAMECALL                         R3 R3 K1 ["Connect"]
       23 CALL                             R3 2 -1
       24 FASTCALL                         TABLE_INSERT ; [+2]
       25 GETIMPORT                        R1 K4 [table.insert]
       27 CALL                             R1 -1 0
       28 GETUPVAL                         R2 3
       29 GETTABLEKS                       R3 R0 K6 ["ChildAdded"]
       31 GETUPVAL                         R5 5
       32 NAMECALL                         R3 R3 K1 ["Connect"]
       34 CALL                             R3 2 -1
       35 FASTCALL                         TABLE_INSERT ; [+2]
       36 GETIMPORT                        R1 K4 [table.insert]
       38 CALL                             R1 -1 0
       39 GETUPVAL                         R2 3
       40 GETTABLEKS                       R3 R0 K7 ["ChildRemoved"]
       42 GETUPVAL                         R5 6
       43 NAMECALL                         R3 R3 K1 ["Connect"]
       45 CALL                             R3 2 -1
       46 FASTCALL                         TABLE_INSERT ; [+2]
       47 GETIMPORT                        R1 K4 [table.insert]
       49 CALL                             R1 -1 0
       50 NAMECALL                         R1 R0 K8 ["GetChildren"]
       52 CALL                             R1 1 3
       53 FORGPREP                         R1
       54 GETUPVAL                         R6 7
       55 GETTABLEKS                       R7 R5 K9 ["AttributeChanged"]
       57 GETUPVAL                         R9 4
       58 NAMECALL                         R7 R7 K1 ["Connect"]
       60 CALL                             R7 2 1
       61 SETTABLE                         R7 R6 R5
       62 FORGLOOP                         R1 2 ; [-9]
       64 RETURN                           R0 0

PROTO_26:
        0 GETTABLEKS                       R1 R0 K0 ["Name"]
        2 JUMPIFNOTEQKS                    R1 K1 ["RBX_ANNOTATIONS"] ; [+15]
        4 GETUPVAL                         R1 0
        5 CALL                             R1 0 0
        6 GETUPVAL                         R1 1
        7 JUMPIFNOT                        R1 ; [+1]
        8 RETURN                           R0 0
        9 LOADB                            R1 1
       10 SETUPVAL                         R1 1
       11 GETIMPORT                        R1 K4 [task.defer]
       13 NEWCLOSURE                       R2 P0
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          UPVAL U3
       17 CALL                             R1 1 0
       18 RETURN                           R0 0

PROTO_27:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 GETUPVAL                         R0 2
        7 NAMECALL                         R0 R0 K0 ["Disconnect"]
        9 CALL                             R0 1 0
       10 GETUPVAL                         R0 3
       11 CALL                             R0 0 0
       12 RETURN                           R0 0

PROTO_28:
        0 LOADK                            R4 K0 ["ServerStorage"]
        1 NAMECALL                         R2 R0 K1 ["GetService"]
        3 CALL                             R2 2 1
        4 NEWTABLE                         R3 0 0
        6 NEWTABLE                         R4 0 0
        8 LOADB                            R5 0
        9 LOADB                            R6 0
       10 NEWCLOSURE                       R7 P0
       11 CAPTURE                          REF R5
       12 CAPTURE                          REF R6
       13 CAPTURE                          VAL R1
       14 NEWCLOSURE                       R8 P1
       15 CAPTURE                          VAL R4
       16 CAPTURE                          VAL R7
       17 NEWCLOSURE                       R9 P2
       18 CAPTURE                          VAL R4
       19 NEWCLOSURE                       R10 P3
       20 CAPTURE                          VAL R3
       21 CAPTURE                          VAL R4
       22 NEWCLOSURE                       R11 P4
       23 CAPTURE                          VAL R10
       24 CAPTURE                          UPVAL U0
       25 CAPTURE                          VAL R2
       26 CAPTURE                          VAL R3
       27 CAPTURE                          VAL R7
       28 CAPTURE                          VAL R8
       29 CAPTURE                          VAL R9
       30 CAPTURE                          VAL R4
       31 NEWCLOSURE                       R12 P5
       32 CAPTURE                          VAL R11
       33 CAPTURE                          REF R5
       34 CAPTURE                          REF R6
       35 CAPTURE                          VAL R1
       36 MOVE                             R13 R11
       37 CALL                             R13 0 0
       38 GETTABLEKS                       R13 R2 K2 ["ChildAdded"]
       40 MOVE                             R15 R12
       41 NAMECALL                         R13 R13 K3 ["Connect"]
       43 CALL                             R13 2 1
       44 GETTABLEKS                       R14 R2 K4 ["ChildRemoved"]
       46 MOVE                             R16 R12
       47 NAMECALL                         R14 R14 K3 ["Connect"]
       49 CALL                             R14 2 1
       50 NEWCLOSURE                       R15 P6
       51 CAPTURE                          REF R6
       52 CAPTURE                          VAL R13
       53 CAPTURE                          VAL R14
       54 CAPTURE                          VAL R10
       55 CLOSEUPVALS                      R5
       56 RETURN                           R15 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Adapters"]
       11 GETTABLEKS                       R2 R2 K7 ["Persistence"]
       13 GETTABLEKS                       R2 R2 K8 ["Constants"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Adapters"]
       20 GETTABLEKS                       R3 R3 K7 ["Persistence"]
       22 GETTABLEKS                       R3 R3 K9 ["CommonMetadata"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Adapters"]
       29 GETTABLEKS                       R4 R4 K7 ["Persistence"]
       31 GETTABLEKS                       R4 R4 K10 ["CommonTypes"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K11 ["Tools"]
       38 GETTABLEKS                       R5 R5 K12 ["ToolPersistence"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K11 ["Tools"]
       45 GETTABLEKS                       R6 R6 K13 ["Types"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K14 ["Notes"]
       52 GETTABLEKS                       R7 R7 K13 ["Types"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K5 [require]
       57 GETTABLEKS                       R8 R0 K6 ["Adapters"]
       59 GETTABLEKS                       R8 R8 K7 ["Persistence"]
       61 GETTABLEKS                       R8 R8 K13 ["Types"]
       63 CALL                             R7 1 1
       64 GETIMPORT                        R8 K5 [require]
       66 GETTABLEKS                       R9 R0 K15 ["Viewport"]
       68 GETTABLEKS                       R9 R9 K16 ["captureView"]
       70 CALL                             R8 1 1
       71 DUPCLOSURE                       R9 K17 [PROTO_0]
       72 CAPTURE                          VAL R1
       73 DUPCLOSURE                       R10 K18 [PROTO_1]
       74 DUPCLOSURE                       R11 K19 [PROTO_2]
       75 CAPTURE                          VAL R8
       76 CAPTURE                          VAL R4
       77 CAPTURE                          VAL R2
       78 DUPCLOSURE                       R12 K20 [PROTO_3]
       79 DUPCLOSURE                       R13 K21 [PROTO_4]
       80 CAPTURE                          VAL R2
       81 CAPTURE                          VAL R4
       82 DUPCLOSURE                       R14 K22 [PROTO_6]
       83 CAPTURE                          VAL R9
       84 CAPTURE                          VAL R10
       85 CAPTURE                          VAL R13
       86 CAPTURE                          VAL R1
       87 DUPCLOSURE                       R15 K23 [PROTO_7]
       88 CAPTURE                          VAL R11
       89 CAPTURE                          VAL R14
       90 DUPCLOSURE                       R16 K24 [PROTO_9]
       91 CAPTURE                          VAL R9
       92 CAPTURE                          VAL R10
       93 DUPCLOSURE                       R17 K25 [PROTO_11]
       94 CAPTURE                          VAL R16
       95 DUPCLOSURE                       R18 K26 [PROTO_13]
       96 CAPTURE                          VAL R16
       97 DUPCLOSURE                       R19 K27 [PROTO_15]
       98 CAPTURE                          VAL R16
       99 DUPCLOSURE                       R20 K28 [PROTO_17]
      100 CAPTURE                          VAL R4
      101 CAPTURE                          VAL R2
      102 DUPCLOSURE                       R21 K29 [PROTO_19]
      103 CAPTURE                          VAL R9
      104 CAPTURE                          VAL R4
      105 CAPTURE                          VAL R2
      106 DUPCLOSURE                       R22 K30 [PROTO_28]
      107 CAPTURE                          VAL R9
      108 DUPTABLE                         R23 K40 [{"capture", "write", "save", "editNote", "setNoteResolved", "deleteNote", "readNote", "listNotes", "observeNotes"}]
      109 SETTABLEKS                       R11 R23 K31 ["capture"]
      111 SETTABLEKS                       R14 R23 K32 ["write"]
      113 SETTABLEKS                       R15 R23 K33 ["save"]
      115 SETTABLEKS                       R17 R23 K34 ["editNote"]
      117 SETTABLEKS                       R18 R23 K35 ["setNoteResolved"]
      119 SETTABLEKS                       R19 R23 K36 ["deleteNote"]
      121 SETTABLEKS                       R20 R23 K37 ["readNote"]
      123 SETTABLEKS                       R21 R23 K38 ["listNotes"]
      125 SETTABLEKS                       R22 R23 K39 ["observeNotes"]
      127 RETURN                           R23 1
