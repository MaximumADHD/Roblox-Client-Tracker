PROTO_0:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["Set"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetSelectedRibbonTool"]
        3 CALL                             R0 1 1
        4 GETIMPORT                        R1 K4 [Enum.RibbonTool.Scale]
        6 JUMPIFEQ                         R0 R1 ; [+10]
        8 GETUPVAL                         R0 0
        9 GETIMPORT                        R2 K4 [Enum.RibbonTool.Scale]
       11 GETIMPORT                        R3 K7 [UDim2.new]
       13 CALL                             R3 0 -1
       14 NAMECALL                         R0 R0 K8 ["SelectRibbonTool"]
       16 CALL                             R0 -1 0
       17 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 GETUPVAL                         R4 1
        3 NAMECALL                         R1 R1 K0 ["TryBeginRecording"]
        5 CALL                             R1 3 1
        6 MOVE                             R2 R0
        7 CALL                             R2 0 0
        8 JUMPIFNOT                        R1 ; [+7]
        9 GETUPVAL                         R2 0
       10 MOVE                             R4 R1
       11 GETIMPORT                        R5 K4 [Enum.FinishRecordingOperation.Commit]
       13 NAMECALL                         R2 R2 K5 ["FinishRecording"]
       15 CALL                             R2 3 0
       16 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 GETUPVAL                         R4 1
        3 NAMECALL                         R1 R1 K0 ["TryBeginRecording"]
        5 CALL                             R1 3 1
        6 MOVE                             R2 R0
        7 CALL                             R2 0 0
        8 JUMPIFNOT                        R1 ; [+7]
        9 GETUPVAL                         R2 0
       10 MOVE                             R4 R1
       11 GETIMPORT                        R5 K4 [Enum.FinishRecordingOperation.Commit]
       13 NAMECALL                         R2 R2 K5 ["FinishRecording"]
       15 CALL                             R2 3 0
       16 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 LOADK                            R4 K0 ["MeshGen"]
        3 LOADK                            R5 K1 ["SpawnBoxWaypoint"]
        4 NAMECALL                         R2 R1 K2 ["getText"]
        6 CALL                             R2 3 1
        7 LOADK                            R5 K0 ["MeshGen"]
        8 LOADK                            R6 K3 ["RemoveBoxWaypoint"]
        9 NAMECALL                         R3 R1 K2 ["getText"]
       11 CALL                             R3 3 1
       12 DUPTABLE                         R4 K8 [{"setSelection", "activateScaleTool", "recordInsert", "recordRemoval"}]
       13 DUPCLOSURE                       R5 K9 [PROTO_0]
       14 CAPTURE                          UPVAL U1
       15 SETTABLEKS                       R5 R4 K4 ["setSelection"]
       17 NEWCLOSURE                       R5 P1
       18 CAPTURE                          VAL R0
       19 SETTABLEKS                       R5 R4 K5 ["activateScaleTool"]
       21 NEWCLOSURE                       R5 P2
       22 CAPTURE                          UPVAL U2
       23 CAPTURE                          VAL R2
       24 SETTABLEKS                       R5 R4 K6 ["recordInsert"]
       26 NEWCLOSURE                       R5 P3
       27 CAPTURE                          UPVAL U2
       28 CAPTURE                          VAL R3
       29 SETTABLEKS                       R5 R4 K7 ["recordRemoval"]
       31 RETURN                           R4 1

PROTO_5:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 GETUPVAL                         R3 0
        3 CALL                             R2 1 1
        4 SETTABLEKS                       R0 R2 K3 ["attributes"]
        6 NEWTABLE                         R3 0 0
        8 MOVE                             R4 R1
        9 LOADNIL                          R5
       10 LOADNIL                          R6
       11 FORGPREP                         R4
       12 LOADK                            R11 K4 ["BasePart"]
       13 NAMECALL                         R9 R8 K5 ["IsA"]
       15 CALL                             R9 2 1
       16 JUMPIFNOT                        R9 ; [+7]
       17 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       19 MOVE                             R10 R3
       20 MOVE                             R11 R8
       21 GETIMPORT                        R9 K7 [table.insert]
       23 CALL                             R9 2 0
       24 FORGLOOP                         R4 2 ; [-13]
       26 SETTABLEKS                       R3 R2 K8 ["avoidParts"]
       28 GETUPVAL                         R4 1
       29 GETTABLEKS                       R4 R4 K9 ["BoundingBoxOps"]
       31 GETTABLEKS                       R4 R4 K10 ["spawn"]
       33 MOVE                             R5 R2
       34 GETUPVAL                         R6 2
       35 CALL                             R4 2 -1
       36 RETURN                           R4 -1

PROTO_6:
        0 LOADK                            R3 K0 ["BasePart"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+8]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K2 ["BoundingBoxOps"]
        8 GETTABLEKS                       R1 R1 K3 ["remove"]
       10 MOVE                             R2 R0
       11 GETUPVAL                         R3 1
       12 CALL                             R1 2 0
       13 RETURN                           R0 0

PROTO_7:
        0 RETURN                           R0 0

PROTO_8:
        0 LOADK                            R3 K0 ["BasePart"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+13]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K2 ["setSelection"]
        8 NEWTABLE                         R2 0 1
       10 MOVE                             R3 R0
       11 SETLIST                          R2 R3 1 [1]
       13 CALL                             R1 1 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K3 ["activateScaleTool"]
       17 CALL                             R1 0 0
       18 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R4 R1 K0 ["tag"]
        2 JUMPIFNOT                        R4 ; [+4]
        3 GETTABLEKS                       R4 R1 K0 ["tag"]
        5 GETTABLEN                        R3 R4 1
        6 JUMP                             ; [+1]
        7 LOADNIL                          R3
        8 FASTCALL2K                       ASSERT R3 K1 ; [+5]
       10 MOVE                             R5 R3
       11 LOADK                            R6 K1 ["Part boxes need a tag to find them by"]
       12 GETIMPORT                        R4 K3 [assert]
       14 CALL                             R4 2 0
       15 MOVE                             R4 R2
       16 JUMPIF                           R4 ; [+3]
       17 GETUPVAL                         R4 0
       18 MOVE                             R5 R0
       19 CALL                             R4 1 1
       20 DUPTABLE                         R5 K10 [{[1], ["spawnBox"], ["removeBox"], ["followBox"], ["collapsesWhenDeselected"] = True, ["focusBox"]}]
       21 SETTABLEKS                       R3 R5 K0 ["tag"]
       23 NEWCLOSURE                       R6 P0
       24 CAPTURE                          VAL R1
       25 CAPTURE                          UPVAL U1
       26 CAPTURE                          VAL R4
       27 SETTABLEKS                       R6 R5 K4 ["spawnBox"]
       29 NEWCLOSURE                       R6 P1
       30 CAPTURE                          UPVAL U1
       31 CAPTURE                          VAL R4
       32 SETTABLEKS                       R6 R5 K5 ["removeBox"]
       34 DUPCLOSURE                       R6 K11 [PROTO_7]
       35 SETTABLEKS                       R6 R5 K6 ["followBox"]
       37 NEWCLOSURE                       R6 P3
       38 CAPTURE                          VAL R4
       39 SETTABLEKS                       R6 R5 K9 ["focusBox"]
       41 RETURN                           R5 1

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
       13 GETIMPORT                        R2 K6 [script]
       15 LOADK                            R4 K7 ["Gen3d"]
       16 NAMECALL                         R2 R2 K8 ["FindFirstAncestor"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K10 [require]
       21 GETTABLEKS                       R4 R2 K11 ["Packages"]
       23 GETTABLEKS                       R4 R4 K12 ["Gen3dCore"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K10 [require]
       28 GETTABLEKS                       R5 R2 K13 ["Src"]
       30 GETTABLEKS                       R5 R5 K14 ["Util"]
       32 GETTABLEKS                       R5 R5 K15 ["BoxSessionsViewModel"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K10 [require]
       37 GETTABLEKS                       R6 R2 K13 ["Src"]
       39 GETTABLEKS                       R6 R6 K16 ["Host"]
       41 GETTABLEKS                       R6 R6 K17 ["createBoxSessionsHost"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K10 [require]
       46 GETTABLEKS                       R7 R2 K13 ["Src"]
       48 GETTABLEKS                       R7 R7 K14 ["Util"]
       50 GETTABLEKS                       R7 R7 K18 ["createLocalization"]
       52 CALL                             R6 1 1
       53 DUPCLOSURE                       R7 K19 [PROTO_4]
       54 CAPTURE                          VAL R6
       55 CAPTURE                          VAL R1
       56 CAPTURE                          VAL R0
       57 DUPCLOSURE                       R8 K20 [PROTO_9]
       58 CAPTURE                          VAL R7
       59 CAPTURE                          VAL R3
       60 RETURN                           R8 1
