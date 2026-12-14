PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["images"]
        2 JUMPIFEQKNIL                     R1 ; [+10]
        4 LENGTH                           R2 R1
        5 JUMPIFEQKN                       R2 K1 [0] ; [+7]
        7 LENGTH                           R2 R1
        8 GETUPVAL                         R3 0
        9 GETTABLEKS                       R3 R3 K2 ["MAX_IMAGE_ASSETS"]
       11 JUMPIFNOTLT                      R3 R2 ; [+5]
       13 GETUPVAL                         R2 1
       14 MOVE                             R3 R0
       15 CALL                             R2 1 -1
       16 RETURN                           R2 -1
       17 NEWTABLE                         R2 0 0
       19 MOVE                             R3 R1
       20 LOADNIL                          R4
       21 LOADNIL                          R5
       22 FORGPREP                         R3
       23 GETUPVAL                         R8 0
       24 GETTABLEKS                       R8 R8 K3 ["publish"]
       26 GETUPVAL                         R9 2
       27 LOADK                            R10 K4 ["SceneGeneration"]
       28 GETTABLEKS                       R11 R7 K5 ["content"]
       30 CALL                             R8 3 1
       31 JUMPIFNOTEQKNIL                  R8 ; [+5]
       33 GETUPVAL                         R9 1
       34 MOVE                             R10 R0
       35 CALL                             R9 1 -1
       36 RETURN                           R9 -1
       37 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       39 MOVE                             R10 R2
       40 MOVE                             R11 R8
       41 GETIMPORT                        R9 K8 [table.insert]
       43 CALL                             R9 2 0
       44 FORGLOOP                         R3 2 ; [-22]
       46 GETIMPORT                        R3 K10 [table.clone]
       48 MOVE                             R4 R0
       49 CALL                             R3 1 1
       50 LOADNIL                          R4
       51 SETTABLEKS                       R4 R3 K0 ["images"]
       53 SETTABLEKS                       R2 R3 K11 ["imageAssetIds"]
       55 GETUPVAL                         R4 1
       56 MOVE                             R5 R3
       57 CALL                             R4 1 -1
       58 RETURN                           R4 -1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FFlagAssistantSceneGenImageAssetUpload"]
        3 JUMPIF                           R2 ; [+1]
        4 RETURN                           R1 1
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          VAL R1
        8 CAPTURE                          VAL R0
        9 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Guest"]
       11 GETTABLEKS                       R2 R2 K7 ["Environment"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Flags"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K9 ["Parent"]
       23 GETTABLEKS                       R4 R4 K10 ["Gen3dCore"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K11 ["Util"]
       30 GETTABLEKS                       R5 R5 K12 ["Gen3dUtils"]
       32 GETTABLEKS                       R5 R5 K13 ["publishImageAssetOrNil"]
       34 CALL                             R4 1 1
       35 DUPCLOSURE                       R5 K14 [PROTO_1]
       36 CAPTURE                          VAL R2
       37 CAPTURE                          VAL R4
       38 RETURN                           R5 1
