PROTO_0:
        0 GETIMPORT                        R2 K1 [error]
        2 LOADK                            R3 K2 ["X() requires transpilation -- run the blox transform (--mode=direct) before execution"]
        3 CALL                             R2 1 0
        4 RETURN                           R0 0

PROTO_1:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [error]
        3 LOADK                            R1 K2 ["X.%*() requires transpilation -- run the blox transform (--mode=direct) before execution"]
        4 GETUPVAL                         R3 0
        5 NAMECALL                         R1 R1 K3 ["format"]
        7 CALL                             R1 2 1
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_2:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R1
        2 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["runtime"]
        9 GETTABLEKS                       R1 R1 K6 ["Api"]
       11 CALL                             R0 1 1
       12 GETIMPORT                        R1 K1 [require]
       14 GETIMPORT                        R2 K3 [script]
       16 GETTABLEKS                       R2 R2 K4 ["Parent"]
       18 GETTABLEKS                       R2 R2 K7 ["types"]
       20 CALL                             R1 1 1
       21 NEWTABLE                         R2 1 0
       23 GETTABLEKS                       R3 R0 K8 ["peek"]
       25 SETTABLEKS                       R3 R2 K9 ["const"]
       27 DUPTABLE                         R5 K12 [{"__call", "__index"}]
       28 DUPCLOSURE                       R6 K13 [PROTO_0]
       29 SETTABLEKS                       R6 R5 K10 ["__call"]
       31 DUPCLOSURE                       R6 K14 [PROTO_2]
       32 SETTABLEKS                       R6 R5 K11 ["__index"]
       34 FASTCALL2                        SETMETATABLE R2 R5 ; [+4]
       36 MOVE                             R4 R2
       37 GETIMPORT                        R3 K16 [setmetatable]
       39 CALL                             R3 2 0
       40 RETURN                           R2 1
