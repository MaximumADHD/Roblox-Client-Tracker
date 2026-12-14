PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["StudioStartPageMcpServerTab"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 1
        6 JUMPIFNOT                        R0 ; [+6]
        7 GETIMPORT                        R0 K1 [game]
        9 LOADK                            R2 K4 ["DevFrameworkSupportExternalLoc"]
       10 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
       12 CALL                             R0 2 1
       13 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 0
       14 GETIMPORT                        R1 K9 [game]
       16 LOADK                            R3 K10 ["StudioStartPageMcpServerTab"]
       17 LOADB                            R4 0
       18 NAMECALL                         R1 R1 K11 ["DefineFastFlag"]
       20 CALL                             R1 3 0
       21 DUPCLOSURE                       R1 K12 [PROTO_0]
       22 RETURN                           R1 1
