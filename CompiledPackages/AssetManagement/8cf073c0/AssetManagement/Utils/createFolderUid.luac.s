PROTO_0:
        0 GETIMPORT                        R3 K3 [string.match]
        2 MOVE                             R4 R0
        3 LOADK                            R5 K4 ["(%d+)$"]
        4 CALL                             R3 2 1
        5 ORK                              R2 R3 K0 [""]
        6 FASTCALL1                        TONUMBER R2 ; [+2]
        7 GETIMPORT                        R1 K6 [tonumber]
        9 CALL                             R1 1 1
       10 JUMPIFNOTEQKNIL                  R1 ; [+10]
       12 GETUPVAL                         R2 0
       13 LOADK                            R3 K7 ["Failed to extract folder ID from path: %*"]
       14 MOVE                             R5 R0
       15 NAMECALL                         R3 R3 K8 ["format"]
       17 CALL                             R3 2 1
       18 CALL                             R2 1 0
       19 LOADNIL                          R2
       20 RETURN                           R2 1
       21 GETUPVAL                         R2 1
       22 GETUPVAL                         R3 2
       23 GETTABLEKS                       R3 R3 K9 ["ScopeType"]
       25 GETTABLEKS                       R3 R3 K10 ["Folder"]
       27 MOVE                             R4 R1
       28 CALL                             R2 2 -1
       29 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManagement"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Enums"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["Types"]
       16 CALL                             R2 1 1
       17 GETIMPORT                        R3 K5 [require]
       19 GETTABLEKS                       R4 R0 K8 ["Utils"]
       21 GETTABLEKS                       R4 R4 K9 ["createScopeUid"]
       23 CALL                             R3 1 1
       24 GETIMPORT                        R4 K5 [require]
       26 GETTABLEKS                       R5 R0 K8 ["Utils"]
       28 GETTABLEKS                       R5 R5 K10 ["logIfDebug"]
       30 CALL                             R4 1 1
       31 DUPCLOSURE                       R5 K11 [PROTO_0]
       32 CAPTURE                          VAL R4
       33 CAPTURE                          VAL R3
       34 CAPTURE                          VAL R1
       35 RETURN                           R5 1
