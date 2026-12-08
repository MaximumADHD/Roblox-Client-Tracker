PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["OpenStringValueDocumentAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_1:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R0 K1 [pcall]
        6 CALL                             R0 1 3
        7 JUMPIF                           R0 ; [+16]
        8 GETIMPORT                        R3 K3 [warn]
       10 LOADK                            R4 K4 ["Couldn't open %*: %*"]
       11 GETUPVAL                         R6 1
       12 GETTABLEKS                       R6 R6 K5 ["Name"]
       14 FASTCALL1                        TOSTRING R1 ; [+3]
       15 MOVE                             R8 R1
       16 GETIMPORT                        R7 K7 [tostring]
       18 CALL                             R7 1 1
       19 NAMECALL                         R4 R4 K8 ["format"]
       21 CALL                             R4 3 1
       22 CALL                             R3 1 0
       23 RETURN                           R0 0
       24 JUMPIF                           R1 ; [+15]
       25 GETIMPORT                        R3 K3 [warn]
       27 LOADK                            R4 K4 ["Couldn't open %*: %*"]
       28 GETUPVAL                         R6 1
       29 GETTABLEKS                       R6 R6 K5 ["Name"]
       31 FASTCALL1                        TOSTRING R2 ; [+3]
       32 MOVE                             R8 R2
       33 GETIMPORT                        R7 K7 [tostring]
       35 CALL                             R7 1 1
       36 NAMECALL                         R4 R4 K8 ["format"]
       38 CALL                             R4 3 1
       39 CALL                             R3 1 0
       40 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R1 K2 [task.spawn]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          VAL R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["ScriptEditorService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 DUPCLOSURE                       R1 K4 [PROTO_2]
        8 CAPTURE                          VAL R0
        9 RETURN                           R1 1
