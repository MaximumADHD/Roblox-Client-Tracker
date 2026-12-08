PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 1
        3 GETUPVAL                         R2 0
        4 NAMECALL                         R0 R0 K0 ["OpenContentMapTextAsync"]
        6 CALL                             R0 2 -1
        7 RETURN                           R0 -1
        8 GETUPVAL                         R0 1
        9 GETUPVAL                         R2 2
       10 NAMECALL                         R0 R0 K1 ["OpenTextDocumentAsync"]
       12 CALL                             R0 2 -1
       13 RETURN                           R0 -1

PROTO_1:
        0 LOADK                            R3 K0 ["TextDocument"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIF                           R1 ; [+1]
        5 RETURN                           R0 0
        6 GETUPVAL                         R2 0
        7 JUMPIFNOT                        R2 ; [+5]
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R2 R0 K2 ["TextContent"]
       11 CALL                             R1 1 1
       12 JUMP                             ; [+1]
       13 LOADNIL                          R1
       14 NEWCLOSURE                       R3 P0
       15 CAPTURE                          VAL R1
       16 CAPTURE                          UPVAL U2
       17 CAPTURE                          VAL R0
       18 FASTPCALL                        pcall 1 ; [+2]
       19 GETIMPORT                        R2 K4 [pcall]
       21 CALL                             R2 1 3
       22 MOVE                             R5 R1
       23 JUMPIF                           R5 ; [+3]
       24 NAMECALL                         R5 R0 K5 ["GetFullName"]
       26 CALL                             R5 1 1
       27 JUMPIF                           R2 ; [+14]
       28 GETIMPORT                        R6 K7 [warn]
       30 LOADK                            R7 K8 ["[TextDocumentAssetEditor] The Script Editor would not open %*: %*"]
       31 MOVE                             R9 R5
       32 FASTCALL1                        TOSTRING R3 ; [+3]
       33 MOVE                             R11 R3
       34 GETIMPORT                        R10 K10 [tostring]
       36 CALL                             R10 1 1
       37 NAMECALL                         R7 R7 K11 ["format"]
       39 CALL                             R7 3 1
       40 CALL                             R6 1 0
       41 RETURN                           R0 0
       42 JUMPIF                           R3 ; [+13]
       43 GETIMPORT                        R6 K7 [warn]
       45 LOADK                            R7 K12 ["[TextDocumentAssetEditor] The Script Editor declined to open %*: %*"]
       46 MOVE                             R9 R5
       47 FASTCALL1                        TOSTRING R4 ; [+3]
       48 MOVE                             R11 R4
       49 GETIMPORT                        R10 K10 [tostring]
       51 CALL                             R10 1 1
       52 NAMECALL                         R7 R7 K11 ["format"]
       54 CALL                             R7 3 1
       55 CALL                             R6 1 0
       56 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R2 K1 [game]
        2 LOADK                            R4 K2 ["ScriptEditorService"]
        3 NAMECALL                         R2 R2 K3 ["GetService"]
        5 CALL                             R2 2 1
        6 GETIMPORT                        R3 K5 [require]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K6 ["Packages"]
       11 GETTABLEKS                       R4 R4 K7 ["SharedPluginConstants"]
       13 CALL                             R3 1 1
       14 GETIMPORT                        R4 K5 [require]
       16 GETUPVAL                         R5 0
       17 GETTABLEKS                       R5 R5 K6 ["Packages"]
       19 GETTABLEKS                       R5 R5 K8 ["_Index"]
       21 GETTABLEKS                       R5 R5 K9 ["DeveloperFramework"]
       23 GETTABLEKS                       R5 R5 K9 ["DeveloperFramework"]
       25 GETTABLEKS                       R5 R5 K10 ["Util"]
       27 GETTABLEKS                       R5 R5 K11 ["CrossPluginCommunication"]
       29 CALL                             R4 1 1
       30 NEWCLOSURE                       R5 P0
       31 CAPTURE                          VAL R1
       32 CAPTURE                          UPVAL U1
       33 CAPTURE                          VAL R2
       34 GETTABLEKS                       R6 R4 K12 ["new"]
       36 GETTABLEKS                       R7 R3 K13 ["CONTENT_EDIT"]
       38 GETTABLEKS                       R7 R7 K14 ["CPC_ID"]
       40 CALL                             R6 1 1
       41 GETTABLEKS                       R7 R3 K13 ["CONTENT_EDIT"]
       43 GETTABLEKS                       R7 R7 K15 ["editInstanceEvent"]
       45 LOADK                            R8 K16 ["TextDocument"]
       46 CALL                             R7 1 1
       47 MOVE                             R10 R7
       48 MOVE                             R11 R5
       49 NAMECALL                         R8 R6 K17 ["Connect"]
       51 CALL                             R8 3 1
       52 GETTABLEKS                       R9 R0 K18 ["Unloading"]
       54 NEWCLOSURE                       R11 P1
       55 CAPTURE                          VAL R8
       56 NAMECALL                         R9 R9 K17 ["Connect"]
       58 CALL                             R9 2 0
       59 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TextDocumentAssetEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["contentMapPath"]
       13 CALL                             R1 1 1
       14 DUPCLOSURE                       R2 K8 [PROTO_3]
       15 CAPTURE                          VAL R0
       16 CAPTURE                          VAL R1
       17 RETURN                           R2 1
