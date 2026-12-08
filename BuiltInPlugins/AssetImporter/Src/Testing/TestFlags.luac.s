PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETIMPORT                        R5 K1 [game]
        6 MOVE                             R7 R3
        7 MOVE                             R8 R4
        8 NAMECALL                         R5 R5 K2 ["SetFastFlagForTesting"]
       10 CALL                             R5 3 0
       11 FORGLOOP                         R0 2 ; [-8]
       13 GETIMPORT                        R0 K5 [table.clear]
       15 GETUPVAL                         R1 0
       16 CALL                             R0 1 0
       17 RETURN                           R0 0

PROTO_1:
        0 GETIMPORT                        R2 K1 [game]
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 NAMECALL                         R2 R2 K2 ["SetFastFlagForTesting"]
        6 CALL                             R2 3 1
        7 GETUPVAL                         R4 0
        8 GETTABLE                         R3 R4 R0
        9 JUMPIFNOTEQKNIL                  R3 ; [+3]
       11 GETUPVAL                         R3 0
       12 SETTABLE                         R2 R3 R0
       13 RETURN                           R0 0

PROTO_2:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["afterEach"]
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          VAL R0
        7 CALL                             R1 1 0
        8 NEWCLOSURE                       R1 P1
        9 CAPTURE                          VAL R0
       10 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dev"]
       13 GETTABLEKS                       R2 R2 K8 ["JestGlobals"]
       15 CALL                             R1 1 1
       16 NEWTABLE                         R2 1 0
       18 DUPCLOSURE                       R3 K9 [PROTO_2]
       19 CAPTURE                          VAL R1
       20 SETTABLEKS                       R3 R2 K10 ["setup"]
       22 RETURN                           R2 1
