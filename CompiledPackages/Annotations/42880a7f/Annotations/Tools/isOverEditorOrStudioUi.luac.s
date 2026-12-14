PROTO_0:
        0 NEWTABLE                         R3 0 0
        2 MOVE                             R4 R2
        3 LOADNIL                          R5
        4 LOADNIL                          R6
        5 FORGPREP                         R4
        6 GETTABLEKS                       R11 R8 K0 ["current"]
        8 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
       10 MOVE                             R10 R3
       11 GETIMPORT                        R9 K3 [table.insert]
       13 CALL                             R9 2 0
       14 FORGLOOP                         R4 2 ; [-9]
       16 GETTABLEKS                       R4 R0 K4 ["isOverGuiObjects"]
       18 MOVE                             R5 R1
       19 MOVE                             R6 R3
       20 CALL                             R4 2 1
       21 JUMPIF                           R4 ; [+4]
       22 GETTABLEKS                       R4 R0 K5 ["isOverActiveCoreGui"]
       24 MOVE                             R5 R1
       25 CALL                             R4 1 1
       26 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Tools"]
       18 GETTABLEKS                       R3 R3 K9 ["Types"]
       20 CALL                             R2 1 1
       21 DUPCLOSURE                       R3 K10 [PROTO_0]
       22 RETURN                           R3 1
