PROTO_0:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["GetCanUndo"]
        3 CALL                             R1 1 2
        4 GETUPVAL                         R3 0
        5 JUMPIFNOT                        R1 ; [+2]
        6 MOVE                             R5 R2
        7 JUMP                             ; [+1]
        8 LOADK                            R5 K1 ["Gen3dChange"]
        9 NAMECALL                         R3 R3 K2 ["TryBeginRecording"]
       11 CALL                             R3 2 1
       12 MOVE                             R4 R0
       13 CALL                             R4 0 0
       14 JUMPIFNOT                        R3 ; [+11]
       15 GETUPVAL                         R4 0
       16 MOVE                             R6 R3
       17 JUMPIFNOT                        R1 ; [+3]
       18 GETIMPORT                        R7 K6 [Enum.FinishRecordingOperation.Append]
       20 JUMP                             ; [+2]
       21 GETIMPORT                        R7 K8 [Enum.FinishRecordingOperation.Commit]
       23 NAMECALL                         R4 R4 K9 ["FinishRecording"]
       25 CALL                             R4 3 0
       26 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["ChangeHistoryService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 DUPCLOSURE                       R1 K4 [PROTO_0]
        8 CAPTURE                          VAL R0
        9 RETURN                           R1 1
