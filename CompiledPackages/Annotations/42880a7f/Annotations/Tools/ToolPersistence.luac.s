PROTO_0:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["kind"]
        6 JUMPIFNOTEQ                      R6 R0 ; [+2]
        8 RETURN                           R5 1
        9 FORGLOOP                         R1 2 ; [-6]
       11 LOADNIL                          R1
       12 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLEKS                       R7 R6 K0 ["kind"]
        6 JUMPIFNOTEQ                      R7 R0 ; [+3]
        8 MOVE                             R1 R6
        9 JUMP                             ; [+3]
       10 FORGLOOP                         R2 2 ; [-7]
       12 LOADNIL                          R1
       13 JUMPIFNOTEQKNIL                  R1 ; [+9]
       15 GETIMPORT                        R2 K2 [error]
       17 LOADK                            R3 K3 ["Unsupported annotation kind: %*"]
       18 MOVE                             R5 R0
       19 NAMECALL                         R3 R3 K4 ["format"]
       21 CALL                             R3 2 1
       22 CALL                             R2 1 0
       23 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Tools"]
       11 GETTABLEKS                       R2 R2 K7 ["Types"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Tools"]
       18 GETTABLEKS                       R3 R3 K8 ["Selection"]
       20 GETTABLEKS                       R3 R3 K9 ["Persistence"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Tools"]
       27 GETTABLEKS                       R4 R4 K10 ["Comment"]
       29 GETTABLEKS                       R4 R4 K9 ["Persistence"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Tools"]
       36 GETTABLEKS                       R5 R5 K11 ["Draw"]
       38 GETTABLEKS                       R5 R5 K9 ["Persistence"]
       40 CALL                             R4 1 1
       41 NEWTABLE                         R5 0 3
       43 MOVE                             R6 R2
       44 MOVE                             R7 R3
       45 MOVE                             R8 R4
       46 SETLIST                          R5 R6 3 [1]
       48 DUPCLOSURE                       R6 K12 [PROTO_0]
       49 CAPTURE                          VAL R5
       50 DUPCLOSURE                       R7 K13 [PROTO_1]
       51 CAPTURE                          VAL R5
       52 DUPTABLE                         R8 K17 [{"all", "find", "get"}]
       53 SETTABLEKS                       R5 R8 K14 ["all"]
       55 SETTABLEKS                       R6 R8 K15 ["find"]
       57 SETTABLEKS                       R7 R8 K16 ["get"]
       59 RETURN                           R8 1
