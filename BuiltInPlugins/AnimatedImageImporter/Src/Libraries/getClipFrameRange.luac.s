PROTO_0:
        0 LOADNIL                          R2
        1 LOADNIL                          R3
        2 LOADN                            R6 1
        3 GETTABLEKS                       R7 R0 K0 ["sources"]
        5 LENGTH                           R4 R7
        6 LOADN                            R5 1
        7 FORNPREP                         R4
        8 GETTABLEKS                       R8 R0 K1 ["sourceIndexToClipNumbers"]
       10 GETTABLE                         R7 R8 R6
       11 JUMPIFNOTEQ                      R7 R1 ; [+5]
       13 JUMPIFNOTEQKNIL                  R2 ; [+2]
       15 MOVE                             R2 R6
       16 MOVE                             R3 R6
       17 FORNLOOP                         R4
       18 RETURN                           R2 2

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
       14 DUPCLOSURE                       R2 K8 [PROTO_0]
       15 RETURN                           R2 1
