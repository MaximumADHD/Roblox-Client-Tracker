PROTO_0:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R2
        2 JUMPIFNOT                        R3 ; [+35]
        3 GETTABLEKS                       R4 R3 K0 ["done"]
        5 JUMPIF                           R4 ; [+11]
        6 GETIMPORT                        R4 K3 [coroutine.status]
        8 GETTABLEKS                       R5 R3 K4 ["owner"]
       10 CALL                             R4 1 1
       11 JUMPIFEQKS                       R4 K5 ["dead"] ; [+5]
       13 GETIMPORT                        R4 K8 [task.wait]
       15 CALL                             R4 0 0
       16 JUMPBACK                         ; [-14]
       17 GETTABLEKS                       R4 R3 K0 ["done"]
       19 JUMPIFNOT                        R4 ; [+5]
       20 GETTABLEKS                       R4 R3 K9 ["ok"]
       22 GETTABLEKS                       R5 R3 K10 ["value"]
       24 RETURN                           R4 2
       25 GETUPVAL                         R5 0
       26 GETTABLE                         R4 R5 R2
       27 JUMPIFNOTEQ                      R4 R3 ; [+4]
       29 GETUPVAL                         R4 0
       30 LOADNIL                          R5
       31 SETTABLE                         R5 R4 R2
       32 GETUPVAL                         R4 1
       33 MOVE                             R5 R0
       34 MOVE                             R6 R1
       35 MOVE                             R7 R2
       36 CALL                             R4 3 -1
       37 RETURN                           R4 -1
       38 DUPTABLE                         R4 K13 [{[1] = False, ["ok"] = False, ["value"] = , ["owner"]}]
       39 GETIMPORT                        R5 K15 [coroutine.running]
       41 CALL                             R5 0 1
       42 SETTABLEKS                       R5 R4 K4 ["owner"]
       44 GETUPVAL                         R5 0
       45 SETTABLE                         R4 R5 R2
       46 GETUPVAL                         R6 2
       47 MOVE                             R7 R0
       48 GETIMPORT                        R8 K18 [buffer.tostring]
       50 MOVE                             R9 R2
       51 CALL                             R8 1 1
       52 MOVE                             R10 R1
       53 LOADK                            R11 K19 ["Image"]
       54 CONCAT                           R9 R10 R11
       55 LOADK                            R11 K20 ["Reference image for "]
       56 MOVE                             R12 R1
       57 CONCAT                           R10 R11 R12
       58 FASTPCALL                        pcall 5 ; [+2]
       59 GETIMPORT                        R5 K22 [pcall]
       61 CALL                             R5 5 2
       62 JUMPIFNOT                        R5 ; [+9]
       63 FASTCALL1                        TYPEOF R6 ; [+3]
       64 MOVE                             R8 R6
       65 GETIMPORT                        R7 K24 [typeof]
       67 CALL                             R7 1 1
       68 JUMPIFEQKS                       R7 K25 ["number"] ; [+3]
       70 LOADB                            R5 0
       71 LOADK                            R6 K26 ["publish returned no AssetId"]
       72 LOADB                            R7 1
       73 SETTABLEKS                       R5 R4 K9 ["ok"]
       75 SETTABLEKS                       R6 R4 K10 ["value"]
       77 SETTABLEKS                       R7 R4 K0 ["done"]
       79 JUMPIF                           R5 ; [+3]
       80 GETUPVAL                         R7 0
       81 LOADNIL                          R8
       82 SETTABLE                         R8 R7 R2
       83 RETURN                           R5 2

PROTO_1:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 MOVE                             R6 R2
        4 CALL                             R3 3 2
        5 JUMPIF                           R3 ; [+11]
        6 GETIMPORT                        R5 K1 [warn]
        8 LOADK                            R6 K2 ["[%*] reference image upload failed: %*"]
        9 MOVE                             R8 R1
       10 MOVE                             R9 R4
       11 NAMECALL                         R6 R6 K3 ["format"]
       13 CALL                             R6 3 1
       14 CALL                             R5 1 0
       15 LOADNIL                          R5
       16 RETURN                           R5 1
       17 RETURN                           R4 1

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
       16 GETTABLEKS                       R3 R0 K8 ["Util"]
       18 GETTABLEKS                       R3 R3 K9 ["ImageAssetUpload"]
       20 CALL                             R2 1 1
       21 NEWTABLE                         R4 0 0
       23 DUPTABLE                         R5 K12 [{["__mode"] = "k"}]
       24 FASTCALL2                        SETMETATABLE R4 R5 ; [+3]
       26 GETIMPORT                        R3 K14 [setmetatable]
       28 CALL                             R3 2 1
       29 DUPCLOSURE                       R4 K15 [PROTO_0]
       30 CAPTURE                          VAL R3
       31 CAPTURE                          VAL R4
       32 CAPTURE                          VAL R2
       33 DUPCLOSURE                       R5 K16 [PROTO_1]
       34 CAPTURE                          VAL R4
       35 DUPTABLE                         R6 K20 [{["publish"], ["MAX_IMAGE_ASSETS"] = 4}]
       36 SETTABLEKS                       R5 R6 K17 ["publish"]
       38 RETURN                           R6 1
