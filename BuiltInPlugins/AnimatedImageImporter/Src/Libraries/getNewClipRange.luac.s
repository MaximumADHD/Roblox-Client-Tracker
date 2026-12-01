PROTO_0:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 2
        3 JUMPIFEQ                         R2 R3 ; [+2]
        5 LOADB                            R4 0 +1
        6 LOADB                            R4 1
        7 JUMPIFNOT                        R4 ; [+17]
        8 GETTABLEKS                       R6 R0 K0 ["sourceIndexToClipNumbers"]
       10 GETTABLE                         R5 R6 R2
       11 ADDK                             R6 R3 K1 [1]
       12 GETTABLEKS                       R8 R0 K2 ["sources"]
       14 LENGTH                           R7 R8
       15 JUMPIFNOTLE                      R6 R7 ; [+9]
       17 GETTABLEKS                       R7 R0 K0 ["sourceIndexToClipNumbers"]
       19 ADDK                             R8 R3 K1 [1]
       20 GETTABLE                         R6 R7 R8
       21 JUMPIFNOTEQ                      R6 R5 ; [+3]
       23 ADDK                             R3 R3 K1 [1]
       24 JUMPBACK                         ; [-14]
       25 RETURN                           R2 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Types"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Src"]
       18 GETTABLEKS                       R3 R3 K8 ["Libraries"]
       20 GETTABLEKS                       R3 R3 K9 ["minMax"]
       22 CALL                             R2 1 1
       23 DUPCLOSURE                       R3 K10 [PROTO_0]
       24 CAPTURE                          VAL R2
       25 RETURN                           R3 1
