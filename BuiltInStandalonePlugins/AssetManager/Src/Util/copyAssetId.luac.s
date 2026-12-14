PROTO_0:
        0 JUMPIFNOT                        R1 ; [+7]
        1 LOADK                            R2 K0 ["rbxassetid://%*&version=%*"]
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 NAMECALL                         R2 R2 K1 ["format"]
        6 CALL                             R2 3 1
        7 RETURN                           R2 1
        8 LOADK                            R2 K2 ["rbxassetid://%*"]
        9 MOVE                             R4 R0
       10 NAMECALL                         R2 R2 K1 ["format"]
       12 CALL                             R2 2 1
       13 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+2]
        2 GETUPVAL                         R3 0
        3 GETTABLE                         R2 R3 R1
        4 JUMPIFNOT                        R2 ; [+7]
        5 LOADK                            R3 K0 ["rbxassetid://%*&version=%*"]
        6 MOVE                             R5 R0
        7 MOVE                             R6 R2
        8 NAMECALL                         R3 R3 K1 ["format"]
       10 CALL                             R3 3 1
       11 RETURN                           R3 1
       12 LOADK                            R3 K2 ["rbxassetid://%*"]
       13 MOVE                             R5 R0
       14 NAMECALL                         R3 R3 K1 ["format"]
       16 CALL                             R3 2 1
       17 RETURN                           R3 1

PROTO_2:
        0 LENGTH                           R3 R0
        1 JUMPIFNOTEQKN                    R3 K0 [1] ; [+30]
        3 GETTABLEN                        R3 R0 1
        4 MOVE                             R4 R2
        5 JUMPIFNOT                        R4 ; [+1]
        6 GETTABLEN                        R4 R2 1
        7 JUMPIFNOT                        R1 ; [+18]
        8 GETUPVAL                         R5 0
        9 JUMPIFNOT                        R4 ; [+7]
       10 LOADK                            R7 K1 ["rbxassetid://%*&version=%*"]
       11 MOVE                             R9 R3
       12 MOVE                             R10 R4
       13 NAMECALL                         R7 R7 K2 ["format"]
       15 CALL                             R7 3 1
       16 JUMP                             ; [+5]
       17 LOADK                            R7 K3 ["rbxassetid://%*"]
       18 MOVE                             R9 R3
       19 NAMECALL                         R7 R7 K2 ["format"]
       21 CALL                             R7 2 1
       22 NAMECALL                         R5 R5 K4 ["CopyToClipboard"]
       24 CALL                             R5 2 0
       25 RETURN                           R0 0
       26 GETUPVAL                         R5 0
       27 MOVE                             R7 R3
       28 NAMECALL                         R5 R5 K4 ["CopyToClipboard"]
       30 CALL                             R5 2 0
       31 RETURN                           R0 0
       32 LOADNIL                          R3
       33 JUMPIFNOT                        R1 ; [+13]
       34 GETUPVAL                         R4 1
       35 GETUPVAL                         R6 2
       36 GETTABLEKS                       R6 R6 K5 ["map"]
       38 MOVE                             R7 R0
       39 NEWCLOSURE                       R8 P0
       40 CAPTURE                          VAL R2
       41 CALL                             R6 2 -1
       42 NAMECALL                         R4 R4 K6 ["JSONEncode"]
       44 CALL                             R4 -1 1
       45 MOVE                             R3 R4
       46 JUMP                             ; [+6]
       47 GETUPVAL                         R4 1
       48 MOVE                             R6 R0
       49 NAMECALL                         R4 R4 K6 ["JSONEncode"]
       51 CALL                             R4 2 1
       52 MOVE                             R3 R4
       53 GETUPVAL                         R4 0
       54 MOVE                             R6 R3
       55 NAMECALL                         R4 R4 K4 ["CopyToClipboard"]
       57 CALL                             R4 2 0
       58 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AssetManager"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Dash"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K12 ["Src"]
       24 GETTABLEKS                       R4 R4 K13 ["Util"]
       26 GETTABLEKS                       R4 R4 K14 ["Services"]
       28 CALL                             R3 1 1
       29 GETTABLEKS                       R4 R3 K3 ["GetService"]
       31 LOADK                            R5 K15 ["StudioService"]
       32 CALL                             R4 1 1
       33 DUPCLOSURE                       R5 K16 [PROTO_0]
       34 DUPCLOSURE                       R6 K17 [PROTO_2]
       35 CAPTURE                          VAL R4
       36 CAPTURE                          VAL R0
       37 CAPTURE                          VAL R2
       38 RETURN                           R6 1
